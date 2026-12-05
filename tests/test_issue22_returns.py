"""Exact, offline finite certificates and independent orbit checks for issue #22."""

from fractions import Fraction as F
from itertools import pairwise
from math import isqrt
import unittest

from aliquot import aliquot_sum, factorize
from aliquot.two_adic import _divisor_pair_sum
from research.certificates import core_runs as runs, core_weights as weights, returns_70_110 as switches


class CoreReturnsTests(unittest.TestCase):
    def test_late_alphabet_through_35(self):
        sums = {a: _divisor_pair_sum(a) for a in range(2, 36)}
        self.assertEqual([a for a, s in sums.items() if s >= a], [6, 12, 18, 20, 24, 28, 30])
        self.assertEqual(max(F(s + a, a - s) for a, s in sums.items() if s < a), 63)
        self.assertEqual(weights.cores(31), (2, 4, 8, 10, 14, 16, 20, 22, 26))
        self.assertEqual(weights.cores(35), weights.cores(31) + (32, 34))
        for a in weights.cores(35):
            for p in (1, 2):
                self.assertNotEqual((sums[a] * (p + 1) + a) % 3, 0)
        self.assertEqual(F(11, 10) * F(7, 8) * F(3, 4), F(231, 320))
        self.assertLess(F(11, 10)**3 * F(231, 320), 1)  # A detour costs >3 directs.

    def check_actual_path(self, pairs):
        for a, p in pairs:
            self.assertEqual(factorize(a*p)[-1], (p, 1))
        for (a, p), (b, q) in pairwise(pairs):
            self.assertEqual(aliquot_sum(a*p), b*q)
            self.assertEqual(_divisor_pair_sum(a*p), b*q)

    def test_actual_returns_and_the_cap_32_counterexample(self):
        self.check_actual_path([(20, 59), (20, 67)])
        self.check_actual_path([(20, 37), (8, 107), (4, 191), (20, 29)])
        self.check_actual_path([(20, 9521), (32, 6547), (20, 10151)])
        self.assertGreater(203020, 190420)

    def test_weight_rounding_and_edge_overapproximation(self):
        for power, degree in ((F(1, 10), 10), (F(1, 320), 10), (F(7, 31), 4)):
            w = weights.upper_weight(power, degree)
            self.assertLess(F(w-1, weights.WEIGHT_SCALE)**degree, power)
            self.assertGreaterEqual(F(w, weights.WEIGHT_SCALE)**degree, power)
        for a in weights.cores(35):
            s = _divisor_pair_sum(a)
            for b in weights.cores(35):
                for ell in (5, 7, 11, 19):
                    for p in range(1, ell):
                        allowed = [q for q in range(1, ell) if (b*q - s*(p+1) - a) % ell == 0]
                        for q in allowed:
                            self.assertIn(weights.next_residue(a, b, ell, p), (-1, q))
                            self.assertIn(weights.next_residue(a, b, ell, -1), (-1, q))

    def test_complete_weighted_graph_bounds(self):
        rows = weights.replay()
        self.assertEqual(rows, [(31999, 1571070), (44879, 5774668), (76032, 2739348)])
        self.assertTrue(all(mass < weights.MASS_SCALE for _, mass in rows))

    def test_frequency_at_six_terms_not_six_returns(self):
        widths, largest = runs.forward()
        self.assertEqual((len(widths)-1, widths[-1], max(widths), sum(widths)), (134, 0, 1603, 67724))
        self.assertGreater(largest, 1)
        self.assertLessEqual(largest, F(9, 4))
        self.assertGreater(F(1000, 999)**1000, F(9, 4))

    def test_affine_guard_keeps_both_ends_of_a_return(self):
        # 20p -> 20q, p=10z+9, q=11z+12. Check residue exclusions without
        # using the verifier's modular inverse logic, including nonunits at 2 and 5.
        root = 1, 0, tuple({0} for _ in runs.PRIMES)
        slope, offset, forbidden = runs.extend(root, 20, 20)
        self.assertEqual((slope, offset), (11, 12))
        for ell, bad in zip(runs.PRIMES, forbidden):
            self.assertEqual(bad, {z for z in range(ell) if ((10*z+9)*(11*z+12)) % ell == 0})
        self.assertEqual(runs.prepend(((1, 0),), 20, 20), ((11, 1), (10, -1)))

    def test_primitive_witnesses_and_all_backward_levels(self):
        self.assertFalse(runs.primitive_witness(19**2))
        self.assertEqual(max(runs.WITNESSES) - 3, 606082176218)
        self.assertEqual(runs.backward(), [1, 2, 3, 3, 5, 9, 8, 9, 8, 8, 5, 7, 6, 5,
                                           5, 6, 7, 5, 5, 2, 2, 2, 2, 3, 3, 1, 1, 0])
        self.assertLess(14 * 2**27, max(runs.WITNESSES) - 2)

    def test_switch_at_70_is_an_actual_aliquot_path(self):
        self.check_actual_path([(70, 21246539), (70, 22460629), (110, 15109879), (70, 22880677)])
        backward = [4]
        for _ in range(9):
            backward.append((35*backward[-1] - 72) * pow(37, -1, 11) % 11)
        self.assertEqual(backward, [4, 6, 7, 2, 5, 1, 10, 9, 3, 0])
        self.assertEqual((35*backward[6] - 108) % 11, 0)

    def test_70_110_pinning_and_intermediate_prime_after_switch(self):
        for ell in switches.SIEVES:
            self.assertTrue(all(ell % d for d in range(2, isqrt(ell) + 1)))
            self.assertEqual(switches.pinned_outputs(ell), {-271 % ell})
        for ell, words in [(557, ('AB',)), (79, ('AAAA', 'AAAB')), (911, ('AABAB',)),
                           (263, ('AABBA', 'AABBB')), (269, ('AABAAB',)),
                           (13, ('AABAAAA', 'AABAAAB'))]:
            for w in words:
                self.assertTrue(switches.survives(w[:-1], ell))
                self.assertFalse(switches.survives(w, ell))
        # At 79 the last B in AAAB has nonzero endpoint but zero intermediate Q.
        x = -271 % 79
        for _ in range(3):
            x = switches.move(x, 'A', 79)
        self.assertEqual((37*x + 72) % 79, 0)
        self.assertNotEqual((1961*x + 9756) % 79, 0)
        self.assertEqual(switches.surviving_switches(), [])

    def test_integral_only_tree_against_direct_iteration(self):
        limit, horizon = 5000, 4
        words = [set() for _ in range(horizon + 1)]
        for p in range(1, limit + 1):
            frontier = [('', p)]
            for level in words:
                following = []
                for w, x in frontier:
                    level.add(w)
                    for letter, num, den in [('A', 37*x+72, 35), ('B', 1961*x+9756, 1925)]:
                        if num % den == 0:
                            following.append((w+letter, num//den))
                frontier = following
        self.assertEqual(switches.integral_words(limit, horizon)[0], list(map(len, words)))

    def test_bounded_integral_certificate_is_not_a_prime_path(self):
        widths, _ = switches.integral_words(10**40, 26)
        self.assertEqual(widths[-2:], [16, 0])
        x = 1010195797798462366948992358610862253354
        self.assertEqual(x % 2, 0)
        for letter in 'B' + 'A'*19 + 'B' + 'A'*4:
            num, den = (37*x+72, 35) if letter == 'A' else (1961*x+9756, 1925)
            if letter == 'B':
                self.assertEqual((37*x + 72) % 55, 0)
            x, rem = divmod(num, den)
            self.assertEqual(rem, 0)
