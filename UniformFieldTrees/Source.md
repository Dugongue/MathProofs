# Implementation

Use [closed_fields.py](../CharacteristicProfiles/ClosedFields.md) and its Engine dependencies. Import field_tree for registration. Use the polynomial syntax of closed_fields. Reserve names beginning with @. See [the proof](README.md) and test_field_tree.py for full examples.

Set kind to field_tree, characteristic to a prime, zero or "all", budget to a nonnegative integer or null for unpriced feasibility. Declare design and world lists, allowed and legal formulas, and lists probes and replies. Each template has bind, domain and predicate. A probe also has cost. The answer for "all" requires feasibility in every characteristic. The profile and design formula always cover all characteristics. Game(problem).cap() computes the uniform height at the specified budget. prices(problem) ignores the input budget and characteristic, returning the minimum price over designs by characteristic with None for impossibility.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['field_tree.py', 'test_field_tree.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## field_tree.py

~~~python
"""Finite priced strategies over algebraically closed fields."""
import sys
import engine
import closed_fields as c
from closed_fields import need, both, either, neg, literal, TRUE, FALSE


def quantify(D,names,op="exists"):
    if D in (TRUE,FALSE):
        return D
    return c.eliminate(D,[(op,v) for v in names])


def rename(A,rho):
    return tuple(sorted((tuple(sorted((rho.get(v,v),e) for v,e in m)),a) for m,a in A))


def transform(D,zero):
    return either(*(both(*(zero(P) if b else neg(zero(P)) for P,b in clause))
                    for clause in D))


def renamed(D,rho):
    return transform(D,lambda P:literal(rename(P,rho)))


def variable(v):
    return ((((v,1),),1),)


def total(terms):
    z = ()
    for a in terms:
        z = c.add(z,a)
    return z


def human(D):
    return ["or",*[["and",*[["zero",[[k,dict(m)] for m,k in P]] if b else
               ["not",["zero",[[k,dict(m)] for m,k in P]]] for P,b in sorted(h)]]
                  for h in sorted(D,key=lambda s:sorted(s))]]


class Type:
    def __init__(self,x,name,mons,generic=False):
        self.x = x
        self.valid = TRUE
        self.params = []
        self.generic = generic
        if generic:
            return
        n = 1 if len(x)==1 else len(mons)
        self.anchors = [{v:name+str(i)+"_"+str(j) for j,v in enumerate(x)}
                        for i in range(n)]
        self.params = [s for a in self.anchors for s in a.values()]
        degree = max(sum(e for v,e in m) for m in mons)
        if len(x)<=1 or degree<=1:
            return
        # Test simultaneous avoidance on the pullback of the anchor span.
        lam = ["@lambda"+str(i) for i in range(n)]
        conditions = []
        for m in mons:
            P = ((m,1),)
            linear = total(c.mul(variable(z),rename(P,a)) for z,a in zip(lam,self.anchors))
            conditions.append(literal(c.add(P,linear,-1)))
        coeff = []
        guards = []
        for i in range(degree**len(mons)):
            row = ["@C"+str(i)+"_"+str(j) for j in range(len(mons))]
            coeff.extend(row)
            P = total(c.mul(variable(v),((m,1),)) for v,m in zip(row,mons))
            guards.append(self.zero(P))
            conditions.append(literal(P,False))
        meet = quantify(both(*conditions),x+lam)
        self.valid = quantify(either(meet,*guards),coeff,"forall")

    def zero(self,P):
        if self.generic:
            return both(*(literal(B) for B in c.split(P,self.x[0])))
        return both(*(literal(rename(P,a)) for a in self.anchors))

    def eval(self,D):
        return transform(D,self.zero)


def names(xs):
    need(type(xs) is list and all(c.name(x) and not x.startswith("@") for x in xs))
    return xs


class Game:
    def __init__(self,p):
        need(set(p)=={"kind","characteristic","design","world","allowed","legal",
                      "probes","replies","budget"} and p["kind"]=="field_tree")
        need(c.valid_characteristic(p["characteristic"]))
        b = p["budget"]
        need(b is None or type(b) is int and b>=0)
        z,x = self.z,self.x = names(p["design"]),names(p["world"])
        need(len(set(z+x))==len(z+x))
        self.b = b
        self.allowed = c.parse_formula(p["allowed"],set(z))
        self.mons = {()}
        def read(g,env):
            f = c.parse_formula(g,set(env))
            for h in f:
                for P,_ in h:
                    for m,k in P:
                        self.mons.add(tuple((v,e) for v,e in m if v in x))
            return f
        self.legal = read(p["legal"],z+x)
        self.queries,self.answers = [],[]
        for key,out in (("probes",self.queries),("replies",self.answers)):
            need(type(p[key]) is list and (key=="probes" or p[key]))
            for t in p[key]:
                a = names(t["bind"])
                need(len(set(z+x+a))==len(z+x+a))
                cost = None
                if key=="probes":
                    cost = t["cost"]
                    need(type(cost) is int and cost>=0)
                need(set(t)=={"bind","domain","predicate"}|({"cost"} if cost is not None else set()))
                out.append((a,c.parse_formula(t["domain"],set(z+a)),
                            read(t["predicate"],z+x+a),cost))

    def types(self,s):
        return [Type(self.x,s,sorted(self.mons),g) for g in
                ([False,True] if len(self.x)==1 else [False])]

    def bind(self,t,i):
        a,dom,g,cost = t
        xs = ["@p"+str(i)+"_"+str(j) for j in range(len(a))]
        rho = dict(zip(a,xs))
        return xs,renamed(dom,rho),renamed(g,rho)

    def designs(self):
        result = both(self.allowed,quantify(self.legal,self.x))
        if not result:
            return FALSE
        right = self.types("@R")
        def legal(w):
            return both(w.valid,w.eval(self.legal))
        def same(v,w):
            cond = legal(w)
            for q in self.queries:
                if self.b is not None and q[-1]:
                    continue
                xs,dom,g = self.bind(q,0)
                a,b = v.eval(g),w.eval(g)
                eq = either(both(a,b),both(neg(a),neg(b)))
                cond = both(cond,quantify(either(neg(dom),eq),xs,"forall"))
            return cond
        def win(states,b,d):
            opts = []
            for a in self.answers:
                xs,dom,g = self.bind(a,d)
                ok = both(dom,*(quantify(either(neg(h),w.eval(g)),w.params,"forall")
                                 for w,h in states))
                opts.append(quantify(ok,xs))
            if b:
                for q in self.queries:
                    if not 0<q[-1]<=b:
                        continue
                    xs,dom,g = self.bind(q,d)
                    children = []
                    for flip in (neg,lambda x:x):
                        path = [(w,both(h,flip(w.eval(g)))) for w,h in states]
                        children.append(win(path,b-q[-1],d+1))
                    opts.append(quantify(both(dom,*children),xs))
            return either(*opts)
        for v in self.types("@L"):
            opt = win([(w,same(v,w)) for w in right],self.b,1)
            result = both(result,quantify(either(neg(legal(v)),opt),v.params,"forall"))
            if not result:
                break
        return result

    def bounded(self,height):
        need(type(height) is int and height>=0)
        def rec(h,b,d):
            opts = []
            for a in self.answers:
                xs,dom,g = self.bind(a,d)
                ok = quantify(either(neg(h),g),self.x,"forall")
                opts.append(quantify(both(dom,ok),xs))
            if d<height:
                for q in self.queries:
                    if b is not None and b<q[-1]:
                        continue
                    xs,dom,g = self.bind(q,d)
                    rest = None if b is None else b-q[-1]
                    children = [rec(both(h,t),rest,d+1) for t in (g,neg(g))]
                    opts.append(quantify(both(dom,*children),xs))
            return either(*opts)
        return both(self.allowed,quantify(self.legal,self.x),rec(self.legal,self.b,0))

    def cap(self):
        good = self.designs()
        d = 0
        while True:
            missing = both(good,neg(self.bounded(d)))
            profile = c.profile(quantify(missing,self.z))
            if not profile["generic"] and not profile["exceptions"]:
                return d
            d += 1


def recognizes(p):
    try:
        Game(p)
        return True
    except (ValueError,TypeError,KeyError,IndexError,AttributeError,RecursionError):
        return False


def bounds(p):
    return dict(law="constructible strategies",features=len(Game(p).mons))


def solve(p):
    game = Game(p)
    good = game.designs()
    D = quantify(good,game.z)
    profile = c.profile(D)
    char = p["characteristic"]
    ans = (profile["generic"] and not profile["exceptions"]) if char=="all" else c.truth(D,char)
    return dict(answer=ans,profile=profile,designs=human(good))


def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (ValueError,TypeError,KeyError,IndexError,AttributeError,RecursionError,ArithmeticError):
        return False


def prices(p):
    game = Game(dict(p,budget=None))
    limit = game.cap()*max([0]+[q[-1] for q in game.queries])
    tests = [solve(dict(p,budget=b))["profile"] for b in range(limit+1)]
    def value(k):
        return next((i for i,t in enumerate(tests)
                     if t["generic"]!=(k in t["exceptions"])),None)
    keys = sorted({k for t in tests for k in t["exceptions"]})
    return dict(generic=value(0),exceptions=[[k,value(k)] for k in keys if value(k)!=value(0)])


engine.MODULES["field_tree"] = sys.modules[__name__]
~~~

## test_field_tree.py

~~~python
import field_tree as ft
import engine


def zero(*terms):
    return ["zero",[[k,m] for k,m in terms]]


def template(g,*args,cost=None):
    t = dict(bind=list(args),domain=True,predicate=g)
    if cost is not None:
        t["cost"] = cost
    return t


def base():
    equal = zero((1,{"x":1}),(-1,{"t":1}))
    return dict(kind="field_tree",characteristic="all",world=["x"],design=[],
                allowed=True,legal=True,budget=None,probes=[template(equal,"t",cost=1)],
                replies=[template(equal,"t")])


def run():
    p = base()
    assert ft.prices(p)==dict(generic=None,exceptions=[])
    p["legal"] = zero((1,{"x":2}),(-1,{}))
    assert ft.prices(p)==dict(generic=1,exceptions=[[2,0]])
    print("exact recovery",ft.prices(p))
    assert engine.verify(p,engine.solve(p))
    p["legal"] = True
    p["replies"][0]["predicate"] = ["not",p["replies"][0]["predicate"]]
    assert ft.prices(p)==dict(generic=1,exceptions=[])
    p["probes"][0]["cost"] = 0
    assert ft.Game(dict(p,budget=0)).cap()==1
    print("free avoidance")
    p = base()
    p["design"] = ["z"]
    p["legal"] = zero((1,{"x":2}),(-1,{"z":1}))
    p["budget"] = 0
    ans = ft.solve(p)
    D = ft.c.parse_formula(ans["designs"],{"z"})
    for z in range(-4,5):
        at = ft.c.parse_formula(zero((1,{"z":1}),(-z,{})),{"z"})
        out = ft.quantify(ft.both(D,at),["z"])
        for k in (0,2,3,5,7):
            assert ft.c.truth(out,k)==(k==2 or (z%k==0 if k else z==0))
    print("45 design checks")
    p = base()
    p["world"] = ["x","y"]
    g = zero((1,{"x":1}),(-1,{"y":1}))
    p["probes"] = [template(g,cost=4)]
    p["replies"] = [template(g),template(["not",g])]
    assert ft.prices(p)==dict(generic=4,exceptions=[])
    print("affine plane check")


if __name__=="__main__":
    run()


def more():
    for n in (2,):
        p = base()
        p["legal"] = zero((1,{"x":n}),(-1,{}))
        g = ft.Game(p)
        assert g.cap()==n-1
        v = ft.prices(p)
        print(n,v,flush=True)
        assert v==dict(generic=n-1,exceptions=[[2 if n==4 else n,0]])
    p = base()
    p["legal"] = ["or",zero((1,{"x":1})),zero((1,{"x":1}),(-1,{}))]
    p["probes"][0]["domain"] = zero((35,{}))
    assert ft.prices(p)==dict(generic=None,exceptions=[[5,1],[7,1]])
    print("exceptional feasibility passed")


if __name__=="__main__":
    more()
~~~
