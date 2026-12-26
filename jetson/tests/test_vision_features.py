import unittest

import cv2
import numpy as np

from vision_features import decode_yolo, letterbox, shape_features


class VisionTests(unittest.TestCase):
    def test_geometry_candidates_on_known_shapes(self):
        image = np.zeros((360, 480, 3), dtype=np.uint8)
        cv2.circle(image, (70, 70), 30, (255, 255, 255), -1)
        cv2.rectangle(image, (155, 40), (235, 100), (255, 255, 255), -1)
        cv2.fillPoly(image, [np.array([[330, 30], [285, 110], [375, 110]])], (255, 255, 255))
        cv2.ellipse(image, (100, 240), (60, 25), 0, 0, 360, (255, 255, 255), -1)
        metrics, details, _ = shape_features(image, (0, 0, 1, 1))
        self.assertEqual(metrics['round_candidates'], 1)
        self.assertEqual(metrics['triangles'], 1)
        self.assertEqual(metrics['rectangles'], 1)
        self.assertEqual(metrics['ellipses'], 1)
        self.assertEqual(len(details), 4)
        self.assertGreater(metrics['edge_density'], 0)

    def test_yolo_class_nms_masks_and_letterbox_geometry(self):
        frame = np.zeros((320, 640, 3), dtype=np.uint8)
        blob, geometry = letterbox(frame)
        self.assertEqual(blob.shape, (1, 3, 640, 640))
        self.assertEqual(geometry, (1.0, 0, 160))
        self.assertAlmostEqual(float(blob[0, 0, 0, 0]), 114/255, places=5)
        pred = np.zeros((1, 116, 3), dtype=np.float32)
        pred[0, :4, :] = np.array([[200, 200, 200], [300, 300, 300], [100, 100, 100], [80, 80, 80]])
        pred[0, 4, :2] = [.9, .8]
        pred[0, 5, 2] = .95
        pred[0, 84, :] = 1
        proto = np.ones((1, 32, 160, 160), dtype=np.float32)
        objects, masks = decode_yolo({'a':pred, 'b':proto}, geometry, frame.shape, {'0':'a', '1':'b'})
        self.assertEqual([o['label'] for o in objects], ['b', 'a'])
        self.assertEqual(objects[0]['xyxy'], [150, 100, 250, 180])
        self.assertEqual(int(masks[0].sum()), 8000)
        self.assertEqual(decode_yolo({'a':pred*0, 'b':proto}, geometry, frame.shape, {}), ([], []))


if __name__ == '__main__':
    unittest.main()
