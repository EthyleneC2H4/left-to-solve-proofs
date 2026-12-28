"""Recompute the two integer bounds and the prefix data from a sieve of Eratosthenes."""
from array import array
from bisect import bisect_left, bisect_right
from itertools import accumulate
from math import isqrt
from pathlib import Path
import argparse
import json


def edge(index):
    if index < 512:
        return index
    return (512 + index % 512) << (index // 512 - 1)


def primes_before(limit):
    prime = bytearray([1]) * limit
    prime[:2] = bytes(2)
    for divisor in range(2, isqrt(limit - 1) + 1):
        if prime[divisor]:
            start = divisor * divisor
            prime[start::divisor] = bytes((limit - 1 - start) // divisor + 1)
    return array("I", (p for p, bit in enumerate(prime) if bit))


def lean_prefix_table(words):
    def lookup(first, end):
        if end == first + 1:
            return f"page{first}"
        mid = (first + end) // 2
        return f"(if i < {mid} then {lookup(first, mid)} else {lookup(mid, end)})"

    definitions = "".join(
        f"private def page{i} : ℕ := {word:#x}\n" for i, word in enumerate(words)
    )
    return (definitions + "private def tablePage (i : ℕ) : ℕ :=\n  "
            + f"if i < {len(words)} then {lookup(0, len(words))} else 0\n\n")


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--lean-data", type=Path)
    ap.add_argument("--full", action="store_true", help="also check every prime directly")
    args = ap.parse_args()
    boundary = 40_000_000
    edges = [0]
    while edges[-1] <= boundary:
        edges.append(edge(len(edges)))
    primes = primes_before(edges[-1])
    prefix = array("Q", accumulate(primes, initial=0))
    counts = [bisect_left(primes, x) for x in edges]
    sums = [prefix[c] for c in counts]
    if args.lean_data:
        packed = [s + (c << 48) for s, c in zip(sums, counts)]
        assert max(sums) < 2**48 and max(counts) < 2**24
        words = [sum(n << (72 * j) for j, n in enumerate(packed[i:i+64]))
                 for i in range(0, len(packed), 64)]
        args.lean_data.write_text(lean_prefix_table(words))
    result = {"bound": boundary, "bins": len(edges)-1, "lastEndpointExclusive": edges[-1]}
    active = 0
    for j, (a, end) in enumerate(zip(edges, edges[1:])):
        b = end - 1
        if b < 7 or (a == b and counts[j] == counts[j + 1]):
            continue
        def lower(k):
            return bisect_right(edges, a // k + 1) - 1

        def upper(k):
            return bisect_left(edges, b // k + 1)

        lo_cut, hi_cut = lower(11), upper(11)
        lo_w = a * (counts[lower(1)] - counts[hi_cut])
        hi_w = b * (counts[upper(1)] - counts[lo_cut])
        for k in range(1, 11):
            lo_w -= sums[upper(k)] - sums[lo_cut]
            hi_w -= sums[lower(k)] - sums[hi_cut]
        if not (sums[upper(1)] - a < 3 * lo_w and
                2 * (hi_w + sums[hi_cut]) <= sums[lower(1)] - b):
            raise ArithmeticError(("enclosure", j, a, b))
        active += 1
    result["nonemptyOrNonsingletonBinsChecked"] = active
    if args.full:
        worst_low = worst_high = None
        count = 0
        for i, p in enumerate(primes):
            if p > boundary:
                break
            if p < 7:
                continue
            cut = bisect_left(primes, p // 11 + 1)
            w = p * (i + 1 - cut) + 10 * prefix[cut]
            for k in range(1, 11):
                w -= prefix[bisect_left(primes, p // k + 1)]
            s = prefix[i]
            low, high = 3*w-s, s-2*(w+prefix[cut])
            if low <= 0 or high < 0:
                raise ArithmeticError((p, s, w, low, high))
            if worst_low is None or low * worst_low[1] < worst_low[0] * s:
                worst_low = (low, s, p)
            if worst_high is None or high * worst_high[1] < worst_high[0] * s:
                worst_high = (high, s, p)
            count += 1
        result.update(primesChecked=count, minimumRelativeLower=worst_low,
                      minimumRelativeUpper=worst_high)
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
