"""Finite parts of the odd three-source theorem, not a scan up to its cutoff."""

from fractions import Fraction as F
import unittest

from research.certificates import odd_support as cert


class OddSupportTests(unittest.TestCase):
    def test_support_comparisons(self):
        eta = F(49, 50)
        r = F(3, 2)*F(5, 4)*F(1000, 999) - 1
        self.assertEqual(r, F(292, 333))
        self.assertLess(r, eta)
        self.assertLess(F(17, 16)*r, eta)
        self.assertLess(F(3, 2)*F(7, 6)*F(1000, 999)-1, 16*eta/19)
        for small in (F(3, 2)*F(7, 6)*F(11, 10)-1, F(3, 2)*F(5, 4)*F(31, 30)-1):
            self.assertLess(small, eta / (F(19, 16)*r))
        self.assertGreater(8*eta/7, F(11, 10))
        self.assertGreater(1/(F(19, 16)*r), F(16, 19))
        # Matveev's numeric constant for k<=7; compare squares in integers.
        self.assertLess(14**2 * 30**20 * 7**9, (10**22)**2)
        self.assertLess(10**21 * 2 * 8**3 * 2**3 * 32 + 10, 10**35)
        self.assertLess(10**21 * 2 * 5**5 * 100 + 10, 10**35)

    def test_period_begins_at_two_not_zero(self):
        for p in cert.SMALL:
            for e in (1, 2, 73, 145, 146):
                self.assertEqual(cert.power_sum(p, e),
                                 (p**e % cert.MODULUS, ((p**(e+1) - 1)//(p-1)) % cert.MODULUS))
            self.assertNotEqual(cert.power_sum(p, 0), cert.power_sum(p, 144))
        self.assertEqual(pow(7, 72, 64), 1)
        self.assertEqual((19*7 - 5) % 64, 0)

    def test_all_seven_labeled_residue_intersections(self):
        result = cert.replay()
        self.assertEqual(set(result), {7, 11, 13, 17, 19, 23, 29})
        for r, hits in result.items():
            expected = {64: [((3, 5), (1,)), ((3, 5), (145,))]}
            if r == 23:
                expected[20174525344] = [((3, 5), (73,))]
            self.assertEqual(hits, expected)
