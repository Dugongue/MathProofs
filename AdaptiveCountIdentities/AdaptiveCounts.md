# Adaptive answers certified by identities of counts and densities

A hidden parameter $x$ is an arbitrary legal tuple of natural numbers. A question tests an automatic predicate of $x$. Each proposed answer comes with a list of polynomial identities in exact cardinalities and box densities of parameterized sets. A leaf succeeds if every identity for its answer holds at the actual parameter.

**Result.** The solver decides whether all the quantities are defined everywhere on the domain, and in that case computes the minimum worst-case price of an adaptive answer. It uses a finite set of actual parameter tuples. The same sample works for every tree built from the menu, including trees chosen after sampling. The reduction below is informal. Its finite length theorem for linear representations is formalized separately in Lean as UEWordCutoff.budgetCutoff.

### A length bound independent of the tree

Let a state $v_w$ for each word be obtained by successive linear maps on a $D$-dimensional vector space. Suppose that for every question $q$ there is a linear mask $P_q$ which sends $v_w$ to itself on true replies and to zero on false replies. Assume a linear residual for each answer which vanishes exactly when the answer is valid on a legal word, and vanishes on every illegal word.

For a fixed tree, the residual after following the actual replies is a linear function of $v_w$. Indeed the two child residuals $f,g$ combine as
$$f+(g-f)P_q.$$
This argument works component by component for several simultaneous equalities, padding by zero as necessary. The spans of states reached by words of length less than $j$ start at zero. If two consecutive spans agree the common space contains the initial state and is invariant under every letter, so it contains all states. Otherwise strict dimension growth fills the space by $j=D$. A linear residual vanishes on all words exactly when it vanishes on those of length less than $D$. For $D=0$ all residuals vanish identically. Reversing words exchanges appending and prepending letters, so the same bound applies to either convention.

### Realizing the masks

Use the Fibers and Density procedures to detect infinite count fibers and missing densities. If a required quantity is undefined anywhere, the solver reports a parameter witness and rejects the instance. Otherwise each quantity has a rational linear representation over synchronous digit words. Products use tensor products. Take the direct sum of the monomial representations and the legal-domain indicator. On illegal inputs each monomial output is zero, including the empty product represented by the legal-domain indicator.

Build a deterministic automaton for the tuple of sensor replies and the legality bit. Tensor its state indicator with the monomial state. Letter transitions preserve the form of a single occupied block indexed by the deterministic state. Each question mask keeps exactly the blocks giving a positive reply. A polynomial equality is tested by the corresponding linear combination of the monomial outputs summed over blocks. This realizes the length theorem even when the individual equality's zero set has no given finite automaton.

### Sampling and optimization

Traverse words breadth first. Keep an independent basis of tensor rows separately for each deterministic state. Expand only words that increase this basis. Closure under letter transitions shows that all reachable rows lie in the resulting spans. For each legal sensor bit pattern, additionally keep a basis of monomial value vectors from the retained words. The final domain-indicator coordinate of value one ensures that a nonempty cell survives even when all user-specified monomials vanish there.

Every linear combination vanishes on the whole cell if and only if it vanishes on that cell's basis. Thus the admissible outputs of a cell are the answers satisfying all their residuals on the basis. Feed these cells to the Engine's finite adaptive planner, retaining disabled questions as unavailable. A tree sees identical replies throughout any single cell, so this transformation preserves every strategy and price in both directions. Intermediate tensor dimensions and the finite adaptive search can still be large.

### Example

Let $A(n)$ count the integers $t<n$ and $B(n)$ count the nonnegative $q$ with $4q\le n$. Select one of four answers $i$ for which
$$4-i+A(n)-4B(n)=0.$$
An answer is correct exactly when $i$ is the residue of $n$ modulo 4. Offer the three unit-price tests asking whether that residue is less than 1, 2 or 3. Querying the middle threshold first and one remaining threshold conditionally costs 2. Any fixed list needs all three since adjacent residues differ on just one threshold. The solver checks the optimum over all natural $n$.

### Interface and checks

Install the modules of Cartier, Algebraic, Fibers and Density and call `adaptive_fibers.register()`. Use the box_identities input of Density with kind adaptive_fibers. Replace claim and prices by three fields.

* queries maps each name to a pair of nonnegative price or null, and a digit formula in the parameter variables. Null disables a question.
* answers maps each answer name to a nonempty list of integer coefficient rows, one for each required zero identity on the terms.
* budget is a nonnegative integer maximum for the internal observation tree.

The output uses sorted question names for sample bit positions. Each reported sample has the parameter tuple, the bits and a vector of rational numerator-denominator pairs ending in the extra domain indicator. A null optimum means that the available menu cannot solve the task. The verifier recomputes the result and the planner checks the tree's price and coverage.

After extraction run `python test_adaptive_fibers.py`. Tests passed the residue example and 60 variants with different moduli, prices and disabled queries against the full finite residue model, plus a mixed Pascal density and count identity and an infinite-fiber rejection.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as AdaptiveCounts.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("AdaptiveCounts.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## adaptive_fibers.py

~~~python
"""Adaptive tests for polynomial equalities between counts and densities."""
from collections import deque
from math import prod
import box_identities as bi
import cartier_logic as cl
import fiber_basis as fb
import engine


def parse(P):
    cl.require(type(P) is dict and set(P)=={"kind","prime","precision","series","parameters",
               "domain","fibers","terms","modes","queries","answers","budget"}
               and P["kind"]=="adaptive_fibers" and type(P["queries"]) is dict
               and type(P["answers"]) is dict and P["answers"] and cl.nat(P["budget"])
               and type(P["terms"]) is list and type(P["fibers"]) is list)
    Q = {k:P[k] for k in ("prime","precision","series","parameters","domain","fibers","terms","modes")}
    n = len(P["terms"])
    Q.update(kind="box_identities",claim=[0]*n,prices=[0]*n)
    for key,v in P["answers"].items():
        cl.require(cl.name(key) and type(v) is list and v and all(
            type(row) is list and len(row)==n and all(type(x) is int for x in row) for row in v))
    bi.parse(Q)
    queries = P["queries"]
    for k,v in queries.items():
        cl.require(cl.name(k) and type(v) is list and len(v)==2
                   and (v[0] is None or cl.nat(v[0])))
    Q["fibers"] = list(P["fibers"])+[[[],queries[k][1]] for k in sorted(queries)]
    Q["modes"] = list(P["modes"])+["count"]*len(queries)
    return bi.parse(Q)


def sample(modules,terms,automaton,p,n):
    T,Y = automaton
    todo = deque([([{0:1} for _ in modules],0,(0,)*n,1)])
    reached = [{} for _ in T]
    cells,samples = {},[]
    while todo:
        V,i,x,m = todo.popleft()
        if not fb.insert(reached[i],fb.tensor_row(V,terms)):
            continue
        if Y[i][0]:
            class_bits = Y[i][1:]
            values = [sum(a*z[j] for j,a in v.items()) for v,(_,z) in zip(V,modules)]
            row = [prod(values[j] for j in inds) for inds in terms]
            basis = cells.setdefault(class_bits,{})
            if fb.insert(basis,dict(enumerate(row))):
                samples.append([list(x),list(class_bits),list(map(bi.encode,row))])
        for d in range(p**n):
            W = [fb.move(v,M[d]) for v,(M,_) in zip(V,modules)]
            y = tuple(a+m*b for a,b in zip(x,fb.digits(d,n,p)))
            todo.append((W,T[i][d],y,m*p))
    return cells,samples,sum(map(len,reached))


def planning(P,cells):
    keys = sorted(P["queries"])
    tests = [P["queries"][k][0] for k in keys]
    game = engine.Profile.from_tests(keys,tests,sorted(P["answers"]))
    for i,(bits,basis) in enumerate(cells.items()):
        game.worlds |= 1<<i
        for j,x in enumerate(bits):
            game.bits[j] |= int(x)<<i
        for name,eqs in P["answers"].items():
            if all(sum(row[j]*x for j,x in v.items())==0 for row in eqs for v in basis.values()):
                game.ok[name] |= 1<<i
    if game.cell_failure(game.available) is not None:
        return None,None
    cost,tree = game.optimize()
    if game.check_plan(tree,game.worlds)!=cost:
        raise ArithmeticError("plan mismatch")
    return cost,tree


def solve(P):
    C,envs,F = parse(P)
    p,n = P["prime"],len(envs[0])
    domain = C.formula(F[0],envs[0])
    modules = [fb.linear(domain,p,n,0)[0]]
    for i,mode in enumerate(P["modes"]):
        env = envs[i+1]
        h = len(env)-n
        T,Y = domain
        lifted = [tuple(j for j in row for _ in range(p**h)) for row in T],Y
        A = cl.combine([lifted,C.formula(F[i+1],env)],len(env),p,all)
        build = bi.density if mode=="density" else fb.linear
        M,w = build(A,p,n,h)
        if w is not None:
            return dict(answer=False,undefined=i,witness=w)
        modules.append(M)
    sensors = [C.formula(f,envs[0]) for f in F[len(modules):]]
    machine = cl.combine([domain]+sensors,n,p,lambda outputs:outputs)
    # The constant legal indicator preserves the existence of zero-valued cells.
    terms = [[i+1 for i in term] if term else [0] for term in P["terms"]]
    cells,samples,rank = sample(modules,terms+[[0]],machine,p,n)
    eqs = {name:[row+[0] for row in rows] for name,rows in P["answers"].items()}
    cost,tree = planning(dict(P,answers=eqs),cells)
    return dict(answer=cost is not None and cost<=P["budget"],optimum=cost,tree=tree,
                rank=rank,cells=len(cells),samples=samples)


def recognizes(P):
    try:
        parse(P)
        return True
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def bounds(P):
    return dict(law="linear masks on digit words",queries=len(P["queries"]))


def verify(P,R):
    try:
        return engine.canonical(solve(P))==engine.canonical(R)
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def register():
    import sys
    engine.MODULES["adaptive_fibers"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_adaptive_fibers.py

~~~python
from random import Random
import adaptive_fibers as af
import engine


def problem(m):
    queries = {}
    for i in range(1,m):
        queries[str(i)] = [1,["exists","q",["and",["le",{"n":1,"q":-m},i-1],
                                                  ["le",{"n":-1,"q":m},0]]]]
    return dict(kind="adaptive_fibers",prime=2,precision=1,series={},parameters=["n"],domain=True,
                fibers=[[["t"],["le",{"t":1,"n":-1},-1]],
                        [["q"],["le",{"q":m,"n":-1},0]]],modes=["count","count"],
                terms=[[],[0],[1]],queries=queries,
                answers={str(i):[[m-i,1,-m]] for i in range(m)},budget=2)


def compare(p):
    m = len(p["answers"])
    names = sorted(p["queries"])
    prices = [p["queries"][k][0] for k in names]
    game = engine.Profile.from_tests(names,prices,list(p["answers"]))
    game.worlds = (1<<m)-1
    game.bits = [(1<<int(i))-1 for i in names]
    game.ok = {str(j):1<<j for j in range(m)}
    optimum = game.optimize()[0] if game.cell_failure(game.available) is None else None
    r = af.solve(p)
    assert r["optimum"]==optimum
    assert r["answer"]==(optimum is not None and optimum<=p["budget"])
    if optimum is not None:
        assert game.check_plan(r["tree"],game.worlds)==optimum
    return r


if __name__=="__main__":
    af.register()
    p = problem(4)
    r = compare(p)
    assert r["optimum"]==2 and r["tree"]["ask"]=="2"
    assert engine.verify(p,engine.solve(p))
    assert not af.verify(p,dict(r,optimum=3))
    rng = Random(729)
    for i in range(60):
        q = problem(rng.randrange(1,8))
        for pair in q["queries"].values():
            pair[0] = rng.choice([0,1,2,3,None])
        compare(q)
    B = dict(arity=2,num=[[1,0,0]],den=[[1,0,0],[-1,1,0],[-1,0,1]])
    P = dict(p,series={"B":B},fibers=[[["j"],["coef","B",["n","j"],[1]]],
             [["i","j"],["and",["eq",{"n":1,"i":-1,"j":-1},0],["coef","B",["i","j"],[1]]]]],
             modes=["density","count"],terms=[[],[0,1]],queries={},answers={"a":[[1,-1]]})
    assert af.solve(P)["optimum"]==0
    assert af.solve(dict(P,modes=["count","count"]))["undefined"]==0
    print("61 full residue comparisons and mixed density/count checks passed.")
~~~
