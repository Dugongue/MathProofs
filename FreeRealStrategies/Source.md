# Unlimited free real queries

Use the dependencies of [finite real strategies](../FiniteRealStrategies/Source.md) and its finite_real.py in the same folder. The input uses [adaptive real syntax](../AdaptiveRealProbes/AdaptiveReal.md), allowing price zero and setting kind to **free_real**. Reserve names beginning with @ throughout.

Import free_real for Engine registration. Call solve for a decision and design formula, optimum for the least price ignoring the supplied budget, and extract for the pair consisting of the scaling parameter and a replayable bounded certificate at the supplied budget. The last two functions return None on failure. Run test_free_real.py for exact examples and 96 comparisons against finite subset recursion. See the [proof](README.md) for the scaling rule.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['free_real.py', 'test_free_real.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## free_real.py

~~~python
"""Paid semialgebraic strategies with an unbounded allowance of free probes."""
import sys
import engine
import finite_real as f
from finite_real import AND, OR, NOT, project, need, ar, r


def scaled(p,n):
    scale = n+1
    qs = {k:dict(q,cost=max(1,scale*q["cost"])) for k,q in p["probes"].items()}
    return dict(p,kind="adaptive_real",probes=qs,budget=scale*p["budget"]+n)


def recognizes(p):
    try:
        return (p["kind"]=="free_real" and type(p["budget"]) is int and p["budget"]>=0
                and all(type(q["cost"]) is int and q["cost"]>=0 for q in p["probes"].values())
                and ar.recognizes(scaled(p,0))
                and all(not v.startswith("@") for k in ("probes","replies")
                        for t in p[k].values() for v in t["bind"]))
    except (ValueError,IndexError,TypeError,KeyError,AttributeError):
        return False


def bounds(p):
    return dict(law="compact free observations",paid_depth=p["budget"])


def fresh(q,d):
    names = ["@b"+str(d)+"_"+str(j) for j in range(len(q["bind"]))]
    env = dict(zip(q["bind"],names))
    return names,ar.rename(q["domain"],env),ar.rename(q["predicate"],env)


def designs(p):
    p = f.scalar_task(p)
    x,z = p["world"],p["free"]
    result = AND(p["allowed"],project(z,x,p["legal"]))
    if result is False:
        return False
    left,right = f.flags(p,"@V"),f.flags(p,"@W")
    def legal(v):
        return AND(v.valid,v.test(p["legal"],z,x))
    def same(v,w):
        fs = [legal(w)]
        for q in p["probes"].values():
            if q["cost"]:
                continue
            names,domain,g = fresh(q,0)
            a,b = (u.test(g,z+names,x) for u in (v,w))
            match = OR(AND(a,b),AND(NOT(a),NOT(b)))
            fs.append(project(z+v.params+w.params,names,OR(NOT(domain),match),"forall"))
        return AND(*fs)

    def win(env,states,b,d):
        opts = []
        for a in p["replies"].values():
            names,domain,g = fresh(a,d)
            cond = domain
            for w,h in states:
                if h is False:
                    continue
                valid = w.test(g,z+names,x)
                cond = AND(cond,project(env+names,w.params,OR(NOT(h),valid),"forall"))
                if cond is False:
                    break
            opts.append(project(env,names,cond))
            if opts[-1] is True:
                return True
        for q in p["probes"].values():
            if not 0<q["cost"]<=b:
                continue
            names,cond,g = fresh(q,d)
            branches = [(w,h,w.test(g,z+names,x)) for w,h in states if h is not False]
            for bit in (False,True):
                child = [(w,AND(h,t if bit else NOT(t))) for w,h,t in branches]
                cond = AND(cond,win(env+names,child,b-q["cost"],d+1))
                if cond is False:
                    break
            opts.append(project(env,names,cond))
        return OR(*opts)

    for v in left:
        states = [(w,same(v,w)) for w in right]
        works = win(z+v.params,states,p["budget"],1)
        result = AND(result,project(z,v.params,OR(NOT(legal(v)),works),"forall"))
        if result is False:
            break
    return result


def solve(p):
    need(recognizes(p))
    g = designs(p)
    ans = r.eliminate([],[["exists",v] for v in p["free"]],[g])["values"][0][0]
    return dict(answer=ans,designs=g)


def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (ValueError,KeyError,IndexError,TypeError,ArithmeticError,RecursionError):
        return False


def extract(p):
    if not solve(p)["answer"]:
        return None
    n = 0
    while True:
        task = scaled(p,n)
        out = ar.solve(task)
        if out["answer"]:
            need(ar.verify(task,out))
            return n,out
        n = max(1,2*n)


def optimum(p):
    need(recognizes(p))
    task = scaled(p,0)
    del task["budget"]
    if not f.solve(dict(task,kind="finite_real"))["answer"]:
        return None
    b = 0
    while not solve(dict(p,budget=b))["answer"]:
        b += 1
    return b


engine.MODULES["free_real"] = sys.modules[__name__]
~~~

## test_free_real.py

~~~python
import free_real as u
import engine


def run():
    free = dict(bind=["q"],domain=True,predicate=["=","x","q"],cost=0)
    paid = dict(bind=["q"],domain=True,predicate=[">=","x","q"],cost=3)
    pos = dict(bind=[],domain=True,predicate=[">=","x",0])
    neg = dict(bind=[],domain=True,predicate=["<","x",0])
    task = dict(kind="free_real",free=[],world=["x"],allowed=True,
                legal=True,probes={"point":free,"cut":paid},
                replies={"pos":pos,"neg":neg},budget=2)
    assert u.solve(task)["answer"] is False
    assert u.optimum(task)==3
    print("point probes do not suffice")
    task["budget"] = 3
    assert u.solve(task)["answer"] is True
    assert u.extract(task)[0]==0
    print("paid tree extracted")
    task["budget"] = 0
    task["probes"] = {"cut":dict(paid,cost=0)}
    assert u.optimum(task)==0
    n,z = u.extract(task)
    assert n==1 and u.ar.verify(u.scaled(task,n),z)
    print("free tree extracted")
    task["replies"] = {"exact":dict(bind=["a"],domain=True,predicate=["=","x","a"])}
    assert u.optimum(task) is None
    task["legal"] = ["or",["=","x",-1],["=","x",1]]
    assert engine.verify(task,engine.solve(task))
    assert not u.verify(task,dict(u.solve(task),answer=False))
    print("engine checks passed")


if __name__=="__main__":
    run()


def compare():
    from random import Random
    rng = Random(441)
    def row(s):
        return dict(bind=[],domain=True,predicate=u.OR(*[["=","x",x] for x in sorted(s)]))
    for _ in range(96):
        xs = set(range(rng.randrange(1,7)))
        randomset = lambda:{x for x in xs if rng.randrange(2)}
        qs = [(randomset(),rng.randrange(4)) for _ in range(4)]
        replies = [randomset() for _ in range(3)]
        b = rng.randrange(4)
        def brute(s):
            if any(s<=a for a in replies):
                return 0
            return min([99]+[c+max(brute(s&t),brute(s-t))
                            for t,c in qs if s&t and s-t])
        p = dict(kind="free_real",free=[],allowed=True,world=["x"],budget=b,
                 legal=row(xs)["predicate"],probes={str(i):dict(row(t),cost=c)
                 for i,(t,c) in enumerate(qs)},replies={str(i):row(a)
                 for i,a in enumerate(replies)})
        assert u.solve(p)["answer"]==(brute(xs)<=b)
    print("96 finite comparisons passed")


if __name__=="__main__":
    compare()
~~~
