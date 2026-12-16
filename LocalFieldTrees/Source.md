# Implementation for one p-adic world coordinate

Use [valuations.py](../ValuationScales/Valuations.md) and its dependencies. Import local_tree for the Engine registration. Run test_local_tree.py to check the boundary examples and 3,888 comparisons of germ evaluations with direct rational specializations. See the [argument](README.md) for the scalar reduction and its higher-dimensional generalization.

Set kind local_tree, prime, budget, legal, probes and replies. Budget is a nonnegative integer or null for the unpriced test. A template includes bind, a list of sort and name pairs, domain in the local variables, and predicate in the locals and the hidden field variable x. Include a nonnegative cost for each probe. Reserve names beginning with @. Use the quantifier-free valuation syntax. Verification replays the generated quantified tests up to and including the first failure, or all of them on success.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['local_tree.py', 'test_local_tree.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## local_tree.py

~~~python
"""Finite query trees on the p-adic line, allowing free measurements."""
from fractions import Fraction as F
from math import lcm
from itertools import product
import sys
import engine
import valuations as v

need = v.need


def join(op,args):
    neutral = op=="and"
    unique = {}
    for x in args:
        if x is not neutral:
            if x is (not neutral):
                return not neutral
            unique[engine.canonical(x)] = x
    xs = list(unique.values())
    return neutral if not xs else xs[0] if len(xs)==1 else [op,*xs]


def AND(*xs):
    return join("and",xs)


def OR(*xs):
    return join("or",xs)


def NOT(x):
    return not x if type(x) is bool else ["not",x]


def bind(q,names,h):
    return [q,names,h] if names and type(h) is not bool else h


def rename(g,env):
    if type(g) is list:
        return [rename(a,env) for a in g]
    if type(g) is dict:
        return {env.get(k,k):x for k,x in g.items()}
    return g


def period(g):
    if type(g) is bool:
        return 1
    if g[0] in ("and","or","not"):
        return lcm(*(period(h) for h in g[1:]))
    if g[0]=="power" or g[0]=="lin" and len(g)==6:
        return g[-1]
    return 1


def prenex(g):
    prefix = []
    def walk(h,env,flip=False):
        if type(h) is bool:
            return h
        op,*xs = h
        if op in ("exists","forall"):
            rho = env.copy()
            for sort,x in xs[0]:
                name = "@v"+str(len(prefix))
                rho[x] = name
                prefix.append(["forall" if (op=="forall")!=flip else "exists",sort,name])
            return walk(xs[1],rho,flip)
        if op in ("and","or","not"):
            return [op,*[walk(x,env,flip!=(op=="not")) for x in xs]]
        return rename(h,env)
    h = walk(g,{})
    return prefix,h


class Germ:
    # mode 0 is a point, 1 tends to a center, -1 tends to infinity.
    def __init__(self,p,name,mode=0,u=1,res=0):
        self.p,self.name,self.mode,self.u,self.res = p,name,mode,u,res

    def choices(self,form):
        b,terms = form
        rho = terms.copy()
        a = F(rho.pop("x",0))
        if not a:
            return [(True,[b,rho],0)]
        rho[self.name] = str(a)
        f = [b,rho]
        if not self.mode:
            return [(True,f,0)]
        large = [str(a*self.u),{}]
        if self.mode<0:
            return [(True,large,1)]
        z = ["zero",f]
        return [(z,large,1),(NOT(z),f,0)]

    def test(self,g):
        if type(g) is bool:
            return g
        op,*args = g
        if op in ("and","or","not"):
            return [op,*[self.test(h) for h in args]]
        if op in ("zero","unit","lead"):
            return OR(*(AND(dom,[op,f,*args[1:]]) for dom,f,e in self.choices(args[0])))
        if op in ("eq","lt"):
            a,b = args
            options = []
            for (d1,x,i),(d2,y,j) in product(self.choices(a),self.choices(b)):
                if i==j:
                    cond = [op,x,y]
                elif op=="eq":
                    cond = False
                elif i:
                    cond = True if self.mode<0 else ["zero",y]
                else:
                    cond = False if self.mode<0 else NOT(["zero",x])
                options.append(AND(d1,d2,cond))
            return OR(*options)
        weights = args[0] if op=="power" else args[2]
        options = []
        for row in product(*(self.choices(f) for a,f in weights)):
            guard = AND(*(d for d,f,i in row))
            terms = [[a,y] for (a,f),(d,y,i) in zip(weights,row)]
            k = sum(a*i for (a,f),(d,y,i) in zip(weights,row))
            if op=="power":
                n = args[1]
                if k:
                    terms.append([1,[self.p**((k*self.res)%n),{}]])
                cond = ["power",terms,n]
            else:
                rel,coeff,_,rhs,*m = args
                if m or not k:
                    cond = ["lin",rel,coeff,terms,rhs-k*self.res,*m]
                else:
                    positive = k*self.mode>0
                    truth = rel in (">",">=","!=") if positive else rel in ("<","<=","!=")
                    cond = AND(truth,*(NOT(["zero",f]) for a,f in terms))
            options.append(AND(guard,cond))
        return OR(*options)


class Game:
    def __init__(self,p):
        need(set(p)=={"kind","prime","budget","legal","probes","replies"}
             and p["kind"]=="local_tree")
        self.p = p
        self.b = p["budget"]
        need(self.b is None or type(self.b) is int and self.b>=0)
        self.m,self.r = 1,1
        def inspect(g,names):
            task = dict(kind="valuations",prime=p["prime"],formula=g,
                        prefix=[["exists",s,x] for s,x in names])
            self.m = max(self.m,v.parse(task,[])[-1])
            self.r = lcm(self.r,period(g))
        world = [["Qp","x"]]
        inspect(p["legal"],world)
        for key in ("probes","replies"):
            need(type(p[key]) is list and (key=="probes" or p[key]))
            for t in p[key]:
                names = t["bind"]
                need(type(names) is list and all(type(a) is list and len(a)==2
                     and type(a[1]) is str and not a[1].startswith("@") for a in names))
                need(set(t)=={"bind","domain","predicate"}|({"cost"} if key=="probes" else set()))
                if key=="probes":
                    need(type(t["cost"]) is int and t["cost"]>=0)
                inspect(t["domain"],names)
                inspect(t["predicate"],world+names)

    def modes(self,x):
        p = self.p["prime"]
        yield Germ(p,x)
        for sign in (1,-1):
            for u in range(1,p**self.m):
                if u%p:
                    for r in range(self.r):
                        yield Germ(p,x,sign,u,r)

    def parts(self):
        p,b = self.p,self.b
        yield bind("exists",[["Qp","x"]],p["legal"])
        def same(a,w):
            gs = []
            for q in p["probes"]:
                if b is not None and q["cost"]:
                    continue
                x,y = (z.test(q["predicate"]) for z in (a,w))
                eq = OR(AND(x,y),AND(NOT(x),NOT(y)))
                gs.append(bind("forall",q["bind"],OR(NOT(q["domain"]),eq)))
            return AND(w.test(p["legal"]),*gs)
        def win(states,remaining,depth):
            opts = []
            for t in p["replies"]:
                # Avoid capture by assigning fresh names before adding the history.
                names,dom,g = fresh(t,depth)
                ok = AND(*(OR(NOT(h),w.test(g)) for w,h in states))
                opts.append(bind("exists",names,AND(dom,bind("forall",[["Qp","@w"]],ok))))
            if remaining:
                for t in p["probes"]:
                    if not 0<t["cost"]<=remaining:
                        continue
                    names,dom,g = fresh(t,depth)
                    children = []
                    for op in (NOT,lambda x:x):
                        path = [(w,AND(h,op(w.test(g)))) for w,h in states]
                        children.append(win(path,remaining-t["cost"],depth+1))
                    opts.append(bind("exists",names,AND(dom,*children)))
            return OR(*opts)
        def fresh(t,i):
            names = [[s,"@b"+str(i)+"_"+str(j)] for j,(s,x) in enumerate(t["bind"])]
            rho = {x:y for (s,x),(_,y) in zip(t["bind"],names)}
            return names,rename(t["domain"],rho),rename(t["predicate"],rho)
        for a in self.modes("@a"):
            ok = win([(w,same(a,w)) for w in self.modes("@w")],b,1)
            cond = OR(NOT(a.test(p["legal"])),ok)
            yield bind("forall",[["Qp","@a"]] if a.mode>=0 else [],cond)

    def tasks(self):
        for g in self.parts():
            prefix,h = prenex(g)
            yield dict(kind="valuations",prime=self.p["prime"],prefix=prefix,formula=h)


def recognizes(p):
    try:
        Game(p)
        return True
    except (KeyError,TypeError,ValueError,IndexError,ArithmeticError,RecursionError):
        return False


def bounds(p):
    game = Game(p)
    return dict(law="p-adic limiting records",precision=game.m,period=game.r)


def solve(p):
    results = []
    for task in Game(p).tasks():
        z = v.solve(task)
        results.append(z)
        if not z["answer"]:
            return dict(answer=False,parts=results)
    return dict(answer=True,parts=results)


def verify(p,z):
    try:
        need(type(z) is dict and set(z)=={"answer","parts"} and type(z["parts"]) is list)
        n = 0
        for task in Game(p).tasks():
            result = z["parts"][n]
            n += 1
            need(v.verify(task,result))
            if not result["answer"]:
                return z["answer"] is False and n==len(z["parts"])
        return z["answer"] is True and n==len(z["parts"])
    except (KeyError,TypeError,ValueError,IndexError,ArithmeticError,RecursionError):
        return False


engine.MODULES["local_tree"] = sys.modules[__name__]
~~~

## test_local_tree.py

~~~python
import local_tree as l
import engine
from time import monotonic

X = [0,{"x":1}]
T = [0,{"x":1,"t":-1}]
Z = ["zero",X]


def query(g,b=None,c=None):
    t = dict(bind=b or [],domain=True,predicate=g)
    if c is not None:
        t["cost"] = c
    return t


def task():
    return dict(kind="local_tree",prime=2,budget=None,legal=True,probes=[],
                replies=[query(Z),query(["not",Z])])


def check(p,b):
    t = monotonic()
    z = l.solve(p)
    print(b,z["answer"],round(monotonic()-t,3),len(str(z)),flush=True)
    assert z["answer"] is b and l.verify(p,z)
    assert not l.verify(p,dict(z,answer=not b))


def run():
    p = task()
    check(p,False)
    p["probes"] = [query(Z,c=2)]
    check(dict(p,budget=1),False)
    check(dict(p,budget=2),True)
    assert engine.verify(p,engine.solve(p))
    # All valuation thresholds identify zero pointwise but never in finite time.
    cut = ["lin","<",{"i":-1},[[1,X]],0]
    p["probes"] = [query(cut,[["Z","i"]],0)]
    check(p,False)
    check(dict(p,budget=0),False)
    p["legal"] = ["or",Z,["lin","<",{},[[1,X]],9]]
    check(p,True)
    p = task()
    p["replies"] = [query(["zero",T],[["Qp","t"]])]
    check(p,False)
    p["probes"] = [query(["zero",T],[["Qp","t"]],0)]
    check(p,False)


if __name__=="__main__":
    run()


def compare():
    from fractions import Fraction as F
    def evaluate(g,values,p):
        # Direct specialization of affine tests at ordinary rational points.
        z = dict(kind="valuations",prime=p,formula=g,
                 prefix=[["exists","Qp",k] for k in values])
        _,_,fields,_,forms,fn,m = l.v.parse(z,[])
        row = [1]+[values[k] for k in fields]
        data = {a:l.v.point(sum(t*u for t,u in zip(a,row)),p,m) for a in forms}
        def b(h):
            if type(h) is bool:
                return h
            op,*args = h
            if op=="not":
                return not b(args[0])
            if op in ("and","or"):
                return (all if op=="and" else any)(map(b,args))
            assert not args[0]
            return {"=":0==args[1],"<":0<args[1],">=":0>=args[1],
                    "mod":len(args)==3 and args[1]%args[2]==0}[op]
        return b(fn(data))
    count = 0
    for p in (2,3):
        for a in (F(0),F(-1),F(3,2)):
            for t in (a,F(0),F(2)):
                for sign in (1,-1):
                    for r in range(6):
                        for u in (1,1+p):
                            germ = l.Germ(p,"c",sign,u,r)
                            x = F(p)**(60*sign+r)*u+(a if sign==1 else 0)
                            fs = [["zero",T],["lt",X,T],["eq",X,T],["lt",T,X],
                                  ["unit",T,2,1],["lead",X,1],
                                  ["power",[[1,X],[2,T]],2],
                                  ["lin",">=",{},[[2,T],[-1,X]],1],
                                  ["lin","mod",{},[[1,T],[-1,X]],2,3]]
                            for g in fs:
                                assert evaluate(g,{"x":x,"t":t},p)==evaluate(
                                      germ.test(g),{"c":a,"t":t},p)
                                count += 1
    print(count,"direct germ comparisons")


if __name__=="__main__":
    compare()
~~~
