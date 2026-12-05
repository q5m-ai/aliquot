"""Arithmetic behind the four-core theorem, not a numerical Subspace Theorem."""

from fractions import Fraction as F
from itertools import pairwise
import unittest

from aliquot import aliquot_sum, factorize
from aliquot.two_adic import _divisor_pair_sum


class FourCoreTests(unittest.TestCase):
    def test_actual_four_terms_allow_a_prime_increase(self):
        pairs = [(18, 733), (24, 643), (24, 967), (24, 1453)]
        for d, p in pairs:
            self.assertLess(d*d, p)
            self.assertLess(p, d**3)
            self.assertEqual(factorize(d*p)[-1], (p, 1))
            # All four cores here have outside part 1 for S={2,3}:
            # the theorem needs a sufficient-height threshold.
            self.assertEqual({r for r, _ in factorize(d)}, {2, 3})
        for (d, p), (e, q) in pairwise(pairs):
            self.assertEqual(_divisor_pair_sum(d*p), e*q)
            s = aliquot_sum(d)
            self.assertEqual(s*(p+1), e*(q+1)-d-e)
        self.assertGreater(pairs[2][1], pairs[1][1])

    def test_compact_crossing_margins_by_integer_powers(self):
        a, b = F(29, 20), F(1499, 1000)
        lo, hi = F(667, 1000), F(7499, 10000)
        # gamma < 1087/1000; all inequalities have room for the overshoots.
        self.assertLess(7**1000, 6**1087)
        self.assertLess(F(2, 3), lo)
        self.assertLess(lo, 1/b)
        self.assertLess(F(1087, 1000)/a, hi)
        self.assertLess(hi, F(3, 4))
        self.assertGreater(b/a, F(33, 32))
        self.assertLess(2*(1-lo), lo)
        self.assertLess(hi, 3*(1-hi))

    def test_degree_two_truncation_gives_degree_three_divisibility(self):
        # A formal backward recurrence with an integral U_3, NOT a prime orbit.
        r, small = 5, (1, 2, 4, 2)
        for exps in [(4, 4, 4, 4), (4, 5, 6, 5), (7, 5, 4, 6)]:
            xs = [r**e for e in exps]
            ds = [d*x for d, x in zip(small, xs)]
            b = [F(d+aliquot_sum(d), r-1) for d in small[:3]]
            a = [r*z-d for z, d in zip(b, small)]
            g = [z-y*x for z, y, x in zip(b, a, xs)]
            c = [d+e for d, e in pairwise(ds)]
            for terminal in (1, 17):
                u0 = terminal
                for i in (2, 1, 0):
                    u0 = (c[i]-ds[i+1]*u0)/g[i]
                t = c[0]/b[0] + a[0]*xs[0]*c[0]/b[0]**2 - ds[1]*c[1]/(b[0]*b[1])
                error = u0-t
                self.assertNotEqual(error, 0)
                self.assertNotEqual(error.denominator % r, 0)
                self.assertEqual(error.numerator % r**(3*min(exps)), 0)

    def test_an_outside_prime_does_not_imply_a_deficient_core(self):
        for r in (5, 7, 101, 1009):
            self.assertEqual(F(aliquot_sum(12*r), 12*r), F(4, 3)+F(7, 3*r))
