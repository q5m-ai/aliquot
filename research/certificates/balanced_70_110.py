"""Nonzero-square sieve for the 70/110 period proof (omr-oai, #22).

Sieve exponent pairs modulo divisors of 115920, NOT words or orbit values.
Only primes p with p-1 dividing the current exponent modulus are used.
"""

from math import gcd, isqrt

STAGES = (16, 144, 720, 5040, 115920)
EXCLUDED = {2, 3, 47, 5, 7, 11, 37, 53}  # allowed factors of M-D, or divisors of MD


def period_sieve():
    """Lift all remaining classes; return stage counts and final residue pairs."""
    old, pairs = 2, [(1, 1)]  # n and k must both be odd
    counts = []
    for modulus in STAGES:
        pairs = [(i, j) for a, b in pairs
                 for i in range(a, modulus, old) for j in range(b, modulus, old)
                 if gcd(i, j, modulus) == 1]
        for d in range(2, modulus + 1, 2):
            p = d + 1
            if modulus % d or old % d == 0 or p in EXCLUDED:
                continue
            if any(p % t == 0 for t in range(2, isqrt(p) + 1)):
                continue
            # Enumerate nonzero squares directly, independently of Euler's criterion.
            squares = {t*t % p for t in range(1, (p+1)//2)}
            pairs = [(i, j) for i, j in pairs
                     if (pow(37, i, p)*pow(53, j, p) - pow(35, i, p)*pow(55, j, p)) % p in squares]
        counts.append(len(pairs))
        old = modulus
    return counts, pairs


if __name__ == '__main__':
    counts, pairs = period_sieve()
    print('Exponent classes:', list(zip(STAGES, counts)), 'final:', pairs)
    if counts != [32, 300, 234, 7, 1] or pairs != [(1, 1)]:
        raise SystemExit('unexpected period-sieve survivors')
