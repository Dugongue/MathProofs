# From isolated failures to a uniform conclusion

Can an exceptional-set theorem actually prove a pointwise claim? A failure at one index would have to force more failures than the theorem permits. Here is an exact test in a restricted model, including an obstruction when it fails.

## 1. Precise alternative for local rules

Fix an integer base $b\ge2$ and rational $\rho\ge1$. Nodes are positive integers, with digit children $bt+d$ for $0\le d<b$. The same argument works on any rooted forest with disjoint, distinct children. Bad nodes have one of finitely many states. At a bad node in state $i$, one of the listed actions must occur. An action is a multiset of states of its bad children, of size at most $b$. It is enough for the forward argument that the listed children are present. Good nodes have no obligations. An empty list of actions disallows that state. An available empty action permits a leaf.

**Theorem.** Exactly one of these possibilities holds.

1. There are positive rational weights $w_i$ with $\sum_j a_j w_j>\rho w_i$ for every action $a$ at every state $i$. In particular no nonempty bad forest following these rules can have $O(\rho^k)$ nodes at depth $k$.
2. There is a nonempty rooted example following the rules with $O(\rho^k)$ bad nodes at depth $k$. It can start in some state, with no fixed root prescribed.

The negative direction concerns freely chosen states and children under the specified local rules. Arithmetic restrictions on where a state may occur, constraints across different parents or requirements on the root can invalidate a negative example for the original problem.

**Proof.** In the first case the finite minimum ratio is strictly larger than $\rho$ whenever actions exist. Total weight therefore increases geometrically from any nonempty level. Weights are bounded above. If there are no actions, no root can be bad.

Otherwise apply the rational elimination of Section 2 to the strict homogeneous inequalities $\rho w_i-a\cdot w<0$ and $-w_i<0$. The contradiction multipliers on actions are nonnegative $y_{ia}$. They cannot all be zero, since positive weights satisfy the positivity rows alone. Put $s_i=\sum_a y_{ia}$. Cancellation of the coefficient of $w_j$ gives
$$
\sum_{i,a} y_{ia} a_j \le \rho s_j.
$$
Thus all used actions have children inside the support of $s$. If a used action is empty, a single bad root suffices. For $\rho=1$, with no such action, summing the inequalities forces every used action to have one child. Following any used action in each state gives a path.

For $\rho>1$ start at one state in the support. At level $k$ let the numbers of nodes be $N_i\le c_k s_i$. Split the $N_i$ parents among the used actions by rounding $N_i y_{ia}/s_i$ down and distributing the remaining units among the largest fractional parts. This costs at most one per used action. The next count in coordinate $j$ is at most $\rho c_k s_j+bA$, where $A$ is the total number of used actions. Outside the support the count stays zero. We may take $c_{k+1}=\rho c_k+bA/\min_{s_j>0}s_j$. Hence $c_k=O(\rho^k)$. Assign the required children to distinct digits and leave all other nodes good. This proves the alternative, including equality at the growth threshold.

The code accepts a list of child state indices with repetitions for each action. It uses one strict row per action followed by the positivity rows. The alternative is complete for an **upper bound** $O(\rho^k)$. A smaller bound such as $o(\rho^k)$ needs separate analysis on the boundary.

## 2. Producing a certificate

An affine cover asks whether given upper inequalities imply at least one lower inequality on the same vector. Negate all goals and append them to the premises. A feasible point defeats the implication, whereas a contradiction certificate proves it. Premises alone receive a separate certificate when present. A dual certificate there warns of vacuity. The priced procedure below rejects inconsistent premises.

The implementation uses Fourier–Motzkin elimination with rational coefficients. To eliminate a coordinate, keep rows with zero coefficient and add every positively scaled upper and lower pair cancelling that coordinate. A combined row is strict if either parent was strict. Store the accumulated nonnegative row multipliers. For parallel normals with the same orientation keep the tighter normalized right side, preferring strictness on a tie. An impossible constant inequality terminates the search. Otherwise reconstruct in reverse, choosing an interior rational point between finite bounds, the common endpoint when forced, or a point beyond a one-sided bound. The paired rows guarantee legality including strict endpoints. Free coordinates can be set to zero. This proves completeness over the reals as well.

A checker needs only a point satisfying every row or nonnegative multipliers cancelling every coordinate with negative total right side, or zero right side and positive weight on a strict row. It does not search. The proof can grow rapidly with dimension. No efficient general complexity bound is claimed for this elimination order.

**Learning a cheapest repair.** Supply optional groups of extra rows with positive integer prices. Starting from the cheapest Boolean selection allowed by the current constraints, test consistency, then implication. Inconsistency excludes all supersets. A violating point forces every successful repair to buy at least one group false at that point. Each cut excludes the current selection and preserves all valid repairs. The finite graph optimizer gives a global minimum over the remaining selections. This proves termination and optimality or impossibility. The verifier rebuilds every cut from its witness, replays the graph tables, and checks the selected premises and conclusion. A price measures the user-specified objective. It makes no prediction of how difficult a hypothesis will be to prove.

**Generating actions.** Each state can specify a rational polyhedron valid at a bad parent, one child state per digit and one success test per child. The compiler checks all $2^b$ truth patterns, storing either a point or contradiction for each. A failed test is classified as a bad child. This must be the same predicate as the parent predicate, with the same exceptional-set bound. Failure of a sufficient test by itself does not prove failure of the original conjecture.

## 3. Complementary tensor certificates

The [sparse compiler](Tensor.md) yields two integral tensor instances from any row system, without solving it. Exactly one attains its flattening bound. For $Ax\le b$ with a subset of strict rows, append a homogenizing coordinate $d$ and use rows $(A_i,-b_i)$, plus $-d<0$. Clear each row by its own positive denominator, writing the resulting integer matrix as $H$ and the vector of strict flags as $s$.

* The point instance imposes $Hv\le-s$ on integral $v$. Dividing by its last coordinate gives a feasible point. Clearing denominators in a rational point gives a solution.
* The dual instance imposes $H^Ty=0$, $y\ge0$, $s^Ty\ge1$ on integral $y$. Multipliers on the original rows divided by their clearing factors, with the additional multiplier equal to the negative combined right side, give such a solution after common scaling. Conversely rescale the first multipliers and drop the last row to recover a contradiction in the original coordinates.

The two systems exclude each other by multiplying the inequalities. Completeness follows from the elimination argument. Replace each nonnegative integral slack by a sum of four squares using [Lagrange's theorem](https://dms.umontreal.ca/~mlalin/Lagrange.pdf#page=1). This gives quadratic systems suitable for integral rank. The implementation tries Euclidean descent on prospective two-square remainders, verifies each identity exactly and falls back to finite enumeration. Search can be expensive for large coefficients. The decoder verifies the tensor equality before rechecking the extracted point or contradiction against the original rows. For an affine cover the short **dual** tensor proves the implication. For a branching test the short **point** tensor proves expansion.

## 4. Application to the remaining Goldbach question

Use the index $t=n/2$. Suppose a particular bad predicate has $O(X^{0.614})$ exceptional indices in every dyadic shell of scale $X$. The previous signed correlation argument gives this type of input under GRH for one choice of weights, subject to that argument's analytic estimates. One may take the union of the two large-correlation events with a fixed logarithmic threshold exponent greater than two. Alternatively, take actual failures if the hypotheses imply the same upper bound for them. Keep the predicate fixed throughout.

A base-eight tree rooted at a fixed $t$ occupies a bounded number of dyadic shells at each depth. Since $8^{0.614}<18/5$, its bad levels would have size $O((18/5)^k)$. For illustration, two types where type zero forces two type-one children and type one forces seven type-zero children would suffice. Their two-level growth is 14, exceeding $(18/5)^2$. This succeeds even though two children alone would be insufficient. Allowing a single empty action lets an isolated failure survive.

**The local forcing rule is hypothetical.** There is no proof here that a Goldbach failure has even one bad digit child. The earlier common substitute example also cautions against inferring nearby failures from ordinary distribution estimates. A proof restricted to sufficiently large indices still needs coverage of the initial segment. The engine prices and checks specified transfer laws and their consequences. It cannot promote the example to an arithmetic law.
