import numpy as np, itertools, sys
from scipy.optimize import linprog
from mats import mats
def prod(A,w):
    P=np.eye(len(A[0]))
    for e in w: P=A[e]@P   # apply w[0] first
    return P
def lyndon(l,n):
    for w in itertools.product(range(l),repeat=n):
        if all(w<=w[i:]+w[:i] for i in range(1,n)) : yield w
def smp(A,l,L):
    best=(0,None)
    for n in range(1,L+1):
        for w in lyndon(l,n):
            r=max(abs(np.linalg.eigvals(prod(A,w))))**(1/n)
            if r>best[0]*(1+1e-12): best=(r,w)
    return best
def lpval(V,y):
    m=len(V); Vm=np.array(V).T
    # min sum lam s.t. Vm lam >= y, lam>=0
    res=linprog(np.ones(m),A_ub=-Vm,b_ub=-y,bounds=[(0,None)]*m,method='highs')
    return (res.fun,res.x) if res.status==0 else (np.inf,None)
def run(l,k,L=8,maxv=400,verbose=True):
    A=[a.astype(float) for a in mats(l,k)]
    r,w=smp(A,l,L)
    At=[a/r for a in A]
    P=prod(At,w); ev,EV=np.linalg.eig(P); i=np.argmax(abs(ev)); v=np.real(EV[:,i]); v=v/v[np.argmax(abs(v))]
    if v.min()< -1e-9: v=-v
    v[abs(v)<1e-13]=0
    cyc=[v]; 
    for e in w[:-1]: cyc.append(At[e]@cyc[-1])
    V=list(cyc); queue=list(range(len(V))); worst=0; nlp=0
    while queue:
        j=queue.pop(0)
        for e in range(l):
            y=At[e]@V[j]
            t,_=lpval(V,y); nlp+=1
            if t>1+1e-9:
                V.append(y); queue.append(len(V)-1)
                if len(V)>maxv: return dict(l=l,k=k,rho=r,w=w,ok=False,nv=len(V))
            elif t>1-1e-9: pass
            else: worst=max(worst,t)
    # final: count boundary cases
    return dict(l=l,k=k,rho=r,w=w,ok=True,nv=len(V),worst=worst)
if __name__=="__main__":
    l=int(sys.argv[1])
    for k in map(int,sys.argv[2:]): print(run(l,k))
