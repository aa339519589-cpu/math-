"""Rational checks for the incidence packing note. No analytic estimates are assumed here."""
from fractions import Fraction as Q


def dec(q, digits=18):
    """Decimal floor with exactly digits decimal places."""
    whole, rem = divmod(q.numerator * (10**digits) // q.denominator, 10**digits)
    return f"{whole}.{rem:0{digits}d}"


def main():
    prime = list(map(Q, [
        ".917433828231241342", ".917422020404673611", ".917416990528983941",
        ".917414925469108533", ".917413077334914134",
    ]))
    ordinary = list(map(Q, [
        ".917428246400466", ".917420127189632", ".917416067584216",
        ".917414037781507", ".917413022880153",
    ]))
    ratios = [n/d for n, d in zip(prime, ordinary)]
    assert min(ratios) == ratios[4] > Q("1.000000059356864")
    print("Song-Yue v1 Lemma 4.2 printed numerator / denominator")
    for ratio in ratios:
        print(ratio, dec(ratio))
    print("Smallest printed difference", prime[4] - ordinary[4])
    offsets = [0, 6, 8, 14, 18, 20, 24, 30, 36, 38, 44, 50, 56, 60,
               66, 74, 78, 84, 86, 90, 98, 104, 108, 116, 120, 126, 128,
               134, 140, 144, 146, 150, 156, 164, 168, 170, 174, 176]
    omitted = [1, 1, 2, 5, 4, 2, 12, 15, 22, 13, 3, 3]
    small = [p for p in range(2, 39) if all(p % j for j in range(2, p))]
    assert len(set(offsets)) == 38 and max(offsets) - min(offsets) == 176
    for p, r in zip(small, omitted, strict=True):
        assert all(h % p != r for h in offsets)
    print("38 distinct shifts, diameter 176, certified omitted classes", list(zip(small, omitted)))
    theta = Q(70041253412661, 131249450000000)
    omega = (theta - Q(1, 2))/2
    delta = Q(1, 10**8)
    lo = (Q(3, 2) + 40*omega + 16*delta)/5
    hi = (1 - 4*omega - 2*delta)/2
    assert lo == Q(71301191063283, 164061812500000)
    assert hi == Q(122416390549689, 262498900000000)
    gmin, gmax = lo + delta/2, hi - delta/2
    assert gmin < lo + delta < hi - delta < gmax
    assert 12*omega + 6*delta < gmin and gmax < Q(1, 2) - 2*omega
    assert 2*gmax + 4*omega + 2*delta < 1
    assert 16*omega + 7*delta < gmin and Q(3, 2) + 40*omega + 16*delta < 5*gmin
    print("theta, gamma endpoints (floored)", dec(theta), dec(gmin), dec(gmax))
    # Affine functions attain extrema over the full box at corners.
    for t in (Q('.533'), theta):
        for g in (gmin, gmax):
            for e in (Q(0), Q(1, 10**12)):
                R, U = g-3*e, 1-g-6*e-t
                D = 2*R+2-g-52*e-4*t
                caps = D-9*delta/8, R-D+delta, U-delta/8, t-R-U+5*delta/8
                assert sum(caps) == t + 3*delta/8
                assert min(caps) > 0 and caps[0] > Q('.30') and max(caps[1:]) < Q('.135')
                if t == theta and g == gmin and e == 0:
                    print("Limiting capacities at theta, gamma left", *map(dec, caps))
    for left in (Q(".17"), Q(".27")):
        assert 4*left > theta + 3*delta
        if left == Q(".27"):
            assert 2*left > theta + delta
        assert left + Q(".001") < Q(".30")
    n = 10**9
    assert Q(3, 2)*(Q(".533") - Q(".17"))/(n+1) < 3*delta/32
    print("Both example ranges fit. Both fail D^3. The second fails D^1.")


if __name__ == "__main__":
    main()
