"""Bounded arithmetic and crossing checks, not tests of an asymptotic theorem."""

from fractions import Fraction
from math import gcd, lcm
import unittest

from aliquot.two_adic import _divisor_pair_sum


def abundancy(n):
    return 1 + Fraction(_divisor_pair_sum(n), n)


class PolynomialTemplateTests(unittest.TestCase):
    def test_concatenation_is_a_polynomial_in_one_power(self):
        for e in range(1, 13):
            z = 2**e
            word = "1" * e + "0" * e + "1" * e
            self.assertEqual(int(word, 2), (z - 1) * (z*z + 1))
            # A nonzero prefix, a leading zero in a repeated block, and an
            # affine count with negative intercept. Keep the full block length.
            word = "1" + "01" * (2*e - 1) + "0" * e
            multiplier = Fraction(z**4, 4)
            self.assertEqual(int(word, 2), (multiplier + (multiplier - 1)/3) * z)

    def test_degree_split_preserves_validity_and_denominator_precision(self):
        # Splitting degree one to degree two: e=2k+a. Only the odd class
        # of (2**e+1)/3 gives integers; both classes must be checked.
        for k in range(10):
            for a in (0, 1):
                value = Fraction(2**a * (2**k)**2 + 1, 3)
                self.assertEqual(value, Fraction(2**(2*k+a) + 1, 3))
                self.assertEqual(value.denominator == 1, a == 1)
        # r=3 gives 3. Matching the numerator mod 9 only ensures divisibility
        # by 3 after division. Mod 27 it also freezes the exact exponent one.
        self.assertEqual([(2**e + 1) % 9 for e in (3, 9)], [0, 0])
        self.assertEqual([((2**e + 1)//3) % 9 for e in (3, 9)], [3, 0])
        for m in range(5):
            self.assertEqual(((2**(3 + 18*m) + 1)//3) % 9, 3)

    def test_root_count_on_a_progression_with_a_negative_offset(self):
        p, M, r = 17, lcm(1, 2, 3), -26
        d = next(h for h in range(1, p) if pow(2, h, p) == 1)
        period = d // gcd(d, M)
        self.assertEqual((d, period), (8, 4))
        # G(z)=(z-1)(z-4): two roots in a period of b**M, not of length d.
        modular_hits, valid_hits = [], []
        for m in range(1, 13):
            e = M*m + r
            z_mod_p = pow(2, e, p)  # a unit even for negative e
            if (z_mod_p - 1)*(z_mod_p - 4) % p == 0:
                modular_hits.append(m)
            if e >= 0:
                z = 2**e
                value = (z - 1)*(z - 4)
                if value > 0 and value % p == 0:
                    valid_hits.append(m)
        self.assertEqual(modular_hits, [2, 3, 6, 7, 10, 11])
        self.assertEqual({m % period for m in modular_hits}, {2, 3})
        self.assertEqual(valid_hits, [6, 7, 10, 11])

    def test_singular_offset_distinguishes_support_from_exact_valuations(self):
        # P(z)=(2z-1)/9 has a root at 2**(-1). At e=M*m-1 the numerator
        # is 2**(M*m)-1. A denominator prime in 2**M-1 need NOT survive yet.
        M = lcm(1, 2, 3)
        self.assertEqual((2**M - 1)//9, 7)
        for m in range(1, 5):
            e = M*m - 1
            value, remainder = divmod(2 * 2**e - 1, 9)
            self.assertEqual(remainder, 0)
            self.assertEqual(value % 7, 0)
        # With Y=9, 3 now survives the denominator, uniformly in these m.
        M = lcm(*range(1, 10))
        self.assertEqual(M, 2520)
        for m in range(1, 5):
            self.assertEqual(pow(2, M*m, 27), 1)
        # The saturated product on the support of 63 is not I(63).
        self.assertEqual(abundancy(63), Fraction(104, 63))
        self.assertLess(abundancy(63), Fraction(3, 2) * Fraction(7, 6))

    def test_pinned_nonmonomial_leaves_an_exact_candidate_from_above(self):
        # P_i=z(z+1), P_j=(5z^2+1)/3. A_j/A_i=5/3 and e'-e=0 is a
        # candidate ratio; equality at the anchor cannot be assumed absent.
        J = []
        for e in (1, 7, 13):
            z = 2**e
            self.assertEqual((5*z*z + 1) % 3, 0)
            J.append(2 * abundancy(z + 1))  # saturate only the base prime 2
            self.assertEqual(abundancy(z*(z + 1)) / J[-1], Fraction(2*z - 1, 2*z))
        self.assertEqual(J, [1 + Fraction(5, 3), Fraction(352, 129), Fraction(21856, 8193)])
        self.assertLess(J[0], J[2])
        self.assertLess(J[2], J[1])  # above the anchor, not monotone in e

    def test_monomial_edges_are_not_forbidden_at_small_exponents(self):
        # Actual edges from 3*2**e into a second monomial template 2**h.
        internal = []
        ratios = []
        for e in range(13):
            z = 2**e
            x = 3*z
            y = _divisor_pair_sum(x)
            self.assertEqual(y, 5*z - 4)
            ratios.append(Fraction(y, x))
            if (y & (y - 1)) == 0:
                internal.append((x, y))
        self.assertEqual(internal, [(3, 1), (12, 16)])
        self.assertTrue(all(a < b for a, b in zip(ratios, ratios[1:])))
        self.assertLess(ratios[-1], Fraction(5, 3))

    def test_last_crossing_segment_and_first_overshoot(self):
        path = [6500, 8788, 7872, 13464, 28656]
        self.assertEqual([_divisor_pair_sum(x) for x in path[:-1]], path[1:])
        low, high, X = 2**13, 2**14, 20_000
        self.assertLess(max(path[:-1]), X)
        self.assertGreater(path[-1], X)  # only this vertex can be lost to the cutoff
        first_high = next(i for i, x in enumerate(path) if x >= high)
        last_low = max(i for i in range(first_high) if path[i] < low)
        self.assertEqual((last_low, first_high), (2, 4))  # after a return from 8788
        for x, y in zip(path[last_low:first_high], path[last_low+1:first_high+1]):
            self.assertLess(x, high)
            self.assertGreaterEqual(y, low)
        # One edge can meet the height inequalities at multiple integer levels.
        # No claim that these finite levels are arithmetically good barriers.
        x, y = path[-2:]
        self.assertEqual([L for L in range(20) if x < 2**(L+1) and 2**L <= y], [13, 14])
