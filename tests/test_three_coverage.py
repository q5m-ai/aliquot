"""Finite regressions for the escape criterion, not infinite-orbit tests."""

from fractions import Fraction as F
from itertools import pairwise
import json
from pathlib import Path
import unittest

from aliquot import aliquot_sum
from aliquot.two_adic import _divisor_pair_sum
from research.certificates.three_coverage import credit, score, weight


def square_root_gain(a, b):
    # sqrt(b) >= sqrt(a) + 1/3, with the sign checked before squaring.
    gap = b - a - F(1, 9)
    return gap >= 0 and gap**2 >= 4 * a / 9


class ThreeCoverageTests(unittest.TestCase):
    def test_edge_bounds_and_three_step_gain(self):
        for n in range(7, 4097):
            y = _divisor_pair_sum(n)
            self.assertGreaterEqual(weight(y), credit(n, y) * weight(n))
            if credit(n, y) < 1:
                self.assertGreater(weight(y), credit(n, y) * weight(n))
            v = n
            for _ in range(3):
                w = _divisor_pair_sum(v)
                if v <= 6 or v % 2 or v * w % 3:
                    break
                v = w
            else:
                self.assertTrue(square_root_gain(weight(n), weight(v)), n)
        # Two successive small gains really can occur in the prime case.
        self.assertEqual([aliquot_sum(n) for n in (606, 618)], [618, 630])
        self.assertFalse(square_root_gain(weight(606), weight(618)))
        self.assertFalse(square_root_gain(weight(618), weight(630)))

    def test_repeated_losses_and_recaptures(self):
        # h = 2, t = 15634 in the simultaneous linear forms.
        t = 15634
        p = [1767 ** (2 - i) * 2075**i * t - 17 for i in range(3)]
        q = [4731 * 1767 ** (1 - i) * 2075**i * t - 41 for i in range(2)]
        path = [228 * p[0], 124 * q[0], 228 * p[1], 124 * q[1], 228 * p[2]]
        for partner in p + q:
            self.assertEqual(_divisor_pair_sum(partner), 1)
        for n, y in pairwise(path):
            self.assertEqual(aliquot_sum(n), y)
            self.assertEqual(credit(n, y), 1)
            self.assertGreater(weight(y), weight(n))
        for i in range(2):
            self.assertGreater(path[2 * i + 1], path[2 * i + 2])
            self.assertEqual(1767 * (p[i + 1] + 17), 2075 * (p[i] + 17))
        self.assertNotEqual((p[-1] + 17) % 1767, 0)
        # The next four exact steps reach a pair both missing 3.
        for _ in range(4):
            path.append(aliquot_sum(path[-1]))
        self.assertEqual(path[-2:], [27364638072326, 14685690187642])
        self.assertNotEqual(path[-2] * path[-1] % 3, 0)

    def test_local_unit_choices_for_all_lengths(self):
        for prime, order in ((17, 2), (41, 5)):
            self.assertEqual(pow(2075 * pow(1767, -1, prime), order, prime), 1)
            self.assertNotEqual(1767 * 2075 * 4731 % prime, 0)

    def test_published_excerpt_and_full_prefix_arithmetic(self):
        file = Path(__file__).resolve().parents[1] / 'research/results/lehmer-276-published-prefix.json'
        path = list(map(int, json.loads(file.read_text())['terms']))
        self.assertEqual(score(path)[0], {F(4, 3): 57, F(1): 25, F(3, 4): 85, F(1, 2): 3})
        # The external b-file is not a test dependency; replay() checks its counts.
        value = F(4, 3)**282 * F(7, 6)**501 * F(3, 4)**393 / 2**60
        self.assertTrue(40 < value < 41)
