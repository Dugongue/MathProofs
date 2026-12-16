# Mixed menu source and examples

Use Python 3.11 or later, the standard library and the modules from [EngineArithmetic](../EngineArithmetic/Source.md), [CartierLogic](../CartierLogic/Cartier.md), [InfiniteDigitMenus](../InfiniteDigitMenus/Menus.md), [InfiniteFreeObservations](../InfiniteFreeObservations/Free.md), [RealObservationCharts](../RealObservationCharts/RealCharts.md) and [RealStrategyTables](../RealStrategyTables/RealGraph.md). Keep the files together and run `python test_mixed.py`. Importing `mixed` registers the kind `mixed_menu`.

The constructor `example()` gives a complete input. Start with the free-menu format and add name lists `control`, `state` and `response` for the real tuples. Give the real calibration formula in `allowed`. The hidden natural tuple `world` may now be empty. Keep `cell` and `val` reserved as natural variable names. Write real atoms in the digit formulas as arrays of the form `["real",formula]` with the polynomial syntax of RealObservationCharts. Prices are purely digital and must be total and single-valued.

Call `r=mixed.solve(p)` and `mixed.verify(p,r)`. The verifier recomputes the optimization. The result reports one sample per allowed calibration row, the number of distinct response profiles and either a plan or null. The field `best` is the winning row index or null. The Boolean is true precisely for an affordable best plan. Given a legal world at the chosen calibration and its Boolean question oracle, `mixed.Mixed(p).execute(r,reader)` returns the natural output, the joint algebraic assignment and the price paid. Root numbers start at one in increasing order of distinct real roots. The tests cover all sixteen relations on two by two points, an impossible continuous identity task, an infinite free menu without a finite solution, and the worked calibration example.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['mixed.py', 'test_mixed.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## mixed.py

~~~python
"""Automatic menus with real calibration, hidden state and continuous outputs."""
import engine
import real_charts as rc
import real_graph as rg
import cartier_logic as cl
import free_menu as fm
from cartier_logic import require as need
from copy import deepcopy
import sys


def connective(op,terms):
    # Fold constants before passing large truth tables to digit compilation.
    neutral = op=="and"
    kept = {}
    for t in terms:
        if t is not neutral:
            if t is (not neutral):
                return not neutral
            kept[engine.canonical(t)] = t
    parts = list(kept.values())
    return neutral if not parts else parts[0] if len(parts)==1 else [op,*parts]


def walk(f,visit):
    if type(f) is bool:
        return f
    need(type(f) is list and f)
    op,*xs = f
    if op=="real":
        need(len(xs)==1)
        return visit(xs[0])
    if op in ("exists","forall"):
        need(len(xs)==2)
        g = walk(xs[1],visit)
        return g if type(g) is bool else [op,xs[0],g]
    if op in ("and","or"):
        return connective(op,[walk(t,visit) for t in xs])
    if op in ("iff","not"):
        args = [walk(t,visit) for t in xs]
        if op=="not" and len(args)==1 and type(args[0]) is bool:
            return not args[0]
        if op=="iff" and len(args)==2 and all(type(x) is bool for x in args):
            return args[0]==args[1]
        return [op,*args]
    return f


def rename(f):
    if type(f) is bool:
        return f
    op,*xs = f
    if op in ("eq","le"):
        return [op,{("val" if x=="a" else x):v for x,v in xs[0].items()},xs[1]]
    if op=="coef":
        return [op,xs[0],["val" if x=="a" else x for x in xs[1]],xs[2]]
    if op in ("exists","forall"):
        return [op,xs[0],rename(xs[1])]
    return [op,*map(rename,xs)]


def descend(levels,lo,hi,start):
    nodes = {start:()}
    for j in range(lo+1,hi+1):
        nxt = {}
        for parent,path in nodes.items():
            for k,child in enumerate(levels[j][2][parent]):
                nxt.setdefault(child,path+(k,))
        nodes = nxt
    return nodes


class Mixed:
    def __init__(self,p):
        need(type(p) is dict and set(p)=={"kind","prime","precision","series","world",
             "control","allowed","state","response","legal","read","good","price","budget"})
        need(p["kind"]=="mixed_menu" and cl.nat(p["budget"]))
        self.p = p
        z,x,y = p["control"],p["state"],p["response"]
        need(all(type(a) is list for a in (z,x,y,p["world"])))
        names = self.names = z+y+x
        self.c,self.a = len(z),len(z+y)
        w = tuple(p["world"])
        need(all(map(cl.name,w)) and len(set(w))==len(w))
        need(not set(w)&{"val","cell","a","q","c"})
        compiler = cl.Compiler(p["prime"],p["precision"],p["series"])
        compiler.formula(p["price"],("q","c"),True)
        forms = [p["allowed"]]
        rc.parse(z,[],forms)
        def prepare(key,env,coords):
            def take(t):
                rc.parse(coords,[],[t])
                forms.append(t)
                return False
            def raw(f):
                if type(f) is not list or not f:
                    return f
                op,*args = f
                if op=="real":
                    need(len(args)==1)
                    return take(args[0])
                if op in ("exists","forall"):
                    need(len(args)==2 and args[0] not in ("val","cell"))
                    return [op,args[0],raw(args[1])]
                if op in ("and","or","not","iff"):
                    return [op,*map(raw,args)]
                return f
            compiler.formula(raw(p[key]),env,True)
        prepare("legal",w,z+x)
        prepare("read",w+("q",),z+x)
        self.split = len(forms)
        prepare("good",w+("a",),names)
        family,tests = rc.parse(names,[],forms)
        self.levels = rc.tower(len(names),family)
        self.flags = [tuple(t(r) for t in tests) for r in self.levels[-1][1]]
        self.forms = forms
        self.designs = []
        for u,control in descend(self.levels,0,len(z),0).items():
            maps = {}
            for v,response in descend(self.levels,len(z),self.a,u).items():
                rows = frozenset(self.flags[j] for j in
                                 descend(self.levels,self.a,len(names),v))
                if next(iter(rows))[0]:
                    maps.setdefault(rows,response)
            if maps:
                self.designs.append((control,maps))

    def choose(self,path):
        pt = rg.Sample()
        for i,k in enumerate(path):
            pt.choose(self.names[i],self.names[:i],self.levels[i+1][0],k)
        return pt.log

    def task(self,j):
        p = self.p
        _,maps = self.designs[j]
        cells = sorted({r[1:self.split] for r in next(iter(maps))})
        def eval_at(key,row,start):
            it = iter(row[start:])
            return walk(p[key],lambda _:next(it))
        def branch(i,f):
            return connective("and",[["eq",{"cell":1},i],f])
        def table(key):
            return connective("or",[branch(i,eval_at(key,row,
                       0 if key=="legal" else self.legal_size))
                       for i,row in enumerate(cells)])
        tmp = []
        walk(p["legal"],lambda t:tmp.append(t) or False)
        self.legal_size = len(tmp)
        cases = []
        for h,rows in enumerate(maps):
            need({r[1:self.split] for r in rows}==set(cells))
            for i,cell in enumerate(cells):
                all_good = connective("and",[rename(eval_at("good",r,self.split))
                    for r in sorted(rows) if r[1:self.split]==cell])
                packed = ["exists","val",["and",["eq",{"a":1,"val":-len(maps)},h],all_good]]
                cases.append(branch(i,packed))
        return dict(kind="free_menu",world=p["world"]+["cell"],prime=p["prime"],
                    precision=p["precision"],series=p["series"],price=p["price"],
                    legal=table("legal"),read=table("read"),good=connective("or",cases),
                    budget=p["budget"])

    def optimize(self):
        result = []
        for j,(path,maps) in enumerate(self.designs):
            plan = fm.Solver(self.task(j)).optimum()
            result.append(dict(control=self.choose(path),plan=plan,profiles=len(maps)))
        best = min((j for j,t in enumerate(result) if t["plan"] is not None),
                   key=lambda j:result[j]["plan"]["cost"],default=None)
        return dict(designs=result,best=best,answer=best is not None and
                    result[best]["plan"]["cost"]<=self.p["budget"])

    def execute(self,r,reader):
        j = r["best"]
        path,maps = self.designs[j]
        f = fm.Solver(self.task(j))
        plan = r["designs"][j]["plan"]
        need(plan is not None and f.optimum()==plan)
        a,c = f.execute(plan,reader)
        m,h = divmod(a,len(maps))
        return dict(integer=m,assignment=self.choose(path+list(maps.values())[h]),paid=c)


def recognizes(p):
    try:
        t = Mixed(p)
        return all(fm.recognizes(t.task(j)) for j in range(len(t.designs)))
    except (KeyError,ValueError,TypeError,IndexError,ArithmeticError):
        return False


def bounds(p):
    return dict(law="real calibration and automatic menus",controls=len(p["control"]),
                hidden_reals=len(p["state"]),real_outputs=len(p["response"]))


def solve(p):
    return Mixed(p).optimize()


def verify(p,r):
    try:
        return engine.canonical(r)==engine.canonical(solve(p))
    except (KeyError,TypeError,ValueError,IndexError,ArithmeticError,RecursionError):
        return False


engine.MODULES["mixed_menu"] = sys.modules[__name__]
~~~

## test_mixed.py

~~~python
import mixed
import engine
import json


def eq(x,v):
    return ["eq",{x:1},v]


def example(m=17):
    C = dict(arity=2,num=[[1,0,0],[-1,0,1]],
             den=[[1,0,0],[-1,1,0],[-2,1,1],[-1,1,2]])
    parity = ["coef","C",["n","n"],[1]]
    sign = ["real",[">=","x",0]]
    ok = ["real",["=",["*","z","z"],2]]
    cost = ["or",["and",eq("q",0),eq("c",0)],
                 ["and",eq("q",m),eq("c",3)],
                 ["and",["not",["or",eq("q",0),eq("q",m)]],eq("c",7)]]
    read = ["or",["and",eq("q",0),parity],
                 ["and",eq("q",m),ok,["iff",parity,sign]],
                 ["and",eq("q",1),sign]]
    near = ["real",["<=",["pow",["*",2,["-","x","y"]],2],1]]
    return dict(kind="mixed_menu",prime=2,precision=1,series={"C":C},world=["n"],
        control=["z"],allowed=[">=","z",0],state=["x"],response=["y"],
        legal=["real",["<=",["pow","x",2],1]],read=read,price=cost,
        good=["and",near,["iff",eq("a",1),parity],["le",{"a":1},1]],budget=3)


def run():
    p = example()
    r = mixed.solve(p)
    print(r)
    assert r["answer"] and mixed.verify(p,r)
    assert not mixed.verify(p,dict(r,best=None))
    t = mixed.Mixed(p)
    for parity in [True,False]:
        for sign in [True,False]:
            def read(q):
                if q==0:
                    return parity
                if q==17:
                    return sign==parity
                assert False
            a = t.execute(r,read)
            print(a)
            assert a["integer"]==parity and a["paid"]==3


if __name__=="__main__":
    run()


def regression():
    p = dict(kind="mixed_menu",prime=2,precision=1,series={},world=[],
             control=[],allowed=True,state=["x"],response=["y"],legal=True,
             read=False,good=["real",["=","x","y"]],price=eq("c",1),budget=0)
    assert mixed.solve(p)["best"] is None
    assert mixed.solve(dict(p,legal=False))["answer"]
    assert not mixed.solve(dict(p,allowed=False))["answer"]
    assert not mixed.recognizes(dict(p,read=["real",["=","y",0]]))
    assert not mixed.recognizes(dict(p,world=["val"]))
    q = dict(p,state=[],response=[],world=["n"],good=["eq",{"n":1,"a":-1},0],
             read=["le",{"n":1,"q":-1},0],price=eq("c",0))
    assert mixed.solve(q)["best"] is None
    assert engine.verify(q,engine.solve(q))
    from itertools import product
    # All truth tables of a binary relation on two points.
    eqx = lambda i:["real",["=","x",i]]
    eqy = lambda i:["real",["=","y",i]]
    for m in range(16):
        w = dict(p,legal=["or",eqx(0),eqx(1)],read=["and",eq("q",9),eqx(1)],
                 good=["or",False]+[["and",eqx(i),eqy(j)]
                    for i,j in product(range(2),repeat=2) if m>>(2*i+j)&1])
        r = mixed.solve(w)
        a,b = m&3,m>>2
        price = 0 if a&b else 1 if a and b else None
        assert (r["designs"][0]["plan"] or {}).get("cost")==price
    print("mixed regression passed")


if __name__=="__main__":
    regression()
~~~
