import argparse
import tempfile
import unittest
from unittest.mock import patch
from pathlib import Path
import numpy as np
from cultureloop_camera import observe, optical_proxy, roi_arg, thermal_readings, save_snapshot

class ObservationTests(unittest.TestCase):
    def test_darkening_and_reference_compensation(self):
        baseline = dict(sample=100, reference=200)
        self.assertAlmostEqual(optical_proxy(50, 200, baseline), .30103, places=5)
        self.assertAlmostEqual(optical_proxy(50, 100, baseline), 0)
        self.assertIsNone(optical_proxy(0, 200, baseline))
        self.assertIsNone(optical_proxy(100, None, baseline))

    def test_motion_and_color(self):
        frame = np.full((100, 200, 3), 100, dtype=np.uint8)
        first, previous, bounds = observe(frame, (0, 0, .5, 1))
        self.assertEqual(bounds, (0, 0, 100, 100))
        self.assertEqual(first['brightness'], 100)
        self.assertIsNone(first['motion'])
        second, _, _ = observe(frame // 2, (0, 0, .5, 1), previous)
        self.assertAlmostEqual(second['motion'], 50/255)

    def test_thermal_identity_and_bad_sensor(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            for name, label, val in [('thermal_zone0','cpu-thermal','45000'), ('thermal_zone1','gpu-thermal','52000'),('thermal_zone2','bad','oops')]:
                z=root/name; z.mkdir(); (z/'type').write_text(label); (z/'temp').write_text(val)
            self.assertEqual(thermal_readings(root), {'thermal_zone0:cpu-thermal':45,'thermal_zone1:gpu-thermal':52})

    def test_invalid_roi(self):
        for value in ['0,0,2,1','nan,0,1,1','0,0,0,1']:
            with self.assertRaises(argparse.ArgumentTypeError):
                roi_arg(value)

    def test_inactive_thermal_zone_keeps_readable_sensors(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            for name, label, val in [('thermal_zone0','cpu-thermal','45000'),
                                     ('thermal_zone2','cv0-thermal','')]:
                z=root/name; z.mkdir(); (z/'type').write_text(label); (z/'temp').write_text(val)
            read_bytes = Path.read_bytes
            def read_sensor(path):
                return None if path.parent.name == 'thermal_zone2' else read_bytes(path)
            with patch.object(Path, 'read_bytes', read_sensor):
                self.assertEqual(thermal_readings(root), {'thermal_zone0:cpu-thermal':45})

    def test_snapshot_write_failure_is_reported(self):
        with tempfile.TemporaryDirectory() as folder:
            with patch('cultureloop_camera.cv2.imwrite', return_value=False):
                with self.assertRaisesRegex(RuntimeError, 'Cannot save snapshot'):
                    save_snapshot(Path(folder), 3, np.zeros((10, 10, 3), dtype=np.uint8))

if __name__ == '__main__':
    unittest.main()
