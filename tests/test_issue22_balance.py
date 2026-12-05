"""Finite parts of the 70/110 balance argument; not a search for the bound H."""

from itertools import product
import unittest

from research.certificates.balanced_70_110 import STAGES, period_sieve


class BalanceTests(unittest.TestCase):
    def test_translation_mod_13_and_why_least_period_matters(self):
        def image(word, x):
            for letter in word:
                a, b, d = (37, 72, 35) if letter == 'A' else (1961, 9756, 1925)
                x = (a*x+b) * pow(d, -1, 13) % 13
            return x

        # BA o (AB)^(-1) sends image(AB,x) to image(BA,x).
        translation = {image('AB', x): image('BA', x) for x in range(13)}
        self.assertEqual({(y-x) % 13 for x, y in translation.items()}, {8})
        self.assertEqual({(8*j) % 13 for j in range(13)}, set(range(13)))
        self.assertNotEqual(image('AB', 0), 0)
        self.assertTrue(all(image('ABAB', x) == x for x in range(13)))  # nonleast period

    def test_parity_table_from_square_residues(self):
        primes = (5, 7, 11, 37, 53)
        squares = [{i*i % p for i in range(1, p)} for p in primes]
        survivors = set()
        for a, b, c, n, k in product(range(2), repeat=5):
            # Positive representatives: M or -D is a unit at every table prime.
            lhs = 37**(n+2) * 53**(k+2) - 35**(n+2) * 55**(k+2)
            rhs = 2**a * 3**b * 47**c
            actual = [((lhs % p) in sq) == ((rhs % p) in sq) for p, sq in zip(primes, squares)]
            parities = [a+b+c-n-k, b+c, a, a-n-k, a+b-n-k]
            self.assertEqual(actual, [e % 2 == 0 for e in parities])
            if all(actual) and (n or k):  # coprimality excludes two even exponents
                survivors.add((a, b, c, n, k))
        self.assertEqual(survivors, {(0, 0, 0, 1, 1)})

    def test_period_sieve_and_final_valuations(self):
        counts, pairs = period_sieve()
        self.assertEqual(list(zip(STAGES, counts)), [(16, 32), (144, 300), (720, 234),
                                                    (5040, 7), (115920, 1)])
        self.assertEqual(pairs, [(1, 1)])
        for m, phi in [(8, 4), (27, 18), (47, 46)]:
            self.assertEqual(STAGES[-1] % phi, 0)
            self.assertTrue(all(pow(b, phi, m) == 1 for b in (37, 53, 35, 55)))
            self.assertEqual((37*53 - 35*55) % m, 36 % m)
        self.assertEqual((36 % 8, 36 % 27, 36 % 47), (4, 9, 36))
