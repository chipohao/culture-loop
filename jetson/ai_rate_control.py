"""Bounded AI-rate feedback and frame scheduling, independent of CUDA/OpenCV."""
from collections import deque
import math


class TemperatureRateController:
    """PI control of inference rate; cooling is passive and targets may be unreachable."""
    maximum = 15.0
    kp = 6.0
    ki = 0.12

    def __init__(self):
        self.reset()

    def reset(self):
        self.integral = 0.0
        self.last = None
        self.filtered_c = None
        self.rate = 0.0
        self.error_c = None
        self.limit = 'none'

    def update(self, now, temperature_c, target_c):
        if self.last is not None and now - self.last < 1.0:
            return self.rate
        dt = min(2.0, max(0.0, now - self.last)) if self.last is not None else 0.0
        self.last = now
        if self.filtered_c is None:
            self.filtered_c = temperature_c
        else:
            self.filtered_c += (1 - math.exp(-dt / 10.0)) * (temperature_c - self.filtered_c)
        self.error_c = target_c - temperature_c
        error = target_c - self.filtered_c
        if abs(error) < .10:
            error = 0.0
        proposed = self.integral + self.ki * error * dt
        raw = self.kp * error + proposed
        # Conditional integration prevents unreachable targets accumulating windup.
        if 0 <= raw <= self.maximum or (raw > self.maximum and error < 0) or (raw < 0 and error > 0):
            self.integral = proposed
        raw = self.kp * error + self.integral
        self.rate = min(self.maximum, max(0.0, raw))
        self.limit = 'high' if raw >= self.maximum else 'low' if raw <= 0 else 'none'
        return self.rate


class InferenceSchedule:
    """At most one inference per new frame, without timer-drift halving the rate."""
    def __init__(self):
        self.next_due = None
        self.last_rate = 0.0

    def due(self, now, rate):
        if rate <= 0:
            self.next_due = None
            self.last_rate = 0.0
            return False
        period = 1.0 / rate
        if self.next_due is None:
            self.next_due = now
        elif rate != self.last_rate:
            # Preserve fractional progress while changing the period.
            remaining = max(0.0, self.next_due - now)
            self.next_due = now + min(1.0, remaining * self.last_rate) * period
        self.last_rate = rate
        if now < self.next_due:
            return False
        self.next_due += period
        if self.next_due <= now:
            self.next_due = now + min(period, .000001)
        return True


class RateMeter:
    def __init__(self, started, window=5.0):
        self.started = started
        self.window = window
        self.events = deque()
        self.total = 0

    def mark(self, now):
        self.events.append(now)
        self.total += 1

    def rate(self, now):
        while self.events and self.events[0] <= now - self.window:
            self.events.popleft()
        return len(self.events) / max(1.0, min(self.window, now - self.started))
