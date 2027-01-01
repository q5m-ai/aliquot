"""Finite arithmetic in research/SCORED-SURVIVAL.md, not a test of the limit."""

from fractions import Fraction
from math import prod
import unittest

from aliquot import aliquot_sum
from aliquot.two_adic import _divisor_pair_sum


class ScoredSurvivalTests(unittest.TestCase):
    def test_boundary_coordinates(self):
        # At ceiling 60 three probes share one exit; the other exits are separate.
        # Each row is a proposed coordinate functional in the transition basis.
        rows = {64: {56: 2}, 66: {30: 8, 42: 4, 54: 2}, 76: {48: 2}, 108: {60: 2}}
        successors = {n: _divisor_pair_sum(n) for n in range(1, 61)}
        self.assertEqual(set(rows), {y for y in successors.values() if y > 60})
        for port, row in rows.items():
            for n, y in successors.items():
                # The row annihilates every e_n - 2 e_s(n), including at 6 and 28.
                self.assertEqual(row.get(n, 0), 2 * (row.get(y, 0) + (y == port)))
        # Compare the cheapest probe on each line with the first arrivals
        # found by following the actual edges, not by comparing their sizes.
        first = {}
        for seed in successors:
            seen = set()
            n = seed
            while n in successors and n not in seen:
                seen.add(n)
                n = successors[n]
            if n > 60:
                first.setdefault(n, seed)
        self.assertEqual({y: min(row) for y, row in rows.items()}, first)

    def test_504_terminates(self):
        path = (504, 1056, 1968, 3240, 7650, 14112, 32571, 27333, 12161, 1, 0)
        for x, y in zip(path, path[1:]):
            self.assertEqual(aliquot_sum(x), y)
            self.assertEqual(_divisor_pair_sum(x), y)

    def test_distinct_edges_at_the_peak_of_504(self):
        # The odd quotients are not an aliquot sequence. The multiplier can
        # change between edges, including at the final boundary replacement.
        ceiling = 32571
        odd = (3, 5, 7, 9, 11, 13, 15, 33, 63, 97, 99, 141, 243)
        cores = (28, 6, 6, 6, 6, 6, 28, 28, 6, 6, 6, 28)
        edges = [(c * m, c * t) for c, m, t in zip(cores, odd[:-1], odd[1:], strict=True)]
        self.assertLessEqual(168 * odd[-2], ceiling)
        self.assertGreater(168 * odd[-1], ceiling)
        # Check the discarded last edge and the third parity branch as well.
        self.assertEqual(_divisor_pair_sum(edges[-1][0]), edges[-1][1])
        self.assertEqual(_divisor_pair_sum(8 * 21), 8 * 39)
        edges[-1] = (168 * odd[-2], 51192)
        for x, y in edges:
            self.assertLessEqual(x, ceiling)
            self.assertLess(x, y)
            self.assertEqual(_divisor_pair_sum(x), y)
        self.assertEqual(len({x for x, _ in edges}), len(edges))
        self.assertEqual(len({min(y, ceiling + 1) for _, y in edges}), len(edges))
        self.assertNotEqual(edges[0][1], edges[1][0])
        self.assertEqual(prod(Fraction(y, x) for x, y in edges), Fraction(51192, 504))
