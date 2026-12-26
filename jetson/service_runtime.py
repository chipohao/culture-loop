"""Small, dependency-free helpers for supervised camera operation."""
import fcntl
import json
import os
from pathlib import Path
import shutil
import socket
import threading
import time

from osc_output import SensorOutput


class EndpointResolver:
    """Resolve Bonjour/DNS off the capture thread; failure disables the peer."""
    def __init__(self, host, port, interval=15, lookup=socket.gethostbyname):
        self.host, self.port = host, port
        self.interval, self.lookup = interval, lookup
        self.endpoint, self.error = None, "Resolving receiver"
        self.lock = threading.Lock()
        self.stop = threading.Event()
        self.thread = threading.Thread(target=self._run, daemon=True)
        self.thread.start()

    def _run(self):
        while not self.stop.is_set():
            try:
                endpoint, error = (self.lookup(self.host), self.port), None
            except OSError as exc:
                endpoint, error = None, str(exc)
            with self.lock:
                self.endpoint, self.error = endpoint, error
            self.stop.wait(self.interval if endpoint else min(5, self.interval))

    def snapshot(self):
        with self.lock:
            return self.endpoint, self.error

    def close(self):
        self.stop.set()


class ResilientSensorOutput(SensorOutput):
    def __init__(self, destination, resolver=None):
        super().__init__(("127.0.0.1", destination[1]))
        self.resolver = resolver or EndpointResolver(*destination)
        self.destination = None
        self.network_error = None
        self.poll()

    def poll(self):
        self.destination, error = self.resolver.snapshot()
        if error:
            self.network_error = error
        return self.destination[0] if self.destination else None

    def send(self, *args, **kwargs):
        if self.destination is None:
            self.sequence += 1
            return False
        try:
            super().send(*args, **kwargs)
            self.network_error = None
            return True
        except OSError as exc:
            # UDP has no delivery acknowledgement. Keep current capture running.
            self.network_error = str(exc)
            return False

    def close(self):
        self.resolver.close()
        super().close()


class RollingLog:
    """Bound only this service's own files; historical runs/ stays untouched."""
    def __init__(self, path, max_bytes=32*1024*1024, backups=127, reserve_bytes=512*1024*1024):
        if max_bytes < 1 or backups < 1:
            raise ValueError("Log size and backup count must be positive")
        self.path = Path(path)
        self.path.parent.mkdir(parents=True, exist_ok=True)
        self.max_bytes, self.backups = max_bytes, backups
        self.reserve_bytes = reserve_bytes
        self.error, self.retry_at = None, 0

    def write(self, value):
        if time.monotonic() < self.retry_at:
            return
        try:
            if shutil.disk_usage(self.path.parent).free < self.reserve_bytes:
                raise OSError("Disk reserve reached; recording paused")
            data = value.encode("utf-8")
            if len(data) > self.max_bytes:
                raise ValueError("One record exceeds the log size limit")
            if self.path.exists() and self.path.stat().st_size + len(data) > self.max_bytes:
                for i in range(self.backups, 0, -1):
                    dest = self.path.with_name(self.path.name + "." + str(i))
                    source = self.path if i == 1 else self.path.with_name(self.path.name + "." + str(i-1))
                    if source.exists():
                        source.replace(dest)
            with self.path.open("ab") as stream:
                stream.write(data)
            self.error = None
        except OSError as exc:
            self.error = str(exc)
            self.retry_at = time.monotonic() + 60

    def flush(self):
        pass

    def __enter__(self):
        return self

    def __exit__(self, *_):
        pass


def sd_notify(message):
    target = os.environ.get("NOTIFY_SOCKET")
    if not target:
        return False
    if target.startswith("@"):
        target = "\0" + target[1:]
    try:
        with socket.socket(socket.AF_UNIX, socket.SOCK_DGRAM) as sock:
            sock.sendto(message.encode(), target)
        return True
    except OSError:
        return False


class ServiceRuntime:
    def __init__(self, state_dir, runtime_dir):
        self.state_dir, self.runtime_dir = Path(state_dir), Path(runtime_dir)
        self.state_dir.mkdir(parents=True, exist_ok=True)
        self.runtime_dir.mkdir(parents=True, exist_ok=True)
        self.lock = (self.runtime_dir / "camera.lock").open("a")
        try:
            fcntl.flock(self.lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            self.lock.close()
            raise RuntimeError("Another supervised camera is already running")
        self.log = RollingLog(self.state_dir / "samples.jsonl")
        self.latch_path = self.state_dir / "thermal-pause.json"
        self.ready = False
        self.boot_id = Path("/proc/sys/kernel/random/boot_id").read_text().strip()

    def latch_thermal(self, hottest):
        if not self.latch_path.exists():
            self.latch_path.write_text(json.dumps({"hottest_c":hottest,"time":time.time()})+"\n")

    def heartbeat(self, status):
        status.update(pid=os.getpid(), boot_id=self.boot_id, logging_error=self.log.error)
        target = self.runtime_dir / "status.json"
        temporary = self.runtime_dir / "status.tmp"
        temporary.write_text(json.dumps(status, ensure_ascii=False)+"\n")
        temporary.replace(target)
        prefix = "READY=1\n" if not self.ready else ""
        sd_notify(prefix + "WATCHDOG=1\nSTATUS=Fresh camera frame; mode=" + status["work_state"])
        self.ready = True

    def close(self):
        sd_notify("STOPPING=1")
        self.lock.close()
