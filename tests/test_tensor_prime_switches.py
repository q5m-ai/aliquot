"""Finite arithmetic in TENSOR-PRIME-SWITCHES.md, not GRH or Dickson."""

from fractions import Fraction as F
from itertools import pairwise, product
from math import gcd, prod
import unittest

from aliquot.certified import CertifiedFactorizer, verify_certificates, verify_factor_product
from research.certificates import seven_frequency as seven


SWITCH = (
    1523218881034404, 2327139957135986, 1163569978567996, 898452768261924,
    1372636173733586, 686318086866796, 524195704143252,
)


def passage(r, q):
    p = (55*q + 91) / F(2)
    t = (p + 3) / (4*r)
    return p, t, ((3*r + 7)*t + 7*(r + 1)) / 36


class TensorPrimeSwitchTests(unittest.TestCase):
    def test_two_charged_prime_losses(self):
        engine = CertifiedFactorizer(max_work=2_000_000, max_bits=96)
        labels = [engine.factor(n) for n in SWITCH]
        primes = verify_certificates(engine.export_certificates())
        for n, factors in zip(SWITCH, labels, strict=True):
            verify_factor_product(factors, n)
            self.assertTrue(all(p in primes for p, _ in factors))
        for factors, (n, y) in zip(labels[:-1], pairwise(SWITCH), strict=True):
            divisors = product(*([p**i for i in range(e+1)] for p, e in factors))
            self.assertEqual(sum(prod(ds) for ds in divisors), n + y)
        for i, r in ((0, 79), (3, 127)):
            p, t, q = passage(r, SWITCH[i] // 36)
            self.assertTrue({r, p, t, q, SWITCH[i] // 36} <= primes)
            self.assertEqual((2*p, 4*r*t, 36*q), SWITCH[i+1:i+4])
            self.assertEqual(p % 84, 73)
        self.assertEqual(seven.count(SWITCH), seven.Counts(0, 2, 0, 2, 0, 0))
        self.assertLess(20*SWITCH[-1], 7*SWITCH[0])
        # Reconstruct the progression from q_final = 1 mod 42.
        offset, step = 1, 42
        for r in (127, 79):
            for a, b, d in (((3*r+7)//4, 7*(r+1)//4, 9), (1, 3, 4*r), (55, 91, 2)):
                step *= d
                offset = (d*offset-b)*pow(a, -1, step) % step
        self.assertEqual((offset, step), (732534433, 2184465024))
        self.assertEqual(36*(offset + step*19369), SWITCH[0])

    def test_joint_obstruction_at_59(self):
        for r, slope, point in ((79, 39, 46), (127, 34, 14)):
            offset = passage(r, 0)[-1]
            a = passage(r, 1)[-1] - offset
            self.assertEqual(a, F(55*(3*r+7), 288*r))
            self.assertEqual(offset/(1-a), F(56*r*r+347*r+679, 123*r-385))
            self.assertEqual({pow(slope, i, 59) for i in range(58)}, set(range(1, 59)))
            # Solve the original three steps directly in the field. The only
            # start that avoids two zeros in the q coordinate is the fixed point.
            survivors = []
            for start in range(59):
                q, zeros = start, 0
                for _ in range(116):
                    zeros += q == 0
                    p = (55*q+91)*pow(2, -1, 59) % 59
                    t = (p+3)*pow(4*r, -1, 59) % 59
                    y = ((3*r+7)*t+7*(r+1))*pow(36, -1, 59) % 59
                    self.assertEqual((y-point) % 59, slope*(q-point) % 59)
                    q = y
                if zeros < 2:
                    survivors.append((start, q))
            self.assertEqual(survivors, [(point, point)])

    def test_phase_change_at_13(self):
        def step(r, q):
            p = (55*q+91)*pow(2, -1, 13) % 13
            t = (p+3)*pow(4*r, -1, 13) % 13
            y = ((3*r+7)*t+7*(r+1))*pow(36, -1, 13) % 13
            return p, t, y

        for (r, s), point in (((79, 127), 7), ((127, 79), 9)):
            # At the pinned residue the entire pair passes all prime guards.
            p, t, mid = step(r, point)
            z, u, end = step(s, mid)
            self.assertTrue(p*t*mid*z*u)
            self.assertEqual(end, point)
            for start in range(13):
                q = start
                seen = []
                for _ in range(12):
                    seen.append(q)
                    y = step(s, step(r, q)[2])[2]
                    self.assertEqual((y-point) % 13, (2*(q-point)) % 13)
                    q = y
                self.assertEqual(0 in seen, start != point)
            self.assertNotEqual((55*13+97) % (8*r), 0)  # q=13 cannot be a source

    def test_inverse_addresses(self):
        def fixed(word):
            a, b = 1, 0
            for r in word:
                a *= F(55*(3*r+7), 288*r)
                b = passage(r, b)[-1]
            return b/(1-a)

        def v3(k):
            depth = 0
            while k and k % 3 == 0:
                k //= 3
                depth += 1
            return depth

        for r, s in ((79, 127), (13, 79)):
            scale = fixed((s,)) - fixed((r,))
            for k in range(8):
                prefix = ((s, r)*4)[:k]
                u, v = fixed((*prefix, r)), fixed((*prefix, s))
                delta = (u-v)/scale
                self.assertNotEqual(delta, 0)
                self.assertEqual(v3(delta.numerator)-v3(delta.denominator), 2*k)
            # Transport to the other phase is exact with the missing letter.
            self.assertEqual(passage(r, fixed((r, s)))[-1], fixed((s, r)))

    def test_common_local_choices(self):
        ordinary = (F(-97, 127), F(3111, 127), F(-873, 127))
        alternate = (F(-541, 131), F(-8917, 131), F(-2131, 131))
        for r, (q, p, t) in ((-1, ordinary), (1, alternate)):
            self.assertEqual(passage(r, q), (p, t, q))
        self.assertEqual(3111, 3*17*61)
        self.assertEqual(873, 9*97)
        for a in alternate:
            self.assertEqual(gcd(a.numerator*a.denominator, 17*61*97*127), 1)
        self.assertEqual([a.numerator*pow(a.denominator, -1, 7) % 7 for a in ordinary], [1, 3, 2])
        # R = 15 mod 16 and 1 mod 3 is precisely 31 mod 48. In reverse,
        # 9q' = a t + b now forces t = 1 mod 6 if q' is odd.
        r = 31
        a, b = (3*r+7)//4, 7*(r+1)//4
        self.assertEqual((a % 6, b % 6), (1, 2))
        p, t, q = passage(F(-7, 3), F(-7, 27))
        self.assertEqual(q, F(-7, 27))
        self.assertTrue(p > 0 and t < 0)

    def test_signed_tensor_at_good_primes(self):
        # With the two negative signs, charge once per failing odd-index
        # test, even when both slots fail at the same prime.
        saw_negative = saw_unit = False
        for ell in (13, 31, 59, 61, 71):
            units = set(range(1, ell))
            powers = {q: {pow(t, q, ell) for t in units}
                      for q in (2, 3, 5, 7, 29) if (ell-1) % q == 0}
            generators = {d for d in units if {pow(d, j, ell) for j in units} == units}
            for a, b in product(units, repeat=2):
                fails = sum(d in values for q, values in powers.items() if q > 2 for d in (a, b))
                trace = int(a not in powers[2] and b not in powers[2]) * (1 - fails)
                self.assertEqual(trace == 1, a in generators and b in generators)
                saw_negative |= trace < 0
                saw_unit |= trace == 1
        self.assertTrue(saw_negative and saw_unit)

    def test_numerical_margins(self):
        # log 2 > three terms of 2 atanh(1/3); log(1+u) < u.
        log_two_lower = 2*(F(1, 3) + F(1, 81) + F(1, 1215))
        main = F(99, 100)*(1-2*(1-log_two_lower)-F(2, 20))/4
        theta = F(1, 1000)
        middle = 2/(F(1, 2)-theta)*3*theta/(F(1, 2)-2*theta)
        self.assertGreater(main, F(7, 100))
        self.assertLess(middle, F(25, 1000))
        self.assertGreater(main-middle, F(1, 25))
