# Uncapped semialgebraic strategy solver

Use Python 3.11 or later with the standard library and the modules from [EngineArithmetic](../EngineArithmetic/Source.md), [RealObservationCharts](../RealObservationCharts/RealCharts.md), [RealStrategyTables](../RealStrategyTables/RealGraph.md) and [AdaptiveRealProbes](../AdaptiveRealProbes/AdaptiveReal.md). Keep these files together, import `finite_real` and run `python test_finite_real.py`.

Use the bounded probe format with kind `finite_real` and omit the budget field. The function `base()` below gives a complete example. The function `finite_real.solve(p)` returns an existence decision and a quantifier-free formula in the free design parameters. The verifier recomputes the reduction. The separate function `finite_real.optimum(p)` returns None for impossibility and otherwise returns a bounded solver result at a sufficient cap, including the least price and a tree. The positive-price and nonempty-world requirements are those of the bounded planner.

The tests exercise bisection, missing probes, failure at a missing endpoint and at infinity, an equality sensor, a variable target error, and two-variable examples with and without a product sensor. The code is intended for small descriptions. It does not give a practical runtime bound on general flag elimination.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['finite_real.py', 'test_finite_real.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## finite_real.py

~~~python
"""Decide finite solvability for semialgebraic probe and answer families."""
from math import comb
import sys
import engine
import real_charts as r
import adaptive_real as ar

need = r.need


def group(op,fs):
    neutral = op=="and"
    parts = {}
    for f in fs:
        if f is not neutral:
            if f is (not neutral):
                return not neutral
            parts[engine.canonical(f)] = f
    xs = list(parts.values())
    return neutral if not xs else xs[0] if len(xs)==1 else [op,*xs]


def AND(*fs):
    return group("and",fs)


def OR(*fs):
    return group("or",fs)


def NOT(f):
    if type(f) is bool:
        return not f
    return f[1] if f[0]=="not" else ["not",f]


def times(*xs):
    return ["*",*xs] if xs else 1


def plus(xs):
    xs = list(xs)
    return ["+",*xs] if xs else 0


def term(names,powers,c):
    return times(c,*(v if k==1 else ["pow",v,k] for v,k in zip(names,powers) if k))


def expr(names,p):
    return plus(term(names,i,c) for i,c in p)


def project(names,bound,formula,op="exists"):
    if not bound or type(formula) is bool:
        return formula
    # Eliminate just one block. Discard signs unnecessary for this result.
    out = r.eliminate(names,[[op,v] for v in bound],[formula])
    good = [s for s,b in zip(out["signs"],out["values"]) if b[0]]
    bad = [s for s,b in zip(out["signs"],out["values"]) if not b[0]]
    if not good or not bad:
        return bool(good)
    fam = r.decode(out["polynomials"],len(names))
    keep = list(range(len(fam)))
    for i in reversed(range(len(fam))):
        ix = [k for k in keep if k!=i]
        pack = lambda rows:{tuple(row[j] for j in ix) for row in rows}
        if pack(good).isdisjoint(pack(bad)):
            keep = ix
    def sign(j,v):
        return [{-1:"<",0:"=",1:">"}[v],expr(names,fam[j]),0]
    small = good if len(good)<=len(bad) else bad
    rules = OR(*(AND(*(sign(j,row[j]) for j in keep)) for row in small))
    return rules if small is good else NOT(rules)


def lex(op,seq):
    # Read the first nonzero coefficient.
    result = op in ("=","<=",">=")
    for c in reversed(seq):
        success = ([">",c,0] if op in (">",">=") else ["<",c,0] if op in ("<","<=")
                   else ["!=",c,0] if op=="!=" else False)
        result = OR(success,AND(["=",c,0],result))
    return result


def lift(f,names,coefficients):
    if type(f) is bool:
        return f
    op,*args = f
    if op in ("and","or","not"):
        return [op,*[lift(g,names,coefficients) for g in args]]
    p = r.parse(names,[],[f])[0][0]
    return lex(op,coefficients(p))


class Line:
    def __init__(self,mode,name):
        self.mode,self.name = mode,name
        self.params = [name] if abs(mode)<2 else []
        self.valid = True

    def test(self,f,outer,x):
        def coefficients(p):
            d = self.mode
            m = max((i[-1] for i,c in p),default=0)
            if abs(d)==2:
                return [plus(term(outer,i[:-1],c*(d//2)**j)
                        for i,c in p if i[-1]==j) for j in range(m,-1,-1)]
            return [plus(term(outer+[self.name],(*i[:-1],i[-1]-j),
                              c*comb(i[-1],j)*d**j) for i,c in p if i[-1]>=j)
                    for j in range(m+1 if d else 1)]
        return lift(f,outer+x,coefficients)


def dot(a,b):
    return plus(times(x,y) for x,y in zip(a,b))


class Flag:
    def __init__(self,mons,x,k,name):
        d = len(mons)
        self.mons = mons
        self.rows = [[name+str(i)+"_"+str(j) for j in range(d)] for i in range(k)]
        self.params = [v for row in self.rows for v in row]
        conditions = [["=",dot(self.rows[i],self.rows[j]),int(i==j)]
                      for i in range(k) for j in range(i+1)]
        y = [term(x,i,1) for i in mons]
        a = [dot(v,y) for v in self.rows]
        if k<d:
            conditions.append(["=",dot(y,y),dot(a,a)])
        eps = "@epsilon"
        conditions += [[">",v,0] for v in a]
        conditions += [["<",v,times(eps,u)] for u,v in zip(a,a[1:])]
        close = project(self.params+[eps],x,AND(*conditions))
        self.valid = project(self.params,[eps],OR(["<=",eps,0],close),"forall")

    def test(self,f,outer,x):
        def coefficients(p):
            n = len(outer)
            return [plus(times(term(outer,i[:n],c),row[self.mons.index(i[n:])])
                         for i,c in p) for row in self.rows]
        return lift(f,outer+x,coefficients)


def flags(p,name):
    x,z = p["world"],p["free"]
    if len(x)==1:
        return [Line(j,name) for j in (0,-1,1,-2,2)]
    mons = {(0,)*len(x)}
    def collect(coords,f):
        for poly in r.parse(coords+x,[],[f])[0]:
            mons.update(i[len(coords):] for i,c in poly)
    collect(z,p["legal"])
    for row in [*p["probes"].values(),*p["replies"].values()]:
        collect(z+row["bind"],row["predicate"])
    return [Flag(sorted(mons),x,k,name) for k in range(1,len(mons)+1)]


def scalar_task(p):
    # Detect a common monomial in all probes. The real answer need not factor.
    from math import gcd
    z,x = p["free"],p["world"]
    if len(x)<=1 or not p["probes"]:
        return p
    base = set()
    for q in p["probes"].values():
        polys = r.parse(z+q["bind"]+x,[],[q["predicate"]])[0]
        for poly in polys:
            for i,c in poly:
                row = i[-len(x):]
                if any(row):
                    base.add(tuple(t//gcd(*row) for t in row))
    if len(base)!=1:
        return p
    power = base.pop()
    t = "@T"
    cond = AND(p["legal"],["=",t,term(x,power,1)])
    probes,replies = {},{}
    for key,q in p["probes"].items():
        outer = z+q["bind"]
        def subst(poly):
            return [plus(times(term(outer,i[:len(outer)],c),
                        ["pow",t,gcd(*i[len(outer):])]) for i,c in poly)]
        probes[key] = dict(q,predicate=lift(q["predicate"],outer+x,subst))
    for key,a in p["replies"].items():
        outer = z+a["bind"]+[t]
        g = project(outer,x,OR(NOT(cond),a["predicate"]),"forall")
        replies[key] = dict(a,predicate=g)
    return dict(p,world=[t],legal=project(z+[t],x,cond),probes=probes,replies=replies)


def designs(p):
    p = scalar_task(p)
    z,x = p["free"],p["world"]
    legal = project(z,x,p["legal"])
    zs = AND(p["allowed"],legal)
    if zs is False:
        return False
    left,right = flags(p,"@L"),flags(p,"@R")
    def possible(v):
        return AND(v.valid,v.test(p["legal"],z,x))
    def match(v,w):
        fs = []
        for q in p["probes"].values():
            env = z+q["bind"]
            a = v.test(q["predicate"],env,x)
            b = w.test(q["predicate"],env,x)
            same = OR(AND(a,b),AND(NOT(a),NOT(b)))
            fs.append(project(z+v.params+w.params,q["bind"],
                              OR(NOT(q["domain"]),same),"forall"))
        return AND(*fs)
    for v in left:
        classes = [(w,AND(possible(w),match(v,w))) for w in right]
        options = []
        for ans in p["replies"].values():
            env = z+ans["bind"]
            covers = ans["domain"]
            for w,same in classes:
                good = w.test(ans["predicate"],env,x)
                covers = AND(covers,project(env+v.params,w.params,
                                             OR(NOT(same),good),"forall"))
            options.append(project(z+v.params,ans["bind"],covers))
        zs = AND(zs,project(z,v.params,OR(NOT(possible(v)),OR(*options)),"forall"))
        if zs is False:
            break
    return zs


def recognizes(p):
    try:
        return (type(p) is dict and p.get("kind")=="finite_real" and "budget" not in p
                and ar.recognizes(dict(p,kind="adaptive_real",budget=0)))
    except (ValueError,TypeError,KeyError,IndexError):
        return False


def bounds(p):
    return dict(law="finite real strategy",dimension=len(p["world"]))


def solve(p):
    need(recognizes(p))
    f = designs(p)
    answer = r.eliminate([],[["exists",v] for v in p["free"]],[f])["values"][0][0]
    need(type(answer) is bool)
    return dict(answer=answer,designs=f)


def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,KeyError,ValueError,IndexError,ArithmeticError,RecursionError):
        return False


def optimum(p):
    if not solve(p)["answer"]:
        return None
    b = 0
    while True:
        task = dict(p,kind="adaptive_real",budget=b)
        r0 = ar.solve(task)
        if r0["answer"]:
            need(ar.verify(task,r0))
            return r0
        b = max(1,b*2)


engine.MODULES["finite_real"] = sys.modules[__name__]
~~~

## test_finite_real.py

~~~python
import finite_real as f
import engine
from time import monotonic


def base():
    return dict(kind="finite_real",free=[],allowed=True,world=["x"],
      legal=["and",[">=","x",0],["<=","x",1]],
      probes={"threshold":dict(bind=["q"],domain=True,predicate=[">=","x","q"],cost=1)},
      replies={"estimate":dict(bind=["a"],domain=True,
                predicate=["<=",["pow",["*",4,["-","x","a"]],2],1])})


def test(p,want):
    t = monotonic()
    r = f.solve(p)
    print(r["answer"],round(monotonic()-t,2),len(str(r)),flush=True)
    assert r["answer"] is want and f.verify(p,r)
    assert not f.verify(p,dict(r,answer=not want))
    return r


def run():
    p = base()
    test(p,True)
    assert f.optimum(p)["price"]==1
    test(dict(p,probes={}),False)
    test(dict(p,legal=True),False)
    test(dict(p,legal=False),False)
    d = p["replies"]["estimate"]
    d["predicate"] = ["=","x","a"]
    test(p,False)
    p["legal"] = ["and",[">","x",0],["<","x",1]]
    d["predicate"] = ["<=","x","a"]
    d["domain"] = ["<","a",1]
    test(p,False)
    p["legal"] = ["and",[">","x",0],["<","x",["*",2,"x"]]]
    d["domain"] = True
    test(p,False)
    p = base()
    p["probes"]["threshold"]["predicate"] = ["=", "x","q"]
    test(p,False)
    p = base()
    p["free"] = ["e"]
    p["allowed"] = [">=","e",0]
    p["replies"]["estimate"]["predicate"] = ["<=",["pow",["-","x","a"],2],["pow","e",2]]
    result = test(p,True)
    for e in range(3):
        assert f.r.eliminate([],[["exists","e"]],
             [f.AND(["=","e",e],result["designs"])])["values"][0][0]==(e>0)
    print("region verified")


if __name__=="__main__":
    run()


def two_variables():
    f0 = ["*","x","y"]
    p = dict(base(),world=["x","y"],legal=True,probes={},
             replies={"bound":dict(bind=["u"],domain=True,predicate=["<",f0,"u"])})
    test(p,False)
    p["probes"] = {"cut":dict(bind=["q"],domain=True,predicate=[">=",f0,"q"],cost=1)}
    p["replies"] = {"pos":dict(bind=[],domain=True,predicate=[">=",f0,0]),
                    "neg":dict(bind=[],domain=True,predicate=["<",f0,0])}
    test(p,True)
    assert engine.verify(p,engine.solve(p))
    print("two-variable checks passed")


if __name__=="__main__":
    two_variables()
~~~
