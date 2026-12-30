"""Exact finite arithmetic. The separate FLINT run proves the large prime labels."""

from itertools import product
from math import gcd, prod
import unittest

from aliquot import aliquot_sum
from aliquot.two_adic import _divisor_pair_sum
from research.certificates import suppliers_276 as data


def divisor_sum(factors):
    """Enumerate all divisors from the supplied labels, not Euler factors."""
    powers = [[p**i for i in range(e + 1)] for p, e in factors]
    return sum(prod(ds) for ds in product(*powers))


CORE = ((2, 1), (3, 4), (11, 1))
KNOWN = CORE + tuple((p, 1) for p in data.OUTSIDE)


class Supplier276Tests(unittest.TestCase):
    def test_current_source_and_forced_cofactor_residues(self):
        self.assertEqual(data.N, data.D * data.C)
        self.assertEqual((len(str(data.N)), len(str(data.C))), (216, 134))
        self.assertEqual(gcd(data.D, data.C), 1)
        self.assertNotEqual(pow(2, data.C - 1, data.C), 1)  # compositeness witness
        self.assertEqual(divisor_sum(KNOWN), 1782 * data.K)
        for p, e in zip(data.OUTSIDE, (0, 0, 3, 1), strict=True):
            self.assertEqual((p + 1) % 3**e, 0)
            self.assertNotEqual((p + 1) % 3**(e + 1), 0)
        self.assertEqual(gcd(data.N // 1782, data.K), 1)
        self.assertEqual(data.K % (1024 * 9 * 11), 0)
        v = -data.N // 1782 % data.K
        self.assertEqual((v % 1024, v % 9, v % 11, v % 24), (799, 8, 3, 23))
        for d in range(1, 24):
            if gcd(d, 24) == 1:
                self.assertEqual((d + v * pow(d, -1, 24)) % 24, 0)
        self.assertEqual((-9*v % 8, -9*v % 11), (1, 6))
        self.assertNotIn(6, {j*j % 11 for j in range(11)})

    def test_matched_sources_retain_or_lose_the_core(self):
        labels = set(data.control_factors())
        self.assertEqual(len(labels), 9)
        self.assertEqual(len(str(data.MODULUS)), 85)
        for r, h in data.CONTROLS:
            z = data.C + h * data.MODULUS
            self.assertTrue(0 < (z-data.C) * 10**22 < data.C)
            self.assertEqual(gcd(z, data.D), 1)
            q = data.quotient(z, data.B)
            first = divisor_sum(KNOWN + ((data.B, 1), (q, 1))) - data.D*z
            v = data.quotient(first, 1782)
            self.assertEqual((v + data.N // 1782) % data.MODULUS, 0)
            p = data.quotient(v, r)
            self.assertTrue({data.B, q, r, p} <= labels)
            self.assertEqual(gcd(v, 66), 1)
            second = divisor_sum(CORE + ((r, 1), (p, 1))) - first
            u = data.quotient(second, 198)
            self.assertEqual((u % 8, u % 11), (1, 6))
            if r == 107:
                self.assertEqual(u % 27, 9)
                self.assertEqual(gcd(data.quotient(second, 1782), 66), 1)
            else:
                self.assertEqual((r, u % 27), (97, 12))
                t = data.quotient(u, 3)
                third = divisor_sum(((2, 1), (3, 3), (11, 1), (t, 1))) - second
                w = data.quotient(third, 18)
                self.assertTrue({t, w} <= labels)
                self.assertEqual(gcd(t, 66), 1)
                self.assertEqual(gcd(w, 18), 1)
                self.assertEqual((w, w % 8), (47*t + 80, 5))
                fourth = divisor_sum(((2, 1), (3, 2), (w, 1))) - third
                self.assertEqual(fourth, 21*w + 39)
                self.assertEqual([x % 12 for x in (data.D*z, first, second, third, fourth)],
                                 [6, 6, 6, 6, 0])
                self.assertGreater(fourth, third)

    def test_one_exact_renewal_does_not_force_the_next(self):
        v = 2159
        self.assertEqual((v % 24, v % 9, v % 11), (23, 8, 3))
        path = (1782*v, 1782*3473, 198*48999)
        for n, m in zip(path, path[1:]):
            self.assertEqual(aliquot_sum(n), m)
            self.assertEqual(_divisor_pair_sum(n), m)
        self.assertEqual(gcd(3473, 66), 1)
        self.assertNotEqual(path[-1] % 1782, 0)
