# Block minimax code

Use [block_rate.py](../ObservationBlockRate/Source.md) and its dependencies. Set kind exchange, remove the two discount parameters, and keep the fields copies, budget, errors, queries, answers and target. The answer tests whether the optimal guarantee is at least target. The [proof](README.md) describes the exact finite game and witness format.

Import exchange for registration and run test_exchange.py for the examples. Oracle(problem).types gives the histogram order. Call Oracle(problem).policy with a prior converted to fractions to recover the row and the state instructions of a deterministic best response. In each state sort the cells lexicographically, with coordinate order breaking ties. Randomly permute coordinates at the start for the worst-case guarantee.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['exchange.py', 'test_exchange.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## exchange.py

~~~python
"""Exact block minimax by exchangeability and a histogram best response."""
import sys
from fractions import Fraction as F
from functools import lru_cache
from itertools import groupby,product,combinations_with_replacement
from math import factorial,prod
import engine
import block_rate as b

need = b.need


def recognizes(p):
    try:
        return (p["kind"]=="exchange" and set(p)=={"kind","queries","answers","target",
                 "budget","copies","errors"} and
                b.recognizes(dict(p,kind="block_rate",discount=1,penalty=1)))
    except (KeyError,TypeError,ValueError,AttributeError):
        return False


def bounds(p):
    return dict(law="exchangeable block",copies=p["copies"],worlds=len(p["answers"][0]))


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def distribution(q,n):
    need(type(q) is list and len(q)==n and all(type(x) is str for x in q))
    row = list(map(F,q))
    need(min(row)>=0 and sum(row)==1)
    return row


class Oracle:
    def __init__(self,p):
        need(recognizes(p))
        self.p = p
        self.m = m = len(p["answers"][0])
        n = p["copies"]
        self.start = (tuple(range(m)),)*n
        self.types = [tuple(xs.count(i) for i in range(m))
                      for xs in combinations_with_replacement(range(m),n)]
        self.sizes = [factorial(n)//prod(factorial(v) for v in h) for h in self.types]
        self.stops = lru_cache(None)(self.stopping)

    def stopping(self,state):
        choices = [list(combinations_with_replacement(range(len(self.p["answers"])),
                   len(list(group)))) for cell,group in groupby(state)]
        rows = {}
        for assignment in product(*choices):
            labels = tuple(i for group in assignment for i in group)
            table = {((0,)*self.m,0):1}
            for cell,j in zip(state,labels):
                values = {}
                for (h,r),v in table.items():
                    for i in cell:
                        e = r+int(self.p["answers"][j][i]=="0")
                        if e<=self.p["errors"]:
                            key = (h[:i]+(h[i]+1,)+h[i+1:],e)
                            values[key] = values.get(key,0)+v
                table = values
            total = {}
            for (h,r),v in table.items():
                total[h] = total.get(h,0)+v
            row = tuple(F(total.get(h,0),s) for h,s in zip(self.types,self.sizes))
            rows.setdefault(row,labels)
        return list(rows.items())

    def policy(self,prior):
        # Table entries are conditional instructions on sorted cells.
        policy = {}
        @lru_cache(None)
        def best(state,cap):
            row,labels = max(self.stops(state),key=lambda pair:dot(pair[0],prior))
            action = ("stop",labels)
            for i,S in enumerate(state):
                if i and state[i-1]==S:
                    continue
                for j,(c,q) in enumerate(self.p["queries"]):
                    if c>cap:
                        continue
                    split = [tuple(x for x in S if q[x]==a) for a in "01"]
                    if all(split):
                        def apply(U):
                            new = tuple(sorted(state[:i]+(U,)+state[i+1:]))
                            return best(new,cap-c)
                        pair = tuple(a+b for a,b in zip(*map(apply,split)))
                        if dot(pair,prior)>dot(row,prior):
                            row,action = pair,("ask",i,j)
            policy[state,cap] = action
            return row
        result = best(self.start,self.p["budget"])
        return result,policy


def solve(p):
    g = Oracle(p)
    n = len(g.types)
    choices = [[F(1,n)]*n]
    menu = [g.policy(choices[0])[0]]
    while True:
        prior,mix,value = b.tableau(menu)
        row = g.policy(prior)[0]
        if dot(row,prior)<=value:
            return dict(answer=value>=F(p["target"]),value=str(value),
                        prior=list(map(str,prior)),
                        plans=[[str(w),list(map(str,x))] for w,x in zip(mix,choices) if w])
        need(row not in menu)
        choices.append(prior)
        menu.append(row)


def verify(p,z):
    try:
        g = Oracle(p)
        n = len(g.types)
        need(type(z) is dict and set(z)=={"answer","value","prior","plans"})
        need(type(z["value"]) is str and type(z["plans"]) is list)
        value = F(z["value"])
        prior = distribution(z["prior"],n)
        need(dot(g.policy(prior)[0],prior)<=value)
        need(all(type(x) is list and len(x)==2 for x in z["plans"]))
        weights = distribution([u for u,q in z["plans"]],len(z["plans"]))
        rows = [g.policy(distribution(q,n))[0] for u,q in z["plans"]]
        need(all(dot(weights,col)>=value for col in zip(*rows)))
        return z["answer"] is (value>=F(p["target"]))
    except (ValueError,TypeError,IndexError,KeyError,AttributeError,ArithmeticError,RecursionError):
        return False


engine.MODULES["exchange"] = sys.modules[__name__]
~~~

## test_exchange.py

~~~python
from fractions import Fraction as F
from itertools import product
from math import comb
from random import Random
from functools import lru_cache
import engine
import exchange as e


def bit(n,b,r):
    return dict(kind="exchange",copies=n,budget=b,errors=r,target="1/2",
                queries=[[1,"01"]],answers=["01","10"])


def ordered(p):
    worlds = list(product(range(3),repeat=2))
    @lru_cache(None)
    def calc(S,cap):
        good = set()
        for a,b in product(p["answers"],repeat=2):
            good.add(sum(1<<k for k in S if (a[worlds[k][0]]=="0")+
                     (b[worlds[k][1]]=="0")<=p["errors"]))
        for price,mask in p["queries"]:
            if cap<price:
                continue
            for j in (0,1):
                left = tuple(k for k in S if mask[worlds[k][j]]=="0")
                right = tuple(k for k in S if k not in left)
                if left and right:
                    good.update(x|y for x in calc(left,cap-price) for y in calc(right,cap-price))
        return [x for x in good if not any(x!=y and x|y==y for y in good)]
    menu = [[F((x>>k)&1) for k in range(9)] for x in calc(tuple(range(9)),p["budget"])]
    return e.b.tableau(menu)[2]


def run():
    for n in range(1,6):
        for b in range(n+1):
            for r in range(n-b+1):
                p = bit(n,b,r)
                q = e.solve(p)
                want = F(sum(comb(n-b,k) for k in range(r+1)),2**(n-b))
                assert F(q["value"])==want and e.verify(p,q)
    print("55 binary values")
    rng = Random(5)
    for _ in range(25):
        p = dict(bit(2,rng.randrange(3),rng.randrange(2)),answers=["100","010","001"])
        p["queries"] = [[rng.randrange(1,3),a] for a in p["answers"] if rng.randrange(3)]
        q = e.solve(p)
        assert F(q["value"])==ordered(p) and e.verify(p,q)
        assert not e.verify(p,dict(q,answer=not q["answer"]))
    print("25 full ordered comparisons")
    p = dict(bit(3,2,0),queries=[[0,"001"],[1,"010"]],answers=["100","010","001"])
    assert e.solve(p)["value"]=="1/2"
    assert engine.verify(p,engine.solve(p))
    print("free splits and portfolio passed")


if __name__=="__main__":
    run()
~~~
