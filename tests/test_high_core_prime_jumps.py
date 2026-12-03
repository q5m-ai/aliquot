"""Finite arithmetic and algebra checks for issue #26, not asymptotic evidence."""

from fractions import Fraction as F
from math import gcd, isqrt
import unittest

from aliquot import aliquot_sum, factorize
from aliquot.two_adic import _divisor_pair_sum


def core(n):
    return n // factorize(n)[-1][0]


def abundancy(n):
    return F(n + _divisor_pair_sum(n), n)


def determinant(rows):
    """Cofactor expansion; only used on matrices of order at most six."""
    if len(rows) == 1:
        return rows[0][0]
    return sum((-1)**j * a * determinant([r[:j] + r[j+1:] for r in rows[1:]])
               for j, a in enumerate(rows[0]) if a)


class HighCorePrimeJumpTests(unittest.TestCase):
    def check_path(self, path):
        for n, m in zip(path, path[1:]):
            self.assertEqual(aliquot_sum(n), m)
            self.assertEqual(_divisor_pair_sum(n), m)

    def test_high_core_cutoffs_and_repeated_largest_prime(self):
        nondeficient = set()
        for a in range(20, 201):
            if sum(e for _, e in factorize(a)) <= 3:
                if abundancy(a) >= 2:
                    nondeficient.add(a)
                else:
                    self.assertLessEqual(abundancy(a), F(108, 55))
        self.assertEqual(nondeficient, {20, 28, 70} |
                         {6*r for r in range(5, 34) if factorize(r) == [(r, 1)]})
        # The coprime affine equality is NOT valid on these sources.
        p = 23
        for a in (p, 2*p, 6*p, p*p):
            actual = _divisor_pair_sum(a*p)
            sa = _divisor_pair_sum(a)
            self.assertNotEqual(actual, sa*p + a + sa)
            self.assertGreaterEqual(actual, sa*p + 1)
            self.assertLessEqual(abundancy(a*p), abundancy(a) * F(p+1, p))

    def test_exceptional_high_blocks(self):
        self.check_path([28*101, 28*103, 28*105])
        self.assertEqual(factorize(105), [(3, 1), (5, 1), (7, 1)])
        for path, cores in (
            ([11_260, 12_428, 11_092], [20, 52, 188]),
            ([149_030, 157_690, 148_238], [70, 130, 1786]),
            ([34_930, 37_070, 35_938, 29_726], [70, 110, 238, 178]),
        ):
            self.check_path(path)
            self.assertEqual([core(n) for n in path], cores)
            self.assertTrue(all(n > path[0] for n in path[1:-1]))
            self.assertLess(path[-1], path[0])
        for cores, ratio in (((20, 52), F(253, 260)), ((70, 130), F(2257, 2275)),
                             ((70, 110, 110), F(37, 35)*F(53, 55)**2)):
            product = 1
            for a in cores:
                product *= abundancy(a) - 1
            self.assertEqual(product, ratio)
            self.assertLess(ratio, 1)

    def test_six_times_a_square_is_not_the_distinct_partner_update(self):
        for p in (5, 7, 11, 13, 17, 29, 31):
            L = p + 1
            m = L*L + 1
            self.check_path([6*p*p, 6*m])
            self.assertNotEqual(m, (p+2)**2 - 2)
            self.assertEqual(gcd(6, m), 1)
            factors = factorize(m)
            if sum(e for _, e in factors) == 2:
                u = factors[-1][0]
                x, y = u-L, L-m//u
                self.assertEqual(L*(x-y), x*y + 1)
                self.assertGreater(x*x, p)
            elif len(factors) == 1 and factors[0][1] == 1:
                self.assertEqual(core(6*m), 6)
                self.assertGreater(m, 7*p)
            else:
                self.assertGreater(sum(e for _, e in factorize(6*m)), 4)

    def test_entry_and_exit_after_a_prime_square(self):
        self.assertEqual([a for a in range(20, 35, 2) if _divisor_pair_sum(a) <= 18],
                         [22, 26])
        for p in (101, 103):  # both nonzero residues modulo 3
            for a in (22, 26):
                self.assertNotEqual(_divisor_pair_sum(a*p) % 3, 0)
        p = 133_073
        path = [p*p, p+1, 155_292, 207_084, 276_140]
        self.check_path(path)
        self.assertEqual([core(n) for n in path], [p, 18, 12, 12, 20])
        self.assertLess(p+1, path[-1])  # do not assume all low steps decrease
        self.assertLess(max(path[1:]), p*p)  # includes the high exit
        # Returns from 18: checking only the final prime would add 1 -> 4.
        allowed = []
        for u in range(1, 5):
            a = (7*u+13) * pow(6, -1, 5) % 5
            mid = (7*u+13) * pow(2, -1, 5) % 5
            b = (7*u+17) * pow(6, -1, 5) % 5
            if a:
                allowed.append((u, 'A', a))
            if mid and b:
                allowed.append((u, 'B', b))
        self.assertEqual(allowed, [(2, 'A', 2), (2, 'B', 1), (3, 'A', 4),
                                   (3, 'B', 3), (4, 'A', 1)])
        for modulus in (5, 41):
            ratio = 4 * pow(3, -1, modulus)
            self.assertEqual({pow(ratio, i, modulus) for i in range(modulus-1)},
                             set(range(1, modulus)))

    def check_distinct_six_run(self, pairs):
        for r, p in pairs:
            self.assertLess(3, r)
            self.assertLess(r, p)
            self.assertEqual(factorize(r*p), [(r, 1), (p, 1)])
        self.check_path([6*r*p for r, p in pairs])

    def adjusted_edges(self, pairs):
        self.check_distinct_six_run(pairs)
        points = [(r-2*i, p-2*i) for i, (r, p) in enumerate(pairs)]
        edges = []
        for i, ((X, Y), (A, B)) in enumerate(zip(points, points[1:])):
            u, v = A-X, B-Y
            r, p = pairs[i]
            self.assertEqual(u*(p+2) + v*(r+2) + u*v, -2)
            self.assertNotIn(0, (u, v, u+v))
            self.assertEqual(gcd(u, v), 2)
            self.assertEqual(A*B - X*Y, -2 - 2*(i+1)*(u+v))
            edges.append((u, v))
        return points, edges

    def test_consecutive_opposites_are_real(self):
        points, edges = self.adjusted_edges([(7, 13), (7, 19), (11, 17)])
        self.assertEqual(edges, [(-2, 4), (2, -4)])  # 546 -> 798 -> 1122
        self.assertEqual(points[0], points[2])  # vertices need not be distinct
        self.assertEqual([sum(e) for e in edges], [2, -2])

    def test_cramer_recovery_and_six_point_determinant(self):
        pairs = [(5, 47), (11, 31), (7, 61), (5, 113), (11, 73), (7, 139)]
        points, edges = self.adjusted_edges(pairs)
        for i, ((u, v), (a, b)) in enumerate(zip(edges, edges[1:])):
            det = v*a - u*b
            self.assertNotEqual(det, 0)  # for this fixture, not a general rule
            e, f = -2-u*v, -2-a*b-a*(v+2)-b*(u+2)
            r, p = pairs[i]
            self.assertEqual((a*e-u*f, v*f-b*e), (det*(r+2), det*(p+2)))
        r, P = pairs[0]
        raw, sheared = [], []
        for X, Y in points:
            y = Y-P
            z = X-r + F(r, P)*y
            error = z - F(r, P*P)*y*y
            self.assertEqual(P*error, X*Y-r*P-y*z)
            raw.append([1, Y, Y*Y, X, X*Y, X*X])
            sheared.append([1, y, y*y, error, y*z, z*z])
        # Non-small jumps: test preservation, NOT automatic vanishing.
        self.assertEqual(determinant(raw), 2_377_728)
        self.assertEqual(determinant(sheared), determinant(raw))

    def test_midpoint_labels_can_repeat_but_transitions_determine_time(self):
        pairs = [(19, 37), (19, 43), (23, 41), (29, 37), (17, 71)]
        self.check_distinct_six_run(pairs)
        r0, p0 = pairs[0]
        A = (isqrt(4*r0*p0) + 1)//2  # nearest integer to the geometric mean
        labels, errors = [], []
        for i, (r, p) in enumerate(pairs):
            base = A+2*i
            k, d = (p+r)//2-base, (p-r)//2
            w = r*p-base*base
            self.assertEqual(d*d, 2*base*k+k*k-w)
            labels.append((k, d))
            errors.append(w)
        self.assertEqual(labels, [(1, 9), (2, 12), (1, 9), (0, 4), (9, 27)])
        self.assertEqual(errors, [-26, -24, -18, -16, -18])
        for i, (w, v) in enumerate(zip(errors, errors[1:])):
            self.assertEqual(v-w, 4*labels[i][0]-2)
        positive = [i for i, (k, _) in enumerate(labels) if k > 0]
        for i, j in zip(positive, positive[1:]):  # includes a skipped zero
            ell = j-i
            k, d = labels[i]
            new_k, new_d = labels[j]
            delta = new_k-k
            self.assertEqual(errors[j]-errors[i], 4*k-2*ell)
            offset = 2*A*delta + 4*ell*new_k + new_k**2-k*k - 4*k+2*ell
            self.assertEqual(F(new_d**2-d*d-offset, 4*delta), i)

    def test_square_spacing_limits_the_number_of_positive_labels(self):
        # Finite conditional count, not a test of the asymptotic constant:
        # what if all 40 terms from this pair had 0 <= k_i <= 2?
        u0 = 10007*10037
        h, K = 40, 2
        self.assertLess((h-1)**5, u0)
        self.assertLessEqual(u0, h**5)
        A = (isqrt(4*u0) + 1)//2
        w0 = u0-A*A
        candidates = set()
        for k in range(1, K+1):
            center = 2*A*k + k*k - w0
            # -2i <= w_i-w_0 <= (4K-2)i, and 0 <= 4ik <= 4(h-1)k.
            lo = center - (4*K-2)*(h-1)
            hi = center + (4*k+2)*(h-1)
            candidates.update((k, d) for d in range(isqrt(lo-1)+1, isqrt(hi)+1))
        self.assertEqual(candidates, {(1, 142), (1, 143), (2, 201)})
        # The largest squared-gap change for equal k is below square spacing.
        self.assertLess(4*K+4, min(2*d+1 for _, d in candidates))
        self.assertEqual((2*len(candidates)**2, h//2-1), (18, 19))

    def test_conic_norm_map_on_and_off_curve(self):
        # X^2 + 2XY + C Y^2 + 3X - 5Y + f = 0 through (3,5).
        for C, delta in ((0, 4), (-1, 8), (2, -4)):
            f = -23 - 25*C
            L, T = 16, 9-4*f
            N = L*L - delta*T
            self.assertNotEqual(N, 0)
            for X, Y in ((3, 5), (-3, 7), (1, 0)):
                residual = X*X + 2*X*Y + C*Y*Y + 3*X - 5*Y + f
                U, W = delta*Y+L, 2*X+2*Y+3
                self.assertEqual(U*U - delta*W*W, N-4*delta*residual)

    def test_centered_parabola_coefficients(self):
        # Each top(w) is the asserted two leading terms of G_h, independent
        # of h. Test the degree left after clearing the denominator, even
        # for S linear. These are polynomial fixtures, not aliquot paths.
        cases = (
            (lambda t: (t, t*t+2*t+3), lambda w: -3*w/2 + F(1, 4), 0),
            (lambda t: (t*t, t*t+t), lambda w: -w*w-w/2, 1),
            (lambda t: (t*t, -t*t+t), lambda w: 4*w**3-3*w*w, 1),
        )
        for point, top, degree in cases:
            for h in (-4, 2, 6):
                residuals = []
                for t in range(-3, 5):
                    x, y = point(t)
                    a, b = point(t+h)
                    w = t + F(h, 2)
                    residuals.append(-2-(a*b-x*y) - top(w)*(a+b-x-y))
                for _ in range(degree+1):
                    residuals = [b-a for a, b in zip(residuals, residuals[1:])]
                self.assertEqual(set(residuals), {0})
