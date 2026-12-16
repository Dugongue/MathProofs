# Unrestricted adaptive and fixed prices from one finite frontier

Consider finitely many hidden hypotheses, finitely many possible answers and finitely many question types. Each type admits a finite set of replies. For each reply specify its support, the hypotheses on which the reply is possible. Supports cover all hypotheses and **may overlap**. At each step an adversary may choose any reply consistent with the same hidden hypothesis.

A type may have infinitely many concrete offers. A predicate over the current field tower and auxiliary labels specifies the available nonnegative integer prices. All offers of one type have the same reply supports. There is no prescribed depth limit, and zero prices are allowed. A leaf is valid when one answer works on all remaining hypotheses.

**Result.** A single finite collection of families of path masks, computed without prices, determines both the optimal adaptive worst-case price and the optimal fixed list price for every assignment of prices and unavailability. It also decides the sharp additive cost of replacing adaptive policies by fixed lists. With offers in the language of TowerGame, the three worst-case quantities over all tower degrees have exact finite and eventually affine profiles on the prime characteristics.

## 1. The frontier

Represent sets of hypotheses and sets of types by separate bit masks. For an adaptive tree keep the family of sets of question types used on root-to-leaf paths. Whenever one mask is contained in another, retain only the larger one. For families $F,G$ put
$$F\preceq G \quad\Longleftrightarrow\quad
  \forall A\in F\ \exists B\in G\quad A\subseteq B.$$
Deleting dominated families means retaining the smaller family in this order. The relation preserves both the maximum path cost and the cost of the union in the weak inequality direction, for all nonnegative prices including infinity for an unavailable type.

For a nonempty current hypothesis set $S$ do the following.

1. If $S$ admits one common answer, return the single family containing just the empty path.
2. For each type form the distinct maximal nonempty intersections of $S$ with reply supports. Skip the type if any intersection equals $S$.
3. For each choice of one child family per retained intersection, collect all their path masks, insert the current type into every mask and retain only maximal masks. This gives a candidate family.
4. Return the undominated candidates. With no candidates the problem is impossible.

## 2. Why both objectives are exact

If a question permits a reply keeping all of $S$, replace that node by its continuation at this reply. The continuation works on all of $S$, and the replacement can only remove costs. This argument uses the permission for an adversary to choose a possible reply anew at each occurrence. After pruning, every question strictly reduces the hypothesis set on every branch. Thus depth at most the number of hypotheses minus one suffices. No type need recur on a path, since the previous reply to the same type remains available on the whole current cell. Even if termination is required only for each possible transcript, a finitely branching tree of unbounded depth would have an infinite branch by repeatedly choosing a child of unbounded depth. Its nested nonempty hypothesis sets have a common member, contradicting termination.

For nested reply cells a strategy for the larger works for the smaller. Thus it suffices to retain maximal intersections, reusing the chosen continuation for one containing cell on any omitted reply. Conversely any winning strategy supplies a continuation on each retained cell. Maximal path masks preserve the worst cost and the union. The preorder is preserved by adding a type to every path and by pooling child families. Induction now shows each retained family is realizable, and every winning strategy is dominated by a retained family after the indicated pruning.

At a fixed tower every available type has a least price by well-ordering. Replace all occurrences by one cheapest offer of that type without changing any reply support. Write its price as $c_i$ and let the price of an unavailable type be infinite. The exact adaptive optimum is
$$\min_F\max_{A\in F}\sum_{i\in A}c_i.$$
The exact fixed optimum is
$$\min_F\sum_{i\in\bigcup F}c_i.$$
Indeed, observing the entire union first permits simulation of the adaptive tree by using the stored reply whenever that type is reached. In the other direction, a fixed list is already an adaptive tree whose union is contained in the list. Pruning and passing to a dominating retained family cannot increase the union cost. Both empty minima are infinite. This proves the formulas without assumptions on which types are affordable.

## 3. Field-dependent offers and the gap

For each retained family existentially choose one available price and label tuple for every used type. Bound the sum on each path by $b$ in adaptive mode, or the single sum on the union in fixed mode. Disjoin over families. This yields budget predicates $A(b)$ and $S(b)$. For the gap use
$$\forall t\in\mathbb Z\quad A(t)\Rightarrow S(t+b).$$
Where a strategy exists, the least $b\ge0$ is the fixed optimum minus the adaptive optimum. Where neither strategy exists the implication is vacuous and the gap is taken as zero. This is the pointwise difference **before** taking worst cases over the two degrees.

For each objective quantify $n\ge1,L\ge3$ universally and apply PrimeMinimum. This gives the exact least uniform bound per prime, possibly infinite, and the least bound across all primes when one exists. The frontier and arithmetic proofs here are informal. The implementation checks reports by replaying the frontier and using the PrimeMinimum verifier.

## Examples

For three hypotheses and exact identification use the three types with support masks $(3,6),(5,6),(3,5)$, at unit cost. Each allows an ambiguous reply on some pair, so a single question cannot win. The first question leaves either of two pairs and a suitable second one separates that pair. Every fixed list needs all three types because each pair has only one type separating it. The optima are two and three despite overlapping reply supports.

For four hypotheses use masks $(3,12),(1,14),(4,11)$ with prices $1,p,p+1$. The sole frontier family has path masks $3,5$ in the type coordinates. The adaptive optimum is $p+2$, the fixed optimum $2p+2$ and the gap exactly $p$ for every prime.

## Interface and checks

Install tower_game.py and its dependencies from TowerGame. Use kind tariff_game, an integer worlds, a list accept of hypothesis masks (one per answer), a list menus and an objective adaptive, fixed or gap. Each menu has sorts for the offer variables, a list supports of hypothesis masks and an offer predicate in the named syntax of TowerGame. Its variables are q0, q1 and so on with price c. Prices are constrained to be nonnegative. Hypothesis and type bits start at zero. The result contains the frontier and a PrimeMinimum price report.

The method is finite but the frontier can be large. Run python test_tariff_game.py after extraction. Nine profiles passed including the two examples, offers depending on square roots and an orbit capacity condition. Another 1,200 trials with random support patterns and tariffs compared both formulas to direct minimax and exhaustive fixed-subset searches, including unavailable and zero-price types.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as TariffGame.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("TariffGame.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## tariff_game.py

~~~python
"""Unrestricted finite hypothesis games with field-dependent tariffs."""
from functools import lru_cache,reduce
from itertools import product
from operator import or_
import engine
import prime_minimum as pm
import tower_game as tg
from tower_game import both,either,neg,need


def union(rows):
    return reduce(or_,rows,0)


def maximal(rows):
    pool = set(rows)
    return tuple(sorted(x for x in pool if not any(x!=y and x&y==x for y in pool)))


def below(F,G):
    return all(any(x&y==x for y in G) for x in F)


def reduce_pool(pool):
    keep = []
    for F in sorted(set(pool)):
        if any(below(G,F) for G in keep):
            continue
        keep = [G for G in keep if not below(F,G)]
        keep.append(F)
    return tuple(keep)


def frontier(N,accept,menus):
    @lru_cache(None)
    def visit(S):
        if any(S&A==S for A in accept):
            return ((0,),)
        pool = []
        for i,menu in enumerate(menus):
            children = maximal(S&R for R in menu["supports"] if S&R)
            if S in children:
                continue
            for group in product(*(visit(T) for T in children)):
                pool.append(maximal(path|(1<<i) for F in group for path in F))
        return reduce_pool(pool)
    return visit((1<<N)-1)


def parse(P):
    need(type(P) is dict and set(P)=={"kind","worlds","accept","menus","objective"}
         and P["kind"]=="tariff_game" and P["objective"] in ("adaptive","fixed","gap"))
    n,A,Q = P["worlds"],P["accept"],P["menus"]
    need(type(n) is int and n>0 and type(A) is list and type(Q) is list)
    full = (1<<n)-1
    need(all(type(x) is int and 0<=x<=full for x in A))
    for menu in Q:
        need(type(menu) is dict and set(menu)=={"sorts","supports","offer"})
        sorts,supports = menu["sorts"],menu["supports"]
        need(type(sorts) is list and all(s in ("+","*","root","int") for s in sorts))
        need(type(supports) is list and all(type(x) is int and 0<=x<=full for x in supports)
             and union(supports)==full)
        tg.template(menu["offer"],("int",)+tuple(sorts),
                    {**tg.names(q=range(1,len(sorts)+1)),"c":0})
    return frontier(n,A,Q)


def circuit(P,pool,fixed,bound):
    if fixed:
        pool = reduce_pool((union(F),) for F in pool)
    def plan(F):
        used = [j for j in range(len(P["menus"])) if (union(F)>>j)&1]

        def build(E,cost):
            tests = []
            for j,c in zip(used,cost):
                menu = P["menus"][j]
                def offer(G,q):
                    return tg.template(menu["offer"],G,{**tg.names(q=q),"c":c})
                tests.append(tg.bind("exists",E,menu["sorts"],offer))
                tests.append(["integer",[">=",{"u"+str(c):1},0]])
            for mask in F:
                row = {"u"+str(c):1 for j,c in zip(used,cost) if (mask>>j)&1}
                row.update({x:-1 for x in bound})
                tests.append(["integer",["<=",row,0]])
            return both(*tests)
        return tg.bind("exists",(),["int"]*len(used),build)
    return either(*(plan(F) for F in pool))


def compile_game(P):
    pool = parse(P)
    objective = P["objective"]
    if objective=="gap":
        adaptive = circuit(P,pool,False,["limit"])
        fixed = circuit(P,pool,True,["limit","b"])
        f = ["integer_forall","limit",either(neg(adaptive),fixed)]
    else:
        f = circuit(P,pool,objective=="fixed",["b"])
    return [list(F) for F in pool],dict(kind="prime_minimum",formula=f,
                                         prefix=[["forall","n"],["forall","L"]])


def recognizes(P):
    try:
        parse(P)
        return True
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def bounds(P):
    return dict(law="path mask frontier",depth=P["worlds"]-1)


def solve(P):
    pool,Q = compile_game(P)
    price = pm.solve(Q)
    return dict(answer=price["answer"],frontier=pool,price=price)


def verify(P,R):
    try:
        pool,Q = compile_game(P)
        return (type(R) is dict and set(R)=={"answer","frontier","price"} and
                engine.canonical(pool)==engine.canonical(R["frontier"]) and
                R["answer"] is R["price"]["answer"] and pm.verify(Q,R["price"]))
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def register():
    import sys
    engine.MODULES["tariff_game"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_tariff_game.py

~~~python
from random import Random
from functools import lru_cache
from math import inf
import tariff_game as game
import prime_minimum as pm
import engine


def price(k,a=0):
    return ["integer",["=",{"c":1,"p":-a},k]]


def check(P,objective,fn,status):
    P = dict(P,objective=objective)
    R = game.solve(P)
    print(R["frontier"],R["price"]["status"],flush=True)
    assert game.verify(P,R) and R["price"]["status"]==status
    for p in (2,3,5,7,11,13,17,19,29,43,73,101):
        assert pm.value(R["price"],p)==fn(p),(p,R)
    R["frontier"].append([0])
    assert not game.verify(P,R)
    return P


def direct():
    rng = Random(103)
    for _ in range(300):
        n,m = rng.randrange(1,6),rng.randrange(1,6)
        full = (1<<n)-1
        A = [rng.randrange(full+1) for _ in range(2)]+[1<<i for i in range(n)]
        Q = []
        for i in range(m):
            parts = [rng.randrange(full+1) for _ in range(3)]
            parts.append(full^game.union(parts))
            Q.append(dict(supports=parts))
        pool = game.frontier(n,A,Q)
        for _ in range(4):
            costs = [rng.choice([0,1,2,5,inf]) for _ in Q]

            def charge(mask):
                return sum(c for j,c in enumerate(costs) if mask>>j&1)

            def solved(S):
                return any(S&a==S for a in A)

            @lru_cache(None)
            def best(S):
                if solved(S):
                    return 0
                v = inf
                for i,menu in enumerate(Q):
                    parts = [S&r for r in menu["supports"]]
                    if S not in parts:
                        v = min(v,costs[i]+max(best(t) for t in parts))
                return v

            def scan(S,mask):
                if solved(S):
                    return True
                if not mask:
                    return False
                bit = mask&-mask
                return all(scan(S&r,mask^bit) for r in Q[bit.bit_length()-1]["supports"])

            x = min((max(map(charge,F)) for F in pool),default=inf)
            y = min((charge(game.union(F)) for F in pool),default=inf)
            assert x==best(full)
            assert y==min((charge(t) for t in range(1<<m) if scan(full,t)),default=inf)


if __name__=="__main__":
    game.register()
    P = dict(kind="tariff_game",worlds=3,accept=[1,2,4],
             menus=[dict(sorts=[],supports=s,offer=price(1)) for s in ([3,6],[5,6],[3,5])])
    Q = check(P,"adaptive",lambda p:2,"bounded")
    assert engine.verify(Q,engine.solve(Q))
    check(P,"fixed",lambda p:3,"bounded")
    check(P,"gap",lambda p:1,"bounded")
    T = dict(kind="tariff_game",worlds=4,accept=[1,2,4,8],
             menus=[dict(sorts=[],supports=s,offer=f) for s,f in
             zip(([3,12],[1,14],[4,11]),(price(1),price(0,1),price(1,1)))])
    check(T,"adaptive",lambda p:p+2,"unbounded")
    check(T,"fixed",lambda p:2*p+2,"unbounded")
    check(T,"gap",lambda p:p,"unbounded")
    square = ["mon",{"q0":2},-1]
    U = dict(kind="tariff_game",worlds=2,accept=[1,2],
             menus=[dict(sorts=["*"],supports=[1,2],offer=["or",price(5),["and",price(0),square]])])
    check(U,"adaptive",lambda p:0 if p==2 or p%4==1 else 5,"bounded")
    U["menus"][0]["offer"] = ["and",price(0),square]
    check(U,"fixed",lambda p:0 if p==2 or p%4==1 else None,"infeasible")
    cap = ["forall","+","t",["forall","*","s",["capacity",2,"t","s"]]]
    U["menus"][0] = dict(sorts=["root"],supports=[1,2],offer=["or",price(5),
        ["and",price(0),["lin",{"q0":1},0],["mon",{"q0":1},1],cap]])
    check(U,"adaptive",lambda p:0 if p>=11 else 5,"bounded")
    direct()
    print("Nine profiles and 1200 independent adaptive and static comparisons passed.")
~~~
