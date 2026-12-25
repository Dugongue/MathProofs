# One optimizer with no extra information in any finite list of prices

For a finite nonempty graph $`G`$, let $`a=\Theta(G)`$ be its ordinary Shannon capacity. Write $`K`$ for the space of all graph spectral points $`f`$ with $`f(G)=a`$, in the pointwise topology. By a price we mean $`f(H)`$ for a finite graph $`H`$. A real oracle supplies rational approximations to arbitrary specified precision. An oracle for an entire point supplies them uniformly in the graph as well.

**Theorem 1.** In every nonempty relatively open subset of $`K`$ there is a single $`f`$ such that

```math
f(H)\ \le_T\ a\qquad\text{for every fixed finite graph }H.
\tag{1}
```

The reducing procedure may depend on $`H`$. If $`K`$ has infinite affine dimension in logarithmic probabilistic refinements, then every such open set contains a Cantor set of points satisfying (1) whose **full** evaluation oracles are pairwise Turing incomparable.

Thus if $`a`$ is computable, one may arrange simultaneously that every individual price is a computable real. We give a fixed $`G`$ with $`a=12`$ and a proper optimizing face for which the Cantor conclusion holds. The same contrast applies to all finite lists versus a uniform sequence of such lists.

**Individual compression criterion.** For any set $`B`$ the following are equivalent.

1. $`B\le_T\Theta(G)`$.
2. At each $`f\in K`$, some finite tuple of prices computes $`B`$.
3. On some nonempty relatively open subset of $`K`$, each point has some finite tuple of prices computing $`B`$.

One may choose the graphs and the reduction differently at every point. One may even read the entire table of evaluations of expressions formed from a finite tuple by strong products, disjoint unions and edgeless constants. The implication from 1 uses just $`G`$. The reverse implication follows from (1), since the expression table is uniformly available from the tuple. In particular taking $`B`$ to be the halting set tests for halting degree, since ordinary capacity is lower semicomputable by finite codes. This criterion requires a whole open patch, so selecting one optimizer with a prescribed hard price is insufficient.

## Why finite selections require care

A graph spectral point is a normalized positive real evaluation on nonempty finite graphs, additive under disjoint union, multiplicative under strong product and monotone for maps preserving distinct nonadjacent pairs. By [Zuiddam's theorem](https://arxiv.org/abs/1807.00169), capacity is the minimum evaluation. These points form a compact metrizable space in the box of intervals $`[1,|V(H)|]`$. The defining identities and inequalities give enumerably many closed conditions. Adding $`f(G)=a`$ gives an effectively closed set relative to $`a`$.

We use [Vrana's probabilistic refinement, Theorems 1.1 and 1.2 and Proposition 3.3](https://arxiv.org/abs/1903.01857). In the logarithmic refinement coordinates $`x`$, spectral points form a convex compact set and the log price on $`H`$ has the form

```math
h_H(x)=\max_{p\in\mathcal P(V(H))} x(H,p).
\tag{2}
```

The coordinates for one graph form a continuous function on its probability simplex. The topology is that of uniform convergence on each simplex. Indeed the refinement axioms are closed convex conditions, the functions are uniformly bounded for each graph and equicontinuous by the common continuity estimate. Compactness follows by Arzelà–Ascoli and the product theorem. Taking maxima is continuous and the representation is bijective, proving the topology claim. Thus $`K`$ is convex in these coordinates, since it minimizes a convex function. We use the original evaluation coordinates for effective compactness, so no selection procedure for refinements is required.

Each log price separately has interval image on $`K`$. A nondegenerate interval admits a rational choice, and a singleton is computable relative to $`a`$. But after fixing a price in the interior of its range the exact level need not be convex. We will keep enough local freedom to fix all remaining prices successively.

## Local equations with room to move

The argument applies to a compact metrizable convex set $`K`$ of tuples of continuous functions on compact metric spaces, in the product of uniform topologies. Each observable is $`h(x)=\max_p x(H,p)`$ on one factor. An active functional at $`x`$ is a coordinate evaluation $`L`$ attaining that maximum. We use the same letter on differences of tuples. The active parameters form a compact set and vary upper semicontinuously, by joint continuity of evaluation.

Keep $`r`$ equations $`E(x)=q`$, with $`E`$ a list of observables, at a center $`x`$ admitting an affine patch $`x+Du\in K`$ for $`u`$ in a small closed ball about zero in $`\mathbb R^r`$. Use the maximum norm. Require a constant $`\kappa<1`$ such that

```math
\|I-MD\|_\infty\le\kappa
\tag{3}
```

for every matrix $`M`$ whose rows are arbitrary active functionals for the respective equations at $`x`$. Here the norm of a matrix is the induced operator norm. The case $`r=0`$ is allowed. Enlarging $`\kappa`$ slightly keeps (3) valid for all these row choices in a neighborhood of $`x`$, by compactness. In particular $`E(x+Du)`$ has a continuous local inverse onto a neighborhood of $`q`$ on the patch. To see this, the map $`u\mapsto u-E(x+Du)+q'`$ is a contraction on a sufficiently small closed ball, into itself for $`q'`$ near $`q`$. In each row the change of a maximum is bounded on the two sides by the changes under active functionals at the two endpoints, giving the contraction estimate.

Let $`y`$ be any sufficiently close point of $`K`$ with $`E(y)=q`$. There is a continuous path in that same level from $`y`$ to $`x`$ of the form

```math
z(t)=(1-t)y+t(x+Du(t)),\qquad 0<t\le1.
\tag{4}
```

For $`t>0`$ solve for $`u(t)`$ by the contraction

```math
u\longmapsto u-\frac{E((1-t)y+t(x+Du))-q}{t}.
```

Choose the patch ball small enough and $`y`$ close enough that all arguments stay in the neighborhood above, using a convex neighborhood in the ambient product space. The contraction factor is again at most $`\kappa`$. At zero the displacement is bounded by the largest uniform norm of $`x-y`$ on the factors in $`E`$, since $`E(y)=q`$. This can be made less than half the ball radius times $`1-\kappa`$. The solutions lie strictly inside the ball, with $`u(1)=0`$. They are locally Lipschitz for $`t>0`$, since the contractions depend locally Lipschitzly on $`t`$ uniformly on the ball and have a common contraction factor. The path extends at zero to $`y`$. Both the patch and paths can be confined within any specified neighborhood of $`x`$.

At $`0<t<1`$, the point $`z(t)`$ admits a relative neighborhood inside $`K`$ in all directions spanned by the columns of $`D`$ and $`x-y`$. Indeed one may vary both the interpolation parameter and the interior position on the patch. Condition (3) for the old columns still holds there.

## Adjoining another equation

Suppose a new observable $`h`$ varies arbitrarily near $`x`$ on the level $`E=q`$. Pick $`y`$ as above with $`h(y)\ne h(x)`$. On the path (4), there exists $`0<t<1`$ at which $`u`$ and $`h(z(\cdot))`$ are differentiable and the latter derivative $`c`$ is nonzero. This follows from absolute continuity on closed subintervals away from zero, one of which has a nonzero change. Write $`w=z'(t)`$. Every active row for the old equations annihilates $`w`$, and every active row for $`h`$ has value $`c`$ on $`w`$. Indeed along the path an active linear functional touches the corresponding differentiable maximum from below, so their derivatives agree.

At this new point use columns $`(D,\lambda w/c)`$ with $`\lambda>0`$ and multiply the new equation and its target by $`1/\lambda`$. The old rows satisfy (3) with a zero last entry in their error. The new row has last entry one in the scaled derivative matrix, with all earlier entries bounded by a fixed constant divided by $`\lambda`$. Thus a sufficiently large $`\lambda`$ gives (3) for the enlarged system. This scaling simply permits positive multiples of observables in $`E`$, with active rows scaled accordingly. All columns fit inside a small patch by the relative neighborhood property. By local inversion the new **unscaled** value can be chosen rational arbitrarily near its present value while preserving all the old equations exactly. The shifted center still has a patch and the strict estimate (3).

If instead $`h`$ is locally constant on the current level, no extra equation is needed. The local value is computable relative to $`a`$ provided all earlier unscaled equation values are. Choose a closed rational box in finitely many original graph coordinates, containing the center in its relative interior and small enough to be inside the region of constancy on the level. Its intersection with $`K`$ and the exact earlier equations is effectively closed relative to $`a`$ and nonempty. To approximate the common price, seek a rational open interval of the required width whose complement has empty intersection with this compact system in the indicated price coordinate. Emptiness is semidecidable by a finite subcover of the ambient box by the enumerated excluded open cylinders, with finite rational coverage decidable by subdivision. Taking logarithms or undoing them preserves computability. This choice of box is existential and finite.

Starting with no equations in any given open set, process the nonempty finite graphs in order. After each step restrict to a smaller relative open neighborhood of the chosen center with closure in the previous neighborhood and diameter tending to zero. Preserve the exact equations, and in the constant case ensure constancy on the closed neighborhood intersected with those equations. Each stage concerns only one more price and has a center ready for the next step. Compactness gives a limit satisfying all earlier closed requirements. Every price individually is computable from $`a`$, proving (1). The infinitely many choices of rational neighborhoods and values need not be uniformly accessible from $`a`$.

## Perfect branching and incomparable information

If $`K`$ has infinite affine dimension, at any finite stage choose $`y_0\in K`$ outside the affine span of the center and its patch. For sufficiently small $`\tau>0`$, the point $`(1-\tau)(x+Du)+\tau y_0`$ can be placed on the current level by varying $`u`$ in the interior of the patch. Use the same contraction, now dividing the equation error by $`1-\tau`$. The initial displacement tends to zero with $`\tau`$. The result differs from $`x`$ and supports the old patch directions, with (3) still valid. There are thus two possible centers with disjoint small closed neighborhoods. Branch after each step of the construction. This gives a Cantor set of points satisfying (1).

A further Cantor subset has pairwise incomparable oracles. Here are details to account for the choice of names for reals. Code a point by the binary table of strict rational lower comparisons of its prices. This is Borel and injective. Use the relation that some machine with the strict comparison table of $`f`$ produces approximations to $`g`$ at all coordinates and precisions. This is Borel by countable tests on finite computations and errors. Each vertical section is countable, so it is meager in the product by the Kuratowski–Ulam theorem. It contains all reductions using arbitrary approximation names, since the strict comparison table supplies approximations by bisection. Remove also its transpose. To avoid a countable union of closed nowhere dense sets on all distinct pairs, recursively split each clopen cell into two disjoint smaller nonempty clopen cells of shrinking diameter. At stage $`n`$ shrink further so every ordered pair of distinct cells misses the first $`n`$ closed sets, possible by finitely many successive uses of open density. The resulting Cantor set works.

## A proper infinite-dimensional example

For an odd prime $`p`$ put $`m=4p-1`$, $`N=2^{m-1}`$ and use the even binary words of length $`m`$. Join words at Hamming distance $`2p`$ in $`P_p`$, and let $`Q_p`$ be its complement. We use the distance construction in [Chen, Chen, Liang, Mao and Zuoning, Section 22 and Appendix B](https://arxiv.org/pdf/2612.24294#page=33). Let $`f_0`$ and $`f_p`$ be the fractional Haemers spectral points over the rationals and over the field with $`p`$ elements respectively, as in [Zuiddam](https://arxiv.org/abs/1807.00169). They are bounded above by ranks over the corresponding field of matrices with diagonal ones and zeros on distinct nonadjacent pairs.

In characteristic zero or odd characteristic different from $`p`$, the Gram matrix of sign words with an extra positive sign, divided by $`4p`$, fits $`Q_p`$, so its price is at most $`4p`$. The diagonal code on $`P_p\boxtimes Q_p`$ gives product price at least $`N`$. In characteristic $`p`$ the matrix with entry $`1-D^{p-1}`$ at distance $`D`$ fits $`P_p`$, since the only even multiples of $`p`$ in the range are $`0,2p`$. Each row is a polynomial of degree at most $`p-1`$ in the column bits. Thus

```math
f_p(P_p)\le \sum_{j=0}^{p-1}\binom mj
\le 3^{p-1}(4/3)^m .
```

Take $`G=Q_3`$. There are twelve mutually adjacent vertices in $`P_3`$. Indeed take the zero word and the eleven translates of the complement of the nonzero squares modulo eleven, as subsets of the eleven positions. The squares $`\{1,3,4,5,9\}`$ have each nonzero difference twice among ordered pairs of distinct elements. The complement thus has size six and intersects every distinct translate in three positions. This gives the required distances. Therefore $`\Theta(G)=12`$, with $`f_0`$ and every $`f_p`$ for $`p>3`$ optimal. But $`f_3(P_3)\le1+11+55=67`$ forces $`f_3(Q_3)\ge 1024/67>12`$.

Finally each $`P_p`$ is transitive by translations. Its log price is affine in refinements, because the uniform distribution attains the maximum in (2) by concavity and averaging automorphisms. For any $`k`$ take $`k`$ distinct sufficiently large primes $`p_i>3`$. Form the matrix with row $`i`$, column $`j`$ given by

```math
\log f_{p_j}(P_{p_i})-\log f_0(P_{p_i}).
```

Off-diagonal entries are bounded in absolute value by $`\log(4p_i)`$ using the product lower bound and the vertex count. Diagonal magnitudes grow at least linearly in $`p_i`$, by the displayed binomial estimate and $`3(4/3)^4<16`$. The matrix is strictly diagonally dominant and hence invertible. This gives affine dimension at least $`k`$ inside the optimal set and proves the example.

The example isolates the distinction between finitely many prices and a uniform infinite oracle. Its ordinary capacity is an integer. The individual compression criterion does not establish a halting-degree capacity for this or any other specific graph.
