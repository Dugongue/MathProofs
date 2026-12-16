# From universal matching to SAT, graph problems and tensor rank

**The exported decision asks for a counterexample.** A yes answer means
one profile defeats every pattern. Unsatisfiability of the exported CNF
means every profile admits a perfect matching in at least one pattern.
The same polarity applies to the graph and rank thresholds.

## Interface

```python
import export
import policy

model = policy.data({
    "kind": "linear_menu", "n": 2, "dim": 2, "groups": [0, 1],
    "patterns": [
        [[[[1, -1]], []], [[[-1, 1]], []]]
    ]
})
formula = export.compile_cnf(model)
```

In this example slot 1 is always allowed. Both agents can lose slot 0
if the first group's vector has its second coordinate larger and the
second group's vector has its first coordinate larger. Changing the
groups to $[0,0]$ makes a simultaneous failure impossible.

* `compile_cnf(model, limit=100000)` returns an object with fields
  `kind` equal to `cnf`, `n` counting variables, and `clauses`
  containing lists of signed one-based literals.
* `decode(model, bits, limit=100000)` checks a full satisfying
  assignment, then returns integer `points` by group and `hall`
  lists of zero-based agents by pattern. It checks the result against
  the original comparisons. Supply bits in variable order as booleans
  or the integers 0 and 1.
* `compile_target(model, target, limit=100000)` returns an instance.
  The names `cnf` and `sat` both select direct CNF. Make the finite
  reduction modules importable as `routes` and its dependencies for
  `3sat`, `3color`, `3color_count`, `independent_set`,
  `vertex_cover` or `border_rank`. The last target uses the vertex
  cover route. Satisfying assignment counts need not count profiles.
* `encode_target(model, bits, target, limit=100000)` converts a CNF
  witness to a target witness. A finite route's own decoder can first
  recover bits from a graph witness. The tensor route gives a decision
  equivalence and a forward decomposition, without an algorithm for
  extracting a cover from arbitrary border-rank limits.

## Logical reduction

The input is the tuple $(n,d,\mathrm{groups},\mathrm{patterns})$.
Group indices are contiguous starting at zero. A pattern is a pair
of optional bundle data and an $n$ by $n$ table. Agent $i$ can occupy
slot $j$ if **every** row $a$ in that cell has $a\cdot v_{g(i)}\ge0$.
The vectors $v_g$ are shared across all patterns and lie in the
nonnegative orthant. Only the tables enter the formula.

For each pattern choose agents $I$ and excluded slots $J$. A Hall
deficit is equivalent to

$$
 |I|+|J|\ge n+1,\qquad
 \text{every cell in } I\times J \text{ is forbidden}.
$$

Indeed one can take $J$ to be the complement of the neighborhood
of a deficient set. Conversely the displayed conditions give
$|N(I)|\le n-|J|<|I|$. A perfect matching exists exactly when no
such deficit exists, by the marriage theorem.

Use one selector per agent and per slot for each pattern. To impose the
threshold on the $2n$ selectors, a variable for a prefix of length $i$
claims that at least $j$ selectors in it are true. A true claim requires
either the same claim for the preceding prefix, or a true current bit
and the preceding claim for $j-1$. The boundary at zero is true, and
claims exceeding the prefix length are false. Only claims needed from
the final threshold are created. Implications in this direction suffice
by induction, since actual counts provide an extension in the other
direction.

For a comparison in group $g$ let $a$ be its primitive signed direction,
without reversing its sign. A shared bit requests $(-a)\cdot v_g>0$.
Leaving a bit false makes no assertion. For each cell, the clause
contains the two negated selectors and the positive request bits for its
comparisons. A nonnegative comparison row cannot fail. A nonpositive,
nonzero row fails everywhere in the positive orthant, so its cell can be
omitted.

This restriction to positive coordinates preserves existence. In a
counterexample choose one strictly violated comparison per excluded
cell. There are only finitely many of them. Adding a sufficiently small
positive amount to every coordinate preserves all selected strict
inequalities. No previously allowed edge has to remain allowed.

### Minimal inconsistent requests

For one group, consider any selected strict rows together with the
$d$ coordinate rows. By [the cone alternative](Cones.md), either there
is a positive point or a nonzero nonnegative dependence. The basis
argument there uses at most $d+1$ rows for the dependence, including
coordinate rows. Consequently an infeasible selection has an infeasible
subset of at most $d+1$ requests. Equivalently these are the minimal
forbidden selections from Gordan's theorem with fixed coordinate rows.

For each minimal forbidden set add one clause negating all its request
bits. Inspect subsets by increasing size and skip any whose immediate
subsets did not all pass. This skips no minimal forbidden set. A
feasible full list needs no clauses. Groups with identical direction
lists can reuse the same index sets, while keeping their own variables.

Thus a satisfying assignment has simultaneously realizable requests
in every group. The selected exclusions prove the required Hall
deficits for those points. Conversely any common counterexample gives
selectors, strict requests and truthful prefix claims satisfying the
formula. In particular equality in a comparison never witnesses failure.

## A sparse complex tensor

The finite vertex-cover reduction outputs a simple graph on $N$
vertices with $m$ edges and a cover bound $K$. For each edge choose an
ordering $(a_i,b_i)$. Use bases $e_v$, $(f_i)_i$ followed by $z$, and
$(c_i)_i$ for the three spaces. The binary tensor is

$$
 T=\sum_i\left((e_{a_i}+e_{b_i})\otimes f_i+
                      e_{b_i}\otimes z\right)\otimes c_i.
$$

The output has `kind` equal to `border_rank`, `shape`
$[N,m+1,m]$, `ones` listing $3m$ zero-based index triples, and
`k` equal to $m+K$. The question is whether complex border rank
is at most this bound. An edgeless graph uses the zero tensor of
shape $[1,1,1]$.

**Rank identity.** With $\tau$ the minimum vertex-cover size, ordinary
complex rank and complex border rank of $T$ both equal $m+\tau$.

For the upper bound take a cover. For an edge whose second endpoint is
in the cover, keep the first simple matrix in the slice and record
the correction $e_{b_i}\otimes z$. Otherwise use the simple matrix
$(e_{a_i}+e_{b_i})\otimes(f_i+z)$ with correction
$-e_{a_i}\otimes z$. Combining corrections at each designated vertex
in the third factor gives at most one extra term per cover vertex.
This is an exact integer decomposition. Each term in the exported
witness consists of three factors, each a list of pairs
$[\mathrm{coordinate},\mathrm{coefficient}]$.
`verify_decomposition(tensor, terms, limit=100000)` checks the
term bound and expands the signed products, including cancellations.

For the lower bound suppose $m>0$. Contract the first mode against $y$
to get top block $B(y)=\operatorname{diag}(y_{a_i}+y_{b_i})$ and
last row $b(y)=(y_{b_i})_i$. At $u=(1,\ldots,1)$ the top block is
$2I$, giving border rank at least $m$ by closedness of matrix rank
bounds. Write the border rank as $s=m+k$ and assume $k<N$, since
otherwise the claim follows immediately.

Take a converging sequence of sums of $s$ simple tensors with limit $T$.
This uses the usual complex border rank. Euclidean closure agrees here
with Zariski closure since the polynomial image parametrizing sums of
simple tensors is constructible. In each approximant perturb the factors
if necessary so all first factors evaluate nontrivially at $u$. This
dense open condition can be achieved with tensor error tending to zero
by continuity. Discard finitely many terms so that the corresponding
top blocks $B_j(u)$ are invertible. Normalize each pencil by

$$
 M_j(y)=B_j(u)^{-1}B_j(y),\qquad
 w_j(y)=b_j(y)-b_j(u)M_j(y).
$$

These are row operations independent of $y$. Absorbing scalars into
the second factors lets the diagonal matrix $D(y)$ of first-factor
evaluations satisfy $D(u)=I_s$. Writing the transformed second factors
as columns with top part $P$ and last row $p$, and the third factors
as rows of $Q$, gives

$$
 M_j(y)=P D(y)Q,\qquad w_j(y)=pD(y)Q,\qquad PQ=I_m,\quad pQ=0 .
$$

All factors may depend on $j$. The projection $F=I_s-QP$ has rank
$k$. The linear map $y\mapsto pD(y)F$ has image in its row space,
so its kernel contains an $(N-k)$-dimensional subspace $L_j$.
For $y,t\in L_j$, commuting diagonal matrices give

$$
 w_j(y)M_j(t)=pD(y)(I_s-F)D(t)Q
             =pD(y)D(t)Q=w_j(t)M_j(y).
$$

Pass to a subsequence on which the orthogonal projections onto $L_j$
converge. Such projections form a closed bounded set, with fixed trace
$N-k$. The limit projects onto an $(N-k)$-plane $L$. Projecting any
$y,t\in L$ onto $L_j$ and taking limits preserves the identity because
the normalized pencils converge in their coefficients. No convergence of
individual decomposition factors is needed. The limiting pencil has
diagonal entries $(y_{a_i}+y_{b_i})/2$ and last row entries
$(y_{b_i}-y_{a_i})/2$. Hence at every edge

$$
 y_{b_i}t_{a_i}-y_{a_i}t_{b_i}=0 \quad(y,t\in L).
$$

The two endpoint coordinates restrict to dependent functionals on $L$.
The coordinate restrictions span $L^*$, so choose $N-k$ of them as a
basis. Their vertices must form an independent set. The other $k$
vertices cover all edges, proving $k\ge\tau$. Together with the upper
bound this gives the identity and the decision equivalence.

## Cost and stopping rules

For $P$ patterns the threshold variables and cell clauses cost
$O(Pn^2)$ records plus the comparison occurrences. A group with $s$
distinct requests can require inspection of
$\sum_{j=1}^{\min(s,d+1)}\binom{s}{j}$ subsets. The circuit stage can
therefore dominate compilation even when the final CNF is short.
The tensor uses linear sparse storage in the cover graph size.

The same numerical limit independently caps the CNF records
(variables, clauses and literal occurrences), the input and subset
budget ($nd+Pn^2$, comparison coordinates and candidate subset sizes),
each cone call, and the finite target's planned records. Tensor support
and forward expansion products each have this cap too. A cap failure
raises `policy.Exhausted` during construction or lifting. It never
constitutes an unsatisfiability proof. Decomposition verification returns
false if its cap is exceeded. These are work limits, not bit-size bounds.
