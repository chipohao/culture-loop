import math
import unittest

from ai_rate_control import InferenceSchedule, RateMeter, TemperatureRateController
from osc_output import encode_message
from workload_control import WorkloadControl


class AIRateTests(unittest.TestCase):
    def test_schedule_tracks_rate_with_jitter_and_never_catches_up_in_a_burst(self):
        for requested in (1, 5, 15):
            schedule = InferenceSchedule()
            times = [i / 15 + .002 * math.sin(i) for i in range(900)]
            count = sum(schedule.due(t, requested) for t in times)
            self.assertLessEqual(abs(count / 60 - requested), .1)
        schedule.due(1000, 15)
        self.assertFalse(schedule.due(1000, 15))
        self.assertFalse(schedule.due(1001, 0))
        self.assertTrue(schedule.due(1002, 1))

    def test_rate_meter_uses_completed_events_and_expires_them(self):
        meter = RateMeter(0)
        for i in range(30):
            meter.mark(i / 5 + .01)
        self.assertEqual(meter.rate(6), 5)
        self.assertEqual(meter.total, 30)
        self.assertEqual(meter.rate(11), 0)

    def test_feedback_limits_and_anti_windup(self):
        feedback = TemperatureRateController()
        for t in range(600):
            self.assertEqual(feedback.update(t, 40, 60), 15)
        self.assertEqual(feedback.integral, 0)
        self.assertEqual(feedback.limit, 'high')
        feedback.reset()
        for t in range(60):
            self.assertEqual(feedback.update(t, 50, 45), 0)
        self.assertEqual(feedback.limit, 'low')
        feedback.reset()
        first = feedback.update(0, 45, 46)
        later = feedback.update(1, 45, 46)
        self.assertGreater(later, first)
        self.assertEqual(feedback.update(1.5, 45, 46), later)

    def test_remote_ai_rate_is_exclusive_leased_and_temperature_guarded(self):
        control = WorkloadControl(('127.0.0.1', 0), '127.0.0.1')
        try:
            for i, value in enumerate((1.0, 5.0, 15.0)):
                self.assertTrue(control.accept(encode_message('/control/set', 'test', i, 'ai_fps', value), '127.0.0.1', i))
                self.assertEqual(control.outputs(i, 45), (0, value))
            self.assertFalse(control.accept(encode_message('/control/set', 'test', 3, 'ai_fps', 16.0), '127.0.0.1', 3))
            self.assertEqual(control.outputs(3, None), (0, 0))
            self.assertEqual(control.state, 'no_temperature')
            self.assertEqual(control.outputs(7, 45), (0, 0))
            self.assertEqual(control.state, 'timeout')
            self.assertTrue(control.accept(encode_message('/control/set', 'test', 4, 'ai_target', 46.0), '127.0.0.1', 8))
            cpu, rate = control.outputs(8, 45)
            self.assertEqual(cpu, 0)
            self.assertGreater(rate, 0)
            self.assertTrue(control.accept(encode_message('/control/set', 'test', 5, 'off', 0), '127.0.0.1', 9))
            self.assertEqual(control.outputs(9, 45), (0, 0))
            self.assertTrue(control.accept(encode_message('/control/set', 'test', 6, 'ai_fps', 15), '127.0.0.1', 10))
            self.assertTrue(control.accept(encode_message('/control/set', 'max-stop', 1, 'off', 0), '127.0.0.1', 11))
            self.assertEqual(control.outputs(11, 45), (0, 0))
        finally:
            control.close()


if __name__ == '__main__':
    unittest.main()
