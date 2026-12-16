# Four agents and four types of goods

**Theorem (computer-assisted).** With four agents, at most 14 indivisible goods and at most four types, every nonnegative additive valuation profile admits a complete EFX allocation. Two goods are of the same type if all agents give them equal values. A complete allocation assigns every good once. EFX requires that each agent value her own bundle at least as much as each other bundle after removing any single good from that bundle. A removed good may have value zero to the agent making the comparison.

We test for a counterexample using Boolean signs of integer directions. The search first uses a small collection of implications between signs. Whenever the SAT solver supplies an assignment, we look for arithmetic contradictions in it and add the corresponding implications for every agent.

## Why an unsatisfiable formula suffices

For fewer than four goods, assign distinct singletons and leave other bundles empty. Otherwise, if there are fewer than four types, split types into identical subtypes to obtain four positive supplies. Suppose there is a counterexample. Every complete allocation has a strict violation. Because there are only finitely many allocations, all those violations persist under sufficiently small perturbations. We can therefore perturb the rows to be strictly positive and avoid every nontrivial comparison tie in the finite test. Bundles with identical count vectors remain tied.

For agent $i$ with valuation vector $v_i$ let $P_i(d)$ mean $v_i\cdot d>0$. Represent $d$ by the primitive integer vector in its direction. Opposite vectors give opposite literals. We may sort the agents lexicographically by the six bits comparing pairs of types, with false before true. For adjacent agents forbid a true bit followed by a false bit when all earlier bits agree. The code enumerates every possible common prefix.

Consider any complete allocation of count vectors. For the agent holding $x$ to object to $y$ after a type $h$ deletion, we need $y_h>0$ and

$$
P_i(y-x-e_h).
$$

One clause for the allocation says that at least one such objection holds. A nonpositive direction, including zero, cannot contribute. A nonzero nonnegative direction makes the clause automatic. The program constructs clauses by listing nonempty bundles in sorted order, then permuting their recipients, with identical bundles interchangeable. This restriction is safe since a counterexample must reject **every** allocation considered.

For each agent the search adds only implications of the following forms.

- $P_i(a)$ implies $P_i(a+e_j)$.
- $P_i(a)$ and $P_i(b)$ imply $P_i(c)$ when $a+b=g c$ for a positive integer $g$.
- $P_i(a)$ and $P_i(b)$ cannot both hold if $a+b\le0$ coordinatewise.

The first two follow by addition and the third by nonnegativity. Initially the sum rule is used only with a short first vector. For additional sum rules the program locates candidate vectors by packing four coordinates into a single integer index. It rechecks the vector equality and positive multiplier using Python integers before adding a clause. The same direct check applies to the coordinatewise exclusion. Thus the array indexing and the choice of which conflicts to add affect search efficiency only.

Every counterexample would satisfy every added clause. An empty allocation clause gives an immediate contradiction. In total the program obtains UNSAT for 94 positive sorted supply vectors, proving the theorem including ties and zero values by the initial perturbation argument. No conclusion about a realizable valuation follows from an intermediate SAT answer. This argument leaves the general EFX existence problem open.

| Goods | Supply vectors | Refinement rounds |
| ---: | ---: | ---: |
| 4 | 1 | 0 |
| 5 | 1 | 0 |
| 6 | 2 | 0 |
| 7 | 3 | 0 |
| 8 | 5 | 0 |
| 9 | 6 | 0 |
| 10 | 9 | 0 |
| 11 | 11 | 20 |
| 12 | 15 | 63 |
| 13 | 18 | 154 |
| 14 | 23 | 557 |

## Replay

Use Python 3.11 with NumPy and the python-sat package (tested with version 1.9.dev7). Keep assertions enabled. The verification relies on the UNSAT answers of CaDiCaL 1.9.5. The final loop checks the number of supply vectors and reports how often a SAT answer was rejected by exact arithmetic. These round counts depend on solver choices. The code uses an extra pass for exclusions at supply total 13 to reproduce the run in the table.


```python
from itertools import combinations_with_replacement as combos
import gc
from functools import cache
from itertools import combinations, permutations, product
from math import gcd
from pysat.solvers import Solver

def refute(n, m):
    t = len(m)
    clauses, labels = [], {}

    def pack(d):
        if d not in labels:
            labels[d] = len(labels) // 2 + 1
            labels[tuple(-x for x in d)] = -labels[d]
        return labels[d]

    def lit(i, z):
        return (z-1)*n + i+1 if z > 0 else -lit(i, -z)

    def violations(x, y):
        tests = set()
        for h in range(t):
            if y[h]:
                d = tuple(b-a-int(h == j) for j, (a, b) in enumerate(zip(x, y)))
                if max(d) <= 0:
                    continue
                if min(d) >= 0:
                    return None
                tests.add(tuple(v // gcd(*d) for v in d))
        return tests

    @cache
    def pair(x, y):
        a = violations(x, y)
        b = violations(y, x)
        if a is None or b is None:
            return None
        return list(map(pack, a)), list(map(pack, b))

    @cache
    def assignments(eq):
        return [p for p in permutations(range(n))
                if all(p[i] < p[i+1] for i in eq)]

    def extend(left, prev, row, clause):
        last = len(row) == n-1
        for x in ([left] if last else product(*(range(d+1) for d in left))):
            if x < prev or not any(x):
                continue
            terms = clause.copy()
            for i, y in enumerate(row):
                tests = pair(x, y)
                if tests is None:
                    break
                terms.extend((len(row), z) for z in tests[0])
                terms.extend((i, z) for z in tests[1])
            else:
                if last:
                    bundles = row + [x]
                    eq = tuple(j for j in range(n-1) if bundles[j] == bundles[j+1])
                    for p in assignments(eq):
                        clauses.append([lit(p[i], d) for i, d in terms])
                else:
                    extend(tuple(a-b for a, b in zip(left, x)), x, row+[x], terms)

    extend(m, (0,)*t, [], [])
    if [] in clauses:
        return 0
    rank = [pack(tuple((i==a)-(i==b) for i in range(t))) for a,b in combinations(range(t),2)]
    for i in range(n-1):
        for k in range(len(rank)):
            for mask in product((-1,1), repeat=k):
                clauses.append([lit(i,-rank[k]), lit(i+1,rank[k])] +
                               [lit(j,s*z) for j in (i,i+1)
                                for s,z in zip(mask,rank)])

    keep = {(abs(l)-1)//n+1 for c in clauses for l in c}
    active = {a for a in labels if abs(labels[a]) in keep}

    with Solver(name='cadical195',bootstrap_with=clauses) as solver:
        clauses.clear()
        for a in sorted(active):
            for j in range(t):
                b=tuple(x+(j==i) for i,x in enumerate(a))
                if b in active:
                    for i in range(n):
                        solver.add_clause([lit(i,-labels[a]),lit(i,labels[b])])
            if sum(map(abs,a))<=4:
                for b in sorted(active):
                    c=tuple(x+y for x,y in zip(a,b))
                    if not any(c):continue
                    z=tuple(x//gcd(*c) for x in c)
                    if z in active:
                        for i in range(n):
                            solver.add_clause([lit(i,-labels[a]),lit(i,-labels[b]),lit(i,labels[z])])

        # Check each suggested implication again before adding it.
        import numpy as np
        table=None
        for iteration in range(350):
            result = solver.solve()
            if result is False:
                return iteration
            assert result is True
            if table is None:
                vec=np.array(sorted(active),dtype=np.int64)
                ids=np.array([labels[tuple(x)] for x in vec])
                bound=int(np.abs(vec).max())*2
                B=2*bound+1
                keys=vec@(B**np.arange(t))
                table=np.zeros(B**t,dtype=np.int32)
                for h in range(1,bound+1):
                    sub=(np.abs(vec).max(axis=1)*h<=bound)
                    table[h*keys[sub]]=ids[sub]
                inv={labels[a]:a for a in active}
            val=np.zeros(max(map(abs,ids))+1,dtype=np.int64)
            model=np.asarray(solver.get_model())
            valid=False
            for i in range(n):
                val[abs(ids)]=(model[(abs(ids)-1)*n+i]>0)*2-1
                J=np.where(val[abs(ids)]*np.sign(ids)>0)[0]
                xy=keys[J]
                z=table[xy[:,None]+xy[None,:]]
                ix,jx=np.nonzero((val[abs(z)]*np.sign(z)<0))
                for ix0,jx0 in zip(ix[:100],jx[:100]):
                    a,b,c=map(int,(ids[J[ix0]], ids[J[jx0]], z[ix0,jx0]))
                    u=tuple(x+y for x,y in zip(inv[a],inv[b]))
                    g=gcd(*u)
                    assert g>0 and tuple(x*g for x in inv[c])==u
                    for h in range(n): solver.add_clause([lit(h,-a),lit(h,-b),lit(h,c)])
                    valid=True
                if ix.size==0 and (sum(m)==13 or not valid):
                    for p in J:
                        mask=(vec[J]<=-vec[p]).all(axis=1)
                        if mask.any():
                            a,b=int(ids[p]),int(ids[J[np.flatnonzero(mask)[0]]])
                            assert all(x+y<=0 for x,y in zip(inv[a],inv[b]))
                            for h in range(n):solver.add_clause([lit(h,-a),lit(h,-b)])
                            valid=True
            assert valid
        raise RuntimeError("iteration limit")

for total, expected in {4: 1, 5: 1, 6: 2, 7: 3, 8: 5, 9: 6, 10: 9, 11: 11, 12: 15, 13: 18, 14: 23}.items():
    cases = rounds = 0
    for row in combos(range(1,total),4):
        if sum(row) == total:
            rounds += refute(4, row[::-1])
            cases += 1
            gc.collect()
    assert cases == expected
    print(total, cases, rounds)
```
