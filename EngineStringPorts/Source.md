# Source and checks

Use Python 3.11 or later with the standard library and the Python modules from [EngineArithmetic](../EngineArithmetic/Source.md). Keep those files together with the following modules. Save this page as Source.md in a fresh directory and run the snippet to extract the listings.

~~~python
from pathlib import Path
import re
s = Path('Source.md').read_text(encoding='utf8')
for name,code in re.findall(r'^## (\w+\.py)\n\n```python\n(.*?)^```',s,re.M|re.S):
    with open(name,'x',encoding='utf8') as f:
        f.write(code)
~~~

## string_ports.py

```python
"""Adaptive channel assignment for simultaneous string observation."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import isqrt
from collections import deque
import engine

def need(b):
    if not b:
        raise ValueError("invalid lengths or channel instance")

def rank(rows):
    rows = [list(x) for x in rows]
    if not rows:
        return 0
    r = 0
    for j in range(len(rows[0])):
        k = next((k for k in range(r,len(rows)) if rows[k][j]),None)
        if k is None:
            continue
        rows[k],rows[r] = rows[r],rows[k]
        for i in range(r+1,len(rows)):
            if rows[i][j]:
                a = F(rows[i][j])/rows[r][j]
                rows[i] = [x-a*y for x,y in zip(rows[i],rows[r])]
        r += 1
    return r

def assign(items,colors,independent):
    """Return an assignment or a set violating the rank inequality."""
    groups = {c:set() for c in colors}
    for item in items:
        pred = {item:None}
        todo = deque([item])
        terminal = None
        while todo and terminal is None:
            x = todo.popleft()
            for c,T in groups.items():
                if x in T:
                    continue
                if independent(c,frozenset(T|{x})):
                    terminal = x,c
                    break
                for y in sorted(T):
                    if y not in pred and independent(c,frozenset((T-{y})|{x})):
                        pred[y] = x,c
                        todo.append(y)
        if terminal is None:
            return None,sorted(pred)
        x,c = terminal
        groups[c].add(x)
        while pred[x] is not None:
            parent,c = pred[x]
            groups[c].remove(x)
            groups[c].add(parent)
            x = parent
        need(all(independent(c,frozenset(T)) for c,T in groups.items()))
    return groups,None

class Strings:
    def __init__(self,basis,lengths):
        need(type(basis) is list and basis and all(type(k) is int and k>0 for k in basis))
        need(len(set(basis))==len(basis))
        need(all(k%(j*j) for k in basis for j in range(2,isqrt(k)+1)))
        need(type(lengths) is list and lengths)
        self.V = []
        for row in lengths:
            need(type(row) is list and len(row)==len(basis))
            need(all(type(x) in (str,int) for x in row))
            v = tuple(map(F,row))
            need(min(v)>=0 and any(v))
            self.V.append(v)
        self.ids = tuple(range(len(self.V)))
        self.rank = lru_cache(None)(lambda S:rank([self.V[i] for i in S]))
        self.passes = lru_cache(None)(self._test)

    def _test(self,S,bound):
        if len(S)<=1:
            return True
        if bound<1:
            return False
        p,q = bound.numerator,bound.denominator
        if self.rank(S)==len(S):
            return True
        if len(S)-1>bound*(self.rank(S)-1):
            return False
        for i in sorted(S):
            remaining = [(j,k) for j in sorted(S-{i}) for k in range(q)]
            def ok(c,T):
                ids = frozenset({j for j,k in T}|{i})
                return self.rank(ids)==1+len(T)
            if assign(remaining,range(min(p,len(remaining))),ok)[0] is None:
                return False
        return True

    def exponent(self,items):
        S = frozenset(items)
        need(S and S<=set(self.ids))
        if len(S)==1:
            return F(-1)
        if any(self.rank(frozenset(pair))<2 for pair in combinations(S,2)):
            return None
        menu = sorted({F(p,q) for p in range(1,len(S)) for q in range(1,p+1)})
        a,b = -1,len(menu)-1
        while b-a>1:
            j = (a+b)//2
            if self.passes(S,menu[j]):
                b = j
            else:
                a = j
        return menu[b]-1

    def route(self,K,allowed,ports):
        need(type(K) is int and K>=1)
        return assign(self.ids,ports,lambda c,S:
                      all(c in allowed[i] for i in S) and self.passes(S,F(K)))

    def minimum(self,K):
        a,b = 0,len(self.ids)
        allowed = [set(self.ids)]*b
        while b-a>1:
            k = (a+b)//2
            if self.route(K,allowed,range(k))[0] is None:
                a = k
            else:
                b = k
        return b

def solve(p):
    need(type(p) is dict and set(p)=={"basis","lengths","K","lists","fees","budget"})
    G = Strings(p["basis"],p["lengths"])
    K,L,c = p["K"],p["lists"],p["fees"]
    need(type(c) is list and all(type(x) is int and x>0 for x in c))
    need(type(p["budget"]) is int and p["budget"]>=0)
    need(type(L) is list and len(L)==len(G.ids))
    need(all(type(r) is list and all(type(i) is int and 0<=i<len(c) for i in r)
             for r in L))
    allowed = list(map(set,L))
    allports = tuple(range(len(c)))
    result = dict(unrestricted_minimum=G.minimum(K))
    def route(S):
        return G.route(K,allowed,S)
    groups,fail = route(allports)
    if groups is None:
        return dict(result,possible=False,deficient=fail)
    bad = []
    for size in reversed(range(len(c))):
        for S in combinations(allports,size):
            if any(set(S)<=set(U) for U in bad):
                continue
            if route(S)[0] is None:
                bad.append(S)
    P = engine.Profile.from_tests(list(map(str,allports)),c,["clear","blocked"])
    P.worlds = P.ok["clear"] = 1
    for j,S in enumerate(bad):
        mask = 1<<(j+1)
        P.worlds |= mask
        P.ok["blocked"] |= mask
        for i in allports:
            if i not in S:
                P.bits[i] |= mask
    price,T = P.optimize()
    need(P.check_plan(T,P.worlds)==price)
    selected = []
    while "ask" in T:
        selected.append(int(T["ask"]))
        T = T["false"]
    chosen = route(selected)[0]
    result.update(possible=True,price=price,affordable=price<=p["budget"],
                  groups={str(i):sorted(v) for i,v in chosen.items() if v},
                  infima={str(i):str(G.exponent(v)) for i,v in chosen.items() if v})
    return result

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_ports.py

```python
from string_ports import *
from random import Random
from itertools import product
from math import ceil

def subsets(S):
    for k in range(1,len(S)+1):
        yield from combinations(S,k)

def tests():
    p = dict(basis=[1,2],lengths=[[1,i] for i in range(5)],K=2,
             lists=[[0,1,2]]*5,fees=[3,1,5],budget=4)
    r = solve(p)
    assert r["price"]==4 and r["unrestricted_minimum"]==2
    print(r)
    q = Strings([1,2,3],[[1,0,0],[0,1,0],[0,0,1],[1,1,1]])
    assert q.exponent(q.ids)==F(1,2)
    assert q.minimum(1)==2 and q.minimum(2)==1
    rng = Random(521)
    for _ in range(90):
        n = rng.randrange(2,7)
        m = rng.randrange(1,4)
        W = []
        while len(W)<n:
            row = [rng.randrange(3) for i in range(3)]
            if any(row):
                W.append(row)
        K = rng.randrange(1,4)
        allowed = [[j for j in range(m) if rng.randrange(3)] for i in range(n)]
        fees = [rng.randrange(1,6) for i in range(m)]
        G = Strings([1,2,3],W)
        ranks = {frozenset(S):rank([W[i] for i in S]) for S in subsets(G.ids)}
        direct = max(ceil(F(len(S),1+K*(v-1))) for S,v in ranks.items())
        assert direct==G.minimum(K)
        exponent = (None if any(v==1 and len(S)>1 for S,v in ranks.items())
                    else max(F(len(S)-1,v-1) for S,v in ranks.items() if v>1)-1)
        assert G.exponent(G.ids)==exponent
        def legal(S):
            return all(len(U)<=1+K*(v-1) for U,v in ranks.items() if U<=S)
        best = None
        for w in product(*allowed):
            if all(legal({i for i,c in enumerate(w) if c==j}) for j in set(w)):
                price = sum(fees[j] for j in set(w))
                if best is None or price<best:
                    best = price
        r = solve(dict(basis=[1,2,3],lengths=W,K=K,lists=allowed,fees=fees,budget=5))
        assert r.get("price")==best
        if not r["possible"]:
            S = set(r["deficient"])
            total = 0
            for j in range(m):
                U = {i for i in S if j in allowed[i]}
                total += max([0]+[len(T) for T in subsets(U) if legal(set(T))])
            assert total<len(S)
    print("ok")

if __name__=="__main__":
    tests()
```

