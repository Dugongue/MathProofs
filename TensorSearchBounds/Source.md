# Two executable additions to the Universal Engine

These five Python files use Python 3.11 or later, NumPy and the existing tensor_count module. The registered interface uses tensor_engine and its base EngineArithmetic modules. To extract the five sources, save this document as Source.md in a fresh directory, run the following Python snippet there and make the dependencies available on the module path. Exclusive creation protects existing files.

~~~python
from pathlib import Path
import re
s = Path("Source.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 5
for name, body in files:
    with Path(name).open("xb") as output:
        output.write(body.encode("utf8"))
~~~

## Reflected bracket example

~~~python
from test_bracket import standard, flat
import tensor_auto
A = standard(3,5)
B = A.copy()
B[0] = (-A[0]) % 5
P = dict(kind="tensor_auto", p=5, shape=[8,8,8], A=flat(A), B=flat(B))
engine = tensor_auto.register()
r = engine.solve(P)
assert engine.verify(P,r)
profile = r["evidence"]["test"]
assert profile["total"] == 11904000 and profile["count"] == 0
print(profile["fibers"])
~~~

For a small problem.json use the following data.

~~~json
{"kind":"tensor_auto","p":3,"shape":[1,2,2],"A":[1,0,0,1],"B":[1,0,0,2]}
~~~

~~~text
python -B tensor_auto.py solve problem.json > answer.json
python -B tensor_auto.py verify problem.json answer.json
python -B test_bracket.py
python -B test_ring.py
python -B test_auto.py
~~~

## Scope

Each tensor is a flat array of residues modulo a prime p. With shape [a,b,c] the entry at (i times b plus j) times c plus k is the coefficient of output k on input basis vectors i and j. All indices start at zero. Use positive dimensions. The equation is $hA(x,y)=B(fx,gy)$. The optional target lists the three nonzero determinants in f,g,h order and defaults to [1,1,1].

* The tensor_auto task computes the exact number for the target, a Boolean for its positivity, the ordinary total and the positive rows [det f,det g,det h,count]. It reduces to supports, centroid blocks, the bracket test, local algebra recognition, repeated matrix factors and finally ordered slice search. The last step can be exponential. The certificate records top-level choices. Verification replays the computation.
* The bracket task tests the conjunction of membership of both tensors in the specified split bracket orbit and existence of a comparison with the target triple. When both belong, it also gives the full table, frames and a target witness if one exists. A negative membership result says nothing about isomorphism between two tensors outside the orbit. Use tensor_auto for the general question.
* The specialized bracket format has equal dimensions $n^2-1$ with $n\ge3$, p odd and p not dividing n. There are conservative dimension guards on the accelerated code to keep modular computations in signed 64-bit range. Beyond the outer guard tensor_auto delegates directly to the exact Python-integer prefix solver. The mathematical polynomial results use unrestricted bit arithmetic. Memory or time exhaustion is inconclusive.
* The included tests use rebasings, small exhaustive comparisons, group-order formulas, deformations, norm equations and deliberately incorrect results. They do not constitute a formal verification.


## bracket.py

~~~python
"""Hidden traceless matrix brackets over small prime fields. NumPy, Python 3.11+."""
from math import isqrt,prod
from itertools import combinations,product
from collections import Counter
import numpy as np
import tensor_count as tc

def eye(d):
    return np.eye(d,dtype=np.int64)

def rows(M,p):
    A=M.copy()%p
    i=0
    piv=[]
    for j in range(A.shape[1]):
        cand=np.flatnonzero(A[i:,j])
        if not len(cand):continue
        k=i+cand[0]
        A[[i,k]]=A[[k,i]]
        A[i]=A[i]*pow(int(A[i,j]),-1,p)%p
        nz=np.flatnonzero(A[:,j])
        nz=nz[nz!=i]
        A[nz]=(A[nz]-A[nz,j,None]*A[i])%p
        piv.append(j);i+=1
        if i==len(A):break
    return A[:i],piv

def kernel(M,p):
    R,piv=rows(M,p)
    free=sorted(set(range(M.shape[1]))-set(piv))
    X=eye(M.shape[1])[:,free]
    X[piv]=-R[:,free]%p
    return X

def leftinv(X,p):
    d=X.shape[1]
    R,j=rows(np.column_stack((X,eye(len(X)))),p)
    if j[:d]!=list(range(d)):raise ValueError('dependent columns')
    return R[:d,d:]

def power(x,r,p):
    a=eye(len(x))
    while r:
        if r&1:a=a @ x%p
        x=x @ x%p;r//=2
    return a

def lin(c,B,p):
    return np.tensordot(c,B,axes=(-1,0))%p

def span(B,p):
    R,j=rows(B.reshape(len(B),-1),p)
    return R.reshape((-1,)+B.shape[1:])

def commutant(A,p,C):
    # Matrices in span C commuting with A.
    for x in A:
        k=kernel((C @ x-x @ C).reshape(len(C),-1).T,p)
        C=lin(k.T,C,p)
    return C

def restrict(W,C,p):
    return lin(kernel(W.reshape(len(C),-1).T,p).T,C,p)

def align(A,p):
    # A[i] is a linear map with output index first.
    d=len(A); C=eye(d*d).reshape(-1,d,d)
    for i,x in enumerate(A):
        E=x @ C
        C=restrict(E[:,:,i],C,p)
        if not len(C):return
        E=x @ C
        W=E[:,:,:i]+(A[:i] @ C[:,:,i].T).transpose(2,1,0)
        if i:C=restrict(W,C,p)
        if not len(C):return
    if len(C)!=1:return
    leftinv(C[0],p)
    return A @ C[0]%p,C[0]

def jacobi(B,p):
    d=len(B);C=eye(d*d).reshape(-1,d,d)
    for i,j,k in combinations(range(d),3):
        W=sum((B[a] @ C) @ B[b,:,c] for a,b,c in ((i,j,k),(j,k,i),(k,i,j)))
        C=restrict(W,C,p)
        if not len(C):return
        if len(C)==1:
            L=C[0] @ B%p
            leftinv(C[0],p)
            for a,b in combinations(range(d),2):
                if ((L[a] @ L[b]-L[b] @ L[a]-lin(L[a,:,b],L,p))%p).any():return
            return L,C[0]

def symmetric(L,p):
    # A cyclic adjoint module. Parameterize the entire table from J(e_0,-).
    d=len(L)
    X=[eye(d)[0]];D=[eye(d*d).reshape(-1,d,d)]
    for v,M in zip(X,D):
        for a in L:
            w=a @ v%p
            if len(rows(np.array(X+[w]),p)[0])==len(X):continue
            X.append(w);D.append((a @ M-M @ a)%p)
            if len(X)==d:break
        if len(X)==d:break
    if len(X)<d:return
    C=lin(leftinv(np.array(X),p),np.array(D),p).transpose(1,0,2,3)
    for i in range(d):
        C=restrict(C[:,i]-C[:,:,:,i].transpose(0,2,1),C,p)
        if not len(C):return
    for a in L:
        W=a @ C-C @ a-np.einsum('ij,rikl->rjkl',a,C)
        C=restrict(W,C,p)
        if not len(C):return
    if len(C)==1:return C[0]

def product_table(L,p,n):
    J=symmetric(L,p)
    if J is None:return
    d=len(L)
    M=np.zeros((d+1,d+1,d+1),dtype=np.int64)
    M[0]=eye(d+1);M[:,:,0]=eye(d+1)
    M[1:,0,1:]=np.einsum('ijk,lkj->il',L,L)*pow(2*n*n,-1,p)%p
    for t in range(1,p):
        M[1:,1:,1:]=(L+t*J)*pow(2,-1,p)%p
        if all(not ((x @ M-lin(x.T,M,p))%p).any() for x in M):
            return M

def norm_preimage(E,target,p):
    # E is a basis for a field of matrices of degree m over F_p.
    # Split a small cyclic group algebra by the field trace.
    m=len(E);N=len(E[0]);I=eye(N)
    if target==1:return I
    q=p**m
    s=1;r=q-1
    for l in range(2,p):
        if (p-1)%l==0:
            while not r%l:s*=l;r//=l
    # In E[z]/(z^s-1) find a one-dimensional joint eigenspace over E.
    # Coefficients in the representation on s copies of the original module.
    z=np.roll(eye(s),1,axis=0)
    Z=np.kron(z,I)
    def primitive():
        V=eye(s*N)
        for l in range(2,p):
            if s%l==0 and all(l%k for k in range(2,isqrt(l)+1)):
                V=span(((power(Z,s//l,p)-eye(s*N)) @ V%p).T,p).T
        for a in E:
            if V.shape[1]==N:break
            T=np.zeros_like(Z);h=a.copy()
            for j in range(m):
                T=(T+np.kron(power(z,pow(p,j,s),p),h))%p
                h=power(h,p,p)
            for b in range(p):
                W=kernel((T @ V-b*V)%p,p)
                if W.shape[1]:
                    V=V @ W%p;break
        return V
    U=primitive()
    a=(Z @ U%p)[:N] @ leftinv(U[:N],p)%p
    c=power(a,(q-1)//(p-1),p)
    for j in range(p-1):
        if np.array_equal(power(c,j,p),target*I):return power(a,j,p)
    raise ValueError('norm failure')

def split_space(C,p):
    """Return a proper nonzero kernel stable under the commuting action."""
    N=len(C[0]);I=eye(N);m=isqrt(len(C))
    if m*m!=len(C) or m<2:raise ValueError('bad multiplicity')
    E=I[None]
    while len(E)<m:
        D=commutant(E,p,C)
        x=next(a for a in D if len(span(np.concatenate((E,[a])),p))>len(E))
        H=E
        while True:
            K=span(np.concatenate((H,H @ x%p)),p)
            if len(K)==len(H):break
            H=K
        F=np.array([power(a,p,p) for a in H])
        for P in (F,F-H):
            for y in restrict(P,H,p):
                for b in range(p):
                    V=kernel(y-b*I,p)
                    if 0<V.shape[1]<N:return V
        E=H
        if len(E)>m:raise ValueError('field too large')
    D=C
    for a in E:
        D=restrict(D @ a-power(a,p,p) @ D,D,p)
    t=D[0];c=power(t,m,p)
    if not np.array_equal(c,c[0,0]*I):raise ValueError('bad twist')
    u=norm_preimage(E,pow(int(c[0,0]),-1,p),p) @ t%p
    return kernel(u-I,p)

def split(M,n,p,check_trace=True):
    # Restrict the left regular module, retaining the full right commutant.
    N=n*n;W=eye(N);C=M.transpose(2,1,0)
    while W.shape[1]>n:
        V=split_space(C,p)
        if V.shape[1]<n or V.shape[1]>=W.shape[1]:raise ValueError('bad submodule')
        D=leftinv(V,p)
        # Restriction of maps preserving V.
        C=restrict(C @ V%p-V @ (D @ (C @ V%p)%p),C,p)
        C=span(D @ (C @ V%p)%p,p)
        W=W @ V%p
    if W.shape[1]!=n:raise ValueError('bad dimension')
    B=leftinv(W,p) @ (M @ W%p)%p
    if len(span(B,p))!=N or not np.array_equal(B[0],eye(n)):return
    for x,y in zip(M,B):
        if ((y @ B-lin(x.T,B,p))%p).any():return
    if not check_trace or not (np.trace(B[1:],axis1=1,axis2=2)%p).any():
        return B


def extract(data,n,p):
    d=n*n-1
    A=np.array(data,dtype=np.int64).reshape((d,d,d)).transpose(0,2,1)
    try:
        B,C=align(A,p)
        L,F=jacobi(B,p)
        M=product_table(L,p,n)
        if M is None:return
        Z=split(M,n,p)
        if Z is None:return
        T=Z[1:].reshape((d,d+1))[:,:d].T
        maps=(T,T @ leftinv(C,p)%p,T @ F%p)
        for i in range(d):
            a=Z[1+i]
            if ((a @ Z[1:]-Z[1:] @ a-lin(L[i].T,Z[1:],p))%p).any():return
        return maps
    except (TypeError,ValueError,IndexError,StopIteration):return

def flat(x):
    return x.ravel().tolist()

def recognize(P):
    if type(P)!=dict or P.get('kind')!='bracket':raise ValueError('need bracket problem')
    Q=dict(P,kind='tensor_count')
    if set(Q)-{'kind','shape','p','A','B','target'}:raise ValueError('invalid options')
    p,dims,target,method,i=tc.parse(Q)
    d=dims[0];n=isqrt(d+1)
    # Signed 64-bit products are reduced at intermediate steps.
    if dims!=[d]*3 or n*n!=d+1 or n<3 or n%p==0 or p==2 or n**6*p**6>=2**60:
        raise ValueError('outside supported dimensions')
    return n,p,d,target

def recognizes(P):
    try:recognize(P);return True
    except (ValueError,KeyError,TypeError):return False

def bounds(P):
    n,p,d,target=recognize(P)
    return dict(law='traceless matrix bracket recognition and comparison',degree=n)

def solve(P):
    n,p,d,target=recognize(P)
    X=extract(P['A'],n,p);Y=extract(P['B'],n,p)
    if X is None or Y is None:
        return dict(answer=False,recognized=[X is not None,Y is not None],fibers=[])
    invY=[leftinv(y,p) for y in Y]
    C=Counter();witness=None
    # Coordinates of a traceless matrix omit its last diagonal entry.
    J=eye(d+1)[:,:d].copy()
    J[-1,::n+1]=-1
    tau=-J.reshape(n,n,d).transpose(1,0,2).reshape(d+1,d)[:d]%p
    for U in (eye(d),tau):
        base=[z @ (U @ x%p)%p for x,z in zip(X,invY)]
        b=[tc.det(flat(x),p) for x in base]
        for s,t in product(range(1,p),repeat=2):
            scalars=(s,t,s*t%p)
            dets=tuple(pow(a,d,p)*v%p for a,v in zip(scalars,b))
            C[dets]+=tc.gl(n,p)//(p-1)
            if dets==target:witness=[flat(a*x%p) for x,a in zip(base,scalars)]
    return dict(answer=witness is not None,recognized=[True,True],
                total=sum(C.values()),count=C[target],witness=witness,
                frames=[[flat(x) for x in maps] for maps in [X,Y]],
                fibers=[list(k)+[v] for k,v in sorted(C.items())])

def verify(P,R):
    import json
    try:return json.dumps(solve(P),sort_keys=True)==json.dumps(R,sort_keys=True,allow_nan=False)
    except (KeyError,TypeError,ValueError,IndexError,ArithmeticError):return False

def register():
    from tensor_engine import engine
    import sys
    if engine.MODULES.setdefault('bracket',sys.modules[__name__]) is not sys.modules[__name__]:
        raise ValueError('existing bracket module')
    return engine

if __name__=='__main__':raise SystemExit(register().main())
~~~

## tensor_auto.py

~~~python
"""Exact tensor counts with automatic decomposition and recognition."""
from math import factorial
from collections import Counter
import json
import numpy as np
import bracket as b
from bracket import tc

def project(A,i,X,p):
    return np.moveaxis(b.lin(X,np.moveaxis(A,i,0),p),0,i)

def flatten(A,i):
    return np.moveaxis(A,i,0).reshape(A.shape[i],-1)

def reduce_tensor(A,bases,p):
    for i,U in enumerate(bases):A=project(A,i,b.leftinv(U,p),p)
    return A

def centroid(B,p):
    d=len(B)
    C=b.eye(d*d).reshape(-1,d,d)
    for i in (1,2):
        N=b.kernel(flatten(B,i),p)
        for s in np.moveaxis(B,i,0):
            W=(C @ s%p).reshape(len(C),-1) @ N%p
            C=b.restrict(W,C,p)
            if len(C)==1:return C
    return C

def split(A,p):
    order=sorted(range(3),key=lambda i:A.shape[i])
    B=A.transpose(order)
    C=centroid(B,p)
    if len(C)==1:return [[b.eye(t)] for t in A.shape]
    E=b.restrict(np.array([b.power(c,p,p)-c for c in C]),C,p)
    P=[[b.eye(k) for k in B.shape]]
    for x in E:
        Z=[x]+[flatten(project(B,0,x,p),i) @ b.leftinv(flatten(B,i).T,p).T%p for i in (1,2)]
        R=[]
        for block in P:
            for a in range(p):
                U=[v @ b.kernel((z @ v-a*v)%p,p)%p for z,v in zip(Z,block)]
                if U[0].shape[1]:R.append(U)
        P=R
        if len(P)==len(E):break
    if len(P)!=len(E):raise ValueError('centroid split failed')
    return [[t[order.index(i)] for t in P] for i in range(3)]

def decompose(A,p):
    S=[b.rows(flatten(A,i).T,p)[0].T for i in range(3)]
    r=[u.shape[1] for u in S]
    if not all(r):return [],r,(1,1,1)
    T=reduce_tensor(A,S,p)
    P=split(T,p)
    blocks=[]
    Q=[np.hstack(row) for row in P]
    volumes=tuple(tc.det(b.flat(u @ v%p),p) if u.shape[0]==u.shape[1] else 1
                  for u,v in zip(S,Q))
    T=reduce_tensor(T,Q,p)
    index=[0,0,0]
    for block in zip(*P):
        end=[a+v.shape[1] for a,v in zip(index,block)]
        blocks.append(T[tuple(map(slice,index,end))].copy())
        index=end
    return blocks,r,volumes

def ring(T,p):
    # T is concise and has a single centroid block.
    d=len(T)
    if d<2 or T.shape!=(d,d,d):return
    C=centroid(T,p)
    if len(C)!=d:return
    q=1
    while q<d:q*=p
    J=b.restrict(np.array([b.power(x,q,p) for x in C]),C,p)
    if len(J)!=d-1:return
    square=b.span((J[:,None] @ J%p).reshape(-1,d,d),p)
    base=list(square);generators=[]
    for x in J:
        if len(b.span(np.array(base+[x]),p))>len(base):
            generators.append(x);base.append(x)
    e=len(generators)
    if not e:return
    s=d if e==1 else p
    while s**e<d:s*=p
    if s**e!=d or any(b.power(x,s,p).any() for x in generators):return
    W=[b.eye(d)]
    for x in generators:
        U=[b.power(x,r,p) for r in range(s)]
        W=[w @ u%p for w in W for u in U]
    if len(b.span(np.array(W),p))!=d:return
    frames=[]
    for i in range(3):
        if i==0:H=np.array(W)
        else:
            R=b.leftinv(flatten(T,i).T,p)
            H=np.array([flatten(project(T,0,w,p),i) @ R.T%p for w in W])
        # A cyclic vector in the dual module is detected by the last monomial.
        j=int(np.flatnonzero(H[-1].any(axis=1))[0])
        U=H[:,j,:].T
        if not tc.det(b.flat(U),p):return
        frames.append(U)
    V=T
    for i,u in enumerate(frames):V=project(V,i,u.T,p)
    z=b.leftinv(V[:,:,0].T,p)[:,-1]
    F=sum(int(a)*w for a,w in zip(z,W))%p
    frames[0]=F.T @ frames[0]%p
    dets=[tc.det(b.flat(x),p) for x in frames]
    if not all(dets):return
    return e,s,(dets[0],dets[1],pow(dets[2],-1,p))

def ring_counts(X,Y,p):
    a=ring(X,p)
    if a is None:return
    y=ring(Y,p)
    if y is None or a[:2]!=y[:2]:return Counter()
    e,s,v=a;d=len(X);out=Counter()
    z=tuple(h*pow(g,-1,p)%p for h,g in zip(y[2],v))
    mult=p**(2*(d-1)+e*(d-e-1))*tc.gl(e,p)//(p-1)
    for i,j,r in b.product(range(1,p),repeat=3):
        t=pow(r,d*(s-1)//2,p)
        out[tc.mul(z,tuple(pow(c,d,p)*t%p for c in (i,j,i*j)),p)]+=mult
    return out


def contract(T,p,i,j):
    # Solve X acting on axis i = Y acting on axis j, with Y opposite.
    if T.shape[i]>T.shape[j]:i,j=j,i
    n=T.shape[i]
    C=b.eye(n*n).reshape(-1,n,n)
    L=T.transpose(i,j,3-i-j)
    N=b.kernel(flatten(L,1),p)
    for s in np.moveaxis(L,1,0):
        C=b.restrict((C @ s%p).reshape(len(C),-1) @ N%p,C,p)
        if len(C)==1:return
    m=b.isqrt(len(C))
    if m<2 or m*m!=len(C) or n%m or T.shape[j]%m:return
    # Express the multiplication table in a basis beginning with the identity.
    R=C.reshape(len(C),-1)
    U=b.leftinv(R.T,p)
    h=np.flatnonzero(U @ b.eye(n).ravel()%p)[0]
    C[[0,h]]=C[[h,0]]
    C[0]=b.eye(n)
    U=b.leftinv(C.reshape(len(C),-1).T,p)
    M=np.array([U @ (x @ C%p).reshape(len(C),-1).T%p for x in C])
    try:
        Z=b.split(M,m,p,False)
        if Z is None:return
    except (ValueError,TypeError,IndexError,StopIteration):return
    H=b.lin(b.leftinv(Z.reshape(len(C),-1),p),C,p)
    R=b.leftinv(flatten(T,j).T,p)
    K=np.array([flatten(project(T,i,x,p),j) @ R.T%p for x in H])
    P=[b.eye(t) for t in T.shape]
    A=b.rows(H[0].T,p)[0].T
    B=b.rows(K[0].T,p)[0].T
    P[i]=np.hstack([H[u*m] @ A%p for u in range(m)])
    P[j]=np.hstack([K[u] @ B%p for u in range(m)])
    V=tuple(tc.det(b.flat(x),p) for x in P)
    if not all(V):return
    W=reduce_tensor(T,P,p)
    def piece(a,c):
        k=[slice(None)]*3
        for pos,t in ((i,a),(j,c)):
            l=T.shape[pos]//m;k[pos]=slice(t*l,(t+1)*l)
        return W[tuple(k)]
    S=piece(0,0)
    for a in range(m):
        for c in range(m):
            if (piece(a,c)!=(S if a==c else 0)).any():return
    return m,S.copy(),V

def absorb(C,i,j,m,X,V,W,p):
    out=Counter()
    for k,mult in C.items():
        for u in range(1,p):
            y=list(k)
            for a,z in ((i,u),(j,pow(u,-1,p))):
                x=pow(k[a],-1,p) if a<2 else k[a]
                t=pow(x,m,p)*pow(z,X.shape[a],p)*W[a]*pow(V[a],-1,p)%p
                y[a]=pow(t,-1,p) if a<2 else t
            out[tuple(y)]+=mult*tc.gl(m,p)//(p-1)
    if any(n%(p-1) for n in out.values()):raise ValueError('factor multiplicity')
    return Counter({k:n//(p-1) for k,n in out.items()})


def pairs(X,Y,p):
    if X.shape!=Y.shape:return Counter(),'shape'
    P=dict(kind='bracket',p=p,shape=list(X.shape),A=b.flat(X),B=b.flat(Y))
    if b.recognizes(P):
        r=b.solve(P)
        if any(r['recognized']):
            return Counter({tuple(x[:3]):x[3] for x in r['fibers']}),'bracket'
    U=ring_counts(X,Y,p)
    if U is not None:return U,'ring'
    for i,j in ((0,1),(0,2),(1,2)):
        if min(X.shape[i],X.shape[j])<2:continue
        left=contract(X,p,i,j)
        if left is None:continue
        right=contract(Y,p,i,j)
        if right is None or left[0]!=right[0]:return Counter(),'matrix'
        m,A,V=left;_,B,W=right
        C,_=pairs(A,B,p)
        return absorb(C,i,j,m,A,V,W,p),'matrix'
    r=tc.solve(dict(P,kind='tensor_count'))
    return Counter({tuple(x[:3]):x[3] for x in r['fibers']}),'prefix'

def combine(C,D,p):
    W=Counter()
    for x,m in C.items():
        for y,n in D.items():W[tc.mul(x,y,p)]+=m*n
    return W

def compare(A,B,dims,p,stats):
    X,r,a=decompose(A,p);Y,s,c=decompose(B,p)
    stats['blocks']=[[list(v.shape) for v in Z] for Z in (X,Y)]
    if r!=s or len(X)!=len(Y):return Counter()
    C=Counter({(1,1,1):1})
    I=list(range(len(X)));J=I.copy();perm={}; cache={}
    def check(i,j):
        if (i,j) not in cache:
            D,k=pairs(X[i],Y[j],p)
            stats['calls'][k]+=1
            cache[i,j]=D
        return cache[i,j]
    while I:
        i=I[0]
        T=[j for j in J if check(i,j)]
        if not T:return Counter()
        S=[h for h in I if check(h,T[0])]
        if len(S)!=len(T):return Counter()
        for h,j in zip(S,T):
            I.remove(h);J.remove(j);perm[h]=j
            C=combine(C,check(h,j),p)
        if len(S)>1:
            n=factorial(len(S))//2
            W=Counter({(1,1,1):n})
            W[tuple(pow(-1,d,p) for d in X[i].shape)]+=n
            C=combine(C,W,p)
    offset=[]
    for i in range(3):
        exp=sum(X[u].shape[i]*X[v].shape[i] for u in perm for v in perm if u<v and perm[u]>perm[v])
        z=c[i]*pow(a[i],-1,p)*pow(-1,exp,p)%p
        offset.append(pow(z,-1,p) if i<2 else z)
    C=combine(C,{tuple(offset):1},p)
    for i,(u,v) in enumerate(zip(dims,r)):
        if u>v:
            n=p**(v*(u-v))*tc.gl(u-v,p)//(p-1)
            C=combine(C,{tuple(j if k==i else 1 for k in range(3)):n for j in range(1,p)},p)
    return C

def parse(P):
    if type(P)!=dict or P.get('kind')!='tensor_auto' or set(P)-{'p','shape','A','B','target','kind'}:
        raise ValueError('bad tensor_auto input')
    return tc.parse(dict(P,kind='tensor_count'))[:3]

def recognizes(P):
    try:parse(P);return True
    except (KeyError,TypeError,ValueError):return False

def bounds(P):
    p,dims,target=parse(P)
    return dict(law='support, centroid, bracket, truncated rings, matrix factors, ordered slices',shape=dims)

def solve(P):
    p,dims,target=parse(P)
    if max(dims)**6*p**6>=2**60:
        return tc.solve(dict(P,kind='tensor_count'))
    A,B=[np.array(P[k],dtype=np.int64).reshape(dims) for k in ('A','B')]
    stats=dict(calls=dict(shape=0,bracket=0,matrix=0,ring=0,prefix=0))
    C=compare(A,B,dims,p,stats)
    return dict(answer=bool(C[target]),total=sum(C.values()),count=C[target],
                fibers=[list(k)+[v] for k,v in sorted(C.items())],certificate=stats)

def verify(P,R):
    try:return json.dumps(solve(P),sort_keys=True)==json.dumps(R,sort_keys=True,allow_nan=False)
    except (KeyError,TypeError,ValueError,IndexError,ArithmeticError):return False

def register():
    import sys
    e=b.register()
    if e.MODULES.setdefault('tensor_auto',sys.modules[__name__]) is not sys.modules[__name__]:
        raise ValueError('existing tensor_auto module')
    return e

if __name__=='__main__':raise SystemExit(register().main())
~~~

## test_bracket.py

~~~python
from bracket import *
from random import Random
rng=Random(974)
def rand(d,p):
    while True:
        x=np.array([rng.randrange(p) for i in range(d*d)],dtype=np.int64).reshape(d,d)
        if tc.det(flat(x),p):return x

def standard(n,p):
    d=n*n-1
    Z=eye(n*n)[:d]
    Z[::n+1,d]=-1
    Z=Z.reshape(d,n,n)
    return (Z[:,None] @ Z-Z @ Z[:,None]).reshape(d,d,d+1)[:,:,:d]%p

def act(A,maps,p):
    x,y,z=maps
    a=lin(leftinv(x,p).T,A,p)
    return (z @ a.transpose(0,2,1)%p @ leftinv(y,p)%p).transpose(0,2,1)

def demo(n,p):
    d=n*n-1;A=standard(n,p)
    maps=[rand(d,p) for i in range(3)]
    B=act(A,maps,p)
    P=dict(kind='bracket',p=p,shape=[d]*3,A=flat(A),B=flat(B),target=[tc.det(flat(m),p) for m in maps])
    return P,A,B

if __name__=='__main__':
    for n,p in ((3,5),(4,3),(3,7)):
        P,A,B=demo(n,p)
        x=solve(P)
        print(n,p,x['recognized'],x.get('total'),flush=True)
        assert x['answer']
        d=n*n-1
        W=[np.array(w).reshape(d,d) for w in x['witness']]
        assert np.array_equal(act(A,W,p),B)
        assert [tc.det(flat(w),p) for w in W]==P['target']
        assert x['total']==2*(p-1)*tc.gl(n,p)
~~~

## test_auto.py

~~~python
from test_bracket import *
import tensor_auto as ta
from copy import deepcopy
from check_raw import brute
from math import factorial

def direct(A,B):
    a,b,c=A.shape
    M=np.zeros(tuple(i+j for i,j in zip(A.shape,B.shape)),dtype=np.int64)
    M[:a,:b,:c]=A
    M[a:,b:,c:]=B
    return M

def problem(A,B,p):
    return dict(kind='tensor_auto',p=p,shape=list(A.shape),A=flat(A),B=flat(B))

def check():
    engine=ta.register()
    cases=0
    for p,dims,k in [(3,(2,2,2),4),(2,(2,2,2),18),(2,(1,2,3),12),(5,(2,1,1),10)]:
        for i in range(k):
            def sample():return np.array([rng.randrange(p) for j in range(prod(dims))],dtype=np.int64).reshape(dims)
            A=sample() if i else np.zeros(dims,dtype=np.int64)
            B=act(A,[rand(d,p) for d in dims],p) if i%3!=1 else sample()
            P=problem(A,B,p)
            r=ta.solve(P)
            assert r['fibers']==brute(P),(P,r)
            cases+=1
    print('Direct enumeration',cases,flush=True)
    for p in (2,3,5):
        for dims in ((3,2,3),(3,3,3),(4,3,2)):
            for i in range(3):
                A=np.zeros(dims,dtype=np.int64)
                for j in range(min(dims)):A[j,j,j]=1
                if i==1:A[0,1,0]=1
                if i==2:A[0,0,1]=A[1,1,0]=1
                B=act(A,[rand(d,p) for d in dims],p)
                P=problem(A,B,p)
                r=ta.solve(P)
                if p>=3 and i!=2 and min(dims)==3:
                    assert r['total']==factorial(3)*(p-1)**6
                else:assert r['fibers']==tc.solve(dict(P,kind='tensor_count'))['fibers']
    print('Block comparisons passed',flush=True)
    for p in (2,3,5):
        for i in range(3):
            X=np.moveaxis(eye(2).reshape(1,2,2),0,i)
            Y=act(X,[rand(d,p) for d in X.shape],p)
            P=problem(X,Y,p)
            r=ta.solve(P)
            assert r['certificate']['calls']['matrix']==1
            assert r['fibers']==tc.solve(dict(P,kind='tensor_count'))['fibers']
        # Tensor of multiplying two square matrices in independently hidden bases.
        n=2
        E=eye(n*n).reshape(-1,n,n)
        X=(E[:,None] @ E).reshape((n*n,)*3)
        G=[rand(n*n,p) for i in range(3)]
        P=problem(X,act(X,G,p),p)
        r=ta.solve(P)
        assert r['certificate']['calls']['matrix']==1
        ref=Counter()
        offset=tuple(tc.det(flat(g),p) for g in G)
        for a,c,h in product(range(1,p),repeat=3):
            v=tuple(pow(u,n,p)*pow(t,-n,p)%p for u,t in ((a,c),(c,h),(a,h)))
            ref[tc.mul(v,offset,p)]+=(tc.gl(n,p)//(p-1))**3
        assert r['fibers']==[list(k)+[ref[k]//(p-1)] for k in sorted(ref)],r
    print('Matrix factors passed',flush=True)
    for n,p in [(3,5),(4,3),(3,7),(3,11)]:
        P,A,B=demo(n,p)
        d=len(A)
        s=solve(P)
        ref=Counter()
        sign=pow(-1,n*(n+1)//2-1,p)
        for a,h,u in product(range(1,p),range(1,p),(1,sign)):
            t=tc.mul(P['target'],tuple(pow(x,d,p)*u%p for x in (a,h,a*h)),p)
            ref[t]+=tc.gl(n,p)//(p-1)
        assert s['fibers']==[list(k)+[ref[k]] for k in sorted(ref)]
        if n==3 and p==5:
            Q=dict(P,kind='tensor_auto')
            y=engine.solve(Q)
            assert engine.verify(Q,y) and y['evidence']['test']['fibers']==s['fibers']
            bad=deepcopy(y);bad['evidence']['test']['count']+=1
            assert not engine.verify(Q,bad)
            X=direct(A,np.ones((1,1,1),dtype=np.int64))
            Y=act(X,[rand(d+1,p) for _ in range(3)],p)
            z=ta.solve(problem(X,Y,p))
            assert z['total']==s['total']*(p-1)**2
            print('Mixed total',z['total'],z['certificate'],flush=True)
        P['B'][0]=(P['B'][0]+1)%p
        assert solve(P)['recognized']==[True,False]
    for p,h in [(3,2),(5,2),(7,3)]:
        x=np.array([[0,h],[1,0]],dtype=np.int64)
        E=np.array([eye(2),x])
        for a in range(1,p):
            w=norm_preimage(E,a,p)
            assert np.array_equal(power(w,p+1,p),a*eye(2))
    print('Profiles, deformations, norm and verification passed.')

if __name__=='__main__':check()
~~~

## test_ring.py

~~~python
from test_auto import *

def make(e,s):
    d=s**e
    X=np.zeros((d,d,d),dtype=np.int64)
    rows=list(product(range(s),repeat=e))
    for i,a in enumerate(rows):
        for j,h in enumerate(rows):
            if all(x+y<s for x,y in zip(a,h)):X[i,j,i+j]=1
    return X

def test():
    for e,s,p in [(1,2,3),(1,3,5),(1,4,3),(1,8,5),(2,2,2),(2,3,3),(3,2,2)]:
        X=make(e,s);d=len(X)
        g=[rand(d,p) for i in range(3)]
        Y=act(X,g,p)
        P=problem(X,Y,p);r=ta.solve(P)
        assert r['certificate']['calls']['ring']==1
        th=Counter()
        offset=tuple(tc.det(flat(x),p) for x in g)
        for a,c,h in product(range(1,p),repeat=3):
            t=pow(h,sum(u[0] for u in product(range(s),repeat=e)),p)
            v=tuple(pow(x,d,p)*t%p for x in (a,c,a*c))
            th[tc.mul(v,offset,p)]+=p**(2*d-2+e*(d-e-1))*(tc.gl(e,p)//(p-1))
        assert r['fibers']==[list(k)+[th[k]] for k in sorted(th)]
        if d==2:assert r['fibers']==brute(P)
        print(e,s,p,r['total'],flush=True)
if __name__=='__main__':test()
~~~
