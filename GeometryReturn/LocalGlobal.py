"""Build the tensor from LocalGlobal.md. Python 3 standard library only."""
from itertools import product
from pathlib import Path
from runpy import run_path
from fractions import Fraction as Q
import sys

# 0 is the pivot, 1 the unit, 2 through 7 are x,y,z,a,b,c.
ordinary=range(1,8)
slack=range(8,19)
B=[{(i,1):1,(1,i):-1} for i in range(2,8)]
B.extend([{(i,i):1,(i+3,1):-1} for i in range(2,5)])
B.append({(5,2):3,(6,3):4,(7,4):5})
B.append({(3,4):1,(3,1):-1,(4,1):-1,(1,1):1})

def outer(x,y):
    return {(i,j):a*b for i,a in x.items() for j,b in y.items() if a*b}

def check(M,mod=0):
    def get(i,j):
        return M.get((i,j),0)
    t=get(0,0)
    errors=[get(0,1)-t,get(1,0)-t]
    for s,form in zip(slack,B):
        errors.extend([get(s,0),get(0,s),get(s,s)+sum(v*get(*ij) for ij,v in form.items())])
    assert all((e%mod if mod else e)==0 for e in errors)

edges=[pair for i in range(2,8) for pair in [(i,0),(0,i)]]
extras=[(i,j) for i,j in product(range(1,19),repeat=2) if max(i,j)>=8 and i!=j]
slices=[{pair:1} for pair in edges+extras]
core=list(product(ordinary,repeat=2))
for i,j in core:
    x={s:1 for s in slack}
    x[i]=1
    y={s:-form.get((i,j),0) for s,form in zip(slack,B)}
    y[j]=1
    slices.append(outer(x,y))
slices.append({(0,0):1,(0,1):1,(1,0):1})
pivots=edges+extras+core+[(0,0)]
assert len(slices)==len(set(pivots))==326
for k,M in enumerate(slices):
    check(M)
    assert M[pivots[k]]==1
    assert not any(ij in M for ij in pivots[k+1:])
    if k<325:
        i,j=pivots[k]
        assert M==outer({h:M.get((h,j),0) for h in range(19)},
                        {h:M.get((i,h),0) for h in range(19)})
print("Split flattening and all 325 outer products verified.")
if "--write" in sys.argv:
    with Path("SelmerTensor.csv").open("w",encoding="ascii") as f:
        print("row,column,slice,value",file=f)
        for k,M in enumerate(slices):
            for (i,j),v in sorted(M.items()):
                print(i,j,k,v,sep=",",file=f)


def verify_field(a,b,c):
    # t^3 = sum r_i t^i in the field defined by the unrotated cut.
    r=[Q(-v,3*c**3-5*a**3) for v in (4*c**3-5*b**3,-15*a*b*b,-15*a*a*b)]
    def mul(x,y):
        u=[Q(0)]*5
        for i,j in product(range(3),repeat=2):
            u[i+j]+=x[i]*y[j]
        for k in (4,3):
            for j in range(3):
                u[k-3+j]+=u[k]*r[j]
        return tuple(u[:3])
    one=(1,0,0)
    xyz=[(0,1,0),one,(Q(-b,c),Q(-a,c),0)]
    v=[one,one]+xyz+[mul(t,t) for t in xyz]
    for form in B:
        terms=[(w,mul(v[i],v[j])) for (i,j),w in form.items()]
        assert all(sum(w*val[h] for w,val in terms)==0 for h in range(3))
    # Extend v by 11 zero slacks. The outer product has t=1.
    assert mul(v[0],v[0])==one

rows=run_path(str(Path(__file__).resolve().parent/"Selmer"/"verify.py"))["rows"]
for a,b,c,*_ in rows:
    verify_field(a,b,c)
print("Verified normalized rank-one replacements in all seven cubic fields.")

for m in [2,4,8,16,32,3,9,27,81,5,25,125,7,49,11,121,13,17,19,23,29,31]:
    xyz=next((x,y,z) for y,z in [(1,z) for z in range(m)]+[(y,1) for y in range(m)]
             for x in range(m) if (3*x**3+4*y**3+5*z**3)%m==0)
    v=dict(enumerate([1,1,*xyz]+[t*t for t in xyz]))
    check(outer(v,v),m)
print("Verified modular replacements at 22 prime powers.")
