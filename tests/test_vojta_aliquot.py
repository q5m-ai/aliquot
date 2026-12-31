"""Exact checks on two finite blocks only; no test of the height inequality."""

import unittest

from aliquot import aliquot_sum, factorize
from aliquot.two_adic import _divisor_pair_sum


class VojtaAliquotTests(unittest.TestCase):
    def check_path(self, path):
        for n, successor in zip(path, path[1:]):
            self.assertEqual(aliquot_sum(n), successor)
            self.assertEqual(_divisor_pair_sum(n), successor)

    def test_two_declines_retain_part_of_the_rise(self):
        path = (108, 172, 136, 134, 70)
        self.check_path(path)
        x, first, second, third, last = path
        self.assertTrue(first > second > third > x > last)
        u, p, v = 2**2, 3, 3**3
        self.assertEqual(x, u * v)
        m, c, k = 1, 0, 0
        for z, successor in ((first, second), (second, third)):
            (two, a), (q, e) = factorize(z)
            self.assertEqual((two, e), (2, 1))
            self.assertGreaterEqual(a, 2)
            multiplier = 2**a - 1
            shift = 2**(a + 1) - 1
            self.assertEqual(multiplier * q + shift, successor)
            # (4) and the nonzero remainder that prevents cancellation.
            k += a
            m, c = multiplier * m, multiplier * c + 2**k * shift
            self.assertEqual(c % multiplier, 2**k % multiplier)
            self.assertNotEqual(c % m, 0)
            self.assertEqual(2**k * successor, m * first + c)
            # (5), compared with the independently summed orbit above.
            self.assertEqual(
                (p - 1) * 2**k * successor,
                m * ((p + 1) * u * v - p * v - 2 * u + 1) + (p - 1) * c,
            )
        self.assertEqual((m, c, k), (21, 676, 5))

    def test_one_copy_of_two_can_cancel_the_constant(self):
        self.check_path((80, 106, 56))
        self.assertEqual(factorize(106), [(2, 1), (53, 1)])
        self.assertEqual(106, 7 * 2**4 - 6)
        self.assertEqual(106 // 2 + 3, 7 * 2**3)
        self.assertEqual(7 * 2**3, 56)
