"""Search only. The independent exact verifier needs the saved JSON, not NumPy."""
import json
from weights_layers import Radial, layers
from pathlib import Path

e=Radial(n=2048,k=37,degree=3,shape=.82,R=.284,mode='free',constant=0,slope=178)
layers(e,.533,.259,16,8)
x,_=e.solve(.259,theta=.533,start=.274,
            layers=(e.last["edges"],e.last["fractions"]),quiet=True)
import numpy as np
weights = np.einsum('anij,anj->ani',e.whiten,x.reshape(e.transformed_shape))[0]
weights *= e.factor[:,None]
ticks=np.arange(1025)/1024
idx=np.flatnonzero(weights[:,0] != 0)
V=np.array([np.interp(ticks,e.r[idx]/e.R,col[idx],left=0) for col in weights.T]).T
V=np.rint(V/np.max(np.abs(V))*10.**13).astype(np.int64)
payload={"prices":[round(float(x)*1000000) for x in e.last['fractions']],
         "coefficients":V.tolist()}
Path("certificates/weights_exact_trial.json").write_text(json.dumps(payload,indent=1)+"\n")
