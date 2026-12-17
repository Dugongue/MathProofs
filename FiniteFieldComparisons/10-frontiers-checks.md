# Graph, tensor and moment controls

[Verification guide](06-verification.md)

Suggested filename: `frontiers_checks.py`

```python
"""Independent small-case controls. No external libraries."""
from collections import Counter, defaultdict
from itertools import product, combinations
from math import prod, factorial
from decoder import columns, decode, tutte, rank_histogram, unpad

if not __debug__:
    raise RuntimeError("Enable assertions")


def full_count(m, mask):
    # Exact span DP for prescribed columns, followed by a rank-only DP
    # for each blank column. Neither operation uses the decoding formula.
    states = {frozenset([0]): 1}
    steps = 0
    for spec in mask:
        if not spec:
            steps += 1
            continue
        allowed = [v for v in range(1<<m) if all(v >> i & 1 for i in spec)]
        nxt = Counter()
        for W,num in states.items():
            for v in allowed:
                nxt[W.union(v^w for w in W)] += num
        states = nxt
    a = [0]*(m+1)
    for W,num in states.items():
        a[len(W).bit_length()-1] += num
    original = a[:]
    for _ in range(steps):
        a = [(a[i]<<i)+(a[i-1]*((1<<m)-(1<<(i-1))) if i else 0)
             for i in range(m+1)]
    assert unpad(m,steps,a[m]) == original
    return a[m]


def subgraphs(m, edges):
    a=Counter()
    for bits in product([0,1],repeat=len(edges)):
        labels=list(range(m))
        for (u,v),b in zip(edges,bits):
            if b:
                labels=[labels[u] if i==labels[v] else i for i in labels]
        a[len(set(labels)),sum(bits)] += 1
    return a


def graph_tests():
    count=0
    for m in range(1,5):
        pairs=list(combinations(range(m),2))
        for bits in product([0,1],repeat=len(pairs)):
            edges=[p for p,b in zip(pairs,bits) if b]
            value=full_count(m,columns(m,edges))
            A=decode(m,len(edges),value)
            assert A==subgraphs(m,edges)
            count+=1
            if (m,len(edges))==(3,3):
                assert tutte(m,A)=={(2,0):1,(1,0):1,(0,1):1}
                print("Triangle full count in hex",hex(value))
    print("Full-count Tutte round trips",count)


def one_per_column():
    # Over F2, directly calculate rank by accumulating column spans.
    m=3
    choices=[None]+list(product(range(m),range(2)))
    for mask in product(choices,repeat=3):
        aa=[0]*m
        forced=set()
        allowed=[]
        for item in mask:
            if item is not None:
                i,b=item
                aa[i]+=1
                if b:
                    forced.add(i)
            allowed.append([v for v in range(8) if item is None or (v>>i)&1==b])
        Fs=[int(not forced)]
        for d in range(1,4):
            Fs.append(2**(d*mask.count(None))*prod(
                ((2**d-1)*2**((d-1)*a)+(i not in forced)*2**(d*a))
                for i,a in enumerate(aa)))
        C=[0]*4
        for cols in product(*allowed):
            W={0}
            for v in cols:
                W=W.union(w^v for w in W)
            C[len(W).bit_length()-1]+=1
        assert C==rank_histogram(3,3,Fs)
    print("One-entry-per-column histograms",len(choices)**3)

def moments():
    spaces={frozenset([0])}
    for v in range(16):
        spaces |= {C.union(x^v for x in C) for C in spaces}
    cases=0
    b=(1,2,3,4)
    for p in (2,4,6):
        co=Counter()
        for a in product(range(p+1),repeat=4):
            if sum(a)==p:
                s=sum((j%2)<<i for i,j in enumerate(a))
                co[s]+=factorial(p)*prod(x**j for x,j in zip(b,a))//prod(factorial(j) for j in a)
        f=[sum((-1)**((x>>i)&1)*v for i,v in enumerate(b))**p for x in range(16)]
        for C in spaces:
            H=[s for s in co if all(bin(x&s).count("1")%2==0 for x in C)]
            sums=[sum(f[x^a] for x in C) for a in range(16)]
            for a,value in enumerate(sums):
                gap=2*sum(co[s] for s in H if bin(s&a).count("1")%2)
                assert len(C)*gap==max(sums)-value
                cases+=1
    print("Even moment offsets",cases)
    # Exact integer arithmetic for two odd-power sign switches.
    for p in (3,5):
        l=5
        values=[]
        for b0 in (1,3):
            weights=[100*b0]+[100]*(l-1)+[1]*p
            values.append(sum(prod(s)*abs(sum(i*j for i,j in zip(weights,s)))**p
                              for s in product((-1,1),repeat=len(weights))))
        assert values[0]>0>values[1]
    print("Odd-power sign switches passed")


def subgroup_tests():
    # Mal'tsev closure vs normalized subgroup, with WNU check at arity 3 over Z/4.
    for bits in range(16):
        R={i for i in range(4) if bits>>i&1}
        if not R:
            continue
        B={(x-min(R))%4 for x in R}
        coset=all((x+y)%4 in B for x,y in product(B,repeat=2))
        assert coset==all((x-y+z)%4 in R for x,y,z in product(R,repeat=3))
        assert coset==all(3*(x+y+z)%4 in R for x,y,z in product(R,repeat=3))
    print("Cyclic predicate controls passed")


def orbit_tests():
    # GL(2,2) acts as all permutations of the three nonzero vectors.
    # Two independent vertices. Each edge is an ordered tensor of two
    # local slots, encoded by four basis coefficients over F2.
    from itertools import permutations
    P=list(permutations(range(3)))
    group=list(product(P,repeat=2))
    one=group[0]
    def mul(a,b):
        return tuple(tuple(x[i] for i in y) for x,y in zip(a,b))
    def inv(a):
        return tuple(tuple(x.index(i) for i in range(3)) for x in a)
    def act(g,T):
        out=0
        for i,j in product(range(2),repeat=2):
            if T>>(2*i+j)&1:
                a,b=g[0][i]+1,g[1][j]+1
                out^=(b if a&1 else 0) ^ (b<<2 if a&2 else 0)
        return out
    def sift(gs):
        table={}
        for g in gs:
            for i,j in product(range(2),repeat=2):
                if g[i][j]==j:
                    continue
                key=(i,j,g[i][j])
                if key not in table:
                    table[key]=g
                    break
                g=mul(inv(table[key]),g)
        return list(table.values())
    def refine(src,dst):
        h=one
        gs=sift(group)
        size=len(group)
        for T,U in zip(src,dst):
            target=act(inv(h),U)
            reps={T:one}
            todo=[T]
            stab=[]
            for A in todo:
                for g in gs:
                    B=act(g,A)
                    if B not in reps:
                        reps[B]=mul(g,reps[A])
                        todo.append(B)
                    stab.append(mul(inv(reps[B]),mul(g,reps[A])))
            if target not in reps:
                return 0
            h=mul(h,reps[target])
            size//=len(reps)
            gs=sift(stab)
        assert [act(h,t) for t in src]==list(dst)
        return size
    for src in [(1,2),(9,6),(7,9),(0,15)]:
        for dst in product(range(16),repeat=2):
            assert refine(src,dst)==sum(tuple(act(g,t) for t in src)==dst for g in group)
    print("Two-edge stabilizer refinements",4*256)


if __name__=="__main__":
    graph_tests()
    one_per_column()
    moments()
    subgroup_tests()
    orbit_tests()
```
