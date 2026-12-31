"""Rational certificate and finite identities for SYNTHETIC-SUCCESSORS.md."""

from fractions import Fraction as F
from math import ceil, floor, gcd, isqrt, lcm
import unittest

from aliquot import aliquot_sum
from aliquot.two_adic import _divisor_pair_sum


def log_unit(z):
    """Enclose log(z) on [1, 2] by bounding the positive atanh tail."""
    assert 1 <= z <= 2
    u = (z - 1) / (z + 1)
    lo = 2 * sum(u ** (2 * k + 1) / (2 * k + 1) for k in range(12))
    return lo, lo + 2 * u**25 / (25 * (1 - u * u))


def log_bounds(a, b=1):
    """Outward rounding avoids huge common denominators in the sums."""
    z = F(a, b)
    assert z >= 1
    k = 0
    while z > 2:
        z /= 2
        k += 1
    lo, hi = log_unit(z)
    two_lo, two_hi = log_unit(F(2))
    scale = 10**12
    return (F(floor((lo + k * two_lo) * scale), scale),
            F(ceil((hi + k * two_hi) * scale), scale))


def prime_powers(limit):
    for p in range(2, limit + 1):
        if any(p % d == 0 for d in range(2, isqrt(p) + 1)):
            continue
        q = p
        while q <= limit:
            if q >= 3:
                yield p, q
            q *= p


def even_rate(d):
    return F(gcd(d, 2), d)


class SyntheticSuccessorTests(unittest.TestCase):
    def test_negative_reference_mean_and_dual_norm(self):
        # The intercept A occurs with opposite signs in c and b_3.
        lo54, hi54 = log_bounds(5, 4)
        lo95, hi95 = log_bounds(9, 5)
        lo32, hi32 = log_bounds(3, 2)
        lo52, hi52 = log_bounds(5, 2)
        lo43, hi43 = log_bounds(4, 3)
        a_lo, a_hi = -hi54 - F(9, 4) * hi95, -lo54 - F(9, 4) * lo95
        c_lo, c_hi = lo32 - F(5, 3) * hi52, hi32 - F(5, 3) * lo52
        b3_lo = lo43 + F(3, 5) * (c_lo - a_hi - F(7, 12) * hi32)
        b3_hi = hi43 + F(3, 5) * (c_hi - a_lo - F(7, 12) * lo32)
        self.assertTrue(0 < b3_lo <= b3_hi < 1)

        limit = 4096
        mean = a_hi + F(9, 4) * hi32
        norm = F(0)
        for p, q in prime_powers(limit):
            # I(q)/I(q/p) = (p*q - 1)/(p*q - p).
            b = b3_hi if q == 3 else log_bounds(p * q - 1, p * q - p)[1]
            m = F(9, 4) * even_rate(q) - F(7, 12) * even_rate(lcm(3, q))
            mean += b * m
            log_lower = log_bounds(q)[0]
            self.assertGreater(log_lower, 0)
            norm += q * b**2 / log_lower**2
        self.assertLess(mean, -F(101, 10000))
        self.assertLess(norm, F(66, 100))
        self.assertLess(mean + F(37, 9 * limit), -F(9, 1000))
        self.assertLess(norm + 1 / log_bounds(limit)[0], F(4, 5))
        self.assertGreater(F(9, 1000)**2 / F(4, 5), F(1, 10000))

    def test_duration_weighted_successor_counts(self):
        # Compare (6), using the full divisor sum, with actual successor bits.
        for seed, length in [(6, 8), (220, 9), (276, 20), (6480208, 2)]:
            path = [seed]
            for _ in range(length):
                path.append(aliquot_sum(path[-1]))
            sigmas = [n + _divisor_pair_sum(n) for n in path[:-1]]
            hits = {}
            for _, q in prime_powers(48):
                for d in (q, lcm(3, q)):
                    marks = [i for i, sigma in enumerate(sigmas) if sigma % d]
                    stops = marks + [length]
                    total = stops[0] * (seed % d == 0)
                    for i, end in zip(marks, stops[1:]):
                        total += (end - i) * (path[i] % d == sigmas[i] % d)
                    hits[d] = total
                    self.assertEqual(total, sum(x % d == 0 for x in path[1:]))
                # Independently use the two tangent slopes at each output.
                direct = sum(F(5, 3) if x % 3 == 0 else F(9, 4)
                             for x in path[1:] if x % q == 0)
                self.assertEqual(direct, F(9, 4) * hits[q] - F(7, 12) * hits[lcm(3, q)])

    def test_one_entry_then_persistence(self):
        p, q = 57859, 71
        self.assertEqual(p % 9, 7)
        self.assertEqual((q + 1) % 36, 0)
        first = 136 * p + 248
        self.assertEqual(first % (q * q), q)
        path = (112 * p, first, 12754608)
        self.assertEqual(path, (6480208, 7869072, 12754608))
        for n, x in zip(path, path[1:]):
            self.assertEqual(_divisor_pair_sum(n), x)
            self.assertEqual(x % 12, 0)
            self.assertNotEqual(x % 9, 0)
        self.assertNotEqual(sum(path[:2]) % 3, 0)
        self.assertEqual(sum(path[1:]) % 36, 0)
