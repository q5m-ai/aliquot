"""Block identities for VOJTA-LOSS-FREQUENCY.md, not tests of Theorem A."""

from fractions import Fraction as F
from itertools import pairwise
from math import gcd, isqrt, lcm, prod
import unittest

from aliquot.two_adic import _divisor_pair_sum as s
from research.certificates.seven_frequency import edge


def log_derivatives(cores, partners):
    # Differentiate the rational affine equations, not the integer-valued s.
    slope = 1
    result = [F(1)]
    for i, (d, next_d) in enumerate(pairwise(cores)):
        slope *= F(s(d), next_d)
        result.append(slope * partners[0] / partners[i+1])
    return result


class BlockHeightTests(unittest.TestCase):
    def test_charged_square_and_joint_denominator(self):
        # An actual B -> C -> D -> B passage on a different seed from 276.
        terms = (23394564, 35741786, 21211012, 16096188)
        cores = (36, 2*17**2, 4*199, 12*1039)
        partners = (649849, 61837, 26647, 1291)
        for d, p, n in zip(cores, partners, terms, strict=True):
            self.assertEqual((s(p), gcd(d, p), d*p), (1, 1, n))
        self.assertEqual([s(p) for p in (17, 199, 1039)], [1, 1, 1])
        self.assertEqual([n % 12 for n in terms], [0, 2, 4, 0])
        self.assertEqual([s(n) for n in terms[:-1]], list(terms[1:]))
        self.assertEqual([edge(n, y).cost for n, y in pairwise(terms)], [0, 1, 0])
        self.assertEqual(s(cores[1]), 7**3)
        self.assertEqual(gcd(17**2 * prod(partners), s(cores[1])), 1)

        jets = log_derivatives(cores, partners)
        # A unit formal change to z_0 tests the derivative since all maps are
        # affine with the cores fixed. The changed values need not be primes.
        shifted = partners[0] + 1
        for i, (d, next_d) in enumerate(pairwise(cores)):
            shifted = (s(d)*shifted+d+s(d)) / F(next_d)
            self.assertEqual(jets[i+1], (shifted-partners[i+1])*partners[0]/partners[i+1])
        common = lcm(*(v.denominator for v in jets))
        self.assertEqual(common, prod(terms[1:]) // 4)
        self.assertEqual(common, 3050708305445898497304)
        self.assertNotEqual(common, jets[-1].denominator)
        vector = [int(j*common) for j in jets]
        self.assertEqual((gcd(*vector), max(vector)), (1, common))
        self.assertEqual(common * partners[0] * s(cores[0]) * s(cores[2])
                         % (17**2 * prod(partners)), 0)

    def test_repeated_partner_counts_once(self):
        self.assertEqual(s(28), 28)
        jets = log_derivatives([4]*5, [7]*5)
        self.assertEqual(jets, [F(3, 4)**i for i in range(5)])
        self.assertEqual(lcm(*(v.denominator for v in jets)), 4**4)
        self.assertNotEqual((4**4 * 7 * 3**4) % 7**5, 0)

    def test_exclusion_of_square_base_collisions(self):
        for p in range(2, 200, 3):
            if all(p % i for i in range(2, isqrt(p)+1)):
                self.assertNotIn(0, {(t*t+3*t+3) % p for t in range(p)})
        # Outside the residue restriction, 7 really divides the slope at 17.
        self.assertEqual((17*17+3*17+3) % 7, 0)
