"""Check A276069 through a requested index. Run with Python 3 and NumPy."""
import argparse
import json
from math import isqrt
import numpy as np


def prime_sieve(limit):
    flags = np.ones(limit + 1, dtype=np.bool_)
    flags[:2] = False
    for p in range(2, isqrt(limit) + 1):
        if flags[p]:
            flags[p * p :: p] = False
    return flags


def exceptions(limit):
    top = 1
    while 3 * top <= 4 * limit - 1:
        top *= 3
    # The complete final band includes every prime up to 2*limit and its partner.
    last = (3 * top - 1) // 2
    primes = prime_sieve(last)
    allowed = np.zeros(last + 1, dtype=np.bool_)
    center = 1
    while center <= top:
        lo, hi = (center + 1) // 2, (3 * center - 1) // 2
        band = primes[lo : hi + 1]
        allowed[lo : hi + 1] = band & band[::-1]
        center *= 3
    del band, primes
    assert not allowed[2]
    odd = allowed[1 : 2 * limit + 1 : 2]
    bits = int.from_bytes(np.packbits(odd, bitorder="little").tobytes(), "little")
    missing = (1 << (limit + 1)) - 2
    # With p = 2a+1 and q = 2b+1, the index is n = a+b+1.
    # Switch to exact pointwise checks once few unclassified indices remain.
    for a in np.flatnonzero(odd[: min(limit, 20000)]):
        missing &= ~(bits << (int(a) + 1))
        if missing.bit_count() <= 1024:
            break
    gaps = []
    while missing:
        low = missing & -missing
        n = low.bit_length() - 1
        # odd[a] and odd[n-1-a] enumerate every unordered candidate pair once.
        half = (n + 1) // 2
        block = 16384
        if not any(np.any(odd[lo : min(lo + block, half)] &
                          odd[n - min(lo + block, half) : n - lo][::-1])
                   for lo in range(0, half, block)):
            gaps.append(n)
        missing ^= low
    return gaps


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("limit", type=int)
    args = parser.parse_args()
    if args.limit < 2:
        parser.error("the upper bound must be at least 2")
    print(json.dumps({"n_min": 1, "n_max": args.limit, "exceptions": exceptions(args.limit)}))
