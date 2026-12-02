"""Upper bounds for the three weighted word counts in CORE-20-RETURNS.md.

Adapted from omr-oai, issue #22, comment 7180716158. Standard library only.
A path in these graphs need not have an integer start or prime cofactors.
"""

from fractions import Fraction
from functools import cache
from math import gcd

WEIGHT_SCALE = 100_000
MASS_SCALE = 10_000_000


def cores(cap):
    return tuple(a for a in range(2, cap + 1, 2) if a % 3 and a != 28)


@cache
def proper(a):
    return sum(d for d in range(1, a) if a % d == 0)


def part25(n):
    rest = n
    for p in (2, 5):
        while rest % p == 0:
            rest //= p
    return n // rest


def upper_weight(power, degree):
    """Least integer w with (w/WEIGHT_SCALE)**degree >= power."""
    if not 0 < power < 1 or degree < 1:
        raise ValueError('invalid weight')
    lo, hi = 0, WEIGHT_SCALE
    target = power.numerator * hi**degree
    while hi - lo > 1:
        mid = (hi + lo) // 2
        if mid**degree * power.denominator >= target:
            hi = mid
        else:
            lo = mid
    return hi


def mass_bound(graph, depth):
    mass = [MASS_SCALE] * len(graph)
    for _ in range(depth):
        mass = [(sum(w * mass[v] for w, v in edges) + WEIGHT_SCALE - 1) // WEIGHT_SCALE
                for edges in graph]
    return max(mass)


def possible_edge(a, b):
    s, sigma = proper(a), proper(a) + a
    g = gcd(s, sigma)
    return gcd(b, s) == gcd(b, sigma) == g and (s + sigma - b) % (2 * g) == 0


@cache
def next_residue(a, b, ell, residue):
    """From b*q=s(a)*p+sigma(a); -1 is an unknown unit, 0 rejects."""
    s = proper(a)
    if residue == -1 and s % ell:
        return -1  # Forget a constraint; this can only add paths.
    rhs = (s * residue + s + a) % ell
    if b % ell == 0:
        return -1 if rhs == 0 else 0
    return rhs * pow(b, -1, ell) % ell


def core_graph(cap, alpha):
    alphabet = cores(cap)
    u, v = alpha.as_integer_ratio()
    weights = {a: upper_weight(Fraction(proper(a), a)**(5*v)
                               * Fraction(part25(proper(a)), part25(a))**u, v)
               for a in alphabet}
    targets = {a: [b for b in alphabet if possible_edge(a, b)] for a in alphabet}
    primes = (5, 7, 11, 19)
    states = [(a, (-1, -1, -1, x)) for a in alphabet for x in range(1, 19)]
    index = {state: i for i, state in enumerate(states)}
    graph = []
    for a, residues in states:  # Appended reachable states are visited in turn.
        edges = []
        for b in targets[a]:
            after = tuple(next_residue(a, b, ell, x) for ell, x in zip(primes, residues))
            if 0 in after:
                continue
            state = b, after
            if state not in index:
                index[state] = len(states)
                states.append(state)
            edges.append((weights[a], index[state]))
        graph.append(edges)
    return graph


def two_return_graph():
    modulus = 13 * 17 * 19 * 23
    units = [x for x in range(1, modulus) if gcd(x, modulus) == 1]
    index = {x: i for i, x in enumerate(units)}
    inverse = {b: pow(b, -1, modulus) for b in (4, 8, 20)}
    returns = [((20, 20), upper_weight(Fraction(1, 10), 10)),
               ((20, 8, 4, 20), upper_weight(Fraction(1, 320), 10))]
    graph = []
    for p in units:
        edges = []
        for path, w in returns:
            x = p
            for a, b in zip(path, path[1:]):
                x = (proper(a) * (x + 1) + a) * inverse[b] % modulus
                if x not in index:
                    break
            else:
                edges.append((w, index[x]))
        graph.append(edges)
    return graph


def replay():
    rows = []
    for cap, alpha in ((31, Fraction(1, 4)), (35, Fraction(2, 5))):
        graph = core_graph(cap, alpha)
        rows.append((len(graph), mass_bound(graph, 128)))
    graph = two_return_graph()
    rows.append((len(graph), mass_bound(graph, 64)))
    return rows


if __name__ == '__main__':
    for name, (vertices, mass) in zip(('31', '35', 'two returns'), replay()):
        print(f'{name}: {vertices} states, upper mass {mass}/{MASS_SCALE}')
        if mass >= MASS_SCALE:
            raise SystemExit('contraction not certified')
