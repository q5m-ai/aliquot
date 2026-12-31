"""Exact finite endpoint tests. No inference from finite runs to infinite orbits."""

from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import gcd, lcm
import unittest

from aliquot import aliquot_sum, factorize
from aliquot.two_adic import _divisor_pair_sum


def step(a, z):
    return Fraction(4*a + 7, 3*a)*z + Fraction(7*(a + 1), 3)


def lines(pairs):
    # Interpolate the complete real affine maps from two exact evaluations.
    for word in product(*pairs):
        y, z = 0, 1
        for a in word:
            y, z = step(a, y), step(a, z)
        yield z-y, y


def compatible(group, modulo_one):
    (a, b), *others = group
    conditions = []
    for u, v in others:
        s, t = u-a, v-b
        if s:
            conditions.append((s, t))
        elif t.denominator != 1 or (not modulo_one and t != 0):
            return False
    # Each nonconstant difference must vanish, or lie in Z. In the latter
    # case the inputs are rational arithmetic progressions. After common
    # scaling, pairwise intersection suffices by the generalized CRT.
    for (s, t), (u, v) in combinations(conditions, 2):
        det = s*v - u*t
        if modulo_one:
            scale = lcm(s.denominator, u.denominator)
            lattice = Fraction(gcd(int(scale*s), int(scale*u)), scale)
            if (det / lattice).denominator != 1:
                return False
        elif det:
            return False
    return True


def concentration(pairs, modulo_one):
    # At most eight words in these maximizations. Count coincident words
    # with multiplicity, and do not restrict the real start to a sample grid.
    maps = list(lines(pairs))
    for k in range(len(maps), 0, -1):
        if any(compatible(g, modulo_one) for g in combinations(maps, k)):
            return Fraction(k, len(maps))
    raise AssertionError('every single word can hit a point')


class SupplierEndpointTests(unittest.TestCase):
    def test_all_eight_choices_on_three_actual_sources(self):
        pairs = ((10589, 19), (113, 2593), (5, 79399))
        for i, (r, x) in enumerate(pairs):
            value = (293009, 396995, 714605)[i]
            self.assertEqual(step(r, r*x), value)
            self.assertEqual(step(x, r*x), value)
            self.assertEqual(aliquot_sum(12*r*x), 12*value)
            self.assertEqual(_divisor_pair_sum(12*r*x), 12*value)
        self.assertEqual(Counter(a*201191+b for a, b in lines(pairs)), {714605: 8})
        self.assertEqual(concentration(pairs, False), 1)
        self.assertEqual(concentration(pairs, True), 1)

    def test_integrality_without_a_real_coincidence(self):
        pairs = ((5, 199), (5, 19))
        self.assertEqual(concentration(pairs, False), Fraction(1, 2))
        self.assertEqual(concentration(pairs, True), 1)
        self.assertEqual(step(5, 995), 1805)
        self.assertEqual(Counter(a*995+b for a, b in lines(((5, 199), (5, 19)))),
                         {3263: 2, 2675: 2})
        self.assertEqual(_divisor_pair_sum(12*1805), 42348)
        self.assertNotIn(42348, (12*3263, 12*2675))

    def test_fixed_supplier_backward_construction(self):
        partners = (11679004049509, 842869, 739)
        h = len(partners)
        law = [5*partners[0]]
        for i, x in enumerate(partners):
            self.assertEqual(factorize(x), [(x, 1)])
            self.assertGreater(x, 9**h)
            self.assertEqual((2*x+7) % (3**h * 5**(h-1-i)), 0)
            if i+1 < h:
                self.assertGreater(x, partners[i+1])
                error = 9*x + 14 - 5*partners[i+1]
                self.assertGreater(error, 0)
                for suffix in product(*[(5, y) for y in partners[i+1:]]):
                    carried = error
                    for a in suffix:
                        carried *= Fraction(4*a+7, 3*a)
                        self.assertEqual(carried.denominator, 1)
            law = [step(a, y) for y in law for a in (5, x)]
            self.assertTrue(all(y.denominator == 1 for y in law))
        self.assertEqual((len(law), len(set(law))), (8, 4))

    def test_new_prime_not_dividing_the_output(self):
        # 109 is a new maximum, but the first output is 185.
        pairs = ((5, 19), (5, 109))
        self.assertEqual(step(19, 95), 185)
        self.assertEqual(concentration(pairs, False), Fraction(1, 2))
        self.assertEqual(concentration(pairs, True), Fraction(3, 4))
        extended = (*pairs, (383, 19))
        self.assertEqual(concentration(extended, False), Fraction(1, 4))
        self.assertEqual(concentration(extended, True), Fraction(1, 4))

    def test_energy_identity_including_real_collisions(self):
        law = Counter({95: Fraction(1)})
        for r, x in ((5, 19), (5, 37), (5, 19), (113, 37)):
            left = {step(r, y): m for y, m in law.items()}
            right = {step(x, y): m for y, m in law.items()}
            support = left.keys() | right.keys()
            norm = sum(m*m for m in law.values())
            drop = sum((left.get(y, 0)-right.get(y, 0))**2 for y in support) / 4
            law = {y: (left.get(y, 0)+right.get(y, 0))/2 for y in support}
            self.assertEqual(sum(law.values()), 1)
            self.assertEqual(norm - sum(m*m for m in law.values()), drop)
        self.assertLess(max(law.values()), 1)


if __name__ == '__main__':
    unittest.main()
