"""YOLO11 segmentation postprocessing and uncalibrated geometric observations."""
import math

import cv2
import numpy as np


def letterbox(frame, size=640):
    height, width = frame.shape[:2]
    ratio = min(size / width, size / height)
    resized = (round(width * ratio), round(height * ratio))
    left, top = (size - resized[0]) // 2, (size - resized[1]) // 2
    canvas = np.full((size, size, 3), 114, dtype=np.uint8)
    canvas[top:top+resized[1], left:left+resized[0]] = cv2.resize(frame, resized)
    blob = cv2.cvtColor(canvas, cv2.COLOR_BGR2RGB).transpose(2, 0, 1)[None]
    return np.ascontiguousarray(blob, dtype=np.float32) / 255.0, (ratio, left, top)


def decode_yolo(outputs, geometry, frame_shape, names, confidence=.35, limit=20):
    """YOLO11 export with nms=False: 80 classes, 32 mask coefficients, xywh."""
    predictions = next((v for v in outputs.values() if v.ndim == 3), None)
    prototype = next((v for v in outputs.values() if v.ndim == 4), None)
    if predictions is None or prototype is None or predictions.shape[1] != 116 or prototype.shape[1] != 32:
        raise ValueError('Expected YOLO11-seg [1,116,N] and [1,32,H,W] outputs')
    rows = predictions[0].T.astype(np.float32)
    labels = rows[:, 4:84].argmax(axis=1)
    scores = rows[np.arange(len(rows)), 4 + labels]
    selected = np.flatnonzero(scores >= confidence)
    if not len(selected):
        return [], []
    boxes = rows[selected, :4].copy()
    boxes[:, :2] -= boxes[:, 2:] / 2
    kept = []
    # Class-wise NMS prevents overlapping different classes suppressing each other.
    for label in np.unique(labels[selected]):
        group = np.flatnonzero(labels[selected] == label)
        indices = cv2.dnn.NMSBoxes(boxes[group].tolist(), scores[selected[group]].tolist(), confidence, .5)
        kept.extend(group[np.asarray(indices, dtype=int).ravel()].tolist())
    kept = sorted(kept, key=lambda k: -scores[selected[k]])[:limit]
    ratio, pad_x, pad_y = geometry
    height, width = frame_shape[:2]
    objects, masks = [], []
    for k in kept:
        row = rows[selected[k]]
        x, y, w, h = boxes[k]
        bounds = np.array([x-pad_x, y-pad_y, x+w-pad_x, y+h-pad_y]) / ratio
        bounds[[0, 2]] = bounds[[0, 2]].clip(0, width)
        bounds[[1, 3]] = bounds[[1, 3]].clip(0, height)
        x0, y0, x1, y1 = bounds.astype(int)
        logits = (row[84:] @ prototype[0].reshape(32, -1)).reshape(prototype.shape[2:])
        # Zero logit is the 0.5 sigmoid threshold. Remove letterbox padding first.
        mask640 = cv2.resize(logits, (640, 640))
        crop = mask640[pad_y:pad_y+round(height*ratio), pad_x:pad_x+round(width*ratio)]
        mask = cv2.resize(crop, (width, height)) > 0
        box_mask = np.zeros((height, width), dtype=bool)
        box_mask[y0:y1, x0:x1] = mask[y0:y1, x0:x1]
        label = int(labels[selected[k]])
        objects.append(dict(class_id=label, label=names.get(str(label), names.get(label, str(label))),
                            confidence=round(float(scores[selected[k]]), 4),
                            xyxy=[int(x0), int(y0), int(x1), int(y1)],
                            area_fraction=round(float(box_mask.mean()), 6)))
        masks.append(box_mask)
    return objects, masks


def shape_features(frame, roi=(.2, .2, .6, .6)):
    height, width = frame.shape[:2]
    x, y, rw, rh = roi
    x0, y0, x1, y1 = int(x*width), int(y*height), int((x+rw)*width), int((y+rh)*height)
    crop = cv2.resize(frame[y0:y1, x0:x1], (480, 360))
    gray = cv2.cvtColor(crop, cv2.COLOR_BGR2GRAY)
    edges = cv2.Canny(cv2.GaussianBlur(gray, (5, 5), 1), 60, 140)
    contours, _ = cv2.findContours(edges, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    candidates = [c for c in contours if 30 <= cv2.contourArea(c) <= .2 * gray.size]
    candidates = sorted(candidates, key=cv2.contourArea, reverse=True)[:100]
    counts = dict(round_candidates=0, triangles=0, rectangles=0, ellipses=0, polygons=0)
    details = []
    annotated = frame.copy()
    for contour in candidates:
        area = cv2.contourArea(contour)
        perimeter = cv2.arcLength(contour, True)
        circularity = min(1.0, 4 * math.pi * area / max(perimeter*perimeter, 1))
        polygon = cv2.approxPolyDP(contour, .025*perimeter, True)
        (_, _), (a, b), _ = cv2.minAreaRect(contour)
        aspect = max(a, b) / max(1, min(a, b))
        extent = area / max(a*b, 1)
        if circularity >= .78 and aspect <= 1.3:
            kind = 'round_candidates'
        elif len(polygon) == 3 and cv2.isContourConvex(polygon):
            kind = 'triangles'
        elif len(polygon) == 4 and extent >= .75 and cv2.isContourConvex(polygon):
            kind = 'rectangles'
        elif len(contour) >= 5 and .45 <= circularity and 1.3 < aspect <= 4 and extent >= .65:
            kind = 'ellipses'
        else:
            kind = 'polygons'
        counts[kind] += 1
        details.append(dict(kind=kind, area_fraction=round(area/gray.size, 6),
                            circularity=round(circularity, 4), aspect=round(aspect, 4),
                            vertices=len(polygon)))
        mapped = contour.astype(np.float32)
        mapped[:, :, 0] = mapped[:, :, 0] * (x1-x0)/480 + x0
        mapped[:, :, 1] = mapped[:, :, 1] * (y1-y0)/360 + y0
        cv2.drawContours(annotated, [mapped.astype(np.int32)], -1, (255, 180, 0), 1)
    probabilities = np.bincount(gray.ravel(), minlength=256).astype(np.float64) / gray.size
    probabilities = probabilities[probabilities > 0]
    metrics = dict(**counts, edge_density=round(float((edges > 0).mean()), 6),
                   texture_entropy=round(float(-(probabilities*np.log2(probabilities)).sum()), 4),
                   mean_circularity=round(float(np.mean([d['circularity'] for d in details])), 4) if details else None)
    cv2.rectangle(annotated, (x0, y0), (x1, y1), (255, 180, 0), 2)
    return metrics, details, annotated


def annotate_objects(frame, objects, masks):
    for obj, mask in zip(objects, masks):
        frame[mask] = (frame[mask] * .65 + np.array([30, 210, 70]) * .35).astype(np.uint8)
        x0, y0, x1, y1 = obj['xyxy']
        cv2.rectangle(frame, (x0, y0), (x1, y1), (30, 210, 70), 2)
        cv2.putText(frame, f"{obj['label']} {obj['confidence']:.2f}", (x0, max(18, y0-6)),
                    cv2.FONT_HERSHEY_SIMPLEX, .6, (30, 210, 70), 2)
    return frame
