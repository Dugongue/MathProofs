# Computation for regular Galois covers

The degree-18 example uses exact polynomial arithmetic in SymPy 1.14.0. The two group tests use a finite constraint solver. Its work count is the number of local assignments examined during elimination. The example supplies the domains and the allowed tuples directly. The optional catalyst mode of the solver is unused.

Save the raw text of this appendix as Source.md in a fresh directory. Run this snippet with Python 3.11 to extract the three files. It refuses to overwrite existing files.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf-8")
for name in ("graphs.py", "experiment.py", "results.json"):
    section = "Results" if name == "results.json" else name
    body = text.split("## " + section + "\n\n", 1)[1].split("\n", 1)[1].split("\n~~~", 1)[0]
    with Path(name).open("xb") as out:
        out.write((body + "\n").encode("utf-8"))
~~~

Run `python -B experiment.py` and compare the printed JSON with results.json. Keep assertions enabled for all verification steps. The [research overview](README.md) explains the mathematical interpretation and limits of these checks.

## graphs.py

~~~python
"""Finite-domain elimination with checkable minima and multiplicities.

See Graphs.md for the input format, the work unit, and the catalyst theorem.
"""

from itertools import product
from math import prod


def _require(ok):
    if not ok:
        raise ValueError("Invalid graph or certificate")


def _nat(v):
    return type(v) is int and v >= 0


def _indices(seq, n):
    _require(type(seq) is list and all(_nat(i) and i < n for i in seq))
    _require(len(set(seq)) == len(seq))
    return tuple(seq)


def _parse(p):
    _require(type(p) is dict and p.get("kind") == "graphs")
    task = p.get("task", "csp")
    common = {"kind", "task", "order", "budget"}
    budget = p.get("budget")
    _require("budget" not in p or _nat(budget))
    rules = []
    if task == "catalyst":
        _require(set(p) <= common | {"vertices", "edges", "inverted"})
        n = p["vertices"]
        _require(_nat(n) and budget is not None and budget > 0)
        _require(type(p["edges"]) is list)
        available = set(_indices(p["inverted"], n)) if "inverted" in p else range(n)
        dom = tuple(2 if i in available else 1 for i in range(n))
        for edge in p["edges"]:
            scope = _indices(edge, n)
            _require(scope)
            rules.append((scope, None))
        costs = None
    else:
        _require(task == "csp" and set(p) <= common | {"domains", "constraints", "costs"})
        _require(type(p["domains"]) is list)
        dom = tuple(p["domains"])
        n = len(dom)
        _require(all(_nat(d) and d for d in dom))
        costs = p.get("costs")
        if "costs" in p:
            _require(type(costs) is list and len(costs) == n)
            for d, row in zip(dom, costs):
                _require(type(row) is list and len(row) == d and all(map(_nat, row)))
        _require(type(p["constraints"]) is list)
        for spec in p["constraints"]:
            _require(type(spec) is dict and set(spec) == {"scope", "allowed"})
            scope = _indices(spec["scope"], n)
            _require(type(spec["allowed"]) is list)
            allowed = set()
            for row in spec["allowed"]:
                _require(type(row) is list and len(row) == len(scope))
                _require(all(_nat(a) and a < dom[i] for a, i in zip(row, scope)))
                allowed.add(tuple(row))
            rules.append((scope, allowed))
    given = _indices(p["order"], n) if "order" in p else None
    _require(given is None or len(given) == n)
    return task, dom, costs, rules, budget, given


def _plan(p):
    task, dom, costs, rules, budget, given = _parse(p)
    adj = {i: set() for i in range(len(dom))}
    for scope, _ in rules:
        for i in scope:
            adj[i].update(scope)
            adj[i].discard(i)
    order, borders = [], []
    work = 0
    while adj:
        if given is None:
            v = min(adj, key=lambda i: (dom[i] * prod(dom[j] for j in adj[i]), i))
        else:
            v = given[len(order)]
        border = adj.pop(v)
        order.append(v)
        borders.append(tuple(sorted(border)))
        work += dom[v] * prod(dom[j] for j in border)
        for j in border:
            adj[j].update(border)
            adj[j].difference_update((j, v))
    return task, dom, costs, rules, budget, order, borders, work


def bound(problem):
    """Exact number of bag assignments evaluated before any pruning."""
    try:
        return _plan(problem)[-1]
    except (ValueError, TypeError, KeyError, OverflowError):
        return None


def recognizes(problem):
    return bound(problem) is not None


def _tuples(dom, scope):
    for code in range(prod(dom[i] for i in scope)):
        values = []
        for i in reversed(scope):
            code, digit = divmod(code, dom[i])
            values.append(digit)
        yield tuple(reversed(values))


def solve(problem):
    try:
        task, dom, costs, rules, budget, order, borders, total = _plan(problem)
    except (ValueError, TypeError, KeyError, OverflowError):
        return None
    n = len(dom)
    pos = {v: k for k, v in enumerate(order)}
    original = [[] for _ in range(n + 1)]
    children = [[] for _ in range(n + 1)]
    for scope, allowed in rules:
        original[min((pos[v] for v in scope), default=n)].append((scope, allowed))
    tables, choices = [], []
    spent = 0
    for k, (v, sep) in enumerate(zip(order, borders)):
        table, pick = {}, {}
        for key in _tuples(dom, sep):
            values = dict(zip(sep, key))
            best, count = None, 0
            for a in range(dom[v]):
                spent += 1
                values[v] = a
                cost = a if task == "catalyst" else (costs[v][a] if costs else 0)
                weight = 1
                for scope, allowed in original[k]:
                    t = tuple(values[i] for i in scope)
                    if not (any(t) if allowed is None else t in allowed):
                        weight = 0
                        break
                if not weight:
                    continue
                for j in children[k]:
                    low, num = tables[j][tuple(values[i] for i in borders[j])]
                    if not num:
                        weight = 0
                        break
                    cost += low
                    weight *= num
                if weight and (best is None or cost < best):
                    best, count = cost, weight
                    pick[key] = a
                elif weight and cost == best:
                    count += weight
            table[key] = [best, count]
        tables.append(table)
        choices.append(pick)
        children[min((pos[i] for i in sep), default=n)].append(k)

    low, count = 0, 1
    for k in children[n]:
        c, t = tables[k][()]
        low += c or 0
        count *= t
    if any(() not in allowed for _, allowed in original[n]):
        count = 0
    witness = None
    if count:
        witness = [0] * n
        for k in reversed(range(n)):
            witness[order[k]] = choices[k][tuple(witness[i] for i in borders[k])]
    optimum = None if not count else ((1 << low) if task == "catalyst" else low)
    cert = {"order": order, "tables": [list(t.values()) for t in tables],
            "optimum": optimum, "count": count, "witness": witness}
    if spent != total:
        raise ArithmeticError("Enumeration disagrees with the plan")
    return {"answer": optimum is not None and (budget is None or optimum <= budget),
            "certificate": cert, "work": spent}


def _check(p, result):
    # Scope elimination here uses a list of live relations, independently of
    # the solver's parent links and border construction.
    task, dom, costs, rules, budget, requested = _parse(p)
    n = len(dom)
    _require(type(result) is dict and set(result) == {"answer", "certificate", "work"})
    _require(type(result["answer"]) is bool and _nat(result["work"]))
    cert = result["certificate"]
    _require(type(cert) is dict and set(cert) ==
             {"order", "tables", "optimum", "count", "witness"})
    order = _indices(cert["order"], n)
    _require(len(order) == n and (requested is None or order == requested))
    _require(type(cert["tables"]) is list and len(cert["tables"]) == n)
    live = [(scope, "hard", allowed) for scope, allowed in rules]
    remaining = set(range(n))
    spent = 0
    for v, table in zip(order, cert["tables"]):
        if requested is None:
            around = {i: {i} for i in remaining}
            for scope, _, _ in live:
                for i in scope:
                    around[i].update(scope)
            _require(v == min(remaining, key=lambda i: (prod(dom[j] for j in around[i]), i)))
        remaining.remove(v)
        bucket = [rel for rel in live if v in rel[0]]
        live = [rel for rel in live if v not in rel[0]]
        sep = sorted({i for scope, _, _ in bucket for i in scope if i != v})
        rows = prod(dom[i] for i in sep)
        spent += dom[v] * rows
        _require(spent <= result["work"] and type(table) is list and len(table) == rows)
        for key, pair in zip(product(*(range(dom[i]) for i in sep)), table):
            _require(type(pair) is list and len(pair) == 2)
            target, multiplicity = pair
            _require((target is None or _nat(target)) and _nat(multiplicity))
            # A row has to certify a lower bound on *each* feasible alternative
            # and account exactly for the mass attaining that bound.
            mass = 0
            values = dict(zip(sep, key))
            for a in range(dom[v]):
                values[v] = a
                score = a if task == "catalyst" else (costs[v][a] if costs else 0)
                ways = 1
                for scope, typ, entries in bucket:
                    if typ == "hard":
                        if entries is None:
                            legal = sum(values[i] for i in scope) >= 1
                        else:
                            legal = tuple(values[i] for i in scope) in entries
                        if not legal:
                            ways = 0
                            break
                    else:
                        index = 0
                        for i in scope:
                            index = index * dom[i] + values[i]
                        term, how_many = entries[index]
                        if not how_many:
                            ways = 0
                            break
                        score += term
                        ways *= how_many
                if ways:
                    _require(target is not None and target <= score)
                    if target == score:
                        mass += ways
            _require(mass == multiplicity and (target is None) == (mass == 0))
        live.append((sep, "message", table))

    _require(spent == result["work"] and _nat(cert["count"]))
    value, count = 0, 1
    for scope, typ, entries in live:
        _require(not scope)
        if typ == "hard":
            count *= int(() in entries)
        else:
            val, num = entries[0]
            value += val or 0
            count *= num
    _require(count == cert["count"])
    witness = cert["witness"]
    optimum = cert["optimum"]
    if not count:
        return witness is None and optimum is None and result["answer"] is False
    _require(_nat(optimum) and optimum == ((1 << value) if task == "catalyst" else value))
    _require(type(witness) is list and len(witness) == n)
    _require(all(_nat(a) and a < d for a, d in zip(witness, dom)))
    if task == "catalyst":
        _require(sum(witness) == value)
        _require(all(any(witness[i] for i in edge) for edge in p["edges"]))
    else:
        _require(sum(costs[i][a] if costs else 0 for i, a in enumerate(witness)) == value)
        for rule in p["constraints"]:
            _require([witness[i] for i in rule["scope"]] in rule["allowed"])
    return result["answer"] == (budget is None or optimum <= budget)


def verify(problem, result):
    """Check every local inequality and attainment count, then the witness."""
    try:
        return _check(problem, result)
    except (ValueError, TypeError, KeyError, IndexError, OverflowError):
        return False


def examples():
    star = {"kind": "graphs", "task": "catalyst", "vertices": 5,
            "edges": [[0, i] for i in range(1, 5)], "budget": 2}
    return [
        (star, True),
        ({**star, "inverted": [1, 2, 3, 4]}, False),
        ({**star, "inverted": [1, 2]}, False),
        ({"kind": "graphs", "task": "catalyst", "vertices": 5,
          "edges": [[0, 1, 2], [2, 3, 4]], "budget": 2}, True),
        ({"kind": "graphs", "domains": [2, 3, 2],
          "constraints": [{"scope": [0, 1], "allowed": [[0, 1], [1, 2]]},
                          {"scope": [1, 2], "allowed": [[1, 1], [2, 0]]}],
          "costs": [[0, 2], [0, 0, 0], [1, 0]], "budget": 1}, True),
        ({"kind": "graphs", "domains": [2] * 3,
          "constraints": [{"scope": [i, (i + 1) % 3], "allowed": [[0, 1], [1, 0]]}
                          for i in range(3)]}, False),
    ]
~~~

## experiment.py

~~~python
"""Run python -B experiment.py with SymPy installed."""
import itertools as it, json, hashlib
from pathlib import Path
import sympy as s
import graphs

def check(dom,rules,costs=None):
    p=dict(kind="graphs",domains=dom,constraints=rules)
    if costs: p["costs"]=costs
    r=graphs.solve(p)
    assert r and graphs.verify(p,r) and r["work"]==graphs.bound(p)
    bad=json.loads(json.dumps(r))
    bad["certificate"]["count"]+=1
    assert not graphs.verify(p,bad)
    return dict(work=r["work"],**{k:r["certificate"][k] for k in ("count","optimum","witness")})

def rule(i,j,rows):
    return dict(scope=[i,j],allowed=[list(r) for r in rows])

def group(n,even=False):
    return [p for p in it.permutations(range(n)) if not even or
            sum(x>y for x,y in it.combinations(p,2))%2==0]

def mul(a,b):
    return tuple(a[i] for i in b)

def top(n,H):
    D=[a for a in H if mul(a,a)==H[0]]
    rules=[]
    for i,j in it.combinations(range(n-1),2):
        def ok(a,b):
            ab,ba=mul(a,b),mul(b,a)
            return mul(ab,a)==mul(ba,b) if i+1==j else ab==ba
        rules.append(rule(i,j,((a,b) for a,b in it.product(range(len(D)),repeat=2)
                                if ok(D[a],D[b]))))
    return dict(involutions_including_identity=len(D),**check([len(D)]*(n-1),rules))

def colors(H):
    n=len(H)
    table=[[H.index(mul(a,b)) for b in H] for a in H]
    for d in range(1,n):
        for gens in it.combinations(range(1,n),d):
            seen={0}
            edges=[]
            while len(seen)<n:
                e=next(((i,g) for i in sorted(seen) for g in gens if table[i][g] not in seen),None)
                if not e: break
                i,g=e
                seen.add(table[i][g])
                edges.append(e)
            if len(seen)==n: break
        if len(seen)==n: break
    rules=[rule(i,table[i][g],((a,table[a][g]) for a in range(n))) for i,g in edges]
    r=check([n]*n,rules)
    assert r["count"]==n and r["witness"] in table
    return dict(generators=[H[g] for g in gens],**r)

x,t=s.symbols("x t")
P=x**3-x
def example(b,c):
    A,Q=1+b*x,x*(x+c)
    B,rem=s.div(P*Q.diff(x)+s.Rational(3,2)*P.diff(x)*Q,x*A,domain=s.QQ)
    assert not rem
    u,v=[s.integrate(s.expand(2*x*z),x) for z in (A**2,P*B**2)]
    jump=lambda z:z.subs(x,1)-z.subs(x,-1)
    k=-jump(u)/jump(v)
    U=s.expand(u+k*v)
    assert s.expand(U.diff(x)-2*x*(A**2+k*P*B**2))==0
    h=U.subs(x,1)
    assert U.subs(x,-1)==h and U.subs(x,0)==0
    N=s.Poly(A**2-k*P*B**2,x)
    m=N.degree()
    if not k or not h or not N.is_sqf or s.gcd(N,s.Poly(P*B,x)).degree(): return
    # F = U + (4/k)y^3 Q = U + 4PyQ on y^2=kP.
    # Differentiating F gives (A+yB)^2 d(x^2).
    assert s.expand(4*P*Q.diff(x)+6*P.diff(x)*Q-4*x*A*B)==0
    D=s.Poly(s.resultant(N.as_expr(),(t-U)*B+4*P*A*Q,x),t)
    if D.degree()!=m or not D.is_sqf or not D.eval(0) or not D.eval(h): return
    return dict(b=b,c=str(c),B=str(B),k=str(k),U=str(U),h=str(h),m=m,n=4+2*m)

def search():
    bs=[-4,-3,-2,2,3,4]
    cs=sorted({s.Rational(a,b) for b in range(1,31) for a in range(-60,61)})
    bc=[]
    for i,b in enumerate(bs):
        z=-s.Rational(1,b)
        c=s.Symbol("c")
        Q=x*(x+c)
        pol=(P*Q.diff(x)+s.Rational(3,2)*P.diff(x)*Q).subs(x,z)
        bc.extend((i,cs.index(v)) for v in s.solve(pol,c) if v in cs)
    found={(i,j):e for i,j in bc if (e:=example(bs[i],cs[j]))}
    assert found
    r=check([len(bs),len(cs)],[rule(0,1,bc),rule(0,1,found)],
            [[abs(b) for b in bs],[int(abs(c.p)+c.q) for c in cs]])
    e=found[tuple(r["witness"])]
    U,k=s.sympify(e["U"]),s.Rational(e["k"])
    Q=x*(x+s.Rational(e["c"]))
    poly=(t-U)**2-16*k*P**3*Q**2
    assert s.degree(poly,x)==e["n"]
    disc=s.discriminant(poly,x)
    a,factors=s.factor_list(s.cancel(disc/(2*t)),t)
    assert s.sqrt(a).is_Rational and all(i%2==0 for f,i in factors)
    root=s.sqrt(a)*s.prod(f**(i//2) for f,i in factors)
    assert s.expand(disc-2*t*root**2)==0
    return dict(trials=len(bs)*len(cs),feasible=len(found),result=r,
                example=e,discriminant_class="2*t",square_root_after_division=str(root))

if __name__=="__main__":
    groups={"S3":group(3),"A4":group(4,True),"S4":group(4)}
    data={"engine_sha256":hashlib.sha256(Path(graphs.__file__).read_bytes()).hexdigest(),
          "elliptic":search(),"colors":{k:colors(v) for k,v in dict(**groups,A5=group(5,True)).items()},
          "top":{k:{n:top(n,v) for n in [4,5,6]} for k,v in groups.items()}}
    print(json.dumps(data,indent=2))
~~~

## Results

~~~json
{
  "engine_sha256": "fb639f5f3f8c9ddf9f370ecd0255ae54d255c8c0872f5cbbd8fccfd3bafeb364",
  "elliptic": {
    "trials": 13278,
    "feasible": 2,
    "result": {
      "work": 15491,
      "count": 2,
      "optimum": 13,
      "witness": [
        2,
        873
      ]
    },
    "example": {
      "b": -2,
      "c": "-5/6",
      "B": "-13*x**2/4 + 2*x/3 + 25/12",
      "k": "-2520/313",
      "U": "-5915*x**9/313 + 2730*x**8/313 + 17035*x**7/313 - 17920*x**6/939 - 17577*x**5/313 + 4126*x**4/313 + 6457*x**3/313 + x**2",
      "h": "3587/939",
      "m": 7,
      "n": 18
    },
    "discriminant_class": "2*t",
    "square_root_after_division": "7586084836870549667840000000000*t**3*(939*t - 3587)**3*(3154318848*t - 11309873825)*(897011721044313739023722357464625233552779923315625*t**7 - 14504006499846204448021834572638293236859274476518750*t**6 + 93964777053668008250851672320399162709136245971541875*t**5 - 320994051893620852846438392450886627897438758521614500*t**4 + 670044512228683239223434431684763579436704998285071575*t**3 - 954144086819901313612131913037412667345540828306057998*t**2 + 762390523965196665567376273607210610057617682831593757*t - 35185580358542673921576756723788479225245647832652)/1605382322277536775316133175911607676006679174373918925411468533273"
  },
  "colors": {
    "S3": {
      "generators": [
        [
          0,
          2,
          1
        ],
        [
          1,
          0,
          2
        ]
      ],
      "work": 186,
      "count": 6,
      "optimum": 0,
      "witness": [
        5,
        4,
        3,
        2,
        1,
        0
      ]
    },
    "A4": {
      "generators": [
        [
          0,
          2,
          3,
          1
        ],
        [
          1,
          0,
          3,
          2
        ]
      ],
      "work": 1596,
      "count": 12,
      "optimum": 0,
      "witness": [
        11,
        10,
        9,
        8,
        7,
        6,
        5,
        4,
        3,
        2,
        1,
        0
      ]
    },
    "S4": {
      "generators": [
        [
          0,
          1,
          3,
          2
        ],
        [
          1,
          2,
          0,
          3
        ]
      ],
      "work": 13272,
      "count": 24,
      "optimum": 0,
      "witness": [
        23,
        22,
        21,
        20,
        19,
        18,
        17,
        16,
        15,
        14,
        13,
        12,
        11,
        10,
        9,
        8,
        7,
        6,
        5,
        4,
        3,
        2,
        1,
        0
      ]
    },
    "A5": {
      "generators": [
        [
          0,
          1,
          3,
          4,
          2
        ],
        [
          1,
          2,
          0,
          3,
          4
        ]
      ],
      "work": 212460,
      "count": 60,
      "optimum": 0,
      "witness": [
        59,
        58,
        57,
        56,
        55,
        54,
        53,
        52,
        51,
        50,
        49,
        48,
        47,
        46,
        45,
        44,
        43,
        42,
        41,
        40,
        39,
        38,
        37,
        36,
        35,
        34,
        33,
        32,
        31,
        30,
        29,
        28,
        27,
        26,
        25,
        24,
        23,
        22,
        21,
        20,
        19,
        18,
        17,
        16,
        15,
        14,
        13,
        12,
        11,
        10,
        9,
        8,
        7,
        6,
        5,
        4,
        3,
        2,
        1,
        0
      ]
    }
  },
  "top": {
    "S3": {
      "4": {
        "involutions_including_identity": 4,
        "work": 84,
        "count": 10,
        "optimum": 0,
        "witness": [
          0,
          0,
          0
        ]
      },
      "5": {
        "involutions_including_identity": 4,
        "work": 340,
        "count": 4,
        "optimum": 0,
        "witness": [
          0,
          0,
          0,
          0
        ]
      },
      "6": {
        "involutions_including_identity": 4,
        "work": 1364,
        "count": 4,
        "optimum": 0,
        "witness": [
          0,
          0,
          0,
          0,
          0
        ]
      }
    },
    "A4": {
      "4": {
        "involutions_including_identity": 4,
        "work": 84,
        "count": 4,
        "optimum": 0,
        "witness": [
          0,
          0,
          0
        ]
      },
      "5": {
        "involutions_including_identity": 4,
        "work": 340,
        "count": 4,
        "optimum": 0,
        "witness": [
          0,
          0,
          0,
          0
        ]
      },
      "6": {
        "involutions_including_identity": 4,
        "work": 1364,
        "count": 4,
        "optimum": 0,
        "witness": [
          0,
          0,
          0,
          0,
          0
        ]
      }
    },
    "S4": {
      "4": {
        "involutions_including_identity": 10,
        "work": 1110,
        "count": 58,
        "optimum": 0,
        "witness": [
          0,
          0,
          0
        ]
      },
      "5": {
        "involutions_including_identity": 10,
        "work": 11110,
        "count": 10,
        "optimum": 0,
        "witness": [
          0,
          0,
          0,
          0
        ]
      },
      "6": {
        "involutions_including_identity": 10,
        "work": 111110,
        "count": 10,
        "optimum": 0,
        "witness": [
          0,
          0,
          0,
          0,
          0
        ]
      }
    }
  }
}
~~~
