"""Switch and bounded *integral* return checks; omr-oai, #22 comment 7337998917."""

from itertools import product

# u -> b*(u+c)/e - c; B also requires the intermediate cofactor Q.
RULES = {'A': (37, 36, 35), 'B': (1961, 271, 1925)}
SIEVES = (557, 79, 911, 263, 269, 13)


def move(x, letter, ell):
    numerator = (37*x + 72) % ell
    if not numerator:
        return None  # A's output or B's intermediate Q is zero.
    if letter == 'A':
        return numerator * pow(35, -1, ell) % ell
    if letter != 'B':
        raise ValueError('expected A or B')
    return (1961*x + 9756) * pow(1925, -1, ell) % ell or None


def pinned_outputs(ell):
    # Each allowed image is unique; each deletion is only a necessary prime test.
    images = [None] + [move(x, 'B', ell) for x in range(1, ell)]
    states = set(range(1, ell))
    for _ in range(630):
        states = {images[x] for x in states} - {None}
    return states


def survives(word, ell):
    x = -271 % ell
    for letter in word:
        x = move(x, letter, ell)
        if x is None:
            return False
    return True


def surviving_switches():
    words = ('A' + ''.join(suffix) for suffix in product('AB', repeat=6))
    return [w for w in words if all(survives(w, ell) for ell in SIEVES)]


def integral_words(limit, horizon):
    """Return widths and a deepest (start, word) through the given horizon.

    Each node represents starts x+d*t and current cofactors y+a*t (t>=0).
    This tests integrality only. Stop at a fixed depth even if the tree survives.
    """
    if limit < 1 or horizon < 0:
        raise ValueError('expected a positive start limit and nonnegative horizon')
    widths = [0] * (horizon + 1)
    best = 1, ''

    def visit(x, d, y, a, word):
        nonlocal best
        widths[len(word)] += 1
        if len(word) > len(best[1]):
            best = x, word
        if len(word) == horizon:
            return
        for letter, (b, c, e) in RULES.items():
            r = (-(y + c) * pow(a, -1, e)) % e
            start = x + d*r
            if start <= limit:
                visit(start, d*e, b*((y + a*r + c)//e) - c, b*a, word + letter)
    visit(1, 1, 1, 1, '')
    return widths, best


if __name__ == '__main__':
    for ell in SIEVES:
        states = pinned_outputs(ell)
        print(ell, states)
        if states != {-271 % ell}:
            raise SystemExit('not pinned after 630 Bs')
    if surviving_switches():
        raise SystemExit('a switch survives')
    widths, deepest = integral_words(10**40, 26)
    print('Integral word counts:', widths, 'sample maximal word:', deepest)
    if widths[26] or not widths[25]:
        raise SystemExit('unexpected bounded integral depth')
