"""Rational tests of fourth-moment masking. Run with assertions enabled."""
from fractions import Fraction as F
from itertools import permutations, combinations, product
from collections import defaultdict

if not __debug__:
    raise RuntimeError("Enable assertions")

E = [tuple(int(i == j) for i in range(3)) for j in range(3)]
Z = (0, 0, 0)
def add(a,b):
    return tuple(x+y for x,y in zip(a,b))

def neg(a):
    return tuple(-x for x in a)

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def check(discrete):
    def diff(a,b,c,d):
        if discrete:
            return F(a==b==c==d,3)-F(a==b and c==d and a!=c,6)
        m = F(int(a==b and c==d)+int(a==c and b==d)+int(a==d and b==c),15)
        return (3*m-F(a==b and c==d,3))/2
    def expected(t):
        if sum(i>=3 for i in t)!=2:
            return 0
        args = [i for i in t if i<3]+[i-3 for i in t if i>=3]
        return diff(*args)
    result=defaultdict(F)
    terms=[]
    def put(w,a,b,c,d):
        if not w:
            return
        for x,y in ((a,b),(c,d)):
            assert dot(x,y)==0
            if discrete:
                assert all(x[i]*y[j]+x[j]*y[i]==0 for i,j in combinations(range(3),2))
        x,y=a+c,b+d
        terms.append(w*dot(x,x)*dot(y,y))
        lists=[[(i,v) for i,v in enumerate(z) if v] for z in [x,y,x,y]]
        for (i,v),(j,u),(k,s),(l,t) in product(*lists):
            result[i,j,k,l]+=w*v*u*s*t
    # Local symmetric matrices and coordinates dual to diagonal differences
    # and symmetric off-diagonal units, respectively.
    bases={}
    for i in range(2):
        p=add(E[i],E[2])
        m=add(E[i],neg(E[2]))
        bases[i,i]=[(F(1,2),p,m),(F(1,2),m,p)]
    if not discrete:
        for i,j in combinations(range(3),2):
            bases[i,j]=[(1,E[i],E[j]),(1,E[j],E[i])]
    for ij,kl in product(bases,repeat=2):
        coeff=diff(*ij,*kl)
        for (u,a,b),(v,c,d) in product(bases[ij],bases[kl]):
            for sign1,sign2 in product((1,-1),repeat=2):
                put(coeff*u*v*sign2/4,a,b,
                    c if sign1==1 else neg(c),d if sign1==sign2 else neg(d))
    basis={(i,i):[(1,E[i])] for i in range(3)}
    for i,j in combinations(range(3),2):
        basis[i,j]=[(1,add(E[i],E[j])),(-1,E[i]),(-1,E[j])]
    for ij,kl in product(basis,repeat=2):
        coeff=diff(*ij,*kl)
        for (u,a),(v,d) in product(basis[ij],basis[kl]):
            put(coeff*u*v,a,Z,Z,d)
            put(coeff*u*v,Z,d,a,Z)
    for t in product(range(6),repeat=4):
        assert result[t]==expected(t),(t,result[t],expected(t))
    assert sum(terms)==0
    print("Discrete" if discrete else "Continuous",
          "all 1296 entries agree, terms",len(terms),"positive trace",sum(x for x in terms if x>0))
check(True)
check(False)
tiles=[E[0],add(E[0],neg(E[1])),E[2],add(E[1],neg(E[2])),(1,1,1)]
for a,b,c in combinations(tiles,3):
    assert sum(a[i]*(b[(i+1)%3]*c[(i+2)%3]-b[(i+2)%3]*c[(i+1)%3]) for i in range(3))
p=(1,2,3,0,4)
for i,j in combinations(range(5),2):
    assert dot(tiles[i],tiles[j])*dot(tiles[p[i]],tiles[p[j]])==0
print("Tiles triples and pair orthogonalities passed.")
for k in range(1,21):
    d=F(1,k+1)
    for h in range(21):
        r=F(k,k+2)*h/20
        x2=(1+r-(1-r)*d)/(4*(1+r))
        y2=(1-r-(1+r)*d)/(4*(1-r))
        z2=d/(1-r*r)
        assert min(x2,y2,z2)>=0
        w=2*(1+r)*x2+2*(1-r)*y2
        assert w+z2*(1-r*r)==1 and w-z2*(1-r*r)==F(k-1,k+1)
        assert x2*(1+r)**2-y2*(1-r)**2==r
print("420 terminal guard tests passed.")


# Clifford matrices on computational basis states, most significant bit first.
def apply(j,x):
    shift=4-j
    return x^(1<<shift),(-1)**((x>>shift).bit_count())

for x,j in product(range(32),range(5)):
    y,s=apply(j,x)
    assert apply(j,y)==(x,-s)
    for k in range(5):
        if j==k:
            continue
        z,t=apply(k,x)
        a,p=apply(k,y)
        b,q=apply(j,z)
        assert a==b and s*p==-t*q
print("All Clifford squares and anticommutators passed.")

for x in product(range(-2,3),repeat=3):
    for i,j in combinations(range(3),2):
        f=F(x[i]+x[j],2)
        u=(f,f,f,f,x[3-i-j])
        assert dot(u,u)-dot(x,x)==2*x[i]*x[j]

def orbit(x,y):
    for pi in permutations(range(3)):
        for t in product((-1,1),repeat=5):
            yield (1,)+tuple(v[pi[i]]*t[i]*t[3+j] for j,v in enumerate((x,y)) for i in range(3))

for x,y in [(E[0],E[1]), ((F(3,5),F(4,5),0),(F(4,5),F(-3,5),0))]:
    data=list(orbit(x,y))
    for i,j in product(range(7),repeat=2):
        assert sum(v[i]*v[j] for v in data)==(len(data)//(3 if i else 1) if i==j else 0)
    for v in data:
        w=tuple((3*a+4*b) for a,b in zip(v[1:4],v[4:7]))
        assert dot(w,w)==25
print("375 norm tests and 384 exact signed-permutation orbit samples passed.")
