"""Exact smooth-modulus conditional transfer and below-threshold attempts."""
from fine import R, fine, energies, F

def run(n, cutoff, cases):
    keep = int(cutoff*n/R)
    assert R*keep/n <= cutoff
    _,I,D = energies(n,keep)
    print("coordinate cap",cutoff,"bins kept",keep,flush=True)
    for th,X,above in cases:
        q=fine(I,D,n,F(th,100000),F(X,10000),above)
        assert (q>1)==above

if __name__=='__main__':
    run(65536,F(15,100),[(53250,2600,False),(53300,2603,True),
                         (53350,2607,True),(53365,2608,True)])
    run(131072,F(14,100),[(53167,2593,False),(53365,2608,False),(53400,2611,True)])
