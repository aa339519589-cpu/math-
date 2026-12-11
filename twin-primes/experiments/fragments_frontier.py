"""Prefix optimization for a transfer region bounded by two radial lines.
An exact variational experiment. No assertion that all model pairs are known.
"""
import argparse
from math import isqrt
from fractions import Fraction as Q
from fragments import R,K,moments,masses


def mixed(n,I,D,S,small_from,outer_floor,ceiling):
    h=R/n
    X=Q(259,1000)
    O=Q(2758746934,10**10)
    aux=Q(49999,100000)
    last=X//h
    test=[0]*n
    pref=[0]
    for j in range(n+1):
        d=D[j-K+1] if j>=K-1 else 0
        pref.append(pref[-1]+d)
        if K-1<=j<=last:
            test[j]=S[j-K+1] if j*h>small_from else d
    assert pref[-1]==sum(D)
    # For test bin j, upper endpoint of the retained base supplemented by
    # all tails whose mixed product is still assumed known.
    spans=[]
    begin=K-1
    old=n
    for j in range(begin,last+1):
        y=min(n,max(outer_floor//h-j,min(O//h,ceiling//h-j)))
        assert y>=last and y<=old
        if y<old:
            spans.append((begin,j-1,old))
            begin=j
            old=y
    spans.append((begin,last,old))
    assert spans[0][2]==n
    blocks=[]
    base=sum(test[:spans[0][1]+1])
    prev=n
    for a,b,y in spans[1:]:
        s=sum(test[a:b+1])
        cost=(1-aux+X)*(pref[prev+1]-pref[y+1])/(aux-h*prev)
        prev=y
        blocks.append((s,cost))
        while len(blocks)>1:
            t,u=blocks[-2]
            v,w=blocks[-1]
            if u*v<=w*t:
                break
            blocks[-2:]=[(t+v,u+w)]
    dp=1
    unit=10**9
    scale=10**12
    total=base*scale
    for s,cost in blocks:
        dp=max(dp,min(unit,isqrt((unit**2*cost)//s))) if s else unit
        delta=Q(dp,unit)
        total+=(scale*(1-delta)*(s-cost/delta))//1
    ans=K*h*total/(scale*I)
    print('inner cap activation',small_from,'outer level',outer_floor,
          'inner level',ceiling,'blocks',len(blocks),'floor(10^12 score)',(ans*10**12)//1,flush=True)


def main(n):
    top=Q(13,100)
    low=Q(99429,10**6)
    print('N',n,'upper cutoff',top,'lower cutoff',low,flush=True)
    I,D,S=moments(n,masses(n,top),masses(n,low))
    for brk in [Q(23595,100000),Q(2408,10000),Q(259,1000)]:
        for t in [50000,52500,52840,53000,53100,53200,53300,53360]:
            mixed(n,I,D,S,brk,Q(t,100000),Q(5336,10000))


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--n',type=int,default=65536)
    main(ap.parse_args().n)
