# Nine chores are necessary and sufficient for both temporal thresholds

**Problem.** Nicholas Teh, [*Closing Gaps in Temporal Fair Division for Chores*, §7, first two questions](https://arxiv.org/pdf/2611.25892v1#page=10), asks how few chores can obstruct temporal envy-freeness up to one chore (TEF1) with three agents, and how few suffice for unbounded approximation factors. The questions appear together without numbers. [Theorem 3.1](https://arxiv.org/pdf/2611.25892v1#page=6) gives the upper bound nine for both.

**Theorem (computer-assisted).** With three agents, every ordered list of at most eight chores with nonnegative additive costs admits a TEF1 allocation. Nine suffice to make the optimal temporal factor arbitrarily large, even with strictly positive costs and the same set of nine distinct costs for every agent. Thus both minima are **nine**.

## Definitions

All costs and the arrival order are known in advance. An allocation is a sequence of recipients, one per chore. After each prefix let $A_i$ be the chores given to agent $i$. Writing $d_i$ for her additive cost, the residual is zero for an empty bundle and otherwise

$$
R_i(A_i)=\min_{h\in A_i}d_i(A_i\setminus\{h\}).
$$

At factor $\alpha\ge 1$, the requirement at every prefix and for every ordered pair of distinct agents is $R_i(A_i)\le\alpha d_i(A_j)$. TEF1 means factor one. Only comparisons by the latest recipient can newly fail, since other agents retain their own bundles while comparison costs can only increase.

## Lower bound by a finite contradiction

Append chores to reach eight if necessary. A valid allocation restricts to each prefix. Suppose some eight-chore instance has no TEF1 allocation. Every one of the finitely many recipient sequences then has a strict violation. Each chosen violation persists on an open neighborhood by continuity of the minimum of finitely many linear functions. Intersect these neighborhoods and choose strictly positive costs in the intersection avoiding every equality between distinct subset sums for the same agent. This is possible since finitely many proper hyperplanes cannot cover an open set. We therefore need only exclude counterexamples with all comparisons strict.

Represent sets by bit masks, starting at bit zero. Only the first seven chores need comparison variables. For distinct subsets $A,B$ thereof, let $G_i(A,B)$ mean $d_i(A)>d_i(B)$. Cancel common chores by additivity. Reverse comparisons are complementary, and a nonempty set beats the empty set. We use one Boolean variable per remaining unordered disjoint pair and agent. Literal 1 is held true. Integer order of masks serves only to choose a sign.

For nonempty disjoint $A,B$ with mask $A>B$, take each nonempty third set $C$ of size at most three, distinct from both. With $x=G_i(A,B)$, $y=G_i(A,C)$ and $z=G_i(C,B)$ impose

$$
(\neg y\lor\neg z\lor x)\land(y\lor z\lor\neg x).
$$

These are two implications of transitivity. The size cutoff deliberately omits some necessary constraints. Every genuine cost vector still satisfies all included clauses, so unsatisfiability suffices.

Consider just the $6\cdot3^5$ sequences whose first three recipients are distinct. Every such sequence must have a first failing prefix. At that prefix the latest recipient $i$ has at least two chores, and there is some other bundle $B$ against which **every** deletion from her bundle $A$ fails. Put a disjunction of possible failure indicators $F_i(A,B)$ over these prefixes and comparison agents for each sequence. Before chore eight impose, for each $h\in A$,

$$
F_i(A,B)\implies G_i(A\setminus\{h\},B).
$$

At chore eight impose only the implication for deletion of that very chore. This condition remains necessary and avoids all comparisons involving its cost. Indicators with identical inputs may be shared, since actual failure depends only on these inputs. A counterexample satisfies the entire formula by setting each indicator to its actual failure value. The replay below gives an unsatisfiable formula. Hence a counterexample cannot exist.

## Upper bound by a rank obstruction

For completeness use the geometric-cost idea of Teh's Theorem 3.1 with the distinct exponents below. Fix $H>\alpha+1$ and give item $t$ cost $H^{r_{it}}$ to agent $i$. Rows of the following array are agents and columns follow arrival order.

$$
r=\begin{pmatrix}
0&1&2&3&7&5&4&6&8\\
3&0&1&2&4&5&6&7&8\\
1&0&3&2&5&4&7&6&8
\end{pmatrix}.
$$

If the second largest own rank is $s$ and some other bundle has only smaller ranks in this agent's row, the residual is at least $H^s$ whereas that bundle costs at most $(H^s-1)/(H-1)$. This violates factor $\alpha$, including when the comparison bundle is empty. Starting with the empty path, try every possible next recipient and discard any extension giving this obstruction to that recipient. The surviving path counts are $3,6,6,6,6,5,5,3,0$. Thus no allocation meets the proposed factor. Common normalization preserves every comparison.

## Reproduction

The following single Python block uses Python 3.11 and the `python-sat` package (tested with 1.9.dev7). Expected first lines are `5077 360415`, `cadical195 False` and `g4 False`. The counts are before simplification. The final line gives the nine path counts above. The lower bound is a computational proof relying on the displayed encoding and SAT checks.

```python
from functools import cache
from itertools import permutations, product
from pysat.solvers import Solver

def formula():
    clauses = [[1]]
    counter = 1

    @cache
    def gt(i, a, b):
        nonlocal counter
        if a == b:
            raise ValueError("comparison with self")
        if a & b:
            return gt(i, a & ~b, b & ~a)
        if a < b:
            return -gt(i, b, a)
        if b == 0:
            return 1
        counter += 1
        return counter

    @cache
    def failure(i, a, b):
        nonlocal counter
        counter += 1
        v = counter
        for h in range(8):
            if (a >> h) & 1 and (a < 128 or h == 7):
                clauses.append([-v, gt(i, a ^ (1 << h), b)])
        return v

    for i in range(3):
        for a in range(1, 128):
            for b in range(1, a):
                if a & b:
                    continue
                x = gt(i, a, b)
                for c in range(1, 128):
                    if c in (a, b) or c.bit_count() > 3:
                        continue
                    y, z = gt(i, a, c), gt(i, c, b)
                    clauses.extend(([-y, -z, x], [y, z, -x]))

    for first in permutations(range(3)):
        for rest in product(range(3), repeat=5):
            bundles = [0, 0, 0]
            disjunction = []
            for h, i in enumerate(first + rest):
                bundles[i] |= 1 << h
                if bundles[i].bit_count() > 1:
                    for j in range(3):
                        if j != i:
                            disjunction.append(failure(i, bundles[i], bundles[j]))
            clauses.append(disjunction)
    return counter, clauses

n, clauses = formula()
print(n, len(clauses))
for name in ("cadical195", "g4"):
    with Solver(name=name, bootstrap_with=clauses) as s:
        print(name, s.solve())

ranks = [[0, 1, 2, 3, 7, 5, 4, 6, 8],
         [3, 0, 1, 2, 4, 5, 6, 7, 8],
         [1, 0, 3, 2, 5, 4, 7, 6, 8]]
paths = [()]
counts = []
for h in range(9):
    new = []
    for path in paths:
        for i, row in enumerate(ranks):
            nxt = path + (i,)
            bundles = [[row[t] for t, a in enumerate(nxt) if a == j]
                       for j in range(3)]
            if len(bundles[i]) >= 2:
                second = sorted(bundles[i])[-2]
                if any(second > max(bundles[j], default=-1)
                       for j in range(3) if i != j):
                    continue
            new.append(nxt)
    paths = new
    counts.append(len(paths))
print(counts)
```

### Independent check of the negative SAT answer

Run the following optional continuation after the preceding block, with
Python assertions enabled. Glucose supplies a proof. Ignore deletions
and use a separate MiniSat instance to check each added clause by reverse
unit propagation. If setting all its literals false produces a conflict
by unit propagation, the clause follows from the previously checked
formula. The check ends only when the accumulated formula itself gives
a conflict. Proof order can vary across builds. A solver that emits
additional proof rules may require a more general checker.

```python
from pysat.solvers import Solver
import sys

with Solver(name="g4", bootstrap_with=clauses, with_proof=True) as prover:
    assert prover.solve() is False
    if sys.platform == "win32":
        import ctypes
        ctypes.CDLL("ucrtbase").fflush(None)
    proof = prover.get_proof()

with Solver(name="m22", bootstrap_with=clauses) as checker:
    steps = 0
    for line in proof:
        if line.startswith("d"):
            continue
        row = list(map(int,line.split()))
        assert row.pop() == 0
        consistent, _ = checker.propagate(assumptions=[-x for x in row])
        assert not consistent
        steps += 1
        if not checker.add_clause(row, no_return=False):
            print("Contradiction verified after", steps, "additions")
            break
    else:
        raise AssertionError("No verified contradiction")
```
