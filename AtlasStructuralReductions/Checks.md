# 309 · Synthesis and checks for the mean reduction

## Finding a measuring circuit

Use the Boolean and graph reduction modules of UniversalEngineReductions
or UniversalEngineTransfer on the Python import path for this first
block. The input specifies six ordered vertices, two one-use inputs,
two outgoing ports and the degree equations. Each vertex must compute
NOR on the bits, so the extra variables encode the conjunction of
wire presence and a high signal at its tail. Both test inputs share
all wire decisions. The two masses and the repeated output state are
the synthesis goals.

The resulting CNF has 97 variables and 712 clauses. The solver returned
the predecessor table in [the proof](Mean.md). The check permits any
correct table, since several vertex numberings can realize the same
transfer. The proof uses only the displayed six rows.

~~~python
from itertools import combinations
import routes

clauses,bits = [],[]
def var():
    bits.append(len(bits)+1)
    return bits[-1]

def exactly(xs,k):
    assert 0<=k<=len(xs)
    for row in combinations(xs,k+1):
        clauses.append([-x for x in row])
    for row in combinations(xs,len(xs)-k+1):
        clauses.append(list(row))

wire = {(i,j):var() for j in range(6) for i in range(-2,j)}
for i in range(-2,6):
    es = [x for pair,x in wire.items() if i in pair]
    exactly(es,1 if i<0 else 3-(i>=4))
    if i>=0:
        incoming = [wire[h,i] for h in range(-2,i)]
        clauses.append(incoming)
        for tr in combinations(incoming,3):
            clauses.append([-x for x in tr])
        if i<4:
            clauses.append([wire[i,j] for j in range(i+1,6)])

for b in (0,1):
    v = {i:var() for i in range(-2,6)}
    for i,c in [(-2,b),(-1,0),(4,b),(5,0)]:
        clauses.append([v[i] if c else -v[i]])
    exactly([v[i] for i in range(6)],2+b)
    for j in range(6):
        active = []
        for i in range(-2,j):
            x,y,z = wire[i,j],v[i],var()
            clauses.extend([[-z,x],[-z,y],[z,-x,-y],[-z,-v[j]]])
            active.append(z)
        clauses.append([v[j]]+active)
p = dict(kind="cnf",n=len(bits),clauses=clauses)
r = routes.solve(p)
assert r["answer"] and routes.verify(p,r)
parents = [[i for i in range(-2,j) if r["witness"][wire[i,j]-1]] for j in range(6)]
print(p["n"],len(clauses),parents)
for b in (0,1):
    x = {-2:b,-1:0}
    for j,l in enumerate(parents):
        x[j] = int(not any(x[i] for i in l))
    assert (x[4],x[5])==(b,0) and sum(x[i] for i in range(6))==2+b
~~~

## Testing the feedback and degree replacements

This separate standard-library test exhausts all principal restrictions
of the four-vertex replacement and of the attenuator. It then builds
two whole cubic graphs starting with directed paths whose last bits
differ. It checks the degree, orientation, reachability, propagated
rational values and both mean bounds. These tests exercise the wrapper.
The proof for arbitrary principal minors is in the note.

~~~python
from fractions import Fraction as F

for mask in range(16):
    left = -(mask&1)
    x = -left if mask&2 else 0
    y = -left-x if mask&4 else 0
    right = -x-y if mask&8 else 0
    assert right == (-1 if (mask&9)==9 and mask&6 else 0)

for mask in range(8):
    # Transmit a homogeneous unit input through a restricted triangle.
    a = -F(1,2 if mask==7 else 1) if mask&1 else 0
    b = -a if mask&2 else 0
    c = -b if mask&4 else 0
    assert (not (mask&1) or a+c==-1)
    assert c == (-F(1,2) if mask==7 else 0)

def check_path(n,depth=8,L=40):
    B = 1<<depth
    assert depth>0 and depth%2==0
    p,v = [],[]
    def new(*parents):
        p.append(list(parents))
        v.append(max(F(0),1-sum((v[j] for j in parents),F(0))))
        return len(v)-1
    terminal = new()
    for i in range(1,n):
        terminal = new(terminal)
    bit = v[terminal]
    def branch(s):
        a = new(s)
        x = new(a)
        z = new(a,x)
        for _ in range(L):
            t0 = new(z)
            t1 = new(t0)
            t2 = new(x)
            t3 = new(t1,t2)
            x = new(t1,t2)
            z = new(t0,t3)
            assert (v[x],v[z])==(bit,0)
            assert sum(v[-6:])==2+bit
        return new(x,z)

    def tree(s,d):
        if d==0:
            return branch(s)
        t = new(s)
        return new(tree(t,d-1),tree(t,d-1))
    t = tree(terminal,depth)
    T = 3+2*depth+6*L+4+n*n.bit_length()
    for _ in range(T):
        a = new(t)
        v[a] /= 2
        t = new(new(a))
        p[a].append(t)
    h = new(t)
    zero = new(new(new(h)),new(new(h)))
    assert v[zero]==0
    p[0].append(zero)

    # Replace all old vertices of total degree two at once.
    size = len(p)
    count = [0]*size
    for row in p:
        for i in row:
            count[i] += 1
    end = list(range(size))
    for i in range(size):
        if len(p[i])+count[i]==2:
            x = new(i)
            y = new(i,x)
            end[i] = new(x,y)
            assert v[end[i]]==v[i]
    for i in range(size):
        p[i] = [end[j] for j in p[i]]
    rev = [[] for row in p]
    for i,row in enumerate(p):
        assert len(row)==len(set(row)) and i not in row
        assert v[i]==max(0,1-sum(v[j] for j in row))
        for j in row:
            assert i not in p[j]
            rev[j].append(i)
    assert all(len(a)+len(b)==3 for a,b in zip(p,rev))
    for adj in (p,rev):
        seen = {0}
        todo = [0]
        while todo:
            for j in adj[todo.pop()]:
                if j not in seen:
                    seen.add(j)
                    todo.append(j)
        assert len(seen)==len(v)
    mean = sum(v)/len(v)
    outside = 1-F(6*B*L,len(v))
    assert outside < F(1,16)
    assert F(1,3)<=mean<=F(1,2)
    assert abs(mean-(2+bit)/6)<=outside
    print(len(v),int(bit),round(float(mean),6))

check_path(5)
check_path(6)
~~~
