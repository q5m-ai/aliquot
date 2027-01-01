"""Count losses in SEVEN-FREQUENCY.md from adjacent residues modulo 84.

The caller supplies an already verified path, not just formal residues. The
bounds between visits to A are not lower bounds on individual edge ratios.
"""

from fractions import Fraction as F
from itertools import pairwise
from typing import NamedTuple


LEVEL = (0, 1, 1, 2, 2, 1, 1)
BONUS = F(6, 5)
GAIN = F(21175, 20736)
PARTIAL = F(385, 864)


def state(n):
    if n <= 6 or n % 2:
        raise ValueError('Expected an even term above six')
    if n % 3 == 0:
        return 'A' if n % 4 else 'B'
    return 'C' if n % 4 else 'D'


def height(n):
    """Return height, defined only at visits to A."""
    if state(n) != 'A':
        raise ValueError('Expected a visit to 6 mod 12')
    return F(n) if n % 7 else BONUS * n


class Counts(NamedTuple):
    departures: int
    exposed: int
    protected: int
    internal: int
    direct: int
    lost_seven: int

    @property
    def cost(self):
        return self.internal + self.direct + self.lost_seven

    @property
    def lower(self):
        """Multiplier for height between A endpoints, not on partial returns."""
        return GAIN**self.departures / 2**self.cost


def edge(n, y):
    a, b = state(n), state(y)
    if a in 'AC' and (a == 'A') != (b in 'AB'):
        raise ValueError('Exact 2-exponent one must preserve divisibility by 3')
    if a == 'A':
        return Counts(int(b == 'B'), 0, 0, 0, 0, 0)
    if b == 'A':
        return Counts(0, 0, 0, 0, int(a == 'D'), int(n % 7 == 0 and y % 7 != 0))
    miss = a in 'CD' and b in 'CD'
    exposed = int(miss and n % 28 != 0)
    cost = max(0, exposed + LEVEL[y % 7] - LEVEL[n % 7])
    return Counts(0, exposed, int(miss) - exposed, cost, 0, 0)


def count(terms):
    totals = [0] * len(Counts._fields)
    for n, y in pairwise(terms):
        for i, value in enumerate(edge(n, y)):
            totals[i] += value
    return Counts(*totals)
