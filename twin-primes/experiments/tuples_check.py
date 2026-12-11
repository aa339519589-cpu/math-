"""Independent bit-mask DFS for the target H=174. No window joins or witness generation."""
from itertools import combinations
from pathlib import Path
import json


reference = json.loads((Path(__file__).resolve().parents[1] / "certificates/tuples.json").read_text())
target = reference["global"]["174"]["by_size"]
primes = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43)


def cost(A):
    return sum(y > x + 174 for x in A for y in A)


def good(A):
    return all(any(all(i % p != a for i in A) for a in range(p)) for p in primes)


def check_width(w):
    # Coordinates are halved. Both endpoints are fixed, and the two 36-point
    # windows share at least 28 points as k <= 44.
    allbits = (1 << (w + 1)) - 1
    left = (1 << 88) - 1
    right = left << (w - 87)
    common = left & right
    forbidden = [[sum(1 << i for i in range(a, w + 1, p))
                  for a in range(1, p) if a != w % p] for p in primes[1:]]
    def dfs(bits, i):
        if ((bits & common).bit_count() < 28 or (bits & left).bit_count() < 36
                or (bits & right).bit_count() < 36 or bits.bit_count() < 38):
            return
        if i == len(forbidden):
            lo = [2*j for j in range(1, w-87) if bits >> j & 1]
            hi = [2*j for j in range(88, w) if bits >> j & 1]
            c = (bits & common).bit_count()
            # The common region has no far edges. Fill as many of its sites
            # as possible, since swaps into it cannot increase the cost.
            for k in range(max(38, 72-c), min(44, bits.bit_count()) + 1):
                outside = max(2, k-c)
                for a in range(1, k-35):
                    b = outside - a
                    if not 1 <= b <= k - 36:
                        continue
                    for L in combinations(lo, a-1):
                        for U in combinations(hi, b-1):
                            if cost((0, *L, *U, 2*w)) < target[str(k)]["minimum_far"]:
                                raise AssertionError((L,U,2*w))
            return
        for mask in forbidden[i]:
            if not mask & bits:
                return dfs(bits, i + 1)
        for mask in forbidden[i]:
            dfs(bits & ~mask, i + 1)
    dfs(allbits, 0)


prev = 0
for k in range(38, 45):
    obj = target[str(k)]
    A = obj["witness"]
    v = obj["minimum_far"]
    assert A == sorted(set(A)) and len(A) == k and good(A) and cost(A) == v
    assert v <= prev + k - 35
    prev = v
# Widths below 174 can be tested inside [0,174] even when the rightmost
# shift is different. Perform the independent tiny check modulo odd primes through 43 first.
def in_174(remaining, i=1):
    if len(remaining) < 38:
        return
    if i == len(primes):
        raise AssertionError(remaining)
    p = primes[i]
    for a in range(1, p):
        in_174([x for x in remaining if x % p != a], i+1)


in_174(list(range(0, 175, 2)))
for w in range(88, 174-27+1):
    check_width(w)
print("Checked global minima for H=174 and 38..44 shifts")
