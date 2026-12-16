# Induction by learning a bound on every continuation

An allocation is **EFX** if each agent values her own bundle at least as
much as each bundle after deleting any single good from it. This includes
goods worth zero to the observer. A complete allocation uses every good
exactly once.

The reduction seeks an agent $i$ and a bundle $B$ to withdraw together.
Its proof must work for **every nonempty complete EFX allocation of the
remaining instance**. This permits any solver, or an induction hypothesis,
to handle the smaller instance. The sufficient tests below place no fixed
bound on the number of agents, types or extra goods.

## An abstract theorem for synthesizing potentials

Suppose a finite family of scenarios $s$ is accessible by a separation
oracle. Each scenario has a vector $a_s$ of integer features. Suppose
every unwanted continuation gives some scenario with $a_s\le 0$
coordinatewise. Then finding positive weights $x$ with
$a_s\cdot x>0$ for **every** scenario excludes every unwanted continuation.

The routine `fit(d, separate, limit)` starts with no rows. It solves the current
strict system in dimension $d$ with positivity constraints, using exact
integer arithmetic. On success the separator either certifies the whole
family or returns a violating row and its label. Such a row is new, so the
process terminates without work limits. On failure the cone alternative
gives nonnegative coefficients, not all zero, summing the collected rows
and coordinate vectors to zero. The resulting obstruction uses at most
$d+1$ vectors because the cone solver combines one entering row with a
basis. It disproves the existence of this particular potential. An actual
bad continuation need not exist.

The generic checker `check_fit(d, separate, decode, result)` assumes
trusted callbacks. The separator must return a violated row and label or
None exactly when all rows pass. The decoder must reconstruct a valid row
for a given label and reject invalid labels. Positive evidence is one
vector checked by separation. Negative evidence consists of a few labels
and a dependence checked by exact summation. Replay needs no cone search.

## Lower bounds for the remaining agents

Assume additive nonnegative values. Withdraw $i$ and nonempty $B$.
Let $J$ be the remaining agents, $q=|J|\ge1$, $R$ the remaining goods
and $r=|R|\ge q$. Write $k=r-q$. Write $v$ for the departing agent's
valuation and $w_j$ for agent $j$ in $J$.

For each $j$, let $L_j$ be the larger of her least singleton value in
$R$ and the sum of her $r-q+1$ smallest singleton values divided by $q$.
Every nonempty complete EFX allocation $A$ of $R$ satisfies

$$
 w_j(A_j)\ \ge\ L_j.
$$

Indeed delete one good from each bundle other than $A_j$. The sum
of what remains, including $A_j$, is at most $q w_j(A_j)$ by EFX.
These are $r-q+1$ goods. Nonemptiness gives the other bound. For integer
values round $L_j$ up to a multiple of the gcd of the remaining singleton
values in that row, using unit one for an all-zero row.

For all $j$ require

$$
 w_j(B)-\min_{b\in B}w_j(b)\le L_j.
$$

This handles all comparisons from remaining agents toward $i$. For
the reverse comparisons, write $Z=A_h\setminus\{e\}$ for any owner
$h\in J$ and any $e\in A_h$. We need $v(Z)\le v(B)$.

## Two direct structural invariants

**Cardinality.** Since all bundles are nonempty, $|Z|\le k$. If $v(B)$
covers the sum of the $k$ largest singleton values of $v$ in $R$, this
step is safe.

**Contrast.** For $j\in J$ choose constants $0\le a_j\le b_j$ with
$a_jv(g)\le w_j(g)\le b_jv(g)$ throughout $R$ and set $c_j=a_j/b_j$
when $b_j>0$. Otherwise or when these bounds do not exist use $c_j=0$.
The implementation takes the smallest and largest ratios on positive
coordinates, discarding this comparison if a zero coordinate of $v$ is
positive for $w_j$.

For every $j\ne h$ in $J$, EFX gives $w_j(A_j)\ge w_j(Z)$.
Consequently $v(A_j)\ge c_jv(Z)$. Summing disjoint bundles yields

$$
 v(R)-\min_{g\in R}v(g)\ \ge\
 \left(1+\sum_{j\in J}c_j-\max_{j\in J}c_j\right)v(Z).
$$

Thus when the left side is at most the parenthesized factor times
$v(B)$, the withdrawal is safe. For integer input, let $D$ be the
smallest multiple of the departing row's residual gcd strictly greater
than $v(B)$, again using unit one for zero gcd. It suffices for the left
side to be **strictly less** than the factor times $D$.

As an unbounded family, suppose $q$ agents remain, each valuing the
remaining $r$ goods equally within her own positive row. The departing
agent values these goods at one each. A single withdrawn good worth at
least $\lfloor(r-1)/q\rfloor$ to that agent suffices. Indeed $c_j=1$
and $v(Z)$ is integral. The withdrawn good's values to the others are
arbitrary. The residual agents can divide the goods into counts
differing by at most one. More generally the contrast test tolerates
disagreement on the ranking and successive applications can use
different rows and ratios.

## A static theorem with no prescribed order

Suppose $m\ge n\ge2$. Designate **any** $n-2$ agents and a distinct good
$g_i$ for each. Leave two agents unrestricted. For each designated $i$
use $R_i$ consisting of all goods except $g_i$ and compute the contrasts
$c_{ij}$ above, comparing $v_j$ to $v_i$ on $R_i$, for every $j\ne i$.
Use zero if the denominator in the ratio test vanishes. Require

$$
 \left(1+\sum_{j\ne i}c_{ij}-\max_{j\ne i}c_{ij}\right)v_i(g_i)
 \ \ge\ v_i(R_i)-\min_{y\in R_i}v_i(y).
$$

**Theorem.** These original-profile inequalities alone suffice to give
every designated agent her designated singleton and to divide all
remaining goods between the two other agents with complete EFX.

The proof constructs a precedence graph. Put an arrow $i\to j$ between
distinct designated agents exactly when
$v_i(g_j)<c_{ij}v_i(g_i)$. Removing a predecessor $j$ before $i$ is
safe for the inequality of $i$ provided there is no arrow from $i$ to
$j$. Indeed, retaining the original constants on the smaller set, the
left side decreases by at most $c_{ij}v_i(g_i)$, while the right side
decreases by at least $v_i(g_j)$. The original lower and upper ratio
bounds remain valid on every subset.

If the graph has no cycle, delete sources one at a time. A singleton
has no incoming requirement. The contrast test proves the outgoing
comparisons whatever nonempty EFX allocation is later used. The final
two agents use cut and choose as described below.

Cycles also have a direct solution. Every vertex on a cycle has
$v_i(g_i)>0$. On a cycle edge $i\to j$, write $a,b$ for the ratio
bounds giving $c_{ij}=a/b>0$. Then

$$
 v_j(g_j)\le b v_i(g_j)<a v_i(g_i).
$$

For each good $y$ outside the cycle's designated goods,
$v_j(y)\ge a v_i(y)$. Thus the ratios $v_i(y)/v_i(g_i)$ would strictly
increase all the way around the cycle if any were positive. They are
all zero. In a nonsingleton strongly connected component, each vertex
lies on a cycle inside the component. Therefore each member values
every good outside the component's designated goods at zero.

At each step remove a source strongly connected component. If it has
several vertices, give all its members their designated singletons
together. They see only singletons and goods worth zero, and their
singletons leave empty remainders for every outside observer. No
surviving vertex has an arrow into this component, so its inequality
persists. This proves the theorem with zeros included and with no common
ranking assumption.

~~~python
import induction as ind
v = [[14,17]+[1]*12,[14,19]+[1]*12]+[[14,17]+[1]*12]*2
r = ind.ordered(v,[0,1,None,None])
assert ind.verify(v,r) and r["bundles"][:2] == [[0],[1]]
assert r["proof"][0]["agent"] == 1
~~~

The function `ordered(values, designated, limit=100000)` takes one
entry per agent, either a designated good index or None for the two
others. It charges $n^2m$ work units. Transitive closure and ratio
construction take $O(n^3+n^2m)$ arithmetic and set operations.
A failed sufficient condition leaves the question unknown. Replay
checks each withdrawal directly, including the zero-support condition
for simultaneous removals.

### Finding the designations by Hall's theorem

The static test for assigning good $g$ to agent $i$ depends only on
that pair and the original profile. Build an edge for each passing
pair. Add two dummy slots adjacent to everyone. A matching covering
the agents is equivalent to a set of $n-2$ designations. If fewer than
two dummies were used, switch any surplus real assignments to free
dummies. The implemented alternating-path search considers the dummies
first, occupying both immediately and keeping them occupied.

Thus it is sufficient that every set of $s$ agents collectively has
at least $s-2$ distinct qualifying goods. The call
`designate(values, limit=100000)` finds the designations automatically.
It either invokes the ordering theorem, returns a Hall deficit for
this sufficient criterion or reaches its work limit of
$n^2m(m+1)$ required units. Check its stated status with
`check_designation(values, result)`. A Hall deficit here places no
restriction on the existence of allocations outside this construction.

## Learning sharper inequalities

Fix a potential owner $h$. A scenario assigns the remaining goods to
one discarded good $e$, a remainder $Z$ with $|Z|\le k$, and arbitrary
bundles $A_j$ for each rival $j\in J\setminus\{h\}$. The owner gets
$Z\cup\{e\}$. In this relaxation rival bundles may be empty.

For each rival append three features to $a_s$,

$$
 w_j(Z)-w_j(A_j),\quad L_j-w_j(A_j),\quad 1-|A_j|,
$$

and append the final feature $D-v(Z)$. Every nonempty residual EFX
allocation causing a strict violation for $i$ has all of these features
nonpositive. The abstract theorem now applies in dimension $3(q-1)+1$.
Separate weights can be fitted for each owner $h$. If all owners pass
and the incoming tests hold, **every** nonempty residual EFX allocation
extends by restoring $i$ with $B$.

For real valuations the same exclusion argument works with final
feature $v(B)-v(Z)$ and a weakly nonnegative potential, provided
the coefficient of this feature is strictly positive. The executable
implementation uses integer profiles and the strict formulation above.

### Exact separation without enumerating partitions

Let the rival weights be $\lambda_j,\mu_j,\nu_j$ and the final weight
be $t$. Minimizing $a_s\cdot x$ amounts to maximizing a sum of scores.
The constant subtracted from the objective is independent of the roles.
A good $g$ scores zero if discarded, and otherwise has the following
best possible scores in the two categories.

$$
 P_g=\max_{j\ne h}\{(\lambda_j+\mu_j)w_j(g)+\nu_j\},\qquad
 Q_g=t\,v(g)-\sum_{j\ne h}\lambda_jw_j(g).
$$

Here the maximum and sum are over rivals. The first score assigns
$g$ to a maximizing rival. The second puts it in $Z$. Start with the
first score for every good and take the largest $k$ positive gains
$Q_g-P_g$ or all positive gains if fewer. To discard one good, lose
its base score and, if selected, its gain less the next unused positive
gain or zero replacement. Choose a good minimizing this loss, then
reselect the top gains among the rest. This is optimal for each
discard choice and therefore globally. If there is no rival all goods
except the discarded good must belong to $Z$, so discard a cheapest
good for $v$. One separation costs $O(rq+r\log r)$ arithmetic operations.

The checker reruns this maximization on a claimed potential. For a
barrier it reconstructs just the indicated scenarios. Their role lists
follow the remaining good order. Zero means discarded, one means $Z$,
and subsequent numbers denote rivals in increasing order.

## Implications for an unrestricted counterexample

If there is any counterexample, there is one with strictly positive
integer rows. Each of the finitely many complete allocations has a
strict failing comparison, all preserved by a sufficiently small
positive rational perturbation and independent row scaling. Choose
such a counterexample with the fewest agents. It has more goods than
agents since singletons suffice otherwise. Every smaller residual
instance considered here has a complete EFX allocation. With positive
values and $r\ge q$ all its bundles must be nonempty, since an empty
holder would envy a positive remainder.

Thus every withdrawal passing the incoming tests must fail both
direct invariants. For some owner there must even be a **single**
scenario with all features nonpositive, obtained from a failing
residual allocation. In particular the learned potential must face
a barrier. This gives necessary restrictions on a minimal counterexample
without bounding the population, excess or dimension. The converse
does not follow. Even with identical values one per good, three agents
and six goods, withdrawing a singleton is obstructed. Giving each
agent two goods works.

## Using the reduction

~~~python
import induction as ind
v = [[2,5,1,3,1,1],[2,3,5,4,2,5],[1,3,2,4,5,3]]
c = ind.peel(v,0,[1])
assert c["status"] == "safe" and c["rule"] == "prices"
assert ind.check_peel(v,0,[1],c)
a = [[1]*6 for _ in range(3)]
b = ind.peel(a,0,[0])
assert b["status"] == "barrier" and ind.check_peel(a,0,[0],b)
r = ind.solve(a)
assert ind.verify(a,r)
~~~

The public `peel(values, agent, bundle, limit=100000)` accepts a rectangular
list of nonnegative integer rows, a zero-based agent and a sorted list
of distinct zero-based good indices. Check both the returned status
and `check_peel`. The latter verifies either kind of evidence. A barrier
is never an impossibility claim about EFX.

`solve(values, limit=100000)` searches prefixes of each agent's favorite
order, trying direct invariants before learning weights. It follows the
first certified step. Subproblem indices are local to the surviving
agents and goods in original order. With one agent give her everything.
With at most as many goods as agents use separate singletons. For two
agents the first assigns goods in decreasing order of her value to a
current lighter bundle, breaking load ties toward fewer items. Removing
the last good assigned to either bundle removes a cheapest item and
leaves at most the other bundle's final value. The second agent chooses
her preferred bundle. This proves EFX and gives nonempty bundles when
there are at least two goods.

`verify(values, result)` checks every step, rebuilds the terminal allocation,
restores the original labels and checks every deletion. Search charges
profile sizes, potential dimensions squared, accumulated row counts and
separation dimensions times residual sizes. Individual cone calls have a
separate limit. These are work counters with no bound on bit complexity.
Running out of work, an unproved incoming test and failure to find a
prefix can all leave a question unknown. The unrestricted existence
problem remains unresolved by this method.
