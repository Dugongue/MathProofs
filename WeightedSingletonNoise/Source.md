# Implementation and checks

Use Python 3.11 or later with the standard library and the modules in [EngineArithmetic](../EngineArithmetic/Source.md). Put the files together and import `singleton_noise` to register the atom. Call `singleton_noise.solve(p)` and `singleton_noise.verify(p,r)`. The verifier compares the price of an explicit strategy with a suffix lower bound or the two endpoints of the fixed-list optimization. The Boolean answer tests affordability. The outer portfolio has its own separate costs.

A complete input is

~~~json
{"kind":"singleton_noise","prices":[1,2,10,99],"adaptive":true,"lies":4,"erasures":0,"budget":95}
~~~

Use nonnegative integers for all prices and allowances and at least two candidates. Call `singleton_noise.play(p,read)` for the actual strategy. It passes a zero-based candidate index to the supplied function, which should return a Boolean or None for an erasure while respecting the error model.

Run `python test_singleton_noise.py` to compare the adaptive formula against direct minimax recursion on 1,089 small games and the fixed-list formula against 585 multiplicity searches. The recursion omits queries about impossible candidates because a truthful no supplies no new information in that case. The tests also exercise both decoders on 1,500 seeded transcripts, alter prices and check an Engine example with a lie allowance of $10^{40}$.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['singleton_noise.py', 'test_singleton_noise.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## singleton_noise.py

~~~python
"""Optimal identification with weighted singleton queries, lies and erasures."""
import engine


def nat(x):
    return type(x) is int and x>=0


def recognizes(p):
    return (type(p) is dict and set(p)=={"kind","prices","lies","erasures","budget","adaptive"}
            and p["kind"]=="singleton_noise" and type(p["prices"]) is list
            and len(p["prices"])>=2 and all(nat(c) for c in p["prices"])
            and all(nat(p[k]) for k in ("lies","erasures","budget"))
            and type(p["adaptive"]) is bool)


def bounds(p):
    return dict(law="weighted noisy identification",candidates=len(p["prices"]))


def solve(p):
    if not recognizes(p):
        raise ValueError("invalid game")
    prices = p["prices"]
    order = sorted(range(len(prices)),key=prices.__getitem__)
    c = [prices[i] for i in order]
    k,e = p["lies"],p["erasures"]
    s = sum(c[:-1])
    if p["adaptive"]:
        h,j = 2*c[0],0
        for i in range(1,len(c)-1):
            if c[i]>h:
                h,j = c[i],i
            h += c[i]
        price = s+k*h+e*c[-2]
        proof = dict(order=order,cut=j)
    else:
        d = 2*k+e+1
        m = d//2 if c[-1]<s else 0
        price = m*c[-1]+(d-m)*s
        proof = dict(order=order,minimum=m)
    return dict(answer=price<=p["budget"],price=price,certificate=proof)


def verify(p,r):
    try:
        if not recognizes(p) or type(r) is not dict:
            return False
        z = r["certificate"]
        order = z["order"]
        n = len(p["prices"])
        if sorted(order)!=list(range(n)) or not all(nat(i) for i in order):
            return False
        c = [p["prices"][i] for i in order]
        if sorted(c)!=c:
            return False
        k,e = p["lies"],p["erasures"]
        total = sum(c[:-1])
        if p["adaptive"]:
            j = z["cut"]
            if not nat(j) or j>=n-1:
                return False
            lower = total+k*(sum(c[j:-1])+c[j])+e*c[-2]
            upper,base = 0,0
            for i,a in enumerate(c[:-1]):
                upper = max(upper+a*(k+1),base+a*(2*k+1))
                base += a
            upper += e*c[-2]
        else:
            d = 2*k+e+1
            j = z["minimum"]
            if not nat(j) or j>d//2:
                return False
            lower = min(total*d,total*((d+1)//2)+c[-1]*(d//2))
            upper = total*(d-j)+c[-1]*j
        return (upper==lower and engine.canonical(r)==engine.canonical(
            dict(answer=upper<=p["budget"],price=upper,certificate=z))
            and set(z)=={"order","cut" if p["adaptive"] else "minimum"})
    except (KeyError,IndexError,TypeError,ValueError):
        return False


def play(p, read):
    """Call read(i) for a Boolean or None (an erasure). Require a legal oracle."""
    result = solve(p)
    order = result["certificate"]["order"]
    k,e = p["lies"],p["erasures"]
    def ask(i):
        nonlocal e
        v = read(i)
        if v is None:
            e -= 1
            if e<0:
                raise ValueError("excess erasures")
        elif type(v) is not bool:
            raise ValueError("invalid reply")
        return v
    if p["adaptive"]:
        for i in reversed(order[:-1]):
            yes = no = 0
            while max(yes,no)<=k:
                v = ask(i)
                yes += v is True
                no += v is False
            if yes>k:
                return i
            k -= yes
        return order[-1]
    m = result["certificate"]["minimum"]
    d = 2*k+e+1
    votes = [0]*len(order)
    for i in order:
        for _ in range(m if i==order[-1] else d-m):
            v = ask(i)
            votes[i] += (v is True)-(v is False)
    return max(order,key=votes.__getitem__)


engine.MODULES["singleton_noise"] = __import__(__name__,fromlist=["solve"])
~~~

## test_singleton_noise.py

~~~python
from functools import lru_cache
from itertools import product, combinations_with_replacement
from random import Random
import engine
import singleton_noise as sn


def direct(c,k,e):
    @lru_cache(None)
    def f(s,t):
        if sum(x>0 for x in s)<=1:
            return 0
        options = []
        for j,x in enumerate(s):
            if x:
                v = [f(tuple(max(0,y-int((i==j)!=b)) for i,y in enumerate(s)),t)
                     for b in (False,True)]
                if t:
                    v.append(f(s,t-1))
                options.append(c[j]+max(v))
        return min(options)
    return f((k+1,)*len(c),e)


def fixed(c,k,e):
    d = 2*k+e+1
    return min(sum(x*y for x,y in zip(c,r)) for r in product(range(d+1),repeat=len(c))
               if all(r[i]+r[j]>=d for i in range(len(c)) for j in range(i)))


def case(c,k,e,adaptive=True):
    return dict(kind="singleton_noise",prices=list(c),lies=k,erasures=e,
                adaptive=adaptive,budget=50)


def test():
    count = fixed_count = 0
    for n in range(2,6):
        for c in combinations_with_replacement([0,1,3,8],n):
            for k,e in product(range(3),range(3)):
                p = case(c,k,e)
                r = sn.solve(p)
                assert sn.verify(p,r) and r["price"]==direct(c,k,e), (p,r)
                assert not sn.verify(p,dict(r,price=r["price"]+1))
                count += 1
                if n<=4:
                    p["adaptive"]=False
                    r = sn.solve(p)
                    assert sn.verify(p,r) and r["price"]==fixed(c,k,e)
                    fixed_count += 1
    print(count,fixed_count)
    rng = Random(416)
    for _ in range(1500):
        n = rng.randrange(2,10)
        p = case([rng.randrange(12) for i in range(n)],rng.randrange(6),
                 rng.randrange(6),bool(rng.randrange(2)))
        x = rng.randrange(n)
        noise = [None]*p["erasures"]+[True]*p["lies"]+[False]*20
        rng.shuffle(noise)
        paid = []
        def read(i):
            paid.append(p["prices"][i])
            v = noise.pop() if noise else False
            return None if v is None else (i==x)!=v
        assert sn.play(p,read)==x and sum(paid)<=sn.solve(p)["price"]
    p = case([1,2,10,99],10**40,10**33)
    assert engine.verify(p,engine.solve(p))
    print(sn.solve(p))


if __name__=="__main__":
    test()
~~~
