# Unbounded populations with a fixed bundle catalog

**Decision problem.** Fix $d\ge1$ good types and a finite nonempty list of
distinct permitted bundle counts $b_0,\ldots,b_{k-1}\in\mathbb N^d$,
where $\mathbb N$ includes zero. The all-zero bundle is permitted exactly
when listed. A finite conjunction of integer linear rules restricts the
population size $n$ and stock vector $s$. Decide whether **every**
$n\ge1$ and $s\in\mathbb N^d$ satisfying those rules, with **every**
profile of $n$ nonnegative real additive valuations, admits a complete
EFX allocation using the catalog. EFX tests the removal of every good,
including goods worth zero to the observer.

The construction below gives an equivalent sentence of quantified
linear integer arithmetic. Its number of variables is independent of
the population and stocks. The catalog bounds the size of an individual
bundle. This result leaves the unrestricted bundle case open.

## From real valuations to integer counts

For owner slot $j$, comparison bundle $h$ and each type $r$ present
in $b_h$, draw the hyperplane with normal

$$
a=b_j-b_h+e_r.
$$

The deletion condition on a valuation $v$ is $v\cdot a\ge0$.
In the strictly positive orthant a vector with entries all of one
weak sign has a known sign, including the identically zero case.
Only mixed-sign normals need cuts. Divide them by the gcd and orient
the first nonzero entry positively for **indexing hyperplanes only**.
The edge tests use the actual deletion comparisons.

Starting with the whole positive orthant, split each current region
into the two open sides of the next cut. Each branch asks for $v>0$
satisfying all its strict homogeneous inequalities. The cone solver
supplies an integer interior point or an obstruction, both checked
before the branch is accepted or discarded. With no cuts the all-ones
row suffices. Every surviving cell has one representative $v_t$. All
rows in that cell allow precisely the same slots for every possible
support of the catalog.

The use of open cells is exact. Given a nonnegative row $v$, perturb
it to $v+(\epsilon,\epsilon^2,\ldots,\epsilon^d)$. For sufficiently
small positive $\epsilon$, every nonzero comparison keeps its strict
sign, and each cut tied at $v$ takes the sign of its first nonzero
coefficient. This is a finite list of polynomials, so a simultaneous
choice exists. Every weak inequality true at the perturbed row remains
true at $v$. Consequently an allocation serving the representatives
of the perturbed rows also serves the original rows. In the converse
direction the representatives themselves are legal valuation rows.
It therefore suffices to quantify over nonnegative integer counts
$c_t$ of the cells, with $n=\sum_t c_t$.

## From variable numbers of agents to a fixed formula

Introduce integer multiplicities $y_j$ for the bundle rows. The
universal block quantifies all $c_t$ and all stock coordinates $s_r$.
Let $D(c,s)$ require nonnegativity, $n\ge1$ and the supplied rules.
The existential block quantifies all $y_j$. The matrix is

$$
D(c,s)\ \Longrightarrow\
\left(\sum_j y_j=n\right)\ \land\
\left(\sum_j y_j b_j=s\right)\ \land\
\bigvee_{\varnothing\ne J\subseteq\{0,\ldots,k-1\}} B_J(c,y).
$$

In branch $B_J$ require $y_j\ge1$ for $j\in J$ and $y_j=0$ otherwise.
For this support a cell $t$ allows slot type $j$ if its representative
passes every deletion from every $b_h$ with $h\in J$. Unused bundles
impose no comparisons. For each nonempty $U\subseteq J$ let $N_J(U)$
be the cells allowing at least one slot type in $U$. Impose

$$
\sum_{j\in U} y_j \ \le\ \sum_{t\in N_J(U)} c_t.
$$

To prove sufficiency, expand each bundle type into $y_j$ identical
slots and each cell into $c_t$ agents. A subset of the slots touches
some set $U$ of types. Its neighbor set is exactly that of **all**
slots of those types, while its cardinality is no larger. The displayed
inequality therefore gives the ordinary marriage condition for every
subset. A matching covering the slots covers all agents by the first
balance equation. The second ensures exact stock use. Every matched
edge enforces all EFX comparisons. Necessity follows by taking all
slots of each subset $U$ in any feasible allocation. This proves the
equivalence, including boundary profiles by the perturbation argument.

Several reductions shorten the formula.

* If all cells are neighbors, the inequality follows from balance
  and nonnegativity. Among subsets with the same neighbors it suffices
  to keep their union. An active type with no neighbors rules out its
  support.
* Substitute the balance equations into each input rule to obtain
  a comparison on $\sum_j q_j y_j$. On a proposed support write
  $y_j=1+z_j$ for $j\in J$. After subtracting the constant term, a
  nonnegative sum cannot be bounded above by a negative number, and
  the reverse holds for nonpositive sums. An equality also requires
  divisibility by the gcd of any nonzero coefficients. Failing any
  of these necessary tests discards the support.

## Running the transfer

Make the modules `population`, `policy`, `efx`, `cones` and `arithmetic`
available on the Python import path. A rule has three fields
`[coefficients, operator, rhs]`. The coefficients are integers in
order $n,s_0,\ldots,s_{d-1}$, the operator is `<=`, `=` or `>=` and
the right side is an integer.

```python
import arithmetic
import population

p = {
    "kind": "efx_population",
    "catalog": [[1, 0], [1, 1], [0, 1], [2, 0]],
    "rules": [[[1, -1, 0], "=", 0], [[0, 0, 1], "=", 1]],
}
game = population.compile_game(p)
sentence = game["sentence"]
result = arithmetic.solve(sentence)
assert result["answer"] and arithmetic.verify(sentence, result)
rows = population.recover(p, game, [[1, 3], [1, 4], [1, 5]], [3, 1])
assert [sum(column) for column in zip(*rows)] == [3, 1]

smaller = dict(p, catalog=p["catalog"][:-1])
game = population.compile_game(smaller)
sentence = game["sentence"]
result = arithmetic.solve(sentence)
assert not result["answer"] and arithmetic.verify(sentence, result)
bad = population.refutation(game)
assert sum(bad["counts"]) == bad["n"]
```

Here $s=(n,1)$ for arbitrarily large $n$. Write the types as $X,Y$.
For one agent use $XY$. For at least two agents, if anyone values $Y$
at least as highly as $X$, give that agent $Y$, give another agent
$XX$, and give every remaining agent $X$. After a deletion the only
nonempty comparison is $X$. Otherwise give one agent $XY$ and all
others $X$. Those singleton holders can each cover either deletion
from $XY$. This directly confirms the affirmative answer. Removing
$XX$ forces $X,XY$ at $n=2$. If both agents value $X,Y$ at $1,2$,
the singleton holder envies the remaining $Y$ after deleting $X$.
The smaller catalog therefore fails.

## Interface and verification scope

* `shape(p)` validates the input and returns $(k,d)$.
* `compile_game(p, limit=100000)` returns `sentence`, the representative
  `points`, the normalized `cuts`, and `supports` counting retained
  branches. Invalid inputs raise `ValueError`. Compilation charges
  for dimensions, support enumeration, cone queries, comparisons
  and subset processing. Each cone call also receives the limit.
  Exhaustion raises `policy.Exhausted` and yields no conclusion.
  The limit does not cap subsequent arithmetic elimination.
* `arithmetic.verify` checks the arithmetic result for the generated
  sentence. To bind that check to a problem, regenerate the game
  from the problem and use its sentence. Use the same game for
  extraction. The compiler and the reduction proof connect the
  arithmetic result to EFX.
* `recover(p, game, values, supply)` takes nonnegative integer rows
  in agent order and the stock vector. Rational rows can first be
  scaled independently to integers. It classifies rows by the
  symbolic perturbation, appends stocks to the cell counts, and
  plays `arithmetic.move` for each existential multiplicity. It
  matches actual agents to the resulting slots and returns bundle
  rows in agent order after checking stock totals and the original
  deletion inequalities. Zero-stock coordinates are removed for the
  standalone checker only after confirming zero allocation there.
* `refutation(game)` plays the universal variables of a false
  sentence with `arithmetic.move`. The returned `points` and `counts`
  specify a profile of `n` agents at stocks `supply` without expanding
  that profile. The function fixes this particular history by
  equalities and checks an arithmetic certificate that no existential
  response satisfies the formula.

The method trades unbounded populations for dependence on the catalog.
There are at most $2^H$ open sign patterns for $H$ distinct cuts.
Before pruning, enumeration of pairs $U\subseteq J$ takes at most
$3^k$ cases, with additional work per case. Arithmetic elimination
can be expensive even for a moderately sized formula.
