"""Exact witnesses, not a test of the infinite-orbit claim."""

import unittest

from aliquot import aliquot_sum, factorize
from aliquot.two_adic import _divisor_pair_sum


class HighCorePrimeArrivalTests(unittest.TestCase):
    def check_edge(self, n, m):
        self.assertEqual(aliquot_sum(n), m)
        self.assertEqual(_divisor_pair_sum(n), m)

    def test_first_return_to_same_core_and_residue_grows(self):
        cores = (18, 90, 90, 54, 18)
        primes = (251, 59, 97, 263, 971)
        path = [a * p for a, p in zip(cores, primes, strict=True)]
        self.assertEqual((7 * primes[0] + 13) // 6, 5 * 59)
        self.assertEqual([primes[i] % 60 for i in (0, -1)], [11, 11])
        for n, p in zip(path, primes, strict=True):
            self.assertEqual(factorize(n)[-1][0], p)
        for n, m in zip(path, path[1:]):
            self.check_edge(n, m)
            self.assertGreater(m, n)

    def test_classification_at_the_high_to_low_boundary(self):
        self.assertEqual([a for a in range(20, 33, 2) if _divisor_pair_sum(a) < 18], [22, 26])
        self.assertEqual(factorize(2081**2), [(2081, 2)])
        self.check_edge(2081**2, 2082)
        self.assertEqual(factorize(2082), [(2, 1), (3, 1), (347, 1)])

    def test_large_prime_on_growing_step_from_fixed_support(self):
        n = 6 * 5**6
        m = 3 * (3 * 5**6 - 1)
        self.check_edge(n, m)
        self.check_edge(m, 153138)
        self.assertLess(n, m)
        self.assertLess(m, 153138)
        self.assertEqual(factorize(n)[-1], (5, 6))
        self.assertEqual(factorize(m // 6), [(23, 1), (1019, 1)])
