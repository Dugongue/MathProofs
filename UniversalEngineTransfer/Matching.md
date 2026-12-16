# Typed additive EFX as a matching problem

Let $n$ agents divide $m$ indivisible goods of $d$ types, with supply
$s\in\mathbb{Z}_{>0}^d$ and $m=\sum_t s_t$. Each agent $i$ has an
independent row $v_i\in\mathbb{R}_{\ge0}^d$ of per-copy values. A
bundle with count row $x$ has value $v_i\cdot x$. Equal types mean equal
values within each agent. Different agents can disagree on every type.
Giving every good its own type recovers arbitrary additive valuations
for this fixed number of goods.

We require **EFX for every good**, including goods worth zero to the
observer. An agent's bundle must be worth at least as much to that
agent as any other bundle after removing any one good from it.

## One graph per unordered partition

A pattern has $n$ bundle rows $x_0,\ldots,x_{n-1}$ summing to $s$.
Keep all $n$ slots, even when some rows are identical. For each slot $j$
form the list of vectors

$$
D_j=\{x_j-x_k+e_t \mid 0\le k<n,\quad x_{kt}>0\}.
$$

Here $e_t$ is the unit vector for type $t$. Draw an edge from agent $i$
to slot $j$ precisely when $v_i\cdot a\ge0$ for every $a\in D_j$.
This tests every required deletion, since the remaining bundle has
counts $x_k-e_t$. The identities of the other owners never enter this
test. Thus a perfect matching gives an EFX allocation by assigning
the indicated slots. Conversely every EFX assignment of this pattern
uses only edges and gives a perfect matching.

For storage we omit componentwise nonnegative vectors. This includes
all comparisons with a copy of the same bundle and all deletions from
a singleton. Divide each remaining vector by the positive greatest
common divisor of its entries, keeping its sign. Repeated vectors give
one test. Identical slots share a test list, so treat these lists as
read-only.

## Universal equivalence and the boundary

When $m\le n$, one pattern with each good alone and $n-m$ empty slots
works for every profile. For $m>n$, enumerate only patterns with all
slots nonempty. For these choices the following are equivalent.

1. Every nonnegative real profile admits a complete EFX allocation.
2. For every strictly positive integer profile some enumerated pattern
   has a perfect matching.
3. For every nonnegative real profile some enumerated pattern has a
   perfect matching.

To see that 1 implies 2 for $m>n$, an empty owner would see a bundle of
size at least two. After one deletion this bundle still has positive
value, contradicting EFX. For 2 implies 3, scaling each row by a
positive factor preserves every edge. Clearing denominators therefore
gives coverage of all positive rational profiles. Each fixed matching
in a fixed pattern works on a closed set defined by finitely many weak
linear inequalities. The union over all patterns and matchings is
finite and closed. It contains a dense subset of the nonnegative
orthant and hence the whole orthant. The matching argument proves
3 implies 1.

Equivalently, failure in all these graphs at a boundary profile persists
in a neighborhood. Each missing edge has a strictly violated test, and
there are finitely many such tests. One can perturb to a strictly
positive rational profile keeping every missing edge absent, then
scale to integers. This distinction matters when interpreting a failed
search at a particular profile with zeros. The argument supplies a
counterexample to universality, potentially at a different profile.
The standalone witness checker allows empty slots at any profile.

## Generating the patterns

Sort the rows lexicographically. Suppose $k$ slots remain and the
remaining supply is $r$. A candidate first row $x$ must be at least
the previous row, or at least $(0,\ldots,0,1)$ initially to exclude
the zero row. Generate $x$ coordinate by coordinate.

Begin with $h=k$ rows tied with the chosen prefix. While choosing
coordinate $t$, each tied row needs at least $x_t$ copies. Hence
$0\le x_t\le\lfloor r_t/h\rfloor$. The surplus $r_t-hx_t$ can make
at most that many tied rows strictly larger in lexicographic order.
Keep $x$ itself tied and update

$$
h\ \gets\ \max(1,h-(r_t-hx_t)).
$$

This records the **minimum** possible number of tied rows. Indeed,
starting with more tied rows can only increase the updated minimum,
since $h(1+x_t)-r_t$ increases with $h$. The minimum is achievable by
giving one surplus unit to each of as many other tied rows as possible.
Any leftover units can go to a row already larger than $x$. Such a row
is available whenever surplus remains and $k>1$. Larger rows can take
arbitrary later coordinates. At the last slot take the entire residual
row. Thus the bounds preserve every valid least row, and the generator
can continue on the residual supply after subtracting it. The resulting
sequence is unique for each multiset of bundles. No orderings of copies
or permutations of owners need to be generated.

## Assignment and obstruction certificates

`match(adj)` accepts a list of lists of permissible nonnegative integer
slot indices, one list per agent. It can also be used for rectangular
graphs. Starting from each new agent, the search alternates through
admissible slots and their current owners. A free slot gives a path
whose reversal increases the matching size by one. On success,
`assignment[i]` is the slot for agent `i`.

If no free slot is reached, let $R$ be the visited slots and $S$ the
visited agents. Exhaustion gives $N(S)=R$. Each slot in $R$ has a
different owner and $S$ consists of those owners and the new agent.
Hence $|S|=|R|+1$, so no assignment can cover $S$. The returned
`hall` list gives $S$. One can check the deficit simply by taking
the union of the listed agents' allowed slots. A deficit rules out
that pattern alone. To rule out every pattern, use the same valuation
profile for every deficit.

## Interface and example

`build(n, supply, limit=100000)` takes a positive integer and a list
of positive integer counts. The standalone function also accepts the
empty list for zero goods. A successful result has `status` equal to
`ok` and a list `patterns`. Each entry contains `bundles` and `tests`
in slot order. The budget charges $n\max(1,d)$ per pattern and $d$ per
deletion vector attempted between distinct count rows with a target
of size at least two. It measures compilation size and comparison work,
without accounting for integer bit lengths or elapsed time. Exhaustion
returns `status` equal to `unknown` with `reason`, `limit` and `used`.
No partial list is returned. Malformed compiler or graph inputs raise
`ValueError`.

`verify(n, supply, values, bundles)` checks the original allocation
in **agent order**. It accepts lists of nonnegative integer rows,
checks dimensions and exact supply totals, and tests the original
deletions by subtracting each present type's value. It returns `False`
for malformed inputs or failed comparisons. Booleans do not count as
integers in these interfaces.

```python
from efx import build, match, verify

supply = [2, 1]
values = [[5, 1], [1, 4]]
compiled = build(2, supply)
assert compiled["status"] == "ok"
for pattern in compiled["patterns"]:
    adj = [[j for j, tests in enumerate(pattern["tests"])
            if all(sum(a*x for a, x in zip(row, v)) >= 0 for row in tests)]
           for v in values]
    result = match(adj)
    if "assignment" in result:
        bundles = [pattern["bundles"][j] for j in result["assignment"]]
        assert verify(2, supply, values, bundles)
        break
else:
    raise AssertionError("expected a feasible pattern")
```

The matching step takes at most $n$ alternating searches per pattern.
The number of patterns can still grow exponentially. With two agents
and $m$ distinct goods there are $2^{m-1}-1$ unordered nonempty
bipartitions for $m\ge2$. This reduction by itself gives no uniform
answer over unbounded supplies.
