"""Finite checks for the conditional abc argument; do not construct its tower."""

from fractions import Fraction
from math import gcd, prod
import unittest

from aliquot import aliquot_sum, factorize
from aliquot.two_adic import _divisor_pair_sum


class AbcSixPrimePowersTests(unittest.TestCase):
    def test_two_intervening_primes_are_possible(self):
        # The last value leaves the coprime-to-6 family; none is claimed to escape.
        for u, v in ((13**2, 197), (197, 199), (199, 201)):
            self.assertEqual(aliquot_sum(6*u), 6*v)
            self.assertEqual(_divisor_pair_sum(6*u), 6*v)
        self.assertEqual(gcd(201, 6), 3)

    def test_power_triple_identities_and_cancellation(self):
        for p in (5, 7, 11, 13, 17):
            for a in (2, 3, 4, 5):
                u = p**a
                v = _divisor_pair_sum(6*u) // 6
                self.assertEqual(aliquot_sum(6*u), 6*v)
                self.assertEqual(v, u + 2*((u-1)//(p-1)))
                # v+2k is a candidate, not an assumed orbit endpoint.
                for k in range(3):
                    w = v + 2*k
                    self.assertLess(u, w)
                    self.assertLessEqual(w, 2*u)
                    self.assertLess(w, (p+2)**a)
                    if a == 2:
                        self.assertEqual(w, (p+1)**2 + 1 + 2*k)
                        self.assertLessEqual(gcd(w, (p+1)**2), 5)
                    elif a == 3:
                        z = 3*p+2
                        d = 6*z + 34 + 54*k
                        self.assertEqual(27*w, z**3 + d)
                        self.assertLessEqual(gcd(z**3, d), (34+54*k)**3)
                    else:
                        l_k = 2*k*(p-1)-2
                        self.assertEqual((p-1)*w, (p+1)*u + l_k)
                        self.assertEqual(gcd((p+1)*u, l_k), gcd(p+1, 4*k+2))

    def test_radical_exponent_budget(self):
        worst = Fraction(24, 25)
        self.assertEqual(12*32 + 78, 462)
        self.assertEqual(Fraction(33, 32)*worst, Fraction(99, 100))
        self.assertLess(Fraction(5, 6), worst)
        self.assertLess(Fraction(11, 12), worst)
        self.assertEqual((4 + Fraction(4, 5))/5, worst)
        self.assertLess(142**3, 3_000_000)
        self.assertLess(3_000_000 * 1200**2, 10**13)

    def test_squarefree_mixed_cofactor_witness(self):
        u, v = 7*11, 5*23
        self.assertEqual(aliquot_sum(6*u), 6*v)
        self.assertEqual(_divisor_pair_sum(6*u), 6*v)
        self.assertEqual(v+2, (7+2)*(11+2))
        rad = prod(p for p, _ in factorize(2*v*(v+2)))
        self.assertEqual(rad, 8970)
        self.assertGreater(rad, v+2)
