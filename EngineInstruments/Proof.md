# A finite certificate for a continuous minimax game

Let the matrix size be $n$, the price budget $B$, and the normalizations of the tests $D_j$. Write $\Delta=\prod_j D_j$, with empty product one. The adversary commits to its parameter and initial state without seeing the observer's private randomness.

## Tree effects

A deterministic tree with remaining budget $b$ has expected loss
$$\operatorname{tr}(E(t)\rho)/\Delta(t)^b$$
for a symmetric polynomial matrix $E$. At terminal loss $L$, use $E=\Delta^b L$. At test $j$ of price $c$, with child effects $E_r$ at budget $b-c$, use
$$E=\Delta^{c-1}\Big(\prod_{i\ne j}D_i\Big)
       \sum_r\sum_{(w,K)\in r} wK^*E_rK.$$
This follows by applying the update rule before conditioning. The probability factor cancels the conditional normalization. Zero-probability outcomes contribute zero. Positive test prices make the recursion finite and leave only finitely many deterministic trees.

All private random choices can be sampled in advance, giving a mixture of these trees. Its effect is their weighted sum. For a fixed parameter, the worst initial state can be taken to be a unit vector projector because a positive trace-one matrix is a convex combination of such projectors by spectral decomposition.

Let $h$ bound the degrees of the terminal losses and $g$ bound $\deg w+2\deg K$ over all nonzero terms, taking zero as a default bound. Every root numerator has degree at most $d=h+B(\deg\Delta+g)$ by induction. Thus the space of all root effects has dimension at most $N=(d+1)n(n+1)/2$. Every finite payoff matrix obtained by evaluating tree columns against parameter-state rows has rank at most $N$.

## Two response computations

**Upper bound.** To test a mixture against a rational bound $u$, check
$$u\Delta^B I-E\succeq0$$
throughout the interval. As in [the determinant test](../EngineMoments/Proof.md), it suffices to check the signs of the coefficients of $\det(I+z(u\Delta^B I-E))$ in $z$. The [univariate decomposition](../EngineMarkov/README.md) includes rational samples from every open component. A strict violation persists on a relative neighborhood by polynomial continuity. Thus a rational witness exists whenever the bound fails.

At a witness, a negative diagonal entry already gives a coordinate vector. With a positive pivot, complete the square and lift a negative direction of its Schur complement by minimizing over the pivot coordinate. If all diagonal entries are zero, a nonzero off-diagonal entry gives a negative direction using two coordinates of opposite or equal signs. This yields a rational vector whose normalized projector violates the proposed bound. The same sign procedure checks polynomial weight nonnegativity. To check strict normalization positivity the code includes isolated roots as well.

**Lower bound.** Against a finite prior, store for each parameter-state pair an unnormalized current matrix including the prior probability and transcript probability. The loss of stopping is the sum of traces with each terminal loss. For any affordable test form all updated tuples by its linear maps, solve each child at the reduced budget, then sum child values. Taking the minimum over stopping and tests gives the exact least Bayes loss by induction. Randomization cannot improve it, being a mixture of deterministic choices. Consequently any certified prior gives a genuine lower bound on the minimax value.

## Finite game and enlargement

Begin with one tree and one adversarial pair. For their current finite loss matrix $A$, solve for rational probabilities $x$ on columns and $y$ on rows, and value $v$, with
$$Ax\le v\mathbf1,\qquad y^*A\ge v\mathbf1^*.$$
These inequalities themselves certify the restricted value.

First find a best tree against $y$. If it scores below $v$, append it and restart. Otherwise $v$ is a lower bound against all trees. Test the mixture $x$ against $v+\varepsilon$. If it violates the bound, append the rational adversarial witness and restart. Otherwise return the prior and mixture. A further check at $v$ and, when useful, at the requested target can sharpen the upper bound.

Every added tree is new by the restricted game inequalities. Every new adversarial row differs in expected payoff from **each** earlier row by more than $\varepsilon$ under the current mixture. Thus their vectors of payoffs, indexed by the full finite tree family, differ in maximum norm by more than $\varepsilon$. All entries are bounded in absolute value by the largest absolute terminal operator norm on the compact parameter interval, since the maps conserve total probability. A bounded box in finite dimension contains finitely many pairwise $\varepsilon$-separated vectors. Hence the algorithm terminates. This argument uses no lower bound on the gap at which trees are added.

## Exact finite optimization

Add one common constant $s$ to all entries to form a strictly positive matrix $C$. Maximize $\sum_j z_j$ subject to $Cz\le\mathbf1$, $z\ge0$. The initial slack basis is feasible and the optimum is finite and positive. With the usual equality form including slacks, pivot on the lowest-index improving nonbasic variable, using the minimum ratio test and breaking ties by the lowest index of a leaving basic variable.

For completeness, suppose a basis repeats. All pivots on the cycle must have zero step because every positive step improves the objective. Thus the same feasible point persists and every variable changing basis status has value zero. Let $q$ be the largest index changing status. At a pivot where $q$ leaves, let $d$ be the improving direction with unit entering coordinate. Then $d_q<0$. Express its strictly positive objective derivative using the reduced costs at a basis where $q$ is about to enter. The coefficient of $q$ is positive, and all lower indexed coefficients are nonpositive by the entering rule. Higher coordinates contribute zero because they either remain basic or never move. Therefore some lower index has negative reduced cost and negative direction coordinate. It must be basic at the leaving pivot and nonbasic at the other basis, hence has value zero. It would have been preferred to $q$ by the ratio tie rule, a contradiction.

When no improving coefficient remains, the objective row gives nonnegative slack multipliers $w$ with $w^*C\ge\mathbf1^*$ and $\sum_i w_i=\sum_j z_j=Z$. Indeed adding the slack multipliers times the original constraint rows to the original objective row gives this final row, whose variable coefficients are nonnegative. Normalize both vectors by $Z$ and use $v=1/Z-s$.

Since the basic policy columns are linearly independent, there are at most $\operatorname{rank}C\le N+1$ of them. Only nonbasic slacks can have positive multipliers, and their number equals the number of basic policy columns. Thus **each side of the returned certificate has support at most $N+1$**, even if the search visited many more rows and columns.

The verifier checks both probability distributions, validates every tree against its path budget, recomputes the prior's best response and verifies the mixture's uniform bound. These checks suffice independently of the finite-game algorithm. The number of possible policies and the cost of exact polynomial sign decomposition can both be large. The support bound concerns certificate length in numbers of trees and states, without bounding tree size or rational bit lengths.
