# 397 · Minimal hitting sets in dense regular uniform hypergraphs

A transversal is a vertex set meeting every edge. We enumerate the inclusion-minimal transversals, with time measured in the combined size of the input and complete output.

**Theorem.** Output-polynomial enumeration for arbitrary hypergraphs is equivalent to output-polynomial enumeration under all of the following restrictions together.

* There are $N$ vertices and $N$ distinct edges.
* Every edge has size $K$ and every vertex has degree $K$.
* $N-K\le 2\sqrt N$.

The transformation uses one instance, preserves all original minimal transversals of size at least two, and introduces only answers of size at most four. It also transfers polynomial delay in the direction from the restricted case to the general case.

In particular the [conditional lower bound of Kobayashi, Kurita and Wasa](https://arxiv.org/abs/2610.11473) applies even under these restrictions. Under the Exponential Time Hypothesis there is no total time $s^{o(\sqrt{\log s/\log\log s})}$ for combined size $s$. A polynomial increase in $s$ preserves this form of bound. The unconditional existence question remains unresolved here.

## Completing the incidence matrix

Handle the empty edge family and any empty edge directly. Record and remove the universal vertices, which each give a singleton answer and occur in no other minimal answer. If this creates an empty edge the enumeration is complete.

With $v$ remaining vertices and $m$ edges, put $n=\max(8,2v,m)$. Form an $n\times n$ matrix $A$ by repeating the first row of the incidence matrix as needed, then appending all-one columns. These new columns are placeholders. Call the $n$ columns on this side left columns. Write $r_i,c_j$ for the row and column sums of $A$, and $S$ for its number of ones. Set
$$
 L=S+5n,\quad N=n+L,\quad b=n+4,\quad K=L-5=N-(n+5).
$$

Use $L$ right columns and $L$ bottom rows, both indexed cyclically from $0$ to $L-1$. Partition the right columns into groups $D_i$ of sizes $r_i+5$, and independently partition the bottom rows into groups $E_j$ of sizes $c_j+5$. Complete the square matrix as follows.

1. Row $i$ on top has left part $A_i$ and contains every right column outside $D_i$.
2. Bottom row $u\in E_j$ contains every left column except $j$. On the right it omits exactly the cyclic interval $u,u+1,\ldots,u+b-1$.

In rule 1 the entire group $D_i$ is omitted. The top row sums are $r_i+L-(r_i+5)=L-5$. The bottom row sums are $n-1+L-b=L-5$. The same counts hold for columns, because each right column is absent from one top row and $b$ bottom rows. The top rows are distinguished by the groups they miss, and the bottom rows by the intervals. To distinguish top from bottom, arrange the groups $D_i$ so none is a cyclic interval. This can be done by placing two successive rounds $1,\ldots,n,1,\ldots,n$ first and then the remaining group members in any order. In cyclic order each group has two occurrences separated on both sides by other groups.

Since $S\ge n^2/2$ we have $N-K=n+5\le2\sqrt N$ and $L\ge3b$. All dimensions are polynomial in the original input size.

## Controlling every additional answer

A left-only set hits the bottom if and only if it has at least two members. On original columns the top is exactly the old test. Since all original singletons were handled, a left-only minimal transversal on original columns is exactly a remaining original answer. If it uses a placeholder, that column plus any other left column already suffices.

For a transversal using both sides, two right columns in different groups hit the top. If all chosen right columns lie in one group, a single one and a chosen left column meeting the missed row suffice for the top. Two distinct left columns hit the bottom. If there is only one left column $j$, the still uncovered bottom rows are those in $E_j$.

We use a cyclic observation. If a collection of right columns hits any specified subfamily of the bottom rows, at most two of those columns suffice. If two points have circular distance at least $b$, no omitted interval can contain both. Otherwise, relative to one chosen point all the others have representatives between $-(b-1)$ and $b-1$. Any length-$b$ cyclic interval containing the two extremes must contain the whole intervening segment, since the other way around has length at least $L-2(b-1)>b$. Thus the two extremes hit the required rows. This also works for a single point, and an empty subfamily needs no points.

In the one-left case retain the left column and at most two right columns covering $E_j$. If both retained right columns lie in one group and their top coverage is insufficient, add one chosen column of a different group. If fewer than two were retained, add at most two for the top. Thus four columns always suffice. With at least two left columns the two top and two bottom witnesses suffice directly. For right-only sets take two for each half.

Consequently all unwanted minimal answers can be filtered with at most $\sum_{i=0}^4\binom Ni$ discarded outputs. The same bound controls the delay overhead. For the decision version testing a proposed complete list, one can compute the extra answers directly by testing all sets of size at most four and their immediate deletions.

## Construction and a finite check

The function below takes the residual instance after preprocessing. Columns are numbered from zero. The test checks degrees, row uniqueness, the exact recovery on original columns and the two-point observation. For the last test it checks that every triple of right columns can be replaced by a pair covering the same bottom rows, which by repeated deletion implies the assertion for all larger sets on this example.

```python
from itertools import combinations

def complete(v, edges):
    n = max(8, 2*v, len(edges))
    A = [set(e) | set(range(v, n)) for e in edges]
    A += [A[0]] * (n - len(A))
    L = sum(map(len, A)) + 5*n
    right = set(range(n, n+L))
    groups = list(range(n))*2
    for i, row in enumerate(A):
        groups.extend([i]*(len(row)+3))
    rows = [row | {x for x in right if groups[x-n] != i}
            for i, row in enumerate(A)]
    for j in range(n):
        for _ in range(5 + sum(j in row for row in A)):
            u = len(rows)-n
            skip = {n+(u+i)%L for i in range(n+4)}
            rows.append((set(range(n))-{j}) | (right-skip))
    return n, rows

def minimal(cols, rows):
    return (all(cols & r for r in rows)
            and all(any(cols & r == {c} for r in rows) for c in cols))

v = 5
edges = [{0}, {1}, {2}, {3}, {4}, {1, 3, 4}]
n, rows = complete(v, edges)
N = len(rows)
K = N-n-5
assert (N-K)**2 <= 4*N
assert len(set(map(frozenset, rows))) == N
assert all(len(r) == K for r in rows)
assert all(sum(j in r for r in rows) == K for j in range(N))
for k in range(v+1):
    for t in combinations(range(v), k):
        assert minimal(set(t), rows) == minimal(set(t), edges)
masks = [sum(1 << i for i,r in enumerate(rows[n:]) if j in r)
         for j in range(n, N)]
for a,b,c in combinations(masks, 3):
    assert (a|b|c) in (a|b, b|c, c|a)
print(N, K)
```

## A linear-size route for individual instances

There is also a direct conversion to the Universal Engine. Use one bit per vertex and require a hit in each edge. Each selected vertex must have a private edge, meaning that no other selected vertex lies in that edge. Compute the conjunction of the other vertices' absence bits by sharing prefix and suffix conjunctions. All auxiliary bits are functional, so this gives exactly one satisfying assignment per minimal transversal, even with repeated edges. The encoding size is linear in the incidence list including vertex and edge records.

The optional test uses the `3color_count` and `independent_set` routes from UniversalEngineReductions. With a fixed palette the first gives one coloring per assignment, and the second gives one qualifying independent set per assignment. Thus the size stays linear for either graph. Efficiently enumerating the target witnesses remains a separate issue.

```python
def minimal_cnf(n, edges):
    clauses = []
    private = [[] for _ in range(n)]
    gates = []

    def both(a, b):
        if a is None:
            return b
        if b is None:
            return a
        gates.append((a,b))
        z = n+len(gates)
        clauses.extend([[-z,a], [-z,b], [z,-a,-b]])
        return z

    for edge in edges:
        row = [i+1 for i in edge]  # distinct indices in each edge
        clauses.append(row)
        pre = [None]
        for j in row:
            pre.append(both(pre[-1], -j))
        tail = None
        for i in reversed(range(len(row))):
            j = row[i]
            private[j-1].append(both(pre[i], tail))
            tail = both(-j, tail)
    for i, options in enumerate(private):
        if None not in options:  # singleton edges always witness privacy
            clauses.append([-i-1]+options)
    return dict(kind="cnf", n=n+len(gates), clauses=clauses), gates

def test_graphs():
    import routes
    from itertools import product
    edges = [{0,1,2}, {0,2}, {1,3}, {1,2,3}]
    p, gates = minimal_cnf(4, edges)
    targets = [routes.compile_problem(p, t)
               for t in ("3color_count", "independent_set")]
    for bits in product((False,True), repeat=4):
        assignment = list(bits)
        def val(j):
            return assignment[abs(j)-1] == (j>0)
        for a,b in gates:
            assignment.append(val(a) and val(b))
        ok = all(any(map(val,c)) for c in p["clauses"])
        assert ok == minimal({i for i,b in enumerate(bits) if b}, edges)
        if ok:
            for t in targets:
                assert tuple(t.decode(t.encode(assignment))) == tuple(assignment)
```

Call `test_graphs()` with the engine modules on the Python import path for the optional round trip.
