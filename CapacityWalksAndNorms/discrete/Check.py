"""Exact independent recursion and random transition calculations."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product

def direct(n, edges, parity_only=False):
    full = (1 << len(edges)) - 1
    adj = [[] for _ in range(n)]
    for i,(x,y) in enumerate(edges):
        adj[x].append((1 << i,y))
        adj[y].append((1 << i,x))

    @lru_cache(None)
    def solve(mask,v):
        # Only used on complete graphs, or when no new edge at the
        # current vertex implies completion. General fallback below.
        if not mask:
            return F(0)
        fresh = [(b,w) for b,w in adj[v] if mask & b]
        if fresh:
            return sum(solve(mask^b,w) for b,w in fresh)/len(fresh)
        deg = [sum(bool(mask & b) for b,_ in a) for a in adj]
        if parity_only and not any(x%2 for x in deg):
            return F(0)
        # Solve the simple-walk equations on the exhausted vertices.
        dead = [i for i,d in enumerate(deg) if not d]
        matrix = []
        for i in dead:
            row = [F(len(adj[i])*(i==j)) for j in dead] + [F(len(adj[i]))]
            for _,w in adj[i]:
                if deg[w]:
                    row[-1] += solve(mask,w)
                else:
                    row[dead.index(w)] -= 1
            matrix.append(row)
        return gauss(matrix)[dead.index(v)]
    return solve(full,0)

def gauss(a):
    for i,row in enumerate(a):
        pivot = row[i]
        row[:] = [z/pivot for z in row]
        for j,r in enumerate(a):
            if i!=j:
                r[:] = [x-r[i]*y for x,y in zip(r,row)]
    return [r[-1] for r in a]

def matches(pool):
    if not pool:
        yield []
        return
    for i in range(1,len(pool)):
        for tail in matches(pool[1:i]+pool[i+1:]):
            yield [(pool[0],pool[i])]+tail

def transition(n,edges):
    adj = [[y if v==x else x for x,y in edges if v in (x,y)] for v in range(n)]
    total = F(0)
    count = 0
    for pairing in product(*(matches(a) for a in adj)):
        nxt = {}
        for v,p in enumerate(pairing):
            for x,y in p:
                nxt[x,v] = v,y
                nxt[y,v] = v,x
        remain = set(edges)
        supports = []
        while remain:
            start = e = min(remain)
            support = set()
            while True:
                remain.remove(tuple(sorted(e)))
                support.update(e)
                e = nxt[e]
                if e == start:
                    break
            if 0 not in support:
                supports.append(support)
        # Inclusion-exclusion over individually unhit supports.
        for k in range(1,len(supports)+1):
            for group in combinations(supports,k):
                hit = set.union(*group)
                other = [i for i in range(n) if i not in hit]
                a = [[F(len(adj[i])*(i==j)-(j in adj[i])) for j in other]+
                     [F(len(adj[i]))] for i in other]
                total += (-1)**(k+1)*gauss(a)[0]
        count += 1
    return total/count

for n in [2,4,6]:
    cost = direct(n,list(combinations(range(n),2)),True)
    expect = F(n-1,2)*sum(F(1,i) for i in range(1,n//2))
    assert cost == expect
    print('Parity clock K',n,cost)

for n,edges in [(3,list(combinations(range(3),2))),
                (5,list(combinations(range(5),2))),
                (5,[(0,1),(0,2),(1,2),(2,3),(2,4),(3,4)]),
                (6,[(i,j) for i in range(4) for j in (4,5)])]:
    cost = direct(n,edges)
    assert cost == transition(n,edges)
    print('Circuit formula, vertices/edges',n,len(edges),cost)
