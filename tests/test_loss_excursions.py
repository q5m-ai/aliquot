"""Exact witnesses and arithmetic for LOSS-EXCURSIONS.md, not a test of Dickson."""

from fractions import Fraction as F
from itertools import pairwise, product
from math import isqrt, prod
import unittest

from aliquot.certified import CertifiedFactorizer, verify_certificates, verify_factor_product
from aliquot.two_adic import _divisor_pair_sum
from research.certificates import seven_frequency as seven
from research.certificates.coverage_276 import N
from research.certificates.suppliers_276 import N as PREVIOUS


# One double miss, direct recapture into 6 mod 12 through a fourth power.
DIRECT = (243824935842, 284462425188, 434595371906, 217297685956, 194661617394)
# Two isolated double misses; no fourth power anywhere among the sources.
VIA_12 = (
    247726492438580775450, 417832017246406242468, 638354470793120648306,
    319177235396560324156, 246453308344179491364, 376525887748052000786,
    188262943874026000396, 145367589573615013524, 222089372959689604086,
)


def sigma_power(x, e):
    return sum(x**i for i in range(e + 1))


def primes(stop):
    return [n for n in range(2, stop) if all(n % j for j in range(2, isqrt(n) + 1))]


class LossExcursions(unittest.TestCase):
    def check_return(self, path, residues):
        self.assertEqual([n % 12 for n in path], residues)
        self.assertTrue(all(n > 6 for n in path))
        self.assertLess(path[-1], path[0])
        self.assertGreater(seven.height(path[-1]), seven.height(path[0])*seven.count(path).lower)
        engine = CertifiedFactorizer(max_work=2_000_000, max_bits=96)
        labels = [engine.factor(n) for n in path[:-1]]
        proven = verify_certificates(engine.export_certificates())
        for (n, y), factors in zip(pairwise(path), labels, strict=True):
            verify_factor_product(factors, n)
            self.assertTrue(all(p in proven for p, e in factors))
            divisors = product(*([p**k for k in range(e+1)] for p, e in factors))
            self.assertEqual(sum(prod(t) for t in divisors) - n, y)
        return labels

    def test_one_double_miss_with_direct_recapture(self):
        self.check_return(DIRECT, [6, 0, 2, 4, 6])
        self.assertEqual(seven.count(DIRECT), seven.Counts(1, 1, 0, 0, 1, 0))
        self.assertEqual(DIRECT[-2], 4 * 13**4 * 1902049)
        self.assertLess(5 * DIRECT[-1], 4 * DIRECT[0])
        for n, y in pairwise(DIRECT):
            self.assertEqual(_divisor_pair_sum(n), y)

    def test_two_isolated_double_misses_without_a_fourth_power(self):
        labels = self.check_return(VIA_12, [6, 0, 2, 4, 0, 2, 4, 0, 6])
        self.assertTrue(all(e <= 2 for row in labels for _, e in row))
        self.assertLess(10 * VIA_12[-1], 9 * VIA_12[0])
        self.assertEqual(seven.count(VIA_12), seven.Counts(1, 2, 0, 3, 0, 0))
        self.assertEqual([n//2 % 84 for n in VIA_12 if seven.state(n) == 'C'], [13, 1])
        # The two-adic test for a second loss is tight: the first recapture
        # cancels at depth five, whereas the second does not.
        def nu(n):
            return (n & -n).bit_length() - 1

        self.assertEqual([nu(127*n+3492) for n in VIA_12[1::3]], [8, 7, 4])
        self.assertEqual([nu(VIA_12[i]+VIA_12[i+1]) for i in (3, 6)], [5, 5])
        self.assertEqual([VIA_12[i]//36 % 256 for i in (1, 4)], [33, 129])
        self.assertEqual(VIA_12[3]//4 % 16, 15)
        # Invert twice from the last q = 5 mod 12 to get the search progression.
        q, modulus = 5, 12
        for _ in range(2):
            modulus *= 5688
            q = (5688*q - 94397) * pow(3355, -1, modulus) % modulus
        step = 12 * modulus
        offset = (12*q - 403) * pow(253, -1, step) % step
        self.assertEqual((offset, step), (2066444717, 4658881536))
        self.assertEqual(VIA_12[0], 450 * (offset + step * 118162119))
        for i in (1, 4):
            q, m, t, next_q = (VIA_12[i+j] // d for j, d in enumerate((36, 2, 316, 36)))
            self.assertEqual(2*m, 55*q + 91)
            self.assertEqual(m+3, 316*t)
            self.assertEqual(5688*next_q, 3355*q + 94397)

    def test_price_and_prefix_barriers(self):
        k, loss = F(385, 216), F(55, 96)
        self.assertEqual(F(_divisor_pair_sum(18), 18) * F(_divisor_pair_sum(36), 36), k)
        self.assertEqual(F(_divisor_pair_sum(36), 36) * F(3, 4) / 2, loss)
        self.assertEqual(k*loss, F(21175, 20736))
        self.assertLess(k*loss**2, F(3, 5))
        self.assertGreater(k**27 * loss**28, 1)
        self.assertLess(k**26 * loss**27, 1)
        self.assertGreater(256206 * 10**211, F(367, 100) * N)
        self.assertLess(PREVIOUS, F(7, 10) * N)
        self.assertGreater(F(367, 100) * loss**2, 1)
        self.assertGreater(F(367, 100) * k * loss**4, F(7, 10))
        self.assertGreater(F(367, 100) * k**2 * loss**4, 1)
        self.assertGreater(F(367, 100) * F(7, 6) * loss**3, F(7, 10))

    def test_backward_residues_at_two_and_three(self):
        # Formal partner equations only. The modulus here records just 2 and 3.
        r = (7, 13, 19, 31, 37, 43, 61)
        v = 7 * prod(p + 1 for p in r) // 4
        for k, direct in product(range(1, 9), (False, True)):
            if direct:
                n = 4 * 7**4
                self.assertEqual((14 * sigma_power(7, 4) - n) % 12, 6)
            else:
                t = (9 * 5**2 * 5 - v) * pow(v - prod(r), -1, 12) % 12
                self.assertEqual((t % 2, t % 3), (1, 1))
                n = 4 * prod(r) * t
            for _ in range(k):
                self.assertIn((n - 3) % 6, (1, 5))
                n = 2 * (n - 3)
            b, e = (5, 2) if k % 2 else (7, 4)
            v_b = 91 * sigma_power(b, e)
            q = (n - v_b) * pow(v_b - 36*b**e, -1, 12) % 12
            self.assertEqual(q % 6, 1)
            p = (12*b**e*q - 403) * pow(253, -1, 12) % 12
            self.assertEqual(p % 6, 5)
            v_c = 91 * sigma_power(5, 2)
            z = (450*p - v_c) * pow(v_c - 36*25, -1, 12) % 12
            self.assertEqual(z, 5)

    def test_small_prime_assignments(self):
        for l in primes(128)[2:]:
            # Three pairs of product one give every nonzero divisor-sum residue.
            units = set(range(1, l))
            pairs = {(1+x)*(1+pow(x, -1, l)) % l for x in units} - {0}
            two = {x*y % l for x in pairs for y in pairs}
            self.assertEqual({x*y % l for x in two for y in pairs}, units)
            for e in (2, 4):
                b = 1 if l in (5, 11, 17) else -1
                v = 91 * sigma_power(b, e)
                q = (6 - v) * pow(v - 36*b**e, -1, l) % l
                self.assertNotEqual(q, 0)
                choices = []
                for a in units:
                    alpha, delta = 7*a*a + 13*a + 13, 13*sigma_power(a, 2)
                    if alpha % l and (12*b**e*q - delta) % l:
                        p = (12*b**e*q - delta) * pow(alpha, -1, l) % l
                        choices.append((a, 18*a*a*p % l))
                self.assertTrue(choices)
                a, y = {5: (1, 4), 7: (2, 6)}.get(l, choices[0])
                self.assertIn((a, y), choices)
                # The B immediately before an A must admit a nonzero partner.
                c = next(c for c in range(1, l) if (91*sigma_power(c, 2) - y) % l
                         and (91*sigma_power(c, 2) - 36*c*c) % l)
                if l == 7:
                    self.assertEqual(36*b**e*q % l, -6 % l)
                    self.assertEqual(y, 6)
                if l == 5:
                    self.assertEqual(c, 1)
