"""Exact minor certificates for the three- and five-qubit faces."""
from itertools import product
from random import Random
p=10009
assert all(p%d for d in range(2,101))

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))%p

def cross(a,b):
    return [(a[i-2]*b[i-1]-a[i-1]*b[i-2])%p for i in range(3)]

def tensor(xs):
    t=[1]
    for x in xs:
        t=[i*j%p for i in t for j in x]
    return t

def sample(n,rng):
    while True:
        xs=[]
        s=1
        v=[0]*3
        for j in range(n-2):
            a,b=rng.randrange(p),rng.randrange(p)
            d=(1+a*a+b*b)%p
            if not d:
                break
            x=[i*pow(d,-1,p)%p for i in [2*a,2*b,1-a*a-b*b]]
            xs.append(x)
            s,v=-dot(v,x),[(s*i+j)%p for i,j in zip(x,cross(v,x))]
        else:
            u=cross(v,[rng.randrange(p) for j in range(3)])
            w=[(i-s*j)%p for i,j in zip(cross(u,v),u)]
            t=dot(u,u)
            if t:
                assert dot(u,v)==0 and dot(w,w)==t
                yield xs+[u,w],t

def rank(rows):
    basis={}
    for row in rows:
        for i,x in enumerate(row):
            if x:
                if i not in basis:
                    inv=pow(x,-1,p)
                    basis[i]=[z*inv%p for z in row]
                    break
                row[:]=[(z-x*y)%p for z,y in zip(row,basis[i])]
    return len(basis)

def getrow(xs,t,S):
    n=len(xs)
    def half(I):
        v=tensor([xs[i] for i in sorted(I)])
        if len({n-1,n-2}&I)==2:
            return [z*pow(t,-1,p)%p for z in v]
        return v
    return half(S)+half(set(range(n))-S)

def rotate(x,j):
    return cross(x,[int(k==j) for k in range(3)])

def with_tangents(data,S):
    for xs,t in data:
        yield getrow(xs,t,S)
        for i,x in enumerate(xs):
            for j in range(3):
                v=xs[:]
                v[i]=rotate(x,j)
                row=getrow(v,t,S)
                k=3**len(S)
                if i in S:
                    row[k:]=[0]*(len(row)-k)
                else:
                    row[:k]=[0]*k
                yield row

def face5():
    f=sample(5,Random(0))
    for S,expected in [(set(),(228,243)),({0},(80,84)),({0,1},(32,36)),({0,2},(36,36))]:
        limit=3**len(S)+3**(5-len(S))+7
        data=[next(f) for i in range(limit)]
        r=rank(getrow(xs,t,S) for xs,t in data)
        rt=rank(with_tangents(data[:35],S))
        assert (r,rt)==expected
        print('five',S,r,rt)

def face3():
    signs=(-1,1)
    tests=[]
    for i in range(3):
        for a,b in product(signs, repeat=2):
            tests.append([[s*int(k==i)%p for k in range(3)] for s in (a,b,a*b)])
    r=next(a for a in range(p) if a*a%p==3)
    for x in product(signs, repeat=3):
        for y in product(signs, repeat=3):
            z=tuple(a*b for a,b in zip(x,y))
            if all(x[i]*y[i-2]*z[i-1]==1 for i in range(3)):
                tests.append([[s*pow(r,-1,p)%p for s in v] for v in (x,y,z)])
    m=rank(tensor([[1]+v for v in vs]) for vs in tests)
    assert (len(tests),m)==(28,28)
    print('three',len(tests),m)
    def jets(vs):
        yield tensor([[1]+v for v in vs])
        for i in range(3):
            for j in range(3):
                z=[[1]+v for v in vs]
                z[i]=[0]+rotate(vs[i],j)
                yield tensor(z)
    chosen=[9,4,24,3,19,8,17,23,26]
    jet_rank=rank(row for i in chosen for row in jets(tests[i]))
    assert jet_rank==63
    print("nine-contact jet rank",jet_rank)

def cyclic_relations():
    axes=[[int(i==j) for j in range(3)] for i in range(3)]
    rows=[[1]+[0]*15]
    for xs in product(axes,repeat=5):
        entries=[]
        for h in range(5):
            s,v=1,[0]*3
            for x in xs[h:]+xs[:h]:
                s,v=-dot(v,x),[(s*i+j)%p for i,j in zip(x,cross(v,x))]
            entries.extend(v)
        rows.append([(-s)%p]+entries)
    assert rank(rows)==16
    print("cyclic constraint rank 16")

cyclic_relations()
face3()
face5()
