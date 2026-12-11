"""Use the small fragment cap on only the long inner tests."""
import argparse
from fragments import Q,R,K,moments,masses,fine

def inner(n):
    h=R/n
    top=Q(13,100)
    low=Q(99429,10**6)
    print("N",n,"outer cap",int(top/h)*h,"inner cap",int(low/h)*h,flush=True)
    I,D,S=moments(n,masses(n,top),masses(n,low))
    for break_pt in [Q(23595,10**5),Q(2408,10**4),Q(249,1000)]:
        print("breakpoint",break_pt,flush=True)
        # Signal is changed only through the largest trial inner endpoint.
        # No tail used here begins until above .5325-.2608 > .2608.
        bound=Q(2608,10000)
        mixed=[a if break_pt < (r+K-1)*h <= bound else b
               for r,(a,b) in enumerate(zip(S,D))]
        print("floor(10^12 removed test energy before layer discounts)",
              (10**12*K*h*sum(b-a for a,b in zip(mixed,D)))//I)
        for th,x in [(53250,2590),(53300,2590),(53360,2590),(53365,2590),(53360,2608)]:
            t=Q(th,10**5)
            assert t-bound > bound
            fine(I,mixed,n,t,Q(x,10000),False)


if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--n",type=int,default=65536)
    inner(ap.parse_args().n)
