"""Check the exact combinatorics and rational gain in notes/shared-edges.md."""
from fractions import Fraction as Q
from itertools import combinations

A = [0,2,6,8,12,18,20,26,30,32,36,42,48,50,56,62,68,72,78,
     86,90,96,98,102,110,116,120,128,132,138,140,146,152,156,158,162,168,176,182]
k = len(A)
assert k == 39 and A[-1] < 2*174
for p in range(2,k+1):
    if all(p % q for q in range(2,p)):
        assert len({x%p for x in A}) < p
edges = [(x,y) for x,y in combinations(A,2) if y-x>174]
m=len(edges)
adj=sum(bool(set(e)&set(f)) for e,f in combinations(edges,2))
assert (m,adj)==(4,4)
rho = Q(80*(k-3),12*(k+3)*(k+4)) / (1+Q(7,k+4))**4
r = rho * adj/m
t = Q(1,40)
gain = (2*t*r-(m-1)*t*t)/((1-t)*(1+(m-1)*t))
print('Bad pairs',edges,'adjacent pairs of edges',adj)
print('C/D >=',r)
print('Certified relative saving >=',gain)
assert gain > Q(1,1000)
