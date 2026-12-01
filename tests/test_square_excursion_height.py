"""Finite controls for the square-excursion proof, not an orbit census."""

import unittest

from aliquot import aliquot_sum, factorize
from aliquot.two_adic import _divisor_pair_sum


class SquareExcursionHeightTests(unittest.TestCase):
    def check_path(self, terms, cores):
        self.assertEqual([n // factorize(n)[-1][0] for n in terms], cores)
        for n, m in zip(terms, terms[1:]):
            self.assertEqual(aliquot_sum(n), m)
            self.assertEqual(_divisor_pair_sum(n), m)

    def test_modular_barriers_cover_all_nonzero_entries(self):
        for ell in (5, 41):
            ratio = 4 * pow(3, -1, ell) % ell
            powers = {pow(ratio, h, ell) for h in range(ell - 1)}
            self.assertEqual(powers, set(range(1, ell)))
            for shift in range(1, ell):
                self.assertIn(0, {(shift * a - 7) % ell for a in powers})
        # Invert each entry equation modulo its test prime. A nonzero
        # incoming prime always gives a nonzero shifted entry v+7.
        for p in range(1, 5):
            v = (p + 1) * pow(12, -1, 5) % 5
            self.assertNotEqual((v + 7) % 5, 0)
        for u in range(1, 41):
            v = (7 * u + 13) * pow(4, -1, 41) % 41
            self.assertNotEqual((v + 7) % 41, 0)

    def test_square_can_use_both_allowed_core_12_self_returns(self):
        p = 15467
        v = 1289
        self.assertEqual(factorize(p), [(p, 1)])
        self.assertEqual(p, 12 * (v + 7) - 85)
        path = [p**2, 12*v, 12*1721, 12*2297, 36780]
        self.check_path(path, [p, 12, 12, 12, 60])
        self.assertEqual(max(path[1:]), path[-1])
        self.assertLess(path[-1], path[0])

    def test_18_can_hand_off_to_an_initially_growing_12_run(self):
        path = [18*97, 12*173, 12*233, 12*313, 4*1259]
        self.check_path(path, [18, 12, 12, 12, 4])
        self.assertEqual(4 * (173 + 7), 7 * 97 + 41)
        self.assertEqual([q + 7 for q in (173, 233, 313)], [180, 240, 320])

    def test_both_high_and_magnitude_increases_as_largest_prime_falls(self):
        self.check_path([3162, 3750], [102, 750])
        self.assertEqual(factorize(3162)[-1][0], 31)
        self.assertEqual(factorize(3750)[-1][0], 5)
        self.assertLess(31**2, 3162)
        self.assertGreater(3750, 3162)

    def test_height_gain_and_parity_change_at_the_band_endpoint(self):
        # At u=2/gamma the cap is exactly p^2. Choose D larger than K and
        # every prime in these edges, so the even lower bound is below 1.
        def height(n):
            p = factorize(n)[-1][0]
            return min(n, p*p) if n % 2 == 0 else p*p

        n, m = 24*53, 48*41
        self.check_path([n, m], [24, 48])
        self.assertEqual((height(n), height(m)), (1272, 1681))
        self.assertLess(n, 41**2)
        self.assertLess(41**2, m)
        self.assertNotEqual(n % 41, 0)

        # A direct even-to-odd step can grow in value, but not in J.
        n, m = 44**2, 3**7
        self.check_path([n, m], [176, 729])
        self.assertGreater(m, n)
        self.assertEqual((height(n), height(m)), (121, 9))

    def test_retaining_the_largest_prime_is_not_a_strict_band_gain(self):
        # Below p^2 the possible equality is real (a perfect number).
        p = 127
        n = 64*p
        self.check_path([n, n], [64, 64])
        self.assertLess(n, p*p)
        # Without n<q^2, a strict size gain CAN retain the largest prime.
        n, m = 32*7, 40*7
        self.check_path([n, m], [32, 40])
        self.assertLess(n, m)
        self.assertGreater(n, 7**2)
