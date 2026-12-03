"""Residue certificate for omr-oai's two-gap argument (#22, comment 7362105398).

Test whole permutation cycles at a cut, not just one path from one residue.
Run from the root: python3 -m research.certificates.spacers_70_110
"""

from functools import cache
from itertools import combinations, product

from .returns_70_110 import RULES

PRIMES = (13, 17, 19, 23, 31, 181, 503)
BRACKETED_A = (0, 1, 2, 3, 4, 5, 7, 8)  # six As between Bs is impossible


@cache
def affine(r, letter):
    """Coefficients of the unguarded permutation modulo r."""
    b, c, e = RULES[letter]
    m = b * pow(e, -1, r) % r
    return m, (m-1)*c % r


def forbidden(r, word):
    """Pull all forbidden zeros back to the input, including the empty prefix."""
    a, b = 1, 0  # current cofactor is a*x+b
    roots = {0}
    for letter in word:
        if letter == 'B':  # Q=(37*(a*x+b)+72)/55 must also avoid zero
            roots.add(-(37*b+72) * pow(37*a, -1, r) % r)
        m, k = affine(r, letter)
        a, b = m*a % r, (m*b+k) % r
        roots.add(-b * pow(a, -1, r) % r)
    return roots


@cache
def cycles(r, letter, step):
    """All cycles of the affine permutation raised to the positive power step."""
    a, b = affine(r, letter)
    m = pow(a, step, r)
    k = b*step % r if a == 1 else b*(m-1)*pow(a-1, -1, r) % r
    remaining = set(range(r))
    result = []
    while remaining:
        x = next(iter(remaining))
        cycle = set()
        while x in remaining:
            remaining.remove(x)
            cycle.add(x)
            x = (m*x+k) % r
        result.append(frozenset(cycle))
    return tuple(result)


def admits_cycle(r, letter, step, following, preceding=None):
    bad = forbidden(r, following)
    if preceding:
        # At the cut we see OUTPUTS of the preceding letter.
        m, k = affine(r, preceding)
        bad.update((m*x+k) % r for x in forbidden(r, preceding))
    return any(orbit.isdisjoint(bad) for orbit in cycles(r, letter, step))


def replay():
    height = sum(r - len(forbidden(r, 'B')) - 1 for r in PRIMES)
    if height != 759:
        raise ArithmeticError('unexpected height after requiring B')

    # For single letters A and B, A^(-1) o B acts transitively on nonzero inputs.
    m, k = affine(23, 'A')
    u, v = affine(23, 'B')
    if ((u*pow(m, -1, 23) % 23, (v-k) % 23) != (11, 0)
            or len({pow(11, i, 23) for i in range(22)}) != 22):
        raise ArithmeticError('single-letter permutation test failed')

    a_cases = 0
    for short, long in combinations(BRACKETED_A, 2):
        for suffix in product('AB', repeat=7):
            word = 'A'*short + 'B' + ''.join(suffix)
            if all(admits_cycle(r, 'A', long-short, word, 'B') for r in PRIMES[:5]):
                raise ArithmeticError(f'uncovered A lengths {short,long} and suffix {suffix}')
            a_cases += 1

    # If 251 does not divide the length difference, B^d has the same cycles as B.
    if (sorted(map(len, cycles(503, 'B', 1))) != [1, 251, 251]
            or admits_cycle(503, 'B', 1, 'B', 'A')):
        raise ArithmeticError('modulo-503 B test failed')
    b_cases = 0
    for step in range(251, 630, 251):
        for suffix in product('AB', repeat=3):
            word = 'A' + ''.join(suffix)
            if all(admits_cycle(r, 'B', step, word) for r in (17, 23, 181)):
                raise ArithmeticError(f'uncovered B difference {step} and suffix {suffix}')
            b_cases += 1
    return height, a_cases, b_cases


if __name__ == '__main__':
    h, a, b = replay()
    print(f'Maximum initial height {h}; covered {a} A cases and {b} exceptional B cases.')
