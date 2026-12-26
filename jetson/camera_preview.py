"""Read-only camera preview, bound to Jetson loopback for an SSH tunnel."""
from datetime import datetime, timezone
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import json
from threading import Lock, Thread
from time import monotonic
from urllib.parse import urlsplit

import cv2


PAGE = """<!doctype html><html lang="zh-Hant"><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Culture Loop 相機預覽</title>
<style>body{font:16px system-ui,sans-serif;background:#f4f2ed;color:#242424;
max-width:1100px;margin:24px auto;padding:0 20px}h1{font-size:24px;font-weight:600}
img{display:block;width:100%;height:auto;background:#242424;border-radius:8px}
#status{margin:12px 0;min-height:24px}small{color:#555}</style>
<h1>Culture Loop · USB 相機預覽</h1><div id="status">等待相機畫面…</div>
<img id="frame" alt="Jetson USB 相機實拍畫面">
<p><small>每秒更新一次。關閉此頁不會停止取像；連線恢復後會自動更新。</small></p>
<script>
const status=document.getElementById('status'),frame=document.getElementById('frame');
async function refresh(){
try{
const response=await fetch('/status.json',{cache:'no-store'});
if(!response.ok)throw Error('status');
const s=await response.json();
if(!s.sequence){status.textContent='等待相機畫面…';return;}
const stale=Date.now()-Date.parse(s.utc)>5000;
status.textContent=(stale?'影像暫停更新 · ':'影像持續更新 · ')+s.width+' × '+s.height+
' · '+new Date(s.utc).toLocaleTimeString('zh-TW')+' · 第 '+s.sequence+' 張預覽';
frame.src='/frame.jpg?sequence='+s.sequence;
}catch(e){status.textContent='預覽暫時斷線，正在等待重新連線…';}
finally{setTimeout(refresh,1000);}}
refresh();
</script></html>""".encode('utf-8')


class CameraPreview:
    def __init__(self, port):
        self._lock = Lock()
        self._jpeg = None
        self._status = {'sequence': 0}
        self._last_update = float('-inf')
        preview = self

        class Handler(BaseHTTPRequestHandler):
            def do_GET(self):
                path = urlsplit(self.path).path
                if path == '/':
                    body, kind, code = PAGE, 'text/html; charset=utf-8', 200
                elif path == '/status.json':
                    with preview._lock:
                        body = json.dumps(preview._status).encode('utf-8')
                    kind, code = 'application/json', 200
                elif path == '/frame.jpg':
                    with preview._lock:
                        body = preview._jpeg
                    if body is None:
                        body, kind, code = b'Waiting for a camera frame', 'text/plain', 503
                    else:
                        kind, code = 'image/jpeg', 200
                else:
                    body, kind, code = b'Not found', 'text/plain', 404
                self.send_response(code)
                self.send_header('Content-Type', kind)
                self.send_header('Content-Length', str(len(body)))
                self.send_header('Cache-Control', 'no-store')
                self.end_headers()
                try:
                    self.wfile.write(body)
                except (BrokenPipeError, ConnectionResetError):
                    pass

            def log_message(self, *_):
                pass

        self._server = ThreadingHTTPServer(('127.0.0.1', port), Handler)
        self.address = self._server.server_address
        self._thread = Thread(target=self._server.serve_forever, daemon=True)
        self._thread.start()

    def update(self, frame, temperatures, work_state, service=None):
        now = monotonic()
        if now - self._last_update < .5:
            return
        ok, jpeg = cv2.imencode('.jpg', frame, [cv2.IMWRITE_JPEG_QUALITY, 80])
        if not ok:
            raise RuntimeError('Cannot encode camera preview JPEG')
        height, width = frame.shape[:2]
        with self._lock:
            self._jpeg = jpeg.tobytes()
            self._status = dict(sequence=self._status['sequence'] + 1,
                                utc=datetime.now(timezone.utc).isoformat(),
                                width=width, height=height,
                                temperatures=dict(temperatures), work_state=work_state)
            if service is not None:
                self._status['service'] = dict(service)
        self._last_update = now

    def close(self):
        self._server.shutdown()
        self._server.server_close()
        self._thread.join(timeout=2)
