# Minimum adaptive prices on finite abelian groups

Let $G=\prod_j\mathbb Z/d_j$ with positive moduli, and $M$ their least common multiple, using $M=1$ for an empty product. A query of price $c_i\ge0$ has coefficients $u_{ij}\bmod d_j$ and returns the **whole** character reading
$$r_i(x)=\sum_j (M/d_j)u_{ij}x_j\bmod M.$$
An answer $a\in G$ is accepted when $x-a\in E$ for an explicitly given set $E$. Output the exact adaptive worst-case price, a fixed optimal query set and a decoder, or report impossibility.

**Result.** Set $s=\max(2,|E|)$. Given the distinct prime factors of $M$, the optimization takes
$$2^h s^{O(1+\log s)}\operatorname{poly}(N)$$
bit operations where $N$ is input length and $h$ is a computed number of tests removed to make the prime and test incidence graph a forest, maximized over eligible menus below. Prime validation by trial division costs extra. With one prime or a forest of incidences, $h=0$ regardless of the number of tests. The proofs are informal. Multi-valued readings are internal to the adapter, whose outer Engine interface makes a Boolean budget decision.

### 1. From adaptive transcripts to a finite search

On the all-zero transcript the selected characters have common kernel $H$. All of $H$ receives a single answer $a$, so $-a+H\subseteq E$. Conversely, suppose $t+H\subseteq E$. Solve the selected readings for any consistent $z$ and output $z-t$. Since $x-z\in H$, this answer succeeds. Repeated tests do not improve the price.

For each subgroup $H$ maintain its centers $C_H=\{t:t+H\subseteq E\}$. Start at the trivial subgroup. To extend $H$, consider a difference $v$ of two centers, taking either sign. Adjoin successive cosets $jv+H$ until a multiple returns to $H$. Intersect the current centers with $C_H-jv$ at each step. Stop if this intersection empties or the subgroup would exceed $|E|$. Deduplicate by the resulting subgroup. For any target $K$ with center $t$ extending $H$, every $v\in K$ is a difference of centers $t+v,t$ of $H$. Therefore all fitting subgroups are reached. Each extension at least doubles order and there are at most $|E|^2$ choices per node. Even for large moduli the inner loop needs at most $|E|+1$ coset attempts. Empty $E$ fails immediately.

### 2. Spanning with character rows

Fix a fitting $H$. Retain only rows zero on $H$. Identify a row with its scaled vector in $(\mathbb Z/M)^n$. Distinct vectors among these give distinct characters by evaluation at coordinate units. For a generated row subgroup $L$ the common kernel has size $|G|/|L|$. Indeed, sum $\exp(2\pi i\,r(x)/M)$ over $r\in L,x\in G$. Summing over $x$ gives $|G|$ since any nonzero row cancels by translating $x$. Summing over $r$ gives $|L|$ times the kernel size by the same cancellation. Thus equality with $H$ is equivalent to $|L|=|G|/|H|$.

For every prime $p\mid M$ reduce the scaled rows modulo the largest power $m_p$ of $p$ dividing $M$. Chinese remaindering splits the generated subgroup into the product of these projections, since multiplying by an integer equal to one on one component and zero elsewhere isolates that component. The required local orders are the corresponding primary parts of $|G|/|H|$. Each is an upper bound on the attainable order because the kernel contains $H$ and subgroup orders divide group orders. Therefore it suffices to meet the local targets simultaneously.

To compute an order modulo $m_p$, pick a nonzero entry whose gcd $d$ with $m_p$ is smallest. Every entry is divisible by $d$. Normalize the pivot to $d$ by multiplication by a unit, then clear its column in the other rows. The pivot row has order $m_p/d$ already in that column and all its entries are divisible by $d$. Its cyclic span intersects the remaining span trivially. Repeat and multiply the orders. This also solves consistent equations by applying the row operations to the readings and back substituting. Later pivot variables determine an equation $dy=b$ whose right side is divisible by $d$, since every entry of the pivot row is divisible by $d$ and consistent right sides share this property. Set free coordinates to zero. Combine local solutions by Chinese remaindering and reduce each coordinate modulo $d_j$, which preserves the readings.

### 3. A local optimization with forced tests

At a prime, suppose all eligible rows together attain the target and generate the finite abelian $p$-group $A$. A subset generating $B$ suffices precisely when it spans $A/pA$ modulo $pA$. Indeed $A=B+pA$ implies $A=B+p^j A$ successively, and a sufficiently high power annihilates $A$. Thus the local condition is ordinary linear spanning over $\mathbb F_p$, even for unequal prime powers.

Include mandatory and negative-cost rows. Start with every remaining allowed row and delete in decreasing nonnegative cost order whenever the target order survives. If initially infeasible, reject. Otherwise this minimizes cost. In the vector space modulo the forced span, a deletable row in a current optimum can be exchanged for an available row outside the span of the other basis vectors. Previously retained expensive rows were indispensable when considered and remain so, so the replacement costs no more. Induction preserves an optimum, and the final optional rows form a basis. The implementation uses just the order procedure above.

### 4. Shared prices across primes

Join tests to primes where their reduced row is nonzero. Ignore isolated tests. Add tests in order, retaining a test when its incident primes are in distinct current components and merging those components. Set aside all other tests. The retained incidence graph is a forest since each inserted star joins distinct trees. Enumerate the choices of buying the set-aside tests, counting them once and treating the purchased ones as forced at every prime.

Root each remaining tree at a prime. For each test, compute the minimum descendant cost with that test excluded or included. The test pays its price once when included, and receives the corresponding conditional optimum from each child prime. A prime receives its parent test as fixed present or absent and pays nothing for it. Among child tests, force those with impossible exclusion and give each other test its inclusion cost minus its exclusion cost. Adding all finite exclusion costs back is a common constant. The local optimization of Section 3 therefore minimizes the entire subtree price, including cases with negative differences. An impossible inclusion makes exclusion impossible as well because adding a test cannot destroy spanning. Disjoint descendant subtrees justify these recurrences by induction. The program stores actual selected sets and takes their unions.

This coupling can also encode weighted set cover. Take distinct prime cyclic coordinates and a test with coefficient one on each member of a set and zero elsewhere. With $E=\{0\}$, exactly the covers suffice. For example, private tests of price 2 on 50 such coordinates compete with a single joint test of price 17. The incidence graph is a tree and the exact price is 17. Factoring the local spans independently and adding separate prices would miss sharing.

### Checks and interface

Run `python test_character_readings.py` after extraction. The tests passed 1,256 comparisons against independent adaptive recursion, including all error sets for a menu on $\mathbb Z/4\times\mathbb Z/2$, and checked decoding everywhere on the feasible small inputs. They also passed 500 independent weighted cover comparisons on six prime components and the 50-prime example, including an Engine verification. These finite checks complement the proof. The verifier replays optimization.

Call `character_readings.register()` to add the character_readings atom. Its fields are kind, primes, moduli, tests, errors and budget. Give each test as a coefficient list and a nonnegative integer price. Use least nonnegative representatives for coefficients and errors. Moduli of one and empty products are allowed. The supplied distinct primes must cover the moduli. Extra primes are harmless. The internal budget applies to the character readings. A portfolio can assign its own external price to this Boolean question. Invoke solve directly for the optimum and pass decode the problem, its optimal plan and the integer readings in query order.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as Characters.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("Characters.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## character_readings.py

~~~python
"""Exact character readings on finite abelian groups."""
from itertools import combinations
from math import gcd, isqrt, prod, lcm
import engine


def nat(a):
    return type(a) is int and a >= 0


def prime(p):
    return nat(p) and p >= 2 and all(p%i for i in range(2,isqrt(p)+1))


def primary(m, p):
    t = 1
    while m % p == 0:
        m //= p
        t *= p
    return t


def recognizes(P):
    if type(P) is not dict or set(P) != {"kind", "primes", "moduli", "tests", "errors", "budget"}:
        return False
    B,D = P["primes"], P["moduli"]
    if (P["kind"]!="character_readings" or type(B) is not list or not all(map(prime,B))
            or len(set(B))!=len(B) or not nat(P["budget"]) or type(D) is not list
            or not all(nat(d) and d>0 and prod(primary(d,p) for p in B)==d for d in D)):
        return False

    def vector(a):
        return (type(a) is list and len(a)==len(D)
                and all(nat(x) and x<d for x,d in zip(a,D)))

    return (type(P["tests"]) is list and type(P["errors"]) is list
            and all(map(vector, P["errors"]))
            and all(type(t) is list and len(t)==2 and vector(t[0]) and nat(t[1])
                    for t in P["tests"]))


def bounds(P):
    return dict(law="primary dual generation", dimension=len(P["moduli"]),
                rows=len(P["tests"]), errors=len(P["errors"]))


def add(x, y, D, sign=1):
    return tuple((a+sign*b) % d for a,b,d in zip(x,y,D))


def flats(E, D):
    """All subgroups with a translate inside E."""
    if not E:
        return
    start = frozenset([(0,)*len(D)])
    stack, seen = [(start,E)], {start}
    while stack:
        H,C = stack.pop()
        yield H,min(C)
        for a,b in combinations(sorted(C),2):
            v = add(a,b,D,-1)
            if v in H:
                continue
            L,A,t = set(H),C,v
            while t not in H and A:
                if len(L)+len(H)>len(E):
                    A = set()
                    break
                L.update(add(h,t,D) for h in H)
                A = {z for z in A if add(z,t,D) in C}
                t = add(t,v,D)
            if A:
                K = frozenset(L)
                if K not in seen:
                    seen.add(K)
                    stack.append((K,A))


def dot(u, x, M):
    return sum(a*b for a,b in zip(u,x)) % M


def scale(u, D):
    M = lcm(*D)
    return [a*(M//d) for a,d in zip(u,D)]


def reduce_rows(A,M,rhs=None):
    """Over a prime power, return subgroup size and optionally one inverse image."""
    n = len(A[0]) if A else 0
    data = [(list(u),b) for u,b in zip(A,rhs if rhs is not None else [0]*len(A))]
    pivots, size = [], 1
    while data:
        d,i,j = min(((gcd(x,M),i,j) for i,(u,_) in enumerate(data)
                     for j,x in enumerate(u) if x), default=(M,0,0))
        if d == M:
            if any(b for _,b in data):
                raise ValueError("inconsistent readings")
            break
        u,b = data.pop(i)
        inv = pow(u[j]//d,-1,M)
        u,b = [(x*inv)%M for x in u], (b*inv)%M
        size *= M//d
        pivots.append((j,d,u,b))
        for i,(v,c) in enumerate(data):
            f = v[j]//d
            if f:
                data[i] = ([(y-f*x)%M for x,y in zip(u,v)], (c-f*b)%M)
    x = [0]*n
    if rhs is not None:
        for j,d,u,b in reversed(pivots):
            t = (b-dot(u,x,M)) % M
            if t % d:
                raise ValueError("inconsistent readings")
            x[j] = t//d
    return size,x


def split(P,rows,H):
    """Return primary goals, supports and a feedback set of tests."""
    D = P["moduli"]
    M = lcm(*D)
    B = [p for p in P["primes"] if M%p==0]
    goal = {p:primary(prod(D)//len(H),p) for p in B}
    small = {p:primary(M,p) for p in B}
    pieces = {p:[[x%small[p] for x in r] for r in rows] for p in B}
    links, cut, groups = {}, [], {p:p for p in B}
    for i,u in enumerate(rows):
        if any(dot(u,h,M) for h in H):
            continue
        support = [p for p in B if any(pieces[p][i])]
        if not support:
            continue
        reps = {groups[p] for p in support}
        if len(reps)<len(support):
            cut.append(i)
            continue
        root = min(reps)
        groups = {p:(root if g in reps else g) for p,g in groups.items()}
        links[i] = support
    return B,goal,small,pieces,links,cut


def forest(B,goal,small,pieces,links,forced,T):
    # A positive node is a prime, a negative one encodes a test index.
    adj = {p:[] for p in B}
    for i,S in links.items():
        adj[-i-1] = S
        for p in S:
            adj[p].append(-i-1)
    parent, roots, order = {}, [], []
    for p in B:
        if p in parent:
            continue
        parent[p] = None
        roots.append(p)
        stack = [p]
        while stack:
            v = stack.pop()
            order.append(v)
            for w in adj[v]:
                if w!=parent[v]:
                    parent[w] = v
                    stack.append(w)

    def cost(L):
        return sum(T[i][1] for i in L)

    def merge(parts):
        result = set()
        for L in parts:
            if L is None:
                return None
            result.update(L)
        return result

    state = {}
    for v in reversed(order):
        children = [w for w in adj[v] if w!=parent[v]]
        if v<0:
            for b in range(2):
                state[v,b] = merge([{-v-1} if b else set()]+[state[w,b] for w in children])
            continue
        if any(state[w,1] is None for w in children):
            return None
        diff = {w:cost(state[w,1])-cost(state[w,0])
                for w in children if state[w,0] is not None}
        removable = sorted((w for w in diff if diff[w]>=0),key=diff.get,reverse=True)
        for b in range(2):
            fixed = set(forced)
            if b and parent[v] is not None:
                fixed.add(-parent[v]-1)

            def full(L):
                A = [pieces[v][i] for i in sorted(fixed)] + [pieces[v][-w-1] for w in L]
                return reduce_rows(A,small[v])[0]==goal[v]

            chosen = set(children)
            if not full(chosen):
                state[v,b] = None
                continue
            for w in removable:
                if full(chosen-{w}):
                    chosen.remove(w)
            state[v,b] = merge(state[w,int(w in chosen)] for w in children)
    return merge([set(forced)]+[state[p,0] for p in roots])


def solve(P):
    if not recognizes(P):
        raise ValueError("invalid character problem")
    D,T = P["moduli"],P["tests"]
    rows = [scale(u,D) for u,_ in T]
    best, count, maxcut = None,0,0
    for H,a in flats(set(map(tuple,P["errors"])),D):
        count += 1
        B,goal,small,pieces,links,cut = split(P,rows,H)
        maxcut = max(maxcut,len(cut))
        for mask in range(1<<len(cut)):
            forced = [i for j,i in enumerate(cut) if mask>>j&1]
            L = forest(B,goal,small,pieces,links,forced,T)
            if L is None:
                continue
            cost = sum(T[i][1] for i in L)
            if best is None or cost<best["cost"]:
                best = dict(cost=cost, queries=sorted(L), shift=list(a), order=len(H))
    return dict(answer=best is not None and best["cost"]<=P["budget"],
                optimum=best, directions=count, max_cut=maxcut)


def decode(P, plan, readings):
    D,Q = P["moduli"],plan["queries"]
    M = lcm(*D)
    if len(readings)!=len(Q) or not all(nat(y) and y<M for y in readings):
        raise ValueError("bad readings")
    A = [scale(P["tests"][i][0],D) for i in Q]
    x = [0]*len(D)
    for p in P["primes"]:
        m = primary(M,p)
        if m==1:
            continue
        B = [[v%m for v in row] for row in A]
        local = reduce_rows(B,m,[y%m for y in readings])[1]
        weight = (M//m)*pow(M//m,-1,m)
        for j,t in enumerate(local):
            x[j] += weight*t
    return list(add(x,plan["shift"],D,-1))


def verify(P,R):
    try:
        return recognizes(P) and engine.canonical(solve(P))==engine.canonical(R)
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def register():
    import sys
    engine.MODULES["character_readings"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_character_readings.py

~~~python
"""Independent adaptive search and reconstruction checks."""
from functools import lru_cache
from itertools import product
from math import lcm
from random import Random
import engine
import character_readings as cr


def sample(D,T,E,budget=3):
    B = [p for p in range(2,max(D,default=1)+1) if cr.prime(p) and any(d%p==0 for d in D)]
    return dict(kind="character_readings",primes=B,moduli=D,tests=T,errors=E,budget=budget)


def check(P):
    D,T = P["moduli"],P["tests"]
    X = list(product(*(range(d) for d in D)))
    E = set(map(tuple,P["errors"]))
    M = lcm(*D)
    outputs = [{tuple((v-e)%d for v,e,d in zip(x,a,D)) for a in E} for x in X]
    readings = [[sum(a*b*(M//d) for a,b,d in zip(u,x,D))%M for u,_ in T] for x in X]

    @lru_cache(None)
    def visit(S):
        if set.intersection(*(outputs[i] for i in S)):
            return 0
        best = float("inf")
        for j,(_,price) in enumerate(T):
            cells = {}
            for i in S:
                cells.setdefault(readings[i][j],[]).append(i)
            if len(cells)>1:
                best = min(best,price+max(visit(tuple(v)) for v in cells.values()))
        return best

    optimum = visit(tuple(range(len(X))))
    r = cr.solve(P)
    assert cr.verify(P,r) and not cr.verify(P,dict(r,answer=not r["answer"]))
    assert r["answer"]==(optimum<=P["budget"])
    w = r["optimum"]
    assert (w["cost"] if w else float("inf"))==optimum,(P,r,optimum)
    if w:
        assert len(set(w["queries"]))==len(w["queries"])
        assert sum(T[i][1] for i in w["queries"])==w["cost"]
        for i in range(len(X)):
            a = cr.decode(P,w,[readings[i][j] for j in w["queries"]])
            assert tuple(a) in outputs[i]


if __name__=="__main__":
    cr.register()
    rng = Random(897)
    for _ in range(1000):
        D = rng.choice([[],[1],[2,4],[8],[3,3],[6,2],[6,3],[9,2],[12],[30],[2,2,2],[4,4],[5,5]])
        X = list(product(*(range(d) for d in D)))
        T = [[list(rng.choice(X)),rng.randrange(7)] for _ in range(rng.randrange(9))]
        E = [list(rng.choice(X)) for _ in range(rng.randrange(min(len(X)+2,11)))]
        check(sample(D,T,E))
    for mask in range(256):
        check(sample([4,2],[[[2,1],3],[[1,1],5],[[2,0],1],[[1,0],2]],
                     [[j//2,j%2] for j in range(8) if mask>>j&1]))
    for _ in range(500):
        D = [4,9,5,7,11,13]
        T = [[[rng.randrange(d) if rng.randrange(3)==0 else 0 for d in D],rng.randrange(10)]
             for _ in range(10)]
        T.append([[1]*len(D),19])
        P = sample(D,T,[[0]*len(D)])
        # Full product is cyclic here. Each prime must occur at full order.
        f = [2,3,5,7,11,13]
        covers = [sum(1<<j for j,p in enumerate(f) if u[j]%p) for u,c in T]
        dp = {0:0}
        for (_,c),h in zip(T,covers):
            for g,cost in list(dp.items()):
                dp[g|h] = min(dp.get(g|h,10**6),cost+c)
        w = cr.solve(P)["optimum"]
        assert w["cost"] == dp[63]
    D = [p for p in range(2,230) if cr.prime(p)]
    T = [[[int(i==j) for i in range(len(D))],2] for j in range(len(D))]
    T.append([[1]*len(D),17])
    P = sample(D,T,[[0]*len(D)],17)
    W = cr.solve(P)
    assert W["max_cut"]==0 and W["optimum"]["cost"]==17
    assert engine.verify(P,engine.solve(P))
    M = lcm(*D)
    x = [d-1 for d in D]
    assert cr.decode(P,W["optimum"],[sum(a*(M//d) for a,d in zip(x,D))%M])==x
    print("1256 adaptive and 500 cover checks passed. Star",len(D),"primes, price 17, cut 0.")
~~~
