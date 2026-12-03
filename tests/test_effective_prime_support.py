"""Finite rational identities for the effective support bounds; no rounded logs."""

from fractions import Fraction as F
from itertools import permutations
from math import factorial, prod
import unittest

from aliquot import factorize
from aliquot.two_adic import _divisor_pair_sum as s


def split(n, support):
    powers = [(p, e) for p, e in factorize(n) if p in support]
    return n // prod(p**e for p, e in powers), sorted(powers, key=lambda pe: pe[0]**(pe[1]+1))


def height(z):
    return max(z.numerator, z.denominator)  # exponential of logarithmic height


class EffectiveSupportTests(unittest.TestCase):
    def test_saturation_errors_and_small_coefficient_heights(self):
        for support in ((2,), (3, 7), (2, 3, 5)):
            for n in range(2, 701):
                m = s(n)
                d, powers = split(n, support)
                f, _ = split(m, support)
                ratio = F(m, n)
                exp_a = 2*d*f*(d+s(d))*prod(support)
                self.assertLessEqual(n, exp_a*(n//d))  # log n <= H, even when x=1
                prefix = F(d+s(d), d)
                for i, (p, e) in enumerate(powers):
                    tail = powers[i:]
                    c = prefix * prod(F(q, q-1) for q, _ in tail)
                    b = c-1
                    delta = 1-(1+ratio)/c
                    self.assertEqual(1-delta, prod(1-F(1, q**(v+1)) for q, v in tail))
                    z = p**(e+1)
                    self.assertLessEqual(F(1, z), delta)
                    self.assertLessEqual(delta, F(len(tail), z))
                    self.assertGreater(b, ratio)
                    self.assertGreaterEqual(ratio, F(1, max(support)))
                    self.assertLessEqual(1-ratio/b, F((1+max(support))*len(support), z))
                    self.assertLessEqual(height(b), exp_a)
                    self.assertLessEqual(height(F(f,d)/b), exp_a**2)
                    exp_a *= z
                    prefix *= F(p**(e+1)-1, (p-1)*p**e)

    def test_outside_parts_can_cancel_without_a_unique_input(self):
        # With d=5, f=1 and the same ordered support (2,3) and first exponent,
        # two small completions really give DIFFERENT ratios, differing by an S-unit.
        support = (2, 3, 7)
        for n, m in ((30, 42), (90, 144)):
            self.assertEqual(s(n), m)
            d, powers = split(n, support)
            self.assertEqual((d, split(m, support)[0]), (5, 1))
            self.assertEqual(([p for p, _ in powers], powers[0]), ([2, 3], (2, 1)))
        self.assertEqual(F(144,90)/F(42,30), F(8,7))
        # Conversely fully supported perfect numbers can have the SAME ratio.
        self.assertEqual([F(s(n), n) for n in (6, 28)], [1, 1])
        self.assertEqual([split(n, support)[0] for n in (6, 28)], [1, 1])
        # A large outside part counts powers, even of an old prime at the source.
        self.assertEqual(split(2*11**3, (2, 3, 5, 7))[0], 11**3)

    def test_ordered_support_lists_and_pair_count(self):
        for r in range(1, 7):
            count = sum(1 for k in range(r+1) for _ in permutations(range(r), k))
            self.assertLessEqual(count, factorial(r+1))
        # The integer divisor-pair sum counts ordered positive d,f, including units.
        for z in range(1, 33):
            self.assertEqual(sum(z//d for d in range(1, z+1)),
                             sum(d*f <= z for d in range(1, z+1) for f in range(1, z+1)))
