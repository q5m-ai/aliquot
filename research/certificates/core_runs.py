"""Finite forward and backward certificates from omr-oai, #22 comment 7312020418.

Run from the repo root: python3 -m research.certificates.core_runs
The witnesses are primes for which 11/10 has full multiplicative order.
"""

from fractions import Fraction
from math import gcd, isqrt, prod

from .core_weights import cores, proper

CORES = cores(31)
PRIMES = tuple(p for p in range(2, 84) if all(p % d for d in range(2, isqrt(p) + 1)))
DECAY = Fraction(999, 1000)
ALLOWANCE = Fraction(9, 4)
HORIZON = 134
HISTORY = 27
WITNESSES = (
    19, 67, 71, 137, 139, 163, 167, 173, 191, 197, 211, 229, 257, 263, 269,
    293, 353, 443, 467, 569, 599, 613, 643, 677, 709, 719, 743, 853, 877,
    911, 1009, 1181, 1201, 1733, 1741, 1753, 1907, 2647, 2671, 2707, 2843,
    2917, 3083, 3607, 4517, 4673, 4679, 5623, 6271, 6323, 7103, 9817, 10247,
    11071, 15329, 15649, 21139, 25261, 27031, 42227, 43691, 52733, 96973,
    104879, 124847, 162973, 223049, 251359, 324523, 329723, 350891, 359869,
    369191, 403181, 429643, 528967, 620957, 634157, 761459, 808553, 809141,
    862769, 1240991, 1297147, 1482431, 1756187, 2899627, 3061571, 3245237,
    4312181, 6210401, 14746409, 19393603, 22316729, 186854897, 316568419,
    959379077, 960019409, 4329281377, 9468051233, 9470903621, 30312711817,
    37870541039, 151466985377, 606082176221,
)


def integral_parameter(u, v, b):
    """All t with b | u*t+v are r+step*z, or there are none."""
    g = gcd(u, b)
    if v % g:
        return None
    step = b // g
    r = (-(v // g) * pow(u // g, -1, step)) % step if step > 1 else 0
    return r, step


def extend(state, a, b):
    m, c, forbidden = state  # Current prime = m*t+c.
    u, v = proper(a) * m, proper(a) * (c + 1) + a
    change = integral_parameter(u, v, b)
    if change is None:
        return None
    r, step = change
    slope, offset = u * step // b, (u * r + v) // b
    exclusions = []
    for ell, old in zip(PRIMES, forbidden, strict=True):
        # Pull ALL earlier exclusions back under t = r+step*z.
        if step % ell:
            inverse = pow(step, -1, ell)
            bad = {(x - r) * inverse % ell for x in old}
        elif r % ell in old:
            return None
        else:
            bad = set()
        if slope % ell:
            bad.add(-offset * pow(slope, -1, ell) % ell)
        elif offset % ell == 0:
            return None
        if len(bad) == ell:
            return None
        exclusions.append(bad)
    return slope, offset, tuple(exclusions)


def forward():
    scales = {a: Fraction(proper(a), a) / DECAY for a in CORES}
    tree = [(20, 1, Fraction(1), (1, 0, tuple({0} for _ in PRIMES)))]
    widths, largest = [1], Fraction(0)
    for _ in range(HORIZON):
        following = []
        for a, run, multiplier, state in tree:
            multiplier *= scales[a]
            if multiplier <= 1:
                continue
            for b in CORES:
                if b == 20 and run == 5:
                    largest = max(largest, multiplier)  # Even without the last prime test.
                    continue
                child = extend(state, a, b)
                if child is not None:
                    following.append((b, run + 1 if b == 20 else 0, multiplier, child))
        tree = following
        widths.append(len(tree))
        if not tree:
            break
    return widths, largest


def prime_divisors(n):
    divisor = 2
    while divisor * divisor <= n:
        if n % divisor == 0:
            yield divisor
            while n % divisor == 0:
                n //= divisor
        divisor = 3 if divisor == 2 else divisor + 2
    if n > 1:
        yield n


def primitive_witness(q):
    if q <= 11 or gcd(q, 2 * 3 * 5 * 7 * 11) != 1:
        return False
    g = 11 * pow(10, -1, q) % q
    return pow(g, q - 1, q) == 1 and all(
        pow(g, (q - 1) // d, q) != 1 for d in prime_divisors(q - 1))


def prepend(forms, a, b):
    """Express all old cofactors AND the predecessor in a common parameter."""
    m, c = forms[-1]
    s = proper(a)
    u, v = b * m, b * c - (s + a)
    change = integral_parameter(u, v, s)
    if change is None:
        return None
    r, step = change
    updated = tuple((x * step, x * r + y) for x, y in forms)
    previous = u * step // s, (u * r + v) // s
    return updated + (previous,)


def possible(forms):
    if any(gcd(u, v) > 1 for u, v in forms):
        return False
    return not any(all(any((u*t + v) % ell == 0 for u, v in forms) for t in range(ell))
                   for ell in (13, 17))


def backward():
    if len(set(WITNESSES)) != 105 or not all(map(primitive_witness, WITNESSES)):
        raise ValueError('invalid order certificates')
    tree = [(20, ((1000 * prod(WITNESSES), -21),))]
    widths = [1]
    for depth in range(1, HISTORY + 1):
        following = []
        for b, forms in tree:
            for a in CORES:
                if depth == 1 and a == 20:
                    continue  # Only start at the entry of a maximal direct run.
                child = prepend(forms, a, b)
                if child is not None and possible(child):
                    following.append((a, child))
        tree = following
        widths.append(len(tree))
    return widths


if __name__ == '__main__':
    widths, largest = forward()
    history = backward()
    print(f'Forward: depth {len(widths)-1}, peak {max(widths)}, total {sum(widths)}, last {widths[-1]}')
    print(f'Largest charged multiplier <= 9/4: {largest <= ALLOWANCE}')
    print('Backward widths:', history)
    if widths[-1] or largest > ALLOWANCE or history[-1]:
        raise SystemExit('run certificate failed')
