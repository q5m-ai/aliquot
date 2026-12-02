"""Finite identities used in the orbit recognizability proof, not density tests."""

from fractions import Fraction
from itertools import product
from math import comb, gcd, lcm
import unittest

from aliquot import aliquot_sum
from aliquot.two_adic import _divisor_pair_sum


def abundancy(n):
    return Fraction(n + aliquot_sum(n), n)


class AutomaticOrbitValueTests(unittest.TestCase):
    def test_two_loops_with_an_exceptional_prime_outside_the_base(self):
        # Prefix 1001, blocks 001 or 100, suffix 00. Pin both end blocks
        # to 001. The block difference 3 is NOT a unit modulo 27.
        n_blocks = 12
        all_w = 4 * (9 * 8**n_blocks + (8**n_blocks - 1) // 7)
        self.assertEqual(all_w % 27, 36 % 27)  # same as the zero-block word
        good_residues = []
        for bits in product((0, 1), repeat=n_blocks - 2):
            blocks = ['001', *('100' if bit else '001' for bit in bits), '001']
            n = int('1001' + ''.join(blocks) + '00', 2)
            free_sum = sum(bit * 8**i for i, bit in enumerate(reversed(bits), 1))
            self.assertEqual(n, all_w + 4 * 3 * free_sum)
            self.assertEqual(n % 8, 4)  # fixed v_2 = 2
            self.assertEqual(n % 27 == 9, free_sum % 9 == 0)
            if free_sum % 9 == 0:  # fixes v_3 = 2, not just divisibility
                good_residues.append(n % 25)
        # Five plus and five minus bits modulo 9; the two counts must agree.
        self.assertEqual(len(good_residues), comb(10, 5))
        self.assertEqual(set(good_residues), set(range(25)))  # no equality of frequencies assumed

    def test_single_pump_must_clear_the_denominator_before_freezing_valuations(self):
        def word(k):
            return int('1' + '01' * k + '0', 2)  # (8*4^k - 2)/3

        j = 2
        self.assertEqual(word(j), 42)
        self.assertEqual(pow(4, 8 - j, 9), 1)
        self.assertNotEqual(word(8) % 9, word(j) % 9)  # 9 before division does not suffice
        period = lcm(9, 2, 21)  # orders of 4 modulo 27, 5, 49
        for i in range(1, 4):
            k = j + period * i
            n = word(k)
            self.assertEqual(3 * n, 8 * 4**k - 2)
            self.assertEqual((n - word(j)) % (4 * 9 * 5 * 49), 0)
            self.assertEqual(n % word(j), 0)
            self.assertGreater(n, word(j))  # proper divisibility; no large factorization

    def test_zero_offset_requires_both_zero_block_and_zero_suffix(self):
        for b in (2, 6, 10):  # composite bases too; a two-digit loop
            for suffix_length in (0, 1, 2):
                scale = b**suffix_length
                zeros = [(v, z) for v in range(b**2) for z in range(scale)
                         if z * (b**2 - 1) == scale * v]
                self.assertEqual(zeros, [(0, 0)])

    def test_cofactor_must_avoid_primes_of_the_sampling_modulus_even_in_R(self):
        d, R, M, u = 4, 13**2, 12, 1
        m_star = 2 * 5 * 13  # test modulus, not a computation of the ADM modulus
        for t in range(1, 201):
            n = d * R * t
            refined = n % (d * M) == d * u and n % 13**3 != 0 and n % 5 != 0
            self.assertEqual(refined, t % M == u and gcd(t, m_star) == 1)
        # t=13 and t=25 are in the requested unit class but fail coprimality
        # for different reasons, one at a prime already forced into the input.
        for t in (13, 25):
            self.assertEqual(t % M, u)
            self.assertNotEqual(gcd(t, m_star), 1)

    def test_transfer_counts_distinct_actual_images_only_for_coprime_primes(self):
        M, u, r = 12, 1, 13
        for d, e in product((1, 4), (1, 2)):
            R = r**e
            slope = aliquot_sum(d * R)
            intercept = d * R + slope
            self.assertGreater(slope, 0)  # also when d=1
            residue = ((d + aliquot_sum(d)) * (e + 1) * (u + 1) - d * u) % M
            images = []
            for p in (37, 61, 73):  # distinct primes congruent to u modulo M
                y = _divisor_pair_sum(d * R * p)
                self.assertEqual(y, slope * p + intercept)
                self.assertEqual(y % M, residue)
                images.append(y)
            self.assertEqual(len(set(images)), len(images))
            self.assertNotEqual(_divisor_pair_sum(d * R * r), slope * r + intercept)

    def test_sign_before_raising_an_exponent_and_removing_an_odd_prime(self):
        # Symbolic residue representatives, NOT one orbit. At q=3 we have
        # f=a, at q=2 we have f=a-1; the unflipped unit obstructs the lift.
        precision = 2**8 * 3**8
        for d, q, u, T, new_part in ((6, 3, 5, 760, 2 * 3**6), (2, 2, 7, 1647, 2**6)):
            sigma = d + _divisor_pair_sum(d)
            modulus = q**7
            self.assertNotEqual((d * u + q**6) % gcd(sigma * (u + 1), modulus), 0)
            u = -u  # the T=0 transfer negates after division by d
            y = sigma * (u + 1) * T - d * u
            self.assertEqual(y % modulus, q**6)
            self.assertEqual(gcd(y, precision), new_part)
        d = 2**6 * 3**6  # both exponents now multiples of r(r-1), r=2,3
        sigma = d + _divisor_pair_sum(d)
        self.assertEqual(sigma % 6, 1)
        y = sigma * (1 + 1) * 256 - d  # u=1; T=1 mod 3, T=0 mod 256
        self.assertEqual(gcd(y, precision), 2**6)
        self.assertEqual(abundancy(2**6), Fraction(127, 64))

    def test_gcd_truncation_error_by_independent_divisor_count(self):
        X, Y = 180, 6
        M = lcm(*range(1, Y + 1))
        total = Fraction(0)
        for n in range(1, X + 1):
            g = gcd(n, M)
            error = abundancy(n) - abundancy(g)
            self.assertGreaterEqual(error, 0)
            total += error
            successor = _divisor_pair_sum(n)
            if (n + successor) % M == 0:
                self.assertEqual(gcd(successor, M), g)
        self.assertEqual(_divisor_pair_sum(118), 62)  # a good edge with nonunit gcd
        omitted = sum(Fraction(X // d, d) for d in range(1, X + 1) if M % d != 0)
        self.assertEqual(total, omitted)
        self.assertLessEqual(total, Fraction(X, Y))
