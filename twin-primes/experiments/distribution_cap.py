"""Integer certificate for the coordinate cap at the unchanged fine level."""
from fine import F, R, N, fine, energies

for cut in map(F, ["0.2165", "0.21", "0.205", "0.195", "0.19"]):
    keep = int(cut*N/R)
    print("cap", cut, "bins", keep, "endpoint", R*keep/N, flush=True)
    _, I, D = energies(N, keep)
    q = fine(I, D, N, F("0.53167"), F("0.2593"), False)
    assert (q>1) == (cut >= F(".205"))
