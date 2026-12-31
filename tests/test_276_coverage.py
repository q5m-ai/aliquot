"""Finite arithmetic behind 276-COVERAGE.md; no assumed successor of row 2170."""

from fractions import Fraction as F
from itertools import pairwise, product
from math import gcd, isqrt, prod
import unittest

from aliquot import aliquot_sum
from aliquot.two_adic import _divisor_pair_sum
from research.certificates import coverage_276 as data
from research.certificates import suppliers_276 as old


def divisor_sum(outside):
    # Enumerate divisors independently of the Euler products in the fixtures.
    choices = [[1, 2], [1, 3, 9, 27, 81], [1, 11], *([1, p] for p in outside)]
    return sum(prod(factors) for factors in product(*choices))


class Coverage276Tests(unittest.TestCase):
    def test_completed_record_and_partial_row(self):
        data.check_row()
        self.assertEqual(divisor_sum((*old.OUTSIDE, data.P, data.Q)) - old.N, data.N)
        self.assertEqual(divisor_sum(data.OUTSIDE), data.G)
        self.assertEqual((len(str(data.N)), len(str(data.C))), (216, 194))
        self.assertEqual(data.C % 24, 23)
        for d in range(1, 24, 2):
            if gcd(d, 24) == 1:
                self.assertEqual((d + data.C * pow(d, -1, 24)) % 24, 0)
        self.assertEqual(-data.N % (24 * data.G), 502201324147014218626614)
        self.assertEqual(24 * data.G, 1238755476409271898485760)
        modulus = 24 * data.K
        v = -(data.N // 1782) % modulus
        self.assertEqual(gcd(v, modulus), 1)
        for m, residue in ((512, 225), (27, 1), (5, 2), (11, 8)):
            self.assertEqual((modulus % m, v % m), (0, residue))
        self.assertEqual(-9 * v % 11, 5)

    def test_digit_windows(self):
        # The complete 2**30 exclusion and the FLINT proof are separate audits.
        for b in (2, 126, 128, 130, 510, 512, 514):
            for n in (127, 131, 509, 521, data.C):
                self.assertEqual(data.coprime_to_odds(n, b),
                                 all(gcd(n, d) == 1 for d in range(1, b, 2)))
        lo, hi = data.first_interval()
        self.assertLess(111492106 * 10**208, lo)
        self.assertLess(lo, hi)
        self.assertLess(hi, 111492110 * 10**208)
        primes = [p for p in range(2, 542) if gcd(p, 24 * data.K) == 1
                  and all(p % d for d in range(2, isqrt(p) + 1))]
        self.assertEqual((len(primes), primes[-2:]), (95, [523, 541]))
        self.assertGreater(1782 * prod(primes), 10**217)
        abundance = prod(F(p, p - 1) for p in primes[:-1])
        self.assertLess(abundance, F(25662, 10000))
        self.assertLess(11149211 * 10**209 * (F(22, 9) * F(25662, 10000) - 1),
                        588 * 10**214)

    def test_record_and_credit_bounds(self):
        lower = 111492106 * 10**208
        for n, ratio, digits in [(1782, F(13, 9), 161044), (198, F(15, 11), 219605),
                                 (18, F(7, 6), 256206)]:
            self.assertEqual(F(_divisor_pair_sum(n), n), ratio)
            lower *= ratio
            self.assertGreater(lower, digits * 10**211)
        x = 256206 * 10**211
        self.assertGreater(F(7, 6) * x, 2989 * 10**213)
        self.assertGreater(F(14, 9) * x, 3985 * 10**213)
        self.assertGreater(F(7, 18) * x, 99635 * 10**211)
        self.assertEqual(F(_divisor_pair_sum(36), 36), F(55, 36))
        self.assertGreater(F(385, 432) * x, 2283 * 10**213)
        value = F(4, 3)**282 * F(7, 6)**514 * F(3, 4)**393 / 2**60
        self.assertTrue(302 < value < 303)
        self.assertTrue(560 < value * F(7, 6)**4 < 561)

    def test_square_obstruction_on_genuine_comparison_edges(self):
        squares = {i*i % 13 for i in range(13)}
        self.assertNotIn(-2 % 13, squares)
        for v, path in (
            (2377, [4235814, 6122754, 9394254, 10960002, 14830398, 21123522]),
            (568357, [1012812174, 1530028962, 2671023582, 3157740450,
                      5626047519, 2500465577]),
        ):
            for n, y in pairwise(path):
                self.assertEqual(aliquot_sum(n), y)
                self.assertEqual(_divisor_pair_sum(n), y)
            self.assertEqual(path[0], 1782 * v)
            self.assertEqual((v % 4, v % 5, gcd(v, 66)), (1, 2, 1))
            u, w, z = path[1] // 198, path[2] // 18, path[3] // 6
            self.assertEqual([198*u, 18*w, 6*z], path[1:4])
            self.assertEqual((u % 4, w % 4, z % 2), (3, 3, 1))
            self.assertNotEqual(u * w % 3, 0)
            self.assertEqual(2*z, 9*w + _divisor_pair_sum(9*w) - 6*w)
            self.assertEqual((z + 54 * aliquot_sum(v)) % 13, 0)
            if v == 2377:
                self.assertEqual(aliquot_sum(v), 1)
                self.assertNotIn(3*z % 13, squares)
                self.assertGreater(path[5], path[4])
            else:
                self.assertEqual(path[3], 18 * 13245**2)
                self.assertLess(path[5], path[4])
