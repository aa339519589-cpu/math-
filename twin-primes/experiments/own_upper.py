"""Directed bounds on the upper-sieve improvement in notes/own-argument.md."""
from fractions import Fraction as F
from angular import volume, lower_log, fmt


def derivative_table(scale):
    # Lower bounds for 10^9 (s/(s-1)-log(s-1)) with s = i/1000.
    result = {}
    for i in range(2000, 4001):
        x = F(i-1000, 1000)
        z = (x-1)/(x+1)
        upper = lower_log(x) + 2*z**81/(81*(1-z*z))
        result[i] = (scale * (1 + 1/x - upper)) // 1
    return result


def saving(H):
    scale = 10**9
    table = derivative_table(scale)
    total, boxes = 0, 0
    assert H % 50 == 0
    for t in range(H//25, H*25//134):
        for u in range(H//25, t):
            s = t+u
            pair = min((H+s)//2, H-(3*(s+2)+1)//2)
            for v in range(H//25, u):
                r = s+v
                triple = min((H+r)//2, H-(3*(r+3)+1)//2)
                other = (5*H-3*(v+1))//8
                ph = max(pair, triple, other)
                for partial, extra in ((t+v,u),(u+v,t)):
                    alt = min((H+partial)//2, H-(3*(partial+2)+1)//2)
                    if alt > partial+2*extra+4:
                        ph = max(ph,alt)
                # At every point of this box, start the level increment
                # at or above both 3/5 and t+u+3v (scaled coordinates).
                gain = ph-max(3*H//5, r+3+2*(v+1))
                k = ph-r
                if gain <= 0 or k > 4*v:
                    continue
                index = (1000*k + v-1)//v
                total += (10**18 * 2*H*gain*table[index]) // (
                    scale*k*k*(t+1)*(u+1)*(v+1))
                boxes += 1
    return F(total, 10**18), boxes


def rough5():
    # Upper: u=(s-3)/(s-1), log(s-2)=2 atanh(u), 0<=u<=1/2.
    upper = 1 + sum(F(2, j*(j+i+1)*2**(j+i+1))
                    for j in range(1, 80, 2) for i in range(80)) + F(10,2**80)
    # Lower: for 0<=t<=y<=1, use lower alternating truncations of
    # log(1+t), 1/(2+t) and 1/(3+y).
    lower = lower_log(F(4)) + sum(
        F((-1)**(i+j+k+1), i*2**(j+1)*3**(k+1)*(i+j+1)*(i+j+k+2))
        for i in range(1,17) for j in range(16) for k in range(16))
    return 4*lower, 4*upper


if __name__ == '__main__':
    d = F(134,25)
    c = F(271,500)
    e = 4*c**3-3*c
    g = 16*c**5-20*c**3+5*c
    assert e < 0 and g < c
    I = {j: volume(d,j,100) for j in range(2,6)}
    model_lo = e*(1+I[4][1])+c*(I[2][0]+I[3][0])+g*I[5][int(g < 0)]
    shift = F(3,5)*d-3
    assert 0 < shift < 1
    upper_integral = sum(a*b*shift**(i+j+1)/(i+j+1)
                         for i,a in enumerate([0,1,F(-1,2),F(1,3)])
                         for j,b in enumerate([F(1,2),F(-1,4),F(1,8)]))
    old = F(10,3)*(1+upper_integral)
    saved, boxes = saving(2000)
    print('selected boxes', boxes)
    print('model >=',fmt(model_lo))
    print('baseline rough upper <=',fmt(old, True))
    print('savings >=',fmt(saved))
    print('new rough upper <=',fmt(old-saved, True))
    print('angular discrepancy upper <=',fmt(c*(old-saved)-model_lo, True))
    print('model separating moment at exponent 1/3 >=',
          fmt(F(2,3)*(c*I[2][0]+e*I[4][1])))
    assert g > 0
    f5,F5 = rough5()
    lo = (f5-1)*(c*(I[2][0]+I[3][0])+g*I[5][0])+(F5-1)*e*(1+I[4][1])
    hi = (F5-1)*(c*(I[2][1]+I[3][1])+g*I[5][1])+(f5-1)*e*(1+I[4][0])
    print('f5 normalized >=',fmt(f5),'F5 normalized <=',fmt(F5,True))
    print('own unsigned transfer interval',fmt(lo),fmt(hi,True))
    print('own composite moment unconditional >=',fmt(lo-c*(old-saved)+model_lo))
    print('sufficient limsup threshold (strict)',fmt(hi-F(118021,100000),True))
