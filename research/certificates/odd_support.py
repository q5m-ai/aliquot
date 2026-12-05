"""Finite numerator obstruction in THREE-PRIME-ODD-DESCENT.md.

Adapted from omr-oai's second comment on #22. Return every matching
completion set and exponent; merely knowing which residues match is not enough.
"""

from itertools import combinations, product
from math import prod

SMALL = (3, 5, 7)
LAST_PRIMES = (7, 11, 13, 17, 19, 23, 29)
MODULUS = 16 * 9 * 5 * 7 * 13 * 17 * 19 * 37 * 73
PERIOD = 144


def power_sum(p, e):
    power = total = 1
    for _ in range(e):
        power = power * p % MODULUS
        total = (total + power) % MODULUS
    return power, total


def candidates(allow_seven):
    choices = {p: range(1 if p == 7 else 2, 2 + PERIOD) for p in SMALL}
    pairs = {p: {e: power_sum(p, e) for e in choices[p]} for p in SMALL}
    for p in SMALL:
        if pairs[p][2] != power_sum(p, 2 + PERIOD):
            raise ValueError(f'period check failed for {p}')
    result = {}
    for size in range(1, 4):
        for completed in combinations(SMALL, size):
            if not allow_seven and 7 in completed:
                continue
            frozen = [p for p in SMALL if p not in completed]
            for exps in product(*(choices[p] for p in frozen)):
                terms = [pairs[p][e] for p, e in zip(frozen, exps)]
                n = (prod(completed) * prod(s for _, s in terms)
                     - prod(p - 1 for p in completed) * prod(x for x, _ in terms)) % MODULUS
                if not allow_seven and n % 7 == 0:
                    continue
                result.setdefault(n, []).append((completed, exps))
    return result


def intersection(r, possible):
    bases = (3, 5, r)
    if any(pow(p, 2, MODULUS) != pow(p, 2 + PERIOD, MODULUS) for p in bases):
        raise ValueError('period check failed for a power')
    groups = {}
    for n in possible:
        # When p | modulus, p | residue iff its exponent is positive.
        key = tuple(n % p == 0 if MODULUS % p == 0 else None for p in bases)
        groups.setdefault(key, set()).add(n)
    hits = {}
    for key, targets in groups.items():
        powers = []
        for p, positive in zip(bases, key):
            exps = range(1) if positive is False else range(int(positive is True), 2 + PERIOD)
            powers.append({pow(p, e, MODULUS) for e in exps})
        for a, b, c in product(*powers):
            odd = a * b * c % MODULUS
            for i in range(9):
                n = ((1 << i) * odd) % MODULUS
                if n in targets:
                    hits[n] = possible[n]
    return hits


def replay():
    sources = {keep: candidates(keep) for keep in (True, False)}
    return {r: intersection(r, sources[r == 7]) for r in LAST_PRIMES}


if __name__ == '__main__':
    for prime, matches in replay().items():
        print(prime, matches)
