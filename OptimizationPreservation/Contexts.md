# Optimization preservation under arbitrary products

Let $`X`$ be a nonempty compact space of positive real evaluations of nonzero objects, with pointwise topology. Suppose the objects contain a unit and admit sums and products evaluated as ordinary addition and multiplication. Write $`f\le g`$ if $`f(A)\le g(A)`$ for every object. Write $`M`$ for the minimal evaluations in this order.

For a continuous real function $`P`$ put

```math
v_Z(P)=\min_{f\in X}\{P(f)+\log f(Z)\}.
```

Logs are binary. For $`P(f)=\log f(A)`$ on the graph spectrum, with disjoint union and strong product, this is $`\log\Theta(A\boxtimes Z)`$ by [Zuiddam's duality theorem](https://arxiv.org/abs/1807.00169). More generally $`P`$ may be a limiting log cost.

## The context theorem

For continuous $`P,Q`$ with $`Q`$ nondecreasing,

```math
\sup_Z\{v_Z(P)-v_Z(Q)\}=\sup_{f\in M}\{P(f)-Q(f)\}.
\tag{1}
```

For nondecreasing $`P,Q`$ the worst absolute change is therefore the uniform distance on $`M`$. Exact equality in all contexts is equivalent to equality on $`M`$. Sums of powers with a common exponent and integer multiplicities suffice as contexts.

Every $`g`$ dominates a minimal point by compactness of the closed lower sets of a descending chain and the maximal principle. Hence a minimizer of $`Q+\log f(Z)`$ can be taken in $`M`$. Testing $`P`$ there gives the upper bound.

Fix $`f\in M`$ and an open neighborhood $`U`$. For every $`g`$ outside $`U`$ there is some $`A`$ with $`g(A)>f(A)`$. By compactness there are a finite list $`A_1,\ldots,A_m`$ and $`\rho>1`$ with

```math
\max_i g(A_i)/f(A_i)\ge\rho\qquad(g\notin U).
```

The case $`U=X`$ needs no penalty. Choose an integer $`D\ge\max_i f(A_i)^n`$ and let $`Z`$ be the sum of $`\lceil D/f(A_i)^n\rceil`$ copies of $`A_i^n`$ over the list. Then $`f(Z)\le2mD`$, while $`g(Z)\ge D\rho^n`$ off $`U`$. Thus for any prescribed $`L>0`$ a sufficiently large $`n`$ ensures

```math
\log g(Z)-\log f(Z)>L\qquad(g\notin U).
\tag{2}
```

For every cost with oscillation at most $`L-\epsilon`$, every $`\epsilon`$-optimal point belongs to $`U`$. Choose $`U`$ where $`P,Q`$ each vary by at most $`\delta`$ from their values at $`f`$. Subtract the common $`\min_g\log g(Z)`$ from each optimum. The normalized answers are within $`\delta`$ of $`P(f),Q(f)`$ respectively, by testing a minimizer of the penalty alone and using confinement for the reverse inequality. This proves (1). The same contexts give uniform recovery for any equicontinuous family of bounded oscillation. Shrinking neighborhoods and increasing $`L`$ give pointwise recovery for all continuous costs with the same net, a sequence in the metrizable case.

In the graph case even connected diameter-two auxiliaries suffice. Take two disjoint copies of the context and add a universal vertex. This graph is equivalent at every evaluation to the two copies, by inclusion and by fixing the copies and sending the universal vertex anywhere. Both maps preserve distinctions, meaning distinct nonadjacent pairs. The factor two cancels.

## The smallest closed testing space

For a nonempty subset $`T\subseteq X`$ the following are equivalent.

1. Every context has the same optimum using infima over $`T`$ for the zero cost.
2. $`\overline T`$ contains $`M`$.
3. For every continuous nondecreasing cost all context optima are preserved using infima over $`T`$.

Indeed (2) in the display above separates any missed minimal point even for zero cost. The converse follows by taking a minimal minimizer and using continuity. Thus $`\overline M`$ is the unique smallest closed testing space.

## All substitutions at once

Consider two lists $`A_i,B_i`$ evaluated on $`X`$. Suppose for every $`i`$ replacement of $`A_i`$ by $`B_i`$ changes the optimized logarithm by at most $`\delta_i`$ in every product context. Then every nonzero polynomial in the list with nonnegative integer coefficients and additional fixed object factors has worst log change at most

```math
\max_{\text{monomials }a}\sum_i a_i\delta_i.
\tag{3}
```

Indeed (1) transfers the hypotheses to simultaneous pointwise bounds on $`M`$. Compare the terms there, sum and minimize. The bound is sharp on scalar monomials with errors of one sign. It also holds for maxima of such polynomials when available. Divide by $`n`$ to control rates for circuits varying with length $`n`$. No uniform convergence of the circuits is needed.

If nondecreasing $`P,Q`$ differ by at most $`\delta`$ on $`M`$, an $`\eta`$-optimizer in $`\overline M`$ of one cost in any context is a $`(2\delta+\eta)`$-optimizer of the other. This follows by comparing both the achieved and optimal values. Outside that set equality of optima alone need not control ties.

## Comparing different spaces of competitors

Let $`X,Y`$ now be two compact Hausdorff competitor spaces with continuous baseline costs $`P_X,P_Y`$ and continuous real probe values $`u_i`$ on each space for $`i`$ in an arbitrary index set. For a finitely supported nonnegative weight vector $`w`$ define

```math
V_X(w)=\min_{x\in X}\{P_X(x)+\sum_i w_i u_i(x)\}
```

and similarly for $`Y`$. Let $`C_X`$ be the closed convex hull in the product topology of the vectors $`(P_X(x),u(x))`$, plus the nonnegative orthant. The hull before addition is compact by boundedness in each coordinate, so the sum is closed. Write $`e_0`$ for the baseline direction. Then

```math
\sup_w\{V_X(w)-V_Y(w)\}
=\inf\{b\in\mathbb R:C_Y+b e_0\subseteq C_X\}.
\tag{4}
```

An empty infimum is infinite. Rational weights suffice. Inclusion implies the bound by minimizing each linear functional. If inclusion fails, strict separation of a point uses finitely many coordinates, and the separating coefficients for a lower bound are nonnegative because $`C_X`$ is upward closed. If the baseline coefficient is zero perturb it slightly upward, preserving strict separation by boundedness on the compact generating hull. Normalize it to one. This gives the converse including equality at each finite bound.

Equivalently, to lose at most $`b`$ one can replace **each** competitor of $`Y`$ by a probability mixture of competitors of $`X`$ whose average probes are no larger and whose average baseline cost increases by at most $`b`$. Indeed the closed convex hull is the set of barycenters by compactness of regular Borel probability measures and density of finite mixtures. For $`k`$ probes Carathéodory's theorem gives at most $`k+2`$ atoms. If each finite mixture is already dominated by one competitor on its own space, compactness removes the mixing entirely. This applies to log graph evaluations by [Vrana's interpolation](https://arxiv.org/abs/1903.01857), including a baseline that is a nonnegative linear combination of such evaluations.

For uniform error in all directions allow nonnegative coefficients on **all** coordinates with total mass one, including the baseline. Replace $`b e_0`$ by $`b\mathbf1`$ in (4) and take the supremum of the corresponding differences of minima. The same separation proof works. For logarithms of evaluations the rational tests are exactly normalized product tests after clearing denominators. With $`k`$ coordinates bounded in absolute value by $`R`$, rounding directions to denominator $`n`$ costs at most $`2kR/n`$ in a difference of optima. Round down and distribute the remaining units to distinct coordinates.

Formula (1) handles a common algebra of contexts with arbitrary nonlinear monotone objectives. Formula (4) works across different spaces using only specified probes. Neither requires a chosen optimizer to survive the transfer.
