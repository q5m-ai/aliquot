"""Exact finite checks for research/SYNTHETIC-ALIQUOT.md, not tests of RH."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import prod
import unittest

from aliquot import aliquot_sum, factorize
from aliquot.two_adic import _divisor_pair_sum


def divisors_above_one(n):
    return [d for d in range(2, n + 1) if n % d == 0]


class SyntheticAliquotTests(unittest.TestCase):
    def test_equal_products_are_not_equal_choices(self):
        for path, copies in [((6, 6, 6), 1), ((12, 16, 15), 2)]:
            sources = path[:-1] * copies
            choices = [divisors_above_one(n) for n in sources]
            words = Counter(prod(word) for word in product(*choices))
            mass = sum(Fraction(count, w) for w, count in words.items())
            self.assertEqual(mass, Fraction(path[-1], path[0]) ** copies)

            # Independently add exponent labels in the abelian code.
            moduli = {p: 1 + copies * e for p, e in factorize(prod(path[:-1]))}
            labels = Counter({(0,) * len(moduli): Fraction(1)})
            for ds in choices:
                merged = Counter()
                for d in ds:
                    exponents = dict(factorize(d))
                    for key, weight in labels.items():
                        new = tuple((v + exponents.get(p, 0)) % moduli[p]
                                    for v, p in zip(key, moduli))
                        merged[new] += weight / d
                labels = merged
            self.assertEqual(len(labels), len(words))
            collisions = sum(weight ** 2 for weight in labels.values())
            self.assertEqual(collisions, sum(Fraction(c, w) ** 2 for w, c in words.items()))
            self.assertGreaterEqual(collisions * prod(moduli.values()), mass ** 2)
            identical = prod(sum(Fraction(1, d * d) for d in ds) for ds in choices)
            self.assertGreater(collisions, identical)
            if path[0] == 6:
                self.assertEqual((identical, collisions), (Fraction(49, 324), Fraction(49, 216)))

    def test_resonator_overlap_including_disjoint_boxes(self):
        for k in (1, 2, 3):
            box = {2 ** a * 3 ** b for a, b in product(range(k + 1), repeat=2)}
            for u, v in product(range(k + 3), repeat=2):
                d = 2 ** u * 3 ** v
                shifted = {d * a for a in box}
                overlap = max(k + 1 - u, 0) * max(k + 1 - v, 0)
                self.assertEqual(len(box ^ shifted), 2 * (len(box) - overlap))
                self.assertLessEqual(Fraction(len(box ^ shifted), 2 * len(box)),
                                     Fraction(u + v, k + 1))

    def test_record_correction_after_a_dip(self):
        n = peak = 276
        gain = Fraction(1)
        for _ in range(10):
            successor = _divisor_pair_sum(n)
            if successor > peak:
                multiplier = sum(Fraction(1, d) for d in divisors_above_one(n))
                gain *= Fraction(n, peak) * multiplier
                peak = successor
            n = successor
        self.assertEqual(peak, 5964)
        self.assertEqual(gain, Fraction(peak, 276))

    def test_two_suppliers_freeze_the_small_part(self):
        # Small instance of the transport step only: Z=3, D=3, J=36.
        q, r = 71, 362951
        self.assertEqual((q + 1) % 36, 0)
        self.assertEqual((r + 1) % (36 * q * q), 0)
        self.assertEqual(factorize(3 * q * r), [(3, 1), (q, 1), (r, 1)])
        path = (3 * q * r, 27221613, 9812883)
        for a, b in zip(path, path[1:]):
            self.assertEqual(_divisor_pair_sum(a), b)
            self.assertEqual(aliquot_sum(a), b)
            self.assertEqual((a + b) % 36, 0)
        self.assertEqual((path[0] + path[1]) % (q * q), 0)
        self.assertEqual([n % 36 for n in path], [3, 33, 3])
