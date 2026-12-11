"""Run from the repository root with OPENBLAS_NUM_THREADS=1."""
from weights_radial import Radial
import json

for n in [1024, 1536, 2048]:
    for R in [.2758746934, .278]:
        conf = dict(n=n, degree=6, k=37, shape=.18, R=R, mode="caps")
        e = Radial(**conf)
        print(json.dumps(conf))
        x = None
        for X in [.259, .26, .261, .26248]:
            opts = {} if R < .277 else dict(theta=.525, delta=.025)
            if X == .259 and R == .278 and n == 2048:
                opts["snapshot"] = "certificates/weights_trial.npz"
            x, _ = e.solve(X, x, start=.2758746934, **opts)
