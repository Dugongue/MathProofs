# Implementation for branching rules

Use Python 3.11 or later with the standard library, the modules from [EngineArithmetic](../EngineArithmetic/Source.md) and orbits.py from [guarded orbits](../GuardedOrbitQueries/Source.md). Keep these together. Run `python test_branch.py` for the examples. Import `branch` to register the new atom. Call `branch.solve(p)` and `branch.verify(p,result)`. Verification replays the certificate and recomputes the finite optimum. The external portfolio pays its own price for the Boolean decision.

The example constructors `fractions()` and `harder()` return complete inputs. The kind is `branching`. Give positive integers `dimension` and `sorts`. Sorts are numbered from zero and sort zero is the root. Each row of `rules` lists the output sort, the list of child sorts, the guard, the common denominator and the coordinate numerators. Polynomial variables are the child coordinates in order followed by the parameter. Constants are integers or rational strings. Otherwise a polynomial is a list of monomials, each a coefficient followed by one nonnegative exponent per variable.

For `queries` use a dictionary from names to pairs of nonnegative cost and sensor polynomial in root coordinates. A null cost disables a sensor. For `answers` use a nonempty dictionary from names to polynomials in root coordinates required to vanish. The `budget` is a nonnegative integer. The decision requires binary sensors and existence of an affordable plan. The status distinguishes nonbinary sensors, impossible tasks and tasks with a finite price. An empty root set gives a vacuous price of zero.

To compute a reusable sample without planning, unpack `n,s,rules = branch.layout(p)[:3]`. For any nonnegative degree b, use `proof = branch.certify(n,s,rules,b)` and `points = branch.replay(n,s,rules,b,proof)`. Intermediate spaces can be much larger than the final sample.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['branch.py', 'test_branch.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## branch.py

~~~python
"""Exact bounded-degree evaluation spaces for rational tree grammars."""
from itertools import product, count
from math import prod, comb
from fractions import Fraction as F
from functools import lru_cache
import engine
from orbits import need, nat, add, mul, power, poly, lead, const, value, encode


def scale(v, c):
    return {i:c*a for i,a in v.items()} if c else {}


def normal(v, rows):
    fixed = {}
    while v:
        i = lead(v)
        if i in rows:
            v = add(v,scale(rows[i],-v[i]))
        else:
            fixed[i] = v[i]
            v = v.copy()
            del v[i]
    return fixed


def insert(rows, v):
    v = normal(v,rows)
    if v:
        i = lead(v)
        rows[i] = scale(v,1/v[i])
        return True
    return False


@lru_cache(None)
def mons(n,d):
    if d<0:
        return ()
    if n==0:
        return ((),)
    return tuple((i,)+m for i in range(d+1) for m in mons(n-1,d-i))


def mon(i):
    return {i:F(1)}


def degree(a):
    return max(map(sum,a),default=0)


def shifted(n, basis, cap):
    rows = {}
    for p in reduce_space(basis).values():
        for m in mons(n,cap-degree(p)):
            insert(rows,mul(mon(m),p))
    return rows


def mod_block(f,start,n,rows):
    # Take normal forms in a single child, holding all other powers fixed.
    fibers = {}
    for i,c in f.items():
        key = i[:start]+i[start+n:]
        fibers.setdefault(key,{})[i[start:start+n]] = c
    out = {}
    for key,v in fibers.items():
        for j,c in normal(v,rows).items():
            out[key[:start]+j+key[start:]] = c
    return out


def pull_table(n,d,rule,exps):
    _,children,g,h,us = rule
    r = n*len(children)+1
    gh = mul(g,h)
    out = {}
    for i in exps:
        a = mul(gh,power(h,d-sum(i),r))
        for k,u in zip(i,us):
            a = mul(a,power(u,k,r))
        out[i] = a
    return out


def linear(f,images):
    v = {}
    for i,c in f.items():
        v = add(v,scale(images[i],c))
    return v


def kernel(vectors,images):
    pivots, basis = {}, []
    for f in vectors:
        v = linear(f,images)
        while v:
            i = lead(v)
            if i not in pivots:
                pivots[i] = (scale(v,1/v[i]),scale(f,1/v[i]))
                break
            u,w = pivots[i]
            f = add(f,scale(w,-v[i]))
            v = add(v,scale(u,-v[i]))
        else:
            basis.append(f)
    return basis


def cap_for(table,j,n):
    return max((sum(i[j*n:j*n+n]) for v in table.values() for i in v),default=0)


def images(n,rule,table,spaces):
    imgs = table
    for j,c in enumerate(rule[1]):
        rows = shifted(n,spaces[c],cap_for(table,j,n))
        imgs = {m:mod_block(v,j*n,n,rows) for m,v in imgs.items()}
    return imgs


def upper(n,s,rules,d,exps):
    spaces = [[mon(i) for i in exps] for _ in range(s)]
    tables = [pull_table(n,d,r,exps) for r in rules]
    while True:
        changed = False
        for r,t in zip(rules,tables):
            a = r[0]
            if not spaces[a]:
                continue
            new = kernel(spaces[a],images(n,r,t,spaces))
            if len(new)<len(spaces[a]):
                spaces[a] = new
                changed = True
        if not changed:
            return spaces


def make(rule,children,t):
    _,_,g,h,us = rule
    x = tuple(v for child in children for v in child)+(F(t),)
    den = value(h,x)
    if den and value(g,x):
        return tuple(value(u,x)/den for u in us)
    return None


def evaluate(x,exps):
    return {i:c for i in exps if (c:=prod(v**j for j,v in zip(i,x)))}


def lower(n,s,rules,d,exps):
    samples, ranks, proof = [[] for _ in range(s)],[{} for _ in range(s)],[]
    seen = set()
    while True:
        before = len(proof)
        for k,r in enumerate(rules):
            a,cs,g,h,us = r
            cap = lambda p:max((i[-1] for i in p),default=0)
            bound = cap(g)+cap(h)+d*max(map(cap,[h,*us]))
            for items in product(*(samples[c] for c in cs)):
                ids = tuple(i for i,_ in items)
                if (k,ids) in seen:
                    continue
                seen.add((k,ids))
                for t in range(bound+1):
                    x = make(r,[x for _,x in items],t)
                    if x is not None and insert(ranks[a],evaluate(x,exps)):
                        samples[a].append((len(proof),x))
                        proof.append([k,list(ids),t])
        if before==len(proof):
            return proof,samples


def reduce_space(sp):
    rows = {}
    for f in sp:
        insert(rows,f)
    return rows


def exact_at(n,s,rules,d,b):
    exps = mons(n,d)
    proof, samples = lower(n,s,rules,d,exps)
    spaces = upper(n,s,rules,d,exps)
    rows = reduce_space(spaces[0])
    small = mons(n,b)
    rank = {}
    for _,x in samples[0]:
        insert(rank,evaluate(x,small))
    if len(rank)+sum(i in rows for i in small)==len(small):
        return dict(degree=d,derivations=proof,
                    identities=[[encode(v) for v in sp] for sp in spaces])


def certify(n,s,rules,b):
    for d in count(b):
        cert = exact_at(n,s,rules,d,b)
        if cert is not None:
            return cert


def replay(n,s,rules,b,cert):
    need(type(cert) is dict and set(cert)=={"degree","derivations","identities"})
    d = cert["degree"]
    need(nat(d) and d>=b)
    spaces = cert["identities"]
    need(type(spaces) is list and len(spaces)==s and all(type(v) is list for v in spaces))
    spaces = [[poly(n,v) for v in sp] for sp in spaces]
    need(all(degree(p)<=d for sp in spaces for p in sp))
    for r in rules:
        targets = spaces[r[0]]
        exps = {i for v in targets for i in v}
        table = pull_table(n,d,r,exps)
        reduced = images(n,r,table,spaces)
        need(all(not linear(v,reduced) for v in targets))
    deriv = cert["derivations"]
    need(type(deriv) is list)
    history, points, rank = [],[],{}
    small = mons(n,b)
    for row in deriv:
        need(type(row) is list and len(row)==3)
        k,ids,t = row
        need(nat(k) and k<len(rules) and type(ids) is list and nat(t))
        need(all(nat(i) and i<len(history) for i in ids))
        r = rules[k]
        need([history[i][0] for i in ids]==r[1])
        x = make(r,[history[i][1] for i in ids],t)
        need(x is not None)
        history.append((r[0],x))
        if r[0]==0 and insert(rank,evaluate(x,small)):
            points.append(x)
    rows = reduce_space(spaces[0])
    need(len(points)+sum(i in rows for i in small)==len(small))
    return points


def layout(p):
    need(type(p) is dict and set(p)=={"kind","dimension","sorts","rules","queries","answers","budget"})
    n,s = p["dimension"],p["sorts"]
    need(p["kind"]=="branching" and nat(p["budget"]) and nat(n) and n and nat(s) and s)
    need(type(p["rules"]) is list)
    rules = []
    for row in p["rules"]:
        need(type(row) is list and len(row)==n+4)
        a,cs,*fs = row
        need(nat(a) and a<s and type(cs) is list and all(nat(c) and c<s for c in cs))
        g,h,*us = [poly(n*len(cs)+1,f) for f in fs]
        rules.append((a,cs,g,h,us))
    q,a = p["queries"],p["answers"]
    need(type(q) is dict and type(a) is dict and a)
    need(all(type(k) is str and k for k in [*q,*a]))
    bits,costs = [],[]
    for k in sorted(q):
        r = q[k]
        need(type(r) is list and len(r)==2 and (r[0] is None or nat(r[0])))
        costs.append(r[0])
        bits.append(poly(n,r[1]))
    answers = {k:poly(n,a[k]) for k in sorted(a)}
    degs = list(map(degree,bits))
    b = max(2*max(degs,default=0),sum(degs)+max(map(degree,answers.values())))
    return n,s,rules,b,bits,costs,answers


def recognizes(p):
    try:
        layout(p)
        return True
    except (TypeError,ValueError,KeyError,ArithmeticError):
        return False


def bounds(p):
    n,s,_,b,*_ = layout(p)
    return dict(law="bounded-degree samples of rational grammars",degree=b,
                max_worlds=comb(n+b,n),sorts=s)


def game(p,cert):
    n,s,rules,b,bits,costs,answers = layout(p)
    points = replay(n,s,rules,b,cert)
    g = engine.Profile.from_tests(sorted(p["queries"]),costs,answers)
    for j,x in enumerate(points):
        g.worlds |= 1<<j
        for i,f in enumerate(bits):
            bit = value(f,x)
            if bit not in (0,1):
                return None
            if bit:
                g.bits[i] |= 1<<j
        for k,a in answers.items():
            if not value(a,x):
                g.ok[k] |= 1<<j
    return g


def result(p,cert):
    g = game(p,cert)
    out = dict(answer=False,certificate=cert)
    if g is None:
        return dict(out,status="nonbinary")
    if g.cell_failure(g.available) is not None:
        return dict(out,status="impossible")
    price,tree = g.optimize()
    need(g.check_plan(tree,g.worlds)==price)
    return dict(out,status="priced",answer=price<=p["budget"],price=price,tree=tree)


def solve(p):
    return result(p,certify(*layout(p)[:4]))


def verify(p,r):
    try:
        return engine.canonical(r)==engine.canonical(result(p,r["certificate"]))
    except (TypeError,ValueError,IndexError,KeyError,ArithmeticError,RecursionError):
        return False


engine.MODULES["branching"] = __import__(__name__,fromlist=["solve"])
~~~

## test_branch.py

~~~python
import branch as b
import engine
import json
from copy import deepcopy
from random import Random


def check(p):
    r = json.loads(json.dumps(b.solve(p)))
    assert b.verify(p,r)
    assert not b.verify(p,dict(r,answer=not r["answer"]))
    return r


def fractions():
    # Two-terminal networks with series and parallel composition.
    # Store conductance and resistance, plus a bit for the outermost rule.
    x,y,_,u,v,_,t = [b.poly(7,[[1,*[int(i==j) for j in range(7)]]]) for i in range(7)]
    def rule(a,c,z):
        d = b.add(a,c)
        return [0,[0,0],1,b.encode(d),*map(b.encode,([b.mul(d,d),b.const(7,1),{}]
                 if not z else [b.const(7,1),b.mul(d,d),d]))]
    return dict(kind="branching",dimension=3,sorts=1,
        rules=[[0,[],1,[[1,1]],[[1,2]],1,0],rule(x,u,False),rule(y,v,True)],
        queries={"series":[7,[[1,0,0,1]]]},
        answers={"direct":[[1,1,1,0],[-1,0,0,0],[1,0,0,1]],
                 "dual":[[1,1,1,0],[-1,0,0,1]]},budget=6)


def harder():
    # The visible linear identity x=0 requires an internal quadratic relation.
    return dict(kind="branching",dimension=2,sorts=2,
        rules=[[1,[],1,1,[[1,1]],[[1,2]]],
               [0,[1,1],1,1,[[1,0,1,0,0,0],[-1,2,0,0,0,0],
                                [1,0,0,0,1,0],[-1,0,0,2,0,0]],0]],
        queries={},answers={"zero":[[1,1,0]]},budget=0)


def main():
    p = harder()
    r = check(p)
    assert r["answer"] and r["certificate"]["degree"]==2
    assert engine.verify(p,engine.solve(p))
    bad = deepcopy(r)
    bad["certificate"]["identities"][1]=[]
    assert not b.verify(p,bad)
    bad = deepcopy(r)
    bad["certificate"]["derivations"]=[]
    assert not b.verify(p,bad)
    print("quadratic lift passed")
    p = fractions()
    r = check(p)
    print(r["price"],r["tree"],len(r["certificate"]["derivations"]))
    assert r["price"]==7 and not r["answer"]
    assert not b.verify(p,dict(r,price=6))
    assert check(dict(p,queries={}))["status"]=="impossible"
    assert check(dict(p,queries={"bad":[1,[[1,1,0,0]]]}))["status"]=="nonbinary"
    assert check(dict(p,rules=[]))["price"]==0


if __name__=="__main__":
    main()


def finite():
    rng = Random(6103)
    for _ in range(150):
        rules, raw = [],[]
        for a in range(2):
            if rng.randrange(4):
                rules.append([a,[],1,1,rng.randrange(2)])
        reach = [{r[-1] for r in rules if r[0]==i} for i in range(2)]
        for j in range(4):
            vals = [rng.randrange(2) for _ in range(4)]
            f,g,h,k = vals
            a,i,l = [rng.randrange(2) for _ in range(3)]
            rules.append([a,[i,l],1,1,[[f,0,0,0],[g-f,0,1,0],
                            [h-f,1,0,0],[k-g-h+f,1,1,0]]])
            raw.append((a,i,l,vals))
        for _ in range(5):
            for a,i,l,vs in raw:
                reach[a].update([vs[2*x+y] for x in reach[i] for y in reach[l]])
        p = dict(kind="branching",dimension=1,sorts=2,rules=rules,
                 queries={"bit":[5,[[1,1]]]},answers={"zero":[[1,1]],"one":[[1,1],[-1,0]]},
                 budget=4)
        r = check(p)
        assert r["price"]==(5 if len(reach[0])>1 else 0)
        assert set(x[0] for x in b.replay(*b.layout(p)[:4],r["certificate"]))==reach[0]
    print("150 grammars passed")


if __name__=="__main__":
    finite()
~~~
