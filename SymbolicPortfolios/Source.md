# Symbolic portfolio implementation

Use Python 3.11 or later with the [EngineArithmetic](../EngineArithmetic/Source.md) modules in the same directory. Import `symbolic` and use `symbolic.solve(p,budget)` and `symbolic.verify(p,result,budget)`. Omit the budget for unlimited purchases. The method `symbolic.Contract(p).plan()` returns a policy without evaluating any atom. Additional adapters can be registered in the base engine before constructing the contract.

Set the problem kind to `symbolic`. Supply a dictionary `atoms` from names to Engine questions, an optional dictionary `costs` with default price one, and either a Boolean `goal` or an `accept` dictionary from output labels to formulas. Formulas are Booleans, names or arrays starting with `and`, `or`, `xor`, `not`, `if` or `at_least`. The last takes an integer threshold followed by the formulas to count. Repeated occurrences count separately, including aliases. An example is

~~~json
{"kind":"symbolic","atoms":{"A":{"kind":"arithmetic","prefix":[],"formula":true},"B":{"kind":"arithmetic","prefix":[],"formula":false}},"goal":["at_least",1,"A","B"]}
~~~

A result with rating `checked` includes an answer, plan, actual spend and evidence. The other ratings are `over_budget` for an unaffordable optimum and `uncovered` for impossibility. In the policy each internal row lists the local index, the false child and the true child. Leaf rows contain an answer name. Run `python test_symbolic.py` with assertions enabled for the tests.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['symbolic.py', 'test_symbolic.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## symbolic.py

~~~python
"""Exact decision policies for large Boolean portfolios."""
import engine
from functools import lru_cache


def need(ok):
    if not ok:
        raise ValueError("Invalid symbolic portfolio or certificate")


class Diagram:
    def __init__(self):
        self.nodes = [None,None]
        self.unique = {}
        self.asym,self.shift = {0:0,1:0},{0:0,1:1}
        self.cache = {}
        self.masks = [0,0]

    def sym(self,r):
        # Bit i set means swapping variables i and i+1 can change this function.
        if r not in self.asym:
            i,l,h = self.nodes[r]
            m = (self.sym(l)|self.sym(h)) & ~((1<<(i+1))-1)
            def next_bit(s,t):
                return self.nodes[s][t] if s>1 and self.nodes[s][0]==i+1 else s
            if next_bit(l,2)!=next_bit(h,1):
                m |= 1<<i
            if i:
                m |= 1<<(i-1)
            self.asym[r] = m
        return self.asym[r]

    def down(self,r):
        if r not in self.shift:
            i,l,h = self.nodes[r]
            self.shift[r] = self.node(i-1,self.down(l),self.down(h))
        return self.shift[r]


    def node(self,i,a,b):
        if a==b:
            return a
        key = i,a,b
        if key not in self.unique:
            self.unique[key] = len(self.nodes)
            self.nodes.append(key)
            self.masks.append((1<<i)|self.masks[a]|self.masks[b])
        return self.unique[key]

    def ite(self,x,y,z):
        if x<=1 or y==z:
            return y if x else z
        if (y,z)==(1,0):
            return x
        key = x,y,z
        if key not in self.cache:
            i = min(self.nodes[r][0] for r in key if r>1)
            def side(t):
                return self.ite(*(self.nodes[r][t] if r>1 and self.nodes[r][0]==i else r
                                  for r in key))
            self.cache[key] = self.node(i,side(1),side(2))
        return self.cache[key]

    def formula(self,f,labels):
        if type(f) is bool:
            return int(f)
        if type(f) is str:
            return self.node(labels[f],0,1)
        need(type(f) is list and f and type(f[0]) is str)
        op = f[0]
        if op=="at_least":
            need(len(f)>1 and type(f[1]) is int)
            k = f[1]
            xs = [self.formula(x,labels) for x in f[2:]]
            if k<=0 or k>len(xs):
                return int(k<=0)
            row = [1]+[0]*k
            for x in reversed(xs):
                for j in range(k,0,-1):
                    row[j] = self.ite(x,row[j-1],row[j])
            return row[k]
        xs = [self.formula(x,labels) for x in f[1:]]
        if op=="if" and len(xs)==3:
            return self.ite(*xs)
        if op=="not" and len(xs)==1:
            return self.ite(xs[0],0,1)
        need(op in ("or","and","xor"))
        v = int(op=="and")
        for x in reversed(xs):
            if op=="and":
                v = self.ite(x,v,0)
            elif op=="or":
                v = self.ite(x,1,v)
            else:
                v = self.ite(x,self.ite(v,0,1),v)
        return v

    def pack(self,roots,costs):
        mask = 0
        for r in roots:
            mask |= self.masks[r]
        keep = tuple(i for i in range(len(costs)) if (mask>>i)&1)
        if len(keep)==len(costs):
            return (roots,costs),keep
        if keep==tuple(range(1,len(costs))):
            return (tuple(map(self.down,roots)),costs[1:]),keep
        index = {v:i for i,v in enumerate(keep)}
        @lru_cache(None)
        def rename(r):
            if r<2:
                return r
            i,a,b = self.nodes[r]
            return self.node(index[i],rename(a),rename(b))
        return (tuple(map(rename,roots)),tuple(costs[i] for i in keep)),keep

    def child(self,state,i,bit):
        roots,costs = state
        @lru_cache(None)
        def cofactor(r):
            if r<2:
                return r
            j,a,b = self.nodes[r]
            if j>i:
                return r
            if j==i:
                return b if bit else a
            return self.node(j,cofactor(a),cofactor(b))
        return self.pack(tuple(map(cofactor,roots)),costs)


class Contract:
    def __init__(self,p):
        need(type(p) is dict and set(p)<={"kind","atoms","costs","goal","accept"}
             and p["kind"]=="symbolic" and ("goal" in p)!=("accept" in p))
        self.decision = "goal" in p
        f = {"yes":p["goal"],"no":["not",p["goal"]]} if self.decision else p["accept"]
        need(type(f) is dict and f and all(type(a) is str and a for a in f))
        self.answers = sorted(f)
        atoms,charges = p["atoms"],p.get("costs",{})
        need(type(atoms) is dict and type(charges) is dict and charges.keys()<=atoms.keys())
        known,labels,costs,self.items = {},{},[],[]
        for name,t in sorted(atoms.items()):
            need(type(name) is str and name and type(t) is dict and type(t["kind"]) is str)
            need(t["kind"] not in ("portfolio","symbolic"))
            c = charges.get(name,1)
            need(type(c) is int and c>=0)
            key = engine.canonical(t)
            if key not in known:
                known[key] = len(costs)
                mod = engine.MODULES.get(t["kind"])
                costs.append(c if mod and mod.recognizes(t) else None)
                self.items.append((name,t,mod,c))
            i = labels[name] = known[key]
            need(c==self.items[i][3])
        self.dd = Diagram()
        roots = tuple(self.dd.formula(f[a],labels) for a in self.answers)
        self.root,self.live = self.dd.pack(roots,tuple(costs))

    def actions(self,state):
        seen = set()
        mask = 0
        for r in state[0]:
            mask |= self.dd.sym(r)
        for i,c in enumerate(state[1]):
            if i and c==state[1][i-1] and not (mask>>(i-1))&1:
                continue
            if c is not None:
                low = self.dd.child(state,i,False)[0]
                high = self.dd.child(state,i,True)[0]
                key = c,frozenset((low,high))
                if key not in seen:
                    seen.add(key)
                    yield i,c,low,high

    def plan(self):
        table = []
        @lru_cache(None)
        def best(s):
            value = None
            if 1 in s[0]:
                row = [self.answers[s[0].index(1)]]
                value = 0
            else:
                for i,c,l,h in self.actions(s):
                    if value is not None and c>=value:
                        continue
                    a = best(l)
                    if a is None:
                        continue
                    b = best(h)
                    if b is None:
                        continue
                    price = c+max(a[0],b[0])
                    if value is None or price<value:
                        value,row = price,[i,a[1],b[1]]
            if value is None:
                return None
            table.append(row)
            return value,len(table)-1
        v = best(self.root)
        if v is None:
            return None
        used,ids = [],{}
        def emit(j):
            if j not in ids:
                r = table[j]
                row = [r[0],emit(r[1]),emit(r[2])] if len(r)==3 else r
                ids[j] = len(used)
                used.append(row)
            return ids[j]
        return dict(price=v[0],root=emit(v[1]),nodes=used)

    def verify_plan(self,p):
        @lru_cache(None)
        def wins(s,b):
            if b<0:
                return False
            if 1 in s[0]:
                return True
            return any(c<=b and wins(l,b-c) and wins(h,b-c) for _,c,l,h in self.actions(s))
        if p is None:
            return not wins(self.root,sum(c or 0 for c in self.root[1]))
        try:
            need(set(p)=={"price","nodes","root"} and type(p["nodes"]) is list)
            need(type(p["price"]) is int and type(p["root"]) is int)
            seen = set()
            @lru_cache(None)
            def cost(s,j):
                need(0<=j<len(p["nodes"]))
                seen.add(j)
                row = p["nodes"][j]
                need(type(row) is list)
                if len(row)==1:
                    need(s[0][self.answers.index(row[0])]==1)
                    return 0
                need(len(row)==3 and all(type(k) is int for k in row))
                i,a,b = row
                need(0<=i<len(s[1]) and s[1][i] is not None and max(a,b)<j)
                return s[1][i]+max(cost(self.dd.child(s,i,False)[0],a),
                                   cost(self.dd.child(s,i,True)[0],b))
            return (cost(self.root,p["root"])==p["price"] and len(seen)==len(p["nodes"])
                    and not wins(self.root,p["price"]-1))
        except (KeyError,ValueError,IndexError,TypeError,ArithmeticError,RecursionError):
            return False


    def transcript(self,plan,evidence=None):
        replay = evidence is not None
        if replay:
            need(type(evidence) is dict)
        path,paid = {},0
        state,live = self.root,self.live
        j = plan["root"]
        while True:
            row = plan["nodes"][j]
            if len(row)==1:
                answer = (row[0]=="yes") if self.decision else row[0]
                if replay:
                    need(set(path)==set(evidence))
                return dict(answer=answer,paid=paid,evidence=path)
            i,a,b = row
            name,t,mod,c = self.items[live[i]]
            ev = evidence[name] if replay else mod.solve(t)
            need(type(ev["answer"]) is bool and mod.verify(t,ev))
            path[name] = ev
            paid += c
            state,keep = self.dd.child(state,i,ev["answer"])
            live = tuple(live[u] for u in keep)
            j = b if ev["answer"] else a


def solve(p,budget=None):
    need(budget is None or type(budget) is int and budget>=0)
    g = Contract(p)
    plan = g.plan()
    out = dict(problem=engine.identity(p),plan=plan)
    if plan is None:
        return dict(out,rating="uncovered")
    if budget is not None and plan["price"]>budget:
        return dict(out,rating="over_budget")
    return dict(out,rating="checked",**g.transcript(plan))


def verify(p,r,budget=None):
    try:
        need(budget is None or type(budget) is int and budget>=0)
        g = Contract(p)
        plan = r["plan"]
        need(g.verify_plan(plan))
        out = dict(problem=engine.identity(p),plan=plan)
        if plan is None:
            out.update(rating="uncovered")
        elif budget is not None and plan["price"]>budget:
            out.update(rating="over_budget")
        else:
            out.update(rating="checked",**g.transcript(plan,r["evidence"]))
        return engine.canonical(out)==engine.canonical(r)
    except (TypeError,IndexError,KeyError,ValueError,ArithmeticError,AttributeError,RecursionError):
        return False
~~~

## test_symbolic.py

~~~python
import json
from random import Random
import engine
import symbolic as s


def atom(i):
    return dict(kind="arithmetic",prefix=[],formula=["<=",{},i])


def checked(p,b=None):
    r = json.loads(json.dumps(s.solve(p,b)))
    assert s.verify(p,r,b)
    if r["rating"]=="checked":
        assert not s.verify(p,dict(r,paid=r["paid"]+1),b)
        if r["evidence"]:
            assert not s.verify(p,dict(r,evidence={}),b)
    if r["plan"]:
        bad = dict(r,plan=dict(r["plan"],price=r["plan"]["price"]+1))
        assert not s.verify(p,bad,b)
    return r


def differential():
    rng = Random(462)
    for trial in range(800):
        n = rng.randrange(1,8)
        names = list("abcdefg"[:n])
        def expr(d):
            if not d or rng.randrange(4)==0:
                return rng.choice(names+[True,False])
            op = rng.choice(["xor","if","and","or","not"])
            return [op]+[expr(d-1) for _ in range({"not":1,"if":3}.get(op,2))]
        p = dict(kind="symbolic",atoms={a:(atom(i-3) if rng.randrange(6) else
                                         dict(kind="missing",index=i)) for i,a in enumerate(names)},
                 costs={a:rng.randrange(1,6) for a in names})
        if trial%2:
            p["goal"] = expr(4)
        else:
            p["accept"] = {str(i):expr(4) for i in range(3)}
        old = engine.rate(dict(p,kind="portfolio"))
        r = checked(p)
        assert (r["plan"] is None)==(old["rating"]!="guaranteed")
        if r["plan"]:
            assert r["plan"]["price"]==old["minimum_worst_cost"]
            vals = {a:i>=3 for i,a in enumerate(names)}
            for a in names:
                if p["atoms"][a]["kind"]=="missing":
                    vals[a] = False
            if "goal" in p:
                assert r["answer"]==engine.truth(p["goal"],vals)
            else:
                assert engine.truth(p["accept"][r["answer"]],vals)
    print("800 portfolios passed")


def big(n,goal):
    atoms = {str(i).zfill(4):atom(i-n//2) for i in range(n)}
    p = dict(kind="symbolic",atoms=atoms,goal=goal+list(atoms))
    r = checked(p)
    assert r["plan"]["price"]==n
    print(n,goal,len(r["plan"]["nodes"]),r["paid"],r["answer"])
    return r


if __name__=="__main__":
    differential()
    assert big(128,["at_least",64])["answer"]
    assert not big(240,["xor"])["answer"]
    p = dict(kind="symbolic",atoms={"a":atom(1),"b":atom(1),"hidden":{"kind":"missing"}},
             goal=["if","hidden","a","b"])
    assert checked(p,0)["rating"]=="over_budget"
    assert checked(p)["paid"]==1
    assert checked(dict(p,costs={"a":0,"b":0}))["paid"]==0
~~~
