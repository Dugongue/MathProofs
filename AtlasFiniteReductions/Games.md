# EFX from multiplicities and a finite comparison test

ProofAtlas 390 asks for complete EFX allocations of indivisible goods with nonnegative additive values. EFX means that every agent values her own bundle at least as much as any other bundle after **any** one good is removed from that other bundle, even a good worth zero. A type is a group of goods with identical values for each agent. Different agents can value a type differently.

We give a sharp criterion with a two-good bundle limit and extend several finite existence ranges without that limit. The unrestricted additive question remains open here.

## When can every bundle have size at most two?

**Theorem 1.** Fix $n$ agents and positive type multiplicities totaling $n+k$ goods, with $k>0$. Every valuation profile admits a complete EFX allocation of bundle size at most two if and only if **no subset of the types** has total multiplicity strictly between $k$ and $2k$. The allocation algorithm needs only rankings of individual goods.

For necessity let such a subset have size $r$. Give all agents the same values, one per good in the subset and three per good outside. Only $n+k-r<n$ goods have value three, so someone holds at most two units of value. Any bundle containing a three must be a singleton, since another good could be removed leaving the three. Thus the $r$ remaining goods have only $r-k$ recipients, and $2(r-k)<r$.

For sufficiency each remaining agent names a favorite remaining type. If a type receives strictly more requests than its supply, give every copy to a different requester as a singleton. Remove the type and those recipients and repeat. At least one agent remains, and the number of remaining goods always exceeds the remaining agent count by $k$. At termination the remaining goods are a union of whole types of total size greater than $k$, hence at least $2k$. At least $k$ agents therefore remain. Give each one her requested copy and distribute the $k$ extra goods to distinct remaining agents.

Deletion in a singleton leaves nothing. Deletion in a pair leaves a good that was available when each agent selected her favorite. So no agent prefers the remainder to her own bundle. This also proves sufficiency for arbitrary monotone bundle values with the stated singleton rankings.

For example, if every type has at least $2k$ copies, the guarantee holds for any number of types. Outside the criterion the obstruction concerns the size limit alone.

## Finite ranges with unrestricted bundle sizes

**Theorem 2 (computer-assisted).** Every nonnegative additive profile with the indicated number of agents, type bound and total number of goods has a complete EFX allocation.

| Agents | At most this many types | Total goods checked | Multiplicity vectors per total |
|---:|---:|---:|---:|
| 4 | 3 | 16, 17, 18 | 21, 24, 27 |
| 5 | 3 | 13, 14 | 14, 16 |
| 6 | 3 | 11, 12 | 10, 12 |
| 7 | 3 | 12 | 12 |
| 4 | 4 | 10, 11, 12 | 9, 11, 15 |
| 5 | 4 | 10, 11, 12 | 9, 11, 15 |
| 4 | 5 | 10 | 7 |

[Atashbar, Theorem 1](https://hexagonmath.org/pdf/2612.00537v1#page=2) gives three-type bounds of 15, 12 and 10 goods for four, five and six agents respectively. [Alkassar, Fouz and Mehlhorn](https://arxiv.org/abs/2608.08590) treat four agents and at most nine goods without restricting the types, and [Cui, Wang and Wei](https://arxiv.org/abs/2612.20620) cover at most $n+4$ goods. Together these results cover all smaller totals in the table.

### Reduction

Fix one sorted vector of type supplies. If there are fewer types, split some types into identical subtypes to reach the indicated number. A counterexample would persist under sufficiently small perturbations of the per-agent type values. Indeed every complete allocation has a strict violation, and there are only finitely many allocations. Thus we may assume strict positivity and avoid all nontrivial ties among the finitely many linear tests below.

For agent $i$ with value vector $v_i$, use a signed Boolean literal $P_i(d)$ for $v_i\cdot d>0$. Divide each nonzero integer direction by the greatest common divisor of its entries. Opposite directions give opposite literals. For bundles with count vectors $x,y$, an agent $i$ holding $x$ prefers what remains of $y$ after deleting one copy of type $h$ precisely when

$$
P_i(y-x-e_h)\quad\text{holds},\qquad y_h>0.
$$

Here zero and nonpositive directions are always false. A nonzero nonnegative direction is always true, so the entire allocation may be skipped when one occurs. List nonempty bundles in lexicographic order, then permute their recipients, avoiding duplicates among equal bundles. For each retained allocation include one clause demanding at least one objection. Even checking a subset of allocations gives necessary conditions for a counterexample.

Agent names may be sorted by their three comparison bits for the first three types, false before true. For adjacent agents and each agreeing prefix of bits, forbid a true bit followed by false at the next position. For directions occurring in the clauses include the implications

$$
P_i(a)\land P_i(b)\implies P_i(a+b),\qquad
P_i(a)\implies P_i(b)\ \text{ if }a\le b\text{ coordinatewise}.
$$

The first implication is used only for nonzero sums whose primitive direction is available. These necessary conditions suffice for a contradiction in every listed case. They need not characterize realizable sign patterns.

### Replay

Python 3.11 with `python-sat` (tested with 1.9.dev7). This proof relies on the SAT solver's unsatisfiability answers. No real-valued sampling is involved. Each output row gives agents, types, total goods and the number of supply vectors checked.

```python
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
    rank = [pack(d + (0,)*(t-3)) for d in ((1,-1,0), (1,0,-1), (0,1,-1))]
    for i in range(n-1):
        for k in range(3):
            for mask in product((-1,1), repeat=k):
                clauses.append([lit(i,-rank[k]), lit(i+1,rank[k])] +
                               [lit(j,s*z) for j in (i,i+1)
                                for s,z in zip(mask,rank)])

    keep = {(abs(l)-1)//n+1 for c in clauses for l in c}
    active = {a for a in labels if abs(labels[a]) in keep}
    for a, b in combinations(sorted(active), 2):
        c = tuple(x+y for x, y in zip(a, b))
        if not any(c):
            continue
        z = tuple(x // gcd(*c) for x in c)
        if z in active:
            for i in range(n):
                clauses.append([lit(i,-labels[a]), lit(i,-labels[b]), lit(i,labels[z])])
    for a in sorted(active):
        for b in sorted(active):
            if a != b and all(x <= y for x,y in zip(a,b)):
                for i in range(n):
                    clauses.append([lit(i,-labels[a]), lit(i,labels[b])])

    if [] in clauses:
        return True
    with Solver(name="cadical195", bootstrap_with=clauses) as solver:
        return solver.solve() is False


def check(n, t, m):
    count = 0
    for supply in product(range(1, m+1), repeat=t):
        if sum(supply) == m and tuple(sorted(supply, reverse=True)) == supply:
            if not refute(n, supply):
                raise ValueError((n,supply))
            count += 1
            gc.collect()
    print(n, t, m, count, flush=True)

for n, t, totals in [(4,3,[16,17,18]), (5,3,[13,14]), (6,3,[11,12]),
                     (7,3,[12]), (4,4,[10,11,12]), (5,4,[10,11,12]), (4,5,[10])]:
    for m in totals:
        check(n, t, m)
```
