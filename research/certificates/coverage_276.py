"""Reproduce the finite inputs for 276-COVERAGE.md without extending FactorDB.

Default: check the arithmetic assuming the prime labels and small-divisor bound.
--rough: verify the latter by an exact product (slow, constant memory).
--export FILE: also replay from 276 and prove the prime labels with python-flint.
"""

from fractions import Fraction as F
from itertools import islice
from math import gcd, prod
from pathlib import Path

from research.certificates import suppliers_276 as previous
from research.certificates.three_coverage import score


# FactorDB 276.elf: the two previously missing labels at 2169, then row 2170.
P = 45469382906646765868665401054699325337918199497417679
Q = 1528350844992174904238422130586993136454272127705301907421945639154176633519018267
N = int(
    '698070379564923272422760671097763579691639447643196449691875651807420206'
    '954144690313067403712259154146592744310886054454716634933651155515890283'
    '429048602904320329130039492646026792636864063489360442159214545652533706'
)
OUTSIDE = (19, 107, 5485708464809393)
D = 1782 * prod(OUTSIDE)
G = 4356 * prod(p + 1 for p in OUTSIDE)
K = G // 1782
# Separate field of the FactorDB sequence table, not a prime label.
C = int(
    '351254105159132039563843072353063285828313517552377589018202302330745498'
    '310070652673243001520786284770973630900053380248964187859909703989085716'
    '91985413221462428835118065532554676593836762895807'
)
B = 2**30


def check_row():
    if P * Q != previous.C or gcd(P, Q) != 1 or gcd(previous.D, previous.C) != 1:
        raise ValueError('Bad completion of row 2169')
    if 1782 * previous.K * (P + 1) * (Q + 1) - previous.N != N or N <= previous.N:
        raise ValueError('Unexpected successor of the previous record')
    if D * C != N or gcd(D, C) != 1 or pow(2, C - 1, C) == 1:
        raise ValueError('Invalid partial row or missing compositeness witness')


def coprime_to_odds(c, bound):
    """Check all positive odd integers below an even bound, in chunks of 64."""
    r = 1
    for i in range(1, bound, 128):
        r = r * prod(range(i, min(i + 128, bound), 2)) % c
    return gcd(r, c) == 1


def first_interval():
    """Open bounds on n_2171 assuming the roughness check."""
    if not (B + 1)**21 <= C < (B + 1)**22:
        raise ArithmeticError('Unexpected bound on the number of prime factors')
    return G * C - N, G * C * F(B + 1, B)**21 - N


def replay(path):
    from flint import fmpz

    labels = previous.check_prefix(path) | {P, Q, *OUTSIDE}
    for p in labels:
        if fmpz(p).is_prime() != 1:
            raise ArithmeticError(f'Unproved prime label: {p}')
    with path.open(encoding='ascii') as rows:
        terms = [int(row.split()[2]) for row in islice(rows, 2170)]
        if next(rows).split()[:3] != ['2170', '.', str(N)]:
            raise ValueError('Wrong row 2170')
    counts, value = score([*terms, N])
    if counts != {F(4, 3): 282, F(7, 6): 514, F(1): 921, F(3, 4): 393, F(1, 2): 60}:
        raise ArithmeticError('Unexpected prefix credits')
    print(f'2170 steps from 276; {len(labels)} distinct labels including the partial row.')
    print('Integer parts of P_2170 and P_2174:', int(value), int(value * F(7, 6)**4))


if __name__ == '__main__':
    import argparse

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rough', action='store_true')
    parser.add_argument('--export', type=Path)
    args = parser.parse_args()
    check_row()
    if args.export:
        replay(args.export)
    if args.rough:
        if not coprime_to_odds(C, B):
            raise ArithmeticError('Small-divisor exclusion failed')
        print(f'Checked coprimality to the odd numbers below {B}.')
    lo, hi = first_interval()
    print('n_2170:', N)
    print('n_2171 interval assuming the prime labels and small-divisor exclusion:')
    print(lo, '< n_2171 <=', hi.numerator // hi.denominator)
