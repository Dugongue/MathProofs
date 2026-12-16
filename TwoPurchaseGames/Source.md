# Implementation

Use [robust_views.py](../RobustResultPlanning/Source.md) with its dependencies. Run test_two_purchases.py for the [examples and checks](README.md). A matrix must have at least two rows. For a one-row matrix duplicate that row. Use rational strings, integers or fractions.

The function solve_matrix returns the original game value, minimizing row probabilities and maximizing column probabilities. The compress function takes a feasible robust_views certificate in the solver's child-before-parent node order and reduces its support without changing any component cost.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['two_purchases.py', 'test_two_purchases.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## two_purchases.py

~~~python
"""Encode rational matrix games and compress optimal robust mixtures."""
from fractions import Fraction as F
from copy import deepcopy
import robust_views as r
import engine

need = r.need


def encode(matrix):
    A = [list(map(F,row)) for row in matrix]
    need(len(A)>=2 and len(A[0])>=1 and all(len(row)==len(A[0]) for row in A))
    lo,hi = min(map(min,A)),max(map(max,A))
    scale = hi-lo or F(1)
    items = {}
    names = []
    for i in range(len(A)):
        name = "q"+str(i)
        names.append(name)
        task = dict(kind="arithmetic",prefix=[],formula=["<=",{},i])
        items[name] = dict(task=task,cost=1,cases=[[name,[[["answer"],True]]]],
                           other="other"+str(i))
    laws = []
    for col in zip(*A):
        probs = [(v-lo)/scale for v in col]
        laws.append({k:[str(t),str(1-t)] for k,t in zip(names,probs)})
    p = dict(kind="robust_views",buy=items,budget=2,components=laws,constraints=[],
             target=2,accept={"zero":["not",["and",*names]],"two":["at_least",2,*names]})
    return p,lo,scale


def dependence(columns):
    # A null vector of the component costs augmented by a constant coordinate.
    n = len(columns)
    M = [list(row) for row in zip(*columns)]+[[F(1)]*n]
    pivots = []
    for j in range(n):
        i = len(pivots)
        k = next((k for k in range(i,len(M)) if M[k][j]),None)
        if k is None:
            h = [F(0)]*n
            h[j] = F(1)
            for u,v in enumerate(pivots):
                h[v] = -M[u][j]
            return h
        M[i],M[k] = M[k],M[i]
        M[i] = [x/M[i][j] for x in M[i]]
        for t in range(len(M)):
            if t!=i:
                M[t] = [x-M[t][j]*y for x,y in zip(M[t],M[i])]
        pivots.append(j)
    return None


def compress(p,z):
    need(r.verify(p,z) and z["feasible"])
    g = r.Game(p)
    model = g.model(g.uniform)
    def vector(plan):
        table = []
        for node in plan["nodes"]:
            if len(node)==1:
                table.append([F(0)]*g.size)
            else:
                name,kids = node
                i = model.names.index(name)
                need(all(type(j) is int and 0<=j<len(table) for j in kids))
                table.append([model.cost[i]+r.dot(laws[i],[table[j][k] for j in kids])
                              for k,laws in enumerate(model.laws)])
        return table[plan["root"]]
    rows = [(F(w),plan,vector(plan)) for w,plan in z["policy"]]
    while len(rows)>g.size:
        h = dependence([v for w,plan,v in rows])
        need(h is not None)
        alpha = min(w/a for (w,plan,v),a in zip(rows,h) if a>0)
        rows = [(w-alpha*a,plan,v) for (w,plan,v),a in zip(rows,h) if w>alpha*a]
    out = dict(z,policy=[[str(w),plan] for w,plan,v in rows])
    need(r.verify(p,out))
    return out


def solve_matrix(A):
    p,lo,scale = encode(A)
    z = compress(p,r.solve(p))
    strategy = [F(0)]*len(A)
    for weight,plan in z["policy"]:
        name = plan["nodes"][plan["root"]][0]
        strategy[int(name[1:])] += F(weight)
    return lo+scale*(F(z["worst_mean"])-1),strategy,list(map(F,z["adversary"]))
~~~

## test_two_purchases.py

~~~python
from fractions import Fraction as F
from random import Random
import two_purchases as t


def run():
    rng = Random(91)
    for _ in range(64):
        m,n = rng.randint(2,5),rng.randint(1,5)
        A = [[F(rng.randint(-7,8),rng.randint(1,4)) for j in range(n)] for i in range(m)]
        value,p,q = t.solve_matrix(A)
        assert sum(p)==sum(q)==1 and min(p+q)>=0
        assert max(t.r.dot(p,col) for col in zip(*A))==value
        assert min(t.r.dot(q,row) for row in A)==value
        assert sum(x>0 for x in p)<=n
    print("64 saddle comparisons")
    for n in range(2,9):
        a = [[int(i!=j) for j in range(n)] for i in range(n)]
        v,x,y = t.solve_matrix(a)
        assert v==F(n-1,n) and x==y==[F(1,n)]*n
        if n==4:
            p,_,_ = t.encode(a)
            z = t.r.solve(p)
            z["policy"] = [[str(F(w)/2),plan] for w,plan in z["policy"] for j in range(2)]
            assert len(t.compress(p,z)["policy"])==n
    print("sharp support sizes 2 through 8")


if __name__=="__main__":
    run()
~~~
