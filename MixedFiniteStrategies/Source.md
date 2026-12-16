# Mixed finite decision code

Use [real_automata.py](../RealAutomata/Source.md) and its dependencies. Import joint_tree to register the kind. The [proof](README.md) describes the semantics. Run test_joint_tree.py to reproduce the examples.

Declare the global digits and real names and supply world with another pair of lists. Each named probe and reply template has local digits and real lists, a domain and a predicate. A probe also has cost. Reserve names beginning with @. The fields allowed and legal constrain designs and worlds. Use true or false, Boolean connectives and ["D",expr] or ["R",expr] as in real_automata. Put digit quantifiers inside a D block. Use null for no budget bound or a nonnegative integer.

The result of solve is the real_automata output for the successful designs. To retain the cap as the last natural track call real_automata.solve(joint_tree.Game(problem).task(True)). Call optimum for the minimum over all designs, or None if impossible.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['joint_tree.py', 'test_joint_tree.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## joint_tree.py

~~~python
"""Decide finite mixed strategies using a shared digit bound and real flags."""
import sys
import engine
import finite_real as f
import real_automata as ra
from finite_real import AND,OR,NOT,need
import adaptive_real as ar


def D(a):
    return a if type(a) is bool else ["D",a]


def R(a):
    return a if type(a) is bool else ["R",a]


def wrap(h,d,r,op):
    for v in reversed(r):
        h = [op+"R",v,h]
    for v in reversed(d):
        h = [op+"D",v,h]
    return h


def digit(g,u):
    if type(g) is bool:
        return g
    op,*a = g
    if op in ("eq","le"):
        return [op,{u.get(k,k):c for k,c in a[0].items()},a[1]]
    if op=="coef":
        return [op,a[0],[u.get(k,k) for k in a[1]],a[2]]
    if op in ("exists","forall","countmod","infinite","sparse","summable"):
        return [op,*a[:-1],digit(a[-1],u)]
    return [op,*[digit(v,u) for v in a]]


def translate(g,u,real):
    if type(g) is bool:
        return g
    op,*args = g
    if op=="D":
        return D(digit(args[0],u))
    if op=="R":
        return R(real(ar.rename(args[0],u)))
    need(op in ("and","or","not","iff"))
    return [op,*[translate(h,u,real) for h in args]]


def names(p):
    d,r = p["digits"],p["real"]
    need(type(d) is list and type(r) is list)
    need(all(type(v) is str and v and not v.startswith("@") for v in d+r))
    return d,r


class Game:
    def __init__(self,p):
        need(set(p)=={"kind","digits","real","world","probes","replies","allowed","legal",
                      "budget","prime","precision","series"} and p["kind"]=="joint_tree")
        b = self.b = p["budget"]
        need(b is None or type(b) is int and b>=0)
        self.p = p
        d,r = self.d,self.r = names(p)
        w,x = self.w,self.x = names(p["world"])
        need(set(p["world"])=={"digits","real"} and len(set(d+r+w+x))==len(d+r+w+x))
        c = ra.Compiler(p)
        self.features = []
        def inspect(g,ds,rs,world=False):
            # Internal names are reserved even inside digit quantifiers.
            def safe(a):
                if type(a) is str:
                    need(not a.startswith("@"))
                elif type(a) is list:
                    for t in a:
                        safe(t)
                elif type(a) is dict:
                    for k in a:
                        safe(k)
            safe(g)
            c.compile(g,tuple(ds),tuple(rs),True)
            def collect(h):
                if world:
                    self.features.append((rs[:-len(x)] if x else rs,h))
                return h
            translate(g,{},collect)
        inspect(p["allowed"],d,r)
        inspect(p["legal"],d+w,r+x,True)
        for group in ("probes","replies"):
            need(type(p[group]) is dict and (group=="probes" or p[group]))
            for k,t in p[group].items():
                need(type(k) is str and k)
                fields = {"digits","real","domain","predicate"}
                if group=="probes":
                    fields.add("cost")
                    need(type(t["cost"]) is int and t["cost"]>=0)
                need(set(t)==fields)
                a,y = names(t)
                need(len(set(d+r+w+x+a+y))==len(d+r+w+x+a+y))
                inspect(t["domain"],d+a,r+y)
                inspect(t["predicate"],d+w+a,r+y+x,True)

    def flags(self,name):
        if not self.x:
            class Empty:
                valid = True
                params = []
                def test(self,g,outer,x):
                    return g
            return [Empty()]
        if len(self.x)==1:
            return [f.Line(i,name) for i in (0,-1,1,-2,2)]
        mons = {(0,)*len(self.x)}
        for rs,h in self.features:
            for poly in f.r.parse(rs+self.x,[],[h])[0]:
                mons.update(i[len(rs):] for i,c in poly)
        return [f.Flag(sorted(mons),self.x,k,name) for k in range(1,len(mons)+1)]

    def task(self,keep=False):
        p,b = self.p,self.b
        def fresh(xs,s):
            return ["@"+s+str(i) for i in range(len(xs))]
        l,t = fresh(self.w,"l"),fresh(self.w,"t")
        def event(v,ds,g,u=None,local=None):
            rho = dict(zip(self.w,ds))
            rho.update(u or {})
            return translate(g,rho,lambda h:v.test(h,self.r+(local or []),self.x))
        def legal(v,ds):
            return AND(R(v.valid),event(v,ds,p["legal"]))
        def bind(row,s):
            a,y = names(row)
            ds,rs = fresh(a,"d"+s+"_"),fresh(y,"r"+s+"_")
            u = dict(zip(a+y,ds+rs))
            dom = translate(row["domain"],u,lambda h:h)
            cap = AND(*(D(["le",{v:1,"@m":-1},0]) for v in ds))
            def bit(v,i):
                return event(v,i,row["predicate"],u,rs)
            return ds,rs,AND(dom,cap),bit
        def same(v,w):
            tests = [legal(w,t)]
            for q in p["probes"].values():
                if b is not None and q["cost"]:
                    continue
                ds,rs,dom,bit = bind(q,"0")
                agree = ["iff",bit(v,l),bit(w,t)]
                tests.append(wrap(OR(NOT(dom),agree),ds,rs,"all"))
            return AND(*tests)
        def win(states,budget,depth):
            opts = []
            for a in p["replies"].values():
                ds,rs,dom,bit = bind(a,str(depth))
                good = [wrap(OR(NOT(h),bit(w,t)),t,w.params,"all") for w,h in states]
                opts.append(wrap(AND(dom,*good),ds,rs,"any"))
            if budget:
                for q in p["probes"].values():
                    if not 0<q["cost"]<=budget:
                        continue
                    ds,rs,dom,bit = bind(q,str(depth))
                    children = []
                    for fun in (NOT,lambda z:z):
                        path = [(w,AND(h,fun(bit(w,t)))) for w,h in states]
                        children.append(win(path,budget-q["cost"],depth+1))
                    opts.append(wrap(AND(dom,*children),ds,rs,"any"))
            return OR(*opts)
        guards = [p["allowed"],wrap(p["legal"],self.w,self.x,"any")]
        right = self.flags("@W")
        for v in self.flags("@V"):
            winner = win([(w,same(v,w)) for w in right],b,1)
            guards.append(wrap(OR(NOT(legal(v,l)),winner),l,v.params,"all"))
        g = AND(*guards)
        return dict(kind="real_automata",prime=p["prime"],precision=p["precision"],
                    series=p["series"],digits=self.d+(["@m"] if keep else []),real=self.r,
                    formula=g if keep else ["anyD","@m",g])


def recognizes(p):
    try:
        Game(p)
        return True
    except (TypeError,KeyError,ValueError,IndexError,AttributeError,RecursionError):
        return False


def bounds(p):
    return dict(law="mixed finite strategy",paid_budget=p["budget"])


def solve(p):
    return ra.solve(Game(p).task())


def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (ValueError,KeyError,TypeError,IndexError,AttributeError,ArithmeticError,RecursionError):
        return False


def optimum(p):
    if not solve(dict(p,budget=None))["answer"]:
        return None
    b = 0
    while not solve(dict(p,budget=b))["answer"]:
        b += 1
    return b


engine.MODULES["joint_tree"] = sys.modules[__name__]
~~~

## test_joint_tree.py

~~~python
import joint_tree as j
from joint_tree import D,R,AND
import engine


def base():
    # Estimate x and recover n. An unbounded n forces infinitely many leaves.
    dx = D(["eq",{"n":1,"a":-1},0])
    dy = R(["<=",["pow",["*",4,["-","x","y"]],2],1])
    return dict(kind="joint_tree",prime=2,precision=1,series={},budget=None,
                digits=["k"],real=[],allowed=True,world=dict(digits=["n"],real=["x"]),
                legal=AND(D(["le",{"n":1,"k":-1},0]),
                           R(["and",[">=","x",0],["<=","x",1]])),
                probes={"read":dict(digits=["i"],real=["t"],cost=0,domain=True,
                   predicate=AND(D(["eq",{"n":1,"i":-1},0]),R([">=","x","t"])))},
                replies={"give":dict(digits=["a"],real=["y"],domain=True,
                          predicate=AND(dx,dy))})


def check():
    p = base()
    z = j.solve(p)
    assert z["answer"]
    print("per-design solvability",z)
    t = j.Game(p).task(True)
    result = j.ra.solve(t)
    for k in range(9):
        for m in range(9):
            h = j.ra.fiber(t,result,[k,m])
            assert j.f.r.eliminate([],[],[h])["values"][0][0]==(m>=k)
    print("exact cap condition passed")
    p["legal"] = p["legal"][-1]
    assert j.optimum(p) is None
    print("unbounded-output obstruction passed")


if __name__=="__main__":
    check()


def price():
    p = base()
    p["digits"] = []
    p["legal"] = True
    p["probes"] = {
        "free":dict(digits=["i"],real=[],cost=0,domain=True,
                  predicate=D(["eq",{"n":1,"i":-1},0])),
        "paid":dict(digits=[],real=["t"],cost=2,domain=True,
                  predicate=R([">=","x","t"]))}
    bit = ["iff",D(["eq",{"n":1},0]),R([">=","x",0])]
    p["replies"] = {
        "yes":dict(digits=[],real=[],domain=True,predicate=bit),
        "no":dict(digits=[],real=[],domain=True,predicate=["not",bit])}
    assert j.optimum(p)==2
    p["budget"] = 2
    assert engine.verify(p,engine.solve(p))
    print("positive paid price verified")
    p["probes"]["paid"]["cost"] = 0
    assert j.solve(dict(p,budget=0))["answer"]
    p["probes"]["paid"]["predicate"] = R(["=","x","t"])
    assert not j.solve(p)["answer"]
    print("free real limits passed")


if __name__=="__main__":
    price()
~~~
