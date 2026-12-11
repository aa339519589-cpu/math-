"""Rational bounds for the one-frequency criterion in notes/angular.md."""
from math import factorial, comb
from fractions import Fraction as F

def volume(d,k,N=55):
    # t_j=(1+(d-k)u_j)/d. Clear denominators before convolving.
    b=d-k
    if b<=0:
        return F(0), F(0)
    a=b.numerator
    h=b.denominator
    v=a+h
    poly=[(-1)**i*factorial(i)*sum(comb(j,i)*h*a**j*v**(N-j)
                                  for j in range(i,N+1)) for i in range(N+1)]
    acc=[1]
    for _ in range(k):
        out=[0]*(len(acc)+N)
        for i,x in enumerate(acc):
            for j,y in enumerate(poly):
                out[i+j]+=x*y
        acc=out
    base=d*b**(k-1)/factorial(k)
    lo=base*sum(F(x,factorial(i+k-1)) for i,x in enumerate(acc))/v**((N+1)*k)
    hi=lo+base*k*F(a,v)**(N+1)/factorial(k-1)
    return lo,hi

def lower_log(t):
    z=(t-1)/(t+1)
    assert 0<=z<1
    return sum(2*z**j/j for j in range(1,80,2))

def result(d,c,theta):
    t=4*c**3-3*c
    u=16*c**5-20*c**3+5*c
    assert c>=t and c>=u and t<0 and 2<theta*d<=4 and 5<=d<=6
    L=2/theta*lower_log(d*theta-1)
    I={k:volume(d,k) for k in (2,3,4,5)}
    # The lower endpoint for R and the upper endpoints for Q and N5.
    H=c*L-4*((c-t)*I[4][1]+(c-u)*I[5][1])
    M=t*(1+I[4][0])+c*(I[2][1]+I[3][1])+u*I[5][int(u>=0)]
    return H,M,H-M

def fmt(x,up=False):
    sign=-1 if up else 1
    scale=10**7
    n=sign*((sign*scale*x)//1)
    return ('-' if n<0 else '')+f'{abs(n)//scale}.{abs(n)%scale:07d}'

if __name__ == "__main__":
    for d in [F(5),F(16,3),F(11,2),F(6)]:
        for c in [F(1,2),F(27,50),F(3,5)]:
            for theta in [F(1,2),F(4,7)]:
                H,M,K=result(d,c,theta)
                print(d,c,theta,'H >=',fmt(H),'M <=',fmt(M,True),'K >=',fmt(K))
                if (d,c,theta)==(F(16,3),F(27,50),F(4,7)):
                    assert K>F(112,100)
