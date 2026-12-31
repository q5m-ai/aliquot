"""Replay the lower-bound score on the published A008892 prefix, offline.

This verifies the transcription and the score, not the historical factorizations.
Run: python3 research/certificates/three_coverage.py /path/to/b008892.txt
"""

from collections import Counter
from fractions import Fraction
from hashlib import sha256
from itertools import pairwise
from math import prod
from pathlib import Path
import sys


# Same OEIS file as research/results/lehmer-276-published-prefix.json.
BFILE_SHA256 = 'ec6ddf94fbf2824f1dfeb35e07dd5c2d370e211cd7bdff66116587368a8faf96'


def weight(n):
    return Fraction(n) if n % 3 == 0 else Fraction(3 * n, 4)


def credit(n, y):
    """One lower factor; the endpoint is supplied, not computed here."""
    if n <= 6:
        return Fraction(1, 2)  # sentinel for a resolved tail
    if n % 2:
        return Fraction(3, 4 * n)
    if y % 3 == 0:
        if n % 12 == 0:
            return Fraction(4, 3)
        if n % 18 == 0:
            return Fraction(7, 6)
    elif n % 3:
        return Fraction(3, 4) if n % 4 == 0 else Fraction(1, 2)
    return Fraction(1)


def score(path):
    counts = Counter(credit(n, y) for n, y in pairwise(path))
    return counts, prod(factor ** count for factor, count in counts.items())


def replay(file):
    data = file.read_bytes()
    if sha256(data).hexdigest() != BFILE_SHA256:
        raise ValueError('Expected the cited OEIS b-file through index 2157')
    path = []
    for line in data.decode('ascii').splitlines():
        if not line.strip() or line.lstrip().startswith('#'):
            continue
        index, term = map(int, line.split())
        if index != len(path) or term <= 6 or term % 2:
            raise ValueError(f'Unexpected row at index {len(path)}')
        path.append(term)
    if len(path) != 2158 or path[0] != 276:
        raise ValueError('Wrong range or seed')
    counts, product = score(path)
    expected = {Fraction(4, 3): 282, Fraction(7, 6): 501, Fraction(1): 921,
                Fraction(3, 4): 393, Fraction(1, 2): 60}
    if counts != expected or not 40 < product < 41:
        raise ArithmeticError('Unexpected counts or product')
    for factor, count in sorted(counts.items(), reverse=True):
        print(f'{factor}: {count}')
    print('40 < product < 41')


if __name__ == '__main__':
    replay(Path(sys.argv[1]))
