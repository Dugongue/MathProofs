"""Finite-field controls for the reference probe. Python standard library."""
from itertools import product
q=3
I=(1,0,0,1)
O=(0,0,0,0)
def mm(A,B):
    a,b,c,d=A
    e,f,g,h=B
    return tuple(x%3 for x in (a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h))
def det(A):
    a,b,c,d=A
    return (a*d-b*c)%3
def inv(A):
    a,b,c,d=A
    return tuple(x*det(A)%3 for x in (d,-b,-c,a))
def add(A,B,a,b):
    return tuple((a*x+b*y)%3 for x,y in zip(A,B))
def pull(M,p):
    a,b,c,d=p
    return add(*M,a,c),add(*M,b,d)
def rows(cols,height):
    return [[v[i] for v in cols] for i in range(height)]
def reduce(A,n):
    R=[list(row) for row in A]
    piv=[]
    for j in range(n):
        i=len(piv)
        pos=next((r for r in range(i,len(R)) if R[r][j]%3),None)
        if pos is None:
            continue
        R[i],R[pos]=R[pos],R[i]
        R[i]=[v*pow(R[i][j]%3,-1,3)%3 for v in R[i]]
        for r in range(len(R)):
            if r!=i:
                t=R[r][j]
                R[r]=[(a-t*b)%3 for a,b in zip(R[r],R[i])]
        piv.append(j)
    return R,piv
def null(A,n):
    R,piv=reduce(A,n)
    out=[]
    for j in range(n):
        if j in piv: continue
        v=[0]*n
        v[j]=1
        for i,col in enumerate(piv):
            v[col]=-R[i][j]%3
        out.append(tuple(v))
    return out
def basis(n):
    return [tuple(int(i==j) for i in range(n)) for j in range(n)]
def equations(M,Z):
    cols=[]
    for ab in basis(8):
        a,b=ab[:4],ab[4:]
        cols.append(sum((add(mm(z,a),mm(b,m),1,-1) for m,z in zip(M,Z)),()))
    return rows(cols,8)
def pairing(a,b,pi):
    return pi(mm(b[:4],a[:4]))
def fiber(M,Z,pi):
    A=equations(M,Z)
    B=equations(Z,M)
    H=null(A,8); K=null(B,8)
    e=len(pi(O))
    direct=[sum((pairing(a,b,pi) for b in K),()) for a in H]
    rank=len(reduce(direct,len(K)*e)[1])
    # Actual augmented pencil. Each reverse equation is tensored with each
    # output component of the projection used on the endomorphism algebra.
    top=[]
    for j,b in enumerate(basis(8)):
        for t in range(e):
            top.append([pairing(a,b,pi)[t] for a in basis(8)] +
                       [B[l][j]*int(r==t) for l in range(8) for r in range(e)])
    aug=top+[row+[0]*(8*e) for row in A]
    assert rank==len(reduce(aug,8+8*e)[1])-(8-len(H))-e*(8-len(K))
    return H,K,rank
def canonical_span(vecs):
    r,p=reduce(vecs,8)
    return r[:len(p)]
GL=[v for v in product(range(3),repeat=4) if det(v)]
cases=[
    ("permuted summands",((1,0,0,0),(0,0,0,1)),lambda a:(a[0],a[3]),2),
    ("repeated summand",(I,O),lambda a:a,4),
    ("nonsplit residue",(I,(0,2,1,0)),lambda a:(a[0],a[2]),2),
    ("nonzero radical",(I,(0,1,0,0)),lambda a:(a[0],),1),
]
f=(0,2,1,1); g=(1,1,0,1); h=(1,0,1,2)
for name,M,pi,norm in cases:
    B=tuple(mm(mm(h,m),inv(g)) for m in pull(M,inv(f)))
    orbit={tuple(mm(mm(j,m),inv(i)) for m in M) for i,j in product(GL,repeat=2)}
    successes=0
    for p in GL:
        Z=pull(M,p)
        H,K,r=fiber(M,Z,pi)
        assert (r==norm)==(Z in orbit)
        successes+=int(r==norm)
        Hp,Kp,rp=fiber(M,pull(B,mm(f,p)),pi)
        lifted=[mm(g,v[:4])+mm(h,v[4:]) for v in H]
        pulled=[mm(v[:4],inv(g))+mm(v[4:],inv(h)) for v in K]
        assert canonical_span(lifted)==canonical_span(Hp)
        assert canonical_span(pulled)==canonical_span(Kp)
        assert r==rp
        assert all(pairing(a,b,pi)==pairing(aa,bb,pi)
                   for a,aa in zip(H,lifted) for b,bb in zip(K,pulled))
    assert 0<successes<len(GL)
    print(name,":",successes,"of",len(GL),"ordered relabelings lift; all transported fibers agree")
