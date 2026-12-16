# Implementation and tests

Use [free_real.py](../FreeRealStrategies/Source.md) and its dependencies. Set kind real_lottery and add integer fields seeds and wins for the desired seed count and minimum number of successes. Require exactly the same nonnegative paid budget for every seed and one global design. See the [proof](README.md) for the precise semantics.

Import real_lottery for registration. The solve function returns feasibility and the design condition. Pass a rational string to sample_size(problem,epsilon) for a sufficient uniform seed count. The bracket function uses that count to bound the unrestricted finite-lottery supremum or returns None when no procedure exists. For large seed counts the theoretical construction can exceed machine resources. Run test_real_lottery.py to check small examples and finite comparisons.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['real_lottery.py', 'test_real_lottery.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## real_lottery.py

~~~python
"""Exact seed budgets and converging success bounds with free real measurements."""
import sys
from itertools import combinations_with_replacement
from math import comb
from fractions import Fraction as F
import engine
import free_real as u
from finite_real import AND,OR,NOT,project,ar,r,need,flags


def trees(p,b):
    for a in p["replies"].values():
        yield a["bind"],a["domain"],a["predicate"]
    for q in p["probes"].values():
        if 0<q["cost"]<=b:
            for left in trees(p,b-q["cost"]):
                for right in trees(p,b-q["cost"]):
                    x,d,g = rename(left,"@l")
                    y,e,h = rename(right,"@r")
                    test = q["predicate"]
                    yield (q["bind"]+x+y,AND(q["domain"],d,e),
                           OR(AND(test,g),AND(NOT(test),h)))


def rename(t,prefix):
    a,d,g = t
    names = [prefix+"_"+str(i) for i in range(len(a))]
    env = dict(zip(a,names))
    return names,ar.rename(d,env),ar.rename(g,env)


def threshold(forms,k):
    row = [True]+[False]*k
    for g in forms:
        row = [True]+[OR(row[j],AND(g,row[j-1])) for j in range(1,k+1)]
    return row[k]


def ensembles(p,n,k):
    menu = list(trees(p,p["budget"]))
    for seq in combinations_with_replacement(range(len(menu)),n):
        block,dom,tests = [],[],[]
        for i,j in enumerate(seq):
            xs,d,g = rename(menu[j],"@e"+str(i))
            block += xs
            dom.append(d)
            tests.append(g)
        yield block,AND(*dom),threshold(tests,k)


def designs(p,n,k):
    z,x = p["free"],p["world"]
    valid = AND(p["allowed"],project(z,x,p["legal"]))
    if valid is False:
        return False
    free = [q for q in p["probes"].values() if not q["cost"]]
    if not free:
        options = []
        for a,d,g in ensembles(p,n,k):
            ok = project(z+a,x,OR(NOT(p["legal"]),g),"forall")
            options.append(project(z,a,AND(d,ok)))
        return AND(valid,OR(*options))
    left,right = flags(p,"@L"),flags(p,"@R")
    def legal(v):
        return AND(v.valid,v.test(p["legal"],z,x))
    def match(v,w):
        gs = [legal(w)]
        for q in free:
            names,d,g = u.fresh(q,0)
            a,b = (t.test(g,z+names,x) for t in (v,w))
            eq = OR(AND(a,b),AND(NOT(a),NOT(b)))
            gs.append(project(z+v.params+w.params,names,OR(NOT(d),eq),"forall"))
        return AND(*gs)
    for v in left:
        states = [(w,match(v,w)) for w in right]
        choices = []
        for a,d,g in ensembles(p,n,k):
            cond = d
            for w,h in states:
                success = w.test(g,z+a,x)
                cond = AND(cond,project(z+v.params+a,w.params,OR(NOT(h),success),"forall"))
                if cond is False:
                    break
            choices.append(project(z+v.params,a,cond))
            if choices[-1] is True:
                break
        valid = AND(valid,project(z,v.params,OR(NOT(legal(v)),OR(*choices)),"forall"))
        if valid is False:
            break
    return valid


def base(p):
    q = dict(p,kind="free_real")
    return q,q.pop("seeds"),q.pop("wins")


def recognizes(p):
    try:
        q,n,k = base(p)
        return (p["kind"]=="real_lottery" and type(n) is int and type(k) is int
                and n>0 and 0<=k<=n and u.recognizes(q))
    except (TypeError,ValueError,KeyError,AttributeError,IndexError):
        return False


def bounds(p):
    q,n,k = base(p)
    z,x = q["free"],q["world"]
    powers = set()
    largest = 0
    least = q["budget"]+1
    for t in [*q["replies"].values(),*q["probes"].values()]:
        if "cost" in t:
            if not 0<t["cost"]<=q["budget"]:
                continue
            least = min(least,t["cost"])
        env = z+t["bind"]
        polys = r.parse(env+x,[],[t["predicate"]])[0]
        largest = max(largest,len(polys))
        for poly in polys:
            powers.update(i[len(env):] for i,c in poly)
    h = q["budget"]//least
    return dict(law="finite real lotteries",features=len(powers),
                atoms=largest*((1<<(h+1))-1))


def sample_size(p,epsilon):
    need(recognizes(p))
    e = F(epsilon)
    need(0<e<=1)
    a = bounds(p)
    d,m = a["features"],a["atoms"]
    q,n,k = base(p)
    if all(not t["bind"] for t in [*q["replies"].values(),*q["probes"].values()]
           if 0<t.get("cost",1)<=q["budget"] or "cost" not in t):
        # Round probabilities down to integer multiplicities, distribute spare slots.
        m0 = sum(1 for t in trees(q,q["budget"]))
        return max(1,-(-(m0-1)//e))
    n = 1
    while True:
        N = 2*n*m
        patterns = sum((1<<i)*comb(N,i) for i in range(min(d,N)+1))
        if n*e*e//8 >= (4*patterns).bit_length():
            return n
        n *= 2


def solve(p):
    need(recognizes(p))
    q,n,k = base(p)
    g = designs(q,n,k)
    ans = r.eliminate([],[["exists",v] for v in q["free"]],[g])["values"][0][0]
    return dict(answer=ans,designs=g)


def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,KeyError,IndexError,ValueError,ArithmeticError,RecursionError):
        return False


def bracket(p,epsilon):
    n = sample_size(p,epsilon)
    lo,hi = -1,n+1
    while hi-lo>1:
        k = (lo+hi)//2
        if solve(dict(p,seeds=n,wins=k))["answer"]:
            lo = k
        else:
            hi = k
    if lo<0:
        return None
    return F(lo,n),min(F(1),F(lo,n)+F(epsilon))


engine.MODULES["real_lottery"] = sys.modules[__name__]
~~~

## test_real_lottery.py

~~~python
import real_lottery as t
import engine


def row(g):
    return dict(bind=[],domain=True,predicate=g)


def game():
    return dict(kind="real_lottery",free=[],world=["x"],allowed=True,legal=True,
                budget=0,probes={},seeds=2,wins=1,
                replies={"yes":row([">=","x",0]),"no":row(["<","x",0])})


def run():
    p = game()
    assert t.solve(p)["answer"] and not t.solve(dict(p,wins=2))["answer"]
    assert engine.verify(p,engine.solve(p))
    assert t.bracket(p,"1/8")== (t.F(1,2),t.F(5,8))
    p["probes"]["point"] = dict(bind=["q"],cost=0,domain=True,predicate=["=","x","q"])
    assert t.solve(p)["answer"] and not t.solve(dict(p,wins=2))["answer"]
    p["probes"]["cut"] = dict(bind=["q"],cost=2,domain=True,predicate=[">=","x","q"])
    assert t.solve(dict(p,seeds=1,budget=2))["answer"]
    p["probes"]["cut"]["cost"] = 0
    assert t.solve(dict(p,wins=2))["answer"]
    print("fixed, free and paid prices passed")
    p = game()
    p["legal"] = ["and",[">=","x",0],["<=","x",1]]
    p["replies"] = {"approx":dict(bind=["a"],domain=True,
          predicate=["and",["<=",["*",4,["-","x","a"]],1],
                           [">=",["*",4,["-","x","a"]],-1]])}
    assert not t.solve(dict(p,seeds=1))["answer"]
    assert t.solve(p)["answer"]
    assert not t.solve(dict(p,wins=2))["answer"]
    print("continuous estimates passed",t.sample_size(p,"1/10"))


if __name__=="__main__":
    run()



def brute():
    from itertools import combinations_with_replacement
    from random import Random
    rng = Random(41)
    for _ in range(40):
        p = game()
        n = rng.randint(1,4)
        p.update(seeds=n,wins=rng.randint(0,n))
        xs = list(range(rng.randint(1,4)))
        def encode(S):
            return t.OR(*[["=","x",i] for i in S])
        p["legal"] = encode(xs)
        acts = [[x for x in xs if rng.randrange(2)] for j in range(3)]
        p["replies"] = {str(i):row(encode(a)) for i,a in enumerate(acts)}
        def score(seq):
            return min(sum(x in a for a in seq) for x in xs)
        best = max(map(score,combinations_with_replacement(acts,n)))
        assert t.solve(p)["answer"]==(best>=p["wins"])
    print("40 finite comparisons passed")


if __name__=="__main__":
    brute()
~~~
