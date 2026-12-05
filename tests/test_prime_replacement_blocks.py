"""Exact finite checks for the prime-replacement blocks, not an orbit search."""

from fractions import Fraction
from itertools import pairwise
import unittest

from aliquot import aliquot_sum, factorize
from aliquot.two_adic import _divisor_pair_sum


class PrimeReplacementBlockTests(unittest.TestCase):
    def test_window_has_room_for_the_claimed_gain(self):
        # The limiting b/a is (3/2)/(4*gamma/3) = 9/(8*gamma).
        # Check the strict logarithmic comparison by integer powers.
        gamma_ceiling = Fraction(9, 8) / Fraction(33, 32)
        self.assertEqual(gamma_ceiling, Fraction(12, 11))
        self.assertLess(7 ** gamma_ceiling.denominator, 6 ** gamma_ceiling.numerator)

    def check_block(self, pairs):
        """Replay the listed edges only, checking the window and each correction."""
        terms = [d * p for d, p in pairs]
        for i, (d, p) in enumerate(pairs):
            n = terms[i]
            self.assertEqual(factorize(n)[-1], (p, 1))
            self.assertGreaterEqual(d, 20)
            self.assertEqual(n % 2, 0)
            self.assertLess(n**2, p**3)
            self.assertLess(p**4, n**3)
            self.assertTrue(all(earlier % p != 0 for earlier in terms[:i]))

        core_product = correction = Fraction(1)
        correction_sum = Fraction(0)
        for (d, p), (e, q) in pairwise(pairs):
            self.assertEqual(aliquot_sum(d * p), e * q)
            self.assertEqual(_divisor_pair_sum(d * p), e * q)
            s = _divisor_pair_sum(d)
            sigma = s + d
            self.assertLess(q, p)
            self.assertEqual(e * (p - q), (e - s) * p - sigma)
            self.assertLess(2 * sigma, p)
            self.assertGreater(4 * (p - q)**2, p)
            core_product *= Fraction(s, d)
            x = Fraction(sigma, p * s)
            self.assertLessEqual(x, Fraction(3, p))
            correction *= 1 + x
            correction_sum += x
        # sum(log(1+x)) <= sum(x); check sum(x) < 12/sqrt(last prime) exactly.
        self.assertLess(pairs[-1][1] * correction_sum**2, 12**2)
        self.assertEqual(core_product * correction, Fraction(terms[-1], terms[0]))
        self.assertGreater(correction, 1)
        return core_product

    def test_net_gain_despite_a_loss_inside_the_window(self):
        gain = self.check_block([(20, 2417), (32, 1663), (32, 1613)])
        self.assertLess(20 * 2417, 32 * 1613)
        self.assertLess(32 * 1613, 32 * 1663)
        self.assertEqual(gain, Fraction(22, 20) * Fraction(31, 32))
        self.assertGreater(gain, 1)

    def test_perfect_core_can_grow_with_a_falling_prime(self):
        gain = self.check_block([(28, 21169), (84, 7057)])
        self.assertEqual(gain, 1)
        self.assertEqual(84 * 7057 - 28 * 21169, 56)
