"""Exact edges and local polynomial checks, not a test of Schinzel H."""

from fractions import Fraction as F
from itertools import pairwise
from math import gcd, isqrt
import unittest

from aliquot import aliquot_sum, factorize


A_COEFF = 21864, -512, -5
Q_COEFF = 196776, 126576, 20347
P_COEFF = 65592, 20328, -247


def base(x):
    return tuple((a*x+b)*x+c for a, b, c in (A_COEFF, Q_COEFF, P_COEFF))


class SquarePredecessorTests(unittest.TestCase):
    def test_even_exponent_obstruction_and_prime_t(self):
        # Finite boundary checks for the 2-adic exponent and the t-prime exclusion.
        for a in range(2, 25):
            primes = [p for p, _ in factorize(2**(a+1)-1)]
            self.assertTrue(any(pow(-2**a, (p-1)//2, p) == p-1 for p in primes))
        for t in (5, 7, 11, 13, 17, 19, 23, 29, 31):
            out = aliquot_sum(2*t*t)
            self.assertEqual(out, t*t+3*t+3)
            self.assertLess((t+1)**2, out)
            self.assertLess(out, (t+2)**2)

    def test_odd_entry_has_decreasing_largest_prime(self):
        a, q, p, u = 407004413, 407144197, 407074307, 33922859
        for prime in (7, a, q, p, u):
            self.assertEqual(factorize(prime, max_work=30000), [(prime, 1)])
        self.assertLess(a, p)
        self.assertLess(p, q)
        self.assertEqual(8*(a+1)*(q+1) - 7*a*q, p*p)
        self.assertEqual((1+p+p*p)-p*p, 12*u)
        self.assertGreater(aliquot_sum(12*u), 12*u)

    def test_conditional_family_identities_and_progression(self):
        # A degree-at-most-four identity checked at five distinct integers.
        for x in range(-2, 3):
            a, q, p = base(x)
            self.assertEqual((a+8)*(q+8)-p*p, 56)
        for h in (27, 28):  # both CRT classes
            for u in (0, 1, 2):
                w = (26 if h % 2 else 38) + 48*u
                x = 2**(h-2)*3**(h+1)*w
                a, q, p = base(x)
                r, z = F(p+1, 6), F(p+247, 18)
                t = 847*w + 65592*2**(h-5)*3**h*w*w
                self.assertEqual(z, 6**h * t)
                self.assertEqual((7**(h+1)*t % 16, t % 3), (86 % 16, 2))
                qs = [F(7, 6)**i*z-13 for i in range(h+1)]
                y = (7*qs[-1]+13)/8
                for value in (a, q, p, r, *qs, y):
                    self.assertEqual(value.denominator, 1)
                    self.assertEqual(gcd(value.numerator, 6), 1)
                self.assertEqual(6*r+12, 18*qs[0])
                for v, v_next in pairwise(qs):
                    self.assertEqual(21*v+39, 18*v_next)
                self.assertEqual(21*qs[-1]+39, 24*y)
                self.assertEqual(24*y, F(7, 6)**(h+1)*(p+247)-234)
                # The auxiliary q_(h+1) is NOT a required integer prime.
                self.assertEqual((F(7, 6)**(h+1)*z-13).denominator, 3)
        self.assertLess(7**27, 72*6**27)
        self.assertGreater(7**28, 72*6**28)

    def test_all_exceptional_admissibility_primes(self):
        a0, q0, p0 = base(0)
        zero_values = (a0, q0, p0, F(p0+1, 6), -13, F(-39, 4))
        exceptional = {p for v in zero_values for p, _ in factorize(abs(v.numerator)) if p >= 5}
        rows = [(5, 4, 0, 1), (13, 2, 4, 0), (19, 9, 1, 18), (41, 20, 1, 40),
                (20347, 10173, 1, 20346)]
        self.assertEqual(exceptional, {l for l, *_ in rows})
        a, q, p = base(1)
        for ell, order, zk, ck in rows:
            self.assertTrue(all(v % ell for v in (a, q, p, (p+1)//6)))
            z = (p+247) * pow(18, -1, ell) % ell
            ratio = 7 * pow(6, -1, ell) % ell
            self.assertEqual((pow(z, order, ell), pow(13, order, ell)), (zk, ck))
            power = 1
            for j in range(1, order+1):
                self.assertNotEqual(z*power % ell, 13 % ell)
                power = power*ratio % ell
                self.assertEqual(power == 1, j == order)

    def test_discriminants_including_auxiliary_exit(self):
        triples = (A_COEFF, Q_COEFF, P_COEFF, (65592, 20328, -246))
        discs = [b*b - 4*a*c for a, b, c in triples]
        self.assertEqual(discs, [699424, 6278688, 478032480, 477770112])
        self.assertTrue(all(isqrt(d)**2 < d for d in discs))
        ratio = 6*pow(7, -1, 11) % 11
        self.assertEqual(pow(ratio, 5, 11), 1)
        residues = [(20328**2 + 4*65592*234*pow(ratio, i, 11)) % 11 for i in range(5)]
        self.assertEqual(residues, [10, 7, 6, 2, 8])
        self.assertTrue(set(residues).isdisjoint({i*i % 11 for i in range(11)}))
