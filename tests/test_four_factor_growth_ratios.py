"""Finite exact checks for the growth-ratio follow-up, not an escape test."""

from fractions import Fraction as F
from itertools import combinations
from math import prod
import unittest

from aliquot import aliquot_sum, factorize
from aliquot.two_adic import _divisor_pair_sum


class FourFactorGrowthRatioTests(unittest.TestCase):
    def check_path(self, terms):
        for n, m in zip(terms, terms[1:]):
            self.assertEqual(aliquot_sum(n), m)
            self.assertEqual(_divisor_pair_sum(n), m)

    def check_pairs(self, pairs):
        for r, p in pairs:
            self.assertLess(3, r)
            self.assertEqual(factorize(r*p), [(r, 1), (p, 1)])
        self.check_path([6*r*p for r, p in pairs])

    def test_limit_values_and_affine_denominator(self):
        def abundancy(d):
            return 1 + F(_divisor_pair_sum(d), d)

        self.assertEqual([d for d in range(1, 20) if abundancy(d) >= 2], [6, 12, 18])
        self.assertEqual(abundancy(28), 2)
        for d, t in ((12, 6), (18, 12), (20, 20), (70, 35), (6*5, 5), (6*13, 13)):
            self.assertEqual(abundancy(d), 2 + F(2, t))
        primes = [1289, 1721, 2297]  # actual consecutive visits to core 12
        self.check_path([12*p for p in primes])
        a, b = (abundancy(12) - 1).as_integer_ratio()
        U = [(a-b)*p+a+b for p in primes]
        self.assertEqual(U[0] % b**2, 0)
        for x, y in zip(U, U[1:]):
            self.assertEqual(b*y, a*x)

    def test_additive_and_relative_curvature_can_disagree(self):
        n, m, z = 4218, 4902, 5658
        self.check_path([n, m, z])
        turn = F(z, m) - F(m, n)
        self.assertEqual(n*z - m*m, -164_160)
        self.assertEqual(n*m*turn, n*z - m*m)
        self.assertEqual(m*turn + n*(F(m, n)-1)**2, z-2*m+n)
        self.assertEqual(z-2*m+n, 72)
        # The transitions away from a prime and a square can instead raise R.
        for a, b, c in ((23, 25, 37), (49, 65, 103)):
            self.check_path([6*a, 6*b, 6*c])
            self.assertGreater(F(c, b), F(b, a))

    def test_drop_of_the_smaller_prime_and_cost_of_holding_it(self):
        (r, p), (t, q) = (103, 22067), (101, 22943)
        self.check_pairs([(r, p), (t, q)])
        m, v = r*p, t*q
        h, g = F(_divisor_pair_sum(m), m), F(_divisor_pair_sum(v), v)
        self.assertEqual(g-h, (r-t)*(F(1, r*t)-F(1, v)) - 2*(r+1)*h/v)
        self.assertGreaterEqual(2*r*r*(g-h), 4-20*F(r, p))
        # The rise is within one percent of the quadratic scale on this edge.
        self.assertTrue(1 < 2*(g-h)/(2*h)**2 < F(101, 100))
        partners = [19, 29, 43]
        self.check_pairs([(5, p) for p in partners])
        self.check_path([6*5*partners[-1], 6*313])
        shifts = [p+5+1 for p in partners]
        self.assertEqual(shifts, [25, 35, 49])  # two unchanged edges, three sources
        self.assertEqual(5**2*shifts[-1], 7**2*shifts[0])

    def test_earlier_gap_record_need_not_have_comparable_prime_sum(self):
        (r, p), (t, q) = (5, 881), (37, 167)
        self.check_pairs([(r, p), (t, q)])
        self.assertLess(r*p, t*q)
        self.assertGreater(r+p, 2*(t+q))
        # W_0 = S_0 - 2 sqrt(m_0) exceeds even S_1: the large-record case.
        self.assertGreater((r+p-t-q)**2, 4*r*p)

    def test_drift_labels_and_gap_determinant(self):
        def labels_and_gaps(pairs):
            self.check_pairs(pairs)
            S = sum(pairs[0])
            labels, gaps = [], []
            for j, (r, p) in enumerate(pairs):
                k, z = r+p-S-4*j, p-r
                error = k*k + 8*j*(k+1) - 8*sum(labels)
                self.assertEqual(z*z, (pairs[0][1]-pairs[0][0])**2 + 2*S*k + error)
                labels.append(k)
                gaps.append(z)
            return labels, gaps

        # Equal endpoint labels below the interval maximum are allowed.
        labels, gaps = labels_and_gaps([(7, 13), (7, 19), (11, 17)])
        self.assertEqual(labels, [0, 2, 0])
        self.assertEqual(gaps[-1]**2-gaps[0]**2, 8*2-8*sum(labels[:2]))

        labels, gaps = labels_and_gaps([(5, 47), (11, 31), (7, 61), (5, 113), (11, 73)])
        self.assertEqual(labels, [0, -14, 8, 54, 16])

        def vandermonde(xs):
            return prod(y-x for x, y in combinations(xs, 2))

        for d, expected in ((3, 17088), (4, 1426212864)):
            ks = labels[:d+1]
            cof = [(-1)**(i+d) * vandermonde(ks[:i]+ks[i+1:]) for i in range(d+1)]
            for j in range(d+1):  # which Taylor monomials survive?
                self.assertEqual(sum(c*k**j for c, k in zip(cof, ks)),
                                 0 if j < d else vandermonde(ks))
            self.assertEqual(sum(c*z for c, z in zip(cof, gaps)), expected)

    def test_acceleration_determinant_has_strict_power_savings(self):
        b = F(1, 500)
        for d, lo, hi, bounds in (
            (4, F(59, 100), F(64, 100), (F(-11, 100), F(-18, 125), F(-79, 500))),
            (3, F(64, 100), F(70, 100), (F(-47, 250), F(-19, 100), F(-133, 500))),
        ):
            e = b*d*(d-1)/2
            endpoints = [(d-(2*d-1)*z+b*d*(d+1)/2,
                          e+2*b-d+(2*d-2)*z, e+1+b*(d+1)-2*z) for z in (lo, hi)]
            self.assertEqual(tuple(map(max, zip(*endpoints))), bounds)
            self.assertLess(max(bounds), 0)
