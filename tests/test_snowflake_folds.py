"""Finite checks for the snowflake argument, not an escape test."""

from itertools import product
from math import gcd, prod
import unittest

from aliquot import aliquot_sum, factorize
from aliquot.two_adic import _divisor_pair_sum


class SnowflakeFoldTests(unittest.TestCase):
    def check_path(self, *terms):
        for n, m in zip(terms, terms[1:]):
            self.assertEqual(aliquot_sum(n), m)
            self.assertEqual(_divisor_pair_sum(n), m)

    def test_partial_recipes_count_identical_folds_once(self):
        for n in (1, 6, 12, 16, 36):
            powers = [[p**i for i in range(e+1)] for p, e in factorize(n)]
            layers = sorted(prod(recipe) for recipe in product(*powers))
            self.assertEqual(layers, [d for d in range(1, n+1) if n % d == 0])
            self.assertEqual(sum(layers[:-1]), aliquot_sum(n))
        self.check_path(12, 16, 15)

    def test_disappearing_largest_fold_and_exceptions(self):
        self.check_path(30, 42, 54)
        self.assertEqual(gcd(30, 42), 6)  # swap 5 for 7
        self.assertEqual(gcd(42, 54), 6)  # swap 7 for two copies of 3
        self.check_path(6, 6)             # largest prime is only 3
        self.check_path(140, 196)         # 2 is repeated; 7 survives
        self.assertEqual(factorize(140), [(2, 2), (5, 1), (7, 1)])
        self.assertEqual(factorize(196), [(2, 2), (7, 2)])

    def test_a_deficient_rough_cofactor_cannot_be_retained_in_full(self):
        # p=13 exceeds sigma(6); v=17*67 is supported above p. One prime in
        # v still survives via 17 | 67+1; the proof does not require gcd=1.
        d, p, v = 6, 13, 17*67
        n, m = d*p*v, 116790
        self.check_path(n, m)
        self.assertEqual(factorize(v), [(17, 1), (67, 1)])
        sigma_v = v + _divisor_pair_sum(v)
        self.assertTrue(v < sigma_v < 2*v)
        supplier = (d + _divisor_pair_sum(d)) * (p+1)
        self.assertEqual(n+m, supplier * sigma_v)
        self.assertEqual(gcd(v, supplier), 1)
        self.assertEqual(gcd(v, m), gcd(v, sigma_v))
        self.assertEqual(gcd(v, m), 17)

    def test_fixed_core_affine_block_and_modular_return(self):
        d, xs = 24, (43, 67, 103, 157, 238)
        self.check_path(*(d*x for x in xs))
        for x, y in zip(xs, xs[1:]):
            self.assertEqual(factorize(x), [(x, 1)])
            self.assertEqual(gcd(d, x), 1)
            self.assertEqual(2*y, 3*x + 5)
        self.assertEqual(factorize(xs[-1]), [(2, 1), (7, 1), (17, 1)])
        # The map continues modulo 43, NOT necessarily on the aliquot orbit.
        p = xs[0]
        image = [(3*z+5) * pow(2, -1, p) % p for z in range(p)]
        self.assertEqual(sorted(image), list(range(p)))
        z = image[0]
        for _ in range(20):
            self.assertNotEqual(z, 0)
            z = image[z]
        self.assertEqual(z, 0)

    def test_two_folds_can_change_together_without_descent(self):
        n, m = 6*13*31, 6*17*29
        self.check_path(n, m)
        self.assertEqual(gcd(n, m), 6)
        self.assertEqual(factorize(n//6), [(13, 1), (31, 1)])
        self.assertEqual(factorize(m//6), [(17, 1), (29, 1)])
        self.assertGreater(m, n)
