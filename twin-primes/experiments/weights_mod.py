"""Run a separate NTT calculation and compare against the exact coefficient data."""
import json
import subprocess
import tempfile
from pathlib import Path
from weights_exact import energies

import sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 65536
p=998244353
data=json.loads(Path("certificates/weights_exact_trial.json").read_text())
text=str(N)+"\n"+"\n".join(" ".join(map(str,row)) for row in data["coefficients"])
with tempfile.TemporaryDirectory() as tmp:
    exe=Path(tmp)/"replay"
    subprocess.run(["g++","-std=c++17","-O3","experiments/weights_mod.cpp","-o",str(exe)],check=True)
    result=subprocess.run([str(exe)],input=text,text=True,stdout=subprocess.PIPE,check=True)
values=list(map(int,result.stdout.split()))
_,I,D=energies(N)
if len(values)!=N+1 or values[0]!=I%p:
    raise ValueError("ordinary norm mismatch or invalid length")
for i,v in enumerate(D):
    if values[i+1]!=v%p:
        raise ValueError(f"erasure mismatch at {i}")
print("N =",N,"prime =",p,"I mod prime =",values[0])
print("all",N,"unscaled erasure energies agree modulo the prime")
