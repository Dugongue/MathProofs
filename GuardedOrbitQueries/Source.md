# Implementation and checks

Use Python 3.11 or later and the standard library with the modules from [EngineArithmetic](../EngineArithmetic/Source.md). Put the files together, run `python test_orbits.py` and import `orbits` to register the atom. Call `orbits.solve(p)` and `orbits.verify(p,result)`. The outer Engine can also use the budget decision as a portfolio atom with its own separate price.

The function `nonlinear()` constructs the worked example. An input is a dictionary with the following fields.

* `kind` is `"orbits"` and `budget` is a nonnegative integer.
* `start` lists the initial coordinates. Rationals are integers or fraction strings.
* `edges` lists rows of polynomials in the order guard, denominator, then coordinate numerators. A polynomial is a constant or a list of monomials. Each monomial lists its coefficient followed by the nonnegative exponents in coordinate order and, on edges only, a final exponent for the parameter.
* `queries` maps at most twelve names to pairs of price and polynomial. Use null for unavailable prices.
* `answers` maps each answer name to the polynomial required to vanish. Include at least one answer.

The decision means that every sensor is binary and the budget suffices. A false result distinguishes a nonbinary sensor, insufficient coverage and an excessive optimal price. In the last case the optimal tree is still supplied. The verifier checks each polynomial list or counterexample path, replays the winning tree and checks that a budget one less loses by a separate recursion. Coverage repairs are recomputed.

The tests include changed paths, invariant lists, prices, trees and decisions, and 120 seeded finite systems on two to four states. The finite systems are embedded by polynomial interpolation. A separate search closes the finite graph and recurses directly on sets of states.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['orbits.py', 'test_orbits.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## orbits.py

~~~python
"""Exact observation games over arbitrarily long guarded rational evolutions."""
from fractions import Fraction as F
from functools import lru_cache
from math import prod
from collections import deque
import json
import engine


def need(ok):
    if not ok:
        raise ValueError("Invalid orbit data or proof")


def nat(x):
    return type(x) is int and x >= 0


def number(x):
    need(type(x) in (int, str))
    return F(x)


def add(a, b):
    c = a.copy()
    for i, x in b.items():
        c[i] = c.get(i, 0) + x
        if not c[i]:
            del c[i]
    return c


def mul(a, b):
    c = {}
    for i, x in a.items():
        for j, y in b.items():
            k = tuple(u+v for u,v in zip(i,j))
            c[k] = c.get(k, 0) + x*y
    return {k:v for k,v in c.items() if v}


def const(n, c):
    return {(0,)*n:F(c)} if c else {}


def power(a, k, n):
    b = const(n, 1)
    while k:
        if k % 2:
            b = mul(b, a)
        k //= 2
        if k:
            a = mul(a, a)
    return b


def poly(n, p):
    if type(p) in (int, str):
        return const(n, number(p))
    need(type(p) is list)
    a = {}
    for row in p:
        need(type(row) is list and len(row)==n+1 and all(map(nat,row[1:])))
        a = add(a,{tuple(row[1:]):number(row[0])})
    return a


def encode(a):
    return [[str(v),*i] for i,v in sorted(a.items())]


def value(a, point):
    return sum((v*prod(x**k for x,k in zip(point,i)) for i,v in a.items()), F(0))


def lead(a):
    return max(a,key=lambda i:(sum(i),i))


def reduce_head(a, basis):
    while a:
        i = lead(a)
        for b in basis:
            j = lead(b)
            if all(x>=y for x,y in zip(i,j)):
                e = tuple(x-y for x,y in zip(i,j))
                a = add(a,mul(b,{e:-a[i]/b[j]}))
                break
        else:
            break
    return a


def pull(a, edge):
    g, d, us = edge
    n = len(us)+1
    degree = max(map(sum,a), default=0)
    h = {}
    for i,v in a.items():
        b = mul(const(n,v),power(d,degree-sum(i),n))
        for u,k in zip(us,i):
            b = mul(b,power(u,k,n))
        h = add(h,b)
    return mul(mul(g,d),h)


def coefficients(a):
    out = {}
    for i,v in a.items():
        out.setdefault(i[-1],{})[i[:-1]] = v
    return sorted(out.values(),key=lambda a:(sum(lead(a)),lead(a)))


def step(x, edge, t):
    g,d,us = edge
    y = (*x,t)
    den = value(d,y)
    need(den and value(g,y))
    return tuple(value(u,y)/den for u in us)


def discover(start, edges, goal):
    todo = deque([(goal,None)])
    basis, origin = [], []
    while todo:
        raw, label = todo.popleft()
        a = reduce_head(raw,basis)
        if not a:
            continue
        if value(a,start):
            # Trace the earliest failed generator at each successive point.
            x, path = start, []
            while label is not None:
                e,j = label
                h = pull(basis[j],edges[e])
                t = next(t for t in range(max(i[-1] for i in h)+1)
                         if value(h,(*x,t)))
                path.append([e,t])
                x = step(x,edges[e],t)
                label = origin[next(i for i in range(j+1) if value(basis[i],x))]
            need(value(goal,x))
            return {"path":path}
        k = len(basis)
        a = mul(a,const(len(start),1/a[lead(a)]))
        basis.append(a)
        origin.append(label)
        for e, edge in enumerate(edges):
            todo.extend((p,(e,k)) for p in coefficients(pull(a,edge)))
    return {"basis":list(map(encode,basis))}


def replay(start, edges, goal, proof):
    need(type(proof) is dict)
    if set(proof)=={"path"}:
        x = start
        need(type(proof["path"]) is list)
        for pair in proof["path"]:
            need(type(pair) is list and len(pair)==2)
            e,t = pair
            need(nat(e) and e<len(edges) and nat(t))
            x = step(x,edges[e],t)
        need(value(goal,x))
        return False
    need(set(proof)=={"basis"} and type(proof["basis"]) is list)
    basis = [poly(len(start),p) for p in proof["basis"]]
    need(all(b and not value(b,start) for b in basis))
    need(not reduce_head(goal,basis))
    for b in basis:
        for edge in edges:
            for c in coefficients(pull(b,edge)):
                need(not reduce_head(c,basis))
    return True


def layout(p):
    need(type(p) is dict and set(p)=={"kind","start","edges","queries","answers","budget"})
    need(p["kind"]=="orbits" and nat(p["budget"]))
    need(type(p["start"]) is list and p["start"])
    x = tuple(map(number,p["start"]))
    n = len(x)
    need(type(p["edges"]) is list)
    edges = []
    for row in p["edges"]:
        need(type(row) is list and len(row)==n+2)
        g,d,*us = [poly(n+1,f) for f in row]
        edges.append((g,d,us))
    q, a = p["queries"], p["answers"]
    need(type(q) is dict and type(a) is dict and a and len(q)<=12)
    need(all(type(k) is str and k for k in [*q,*a]))
    bits,costs = [],[]
    for k in sorted(q):
        r = q[k]
        need(type(r) is list and len(r)==2 and (r[0] is None or nat(r[0])))
        costs.append(r[0])
        bits.append(poly(n,r[1]))
    return x,edges,bits,costs,{k:poly(n,a[k]) for k in sorted(a)}


def recognizes(p):
    try:
        layout(p)
        return True
    except (TypeError,ValueError,ArithmeticError,KeyError):
        return False


def bounds(p):
    x,edges,bits,_,answers = layout(p)
    return dict(law="guarded rational dynamics",dimension=len(x),edges=len(edges),
                max_identities=len(bits)+(1+len(answers))*2**len(bits))


def compile_game(p, supplied=None):
    x,edges,bits,costs,answers = layout(p)
    proofs = []
    if supplied is not None:
        need(type(supplied) is list)
    def zero(f):
        cert = discover(x,edges,f) if supplied is None else supplied[len(proofs)]
        proofs.append(cert)
        return replay(x,edges,f,cert)
    game = engine.Profile.from_tests(sorted(p["queries"]),costs,answers)
    n = len(x)
    for b in bits:
        if not zero(mul(b,add(b,const(n,-1)))):
            game = None
            break
    if game is not None:
        for w in range(1<<len(bits)):
            mask = const(n,1)
            for i,b in enumerate(bits):
                mask = mul(mask,b if (w>>i)&1 else add(const(n,1),mul(const(n,-1),b)))
            if zero(mask):
                continue
            game.worlds |= 1<<w
            for i in range(len(bits)):
                if (w>>i)&1:
                    game.bits[i] |= 1<<w
            for name,a in answers.items():
                if zero(mul(mask,a)):
                    game.ok[name] |= 1<<w
    need(supplied is None or len(supplied)==len(proofs))
    return game, proofs


def solve(p):
    g, proofs = compile_game(p)
    out = dict(answer=False,proofs=proofs)
    if g is None:
        return dict(out,status="nonbinary")
    if g.cell_failure(g.available) is not None:
        return dict(out,status="impossible",repairs=g.minimal_extensions())
    price,tree = g.optimize()
    return dict(out,answer=price<=p["budget"],status="priced",price=price,tree=tree)


def verify(p,r):
    try:
        need(type(r) is dict and type(r["answer"]) is bool and type(r["proofs"]) is list)
        g,_ = compile_game(p,r["proofs"])
        fields = {"answer","proofs","status"}
        if g is None:
            return set(r)==fields and r["status"]=="nonbinary" and not r["answer"]
        if r["status"]=="impossible":
            return (set(r)==fields|{"repairs"} and not r["answer"]
                    and g.cell_failure(g.available) is not None
                    and g.minimal_extensions()==r["repairs"])
        need(set(r)==fields|{"tree","price"} and r["status"]=="priced")
        price = g.check_plan(r["tree"],g.worlds)
        need(nat(r["price"]) and price==r["price"] and r["answer"]==(price<=p["budget"]))
        @lru_cache(None)
        def loses(s,b):
            if b<0:
                return True
            if g.common(s) is not None:
                return False
            for i in g.available:
                t = s & g.bits[i]
                if t and t!=s:
                    n = b-g.costs[i]
                    if not loses(t,n) and not loses(s^t,n):
                        return False
            return True
        return loses(g.worlds,price-1)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError,RecursionError):
        return False


engine.MODULES["orbits"] = __import__(__name__,fromlist=["solve"])
~~~

## test_orbits.py

~~~python
import json
from random import Random
from copy import deepcopy
from fractions import Fraction as F
import engine
import orbits as o


def check(p):
    r = json.loads(json.dumps(o.solve(p)))
    assert o.verify(p,r)
    assert not o.verify(p,dict(r,answer=not r["answer"]))
    return r


def nonlinear():
    # x,y,b with y = (-1)^b x^2.
    # x' = (x^2+t)/(t-1), y' = (2b-1) (x')^2, b'=1-b.
    x,y,b,t = [o.poly(4,[[1,*[int(i==j) for j in range(4)]]]) for i in range(4)]
    k = lambda v:o.const(4,v)
    add,mul = o.add,o.mul
    a = add(mul(x,x),t)
    d = add(t,k(-1))
    q = mul(d,d)
    edge = list(map(o.encode,[x,q,mul(a,d),mul(add(mul(k(2),b),k(-1)),mul(a,a)),
                              mul(add(k(1),mul(k(-1),b)),q)]))
    z = [[1,0,0,1]]
    ans = {"plus":[[1,0,1,0],[-1,2,0,0]],"minus":[[1,0,1,0],[1,2,0,0]]}
    return dict(kind="orbits",start=[1,1,0],edges=[edge],
                queries={"phase":[3,z]},answers=ans,budget=3)


def small():
    p = nonlinear()
    r = check(p)
    print(r["tree"], r["price"], [len(a.get("basis",[])) for a in r["proofs"]])
    assert r["answer"] and r["price"]==3 and not check(dict(p,budget=2))["answer"]
    assert engine.verify(p,engine.solve(p))
    assert check(dict(p,start=[0,0,0]))["price"]==0
    assert check(dict(p,queries={"phase":[None,[[1,0,0,1]]]}))["repairs"]==[["phase"]]
    assert check(dict(p,queries={"x":[0,[[1,1,0,0]]]}))["status"]=="nonbinary"
    for i,a in enumerate(r["proofs"]):
        bad = deepcopy(r)
        if a.get("basis"):
            bad["proofs"][i]["basis"]=[]
        elif a.get("path"):
            bad["proofs"][i]["path"][0][1]=1
        else:
            continue
        assert not o.verify(p,bad)
    assert not o.verify(p,dict(r,price=2))
    assert not o.verify(p,dict(r,tree={"return":"plus"}))
    assert not o.verify(p,dict(r,proofs=r["proofs"][:-1]))


if __name__=="__main__":
    small()


def interp(vals,edge=False):
    h = {}
    for j,y in enumerate(vals):
        a = o.const(1,y)
        for i in range(len(vals)):
            if i!=j:
                a = o.mul(a,o.poly(1,[[str(F(1,j-i)),1],[str(F(-i,j-i)),0]]))
        h = o.add(h,a)
    return [r+([0] if edge else []) for r in o.encode(h)]


def finite_tests():
    rng = Random(817)
    for trial in range(120):
        n = rng.randrange(2,5)
        legal = set([0])
        arcs = [[rng.randrange(n) for _ in range(n)] for _ in range(2)]
        for _ in range(n):
            legal.update([a[i] for i in legal for a in arcs])
        bits = [[rng.randrange(2) for _ in range(n)] for _ in range(3)]
        bad = [[rng.randrange(2) for _ in range(n)] for _ in range(3)]
        cost = [rng.randrange(4) for _ in bits]
        p = dict(kind="orbits",start=[0],edges=[[1,1,interp(a,True)] for a in arcs],
                 queries={str(i):[c,interp(b)] for i,(c,b) in enumerate(zip(cost,bits))},
                 answers={str(i):interp(a) for i,a in enumerate(bad)},budget=3)
        r = check(p)
        def visit(s):
            if any(all(not b[i] for i in s) for b in bad):
                return 0
            prices = []
            for q,c in zip(bits,cost):
                t = {i for i in s if q[i]}
                if t and s-t:
                    prices.append(c+max(visit(t),visit(s-t)))
            return min(prices,default=float("inf"))
        assert r.get("price",float("inf"))==visit(legal)
    print("120 finite games passed")


if __name__=="__main__":
    finite_tests()
~~~
