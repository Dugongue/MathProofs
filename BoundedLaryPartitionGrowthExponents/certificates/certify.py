# Rigorous certificate: JSR{A_0..A_{l-1}} restricted to orbit of e1 equals rho(A_w)^{1/p}.
import numpy as np, sys, itertools
from fractions import Fraction as Fr
import sympy as sp
from mpmath import iv, mp
from scipy.optimize import linprog
from mats import mats
from poly import smp, prod, lyndon
iv.dps=120
X=sp.symbols('x')

class Field:
    def __init__(s,f,interval):
        P=sp.Poly(f,X); P=P.monic(); s.P=P; s.d=P.degree()
        s.c=[Fr(int(sp.fraction(c)[0]),int(sp.fraction(c)[1])) for c in P.all_coeffs()]  # leading 1
        s.I=interval  # (a,b) rationals isolating root
    def red(s,a):
        a=list(a)
        while len(a)>s.d:
            top=a.pop()  # coefficient of x^{len}
            if top:
                n=len(a)  # degree of top term = n
                # x^n = -sum c_i x^{n-d+...}
                for i in range(1,s.d+1):
                    a[n-i]-=top*s.c[i]
        a+= [Fr(0)]*(s.d-len(a)); return tuple(a)
    def mul(s,a,b):
        r=[Fr(0)]*(2*s.d-1)
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b):
                    if y: r[i+j]+=x*y
        return s.red(r)
    def add(s,a,b): return tuple(x+y for x,y in zip(a,b))
    def sub(s,a,b): return tuple(x-y for x,y in zip(a,b))
    def const(s,q): return tuple([Fr(q)]+[Fr(0)]*(s.d-1))
    def gen(s): return s.red([Fr(0),Fr(1)])
    def inv(s,a):
        g=sp.Poly(sum(sp.Rational(x.numerator,x.denominator)*X**i for i,x in enumerate(a)),X)
        h=sp.invert(g,s.P)
        cs=sp.Poly(h,X).all_coeffs()[::-1]
        return s.red([Fr(int(sp.fraction(c)[0]),int(sp.fraction(c)[1])) for c in cs])
    def iszero(s,a): return all(x==0 for x in a)
    def ival(s,a):
        r=iv.mpf([s.I[0].numerator,s.I[0].numerator])/s.I[0].denominator
        lo=iv.mpf(s.I[0].numerator)/s.I[0].denominator; hi=iv.mpf(s.I[1].numerator)/s.I[1].denominator
        x=iv.mpf([lo.a,hi.b]); acc=iv.mpf(0)
        for c in reversed(a): acc=acc*x+iv.mpf(c.numerator)/c.denominator
        return acc
    def sign(s,a):
        if s.iszero(a): return 0
        v=s.ival(a)
        if v.a>0: return 1
        if v.b<0: return -1
        raise Exception("sign undetermined; refine")

def minpoly_rho(Aw,p,rf):
    M=sp.Matrix(Aw.astype(int).tolist())
    cp=M.charpoly(X).as_expr().subs(X,X**p)
    best=None
    for fac,_ in sp.factor_list(cp)[1]:
        P=sp.Poly(fac,X)
        for (a,b),_ in P.intervals(eps=sp.Rational(1,10**90)):
            if a<=rf+1e-9 and b>=rf-1e-9 and b-a<1: best=(P.as_expr(),(Fr(int(sp.fraction(a)[0]),int(sp.fraction(a)[1])),Fr(int(sp.fraction(b)[0]),int(sp.fraction(b)[1]))))
    return best

import os
LPMODE=os.environ.get('LPMODE','scaled'); MAXV=int(os.environ.get('MAXV','600'))
def lpval(V,y):
    if LPMODE=='plain':
        Vm=np.array(V).T
        res=linprog(np.ones(len(V)),A_ub=-Vm,b_ub=-y,bounds=[(0,None)]*len(V),method='highs')
        return (res.fun,res.x) if res.status==0 else (np.inf,None)
    # min sum(lam) s.t. V lam >= y(1+1e-6), lam>=0 ; rows normalised so solver tolerances are relative
    Vm=np.array(V).T; sc=Vm.max(axis=1); sc[sc==0]=1
    Vn=Vm/sc[:,None]; yn=y*(1+1e-6)/sc
    res=linprog(np.ones(len(V)),A_ub=-Vn,b_ub=-yn,bounds=[(0,None)]*len(V),method='highs',
                options=dict(primal_feasibility_tolerance=1e-10,dual_feasibility_tolerance=1e-10))
    return (res.fun,res.x) if res.status==0 else (np.inf,None)

def float_run(l,k,L,maxv):
    A=[a.astype(float) for a in mats(l,k)]
    r,w=smp(A,l,L)
    At=[a/r for a in A]
    ws=[u for n in range(1,L+1) for u in lyndon(l,n) if max(abs(np.linalg.eigvals(prod(A,u))))**(1/n)>r*(1-1e-11)]
    V=[]; prov=[]
    for u in ws:
        P=prod(At,u); ev,EV=np.linalg.eig(P); i=np.argmax(abs(ev)); v=np.real(EV[:,i]); v=v/v[np.argmax(abs(v))]
        if v.min()< -1e-9: v=-v
        v[abs(v)<1e-13]=0
        if any(np.max(abs(v-x))<1e-9 for x in V): continue
        V.append(v); prov.append(('root',u))
        for e in u[:-1]: V.append(At[e]@V[-1]); prov.append((len(V)-2,e))
    checks=[]  # (j,e,kind,data)
    q=list(range(len(V)))
    while q:
        j=q.pop(0)
        for e in range(l):
            y=At[e]@V[j]
            d=[np.max(abs(y-x)) for x in V]; jm=int(np.argmin(d))
            if d[jm]<1e-12: checks.append((j,e,'eq',jm)); continue
            t,lam=lpval(V,y)
            if t<1-1e-7: checks.append((j,e,'lp',lam)); continue
            V.append(y); prov.append((j,e)); q.append(len(V)-1); checks.append((j,e,'eq',len(V)-1))
            if len(V)>maxv: return None
    return dict(A=mats(l,k),rho=r,w=w,ws=ws,V=V,prov=prov,checks=checks)

def exact(l,k,fr):
    A=fr['A']; w=fr['w']; p=len(w); W=len(A[0])
    Aw=np.eye(W,dtype=object)
    for e in w: Aw=A[e].dot(Aw)
    f,I=minpoly_rho(Aw,p,fr['rho'])
    K=Field(f,I); rho=K.gen(); rinv=K.inv(rho)
    def kernel_vec(u,vf):
        Au=np.eye(W,dtype=object)
        for e in u: Au=A[e].dot(Au)
        mu=K.const(1)
        for _ in range(len(u)): mu=K.mul(mu,rho)
        M=[[K.sub(K.const(int(Au[i][j])), mu if i==j else K.const(0)) for j in range(W)] for i in range(W)]
        piv=[];row=0
        for c in range(W):
            pr=next((r for r in range(row,W) if not K.iszero(M[r][c])),None)
            if pr is None: continue
            M[row],M[pr]=M[pr],M[row]; iv_=K.inv(M[row][c]); M[row]=[K.mul(iv_,x) for x in M[row]]
            for r in range(W):
                if r!=row and not K.iszero(M[r][c]):
                    fct=M[r][c]; M[r]=[K.sub(x,K.mul(fct,y)) for x,y in zip(M[r],M[row])]
            piv.append(c); row+=1
        free=[c for c in range(W) if c not in piv]
        assert len(free)==1, "eigenspace dim %d"%len(free)
        fc=free[0]; v=[K.const(0)]*W; v[fc]=K.const(1)
        for i,c in enumerate(piv): v[c]=K.sub(K.const(0),M[i][fc])
        j=int(np.argmax(abs(vf))); sc=K.inv(v[j]); v=[K.mul(sc,x) for x in v]
        vals=np.array([float(K.ival(x).mid) for x in v]); assert np.max(abs(vals-vf))<1e-6
        return v
    def apply(e,x):
        out=[]
        for i in range(W):
            acc=K.const(0)
            for j in range(W):
                a=int(A[e][i][j])
                if a and not K.iszero(x[j]): acc=K.add(acc,tuple(a*c for c in x[j]))
            out.append(K.mul(rinv,acc))
        return out
    V=[]
    for i,pv in enumerate(fr['prov']):
        if pv[0]=='root': V.append(kernel_vec(pv[1],fr['V'][i]))
        else: V.append(apply(pv[1],V[pv[0]]))
    for x in V: assert all(K.sign(c)>=0 for c in x), "negative vertex"
    n_eq=n_lp=0
    for (j,e,kind,data) in fr['checks']:
        y=apply(e,V[j])
        if kind=='eq':
            assert all(K.iszero(K.sub(a,b)) for a,b in zip(y,V[data])), ("eq fail",j,e,data)
            n_eq+=1
        else:
            lam=np.clip(data,0,None); t=float(sum(lam)); assert t<1, "lp sum"
            c=2/(1+t)
            lq={i:Fr(float(lam[i]*c)) for i in range(len(lam)) if lam[i]>0}
            assert sum(lq.values())<1
            for comp in range(W):
                rhs=K.const(0)
                for i,q in lq.items():
                    if not K.iszero(V[i][comp]): rhs=K.add(rhs,tuple(q*cc for cc in V[i][comp]))
                assert K.sign(K.sub(rhs,y[comp]))>=0, ("lp fail",j,e,comp)
            n_lp+=1
    assert any(K.sign(x[0])>0 for x in V), "no vertex with positive first coordinate"
    import json, os
    cert=dict(l=l,k=k,minpoly=[str(c) for c in sp.Poly(f,X).all_coeffs()],
              interval=[str(I[0]),str(I[1])],
              vertices=[(['root',''.join(map(str,pv[1])),[[str(c) for c in V[i][t]] for t in range(W)]] if pv[0]=='root' else [int(pv[0]),int(pv[1])]) for i,pv in enumerate(fr['prov'])],
              checks=[])
    for (j,e,kind,data) in fr['checks']:
        if kind=='eq': cert['checks'].append([int(j),int(e),'eq',int(data)])
        else:
            lam=np.clip(data,0,None); t=float(sum(lam)); c=2/(1+t)
            cert['checks'].append([int(j),int(e),'le',{str(i):str(Fr(float(lam[i]*c))) for i in range(len(lam)) if lam[i]>0}])
    os.makedirs('certs',exist_ok=True)
    json.dump(cert,open('certs/cert_l%d_k%d.json'%(l,k),'w'))
    return dict(minpoly=sp.factor(f),deg=K.d,smp=[''.join(map(str,u)) for u in fr['ws']],nverts=len(V),eqchecks=n_eq,lpchecks=n_lp)

def sum_K(K,l): return K.const(0)

if __name__=="__main__":
    l=int(sys.argv[1]); L=int(sys.argv[2])
    for k in map(int,sys.argv[3:]):
        fr=float_run(l,k,L,MAXV)
        if fr is None: print(l,k,"float run did not terminate"); continue
        try:
            res=exact(l,k,fr); print(l,k,"rho=%.12f"%fr['rho'],"w="+''.join(map(str,fr['w'])),res,flush=True)
        except Exception as ex: print(l,k,"EXACT FAIL",repr(ex),flush=True)
