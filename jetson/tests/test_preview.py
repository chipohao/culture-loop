import json
import unittest
from unittest.mock import patch
from urllib.error import HTTPError
from urllib.request import urlopen

import cv2
import numpy as np

from camera_preview import CameraPreview


class PreviewTests(unittest.TestCase):
    def test_loopback_preview_serves_current_image_and_sensor_state(self):
        preview = CameraPreview(0)
        base = f'http://127.0.0.1:{preview.address[1]}'
        try:
            self.assertEqual(preview.address[0], '127.0.0.1')
            with urlopen(base + '/', timeout=2) as response:
                self.assertEqual(response.headers['Content-Type'], 'text/html; charset=utf-8')
                self.assertIn('相機預覽', response.read().decode('utf-8'))
            with self.assertRaises(HTTPError) as waiting:
                urlopen(base + '/frame.jpg', timeout=2)
            self.assertEqual(waiting.exception.code, 503)
            frame = np.full((60, 100, 3), 100, dtype=np.uint8)
            with patch('camera_preview.monotonic', side_effect=[1, 2]):
                preview.update(frame, {'thermal_zone0:cpu-thermal':45}, 'off')
                preview.update(frame // 2, {'thermal_zone0:cpu-thermal':46}, 'off')
            with urlopen(base + '/status.json', timeout=2) as response:
                status = json.load(response)
            self.assertEqual(status['sequence'], 2)
            self.assertEqual(status['temperatures']['thermal_zone0:cpu-thermal'], 46)
            self.assertEqual(status['work_state'], 'off')
            with urlopen(base + '/frame.jpg?sequence=2', timeout=2) as response:
                self.assertEqual(response.headers['Content-Type'], 'image/jpeg')
                self.assertEqual(response.headers['Cache-Control'], 'no-store')
                decoded = cv2.imdecode(np.frombuffer(response.read(), dtype=np.uint8), cv2.IMREAD_COLOR)
            self.assertEqual(decoded.shape, frame.shape)
            self.assertAlmostEqual(float(decoded.mean()), 50, delta=2)
            with self.assertRaises(HTTPError) as missing:
                urlopen(base + '/not-a-file', timeout=2)
            self.assertEqual(missing.exception.code, 404)
        finally:
            preview.close()


if __name__ == '__main__':
    unittest.main()
