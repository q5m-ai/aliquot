"""Exact finite checks for SEVEN-FREQUENCY.md; no orbit distribution model."""

from fractions import Fraction as F
from itertools import pairwise, product
import unittest

from aliquot.two_adic import _divisor_pair_sum
from research.certificates import seven_frequency as seven
from research.certificates.coverage_276 import N
from research.certificates.suppliers_276 import N as PREVIOUS


class SevenFrequencyTests(unittest.TestCase):
    def test_all_return_lengths_by_residue_closure(self):
        # Check the bound independently of the proof's case split. Keep even
        # residue pairs that may not lift, using only forced source divisors.
        reps = range(84, 168, 2)
        visits = {n for n in reps if n % 12 == 6}
        inside = set(reps) - visits
        edges = {}
        for n, y in product(reps, repeat=2):
            if n % 4 == 2 and (n % 3 == 0) != (y % 3 == 0):
                with self.assertRaises(ValueError):
                    seven.edge(n, y)
                continue
            if n in visits:
                d = 6 if y in visits else 18
            elif n % 12 == 0:
                d = 12 if y % 4 == 0 else 36
            else:
                d = 4 if n % 4 == 0 else 2
            if n % 7 == 0:
                d *= 49 if n % 4 == 0 and y % 4 == 2 else 7
            cost = seven.edge(n, y)
            self.assertEqual(seven.edge(n+84, y+168), cost)
            self.assertLessEqual(cost.cost, 3)
            edges[n, y] = F(_divisor_pair_sum(d), d) * 2**cost.cost

        # Minimum cost-adjusted ratio n_i / height(start) through each
        # interior residue, stopping at the first return to A. Checking every
        # edge again after relaxation certifies closure for arbitrary lengths.
        bound = {n: n / seven.height(n) for n in visits}
        for _ in range(len(inside)):
            for (n, y), gain in edges.items():
                if n in bound and y in inside:
                    new = bound[n] * gain
                    bound[y] = min(bound.get(y, new), new)
        self.assertEqual(bound.keys(), set(reps))
        self.assertGreaterEqual(min(bound.values()), seven.PARTIAL)
        for (n, y), gain in edges.items():
            target = bound[y]
            if n in inside and y in visits:
                target *= seven.GAIN
            self.assertGreaterEqual(bound[n] * gain, target, (n, y))

    def test_loss_levels_and_residue_costs(self):
        # The prime formula is tested on formal representatives mod 84.
        costs = []
        for j in range(7):
            p = next(p for p in range(85, 169, 12) if p % 7 == j)
            costs.append(seven.edge(2*p, p+3).cost)
            self.assertEqual(seven.LEVEL[j], seven.LEVEL[-j])
        self.assertEqual(costs, [3, 2, 0, 1, 0, 0, 1])
        self.assertEqual([p for p in range(1, 84, 12) if p % 7 and costs[p % 7]],
                         [1, 13, 73])
        self.assertEqual(seven.edge(28, 28).cost, 0)
        self.assertEqual(seven.edge(28, 28).protected, 1)
        self.assertEqual(seven.edge(196, 90).cost, 2)  # formal D -> A losing 7
        self.assertEqual(seven.edge(44, 28).cost, 0)
        self.assertEqual(seven.edge(44, 28).exposed, 1)

    def test_uncharged_return(self):
        path = [1353042, 1578588, 2439972, 3727826, 1863916, 1451844, 2344410]
        for x, y in pairwise(path):
            self.assertEqual(_divisor_pair_sum(x), y)
        self.assertEqual(seven.count(path), seven.Counts(1, 1, 0, 0, 0, 0))
        self.assertGreater(seven.height(path[-1]), seven.height(path[0])*seven.GAIN)

    def test_thresholds_and_reentry_costs(self):
        def ratio(d):
            return F(_divisor_pair_sum(d), d)

        self.assertEqual(seven.GAIN, ratio(18)*F(55, 48)*ratio(2)*ratio(36))
        self.assertEqual(seven.PARTIAL, ratio(18)*F(55, 48)*ratio(2)**2*F(4, 3))
        self.assertGreater(ratio(42), seven.BONUS)
        self.assertGreater(ratio(126), seven.BONUS*ratio(18))
        self.assertGreater(F(4, 3)*ratio(1764)*seven.BONUS, 2*ratio(36))
        self.assertGreater(F(4, 3)*ratio(196)*seven.BONUS, ratio(36))
        self.assertLess(seven.GAIN**33, 2)
        self.assertGreater(seven.GAIN**34, 2)
        lower = 256206 * 10**211
        self.assertGreater(lower, 2*seven.height(N))
        self.assertGreater(lower, 4*seven.BONUS*PREVIOUS)
        self.assertGreater(seven.PARTIAL*lower, 524*10**76 * 2**456)

    def test_three_bit_loss(self):
        for k, expected in ((4, 3), (5, 15), (6, 7)):
            mod = 2**(k-1)
            self.assertEqual([v for v in range(1, mod, 2)
                              if (127*v - 873) % mod == mod//2], [expected])
        for k in range(1, 9):
            mod = 2**(3*k+2)
            q = -97 * pow(127, -1, mod) % mod
            self.assertEqual((127*36*q + 3492) % (4*mod), 0)
            self.assertEqual(72*(127*(55*q+97) - 6984), 110*(127*36*q+3492))
            if k <= 2:
                self.assertEqual(q, 1 if k == 1 else 225)
