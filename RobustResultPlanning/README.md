# Purchasing checked results under distributional uncertainty

A [shared-result portfolio](../SharedResultPlanning/README.md) groups several facts about a solver output into one categorical observation with a single purchase price. The final answer must be acceptable at **every** assignment of categories and every path must obey the hard budget. Here the distribution of categories used to optimize expected spending is itself uncertain.

Suppose the acceptable answer is $A\land B$, the bits each cost ten, and the cap is twenty. The planning distribution puts unknown weights on $(0,1)$ and $(1,0)$. Either deterministic order has worst expected cost twenty. Randomizing the first purchase uniformly reduces the worst expectation to fifteen. Correctness still holds at $(0,0)$ and $(1,1)$. If the mass on $(0,1)$ lies in $[l,h]$, the exact minimax mean is
$$
10+10\min(h,1-l,1/2).
$$
Indeed the cheaper deterministic order under a known mass $p$ costs $10+10\min(p,1-p)$. Its maximum over the interval is the displayed bound. Outside the interval-crossing case one deterministic order attains this, and if the interval contains one half use the fair mixture.

## General solution

Specify $d$ product distributions on the categories. Their mixing vector $w$ ranges over a nonempty polytope in the probability simplex given by rational linear inequalities. These may bound the expectations of statistics under the mixture by using the corresponding component expectations as coefficients. A private random choice of policy is made independently of the assignment. The adversary knows its distribution but cannot see the realized choice before fixing $w$.

**Result.** The minimax expected expenditure among universally correct policies respecting the hard cap is rational and computable, or the cap is infeasible. A certificate consists of one admissible mixing vector giving a lower bound and a finite randomization of feasible decision diagrams attaining the upper bound. At most $d+1$ plans suffice for some optimum.

No measurement needs to be repeated. Thus there are finitely many feasible deterministic policies. Each has a cost vector $c$ giving its expected expenditure in each of the $d$ components. At an internal node, add the purchase price to the component-weighted average of child costs. The original component probabilities for unobserved items still apply by conditional independence. The total expected cost is $w\cdot c$.

Enumerate vertices of the ambiguity polytope by intersecting the normalization equation with $d-1$ independent active inequalities, including nonnegativity, retaining feasible intersections. This includes every vertex even in a lower-dimensional polytope, since deficient active rank would permit a short line segment through the point. A linear functional on this compact polytope takes its maximum at a vertex. This gives a finite matrix game with policies as rows and vertices as columns. Negate costs to use a row maximizer.

Start with any feasible policy from the [exact expected-cost planner](../SharedResultPlanning/README.md). Solve the restricted matrix game. The adversary's distribution on vertices has a feasible barycenter $w$. Against that mixture the exact best response is obtained by the same single-prior planner, including at zero weights because every branch remains mandatory. Add that policy if it improves the restricted value. A strict improvement cannot repeat an existing row. If no improvement exists, $w$ gives the matching lower bound against every policy, and the restricted observer mixture gives the upper bound at every vertex. This proves termination and optimality. Infeasibility at the initial planning step means no universally valid policy exists under the cap, independently of weights.

An optimal mixture gives a point of the convex hull of the cost vectors in $\mathbb R^d$. Any representation with more than $d+1$ positive coefficients has an affine dependence. Change the coefficients along the dependence until one is zero, preserving both total mass and the expected cost vector. Iteration proves the support assertion. The implementation need not perform this final compression.

## Verification

The [program](Source.md) recomputes the single-prior optimum only at the proposed adverse weights for the lower bound. For the upper bound it traverses the supplied policies, checks all final answers on their remaining Boolean cofactors, verifies every price cap, recomputes component costs and checks the worst vertex. It does not need the restricted-game history. Test cases include 66 uncertainty intervals and an example permitting a quarter of the distribution on $(1,1)$, whose optimal robust mean is $65/4$.

The registered decision is about a planning contract and does not purchase its underlying results. A user who subsequently executes a sampled policy uses the ordinary shared-result rules to select the category of each acquired result. All probability assumptions affect the cost calculation alone.
