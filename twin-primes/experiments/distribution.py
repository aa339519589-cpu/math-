"""Exact parameter checks for the Maynard III slice of restricted distribution (R)."""
from fractions import Fraction as F
from itertools import product

delta = F("0.00099")
t_low, t_high = F(".5007"), F(".50095")
u_low, u_high = F(".0424"), F(".0426")
v_low, v_high = F(".0699"), F(".0702")
p_low, p_high = F(".27"), F(".271")
grid = F(".00001")
w_log_bound = F(".0001")
h = F(".28339") / 131072
alpha, beta, gamma = 119930*h, 131071*h, 245905*h
assert 0 < delta < F(1, 1000)
assert t_low > F(".4999") and t_high < gamma
assert p_high < beta and t_high-p_low < alpha
assert 2*p_low > t_high+F(".039")
assert t_low - w_log_bound - p_high - u_high - v_high - F(".01") > F(".10")
assert t_high - p_low - u_low - v_low < F(".12")
assert 108*F(".00001") < F(".005")
assert 207 - 389*F(".53167") > 0
second_e_low = F(".083") + F(".090") + F(".097")
second_e_high = second_e_low + 3*F(".0002")
assert second_e_low == F(".270") and second_e_high == F(".2706")
assert t_low - w_log_bound - second_e_high - u_high - v_high - F(".001") - F(".0552") > F(".06")
assert t_high - second_e_low - u_low - v_low - F(".055") < F(".065")
assert F(".001") + w_log_bound + F(".039") < u_low
assert 108*F(".000001") < F(".0005")
assert F(".4999") - w_log_bound - max(alpha,beta) > F(".2164")


def bins(lo, hi):
    n = (hi-lo)/grid
    assert n.denominator == 1
    for index in range(1, 1+int(n)):
        yield lo + index*grid


rows = []
for u, v in product(bins(u_low, u_high), bins(v_low, v_high)):
    a = F(".5") + delta - u - v
    rows.append({
        "q1 cap slack": a-(t_high-(u-grid)-(v-grid)),
        "q2 lower": u-40*delta,
        "q2 upper": F(".05")-7*delta-u,
        "q3 lower": u+v-F(".1")-12*delta,
        "q3 upper": F(".1")-4*delta-F("0.6")*u-v,
    })
print("boxes", len(rows))
for name in rows[0]:
    minimum = min(row[name] for row in rows)
    assert minimum > 0
    print(name, minimum)
print("Pascadi 2611.34917 fixed-residue short-exponent ceiling at 0.53167",
      (207-389*F(".53167"))/468)
