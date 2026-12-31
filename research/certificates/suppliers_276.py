"""Finite inputs for 276-SUPPLIERS.md; optional FLINT proof run on a local .elf export.

The library and unit tests do not need FLINT or a network connection. This audit
uses the supplied prime labels, never a factorization of the residual C.
"""

from hashlib import sha256
from math import prod
from pathlib import Path


# Separate fields of the FactorDB table at index 2169 (seed indexed by zero).
N = int(
    "483279448864249562442855284581880264402714747710933534896254398391030502"
    "903780066273292895058415914504746191020414453266721025012441787961055227"
    "404944660305155218028063111128698657858228480325101646047521738814666294"
)
C = int(
    "6949316978664633845642756189228030370703702610757328148498581048032"
    "5520293290841733154489285362806057123065686441524233804801729742293"
)
OUTSIDE = (34494529, 38999599, 2251310259670736741, 1288554508341148732384479410257732667612828279)
D = 1782 * prod(OUTSIDE)
K = 4356 * prod(p + 1 for p in OUTSIDE) // 1782
MODULUS = 2**8 * 3**4 * 11 * K
B = 100000000001772287
# (first new prime r, offset h): C' = C + h * MODULUS = B*q.
CONTROLS = ((97, 466155795116092259628617443), (107, 466211663216093249771690890))
PREFIX_SHA256 = "6287a30e63bb8cc3fde0a888665c1d28a435cde84ac296c2624ba46c2f1f6f8b"


def quotient(x, y):
    q, remainder = divmod(x, y)
    if remainder:
        raise ArithmeticError(f"Inexact division by {y}")
    return q


def control_factors():
    """Prime labels needed for the two comparison trajectories, not for 276."""
    yield B
    for r, h in CONTROLS:
        z = C + h * MODULUS
        q = quotient(z, B)
        p = quotient(K * (B + 1) * (q + 1) - quotient(D * z, 1782), r)
        yield from (q, r, p)
        if r == 97:
            t = quotient(22 * (r + 1) * (p + 1) - 9 * r * p, 3)
            yield from (t, 47 * t + 80)


def check_prefix(path):
    """Check 2169 complete sources. Ignore any later updates to the partial row."""
    digest = sha256()
    seen, labels = set(), {2, 3, 11, *OUTSIDE}
    previous, expected = 0, 276
    with path.open(encoding="ascii") as rows:
        for i in range(2170):
            head, text = next(rows).strip().split(" = ")
            index, dot, value = head.split()
            n = int(value)
            if (int(index), dot, n) != (i, ".", expected) or n in seen or n % 2:
                raise ValueError(f"Invalid orbit at index {i}")
            if i >= 793 and (n % 12 != 6 or (i > 793 and n <= previous)):
                raise ValueError(f"Unexpected end of growth phase at index {i}")
            digest.update(f"{i} {n}\n".encode("ascii"))
            if i >= 2168 and (n % 1782 or any((n // 1782) % p == 0 for p in (2, 3, 11))):
                raise ValueError(f"Expected exact 1782 core at index {i}")
            if i == 2169:
                if n != N or n != D * C or n <= max(seen):
                    raise ValueError("Frontier mismatch")
                break
            previous = n
            seen.add(n)
            factors = {}
            for token in text.split(" * "):
                base, caret, exponent = token.partition("^")
                p, e = int(base), int(exponent) if caret else 1
                if p < 2 or p in factors or not 1 <= e <= n.bit_length():
                    raise ValueError(f"Invalid factor at index {i}")
                factors[p] = e
            if prod(p**e for p, e in factors.items()) != n:
                raise ValueError(f"Incomplete product at index {i}")
            labels.update(factors)
            outside = [p for p in factors if p > 3]
            if (factors.get(2) == 2 and factors.get(3) == 1 and len(outside) == 2
                    and all(factors[p] == 1 for p in outside)
                    and any(p % 27 == 5 for p in outside) and any(p % 9 == 1 for p in outside)):
                raise ValueError(f"12rx match at index {i}")
            expected = prod((p**(e + 1) - 1) // (p - 1) for p, e in factors.items()) - n
    if digest.hexdigest() != PREFIX_SHA256:
        raise ValueError("Unexpected normalized prefix")
    return labels


if __name__ == "__main__":
    import argparse
    from flint import fmpz

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("export", nargs="?", type=Path, help="FactorDB 276.elf, at least rows 0–2169")
    path = parser.parse_args().export
    primes = check_prefix(path) if path else {2, 3, 11, *OUTSIDE}
    for p in primes.union(control_factors()):
        if fmpz(p).is_prime() != 1:
            raise ArithmeticError(f"Unproved label: {p}")
    print(f"Verified {len(primes)} distinct source labels and the comparison primes.")
    if path:
        print("Replayed 2169 steps from 276; no value assumed for sigma(C).")
