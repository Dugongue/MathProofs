# Repeated finite tasks

Use [instruments.py and dependencies](../EngineInstruments/Source.md) for the exact matrix game and [real_charts.py](../RealObservationCharts/RealCharts.md) for strict optimization. Import block_rate for Engine registration. Run test_block_rate.py to check the [proof examples](README.md).

The input kind is block_rate. Each string in answers marks the worlds on which one answer works. Each query consists of an integer price and a bit string of readings in the same order. Set copies, budget and errors to the block size and the two caps. Supply positive rational strings discount, penalty and target at most one.

The registered decision asks if these particular discounts certify a strict upper bound below target. The prior and mixture are exact rational certificates. The separate function strict(problem) asks if **any** discounts certify this, regardless of the supplied pair. The attainable helper computes the probability guaranteed by independent draws from a specified mixture when meeting both caps before truncation is counted as success. It can be lower than the actual success after filling unfinished replies.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['block_rate.py', 'test_block_rate.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## block_rate.py

~~~python
"""Repeated finite observation tasks with a hard cap and an error allowance."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from functools import lru_cache
import sys
import engine
from instruments import tableau
import real_charts as rc

need = rc.need


def recognizes(p):
    try:
        need(type(p) is dict and set(p)=={"kind","answers","queries","copies","budget",
                                          "errors","discount","penalty","target"})
        need(p["kind"]=="block_rate")
        need(all(type(p[k]) is int and p[k]>=0 for k in ("copies","budget","errors")))
        need(0<p["copies"] and p["errors"]<=p["copies"])
        need(all(type(p[k]) in (str,int) and 0<F(p[k])<=1
                 for k in ("discount","penalty","target")))
        a = p["answers"]
        need(type(a) is list and a and type(a[0]) is str and a[0])
        valid = lambda s:type(s) is str and len(s)==len(a[0]) and set(s)<=set("01")
        need(all(valid(s) for s in a) and all("1" in col for col in zip(*a)))
        need(type(p["queries"]) is list and all(type(q) is list and len(q)==2
              and type(q[0]) is int and q[0]>=0 and valid(q[1]) for q in p["queries"]))
        return True
    except (ValueError,KeyError,TypeError,IndexError,ArithmeticError):
        return False


def bounds(p):
    return dict(law="discounted product",worlds=len(p["answers"][0]),copies=p["copies"])


def rows(p):
    """Undominated single-task deterministic cost and error profiles."""
    @lru_cache(None)
    def work(S):
        seen = {tuple((0,int(a[i]=="0")) for i in S) for a in p["answers"]}
        for price,q in p["queries"]:
            left = tuple(i for i in S if q[i]=="0")
            right = tuple(i for i in S if q[i]=="1")
            if left and right:
                for l in work(left):
                    for r in work(right):
                        z = dict(zip(left+right,l+r))
                        seen.add(tuple((price+z[i][0],z[i][1]) for i in S))
        def better(a,b):
            return a!=b and all(u<=v and e<=f for (u,e),(v,f) in zip(a,b))
        return sorted(a for a in seen if not any(better(b,a) for b in seen))
    return work(tuple(range(len(p["answers"][0]))))


def tilted(menu,x,y):
    A = [[x**c*y**e for c,e in row] for row in menu]
    prior,mix,value = tableau(A)
    return value,prior,mix


def solve(p):
    """Decide whether the specified discounts certify a strict upper bound."""
    need(recognizes(p))
    menu = rows(p)
    value,prior,mix = tilted(menu,F(p["discount"]),F(p["penalty"]))
    upper = min(F(1),value**p["copies"]/F(p["discount"])**p["budget"]/
                F(p["penalty"])**p["errors"])
    return dict(answer=upper<F(p["target"]),upper=str(upper),value=str(value),
                prior=list(map(str,prior)),mix=list(map(str,mix)))


def verify(p,z):
    try:
        need(recognizes(p) and set(z)=={"answer","upper","value","prior","mix"})
        need(all(type(s) is str for s in [z["value"],z["upper"],*z["prior"],*z["mix"]]))
        a,b = [list(map(F,z[k])) for k in ("prior","mix")]
        menu = rows(p)
        v = F(z["value"])
        x,y = F(p["discount"]),F(p["penalty"])
        need(len(b)==len(menu) and len(a)==len(menu[0]) and min(a+b)>=0 and sum(a)==sum(b)==1)
        A = [[x**c*y**e for c,e in row] for row in menu]
        need(all(sum(w*u for w,u in zip(a,r))<=v for r in A))
        need(all(sum(w*u for w,u in zip(b,r))>=v for r in zip(*A)))
        u = min(F(1),v**p["copies"]/x**p["budget"]/y**p["errors"])
        return F(z["upper"])==u and z["answer"] is (u<F(p["target"]))
    except (ValueError,KeyError,TypeError,IndexError,ArithmeticError,RecursionError):
        return False


def attainable(p,mix):
    """Worst probability of meeting both caps using independent sampled profiles."""
    menu = rows(p)
    mix = list(map(F,mix))
    need(len(mix)==len(menu) and min(mix)>=0 and sum(mix)==1)
    def probability(xs):
        dist = {(0,0):F(1)}
        for i in xs:
            out = {}
            for (c,e),w in dist.items():
                for row,m in zip(menu,mix):
                    a,b = row[i]
                    k = c+a,e+b
                    if m and k[0]<=p["budget"] and k[1]<=p["errors"]:
                        out[k] = out.get(k,0)+w*m
            dist = out
        return sum(dist.values(),F(0))
    return min(probability(xs) for xs in combinations_with_replacement(
               range(len(menu[0])),p["copies"]))


def strict_formula(p):
    """Closed real sentence testing the best possible discount bound."""
    need(recognizes(p))
    menu = rows(p)
    t = F(p["target"])
    names = ["p"+str(i) for i in range(len(menu[0])-1)]
    prior = names+[["-",1,["+",0,*names]]]
    conditions = [[">=",x,0] for x in prior]
    for a in ("u","v"):
        conditions += [[">",a,0],["<=",a,1]]
    cap = ["*",t.numerator,["pow","u",p["budget"]],["pow","v",p["errors"]]]
    for row in menu:
        pay = ["+",*[["*",a,["pow","u",c],["pow","v",e]]
                     for a,(c,e) in zip(prior,row)]]
        conditions.append(["<",["*",t.denominator,["pow",pay,p["copies"]]],cap])
    return [["exists",v] for v in ["u","v",*names]],["and",*conditions]


def strict(p):
    prefix,g = strict_formula(p)
    return rc.eliminate([],prefix,[g])["values"][0][0]


engine.MODULES["block_rate"] = sys.modules[__name__]
~~~

## test_block_rate.py

~~~python
import block_rate as b
from fractions import Fraction as F
from itertools import product
from math import comb
from random import Random
import engine


def bit():
    return dict(kind="block_rate",copies=4,budget=2,errors=0,discount="3/5",
                penalty="1/5",target="1/2",answers=["10","01"],queries=[[1,"01"]])


def run():
    p = bit()
    z = b.solve(p)
    assert z["upper"]=="9/25" and b.verify(p,z)
    assert engine.verify(p,engine.solve(p))
    assert not b.verify(p,dict(z,value="0"))
    for n in range(1,11):
        for k in range(n+1):
            for e in range(n-k+1):
                pp = dict(p,copies=n,budget=k,errors=e)
                exact = F(sum(comb(n-k,j) for j in range(e+1)),2**(n-k))
                assert exact<=F(b.solve(pp)["upper"])
    print("286 binary cap checks")
    rng = Random(50)
    for _ in range(45):
        def bits():
            return "".join(rng.choice("10") for _ in range(3))
        task = dict(p,answers=["100","010","001"],copies=3,
                    queries=[[rng.randrange(4),bits()] for j in range(3)],
                    budget=rng.randrange(5),errors=rng.randrange(3))
        z = b.solve(task)
        assert b.verify(task,z)
        assert b.attainable(task,z["mix"])<=F(z["upper"])
        # Compare the product with all two-task interleavings at this prior.
        values = list(map(F,z["prior"]))
        pairs = list(product(range(3),repeat=2))
        def best(S):
            options = [sum(values[i]*values[j]*F(1,5)**((i!=a)+(j!=d))
                     for i,j in S) for a,d in pairs]
            for price,q in task["queries"]:
                for k in (0,1):
                    l = [x for x in S if q[x[k]]=="0"]
                    r = [x for x in S if q[x[k]]=="1"]
                    if l and r:
                        options.append(F(3,5)**price*(best(l)+best(r)))
            return max(options)
        from functools import lru_cache
        raw = best
        @lru_cache(None)
        def cached(S):
            return raw(S)
        best = lambda S: cached(tuple(S))
        assert best(pairs)==F(z["value"])**2
    print("45 product and interleaving comparisons")
    p.update(copies=1,budget=0)
    assert b.strict(p) is False
    assert b.strict(dict(p,target="51/100")) is True
    print("strict optimized boundary checks")


if __name__=="__main__":
    run()
~~~
