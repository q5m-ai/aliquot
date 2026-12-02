"""Exact checks on the mechanisms in the issue #28 follow-ups, not asymptotic tests."""

from collections import Counter
from fractions import Fraction
from math import gcd, prod
import unittest

from aliquot import aliquot_sum, factorize
from aliquot.two_adic import _divisor_pair_sum


class ClosedSetExtensionTests(unittest.TestCase):
    def test_two_transfers_fill_one_parity_without_inverting_the_input_unit_plus_one(self):
        M = 8 * 9
        for d in (1, 2**6):  # S={2,3}, sigma(d) is a unit at both
            sigma = d + _divisor_pair_sum(d)
            modulus = d * M  # division by d must still leave precision M
            T = d * pow(sigma, -1, modulus)
            for u in (5, 7, 11, 13):  # includes u=-1 mod 3
                y = sigma * (u + 1) * T - d * u
                self.assertEqual(y % modulus, d)
                self.assertEqual((y // d) % M, 1)
            images = {(2 * sigma * t - d) % M for t in range(M)}
            self.assertEqual(images, set(range(d % 2, M, 2)))
        # If one skips the exponent replacement: d=2, sigma(d)=3 is NOT a unit.
        self.assertNotIn(0, {(6 * t - 2) % M for t in range(M)})

    def test_square_suffix_at_a_composite_base_and_a_coprime_group_modulus(self):
        # 241 has four base-6 digits, is 1 mod 8, 3 and 5, but is not a square.
        v, suffix, group = 241, 6**4, 5
        roots = {r for r in range(suffix) if r*r % suffix == v}
        self.assertEqual(roots, {103, 265, 383, 545, 751, 913, 1031, 1193})
        joint = {r for r in range(suffix * group) if (r*r - v) % (suffix * group) == 0}
        self.assertEqual(len(joint), 2 * len(roots))
        self.assertEqual({r % group for r in joint}, {1, 4})
        # Congruent to 1 mod both odd primes and mod 4, but not mod 8.
        self.assertFalse(any((r*r - 61) % suffix == 0 for r in range(suffix)))

    def test_parity_switch_has_distinct_images_for_one_fixed_cofactor(self):
        for e in (1, 2):
            for u in (1, 3):
                a = e * u**2
                slope, images = aliquot_sum(a), []
                for r in (5, 7, 11):
                    n = a * r**2
                    y = _divisor_pair_sum(n)
                    self.assertEqual(y, slope * r**2 + (slope + a) * (r + 1))
                    self.assertNotEqual(y % 2, n % 2)
                    images.append(y)
                    # Pin an odd prime to exponent ONE instead: preserve parity.
                    self.assertEqual(_divisor_pair_sum(a*r) % 2, (a*r) % 2)
                self.assertLess(images[0], images[1])
                self.assertLess(images[1], images[2])
            a, r = e * 9, 3  # r also divides u: the image polynomial is wrong here
            s = aliquot_sum(a)
            self.assertNotEqual(_divisor_pair_sum(a * r**2), s * r**2 + (a + s) * (r + 1))

    def test_refined_prime_class_uses_the_cofactor_not_the_multiple(self):
        D, m, a = 42, 12, 5
        m_star = 2 * 5 * 7  # example sampling modulus: overlaps both D and m
        H = m * 5 * 7
        c, = (t for t in range(H) if t % m == a and t % 35 == 1)
        good = []
        for n in range(1, 2 * D * H + 1):
            if n % (D * H) == D * c:
                self.assertEqual(n % D, 0)
                self.assertEqual((n // D) % m, a)
                self.assertEqual(gcd(n // D, m_star), 1)
                self.assertNotEqual(gcd(n, m_star), 1)
                good.append(n // D)
        self.assertEqual(good, [281, 701])


class OrbitVisitExtensionTests(unittest.TestCase):
    def test_ratio_drift_can_come_from_the_target_despite_a_preserved_gcd(self):
        x, y, M = 34, 20, 6
        self.assertEqual(_divisor_pair_sum(x), y)
        self.assertEqual((x + y) % M, 0)
        self.assertEqual(gcd(x, M), gcd(y, M))
        g = gcd(x, M)
        truncated = 1 + Fraction(aliquot_sum(g), g)
        errors = [1 + Fraction(aliquot_sum(n), n) - truncated for n in (x, y)]
        self.assertEqual(errors, [Fraction(3, 34), Fraction(3, 5)])
        self.assertGreater(errors[1] - errors[0], Fraction(1, 2))

    def test_same_five_exponents_on_two_distinct_actual_runs(self):
        left = (118, 62, 34, 20, 22, 14)
        right = (886, 446, 226, 116, 94, 50)
        exponents = (1, 1, 1, 2, 1)
        for path in (left, right):
            for x, y, a in zip(path, path[1:], exponents):
                self.assertEqual(factorize(x), [(2, a), (x >> a, 1)])
                self.assertEqual(_divisor_pair_sum(x), y)
                self.assertEqual(y, Fraction(2**a - 1, 2**a)*x + 2**(a+1) - 1)
        slope = prod(Fraction(2**a - 1, 2**a) for a in exponents)
        self.assertEqual(slope, Fraction(3, 64))
        self.assertEqual((right[0] - left[0]) % slope.denominator, 0)
        self.assertEqual(right[-1] - left[-1], slope * (right[0] - left[0]))

    def test_visits_include_reentries_and_prime_use_has_a_buffer(self):
        path = [30, 42, 54, 66, 78, 90, 144, 259, 45, 33, 15, 9, 4, 3, 1]
        self.assertEqual([_divisor_pair_sum(x) for x in path], path[1:] + [0])
        self.assertEqual([x for x in path if x <= 50], [30, 42, 45, 33, 15, 9, 4, 3, 1])

        def uses(limit):
            # A fixed list cutoff of 3, not a test of the asymptotic constant.
            return Counter(p for x in path if x <= limit for p, _ in factorize(x)
                           if p > 2 and (p + 1) // ((p + 1) & -(p + 1)) <= 3)

        self.assertEqual(uses(50)[3], 7)
        self.assertEqual(uses(100), {3: 11, 5: 4, 7: 1, 11: 2})  # once per term

    def test_joint_sieve_uses_the_landing_primes_and_exact_source_exponents(self):
        v = 37 * 907
        z = _divisor_pair_sum(v)
        self.assertEqual(z, 945)
        self.assertGreater(_divisor_pair_sum(z), z)
        self.assertEqual(factorize(v), [(37, 1), (907, 1)])
        primes = (3, 5, 7)  # prime divisors of z, NOT of v
        self.assertEqual(gcd(z, v + z), 1)
        units = [j for j in range(105) if gcd(j, 105) == 1]
        allowed = [j for j in units if all((j + 1) % p != 0 for p in primes)]
        self.assertEqual(Fraction(len(allowed), len(units)),
                         prod(Fraction(p - 2, p - 1) for p in primes))
        for r in (37, 907):
            self.assertIn(r % 105, allowed)
        self.assertNotEqual((25 + _divisor_pair_sum(25)) % 3, 0)  # 5=-1 mod 3, but squared
        # Roughness of the source does not force an odd landing divisor.
        self.assertEqual(_divisor_pair_sum(11**2), 12)  # even, divisible by perfect 6
