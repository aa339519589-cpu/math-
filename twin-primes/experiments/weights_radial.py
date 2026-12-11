"""Exploratory radial-bin Galerkin calculation. No number-theoretic certificate.
Usage: OPENBLAS_NUM_THREADS=1 python experiments/weights_radial.py --n 1024
"""
import argparse, json, math
from collections import Counter
from functools import cache

import numpy as np
from scipy.fft import rfft, irfft
from scipy.sparse.linalg import LinearOperator, eigsh


def parts(weight, low=2):
    if not weight:
        yield ()
    for e in range(low, weight + 1):
        for p in parts(weight - e, e):
            yield (e,) + p


@cache
def grouped(sig):
    """Enumerate equal-coordinate collisions in a product of power sums."""
    if not sig:
        return {(): 1}
    d = Counter()
    for p, mult in grouped(sig[1:]).items():
        d[tuple(sorted(p + sig[:1]))] += mult
        for i, y in enumerate(p):
            d[tuple(sorted(p[:i] + p[i+1:] + (sig[0]+y,)))] += mult
    return d


def gram(k, sigs, law):
    n = law.shape[-1]
    @cache
    def conv(d, p):
        if p:
            return np.convolve(conv(d-1, p[:-1]), law[p[-1]])[:n]
        if d == 0:
            return np.eye(1, n)[0]
        return np.convolve(conv(d-1, ()), law[0])[:n]
    @cache
    def moment(sig):
        return sum(mult * float(math.perm(k, len(p))) * conv(k,p)
                   for p,mult in grouped(sig).items())
    out = np.array([[moment(tuple(sorted(s+t))) for s in sigs] for t in sigs])
    conv.cache_clear()
    moment.cache_clear()
    return out.transpose(2,0,1)


def dickman(max_u, resolution=4096):
    """Midpoint integration of rho'(u) = -rho(u-1)/u."""
    n = math.ceil(resolution * max(1, max_u))
    a = np.arange(n+1)/resolution
    rho = np.ones_like(a)
    for j in range(resolution,n):
        rho[j+1] = max(0, rho[j] - (rho[j-resolution]+rho[j+1-resolution])/(2*j+1))
    return a,rho


def whitening(G, tol, enabled):
    """Discard low-energy bins, then tiny eigenmodes after unit diagonal scaling."""
    mask = enabled & (G[:,0,0] > np.max(G[:,0,0]) * 1.e-9)
    scale = np.sqrt(np.maximum(1e-100, G.diagonal(axis1=1,axis2=2)))
    A = np.where(mask[:,None,None], G/scale[:,:,None]/scale[:,None,:], 0.)
    eig,U = np.linalg.eigh(A)
    retain = eig > tol * np.maximum(eig[:,-1:],1)
    factor = retain / np.sqrt(np.maximum(eig,1.e-20))
    return U*factor[:,None,:]/scale[:,:,None]


class Radial:
    def __init__(self,n=1024,k=37,degree=6,shape=.12,tol=1.e-8,
                 mode="free",R=.2758746934,constant=.10636,slope=177.25):
        self.n,self.k,self.R = n,k,R
        sigs = [p for i in range(degree+1) for p in parts(i)]
        self.sigs = sigs
        caps = [R] if mode=="free" else [.099429, .12455, .13067, .13794, .1728]
        outer = [R] if mode=="free" else [R,R,R,.26414,.24747]
        self.caps = caps
        z,w = np.polynomial.legendre.leggauss(6)
        t = (np.arange(n)[:,None] + (1+z)*.5)/n
        g = constant/(1+t/100)+(1-constant)/(1+slope*t)
        v = t/(shape+t) if shape else t
        h = R/n
        Z = np.sum(g*g @ w)*h/2
        self.Z = Z
        m = np.sum((g*g * ((1+z)*.5)) @ w)/np.sum(g*g @ w)
        self.r = (np.arange(n)+k*m)*h
        self.y = self.r-h*m
        self.h = h
        def powers(density):
            return np.stack([(density * v**j) @ w * (h/(2*Z))
                             for j in range(2*degree+1)])
        damp = 12.
        # The n-fold radial law is exponentially tilted before convolution.
        tilt = np.exp(-damp * (np.arange(n)+m)/n)
        self.dual, self.whiten, self.kernel = [],[],[]
        a,rho = dickman(R/min(caps))
        prev_G,prev_H = 0,0
        for c,cut in zip(caps,outer):
            mu = np.interp(R*t/c, a,rho)
            law = powers(mu * g*g)*tilt
            G,H = gram(k,sigs,law), gram(k-1,sigs,law)
            self.whiten.append(whitening(G-prev_G,tol,self.r<cut))
            self.dual.append(H-prev_H)
            prev_G,prev_H = G,H
            kernel = powers(mu*g)[:degree+1,:] * np.sqrt(tilt)
            self.kernel.append(rfft(kernel,n=2*n,axis=-1))
        self.whiten,self.dual,self.kernel = map(np.stack,(self.whiten,self.dual,self.kernel))
        self.factor = np.exp(-.5*damp*self.r/R)
        self.split=[]
        for i,s in enumerate(sigs):
            choices = Counter(tuple(x for j,x in enumerate(s) if mask>>j&1)
                              for mask in range(1<<len(s)))
            for sub,mult in choices.items():
                self.split.append((i,sigs.index(sub),sum(s)-sum(sub),mult))
        self.size = len(caps)*n*len(sigs)
        self.transformed_shape = (len(caps),n,len(sigs))

    def erase(self,x):
        f = np.einsum('anij,anj->ain',self.whiten,x.reshape(self.transformed_shape))
        f[:-1] -= f[1:]
        F = rfft(f,n=2*self.n)
        B = np.zeros_like(F)
        for i,j,e,mul in self.split:
            B[:,j] += mul * np.conj(self.kernel[:,e]) * F[:,i]
        return irfft(B[::-1].cumsum(axis=0)[::-1])[:,:,:self.n]

    def adj(self,y):
        Y = rfft(y.cumsum(axis=0),n=2*self.n)
        F = np.zeros_like(Y)
        for i,j,e,mul in self.split:
            F[:,i] += mul * self.kernel[:,e] * Y[:,j]
        f = irfft(F)[:,:,:self.n]
        f[1:] -= f[:-1]
        return np.einsum('anij,ain->anj',self.whiten,f).ravel()

    def solve(self,X,x0=None,price=0.,start=.265,theta=None,delta=None,snapshot=None,
              layers=None,quiet=False):
        cap_cuts = [X] if len(self.caps)==1 else [X,.2408,.23595,.23595,.23595]
        def clip(c):
            return np.clip(.5+(c-self.y)/self.h,0,1)
        alpha = np.array([clip(c) for c in cap_cuts])
        if layers is not None:
            edges, fractions = layers
            if theta is None or not (np.min(np.diff(edges)) > 0
                                      and np.min(np.diff(fractions),initial=0) >= 0
                                      and 0 < min(fractions) <= max(fractions) < 1):
                raise ValueError("layers should have increasing edges and monotone prices")
            for l,r,d in zip(edges[:-1],edges[1:],fractions):
                alpha -= d*np.array([clip(min(c,r))-clip(min(c,l)) for c in cap_cuts])
                cost = (1-d)/d*(.50001+max(cap_cuts))/(.49999-theta+l)
                alpha -= cost*(clip(theta-l)-clip(theta-r))
        elif theta is not None:
            if not (0 < delta < 1):
                raise ValueError('specify 0 < delta < 1')
            # Compression of the positive prime and complementary Gram matrices
            # to an inner unit test and the unknown tail (notes/weights.md).
            price = (1-delta)/delta*(.50001+max(cap_cuts))/(.49999-self.R)
            alpha -= delta*np.maximum(0.,alpha-clip(theta-self.R))
        alpha -= price*(1-clip(start))
        def evaluate(x):
            b = self.erase(x)
            c = self.k*self.Z*np.einsum('anij,ajn->ain',self.dual,b)
            return b,c
        def mv(x):
            b,c = evaluate(x)
            return self.adj(c*alpha[:,None])
        if x0 is None:
            x0 = np.random.default_rng(1).standard_normal(self.size)
        lam,U = eigsh(LinearOperator((self.size,self.size),matvec=mv,dtype=float),
                      k=1,which="LA",tol=1e-9,v0=x0,ncv=15)
        x = U[:,0]
        b,c=evaluate(x)
        dens=(b*c).sum(axis=1)
        values = dict(X=X,R=self.R,score=float(lam[0]),price=price,theta=theta,delta=delta,
                      rayleigh=float((dens*alpha).sum()),
                      tail_start=start,tail=float((dens*(1-clip(start))).sum()),
                      mass=float(dens.sum()))
        if abs(values["score"] - values["rayleigh"]) > 1e-5:
            values["warning"] = "unstable Krylov estimate, do not use this result"
        if snapshot:
            coeff = np.einsum('anij,anj->ani',self.whiten,x.reshape(self.transformed_shape))
            coeff *= self.factor[None,:,None]
            np.savez_compressed(snapshot, coefficients=coeff, erasure_energy=dens,
                                alpha=alpha, radii=self.r, retained=self.y, caps=self.caps,
                                signatures=json.dumps(self.sigs))
        if layers is not None:
            values.update(edges=list(edges),fractions=list(fractions))
        self.last = values
        if not quiet:
            print(json.dumps(values),flush=True)
        return x,dens


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument("--n",type=int,default=1024)
    ap.add_argument("--k",type=int,default=37)
    ap.add_argument("--degree",type=int,default=6)
    ap.add_argument("--shape",type=float,default=.12)
    ap.add_argument("--tol",type=float,default=1e-8)
    ap.add_argument("--mode",choices=["free","caps"],default="free")
    ap.add_argument("--R",type=float,default=.2758746934)
    ap.add_argument("--X",type=float,nargs="+",default=[.249125,.252526,.259,.26248])
    ap.add_argument("--price",type=float,default=0.)
    ap.add_argument("--start",type=float,default=.265)
    ap.add_argument("--theta",type=float)
    ap.add_argument("--delta",type=float,nargs="+",default=[None])
    ap.add_argument("--snapshot",help="write a trial coefficient array for a single parameter point")
    args = vars(ap.parse_args())
    print(json.dumps(args),flush=True)
    xs,price,start,theta,deltas = [args.pop(name) for name in ("X","price","start","theta","delta")]
    snapshot = args.pop("snapshot")
    if snapshot and len(xs)*len(deltas)>1:
        ap.error("snapshot requires a single X and delta")
    engine = Radial(**args)
    x = None
    for X in xs:
        for delta in deltas:
            x,d = engine.solve(X,x,price,start,theta,delta,snapshot)
