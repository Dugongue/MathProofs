# Zero-error integer programming in expected single-exponential time

The Gaussian-fiber algorithm of [Brayden Letwin, Victor Reis and Thomas Rothvoss, *Integer Programming in Single-Exponential Time*, version 1](https://hexagonmath.org/2612.01564v1) gives more than a bounded-error search procedure. Its negative answers can be made unconditionally sound. The key is to preserve the distinction between an **exhausted branch** and an **interrupted computation**.

**Theorem.** Assume the successful-run analysis of the Gaussian-fiber algorithm in the cited preprint. Let $K\subseteq R B_2^n$ be compact and convex, with known integer $R\ge1$ and a strong separation oracle, and let $B$ be a nonsingular rational $n\times n$ matrix. There is a Las Vegas algorithm that returns a member of $K\cap B\mathbb Z^n$ or certifies emptiness, in expected

$$
2^{O(n)}\operatorname{poly}\bigl(\operatorname{enc}(B),\log(2R)\bigr)
$$

bit operations and oracle calls in the model of that paper. Empty and lower-dimensional inputs are allowed. In particular, rational integer linear feasibility and optimization, including infeasibility and unboundedness, have zero-error algorithms of expected time $2^{O(n)}\operatorname{poly}(L)$ for binary input length $L$.

Every returned answer is correct. Independent repetition is used to obtain termination, which occurs almost surely. This is a consequence of the structure of the first algorithm in the preprint. A bounded-error feasibility statement treated as a black box would not by itself justify the conclusion.

## Two ways to finish a trial

Use two bounded computations in each trial.

1. **Positive search.** Use the preprint's Theorem 1.1 with error $1/4$. Return a point only after verifying its lattice coordinates and testing membership with the original oracle. Ignore negative answers in this computation.
2. **Negative search.** Run the decision recursion in §2.5 of the preprint at the original root. Permit it to return an emptiness conclusion only by the rules below. A putative positive answer, including either covering exit, may simply terminate this computation without a conclusion.

In either computation a cap on work, number of candidates, bit lengths, or any other resource causes an inconclusive exit. The same applies to ill-formed intermediate data, unmet arithmetic preconditions and subroutine failures. If neither computation concludes, restart independently.

We prove soundness of the second computation for **every** sequence of random choices. We then use the preprint's good-event analysis solely to bound its cost and success probability on empty lattice intersections.

## Rules for negative answers

Transform the lattice to $\mathbb Z^n$ and enlarge the known outer radius appropriately, as in §2.1. Keep the exact rational affine space $A$ of each node and its actual section $C$ of the transformed input. All affine changes of coordinates and layer equations used to describe the section must be exact. The geometric auxiliary state can be ignored when checking emptiness.

* Test consistency of $A\cap\mathbb Z^n$ by integer normal forms and intersection of $A$ with the outer ball by rational squared distance. Either failed test proves the node empty of integer points. In dimension zero check the sole candidate directly.
* Apply the deterministic section procedure of §5.1, Lemma 5.1. It can certify emptiness, give a relative inner ball, or give a proper affine hyperplane containing every integer solution in the section. In the last case require a negative conclusion on the exact restriction to that hyperplane. This step uses deterministic ellipsoid rounding, rational arithmetic and LLL. In particular the layer bound in that lemma puts the entire range of the integer linear form within distance strictly less than $1/2$ of a specified rational scalar, independent of any moment estimates. A small-volume ellipsoid by itself is never used as evidence of emptiness.
* Revealing coordinates and changing the metric impose no new constraints on $C$. Such steps may suggest the next operation, but they confer no right to delete any candidate.
* For a branch after obtaining an inner ball, take the proposed rational affine map $P:A\to\mathbb R^r$ including the coordinate changes used for enumeration. Check $1\le r\le\dim A$ and full row rank on the direction space. Recompute $P(A\cap\mathbb Z^n)=b+\Delta$ exactly by integer normal forms after clearing denominators. This is a full-rank affine lattice because the original affine lattice spans $A$ and the map is rational. Require the complete enumeration below. For **each** listed value $u$, require a negative conclusion on $C\cap\{P=u\}$.

Randomized subspace searches, approximate covariance matrices and approximate derivative signs can influence the choice of $P$. A poor map may take far too long to enumerate. Correctness uses only its actual rational entries and the rank test. We need no probabilistic guarantee for the choice of map when proving soundness.

## Complete enumeration under arbitrary rational coordinates

We spell out a deterministic implementation of the coverage requirement in §5.5. Put $D=P(C)$. Work in rational coordinates on $A$ in which an inner ball of center $x_0$ and radius $\rho>0$ is known in $C$, and $C$ lies in a known ball of radius $R_0$. These data come from the section procedure, with the standard adjustment of radii for a rational basis change.

### Testing a closed grid cube

For a closed unit grid cube $Q\subset\mathbb R^r$, put $\eta=1/(2r)$. Choose a rational $H\ge1$ bounding the operator norm of the linear part of $P$ from Euclidean to sup norm, for instance by absolute row sums. Use

$$
\lambda=\min\{1,\eta/(2R_0 H)\},\qquad
C_Q=C\cap P^{-1}(Q+[-\eta,\eta]^r).
$$

If $Q$ meets $D$, choose $z\in C$ with $Pz\in Q$. For every $y$ in the known inner ball the point $(1-\lambda)z+\lambda y$ lies in $C_Q$ by convexity and $\|Py-Pz\|_\infty\le2R_0H$. Thus $C_Q$ contains a ball of radius $\lambda\rho$, even if the only contact with $Q$ is at a vertex.

Apply deterministic ellipsoid feasibility with this inner-radius threshold, the outer ball and exact separation for $C_Q$. Keep the cube if a point in $C_Q$ is found and discard it if the method proves there is no ball of the stated radius. This standard alternative follows, for example, by [GLS rounding as stated in Dadush's thesis, Theorem 2.5.10](https://ir.cwi.nl/pub/25614/Thesis_DDadush.pdf), using a volume threshold strictly smaller than the volume of an inscribed cube of that ball. The oracle for $C_Q$ combines the section oracle and rational inequalities. As in §5.1, the volume stopping rule also works on empty or lower-dimensional inputs.

Every cube touching $D$ is kept. Every kept cube lies at distance at most $\sqrt r\,\eta\le1$ from $D$ in the sense of minimum set distance. This is the tolerance used in the preprint's counting argument. The test is polynomial in the encoding lengths including the logarithms of the radius bounds. It requires no exact membership oracle for the projection.

### Traversal and lattice lists

Start at a cube containing $P x_0$ and test all face neighbors of each kept cube, recording visited cubes. Finish only when the queue is exhausted. Every closed cube meeting $D$ is reached. Indeed follow a segment in $D$ from $P x_0$ to a contact point. At simultaneous crossings change the affected coordinates one at a time, since every intermediate closed cube contains the crossing point. The same observation handles the starting and ending faces. Only finitely many cubes can be kept since $D$ is bounded.

Enumerate the points of $b+\Delta$ in the closed circumball of each kept cube, deduplicating the union. To recall why this step is deterministic, use [Micciancio–Voulgaris Euclidean closest vector](https://doi.org/10.1137/100811970) to find a closest point to the center and to find a shortest representative of every coset of $2\Delta$ in $\Delta$. Clear rational denominators and use exact squared distances. If the closest point lies outside the ball the list is empty. Otherwise traverse from it with both signs of these representatives as steps, retaining only points in the ball.

For connectivity, let $x,y$ be distinct points of the affine lattice in the ball, and let $v$ be the representative of $x-y$ modulo $2\Delta$. Both $(x+y\pm v)/2$ belong to the affine lattice. By the parallelogram identity the average of their squared distances to the center is at most the corresponding average for $x,y$, since $\|v\|\le\|x-y\|$. At least one is in the ball. Unless $v=\pm(x-y)$, each midpoint candidate is strictly closer to both endpoints than their mutual distance, by the triangle inequality and its equality case. Induction on distances in this finite set proves connectivity. This includes the zero coset, where the ordinary midpoint suffices.

The resulting list contains $(b+\Delta)\cap D$. Its extra entries cause no unsound pruning because each is also checked recursively. A cap interrupting either traversal voids the negative search. In particular an incomplete prefix of a list can never be used to conclude emptiness.

## Soundness and running time

Induction on a completed negative derivation now proves emptiness of its root lattice intersection. The deterministic leaves are sound. A restriction preserves every possible solution. Each solution at a branching node would appear in a listed child. Auxiliary changes preserve the entire section. These facts suffice even on runs where every statistical estimate is wrong.

For the time bound we use the following specific parts of the successful-run analysis of Letwin, Reis and Rothvoss.

* Sections 2.7–2.8 bound the number of nonempty real sections and the maximum translated lattice occupancy of each branching image by $2^{O(n)}\operatorname{poly}(L)$, with $L$ here denoting the oracle input length. An extra branch value outside the image gives an empty section. It can undergo at most $n$ single-layer restrictions before rejection and cannot reach a new branch.
* Sections 5.2–5.6 give polynomial bit bounds, rational coordinate changes and the enumeration estimate. In particular, under successful covariance estimates, the cube count is at most $C_1^r$ and the count per circumball is at most $C_2^r$ times the maximum translated occupancy, for absolute constants $C_1,C_2$. The cube proof uses only that every kept cube is within distance one of the image. The test above satisfies both this upper bound and the required inclusion. Testing the face neighbors adds a factor at most $2r+1$. For the ball traversal one can precompute all $2^r$ steps by deterministic closest-vector calls. Recomputing rational lattice images and all the rank checks takes polynomial overhead per node.
* Section 5.7 assigns error budgets to all randomized calls, with successful-run work caps. For the negative computation use this allocation for one decision at the original input, counting the additional deterministic work above in the caps. As in that section, conditional on no earlier error, the next randomized call meets its hypotheses. A union bound gives probability at least $3/4$ of no error. No certification of this event is needed.

On an infeasible input this event rules out the covering exits by the correctness proof in §2.6. Consequently the recursion finishes a negative derivation within the caps. On a feasible input the positive computation instead succeeds with probability at least $3/4$. Each trial therefore finishes correctly with probability at least $3/4$, with no chance of an incorrect answer. Independent trials have expected count at most $4/3$. This proves the stated expected bound.

For rational integer programs use the bounding box of §5.8 after clearing denominators. To recall the argument, split variables into positive and negative parts. The nonnegative lifted polyhedron is pointed. Cramer's rule bounds its vertices and integral ray generators in absolute value by $D=(2n)!\,H^{2n}$ for maximum absolute input entry $H\ge1$ including right-hand sides. In a decomposition of an integral feasible lift as a convex combination of vertices plus at most $2n$ ray terms, subtract the integer parts of the ray coefficients times their generators. This preserves feasibility and integrality and yields original coordinates of magnitude at most $(2n+1)D$. For a bounded maximization objective the operation cannot decrease its value. Having established integer feasibility, test for an improving recession direction by rational linear programming. Such a direction can be scaled to an integral ray and implies unboundedness. Otherwise optimize the integral scaled objective in the box by polynomially many binary-search decisions with the zero-error algorithm. This completes the proof.

The result concerns expected time. It gives neither a deterministic running-time bound for the search nor a polynomial-size certificate claim when the dimension varies.
