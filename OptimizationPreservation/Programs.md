# A fixed family of observations that preserves convex optimization

We combine [incidence in path powers](Incidence.md), [opposing spectral prices](Spectra.md) and [preservation in every context](Contexts.md). A single pair of observations already gives a universal sequence of numbers. Here we realize whole objective functions, including their minimizing sets. We also give ordinary finite graphs at each length whose raw independence numbers and regularized capacities have the same limiting normalized logarithm. Every approximately minimizing spectral point for those graphs recovers a minimizing vector in the limit.

## Programs and observations

Fix $`d\ge1`$. A program describes a nonempty enumerable list of rational affine functions $`a\cdot x+b`$ on $`[0,1]^d`$, with $`|b|+\|a\|_1\le1`$. Its objective $`F`$ is their supremum. Use a uniform enumeration $`F_k`$, $`k\ge1`$, including the constant $`-1`$ in each list and ignoring malformed entries. This loses no such objective. It includes all rational polyhedral convex functions after suitable scaling, and also functions given by infinitely many lower bounds.

The following data are fixed **independently of the program**.

* The four-vertex path and finitely many parameter-free first-order tests on a power with a code as unary predicate, assigning each recovered coordinate a color or idle as in [the incidence theorem](Incidence.md).
* Two colors carrying respectively an edgeless graph on two vertices and one on $`2^k`$ vertices. The latter means $`k`$ copies in strong product of the same fixed two-vertex graph. Only this multiplicity depends on the program.
* For each $`i\le d`$, two further colors carrying fixed graphs $`Q_i,D_i`$, and the continuous reading $`\rho:X\to[0,1]^d`$ of the graph spectrum from [the realization theorem](Spectra.md). Idle carries a singleton.

For each accepted maximum code in the length-$`n`$ power form the strong product of the assigned graphs, one per coordinate. Form $`H_{n,k}`$ by taking the disjoint union of these products, **once per distinct color count vector**, without multiplicity for distinct codes with the same counts. Count just the $`2d+2`$ active colors, pooling any singleton padding with idle. At most $`(n+1)^{2d+2}`$ vectors occur. Equivalently take accepted arbitrary codes, using the same distinct vectors. Indeed the incidence construction reproduces all their color counts with maximum codes. The construction depends on no labeling of the coordinates.

**Theorem.** There are explicit positive rational $`\epsilon_k`$ and rational $`B_k`$ such that

```math
\lim_{n\to\infty}\frac{\log\alpha(H_{n,k})}{n}
=\lim_{n\to\infty}\frac{\log\Theta(H_{n,k})}{n}
=B_k+\epsilon_k\min_{[0,1]^d} F_k.
\tag{1}
```

The first limit is unchanged if one maximizes over the products instead of taking their union. More precisely $`n^{-1}\log f(H_{n,k})`$ converges uniformly over the spectrum to a continuous nondecreasing function $`P_k(f)`$ with

```math
P_k(f)\ge B_k+\epsilon_k F_k(\rho(f)).
\tag{2}
```

There is a common section giving equality at every $`x`$ for every $`k`$. It can take values in the pointwise minimal spectrum, without a continuity requirement. Consequently the image of the minimizing set is exactly the desired minimizing set. Every sequence of evaluations with normalized log price within $`o(1)`$ of the minimum has distance of its readings to that set tending to zero. Conversely every minimizing vector occurs even with a constant sequence of asymptotically minimizing evaluations. The same simultaneous assertions hold for any finite nonnegative weighted sum of the limiting prices, with constants and scales as displayed.

## Affine bounds as color proportions

Use the pairs of [the realization theorem](Spectra.md), writing $`N_i,b_i`$ as there. Let $`D_i`$ be the join of $`2b_i`$ disjoint copies of $`P_i`$ with an edgeless $`N_i`$-set. With $`L_i^+=\log b_i`$ and $`L_i^-=\log(2N_i)`$ we have

```math
\log f(Q_i)\ge L_i^++\rho_i(f),\qquad
\log f(D_i)\ge L_i^--\rho_i(f).
```

Both equalities hold at the same section points. Indeed the second normalized price is $`\max(V_i,1/2)`$. One can pass to a minimal point below an interpolated point, since the raw opposing prices have product one after normalization and cannot decrease separately.

Choose an integer $`L\ge2`$ bounding all these log prices on $`X`$, for instance from the vertex counts. Put

```math
s_j=1/j,\quad \delta_j=(s_j-s_{j+1})^2/16,\quad
\epsilon_j=\delta_j/(16(L+2)),\quad B_k=k/2+1/(8k).
```

For each affine bound $`a\cdot x+b`$ in list $`j`$, take proportions

```math
p_i^+=\epsilon_j\max(a_i,0),\qquad
p_i^-=\epsilon_j\max(-a_i,0)
```

on the graph colors. The first two proportions are

```math
u=s_j/4+\epsilon_j\left(b-\sum_i(\max(a_i,0)L_i^++\max(-a_i,0)L_i^-)\right),
\qquad v=1/2-s_j^2/8 .
```

Take a rational increasing approximation from below for $`u`$, with error at most $`\delta_j/16`$ at every stage. Such approximations are uniform because the logarithms of positive integers are computable reals. The change in $`u`$ from $`s_j/4`$ is at most $`\delta_j/8`$, so all proportions are nonnegative and sum to less than one. Complete to one with an extra color carrying a singleton. Apply Section 2 of [the incidence theorem](Incidence.md) to this enumerable list, forgetting the last color when forming counts. Thus the attainable compact body $`P`$ is the closed convex hull of the displayed profiles together with zero. Every point is approximable at all sufficiently large lengths.

Let $`z_k(f)`$ be the vector of corresponding log prices, beginning with $`1,k`$. At the section over $`x`$, the limiting contribution of a bound from list $`j`$ is

```math
s_j/4+k(1/2-s_j^2/8)+\epsilon_j(a\cdot x+b).
```

At any $`f`$ it dominates this expression with $`x=\rho(f)`$ in the limit of the rational approximations. The perturbation from the first two unadjusted terms is bounded in absolute value by $`\delta_j/4`$ even off the section, by the choices of $`L,\epsilon_j`$. The unadjusted terms sum to $`B_k-k(s_j-s_k)^2/8`$. For $`j\ne k`$ the loss is at least $`2k\max(\delta_j,\delta_k)`$, since the closest distinct reciprocal to $`s_j`$ is $`s_{j+1}`$. Therefore the supremum of $`p\cdot z_k(f)`$ over $`P`$ is supplied by list $`k`$ alone. This proves (2) and simultaneous equality for

```math
P_k(f)=\max_{p\in P}p\cdot z_k(f).
```

## Why unrestricted optimization works

All finite profiles belong to $`P`$ and approximate it uniformly in Hausdorff distance by compactness, using a finite net and approximation of each net point at all large lengths. For fixed $`k`$ the price vectors are bounded. The maximum dot product over finite profiles therefore converges uniformly to $`P_k`$. Replacing a maximum of product prices by their sum costs at most $`(2d+2)\log(n+1)/n`$ in normalized logs. This proves the uniform assertion. Minimizing over evaluations proves (1) for capacity, and compactness and continuity give the optimizer assertions.

For raw independence, Section 4 of [the incidence theorem](Incidence.md) gives the limit for the largest product as the minimum of $`h_P(z)=\max_{p\in P}p\cdot z`$ over the convex hull of log price vectors. That minimum equals the minimum over actual points. Indeed each finite convex combination dominates a log price vector by [Vrana's interpolation](https://arxiv.org/abs/1903.01857), and $`h_P`$ is nondecreasing. Compactness gives the same for limits. Independence is additive on a disjoint union, so the same polynomial count bound gives the raw assertion.

The uniform rate comparison for capacity is stable under **arbitrary changing auxiliary graphs** $`Z_n`$ in the following precise sense. The difference

```math
\frac1n\log\Theta(H_{n,k}\boxtimes Z_n)-
\min_f\left(P_k(f)+\frac1n\log f(Z_n)\right)
```

tends to zero uniformly in $`Z_n`$, by adding the same cost before minimizing. For a fixed proposed finite replacement $`B`$ the sharp error is

```math
\lim_n\sup_Z\frac1n\left|
\log\Theta(H_{n,k}\boxtimes Z)-\log\Theta(B^n\boxtimes Z)
\right|
=\sup_{f\in M}|P_k(f)-\log f(B)|.
\tag{3}
```

Apply the [context theorem](Contexts.md) at each $`n`$ and use uniform convergence. Thus the criterion accounts for full reoptimization in all contexts at once. For raw independence the preceding proof gives the fixed rational context intensities of the incidence theorem. It does not require a uniform raw approximation for arbitrary changing auxiliaries.

## A forced halting-degree coordinate

Let $`r=\sum_{e\in K}4^{-e-1}`$ for the halting set $`K`$. Take the single program

```math
F(x)=\max\{x/2,(r-x)/2\}
```

in dimension one, using increasing rational approximations to $`r`$. This meets the coefficient budget. Its unique minimizer is $`r/2`$, its minimum is $`r/4`$, and its excess at $`x`$ is exactly $`|x-r/2|/2`$. Consequently the common limit in (1) has precisely halting degree. Every sequence of asymptotically minimizing spectral evaluations has $`\rho_1\to r/2`$. Since this is strictly inside the unit interval, even the raw price of the fixed graph $`Q_1`$ converges to $`b_1 2^{r/2}`$. The geometric digit gap gives the reverse reduction from each limiting quantity to $`K`$.

The constructions use one fixed description of the observations. They produce finite graphs varying with $`n`$. The first-order reading and the subsequent union are genuine operations. The ordinary capacity of the underlying four-vertex path is two, and no assertion that (3) vanishes for a finite replacement in this example is needed or made.
