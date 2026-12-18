# Executable extension

Save each block under its heading next to the UniversalEngineReductions Python modules. Run python -B check.py, python -B product.py, python -B growth.py and python -B targets.py. Use Python 3.11 or later with assertions enabled.

## pebbling.py

```python
"""A single-root route for UniversalEngineReductions."""
from itertools import product
from collections import Counter
import routes

def require(ok):
    if not ok:
        raise ValueError("invalid instance or witness")

class Pebbling:
    def __init__(self, problem, limit=None):
        self.base = routes.compile_problem(problem,"3sat")
        self.rows = rows = self.base.instance["clauses"]
        self.occ = [[] for _ in range(self.base.instance["n"])]
        self.groups, self.tree, self.piles, self.edges = [], [], [], set()
        def vertex(p=0):
            self.piles.append(p)
            return len(self.piles)-1
        def edge(a,b):
            self.edges.add((min(a,b),max(a,b)))
        ports = []
        def group(states):
            ports.append([])
            self.groups.append(dict.fromkeys(states))
            return len(ports)-1
        def wire(a,b):
            pair = vertex(2),vertex(2)
            ports[a].append(pair)
            ports[b].append(pair[::-1])
        if any(not row for row in rows):
            self.root = vertex()
            self.finish(limit)
            return
        for row in rows:
            c = group(t for t in product(range(2),repeat=len(row))
                      if any(bool(b)==(x>0) for x,b in zip(row,t)))
            for x in row:
                g = group([(0,),(1,)])
                self.occ[abs(x)-1].append(g)
                wire(c,g)
        for occ in self.occ:
            if not occ:
                occ.append(group([(0,),(1,)]))
            for a,b in zip(occ,occ[1:]):
                wire(a,b)
        while not ports or len(ports)&(len(ports)-1):
            group([()])
        leaves = []
        for g,opts in enumerate(self.groups):
            common = [vertex(2) for _ in range(4-len(ports[g]))]
            if g%2==0:
                leaf = vertex()
                leaves.append(leaf)
            for state in opts:
                vals = state*len(ports[g]) if len(state)==1 else state
                inputs = common+[p[b] for p,b in zip(ports[g],vals,strict=True)]
                h,gate = vertex(),vertex()
                opts[state] = inputs,h,gate,leaf
                for u in inputs:
                    edge(u,h)
                edge(h,gate)
                edge(gate,leaf)
        while len(self.groups)>1:
            parents = []
            for i,u in enumerate(leaves):
                if i%2==0:
                    parent = vertex()
                    parents.append(parent)
                edge(u,parent)
                self.tree.append((u,parent))
            if len(leaves)==1:
                break
            leaves = parents
        self.root = self.tree[-1][1] if self.tree else leaves[0]
        self.finish(limit)

    def finish(self,limit):
        self.records = len(self.piles)+len(self.edges)
        require(limit is None or self.records<=limit)
        self.instance = dict(kind="graph_pebbling",piles=self.piles.copy(),
                             edges=sorted(self.edges),root=self.root,demand=1)

    def encode(self,values):
        bits = self.base.encode(values)
        require(self.groups)
        moves = []
        for opts,state in zip(self.groups,self.states(bits)):
            inputs,h,gate,leaf = opts[state]
            moves.extend((u,h) for u in inputs)
            moves.extend([(h,gate)]*2+[(gate,leaf)])
        moves.extend(self.tree)
        return moves

    def states(self,bits):
        states = [()]*len(self.groups)
        c = 0
        for row in self.rows:
            states[c] = tuple(int(bits[abs(x)-1]) for x in row)
            c += 1+len(row)
        for i,occ in enumerate(self.occ):
            for g in occ:
                states[g] = (int(bits[i]),)
        return states

    def decode(self,moves):
        p = self.piles.copy()
        counts = Counter()
        for a,b in moves:
            require(type(a)==type(b)==int and (min(a,b),max(a,b)) in self.edges and p[a]>=2)
            p[a]-=2
            p[b]+=1
            counts[a,b]+=1
        require(p[self.root]>=1)
        bits = []
        for occ in self.occ:
            _,h,leaf,_ = self.groups[occ[0]][(1,)]
            bits.append(bool(counts[h,leaf]))
        values = self.base.decode(bits)
        require(Counter(self.encode(values))==counts)
        return values

def compile_problem(problem,target="graph_pebbling",limit=None):
    if target=="graph_pebbling":
        return Pebbling(problem,limit)
    return routes.compile_problem(problem,target,limit)

def plan(problem):
    r = Pebbling(problem)
    return dict(routes.plan(problem),graph_pebbling=dict(records=r.records,
                size=dict(vertices=len(r.piles),edges=len(r.edges)),count="move multisets"))

def square(matrix,depth=0,k=2):
    from product import compile_square
    adj,p,r,t = compile_square(matrix,k=k,depth=depth)
    m = len(adj)
    edges = [(a*m+j,b*m+j) for a,row in enumerate(adj) for b in row if a<b for j in range(m)]
    edges += [(j*m+a,j*m+b) for a,row in enumerate(adj) for b in row if a<b for j in range(m)]
    return dict(kind="graph_pebbling",piles=p,edges=edges,root=r,demand=t)

def decide(q,forest=False):
    """Exact decision for connected ordinary rooted instances. Exponential."""
    from growth import Growth
    from targets import frontiers,solve,graph
    require(q["kind"]=="graph_pebbling")
    n,r,t = len(q["piles"]),q["root"],q["demand"]
    require(type(t)==int and t>=0)
    g = Growth(n,q["edges"],r)
    y,k = g.reduce(q["piles"])
    if t<=k:
        return True
    if forest:
        F = frontiers(graph(n,q["edges"]),sum(y))
        return solve(F,tuple((t-k)*(i==r) for i in range(n)),y) is not None
    return g.delivery(y)>=t-k
```

## check.py

```python
from pebbling import *
from itertools import combinations
cases = 0
for rows in ([],[[]],[[1]],[[1],[-1]],[[1,-1]],[[1,2],[-1,2]],[[1,-2,3,4,-5],[1,1],[-2,3]]):
    n = max([1]+[abs(x) for row in rows for x in row])
    p = dict(kind="cnf",n=n,clauses=rows)
    r = Pebbling(p)
    assert plan(p)["graph_pebbling"]["records"]==r.records
    yes = False
    for bits in product((False,True),repeat=n):
        ok = all(any(bits[abs(x)-1]==(x>0) for x in row) for row in rows)
        try:
            moves = r.encode(bits)
        except ValueError:
            assert not ok
            continue
        assert ok and tuple(r.decode(moves))==bits
        assert len(moves)==8*len(r.groups)-1
        try:
            r.decode(moves[:-1])
        except ValueError:
            pass
        else:
            raise AssertionError
        yes = True
        cases += 1
    if len(r.piles)<=12:
        assert decide(r.instance)==yes
for a in ([[1]],[[0]]):
    assert decide(square(a))==bool(a[0][0])
for x in range(12):
    q = dict(kind="graph_pebbling",piles=[x,0],edges=[(0,1)],root=1,demand=4)
    assert decide(q)==decide(q,True)==(x>=8)
print(cases,"round trips and decision checks passed")

# Enumerate every successful move multiset, including unrestricted reverse moves.
from functools import lru_cache
for rows in ([],[[1]],[[-1]]):
    r = Pebbling(dict(kind="cnf",n=1,clauses=rows))
    arcs = sorted(r.edges|{(b,a) for a,b in r.edges})
    @lru_cache(None)
    def visit(p):
        if p[r.root]:
            return {()}
        out = set()
        for a,b in arcs:
            if p[a]>=2:
                q=list(p)
                q[a]-=2
                q[b]+=1
                for tail in visit(tuple(q)):
                    out.add(tuple(sorted(((a,b),)+tail)))
        return out
    assert visit(tuple(r.piles))=={tuple(sorted(r.encode([x]))) for x in (False,True)
                                  if not rows or x==(rows[0][0]>0)}
    print(rows,visit.cache_info())

CASES = [
    (dict(kind="cnf",n=3,clauses=[[1,2,3],[-1,2]]), [1,1,0]),
    (dict(kind="cnf",n=1,clauses=[[1,-1,1,1,-1,1]]), [0]),
    (dict(kind="boolean",n=2,constraints=[["pb",[2,1],[1,-2],">=",2]]), [1,0]),
    (dict(kind="circuit",n=2,gates=[["xor",1,2]],outputs=[3]), [0,1]),
    (dict(kind="parity",n=3,rows=[[[1,-2,3],1]]), [1,1,0]),
    (dict(kind="cardinality",n=4,op="<=",bound=2), [0,1,0,1]),
    (dict(kind="subset_sum",weights=[4,2,3],target=5), [0,1,1]),
    (dict(kind="exact_cover",n=2,sets=[[0,1],[0],[1]]), [1,0,0]),
    (dict(kind="set_cover",n=2,sets=[[0,1],[0],[1]],k=1), [1,0,0]),
    (dict(kind="set_packing",n=2,sets=[[0,1],[0],[1]],k=2), [0,1,1]),
    (dict(kind="graphs",task="catalyst",vertices=3,edges=[[0,1],[1,2]],budget=3), [0,1,0]),
    (dict(kind="graphs",domains=[2],constraints=[dict(scope=[0],allowed=[[1]])]), [1]),
    (dict(kind="list_coloring",lists=[[5,6],[5]],edges=[[0,1]]), [6,5]),
    (dict(kind="scheduling",slots=[[4,6],[7]],before=[[0,1]]), [6,7]),
    (dict(kind="homomorphism",n=2,edges=[[0,1]],target_n=2,target_edges=[[1,0]]), [0,1]),
    (dict(kind="csp",domains=[[1,2],[2]],constraints=[dict(op="ne",scope=[0,1])]), [1,2]),
]
for p,w in CASES:
    r = compile_problem(p)
    assert tuple(w)==r.decode(r.encode(w))
    assert plan(p)["graph_pebbling"]["records"]==r.records
    assert max(Counter(x for e in r.edges for x in e).values())<=15
print(len(CASES),"Engine examples passed")
```

## product.py

```python
"""Exhaustive small audits of the square compiler, no external packages."""
from functools import lru_cache
from itertools import permutations
from math import factorial


def compile_square(a, q=2, k=2, depth=0):
    """Return factor adjacency, flat row-major configuration, root and demand."""
    n = len(a)
    if not (n and q >= 2 and k >= 2 and depth >= 0 and n % q**depth == 0):
        raise ValueError("require q,k >= 2 and q**depth dividing positive n")
    if any(len(row) != n or any(x not in (0, 1) for x in row) for row in a):
        raise ValueError("expected square 0/1 matrix")
    size = n + k + k * depth
    adj = [set() for _ in range(size)]
    leaves = range(k, k+n)
    prev = leaves
    end = 1
    for h in range(depth+1):
        layer = range(k) if h == 0 else range(n+k*h, n+k*(h+1))
        for u in prev:
            for v in layer:
                adj[u].add(v)
                adj[v].add(u)
        prev = layer if h else range(1,k)
        if h:
            end = layer.start
    p = [0]*(size*size)
    for i, u in enumerate(leaves):
        p[size*u] = q
        p[u] = q-1
        for j, v in enumerate(leaves):
            p[size*u+v] = (q-1)*a[i][j]
    return tuple(map(sorted, adj)), tuple(p), end, n//q**depth


def brute(a, q=2, k=2, depth=0):
    adj, start, root, demand = compile_square(a,q,k,depth)
    m = len(adj)
    neighbors = [tuple(x*m+j for x in adj[i])+tuple(i*m+y for y in adj[j])
                 for i in range(m) for j in range(m)]
    @lru_cache(None)
    def visit(p):
        if p[root] >= demand:
            return 1
        total = 0
        for u, count in enumerate(p):
            if count >= q:
                for v in neighbors[u]:
                    nxt = list(p)
                    nxt[u] -= q
                    nxt[v] += 1
                    total += visit(tuple(nxt))
        return total
    ans = visit(start)
    visit.cache_clear()
    return ans


def audit():
    tests = 0
    for n,q,k,d in [(2,2,2,0),(2,2,2,1),(2,4,2,0),(2,2,3,1),(3,2,2,0)]:
        for mask in range(1 << (n*n)):
            a = [[mask >> (i*n+j) & 1 for j in range(n)] for i in range(n)]
            per = sum(all(a[i][j] for i,j in enumerate(s)) for s in permutations(range(n)))
            expected = per * factorial(3*n)//6**n * ((k-1) if d else 1)
            # d=1 in these tests forces one final carry after all chains.
            got = brute(a,q,k,d)
            if got != expected:
                raise AssertionError((n,q,k,d,a,expected,got))
            tests += 1
    print(tests, "matrix and parameter combinations passed")


if __name__ == "__main__":
    audit()
```

## growth.py

```python
"""Exact rooted pebbling via a bounded quotient. Standard library only."""
from itertools import combinations, product
from functools import lru_cache


class Growth:
    def __init__(self, n, edges, root=0):
        if not 0 <= root < n:
            raise ValueError("bad root")
        adj = [set() for _ in range(n)]
        for u, v in edges:
            if not (0 <= u < n and 0 <= v < n and u != v):
                raise ValueError("bad edge")
            adj[u].add(v)
            adj[v].add(u)
        order = [root]
        d = {root: 0}
        for u in order:
            for v in sorted(adj[u]):
                if v not in d:
                    order.append(v)
                    d[v] = d[u]+1
        if len(order) != n:
            raise ValueError("disconnected")
        self.r = root
        self.adj = adj
        self.p = p = [2**d[u] for u in range(n)]
        self.D = D = max(p)
        w = [D//a for a in p]
        self.R = R = sum(w)-D
        cone = [set() for _ in range(n)]
        self.c = c = [0]*n
        for u in order[1:]:
            cone[u] = {(u,v) for v in adj[u] if d[v] < d[u]}
            for _, v in list(cone[u]):
                cone[u].update(cone[v])
            light = sum(D-w[v] for _,v in cone[u])
            c[u] = (2*R+light)//D
        self.B = sum(D-a for a in w)
        self.M = sum(c)+self.B//D
        self.T = self.M+1
        for a in set(p)-{D}:
            h = sum(max(0,b-a)*k for b,k in zip(p,c))
            self.T = max(self.T, (self.B+h+D-a-1)//(D-a))

    def reduce(self, piles):
        if len(piles) != len(self.p) or any(type(a) != int or a < 0 for a in piles):
            raise ValueError("bad configuration")
        extra = [max(0,x//p-c) for x,p,c in zip(piles,self.p,self.c)]
        return tuple(x-p*k for x,p,k in zip(piles,self.p,extra)), sum(extra)

    def delivery(self, piles):
        y, offset = self.reduce(piles)
        return offset + self._search(y)

    @lru_cache(None)
    def _search(self, y):
        best = y[self.r]
        for u,x in enumerate(y):
            if x >= 2:
                for v in self.adj[u]:
                    z = list(y)
                    z[u] -= 2
                    z[v] += 1
                    best = max(best, self._search(tuple(z)))
        return best

    def pi(self, t):
        """Exponential enumeration, intended for tiny graphs."""
        if type(t) != int or t < 1:
            raise ValueError("bad demand")
        ans = 0
        for y in product(*(range(p*(c+1)) for p,c in zip(self.p,self.c))):
            f = self._search(y)
            if f < t:
                rate = max(p for x,p,c in zip(y,self.p,self.c) if x//p == c)
                ans = max(ans, sum(y)+rate*(t-1-f))
        return ans+1


if __name__ == "__main__":
    def check(ok):
        if not ok:
            raise AssertionError
    tests = 0
    for edges in [[(0,1),(1,2)], [(0,1),(1,2),(2,0)],
                  [(0,1),(1,2),(2,3),(3,0)]]:
        g = Growth(max(max(e) for e in edges)+1, edges)
        for x in product(*(range((c+2)*p) for p,c in zip(g.p,g.c))):
            check(g.delivery(x) == g._search(x))
            tests += 1
        if len(g.p) == 3:
            for t in (1,2,3,1000000):
                check(g.pi(t) == (4*t if len(edges)==2 else 2*t+1))
    print("Raw delivery comparisons", tests)
    vertices = list(map(set, combinations(range(7),3)))
    g = Growth(35, ((i,j) for i,j in combinations(range(35),2)
                    if vertices[i].isdisjoint(vertices[j])))
    print("K(7,3) packet size, cap, count", sorted(
        {(p,c,g.p.count(p)) for p,c in zip(g.p,g.c)}))
    print("R B M T",g.R,g.B,g.M,g.T)
```

## targets.py

```python
"""Exact bounded graph pebbling and rubbling. Run with python targets.py."""
from itertools import combinations_with_replacement, product
from functools import lru_cache


def add(a, b):
    return tuple(x+y for x, y in zip(a, b, strict=True))


def le(a, b):
    return all(x <= y for x, y in zip(a, b, strict=True))


def unit(n, v):
    return tuple(int(i == v) for i in range(n))


def graph(n, edges):
    A = [set() for _ in range(n)]
    for a, b in edges:
        assert 0 <= a < n and 0 <= b < n and a != b
        A[a].add(b)
        A[b].add(a)
    return tuple(tuple(sorted(s)) for s in A)


def frontiers(adj, cap, rubbling=False):
    """Each key is a minimal leaf vector. Each value is a witness tree."""
    assert cap >= 0
    F = [{unit(len(adj), i): i} if cap else {} for i in range(len(adj))]
    changed = True
    while changed:
        changed = False
        for i, neighbors in enumerate(adj):
            for a, b in combinations_with_replacement(neighbors, 2):
                if a != b and not rubbling:
                    continue
                for x, y in product(F[a], F[b]):
                    z = add(x, y)
                    if sum(z) > cap or any(le(w, z) for w in F[i]):
                        continue
                    for w in list(F[i]):
                        if le(z, w):
                            del F[i][w]
                    F[i][z] = (i, F[a][x], F[b][y])
                    changed = True
    return F


def solve(F, demand, piles):
    """Return a forest of witnesses, or None. Requires cap >= sum(piles)."""
    assert len(F) == len(piles) == len(demand)
    assert all(type(x) is int and x >= 0 for x in (*piles, *demand))
    roots = [i for i, d in enumerate(demand) for _ in range(d)]

    @lru_cache(None)
    def search(k, p):
        if k == len(roots):
            return ()
        for cost, tree in F[roots[k]].items():
            if le(cost, p):
                rest = search(k+1, tuple(x-y for x, y in zip(p, cost)))
                if rest is not None:
                    return (tree,) + rest
        return None
    return search(0, tuple(piles))


def lift(outer, inner, demand, rows):
    """Construct a sufficient two-phase certificate for a Cartesian product."""
    needs = [tuple(0 for _ in inner)]
    for j, d in enumerate(demand):
        for _ in range(d):
            needs = [add(x, y) for x, y in product(needs, inner[j])]
    for row_demands in product(needs, repeat=len(outer)):
        cols = tuple(zip(*row_demands))
        forests = [solve(outer, col, pile) for col, pile in zip(cols, rows, strict=True)]
        if all(f is not None for f in forests):
            return row_demands, forests
    return None


def compositions(n, m):
    if n == 1:
        yield (m,)
    else:
        for k in range(m+1):
            for tail in compositions(n-1, m-k):
                yield (k,)+tail


def check(adj, cap, rubbling):
    n = len(adj)
    F = frontiers(adj, cap, rubbling)

    def verify(t):
        if isinstance(t, int):
            return t, unit(n, t)
        i, x, y = t
        a, u = verify(x)
        b, v = verify(y)
        assert a in adj[i] and b in adj[i] and (a == b or rubbling)
        return i, add(u, v)

    for i, row in enumerate(F):
        for cost, tree in row.items():
            assert verify(tree) == (i, cost)

    @lru_cache(None)
    def direct(p, d):
        if le(d, p):
            return True
        for i, neighbors in enumerate(adj):
            for a, b in combinations_with_replacement(neighbors, 2):
                q = list(p)
                q[a] -= 1
                q[b] -= 1
                q[i] += 1
                if min(q) >= 0 and (rubbling or a == b) and direct(tuple(q), d):
                    return True
        return False

    count = 0
    thresholds = []
    for d in compositions(n, 2):
        largest = -1
        for m in range(cap+1):
            for p in compositions(n, m):
                ok = solve(F, d, p) is not None
                assert ok == direct(p, d)
                count += 1
                if not ok:
                    largest = m
        assert largest < cap
        thresholds.append(largest+1)
    return count, thresholds


if __name__ == "__main__":
    cases = {
        "cone over P3 plus leaf at apex": graph(5, [(0,i) for i in range(1,5)] + [(1,2),(2,3)]),
        "K5 minus two disjoint edges": graph(5, [(i,j) for i in range(5) for j in range(i) if (i,j) not in [(2,1),(4,3)]]),
    }
    for name, adj in cases.items():
        for r in [False, True]:
            print(name, "rubbling" if r else "pebbling", check(adj, 11, r))


    edge = graph(2, [(0, 1)])
    for r in [False, True]:
        F = frontiers(edge, 3, r)
        cert = lift(F, F, (1, 0), [(1, 0), (0, 2)])
        assert cert and cert[0] == ((1, 0), (0, 2))
        assert lift(F, F, (1, 0), [(1, 0), (0, 1)]) is None
    print("Adaptive square certificates verified")
```
