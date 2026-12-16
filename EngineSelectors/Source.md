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

## selectors_mdp.py

```python
"""Adaptive discovery of value formulas and joint greedy selectors."""
from fractions import Fraction as F
import engine
import markov as m

def improve(rows,x):
    n = len(rows)
    pi = (0,)*n
    while True:
        D,*v = m.reach([row[a] for row,a in zip(rows,pi)],x)
        values = v+[D,F(0)]
        candidate = list(pi)
        for i,acts in enumerate(rows):
            scores = [sum(m.at(h,x)*z for h,z in zip(row,values))
                      for row in acts]
            if max(scores) > v[i]:
                candidate[i] = scores.index(max(scores))
        if tuple(candidate) == pi:
            return pi
        pi = tuple(candidate)

def action_gaps(rows,pi,side):
    if side is None and all(len(h) <= 1 for row,a in zip(rows,pi) for h in row[a]):
        side = 0
    others = iter(m.gaps(rows,pi,side))
    return [() if j == pi[i] else next(others)
            for i,actions in enumerate(rows) for j in range(len(actions))]

def split(rows,tests):
    policies = []
    results = []
    for side in (0,1,None):
        if side is not None:
            pi = improve(rows,F(side))
            if pi not in policies:
                policies.append(pi)
        while True:
            H = [h for h,_ in tests]
            spans = []
            for pi in policies:
                start = len(H)
                H += action_gaps(rows,pi,side)
                spans.append((start,len(H)))
            if side is None:
                signs = m.decompose(H)
            else:
                signs = [({"point":side},[m.sign(m.at(h,F(side))) for h in H])]
            part = []
            for desc,S in signs:
                gaps = next((S[a:b] for a,b in spans if min(S[a:b]) >= 0),None)
                if gaps is None:
                    x = F(desc["sample"])
                    pi = improve(rows,x)
                    m.need(pi not in policies)
                    policies.append(pi)
                    break
                it = iter(gaps)
                good = [tuple(j for j in range(len(row)) if next(it) == 0)
                        for row in rows]
                part.append((desc,tuple(s>=0 for s in S[:len(tests)]),side,good))
            else:
                results.extend(part)
                break
    return policies,results

def support(rows,side):
    x = F(1,2) if side is None else F(side)
    return tuple(tuple(tuple(j for j,h in enumerate(row) if m.at(h,x)>0)
                       for row in acts) for acts in rows)

def paths(G,allowed):
    """Construct a proper selector on all states with a path to success."""
    n = len(G)
    live = {n}
    pi = [min(A) for A in allowed]
    while True:
        size = len(live)
        for i,A in enumerate(allowed):
            if i in live:
                continue
            a = next((a for a in sorted(A) if live.intersection(G[i][a])),None)
            if a is not None:
                pi[i] = a
                live.add(i)
        if len(live) == size:
            return live,tuple(pi)

def proper(pi,G,live):
    return paths(G,[(a,) for a in pi])[0] == live

def jointly(choices,graphs):
    if not all(choices):
        return None
    candidates = []
    for G,live in graphs:
        possible,pi = paths(G,choices)
        if possible != live:
            return None
        candidates.append(pi)
    for pi in candidates:
        if all(proper(pi,G,live) for G,live in graphs):
            return pi
    i = next(i for i in range(len(choices))
             if len({pi[i] for pi in candidates})>1)
    for a in sorted(choices[i]):
        child = list(choices)
        child[i] = {a}
        answer = jointly(child,graphs)
        if answer is not None:
            return answer
    return None

class Selector(engine.Profile):
    def common(self,mask):
        selected = [(side,good) for i,(_,_,side,good) in enumerate(self.parts)
                    if mask >> i & 1]
        graphs = []
        for side,_ in selected:
            if self.graphs[side] not in graphs:
                graphs.append(self.graphs[side])
        allowed = [set.intersection(*map(set,col))
                   for col in zip(*(g for _,g in selected))]
        pi = jointly(allowed,graphs)
        if pi is None:
            return None
        key = engine.canonical(pi)
        if key not in self.ok:
            self.ok[key] = sum(1 << i for i,(_,_,side,good) in enumerate(self.parts)
                if all(a in A for a,A in zip(pi,good)) and proper(pi,*self.graphs[side]))
        return key

def solve(p):
    rows,tests = m.parse(p)
    policies,cells = split(rows,tests)
    G = Selector.from_tests([str(i) for i in range(len(tests))],
                            [c for _,c in tests],[])
    G.parts,G.graphs = cells,{}
    allowed = [range(len(r)) for r in rows]
    for side in (0,1,None):
        graph = support(rows,side)
        G.graphs[side] = graph,paths(graph,allowed)[0]
    G.worlds = (1 << len(cells))-1
    words = {}
    for i,(_,bits,_,_) in enumerate(cells):
        words[bits] = words.get(bits,0) | (1<<i)
        for j,b in enumerate(bits):
            if b:
                G.bits[j] |= 1 << i
    info = dict(selectors=[list(pi) for pi in policies],cells=len(cells))
    for bits,mask in words.items():
        if G.common(mask) is None:
            return dict(**info,rating="incomplete_contract",word=list(bits))
    cost,plan = G.optimize()
    m.need(G.check_plan(plan,G.worlds) == cost)
    return dict(**info,rating="guaranteed" if cost <= p["budget"] else "over_budget",
                minimum_worst_cost=cost,plan=plan)

if __name__ == "__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_selectors.py

```python
import random,json
from itertools import product
import markov
import selectors_mdp as m
from fractions import Fraction as F

def direct(p):
    r = markov.solve(p)
    s = m.solve(p)
    assert s["rating"] == r["result"]["rating"]
    if "plan" in s:
        assert s["minimum_worst_cost"] == r["result"]["minimum_worst_cost"]
        for cell in r["cells"]:
            t = s["plan"]
            while "ask" in t:
                t = t["true" if cell["bits"][int(t["ask"])] else "false"]
            assert r["policies"].index(json.loads(t["return"])) in cell["optimal"]
    return s

def tests():
    a,b,c = [1,0,0],[0,1,0],[0,0,1]
    p = dict(rows=[[[a,b],[b,a]]],tests=[],budget=0)
    assert direct(p)["rating"] == "incomplete_contract"
    p["tests"] = [[[0,1,-1],1],[[0,-1],2]]
    assert direct(p)["minimum_worst_cost"] == 2
    p["rows"][0].append([b,b])
    assert direct(p)["minimum_worst_cost"] == 0
    # Three policies win on consecutive open subintervals.
    p = dict(rows=[[[b,c],[c,b],[["0","2/3","1/3"]]*2]],
             tests=[[[-1,3],2],[[2,-3],1]],budget=3)
    assert len(direct(p)["selectors"]) == 3
    rng = random.Random(47)
    for _ in range(48):
        def row():
            z = [0]*4
            for _ in range(2):
                z[rng.randrange(4)] += 1
            return [str(F(k,2)) for k in z]
        p = dict(rows=[[[row(),row()] for _ in range(2)] for _ in range(2)],
                 tests=[[[0,-1],1],[[-1,1],2],[[-1,2],2]],budget=3)
        direct(p)
    for _ in range(200):
        chosen = [{0,1} for _ in range(5)]
        graphs = []
        for _ in range(3):
            G = [[[rng.randrange(7)] for _ in range(2)] for _ in range(5)]
            graphs.append((G,m.paths(G,chosen)[0]))
        expected = [pi for pi in product((0,1),repeat=5)
                    if all(m.proper(pi,G,V) for G,V in graphs)]
        got = m.jointly(chosen,graphs)
        assert (got in expected) if expected else got is None
    n = 42
    def jump(i):
        return [int(j == i) for j in range(n+2)]
    p = dict(rows=[[[jump(i)]*2,[jump((i+1))]*2] for i in range(n)],
             tests=[],budget=0)
    r = m.solve(p)
    assert len(r["selectors"]) == 1
    assert json.loads(r["plan"]["return"]) == [1]*n
    print(n,2**n,len(r["selectors"]),r["minimum_worst_cost"])

if __name__ == "__main__":
    tests()
    print("ok")
```

