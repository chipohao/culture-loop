#!/usr/bin/env python3
"""USB video observations and bounded CPU workload; no calibrated turbidity claims."""
import argparse
import csv
import json
import math
from pathlib import Path
import time
from datetime import datetime, timezone

import cv2
import numpy as np
from camera_preview import CameraPreview
from osc_output import SensorOutput
from workload_control import WorkloadControl
from ai_rate_control import InferenceSchedule, RateMeter


def thermal_readings(root=Path('/sys/class/thermal')):
    values = {}
    for zone in root.glob('thermal_zone*'):
        try:
            label = (zone / 'type').read_text().strip()
            # Inactive Jetson zones can return no bytes (EAGAIN); text-mode
            # reading then raises a decoder TypeError on system Python 3.10.
            raw = (zone / 'temp').read_bytes()
            if not raw:
                continue
            value = float(raw) / 1000
            if math.isfinite(value):
                values[f'{zone.name}:{label}'] = value
        except (OSError, ValueError):
            continue
    return values


def roi_pixels(frame, roi):
    h, w = frame.shape[:2]
    x, y, rw, rh = roi
    x0, y0 = int(x*w), int(y*h)
    x1, y1 = min(w, int((x+rw)*w)), min(h, int((y+rh)*h))
    if x1 <= x0 or y1 <= y0:
        raise ValueError('ROI has no pixels at this resolution')
    return frame[y0:y1, x0:x1], (x0, y0, x1, y1)


def observe(frame, roi, previous=None):
    crop, bounds = roi_pixels(frame, roi)
    crop = cv2.resize(crop, (160, 120), interpolation=cv2.INTER_AREA)
    gray = cv2.cvtColor(crop, cv2.COLOR_BGR2GRAY)
    hsv = cv2.cvtColor(crop, cv2.COLOR_BGR2HSV)
    mean = float(gray.mean())
    std = float(gray.std())
    values = dict(brightness=mean, contrast=std/max(mean, 1.0),
                  saturation=float(hsv[:, :, 1].mean()),
                  blue=float(crop[:, :, 0].mean()), green=float(crop[:, :, 1].mean()),
                  red=float(crop[:, :, 2].mean()),
                  clipped_fraction=float(((gray <= 3) | (gray >= 252)).mean()),
                  motion=float(cv2.absdiff(gray, previous).mean())/255 if previous is not None else None)
    return values, gray, bounds


def optical_proxy(sample, reference, baseline):
    """Log brightness ratio vs baseline; uncalibrated, may be negative."""
    if not baseline or reference is None:
        return None
    if min(sample, reference, baseline['sample'], baseline['reference']) <= 3:
        return None
    ratio = (sample/reference) / (baseline['sample']/baseline['reference'])
    return -math.log10(ratio)


def acceptable_optics(sample, reference):
    return (
        reference is not None
        and max(sample['clipped_fraction'], reference['clipped_fraction']) <= .02
        and min(sample['brightness'], reference['brightness']) > 3
    )


def save_baseline(run, sample, reference, roi, reference_roi):
    if not acceptable_optics(sample, reference):
        print('Baseline rejected: provide a reference ROI and adjust exposure/lighting.')
        return None
    baseline = dict(sample=sample['brightness'], reference=reference['brightness'], roi=list(roi),
                    reference_roi=list(reference_roi), utc=datetime.now(timezone.utc).isoformat())
    path = run / 'baseline.json'
    path.write_text(json.dumps(baseline, indent=2))
    print(f'Baseline saved: {path}')
    return baseline


def save_snapshot(run, elapsed, frame):
    path = run / f'snapshot_{elapsed:.1f}.jpg'
    if not cv2.imwrite(str(path), frame):
        raise RuntimeError(f'Cannot save snapshot: {path}')
    return path


def roi_arg(value):
    try:
        vals = tuple(float(v) for v in value.split(','))
    except ValueError:
        raise argparse.ArgumentTypeError('Use x,y,width,height in normalized 0..1 coordinates')
    if len(vals) != 4 or not all(math.isfinite(v) for v in vals):
        raise argparse.ArgumentTypeError('ROI needs four finite values')
    x, y, w, h = vals
    if min(x, y) < 0 or min(w, h) <= 0 or x+w > 1 or y+h > 1:
        raise argparse.ArgumentTypeError('ROI must fit within 0..1')
    return vals


def osc_destination(value):
    host, sep, port = value.rpartition(':')
    if not sep or not host or ':' in host or not port.isdecimal() or not 1 <= int(port) <= 65535:
        raise argparse.ArgumentTypeError('Use HOST:PORT, for example 127.0.0.1:9134')
    return host, int(port)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--device', default='/dev/video0', help='USB V4L2 device; use a /dev/v4l/by-id path when possible')
    ap.add_argument('--video', help='Recorded video for offline verification; disables extra workload')
    ap.add_argument('--width', type=int, default=1280)
    ap.add_argument('--height', type=int, default=720)
    ap.add_argument('--fps', type=float, default=15)
    ap.add_argument('--fourcc', default='MJPG')
    ap.add_argument('--roi', type=roi_arg, default=(.2, .2, .6, .6))
    ap.add_argument('--reference-roi', type=roi_arg, help='Stable illuminated reference outside the liquid; normalized rectangle')
    ap.add_argument('--work-ms', type=float, default=0, help='Extra CPU image processing budget per frame, 0..100 ms')
    ap.add_argument('--pause-at-c', type=float, default=75, help='Pause extra workload at this highest reported thermal-zone temperature')
    ap.add_argument('--duration', type=float, default=0, help='Seconds; 0 means until q / Ctrl-C')
    ap.add_argument('--headless', action='store_true')
    ap.add_argument('--preview-port', type=int, default=0,
                    help='Optional loopback web preview port, 1024..65535; use an SSH tunnel from the Mac')
    ap.add_argument('--snapshot-after', type=float,
                    help='Save one annotated JPEG after this many seconds; also works headless')
    ap.add_argument('--output', type=Path, default=Path('runs'))
    ap.add_argument('--baseline', type=Path, help='Load saved baseline; camera geometry/settings must match')
    ap.add_argument('--save-baseline-after', type=float,
                    help='Try saving a baseline after this many seconds, including in headless mode')
    ap.add_argument('--osc-to', type=osc_destination, help='Send live readings via OSC/UDP to HOST:PORT')
    ap.add_argument('--control-bind', type=osc_destination,
                    help='Listen for OSC control on this local IP:PORT; only accept the --osc-to host')
    ap.add_argument('--ai-engine', type=Path, help='Optional fixed-shape SqueezeNet TensorRT engine')
    ap.add_argument('--ai-fps', type=float, default=1,
                    help='Local GPU inference rate, 0..15; remote control starts off and overrides this')
    args = ap.parse_args()
    if not 0 <= args.work_ms <= 100 or not math.isfinite(args.work_ms):
        ap.error('--work-ms must be 0..100')
    if not 0 < args.fps <= 120 or args.width < 16 or args.height < 16 or len(args.fourcc) != 4:
        ap.error('Invalid camera dimensions, fps or fourcc')
    if not math.isfinite(args.duration) or args.duration < 0 or not 20 <= args.pause_at_c <= 90:
        ap.error('Invalid duration or pause temperature')
    if args.preview_port and not 1024 <= args.preview_port <= 65535:
        ap.error('--preview-port must be 0 (disabled) or 1024..65535')
    if args.snapshot_after is not None and (not math.isfinite(args.snapshot_after) or args.snapshot_after < 0):
        ap.error('--snapshot-after must be finite and >= 0')
    if args.save_baseline_after is not None:
        if not math.isfinite(args.save_baseline_after) or args.save_baseline_after < 0:
            ap.error('Invalid baseline delay')
        if not args.reference_roi:
            ap.error('--save-baseline-after requires --reference-roi')
    if args.reference_roi:
        x,y,w,h = args.roi
        a,b,c,d = args.reference_roi
        if max(x,a) < min(x+w,a+c) and max(y,b) < min(y+h,b+d):
            ap.error('Sample and reference ROIs must not overlap')
    if args.video:
        args.work_ms = 0
    if args.control_bind and (not args.osc_to or args.video or args.work_ms):
        ap.error('--control-bind requires --osc-to and a live camera, with --work-ms 0')
    if not math.isfinite(args.ai_fps) or not 0 <= args.ai_fps <= 15:
        ap.error('--ai-fps must be 0..15')
    baseline = json.loads(args.baseline.read_text()) if args.baseline else None
    if baseline and (baseline.get('roi') != list(args.roi) or baseline.get('reference_roi') != (list(args.reference_roi) if args.reference_roi else None)):
        ap.error('Baseline ROIs differ from this session')
    run = args.output / datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%S_%fZ')
    run.mkdir(parents=True)
    cap = None
    log_file = None
    preview = None
    output = None
    control = None
    inference = None
    ai_baseline = None
    ai_values = None
    last_inference = float('-inf')
    osc_error = False
    baseline_due = args.save_baseline_after
    snapshot_saved = False
    started = time.monotonic()
    ai_schedule = InferenceSchedule()
    ai_meter = RateMeter(started)
    frame_meter = RateMeter(started)
    previous = None
    temps = {}
    last_thermal = -10
    last_log = -10
    enabled = args.work_ms > 0
    thermal_latched = False
    workload = np.random.default_rng(0).integers(0, 256, (720, 1280), dtype=np.uint8)
    try:
        if args.video:
            cap = cv2.VideoCapture(args.video)
        else:
            cap = cv2.VideoCapture(args.device, cv2.CAP_V4L2)
            cap.set(cv2.CAP_PROP_FOURCC, cv2.VideoWriter_fourcc(*args.fourcc))
            cap.set(cv2.CAP_PROP_FRAME_WIDTH, args.width)
            cap.set(cv2.CAP_PROP_FRAME_HEIGHT, args.height)
            cap.set(cv2.CAP_PROP_FPS, args.fps)
        if not cap.isOpened():
            raise RuntimeError('Cannot open camera/video. Check device and supported formats with v4l2-ctl.')
        cv2.setNumThreads(2)
        metadata = vars(args).copy()
        metadata.update(opencv=cv2.__version__, actual_width=cap.get(cv2.CAP_PROP_FRAME_WIDTH),
                        actual_height=cap.get(cv2.CAP_PROP_FRAME_HEIGHT), actual_fps=cap.get(cv2.CAP_PROP_FPS),
                        workload_backend='CPU/OpenCV or TensorRT inference rate; exclusive remote modes',
                        ai_rate_window_s=5,
                        ai_feedback=dict(kp=6.0, ki=.12, filter_s=10, deadband_c=.10,
                                         maximum_fps=15, update_s=1))
        (run/'session.json').write_text(json.dumps(metadata, indent=2, default=str))
        if args.preview_port:
            preview = CameraPreview(args.preview_port)
            print(f'Preview on Jetson loopback: http://127.0.0.1:{args.preview_port}/ (forward with SSH)')
        if args.osc_to:
            output = SensorOutput(args.osc_to)
            print(f'OSC destination: {output.destination[0]}:{output.destination[1]}')
        if args.control_bind:
            control = WorkloadControl(args.control_bind, output.destination[0])
        if args.ai_engine:
            from inference import TensorRTInference, image_blob
            inference = TensorRTInference(args.ai_engine)
        fields = ['utc', 'elapsed_s', 'processing_fps', 'brightness', 'contrast', 'saturation', 'blue', 'green', 'red', 'clipped_fraction', 'motion', 'reference_brightness', 'relative_attenuation', 'extra_work_ms', 'work_iterations', 'work_state', 'temperatures_json', 'control_json', 'ai_json']
        log_file = (run/'observations.csv').open('w', newline='')
        writer = csv.DictWriter(log_file, fieldnames=fields)
        writer.writeheader()
        print(f'Output: {run}')
        print('Stop: Ctrl-C' if args.headless else 'Keys: q quit, b save baseline, s snapshot, l toggle extra workload (off after trip)')
        while True:
            tick = time.monotonic()
            elapsed = tick-started
            if args.duration and elapsed >= args.duration:
                break
            ok, frame = cap.read()
            if not ok or frame is None:
                if args.video:
                    break
                raise RuntimeError('USB camera stopped delivering frames; extra workload stopped. Check cable and restart.')
            frame_meter.mark(time.monotonic())
            if elapsed-last_thermal >= 1:
                temps = thermal_readings()
                last_thermal = elapsed
            hottest = max(temps.values(), default=None)
            if hottest is not None and hottest >= args.pause_at_c:
                thermal_latched = True
            budget = args.work_ms if enabled else 0
            requested_ai_fps = args.ai_fps
            tj_c = next((v for k, v in temps.items() if k.endswith(':tj-thermal')), None)
            if control:
                control.poll(time.monotonic())
                budget, requested_ai_fps = control.outputs(time.monotonic(), tj_c)
            temperature_ok = tj_c is not None and math.isfinite(tj_c)
            allowed = budget > 0 and temperature_ok and not thermal_latched
            state = control.state if control else 'on' if allowed else 'off'
            if thermal_latched:
                state = 'thermal_pause'
            elif (budget > 0 or requested_ai_fps > 0) and not temperature_ok:
                state = 'no_temperature'
            applied_ai_fps = requested_ai_fps if inference and temperature_ok and not thermal_latched else 0.0
            values, previous, bounds = observe(frame, args.roi, previous)
            ref = observe(frame, args.reference_roi)[0] if args.reference_roi else None
            if baseline_due is not None and elapsed >= baseline_due:
                new_baseline = save_baseline(run, values, ref, args.roi, args.reference_roi)
                baseline = new_baseline or baseline
                baseline_due = None
            proxy = optical_proxy(values['brightness'], ref['brightness'], baseline) if acceptable_optics(values, ref) else None
            if ai_schedule.due(time.monotonic(), applied_ai_fps):
                inference_start = time.monotonic()
                result = inference(image_blob(roi_pixels(frame, args.roi)[0])).reshape(-1).copy()
                if not np.isfinite(result).all():
                    raise RuntimeError('The inference model returned non-finite values')
                if ai_baseline is None:
                    ai_baseline = result.copy()
                norm = float(np.linalg.norm(result) * np.linalg.norm(ai_baseline))
                distance = float(np.clip(1 - np.dot(result, ai_baseline) / norm, 0, 2)) if norm > 0 else None
                ai_values = dict(scene_distance=round(distance, 6) if distance is not None else None,
                                 inference_ms=round((time.monotonic() - inference_start) * 1000, 3))
                last_inference = time.monotonic()
                ai_meter.mark(last_inference)
            # Bound CPU work per frame without changing clocks or fans.
            work_start = time.monotonic()
            iterations = 0
            if allowed:
                while (time.monotonic()-work_start)*1000 < budget:
                    workload = cv2.GaussianBlur(workload, (15, 15), 2)
                    workload = cv2.Laplacian(workload, cv2.CV_8U)
                    iterations += 1
            work_elapsed = (time.monotonic()-work_start)*1000 if allowed else 0
            x0,y0,x1,y1 = bounds
            cv2.rectangle(frame,(x0,y0),(x1,y1),(0,255,0),2)
            if args.reference_roi:
                _, (a,b,c,d) = roi_pixels(frame, args.reference_roi)
                cv2.rectangle(frame,(a,b),(c,d),(255,200,0),2)
            lines = [f'Culture Loop USB | CPU extra work: {state} {work_elapsed:.1f} ms',
                     f'Brightness {values["brightness"]:.1f} | Contrast {values["contrast"]:.3f}',
                     f'Relative attenuation: {proxy:.4f}' if proxy is not None else 'Relative attenuation: -- (reference ROI + baseline needed)',
                     'Image proxy only; not NTU, OD600 or cell count',
                     f'Highest thermal zone: {hottest:.1f} C' if hottest is not None else 'Thermal sensors unavailable; extra workload disabled']
            for n,line in enumerate(lines):
                cv2.putText(frame,line,(12,25+n*25),cv2.FONT_HERSHEY_SIMPLEX,.52,(0,255,0),1,cv2.LINE_AA)
            if args.snapshot_after is not None and not snapshot_saved and elapsed >= args.snapshot_after:
                path = save_snapshot(run, elapsed, frame)
                snapshot_saved = True
                print(f'Snapshot saved: {path}')
            if preview:
                preview.update(frame, temps, state)
            if elapsed-last_log >= 1:
                utc = datetime.now(timezone.utc).isoformat()
                work = control.status(work_elapsed, state) if control else dict(mode='local', value=budget, actual_ms=round(work_elapsed,3), state=state)
                sample_time = time.monotonic()
                ai_state = state if control else 'local'
                if not inference:
                    ai_state = 'no_engine'
                elif thermal_latched:
                    ai_state = 'thermal_pause'
                elif not temperature_ok:
                    ai_state = 'no_temperature'
                ai_sample = dict(
                    scene_distance=ai_values['scene_distance'] if ai_values and applied_ai_fps > 0 else None,
                    inference_ms=ai_values['inference_ms'] if ai_values and applied_ai_fps > 0 else None,
                    age_s=round(sample_time-last_inference, 3) if ai_values else None,
                    enabled=applied_ai_fps > 0, state=ai_state,
                    requested_fps=round(requested_ai_fps, 3), applied_fps=round(applied_ai_fps, 3),
                    effective_fps=round(ai_meter.rate(sample_time), 3), total_inferences=ai_meter.total,
                    capture_fps=round(frame_meter.rate(sample_time), 3))
                writer.writerow(dict(utc=utc, elapsed_s=round(elapsed,3),
                                     processing_fps=round(1/max(time.monotonic()-tick,1e-6),2), **values,
                                     reference_brightness=ref['brightness'] if ref else None, relative_attenuation=proxy,
                                     extra_work_ms=round(work_elapsed,2), work_iterations=iterations,
                                     work_state=state, temperatures_json=json.dumps(temps),
                                     control_json=json.dumps(work), ai_json=json.dumps(ai_sample)))
                log_file.flush()
                if output:
                    try:
                        output.send(utc, 'video' if args.video else 'camera', values, proxy, temps, work, ai_sample)
                        osc_error = False
                    except OSError as exc:
                        if not osc_error:
                            print(f'OSC send failed: {exc}')
                        osc_error = True
                last_log=elapsed
            key = -1
            if not args.headless:
                cv2.imshow('Culture Loop USB',frame)
                key=cv2.waitKey(1)&0xff
            if key == ord('q'):
                break
            if key == ord('l'):
                if not control:
                    enabled=not enabled
            if key == ord('s'):
                save_snapshot(run, elapsed, frame)
            if key == ord('b'):
                new_baseline = save_baseline(run, values, ref, args.roi, args.reference_roi)
                baseline = new_baseline or baseline
            if not args.video:
                time.sleep(max(0,1/args.fps-(time.monotonic()-tick)))
    except KeyboardInterrupt:
        pass
    except (RuntimeError, OSError, cv2.error) as exc:
        print(f'Error: {exc}')
        return 1
    finally:
        if control is not None:
            control.close()
        if inference is not None:
            inference.close()
        if output is not None:
            output.close()
        if preview is not None:
            preview.close()
        if cap is not None:
            cap.release()
        if log_file:
            log_file.close()
        if not args.headless:
            cv2.destroyAllWindows()
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
