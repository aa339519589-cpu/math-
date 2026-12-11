"""Layered extension. The full transfer assumed in this model is hypothetical."""
import argparse
import json
import numpy as np
from weights_radial import Radial


def fit(s,u):
    # Isotonic minimization of sum_j s[j]*d[j] + u[j]/d[j], 0<d[1]<=...<=1.
    blocks=[]
    for a,b in zip(s,u):
        blocks.append((a,b,1))
        while len(blocks)>1:
            A,B,L=blocks[-2]
            C,D,M=blocks[-1]
            if B*C <= A*D:
                break
            blocks[-2:]=[(A+C,B+D,L+M)]
    return np.clip(np.concatenate([np.full(m,np.sqrt(max(0,b)/max(a,1.e-20)))
                                   for a,b,m in blocks]), .005, .995)


def layers(e,theta=.53365,X=.254,count=12,iterations=6):
    edges=np.linspace(theta-e.R,X,count+1)
    if not (theta > 2*X and (len(e.caps)==1 or edges[0] > .2408)):
        raise ValueError("require theta > 2X and active cap masks on the first layer only")
    def clip(c):
        return np.clip(.5 + (c-e.y)/e.h,0,1)
    S = np.diff(np.stack([clip(c) for c in edges]), axis=0)
    U = -np.diff(np.stack([clip(theta-c) for c in edges]), axis=0)
    U *= ((.50001+X)/(.49999-theta+edges[:-1]))[:,None]
    slopes = np.linspace(.04,.45,count)
    x=None
    for j in range(iterations):
        x,dens=e.solve(X,x,theta=theta,start=theta-X,layers=(edges,slopes),
                       quiet=j<iterations-1)
        slopes=fit(S@dens[0],U@dens.sum(axis=0))
    return e.last


if __name__ == '__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--n',type=int,default=1024)
    ap.add_argument('--R',type=float,nargs='+',default=[.284])
    ap.add_argument('--theta',type=float,nargs='+',default=[.53365])
    ap.add_argument('--X',type=float,default=.254)
    ap.add_argument('--mode',default='free',choices=['free','caps'])
    ap.add_argument('--count',type=int,default=12)
    ap.add_argument('--iterations',type=int,default=6)
    a=ap.parse_args()
    print(json.dumps(vars(a)),flush=True)
    for r in a.R:
        e=Radial(n=a.n,mode=a.mode,degree=6,shape=.18,R=r,k=37)
        for theta in a.theta:
            layers(e,theta,a.X,a.count,a.iterations)
