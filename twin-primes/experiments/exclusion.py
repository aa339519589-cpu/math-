"""Lower enclosure for the angular discrepancy of both exclusion models."""
from fractions import Fraction as F
from angular import fmt, volume


def signed_lower(d, c):
    e = 4*c**3-3*c
    g = 16*c**5-20*c**3+5*c
    return -e + sum(v*volume(d,k,N=100)[int(v<0)]
                    for k,v in enumerate((c,-c,e,-g),2))


for d,c in [(F(16,3),F(27,50)),(F(134,25),F(271,500))]:
    lower=signed_lower(d,c)
    print("d =",d,"c =",c,"exclusion-model limit >=",fmt(lower))
    assert lower>F(14822,10000)
