"""Exact admissible-window and far-pair certificates, Python 3.10+.

Run from repository root: python3 experiments/tuples.py > certificates/tuples.json
See notes/tuples.md for the global (unbounded diameter) induction.
"""
import json
from collections import defaultdict
from itertools import combinations
from math import isqrt


def primes(n):
    return [p for p in range(2, n + 1) if all(p % d for d in range(2, isqrt(p) + 1))]


def admissible(A):
    return all(len({x % p for x in A}) < p for p in primes(len(A)))


def windows(H, m):
    # Normalized tuples contain 0 and only even shifts.
    hi = H + 1
    full = frozenset(range(0, hi, 2))
    nodes = {full}
    for p in primes(m):
        if p == 2:
            continue
        cuts = [frozenset(range(2 * i, hi, 2 * p)) for i in range(1, p)]
        nxt = set()
        for A in nodes:
            if any(A.isdisjoint(B) for B in cuts):
                nxt.add(A)
                continue
            for B in cuts:
                if len(A - B) >= m:
                    nxt.add(A - B)
        nodes = nxt
    return sorted({(0,) + c for A in nodes for c in combinations(sorted(A - {0}), m - 1)})


def joins(W, k):
    m = len(W[0])
    d = k - m
    assert 0 < d < m
    by_prefix = defaultdict(list)
    for B in W:
        by_prefix[B[:-d]].append(B[-d:])
    for A in W:
        for tail in by_prefix.get(tuple(x - A[d] for x in A[d:]), ()):
            C = A + tuple(x + A[d] for x in tail)
            if admissible(C):
                yield C


def far(A, H):
    return sum(y - x > H for x, y in combinations(A, 2))


def global_minima(H, m, end):
    W = windows(H, m)
    out = {"window_size": m, "windows": len(W), "by_size": {}}
    lower = 0
    for k in range(38, end + 1):
        joined = list(joins(W, k))
        opt, diameter, A = min((far(A, H), A[-1], A) for A in joined)
        other = lower + k - m + 1
        assert opt <= other and len(set(A)) == k and admissible(A)
        out["by_size"][k] = dict(joined=len(joined), endpoint_failure_lower=other,
                                minimum_far=opt, width_of_witness=diameter, witness=A)
        lower = opt
    return out


def main():
    A = windows(174, 37)
    B = windows(176, 38)
    assert len(A) == 24 and len(B) == 6
    assert min(t[-1] for t in A) == 168 and min(t[-1] for t in B) == 176
    overlaps = [len(list(joins(A, 37 + d))) for d in range(1, 37)]
    assert overlaps == [6] + [0] * 35
    result = dict(normalized_37_in_174=A, normalized_38_in_176=B,
                  compatible_37_joins_by_offset_1_to_36=overlaps)
    result["global"] = {H: global_minima(H, m, end)
                        for H, m, end in [(168, 34, 43), (170, 34, 44),
                                          (172, 35, 44), (174, 36, 44)]}
    print(json.dumps(result, separators=(",", ":")))


if __name__ == "__main__":
    main()
