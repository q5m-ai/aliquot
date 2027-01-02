"""Finite checks for 276-RETURNS.md. The comparison paths are NOT from 276."""

from fractions import Fraction as F
from itertools import combinations_with_replacement, pairwise
from math import gcd, isqrt, prod
import unittest

from aliquot import aliquot_sum
from aliquot.two_adic import _divisor_pair_sum
from research.certificates import coverage_276 as data
from research.certificates.three_coverage import score


def nu2(n):
    return (n & -n).bit_length() - 1


class Returns276Tests(unittest.TestCase):
    def check_path(self, path):
        for n, y in pairwise(path):
            self.assertEqual(aliquot_sum(n), y)
            self.assertEqual(_divisor_pair_sum(n), y)

    def test_new_label_and_nonsquare_classes(self):
        data.check_row()
        self.assertEqual((len(str(data.P52)), len(str(data.R))), (52, 142))
        self.assertEqual(data.R % 6, 5)
        modulus = 6 * data.K * (data.P52 + 1)
        v = -(data.N // 1782) % modulus
        self.assertEqual(gcd(v, modulus), 1)
        self.assertEqual((modulus % (27 * 2048), v % 27, v % 2048), (0, 1, 1249))
        residues = []
        for q in (5, 11, 17, 31, 557):
            self.assertEqual(modulus % q, 0)
            self.assertEqual(_divisor_pair_sum(q), 1)
            self.assertNotIn(v % q, {r*r % q for r in range(q)})
            residues.append(v % q)
        self.assertEqual(residues, [2, 8, 3, 21, 419])

    def test_three_units_of_two_adic_valuation(self):
        # For odd exponents, base mod 16 and exponent mod 16 suffice to
        # distinguish contributions 1, 2, 3 and >=4. Even powers are 1 mod 8.
        types = set()
        for p in range(1, 16, 2):
            for e in range(1, 16, 2):
                k = nu2(sum(p**i for i in range(e + 1)))
                if k <= 3:
                    types.add((p % 8, e % 8, k))
        patterns = set()
        for count in range(1, 4):
            for group in combinations_with_replacement(sorted(types), count):
                if sum(k for _, _, k in group) != 3:
                    continue
                if prod(p**e for p, e, _ in group) % 8 == 3:
                    patterns.add(tuple((p, e % (8 if count == 1 else 4)) for p, e, _ in group))
        self.assertEqual(patterns, {((3, 3),), ((1, 1), (3, 1))})

    def test_sparse_case_can_really_drop(self):
        v = 266227057
        path = [1782*v, 706062869226, 1156315309974, 1680615444978,
                2024196947901, 899643087969]
        self.check_path(path)
        self.assertEqual((v + data.N // 1782) % 7920, 0)
        self.assertNotEqual(v % 31, 21)
        self.assertEqual(nu2(v + aliquot_sum(v)), 5)
        self.assertEqual(path[2], 18 * 3**4 * 11 * 72098473)
        self.assertEqual(_divisor_pair_sum(72098473), 1)
        self.assertEqual(path[3], 18 * (59 * 5179)**2)
        self.assertLess(path[5], path[4])

    def test_even_rebound_and_recovery(self):
        self.assertEqual([(a, b) for a in range(13) for b in range(13)
                          if (18*a*a + b*b) % 13 == 0], [(0, 0)])

        def ratio(d):
            return F(_divisor_pair_sum(d), d)

        first = ratio(162) * ratio(9)
        second = ratio(18 * 13**2) * ratio(9 * 13**2)
        self.assertEqual((first, second), (F(134, 243), F(385, 507)))
        self.assertGreater(second, first)
        self.assertEqual(ratio(234) * second, F(1540, 1521))
        lower = 256206 * 10**211
        self.assertGreater(first * lower, 14128 * 10**212)
        self.assertGreater(first * lower, 2 * data.N)
        self.assertGreater(lower, F(367, 100) * data.N)

    def test_short_cycle_and_backward_bounds(self):
        primes = [p for p in range(2, 548) if all(p % d for d in range(2, isqrt(p) + 1))]
        self.assertEqual(len(primes), 101)
        self.assertGreater(prod(primes), 10**221)
        self.assertLess(prod(F(p, p-1) for p in primes[:-1]), 12)
        ceiling = 588 * 10**214 * 8**3 * 11
        self.assertLess(ceiling, 10**221)
        self.assertLess(2**358 * (2**359 - 1), 99635 * 10**211)
        self.assertGreater(2**366 * (2**367 - 1), ceiling)
        self.assertFalse(set(primes).intersection(range(360, 367)))
        self.assertEqual({((a*a+a+1)*(b*b+b+1)-(a*b)**2) % 5
                          for a in range(1, 5) for b in range(1, 5)}, {0, 2, 3, 4})
        self.assertGreater(F(385, 507) * F(35, 22), 1)
        self.assertGreater(F(11, 9) * F(35, 26) * (F(121, 81) * F(183, 169) - 1), 1)
        self.assertGreater(F(329, 198) * F(67, 54) * F(40, 81), 1)
        for p in (5, 7):
            self.assertNotIn(-2 % p, {i*i % p for i in range(p)})
            r = F(p*p+p+1, p*p)
            self.assertGreater((F(13, 6)*r - 1) * (F(13, 9)*r - 1), 1)

    def test_complete_excursion_budget_and_fourth_powers(self):
        k = F(7, 6) * F(55, 48) * F(55, 36)
        self.assertEqual(k, F(21175, 10368))
        self.assertGreater(k, 2)
        self.assertGreater(F(367, 100) * k, F(4, 3)**7)
        self.assertGreater(F(367, 100) * F(7, 6), max(2**2, F(4, 3)**5))
        self.assertGreater(F(367, 100) * k * F(55, 48), 2**3)
        self.assertEqual(F(7, 6) * F(55, 36) * F(3, 4)**2, F(385, 384))
        # Both exceptional transitions occur, here with the same 6-free part.
        r = 7**4 * 37
        self.check_path([18*r, 2552016, 4134064])
        self.assertEqual((2552016 % 9, 4134064 % 3), (3, 1))
        path = [89514, 104472, 178668, 338212, 355292, 355348, 389718]
        self.check_path(path)
        self.assertEqual(path[-2], 4*r)
        self.assertEqual([x % 12 for x in path], [6, 0, 0, 4, 8, 4, 6])
        self.assertEqual(score(path)[1], F(7, 8))
        self.assertEqual(F(7, 6) * F(4, 3) * F(55, 48) * F(3, 4)**2, F(385, 384))
        self.assertGreater(F(path[-1], path[0]), F(385, 384))
