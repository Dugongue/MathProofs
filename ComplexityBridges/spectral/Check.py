"""Exact checks and the quartic-to-L1 construction. Python 3.10+, no external dependencies."""
from fractions import Fraction as Q
from itertools import product
from random import Random

def zeros(a, b):
    return [[0]*b for _ in range(a)]

def mul(u, v):
    cols = list(zip(*v))
    return [[sum(x*y for x,y in zip(r,c) if x and y) for c in cols] for r in u]

def err(a,b):
    assert len(a)==len(b) and all(len(i)==len(j) for i,j in zip(a,b))
    return sum(abs(x-y) for i,j in zip(a,b) for x,y in zip(i,j))

def boxed(n, coefficients, point=None):
    """Coefficients use zero-based four-tuples. None denotes a free slot.
    An optional rational point in the box returns a truthful pair of factors as well."""
    assert n>=1
    T=n+2*n*n
    p=1+n+n*n
    pair=lambda i,j: 1+n+i*n+j
    scale=32*(T+1)*max(1,sum(abs(Q(v)) for v in coefficients.values()))
    G=[zeros(p,p)]
    for (i,j,k,l),v in coefficients.items():
        assert all(0<=z<n for z in (i,j,k,l))
        G[0][pair(i,j)][pair(k,l)]+=Q(v)/scale
    for i in range(n):
        g=zeros(p,p)
        g[i+1][0]=1
        g[0][i+1]=-1
        G.append(g)
    for i,j in product(range(n),repeat=2):
        for first in (True,False):
            g=zeros(p,p)
            if first:
                g[pair(i,j)][0]=1
            else:
                g[0][pair(i,j)]=1
            g[i+1][j+1]=-1
            G.append(g)
    k=p+(T+1)*(2*p-1)
    U=zeros(2*p,k)
    V=zeros(k,1+T*p)
    C=zeros(len(U),len(V[0]))
    C[0][0]=1
    def factors(w):
        u=[r[:] for r in U]
        v=[r[:] for r in V]
        values=[1]+([None]*(p-1) if w is None else list(w)+[i*j for i,j in product(w,repeat=2)])
        u[0][:p]=values
        for i in range(p):
            u[1+i][i]=1
        for t,g in enumerate(G):
            s=p+t*(2*p-1)
            for i in range(p):
                u[1+i][s:s+p]=[-z for z in g[i]]
                v[i][t]=None if w is None else sum(x*y for x,y in zip(g[i],values))
                v[s+i][t]=values[i]
            for j in range(1,p):
                z=s+p+j-1
                u[p+j][s+j]=1
                u[p+j][z]=None if w is None else -values[j]
                v[z][t]=1
                if t:
                    c=T+1+(t-1)*(p-1)+j-1
                    v[2*p+j-1][c]=1
                    v[z][c]=-1
        return u,v
    u,v=factors(None)
    return u,v,C,scale,None if point is None else factors(point)

def anchor(U,V,C):
    a,k,b=len(U),len(V),len(C[0])
    K=10**6*(1+a+b+k)**10
    A=zeros(2*k+a,2*k+b)
    for i in range(2*k):
        A[i][i%k]=A[i][i%k+k]=K*K
        for j,z in enumerate(V[i%k]):
            A[i][2*k+j]=K*((-1 if i<k else 1) if z is None else z)
        for j,row in enumerate(U):
            z=row[i%k]
            A[2*k+j][i]=K*((-1 if i<k else 1) if z is None else z)
    for j,row in enumerate(C):
        A[2*k+j][2*k:]=row
    f=sum(z is None for m in (U,V) for row in m for z in row)
    return A,k,2*K*f+1,K

def reduce_quartic(n, coefficients):
    """Return the rational data matrix, rank threshold and strict L1 threshold."""
    U,V,C,_,_=boxed(n,coefficients)
    return anchor(U,V,C)[:3]

def lifted(u,v,K):
    k=len(v)
    j=[[K*int(i%k==h) for h in range(k)] for i in range(2*k)]
    return j+u,[list(r)+s for r,s in zip(zip(*j),v)]

def tests():
    rng=Random(276)
    count=0
    for n in (1,2):
        for case in range(5):
            co={t:rng.randint(-4,4) for t in product(range(n),repeat=4)}
            x=[Q(rng.randint(-4,4),4) for _ in range(n)]
            U,V,C,scale,(u,v)=boxed(n,co,x)
            p=sum(x[i]*x[j]*x[k]*x[l]*z for (i,j,k,l),z in co.items())
            for m,b in ((U,u),(V,v)):
                for r,s in zip(m,b):
                    assert all(abs(y)<=1 and (z is None or z==y) for z,y in zip(r,s))
            assert err(C,mul(u,v))==1-Q(p)/scale
            A,k,eps,K=anchor(U,V,C)
            a,b=lifted(u,v,K)
            assert err(A,mul(a,b))==eps-Q(p)/scale
            count+=1
    print(count,"quartic-to-matrix truth lifts checked through all pins and the full L1 target.")
    # Perturb a pivot and both factors, compute the forced fit, compare with clipping.
    for _ in range(200):
        a,b,k=2,3,2
        U=[[None,1],[0,None]]
        V=[[1,None,None],[None,0,1]]
        C=[[1,0,0],[0,0,0]]
        A,k,eps,K=anchor(U,V,C)
        u=[[Q(rng.randint(-20,20),10) for _ in range(k)] for _ in range(a)]
        v=[[Q(rng.randint(-20,20),10) for _ in range(b)] for _ in range(k)]
        left,right=lifted(u,v,K)
        for i in range(2*k):
            for j in range(k):
                left[i][j]+=Q(rng.randint(-5,5),K)
                right[j][i]+=Q(rng.randint(-5,5),K)
        B=mul(left,right)
        def clip(x,t):
            return t if t is not None else min(1,max(-1,x))
        Z=[[clip(Q(B[2*k+i][j])/K,U[i][j]) for j in range(k)] for i in range(a)]
        W=[[clip(Q(B[i][2*k+j])/K,V[i][j]) for j in range(b)] for i in range(k)]
        assert err(A,B)>=eps-1+err(C,mul(Z,W))
    print("200 pivot perturbations passed the clipping bound.")
    triples=list(product(range(-3,4),repeat=3))
    for u,v,w in triples:
        assert (u*u==v*w and v*v==u*w and w*w==u*v)==(u==v==w)
    print(len(triples),"scalar square-contraction triples checked.")
    for x in range(101):
        r=Q(x,100)
        assert 1-Q(27,4)*r*r*(1-r)==(1-Q(3,2)*r)**2*(1+3*r)
    print("Cubic transfer maximum checked on 101 squared lengths.")

if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    tests()
