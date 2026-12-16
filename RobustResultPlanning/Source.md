# Implementation

Use [views.py](../SharedResultPlanning/Source.md), its dependencies and [instruments.py](../EngineInstruments/Source.md) for the rational matrix game. The test program uses the bit example in test_views.py. Register the intended solver modules before solving a contract. Import robust_views to add the new type.

Replace prior in a shared-result problem by components, a nonempty list of the component law dictionaries, and constraints, a list of pairs consisting of a coefficient vector and an upper bound on its dot product with the mixing vector. Set kind to robust_views and supply a nonnegative target. Use integers or rational strings for coefficients and weights. The decision requires both feasibility and worst expected cost at most target. The [argument](README.md) explains the certificate.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['robust_views.py', 'test_robust_views.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## robust_views.py

~~~python
"""Robust planning with moment bounds on latent component probabilities."""
import sys
from fractions import Fraction as F
from itertools import combinations
import engine
import views
from instruments import tableau

need = views.need


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def intersection(rows):
    M = [list(a)+[b] for a,b in rows]
    for i in range(len(M)):
        k = next((j for j in range(i,len(M)) if M[j][i]),None)
        if k is None:
            return None
        M[k],M[i] = M[i],M[k]
        M[i] = [x/M[i][i] for x in M[i]]
        for j in range(len(M)):
            if i!=j:
                M[j] = [x-M[j][i]*a for x,a in zip(M[j],M[i])]
    return tuple(row[-1] for row in M)


def vertices(m,conditions):
    rows = [(tuple(F(-int(i==j)) for i in range(m)),F(0)) for j in range(m)]
    for a,b in conditions:
        need(type(a) is list and len(a)==m and all(type(x) in (str,int) for x in a+[b]))
        rows.append((tuple(map(F,a)),F(b)))
    out = set()
    for active in combinations(rows,m-1):
        p = intersection([((F(1),)*m,F(1)),*active])
        if p is not None and all(dot(a,p)<=b for a,b in rows):
            out.add(p)
    need(out)
    return sorted(out)


class Game:
    def __init__(self,p):
        need(set(p)=={"kind","buy","accept","budget","components","constraints","target"}
             and p["kind"]=="robust_views")
        need(type(p["target"]) in (str,int) and F(p["target"])>=0)
        need(type(p["components"]) is list and p["components"] and type(p["constraints"]) is list)
        need(all(z["task"]["kind"]!="robust_views" for z in p["buy"].values()))
        self.p = p
        self.size = len(p["components"])
        self.extreme = vertices(self.size,p["constraints"])
        self.uniform = tuple(F(1,self.size) for _ in p["components"])
        self.model(self.uniform)

    def model(self,w):
        p = self.p
        return views.Portfolio(dict(kind="views",buy=p["buy"],accept=p["accept"],
                 budget=p["budget"],prior=[[str(x),y] for x,y in zip(w,p["components"])]))

    def best(self,w):
        model = self.model(w)
        plan = model.plan()
        if plan is None:
            return None,None
        rows = []
        for row in plan["nodes"]:
            if len(row)==1:
                rows.append([F(0)]*self.size)
            else:
                i = model.names.index(row[0])
                rows.append([model.cost[i]+dot(laws[i],[rows[j][k] for j in row[1]])
                             for k,laws in enumerate(model.laws)])
        c = rows[plan["root"]]
        need(dot(w,c)==F(plan["expected"]))
        return plan,tuple(-dot(h,c) for h in self.extreme)

    def validate(self,w):
        need(len(w)==self.size and min(w)>=0 and sum(w)==1)
        for a,b in self.p["constraints"]:
            need(dot(list(map(F,a)),w)<=F(b))


def recognizes(p):
    try:
        Game(p)
        return True
    except (TypeError,KeyError,AttributeError,ArithmeticError,IndexError,ValueError,RecursionError):
        return False


def bounds(p):
    return dict(law="robust expenditure",components=len(p["components"]))


def solve(p):
    g = Game(p)
    first,row = g.best(g.uniform)
    if first is None:
        return dict(answer=False,feasible=False)
    choices = [first]
    menu = [row]
    while True:
        adversary,mix,value = tableau(menu)
        w = tuple(dot(col,adversary) for col in zip(*g.extreme))
        plan,new = g.best(w)
        if F(plan["expected"])==-value:
            return dict(answer=-value<=F(p["target"]),feasible=True,worst_mean=str(-value),
                        adversary=list(map(str,w)),policy=[[str(a),dict(root=h["root"],nodes=h["nodes"])] for a,h in zip(mix,choices) if a])
        need(F(plan["expected"]) < -value and new not in menu)
        menu.append(new)
        choices.append(plan)


def verify(p,z):
    try:
        g = Game(p)
        if not z["feasible"]:
            return (engine.canonical(z)==engine.canonical(dict(answer=False,feasible=False))
                    and g.model(g.uniform).plan() is None)
        need(set(z)=={"answer","feasible","worst_mean","adversary","policy"})
        need(z["feasible"] is True and type(z["worst_mean"]) is str)
        w = list(map(F,z["adversary"]))
        g.validate(w)
        m = F(z["worst_mean"])
        need(F(g.model(w).plan()["expected"])==m and z["answer"] is (m<=F(p["target"])))
        model = g.model(g.uniform)
        totals = [F(0)]*g.size
        mass = F(0)
        for a,plan in z["policy"]:
            prob = F(a)
            need(prob>0)
            mass += prob
            def replay(j,roots,live,cap):
                need(type(j) is int and 0<=j<len(plan["nodes"]))
                node = plan["nodes"][j]
                if len(node)==1:
                    need(roots[model.answers.index(node[0])]==1)
                    return [F(0)]*g.size
                name,kids = node
                i = model.names.index(name)
                need(i in live and model.cost[i]<=cap and len(kids)==len(model.groups[i]))
                result = [F(model.cost[i])]*g.size
                for k,child in enumerate(kids):
                    r = tuple(model.cut(t,i,k) for t in roots)
                    costs = replay(child,r,live-{i},cap-model.cost[i])
                    for h,laws in enumerate(model.laws):
                        result[h] += laws[i][k]*costs[h]
                return result
            vals = replay(plan["root"],model.roots,set(range(len(model.names))),p["budget"])
            for i,x in enumerate(vals):
                totals[i] += prob*x
        return mass==1 and max(dot(totals,w) for w in g.extreme)==m
    except (TypeError,KeyError,AttributeError,ArithmeticError,IndexError,ValueError,RecursionError):
        return False


engine.MODULES["robust_views"] = sys.modules[__name__]
~~~

## test_robust_views.py

~~~python
from copy import deepcopy
from fractions import Fraction as F
import engine
import robust_views as r
from test_views import bit


def problem():
    g = ["and","a","b"]
    return dict(kind="robust_views",budget=20,target=15,
             buy={"a":bit("a",-1,10),"b":bit("b",1,10)},
             accept={"yes":g,"no":["not",g]},components=[
             {"a":[0,1],"b":[1,0]},{"a":[1,0],"b":[0,1]}],constraints=[])


def run():
    p = problem()
    z = r.solve(p)
    assert z["worst_mean"]=="15" and r.verify(p,z)
    assert engine.verify(p,engine.solve(p))
    forged = deepcopy(z)
    forged["policy"][0][1]["nodes"][0] = ["invalid"]
    assert not r.verify(p,forged)
    assert r.verify(dict(p,budget=19),r.solve(dict(p,budget=19)))
    count = 0
    for lo in range(11):
        for hi in range(lo,11):
            p["constraints"] = [[[10,0],hi],[[-10,0],-lo]]
            out = r.solve(p)
            expected = 10+min(hi,10-lo,5)
            assert F(out["worst_mean"])==expected and r.verify(p,out)
            count += 1
    print(count,"uncertainty intervals")
    p["components"].append({"a":[1,0],"b":[1,0]})
    p["constraints"] = [[[0,0,4],1]]
    out = r.solve(p)
    assert F(out["worst_mean"])==F(65,4) and not out["answer"] and r.verify(p,out)
    print("three components and robust policy replay passed")


if __name__=="__main__":
    run()
~~~
