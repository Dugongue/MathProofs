# Four finite checks

Each Python 3.11 block is a separate script. Keep assertions enabled. The third requires SymPy. Run with no arguments to check the enumerations directly. For an additional check with the Universal Engine, put the EngineArithmetic modules on the import path, including the arithmetic tensor adapter atg.py and hidden_squares.py from *Two integrations with the Universal Engine*. Pass the command-line flag --engine. The optional mode checks the transcripts using the installed modules.

The first script implements the finite portion of the proof of the approximation band. The others illustrate the general arguments on small examples. None searches all instances of an Atlas problem.

## arith.py

[Recurrences](Arith.md) · Verify the six surviving transitions, the periodic exceptions and an integer recurrence of order 25.

~~~python
from fractions import Fraction as Q
from itertools import product
import sys
use_engine = "--engine" in sys.argv
if use_engine:
    import engine

A, B = Q(213,2000), Q(21,50)
assert 2*Q(314,100)**2*A**2 > Q(223,1000)
assert 2*Q(22,7)**2*B**2 < Q(349,100)
# For a >= 20 the interval (sqrt(A(a+2)),sqrt(Ba)) has length > 1.
assert 20*(Q(64,100)-Q(35,100))**2 > 1
assert B > Q(64,100)**2 and A*Q(11,10)<Q(35,100)**2

def forced(l,h):
    return any(A*h < m*m < B*l for m in range(1,4))

D = [a for a in range(1,20) if not forced(a,a+2)]
assert D == [1,2,8,9]

def bounds(digits):
    l,h = Q(0),Q(1)
    for d in digits[::-1]:
        l,h = 1/(d+h),1/(d+l)
    return l,h

tails = {w:bounds(w) for w in product(D, repeat=3)}
allowed = []
for w in product(D, repeat=7):
    a,b = tails[w[:3][::-1]]
    c,d = tails[w[4:]]
    if not forced(w[3]+a+c,w[3]+b+d):
        allowed.append(w)
edges={(w[:-1],w[1:]) for w in allowed}
while True:
    left={x for x,y in edges}
    right={y for x,y in edges}
    kept={(x,y) for x,y in edges if x in right and y in left}
    if kept==edges:break
    edges=kept

assert len(allowed)==5398
words=[(1,), (8,1,8,1,1)]
expected=set()
for word in words:
    w=word*50
    for j in range(20,20+len(word)):
        expected.add((w[j:j+6],w[j+1:j+7]))
        a,b=bounds(w[j-16:j][::-1])
        c,d=bounds(w[j+1:j+17])
        if w[j]==8:
            assert Q(106,1000)<1/(w[j]+b+d)<1/(w[j]+a+c)<Q(1062,10000)
        else:
            assert Q(44,100)<1/(w[j]+b+d)
assert edges==expected
assert 2*Q(22,7)**2*Q(1062,10000)**2<Q(223,1000)
assert 2*Q(314,100)**2*Q(424,1000)**2>Q(349,100)
# Contract five transition factors over the live states, with a test on endpoints.
states=sorted(left)
r=len(states)
assert r==6
pairs=[[states.index(u),states.index(v)] for u,v in sorted(edges)]
for mismatch,count in [(False,6),(True,0)]:
    links=[dict(scope=[j,j+1],allowed=pairs) for j in range(5)]
    links.append(dict(scope=[0,5],allowed=[[i,j] for i,j in product(range(r),repeat=2)
                                         if (i!=j)==mismatch]))
    task=dict(kind="graphs",domains=[r]*6,constraints=links)
    paths=[(i,i) for i in range(r)]
    for _ in range(5):
        paths=[(x,z) for x,y in paths for j,z in pairs if y==j]
    assert sum((x!=y)==mismatch for x,y in paths)==count
    if use_engine:
        proof=engine.solve(task)
        assert engine.verify(task,proof)
        assert proof["evidence"]["test"]["certificate"]["count"]==count
print("candidate words",len(allowed),"live edges",len(edges),"five-step counts",6,0)
# Integer recurrence example with complex phase (3+4i)/5
v=[]
x,y,t=1,0,1
for n in range(500):
    a=n*n*(t-x)
    v.append((1000*a-223*t)*(100*a-349*t))
    x,y,t=3*x-4*y,4*x+3*y,5*t
print("negative indices below 500",[i for i,a in enumerate(v) if a<0])
def mul(f,g):
    c=[0]*(len(f)+len(g)-1)
    for i,a in enumerate(f):
        for j,b in enumerate(g):c[i+j]+=a*b
    return c
f=[1]
for _ in range(5):
    for g in ([-25,1],[625,-30,1],[625,14,1]):
        f=mul(f,g)
assert len(f)==26 and all(sum(c*v[n+j] for j,c in enumerate(f))==0 for n in range(len(v)-25))
assert [i for i,a in enumerate(v) if a<0]==[1,7,27,61,393]
~~~

## comb.py

[Reconstruction](Comb.md) · Compare injection counts against the rank deficit modulo two, count smaller cards and test matching signs.

~~~python
from itertools import combinations, combinations_with_replacement, permutations
from math import comb
import sys
use_engine = "--engine" in sys.argv
if use_engine:
    import atg, engine
    atg.install()

pairs = list(combinations(range(3), 2))
def count(task):
    if not use_engine:
        from itertools import product
        if task["kind"]=="color_atg":
            return sum(all(w[i]!=w[j] for i,j in task["edges"])
                       for w in product(range(3),repeat=task["vertices"]))
        c=sum(all([w[i] for i in a["scope"]] in a["allowed"] for a in task["constraints"])
              for w in product(*(range(u) for u in task["domains"])))
        return {"count":c}
    out = engine.solve(task)
    assert engine.verify(task, out)
    return out["evidence"]["test"]["count" if task["kind"] == "color_atg" else "certificate"]

def rank_deficit(allowed):
    # Degree-three quotient modulo two, independent of elimination on the graph.
    if not all(allowed.values()):
        return 0
    X = [[[] for i in range(10)] for j in range(10)]
    X[0][0] = [0]
    for i in range(3):
        a = 1+2*i
        for j,row in enumerate(([a],[a+1],[0,a,a+1]),1+3*i):
            X[j][j] = X[j][0] = X[0][j] = row
    edges = [(1+3*i+x,1+3*j+y) for (i,j),choices in allowed.items() for x,y in choices]
    r = 6+len(edges)
    for w,(i,j) in enumerate(edges,7):
        X[i][j] = X[j][i] = [w] if w < r else [0,*range(7,r)]
    ids = {m:i for i,m in enumerate(combinations_with_replacement(range(r),3))}
    piv = {}
    for (i,j),(a,b) in combinations_with_replacement(combinations(range(10),2),2):
        terms = [(x,y) for l,m in [(a,b),(b,a)] for x in X[i][l] for y in X[j][m]]
        if not terms:
            continue
        for z in range(r):
            bits = 0
            for x,y in terms:
                bits ^= 1 << ids[tuple(sorted((x,y,z)))]
            while bits:
                k = bits.bit_length()-1
                if k not in piv:
                    piv[k] = bits
                    break
                bits ^= piv[k]
    return comb(r+2,3)-len(piv)

def check(A, G):
    allowed = {(i,j):[[x,y] for x,y in permutations(range(3),2)
              if ((i,j) in A) == (tuple(sorted((x,y))) in G)] for i,j in pairs}
    q = dict(kind="graphs", domains=[3]*3,
        constraints=[dict(scope=list(p),allowed=v) for p,v in allowed.items()])
    C = count(q)["count"]
    brute = sum({tuple(sorted((w[i],w[j]))) for i,j in A}==G
                for w in permutations(range(3)))
    assert C == brute == rank_deficit(allowed)
    return C

assert check(set(pairs),set(pairs)) == count(dict(
    kind="color_atg",vertices=3,edges=list(map(list,pairs)))) == 6
# Three-vertex pattern counts from every four-card in a five-vertex path.
G = {(i,i+1) for i in range(4)}
for mask in range(8):
    A = {p for i,p in enumerate(pairs) if mask>>i & 1}
    def total(card):
        return sum(check(A,{(i,j) for i,j in pairs if (w[i],w[j]) in G})
                   for w in combinations(card,3))
    assert sum(total(card) for card in combinations(range(5),4)) == 2*total(range(5))
print("All 241 assignment checks and eight deck moment identities passed.")

# Matching signs on a cycle of doubletons. Every row and column sum is one.
for m in range(3,8):
    for word in range(1<<m):
        rules=[]
        for i in range(m):
            b=(word>>i)&1
            rules.append(dict(scope=[i,(i+1)%m], allowed=[[0,b],[1,1-b]]))
        task=dict(kind="graphs",domains=[2]*m,constraints=rules)
        cert=count(task)
        sign=(-1)**word.bit_count()
        assert cert["count"]==1+sign
        for assignment in range(1<<m):
            value=1
            for i in range(m):
                if (((assignment>>i)^(assignment>>((i+1)%m))^(word>>i))&1):
                    value=-value
            assert value==sign
print("248 cycle signings passed")
~~~

## capacity.py

[Capacity](Capacity.md) · Enumerate all codes in the pentagon square, check the rank bound and test three modular examples.

~~~python
from itertools import combinations,product
from copy import deepcopy
from sympy import Matrix
import sys
use_engine = "--engine" in sys.argv
if use_engine:
    import engine, hidden_squares as hs
    hs.register(engine)

def far(x,y):
    return (x-y)%5 in (2,3)
def independent(x,y):
    return any(far(a,b) for a,b in zip(x,y))
# The options for a fixed prefix are all independent suffix sets.
options=[()] + [(x,) for x in range(5)] + [(x,y) for x,y in combinations(range(5),2) if far(x,y)]
rules=[]
for i,j in combinations(range(5),2):
    if not far(i,j):
        allowed=[[a,b] for a,u in enumerate(options) for b,v in enumerate(options)
                 if all(far(x,y) for x in u for y in v)]
        rules.append(dict(scope=[i,j],allowed=allowed))
task=dict(kind="graphs",domains=[len(options)]*5,constraints=rules,
          costs=[[2-len(row) for row in options] for i in range(5)])
if use_engine:
    result=engine.solve(task)
    assert engine.verify(task,result)
    cert=result["evidence"]["test"]["certificate"]
    assert cert["optimum"]==5
# Independent enumeration of every nonempty support in the pentagon square.
def walks(C, choices):
    if C: yield C
    for i,x in enumerate(choices):
        yield from walks(C+[x],[y for y in choices[i+1:] if independent(x,y)])
def rank2(rows):
    piv={}
    for x in rows:
        while x:
            p=x.bit_length()-1
            if p not in piv:
                piv[p]=x
                break
            x^=piv[p]
    return len(piv)
best={}
count=0
total=0
for C in walks([], list(product(range(5),repeat=2))):
    total+=1
    s=rank2([sum(1<<y for x,y in C if x==i) for i in range(5)])
    u=max(sum(x==i for x,y in C) for i in range(5))
    v=max(sum(y==i for x,y in C) for i in range(5))
    assert len(C)<=s*u*v and max(u,v)<=2
    best[s]=max(best.get(s,0),len(C))
    if len(C)==5:
        assert s==5
        count+=1
assert best=={1:4,2:4,3:4,4:4,5:5} and count==10
if use_engine: assert count==cert["count"]
print("pentagon square",total,"nonempty codes, best sizes by binary rank",best)
# The code (i, 2i mod 5) aligns to a diagonal tensor after relabeling.
assert all(independent((i,2*i%5),(j,2*j%5)) for i,j in combinations(range(5),2))
Q=Matrix(5,5,lambda i,j:(i+1)**j)
assert Q.det()!=0
slices=[sum((Q[i,j]*Q[:,j]*Q[:,j].T for j in range(5)),Matrix.zeros(5)) for i in range(5)]
job=dict(kind="hidden_squares",field="real",power=3,
         slices=[[[int(x) for x in row] for row in M.tolist()] for M in slices])
inv=Q.inv()
assert all(inv*M*inv.T==Matrix.diag(*list(Q.row(i))) for i,M in enumerate(slices))
print("mixed diagonal tensor verified")
if use_engine:
    proof=engine.solve(job)
    assert proof["answer"] and engine.verify(job,proof)
    bad=deepcopy(proof)
    bad["evidence"]["test"]["vectors"][0]=["0"]*5
    assert not engine.verify(job,bad)
    print("mixed square certificate verified and damaged certificate rejected")
# Two modular distance channels at small size. Test the fitting matrices
# on the binary cube and all pair separations in the length-two code.
for m,p,q in [(5,3,5),(7,3,5),(8,3,5)]:
    assert p*q>m
    for z in range(m+1):
        for a in (p,q):
            assert (1-pow(z,a-1,a))%a==int(z%a==0)
        assert z==0 or z%p or z%q
    assert all((i^j).bit_count()%p or (i^j).bit_count()%q
               for i,j in combinations(range(1<<m),2))
print("three modular distance checks passed")
~~~

## tensor.py

[Trifference](Tensor.md) · Verify the local count on ternary codes of length three and test coloring counts against the separator inequality.

~~~python
from itertools import combinations, product
from copy import deepcopy
import sys
use_engine = "--engine" in sys.argv
if use_engine:
    import engine, atg
    atg.install()

def good(words):
    return all(any(len(set(t)) == 3 for t in zip(*triple))
               for triple in combinations(words, 3))

def cut_labels(words, indices):
    side = lambda w,b: tuple(x for i,x in enumerate(w) if (i in indices)==b)
    pairs = [(side(w, True),side(w, False)) for w in words]
    def label(x,y):
        if sum(u==x for u,v in pairs)>1:
            assert sum(v==y for u,v in pairs)==1
            return 0,x
        return 1,y
    return [label(x,y) for x,y in pairs]

def local(words):
    edges = [cut_labels(words,{i}) for i in range(3)]
    S = set(zip(*edges))
    assert good(S)
    ranks = [len(set(edge)) for edge in edges]
    assert len(words) == sum(len(set(col)) for col in zip(*words))+len(S)-sum(ranks)
    return max(ranks)

def extend(words, choices):
    yield words
    for i,w in enumerate(choices):
        nxt = words+[w]
        if good(nxt):
            yield from extend(nxt, choices[i+1:])

# Any nonempty code can be relabelled to contain 000.
pool = list(product(range(3),repeat=3))
codes = [c for c in extend([pool[0]],pool[1:])]
assert max(len(c) for c in codes if local(c)<=2)==4
assert max(map(len,codes))==6
print("length three codes containing 000",len(codes))

def count(n, edges):
    if not use_engine:
        return sum(all(w[i]!=w[j] for i,j in edges) for w in product(range(3),repeat=n))
    task = dict(kind="color_atg",vertices=n,edges=[list(t) for t in edges])
    result = engine.solve(task)
    assert engine.verify(task,result)
    data = result["evidence"]["test"]
    c = data["scaled_score"] % (2**data["scale"])
    assert c==data["count"]
    bad=deepcopy(result)
    bad["evidence"]["test"]["scaled_score"]+=1
    assert not engine.verify(task,bad)
    return c

# A tree of two bags with a singleton or an edge separator.
tested=rejected=0
for k in (1,2):
    n=6-k
    for left,right in product(([(0,1),(0,2)],[(0,1),(0,2),(1,2)]),repeat=2):
        pos = list(range(k))+list(range(3,n))
        E = sorted(set(left+[(pos[i],pos[j]) for i,j in right]))
        words=[w for w in product(range(3),repeat=n) if all(w[i]!=w[j] for i,j in E)]
        bound=count(3,left)+count(3,right)-(3 if k==1 else 6)
        total=count(n,E)
        assert total==len(words)
        if total>bound:
            assert not good(words)
            rejected+=1
        tested+=1
print("two-bag graphs", tested, "certified violations", rejected)
assert count(3,[(0,1),(1,2),(0,2)])==6
~~~
