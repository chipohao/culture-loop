import json
import os
from pathlib import Path
import socket
import tempfile
import threading
import time
import unittest
from unittest.mock import patch

from osc_output import SensorOutput, encode_message, decode_message
from service_runtime import EndpointResolver, ResilientSensorOutput, RollingLog, ServiceRuntime
from workload_control import WorkloadControl


class ServiceTests(unittest.TestCase):
    def test_peer_loss_clears_load_and_rejects_old_controller(self):
        control = WorkloadControl(("127.0.0.1", 0), "192.0.2.1", gpu_modes=True)
        try:
            packet = encode_message("/control/set", "controller", 1, "gpu_duty", 100.)
            self.assertTrue(control.accept(packet, "192.0.2.1", 0))
            self.assertEqual(control.gpu_output(0, 45), 1)
            control.set_peer(None)
            self.assertFalse(control.accept(packet, "192.0.2.1", 1))
            self.assertEqual(control.gpu_output(1, 45), 0)
            control.set_peer("192.0.2.2")
            self.assertEqual(control.gpu_output(2, 45), 0)
            self.assertFalse(control.accept(packet, "192.0.2.1", 2))
            self.assertTrue(control.accept(packet, "192.0.2.2", 3))
        finally:
            control.close()

    def test_dns_failure_recovers_without_blocking_capture_caller(self):
        entered, release = threading.Event(), threading.Event()
        count = [0]
        def lookup(_):
            count[0] += 1
            if count[0] == 1:
                entered.set()
                release.wait(2)
                raise OSError("network absent")
            return "192.0.2.2"
        resolver = EndpointResolver("receiver.local", 9134, interval=.01, lookup=lookup)
        try:
            self.assertTrue(entered.wait(1))
            self.assertIsNone(resolver.snapshot()[0])
            release.set()
            deadline = time.monotonic()+2
            while resolver.snapshot()[0] is None and time.monotonic() < deadline:
                time.sleep(.01)
            self.assertEqual(resolver.snapshot()[0], ("192.0.2.2", 9134))
        finally:
            release.set()
            resolver.close()

    def test_offline_samples_are_dropped_then_udp_resumes(self):
        class Resolver:
            endpoint = None
            def snapshot(self):
                return self.endpoint, None if self.endpoint else "offline"
            def close(self):
                pass
        resolver = Resolver()
        output = ResilientSensorOutput(("receiver.local", 9134), resolver)
        values = dict(brightness=.5, red=.3, green=.2, blue=.1,
                      saturation=.4, contrast=.2, clipped_fraction=0., motion=None)
        try:
            self.assertFalse(output.send("now", "camera", values, None, {}))
            with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as receiver:
                receiver.bind(("127.0.0.1", 0))
                receiver.settimeout(1)
                resolver.endpoint = receiver.getsockname()
                output.poll()
                self.assertTrue(output.send("new", "camera", values, None, {}))
                address, args = decode_message(receiver.recv(4096))
                self.assertTrue(address.endswith("/sample"))
                self.assertEqual(json.loads(args[0])["seq"], 2)
                self.assertEqual(json.loads(args[0])["utc"], "new")
            with patch.object(SensorOutput, "send", side_effect=OSError("unreachable")):
                self.assertFalse(output.send("new", "camera", values, None, {}))
            self.assertEqual(output.network_error, "unreachable")
        finally:
            output.close()

    def test_recording_rotates_and_disk_failure_does_not_abort_capture(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory)/"samples.jsonl"
            log = RollingLog(path, max_bytes=10, backups=2, reserve_bytes=0)
            for i in range(9):
                log.write(str(i)*6+"\n")
            files = list(Path(directory).glob("samples.jsonl*"))
            self.assertEqual(len(files), 3)
            self.assertLessEqual(sum(p.stat().st_size for p in files), 30)
            self.assertEqual(path.read_text(), "888888\n")
            with patch("service_runtime.shutil.disk_usage", side_effect=OSError("full")):
                log.write("new\n")
            self.assertEqual(log.error, "full")
            self.assertEqual(path.read_text(), "888888\n")
            log.retry_at = 0
            log.write("okay\n")
            self.assertIsNone(log.error)
            self.assertEqual(path.read_text(), "okay\n")

    def test_notify_lock_and_thermal_latch_survive_process_restart(self):
        with tempfile.TemporaryDirectory(dir="/tmp") as directory:
            base = Path(directory)
            with socket.socket(socket.AF_UNIX, socket.SOCK_DGRAM) as listener:
                address = str(base/"notify")
                listener.bind(address)
                listener.settimeout(1)
                with patch.dict(os.environ, NOTIFY_SOCKET=address):
                    with patch.object(Path, "read_text", return_value="boot-test"):
                        runtime = ServiceRuntime(base/"state", base/"run")
                    with self.assertRaises(RuntimeError):
                        ServiceRuntime(base/"state", base/"run")
                    runtime.heartbeat(dict(work_state="off", sequence=1))
                    self.assertIn(b"READY=1", listener.recv(1024))
                    status = json.loads((base/"run/status.json").read_text())
                    self.assertEqual(status["boot_id"], "boot-test")
                    runtime.heartbeat(dict(work_state="off", sequence=2))
                    self.assertEqual(listener.recv(1024), b"WATCHDOG=1\nSTATUS=Fresh camera frame; mode=off")
                    runtime.latch_thermal(70)
                    runtime.close()
                    self.assertEqual(listener.recv(1024), b"STOPPING=1")
                    with patch.object(Path, "read_text", return_value="boot-test"):
                        second = ServiceRuntime(base/"state", base/"run")
                    self.assertTrue(second.latch_path.exists())
                    second.close()


if __name__ == "__main__":
    unittest.main()
