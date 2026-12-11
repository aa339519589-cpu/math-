"""Check affine constraints for the upper bilinear factorizations in notes/upper_windows.md."""
from fractions import Fraction as Q
from itertools import product


def powers(t, g, a, d):
    u = 4*t-3*(g-d) - a + (d if a else 0)
    p2, p3 = (u+g)/7, (4*u-3*g)/7
    slacks = {
        "p2": p2-d,
        "p3": p3-d,
        "space": (t if a else g)-d-p2-p3,
        "dispersion": 1 - 2*t+g-d,
        "oscillation": -(36*t-14-11*g-2*a)/7 - (95 if a else 87)*d/28,
        "mean1": 2+g-4*t-3*d,
        "anchor_in_r": g-d-3*Q('.151'),
    }
    if a:
        slacks.update(q_size=t-g-a, mean2=1-2*g-a)
    return slacks


def main():
    d = Q(1, 10**8)
    levels = (Q('.528'), Q('.5336'))
    for low, high, shared in [
            ('.4635', '.470', '.056'),
            ('.470', '.4765', '.045'),
            ('.4765', '.5', '0')]:
        rows = [powers(t, g, Q(shared), d)
                for t, g in product(levels, (Q(low), Q(high)))]
        margins = {key: min(row[key] for row in rows) for key in rows[0]}
        print("gamma", low, high, "shared", shared)
        for key, m in margins.items():
            print(f"  {key:14s} {m}")
        assert min(margins.values()) > Q(1, 10**4)
    assert 4*Q(".15") > max(levels) + 3*d
    assert 3*Q(".151") < min(levels)
    assert Q(".4346") - 4*max(levels) + 2 - 58*Q("1e-12") - 9*d/8 > Q(".151")
    assert 1-Q(".465")-max(levels)-6*Q("1e-12")-d/8 > 0
    assert 4*min(levels)-2 > 0 and 2*min(levels)-1 > 0
    w = (max(levels)-Q(1,2))/2
    assert 12*w+6*d < Q(".4346") and 16*w+7*d < Q(".4346")
    assert 5*Q(".4346") > Q("1.5")+40*w+16*d
    assert 2*Q(".465")+4*w+2*d < 1


if __name__ == "__main__":
    main()
