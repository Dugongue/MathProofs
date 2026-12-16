# Shared-result implementation

Use [symbolic.py](../SymbolicPortfolios/Source.md), the Engine and the modules for purchased questions. The combined test also needs [root_price.py](../RootListPrices/Source.md), [circle_game.py](../CircleLottery/Source.md), [exchange.py](../ExchangeableObservation/Source.md) and their dependencies. Import and register each required module before calling views.solve or views.verify. See the [argument](README.md).

A views portfolio has buy, prior, budget and accept. Each named purchase includes task, cost, cases and other. A case is a global category name followed by a list of path and value pairs, with the first matching case used. Paths are lists of dictionary keys and zero-based array indices. The prior is a list of weight and law dictionary pairs. Supply a vector per purchase in case order followed by the fallback weight. All weight lists are normalized. Integer and rational-string inputs are supported. The acceptance dictionary uses the symbolic formula syntax.

Call Portfolio(problem).plan() to plan without executing the selected questions. Run test_views.py for complete examples.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['views.py', 'test_views.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## views.py

~~~python
"""Multiple outcome fields per purchase under correlated planning weights."""
from functools import lru_cache
from fractions import Fraction as F
import engine
import symbolic as sy

need = sy.need


def normalize(row,positive=False):
    need(type(row) is list and all(type(x) in (str,int) for x in row))
    z = list(map(F,row))
    need(z and min(z)>=0 and sum(z)>0)
    return tuple(x/sum(z) for x in z)


def pick(z,path):
    for k in path:
        if type(z) is dict and type(k) is str and k in z:
            z = z[k]
        elif type(z) is list and type(k) is int and 0<=k<len(z):
            z = z[k]
        else:
            return None
    return engine.canonical(z)


class Portfolio:
    def __init__(self,p):
        need(set(p)=={"kind","buy","prior","accept","budget"} and p["kind"]=="views")
        need(type(p["budget"]) is int and p["budget"]>=0)
        self.p = p
        need(type(p["buy"]) is dict and type(p["accept"]) is dict and p["accept"])
        self.names = names = sorted(p["buy"])
        self.answers = sorted(p["accept"])
        need(all(type(a) is str and a for a in names+self.answers))
        self.cost,self.groups,self.mods = [],[],[]
        self.labels = labels = {}
        seen = set()
        g = self.graph = sy.Diagram()
        valid = 1
        for name in names:
            z = p["buy"][name]
            need(set(z)=={"task","cost","cases","other"})
            need(type(z["cost"]) is int and z["cost"]>=0)
            self.cost.append(z["cost"])
            a = z["task"]
            key = engine.canonical(a)
            need(key not in seen and a["kind"] not in ("views","portfolio","symbolic"))
            seen.add(key)
            mod = engine.MODULES[a["kind"]]
            need(mod.recognizes(a))
            self.mods.append(mod)
            need(type(z["cases"]) is list)
            group = []
            for case in z["cases"]+[[z["other"],[]]]:
                need(type(case) is list and len(case)==2)
                label,terms = case
                need(type(label) is str and label and label not in labels)
                need(type(terms) is list)
                for path,value in terms:
                    need(type(path) is list and all(type(k) in (int,str) for k in path))
                labels[label] = len(labels)
                group.append(label)
            self.groups.append(group)
            none,one = 1,0
            for label in group:
                test = g.node(labels[label],0,1)
                one,none = g.ite(test,none,one),g.ite(test,0,none)
            valid = g.ite(valid,one,0)
        self.roots = tuple(g.ite(valid,g.formula(p["accept"][a],labels),1)
                           for a in self.answers)
        need(type(p["prior"]) is list and p["prior"])
        self.initial = normalize([w for w,laws in p["prior"]])
        self.laws = []
        for weight,laws in p["prior"]:
            need(type(laws) is dict and set(laws)==set(names))
            row = [normalize(laws[name]) for name in names]
            need(all(len(a)==len(group) for a,group in zip(row,self.groups)))
            self.laws.append(row)
        self.cut = lru_cache(None)(self.restrict)

    def restrict(self,r,i,j):
        if r<2:
            return r
        k,a,b = self.graph.nodes[r]
        group = self.groups[i]
        if k>self.labels[group[-1]]:
            return r
        if k>=self.labels[group[0]]:
            return self.cut(b if k==self.labels[group[j]] else a,i,j)
        return self.graph.node(k,self.cut(a,i,j),self.cut(b,i,j))

    def plan(self):
        nodes = []
        @lru_cache(None)
        def best(roots,live,posterior,cap):
            if 1 in roots:
                nodes.append([self.answers[roots.index(1)]])
                return F(0),0,len(nodes)-1
            chosen = None
            for i in live:
                price = self.cost[i]
                if price>cap:
                    continue
                total,peak,children = F(price),0,[]
                for j in range(len(self.groups[i])):
                    probs = [w*self.laws[h][i][j] for h,w in enumerate(posterior)]
                    prob = sum(probs)
                    post = (tuple(x/prob for x in probs) if prob else self.initial)
                    sub = best(tuple(self.cut(r,i,j) for r in roots),
                               tuple(k for k in live if k!=i),post,cap-price)
                    if sub is None:
                        break
                    total += prob*sub[0]
                    peak = max(peak,sub[1])
                    children.append(sub[2])
                else:
                    c = (total,price+peak,i,children)
                    if chosen is None or c<chosen:
                        chosen = c
            if chosen is None:
                return None
            avg,peak,i,kids = chosen
            nodes.append([self.names[i],kids])
            return avg,peak,len(nodes)-1
        out = best(self.roots,tuple(range(len(self.names))),self.initial,self.p["budget"])
        if out is None:
            return None
        avg,peak,start = out
        compact,ids = [],{}
        def emit(k):
            if k not in ids:
                row = nodes[k]
                if len(row)==2:
                    row = [row[0],[emit(i) for i in row[1]]]
                ids[k] = len(compact)
                compact.append(row)
            return ids[k]
        return dict(expected=str(avg),worst=peak,root=emit(start),nodes=compact)

    def transcript(self,plan,proof=None):
        index,paid,log = plan["root"],0,{}
        while True:
            node = plan["nodes"][index]
            if len(node)==1:
                return dict(result=node[0],paid=paid,evidence=log)
            name,kids = node
            i = self.names.index(name)
            spec = self.p["buy"][name]
            mod = self.mods[i]
            task = spec["task"]
            # Selectors refer to the deterministic canonical output, even if the
            # module also accepts alternative witnesses for the same truth bit.
            import json
            z = json.loads(engine.canonical(mod.solve(task)))
            need(mod.verify(task,z))
            if proof is not None:
                need(engine.canonical(proof[name])==engine.canonical(z))
            paid += self.cost[i]
            log[name] = z
            j = next((j for j,(_,tests) in enumerate(spec["cases"])
                      if all(pick(z,path)==engine.canonical(val) for path,val in tests)),
                     len(kids)-1)
            index = kids[j]


def solve(p):
    g = Portfolio(p)
    plan = g.plan()
    out = dict(problem=engine.identity(p),plan=plan)
    if plan is None:
        return dict(out,rating="uncovered")
    return dict(out,rating="checked",**g.transcript(plan))


def verify(p,r):
    try:
        g = Portfolio(p)
        plan = g.plan()
        out = dict(problem=engine.identity(p),plan=plan)
        if plan is None:
            out.update(rating="uncovered")
        else:
            out.update(rating="checked",**g.transcript(plan,r["evidence"]))
        return engine.canonical(out)==engine.canonical(r)
    except (ValueError,KeyError,TypeError,IndexError,AttributeError,ArithmeticError,RecursionError):
        return False
~~~

## test_views.py

~~~python
import views as v
import engine
from copy import deepcopy


def bit(a,i,c):
    return dict(task=dict(kind="arithmetic",prefix=[],formula=["<=",{},i]),
                cost=c,cases=[[a,[[["answer"],True]]]],other="not_"+a)


def information():
    p = dict(kind="views",budget=21,buy={"A":bit("a",1,10),"B":bit("b",-1,10),
        "C":bit("c",2,1)},prior=[[1,{"A":[1,0],"B":[0,1],"C":[1,0]}],
        [1,{"A":[0,1],"B":[1,0],"C":[0,1]}]],
        accept={"yes":["and","a","b"],"no":["not",["and","a","b"]]})
    z = v.solve(p)
    assert z["plan"]["expected"]=="11" and z["paid"]==11 and z["result"]=="no"
    assert v.verify(p,z)
    for k in ("paid","result","evidence","plan"):
        w = deepcopy(z)
        w[k] = None
        assert not v.verify(p,w)
    p["budget"] = 20
    assert v.solve(p)["plan"]["expected"]=="15"
    p["budget"] = 19
    assert v.solve(p)["plan"] is None
    print("correlated advice, hard caps and corruption checks passed")


def together():
    import root_price,circle_game,exchange
    roots = dict(kind="root_price",atoms={"f":[-1,0,0,0,0,0,1]},legal="f",
                 degree=2,list=1,budget=5,characteristic="all",mode="adaptive")
    arc = dict(kind="circle_game",cosine="99/100",target=1,seeds=1,budget=5,mode="adaptive")
    bits = dict(kind="exchange",copies=4,budget=2,errors=0,target="1/4",
                queries=[[1,"01"]],answers=["10","01"])
    purchases = {
       "roots":dict(task=roots,cost=2,cases=[
           ["six",[[["generic","size"],6],[["generic","adaptive"],3]]],
           ["other_size",[[["answer"],True]]]],other="infeasible"),
       "angle":dict(task=arc,cost=4,cases=[
           ["gap",[[["prices","adaptive"],5],[["prices","fixed"],12]]]],other="different"),
       "block":dict(task=bits,cost=5,cases=[["quarter",[[["value"],"1/4"]]]],other="other")}
    g = ["and","six","gap","quarter"]
    p = dict(kind="views",budget=11,buy=purchases,accept={"match":g,"miss":["not",g]},
             prior=[[1,{"roots":[1,1,1],"angle":[1,1],"block":[1,1]}]])
    z = v.solve(p)
    assert z["result"]=="match" and z["paid"]==11 and v.verify(p,z)
    print("joint views passed",z["plan"]["expected"])
    return p


if __name__=="__main__":
    information()
    together()


def direct():
    from fractions import Fraction as F
    from random import Random
    from itertools import product
    rng = Random(187)
    for _ in range(72):
        n = rng.randint(2,5)
        names = list("ABCDE"[:n])
        costs = [rng.randrange(5) for i in names]
        buy = {k:bit(k,i,costs[i]) for i,k in enumerate(names)}
        f = ["if",names[0],["and",*names[1:]],["xor",names[1],names[-1]]]
        xs = list(product((0,1),repeat=n))
        law = [rng.randrange(1,5) for x in xs]
        truth = [engine.truth(f,dict(zip(names,map(bool,x)))) for x in xs]
        prior = [[w,{k:[a,1-a] for k,a in zip(names,x)}] for w,x in zip(law,xs)]
        cap = rng.randrange(sum(costs)+2)
        p = dict(kind="views",budget=cap,prior=prior,buy=buy,
                 accept={"yes":f,"no":["not",f]})
        plan = v.Portfolio(p).plan()
        def brute(ids,b):
            if len({truth[i] for i in ids})==1:
                return F(0)
            options = []
            for j,c in enumerate(costs):
                a = [i for i in ids if xs[i][j]]
                d = [i for i in ids if not xs[i][j]]
                if a and d and c<=b:
                    l,r = brute(a,b-c),brute(d,b-c)
                    if l is not None and r is not None:
                        options.append(l+r+c*sum(law[i] for i in ids))
            return min(options,default=None)
        best = brute(range(len(xs)),cap)
        if best is None:
            assert plan is None
        else:
            assert F(plan["expected"])==best/sum(law)
    print("72 independent table comparisons")


if __name__=="__main__":
    direct()
~~~
