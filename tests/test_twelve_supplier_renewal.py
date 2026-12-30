"""Finite checks for the record accounting and the three actual 12-sources."""

from fractions import Fraction
from math import gcd, lcm, prod
import unittest

from aliquot import aliquot_sum, factorize
from aliquot.two_adic import _divisor_pair_sum


SUPPLIERS = (10589, 113, 5)
PARTNERS = (19, 2593, 79399)


def formal_forms(u, suppliers):
    """Evaluate (2) as linear forms, without assuming any partner is prime."""
    values = []
    for r in suppliers:
        x, rem = divmod(u, r)
        if rem:
            raise ValueError("supplier missing")
        values.append(x)
        u = ((4*r + 7)//3)*x + 7*(r + 1)//3
    return (*values, u)


class TwelveSupplierRenewalTests(unittest.TestCase):
    def test_record_loss_telescopes_across_a_dip(self):
        # Exponentiate (1), so the comparisons are rational, not logarithmic.
        seed = n = peak = 276
        history = retained = 1
        for _ in range(10):
            m = _divisor_pair_sum(n)
            if m > peak:
                old = gcd(n, history)
                credited = max(peak, n//old * _divisor_pair_sum(old))
                retained *= Fraction(credited, peak)
                history = lcm(history, n)
                peak = m
            ratio = Fraction(peak, seed)
            self.assertLessEqual(retained, ratio)
            self.assertLessEqual(ratio, retained * (1 + Fraction(aliquot_sum(history), history))**2)
            n = m
        # 2772 is below 3790; its old part 396 alone would cross the record.
        self.assertEqual((old, credited, peak), (396, 4872, 5964))
        self.assertEqual(history, 480720240)

    def test_three_genuine_sources_replace_both_outside_primes(self):
        path = (201191, 293009, 396995, 714605)
        history = 1
        for i, (u, v) in enumerate(zip(path, path[1:])):
            r, x = SUPPLIERS[i], PARTNERS[i]
            self.assertEqual(factorize(u), sorted([(r, 1), (x, 1)]))
            self.assertEqual((r % 27, x % 9), (5, 1))
            self.assertEqual((u + aliquot_sum(u)) % 9, 3)
            self.assertEqual((u % 9, v % 9), (5, 5))
            self.assertEqual(gcd(12*u, history), 12 if i else 1)
            history = lcm(history, 12*u)
            self.assertEqual(aliquot_sum(12*u), 12*v)
            self.assertEqual(_divisor_pair_sum(12*u), 12*v)
            self.assertEqual(formal_forms(u, (r,)), (x, v))
            self.assertGreater(3*v, 4*u)
        self.assertEqual(factorize(path[-1]), [(5, 1), (131, 1), (1091, 1)])
        self.assertNotEqual(formal_forms(path[-1], (5,))[-1] * 12,
                            _divisor_pair_sum(12*path[-1]))

    def test_fresh_supplier_block_has_squarefree_total(self):
        # Only the first two transitions have a genuine prime-pair endpoint.
        a = [(4*r + 7)//3 for r in SUPPLIERS]
        b = [7*(r + 1)//3 for r in SUPPLIERS]
        for j, h in ((0, 1), (1, 2), (0, 2)):
            source = SUPPLIERS[j] * PARTNERS[j]
            total = prod(SUPPLIERS[j:h+1]) * PARTNERS[h]
            terms = [prod(a[j:h]) * source]
            terms.extend(b[i]*prod(SUPPLIERS[j:i+1])*prod(a[i+1:h]) for i in range(j, h))
            self.assertEqual(sum(terms), total)
            self.assertEqual(prod(p for p, _ in factorize(total)), total)
            reduced = total // gcd(*terms)
            self.assertEqual(prod(p for p, _ in factorize(reduced)), reduced)

    def test_shared_endpoint_determinant_keeps_the_partner(self):
        slope, offset = Fraction(1), Fraction(0)
        endpoint = 714605
        for j in reversed(range(len(SUPPLIERS))):
            r, x = SUPPLIERS[j], PARTNERS[j]
            offset += slope * (7*(r + 1)//3)
            slope *= Fraction(4*r + 7, 3*r)
            self.assertEqual(slope*r*x + offset, endpoint)
            det = endpoint*offset.denominator - offset.numerator
            self.assertEqual(det, slope.numerator * (r*x // gcd(slope.denominator, r*x)))
            self.assertEqual(det % (9**(len(SUPPLIERS)-j)*x), 0)

    def test_correct_next_supplier_does_not_make_the_predicted_partner_prime(self):
        n, predicted = 12*113*31033, 12*5*949699
        actual = 12*5*949663
        self.assertEqual(factorize(31033), [(31033, 1)])
        self.assertEqual(factorize(949699), [(949699, 1)])
        self.assertEqual(factorize(949663), [(11, 1), (13, 1), (29, 1), (229, 1)])
        self.assertEqual((31033 % 9, 949699 % 9, 949663 % 9), (1, 1, 1))
        self.assertEqual(gcd(actual // 60, 30), 1)
        self.assertEqual(predicted - actual, 12*5*36)
        for source, output in ((n, actual), (actual, 137765820), (predicted, 102567660)):
            self.assertEqual(aliquot_sum(source), output)
            self.assertEqual(_divisor_pair_sum(source), output)

    def test_recent_suppliers_predict_the_residue_not_yet_the_integer(self):
        # Equation (3) omits the first supplier here. No prime assumption on
        # any later partner: the remainder of this test is formal arithmetic.
        def prediction(labels):
            k = 3 * len(labels) // 4
            modulus = 9**k
            c = 0
            for r in labels[len(labels) - k:]:
                a, b = (4*r + 7)//3, 7*(r + 1)//3
                c = (a * pow(r, -1, modulus) * c + b) % modulus
            return c, modulus

        self.assertEqual(prediction(SUPPLIERS), (23, 81))
        self.assertEqual(714605 % 81, 23)
        labels = SUPPLIERS * 8
        for i, r in enumerate(labels):
            c, _ = prediction(labels[:i])
            next_c, modulus = prediction(labels[:i+1])
            error = r*next_c - (4*r + 7)//3 * c - r * (7*(r + 1)//3)
            self.assertEqual(error % modulus, 0)
            if i >= 1:
                self.assertEqual(next_c % 9, 5)

    def test_minima_and_local_witnesses(self):
        b, period = 5, 9
        for i, r in enumerate(SUPPLIERS):
            previous = SUPPLIERS[:i]
            base = formal_forms(b, previous)[-1]
            slope = formal_forms(b + period, previous)[-1] - base
            self.assertEqual(slope, 9 * prod((4*p + 7)//3 for p in previous))
            digit = (-base * pow(slope, -1, r)) % r
            b += period * digit
            period *= r
            self.assertEqual(b, (10589, 201191, 201191)[i])
        self.assertEqual(period, 53845065)
        constants = formal_forms(b, SUPPLIERS)
        self.assertEqual(constants, (*PARTNERS, 714605))
        shifted = formal_forms(b + period, SUPPLIERS)
        slopes = tuple(y - x for x, y in zip(constants, shifted))
        self.assertEqual(slopes, (5085, 635445, 19444617, 175001553))
        # Each form excludes at most one residue; t=0 works at 2 and 3.
        for a, c in zip(slopes, constants):
            self.assertEqual(gcd(a, c), 1)
            self.assertEqual(gcd(c, 6), 1)


if __name__ == "__main__":
    unittest.main()
