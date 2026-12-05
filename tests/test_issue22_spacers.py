"""Exact finite spacer checks. Surviving a residue test is not a prime itinerary."""

from itertools import product
from math import isqrt
import unittest

from research.certificates import spacers_70_110 as sp


def direct(x, r, word):
    if not x:
        return False
    for letter in word:
        t = (37*x+72) % r
        if not t:
            return False  # A's endpoint or B's intermediate prime
        if letter == 'A':
            x = t*pow(35, -1, r) % r
        else:
            q = t*pow(55, -1, r) % r
            x = (53*q+108)*pow(35, -1, r) % r
        if not x:
            return False
    return True


class SpacerTests(unittest.TestCase):
    def test_cofactor_cutoff_and_room_after_the_first_bracket(self):
        # Undo at most eight As from the first B input; do not assume the
        # size bound for every arbitrary finite word.
        self.assertGreater((1654+36)*35**8, (503+36)*37**8)
        self.assertGreater(37*1654+72, 503*55)
        self.assertGreaterEqual(640-8-1, 7)
        self.assertGreaterEqual(640-629-1, 3)
        for r in sp.PRIMES:
            self.assertTrue(all(r % t for t in range(2, isqrt(r)+1)))

    def test_forbidden_roots_against_direct_reading(self):
        for r in sp.PRIMES:
            self.assertEqual(len(sp.forbidden(r, 'B')), 3)
            for length in range(4):
                for letters in product('AB', repeat=length):
                    word = ''.join(letters)
                    self.assertEqual(sp.forbidden(r, word), {x for x in range(r) if not direct(x, r, word)})

    def test_every_point_of_the_cycle_must_pass(self):
        # At the cut before a B, many individual residues permit A on the left
        # and B on the right. No entire B-cycle does, including the fixed point.
        r = 503
        ma, ka = sp.affine(r, 'A')
        permitted = {(ma*x+ka) % r for x in range(r) if direct(x, r, 'AB')}
        self.assertTrue(permitted)
        self.assertNotIn(232, permitted)
        self.assertTrue(all(c-permitted for c in sp.cycles(r, 'B', 1)))
        self.assertEqual({c for c in sp.cycles(r, 'B', 1) if len(c)==1}, {frozenset({232})})
        self.assertEqual(set(sp.cycles(r, 'B', 250)), set(sp.cycles(r, 'B', 1)))
        self.assertEqual(len(sp.cycles(r, 'B', 251)), r)

    def test_all_gap_and_continuation_choices(self):
        self.assertEqual(sp.replay(), (759, 28*2**7, 2*2**3))
