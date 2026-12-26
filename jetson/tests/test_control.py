import socket
import select
import unittest

from osc_output import encode_message, decode_message
from workload_control import WorkloadControl


class ControlTests(unittest.TestCase):
    def setUp(self):
        self.control = WorkloadControl(('127.0.0.1', 0), '127.0.0.1')

    def tearDown(self):
        self.control.close()

    def request(self, seq=1, mode='load', value=20.0, client='test', now=0, peer='127.0.0.1'):
        packet = encode_message('/control/set', client, seq, mode, value)
        return self.control.accept(packet, peer, now)

    def test_osc_standard_bytes_and_decode(self):
        packet = encode_message('/x', 1, 1.0, 'ok')
        self.assertTrue(packet.endswith(b',ifs\0\0\0\0\0\0\0\x01\x3f\x80\0\0ok\0\0'))
        self.assertEqual(decode_message(packet), ('/cultureloop/jetson/x', [1, 1.0, 'ok']))

    def test_timeout_and_old_packets_do_not_renew_lease(self):
        self.assertTrue(self.request())
        self.assertEqual(self.control.budget(4, 45), 20)
        self.assertFalse(self.request(now=4))
        self.assertEqual(self.control.budget(5, 45), 0)
        self.assertEqual(self.control.state, 'timeout')
        self.assertFalse(self.request(now=6))
        self.assertTrue(self.request(seq=2, now=6))

    def test_wrong_sender_invalid_packets_and_competing_controller(self):
        self.assertFalse(self.request(peer='127.0.0.2'))
        for packet in (b'bad', b'/x\0\0,fff', b'/x\0\0,f\0\0'):
            self.assertFalse(self.control.accept(packet, '127.0.0.1', 0))
        for value in (float('nan'), float('inf'), -1.0, 41.0):
            self.assertFalse(self.request(value=value))
        self.assertTrue(self.request())
        self.assertFalse(self.request(client='another', now=1))
        self.assertTrue(self.request(client='another', now=6))

    def test_target_hysteresis_and_missing_temperature(self):
        self.assertTrue(self.request(mode='target', value=47.0))
        self.assertEqual(self.control.budget(0, 46.5), 40)
        self.assertEqual(self.control.budget(1, 47.1), 40)
        self.assertEqual(self.control.budget(2, 47.3), 0)
        self.assertEqual(self.control.budget(3, 47.0), 0)
        self.assertEqual(self.control.budget(4, None), 0)
        self.assertEqual(self.control.state, 'no_temperature')

    def test_real_udp_input(self):
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sender:
            sender.sendto(encode_message('/control/set', 'test', 1, 'load', 10.0), self.control.socket.getsockname())
        self.assertTrue(select.select([self.control.socket], [], [], 1)[0])
        self.control.poll(0)
        self.assertEqual(self.control.budget(0, 45), 10)


if __name__ == '__main__':
    unittest.main()
