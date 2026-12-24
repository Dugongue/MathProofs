# Linear observations and algebraic closure of prequadratic sets

Let $`S\subseteq\mathbb N^n`$ be defined by finitely many linear inequalities and atoms $`x_i\le x_jx_k`$, with binary input length $`N`$. The following statements also apply to existential coordinate projections by composing observations with the projection.

**Theorem 1.** The Zariski closure of $`S`$ in complex affine space is an effectively specified finite union of rational affine spaces. Every integral affine observation $`L(S)\subseteq\mathbb Z`$ is effectively semilinear. It is a finite union of points and one-sided arithmetic progressions. A polynomial map has finite image on $`S`$ precisely when each of its coordinates is constant separately on each space of the construction below.

**Theorem 2.** Infinitude of the image of a given sparse integer polynomial map with binary exponents is NEXPTIME-complete. So is testing whether the dimension of the closure is at least a given nonnegative integer, with empty dimension $`-1`$. In particular finiteness is coNEXPTIME-complete. Counting all solutions on the promise of finiteness is #EXP-complete by [Tables](Tables.md).

The argument refines the positive direction in the upper-bound proof of [Cantone, §1.1](https://arxiv.org/html/2612.34346v2). It retains integer translations and independent directions. This matters even when the observation has mixed signs.

## A finite family of affine spaces

Assume $`n\ge1`$. Start $`B_0`$ at two or the largest absolute input coefficient or constant, whichever is larger. Define

```math
D_j=n!(2B_j)^n,\qquad B_{j+1}=1+(n+1)D_j,\qquad 0\le j\le n.
```

All these integers have at most $`2^{\mathrm{poly}(N)}`$ bits by the recurrence for their logarithms. For $`x\in S`$ one of the $`n+1`$ intervals $`(B_j,B_{j+1}]`$ contains no coordinate. Fix this $`j`$. Fix the coordinates at most $`B_j`$ to their exact values, retaining their variables and equalities. Call the others large. Replace every product having a fixed factor by its linear inequality using one such value. Temporarily omit the other products. Retain nonnegativity and all original linear rows.

All vertex coordinates and primitive extreme ray coordinates of this pointed rational polyhedron are bounded by $`D=D_j`$, by minors. As in [Growth](Growth.md), removing integer parts in a homogenized cone decomposition gives

```math
x=u+\sum_{i=1}^a m_i r_i,\qquad
0\le u\le(n+1)D,\quad 0\le r_i\le D,\quad a\le n .
```

Here $`u`$ is an integral point of the linear polyhedron, the $`r_i`$ are independent integral recession directions, and $`m_i`$ are nonnegative integers. Each large coordinate is positive in at least one direction, since it exceeds $`(n+1)D`$.

Form a finite list by taking all choices of $`j`$, fixed coordinates and their values, and bounded $`u,r_i`$ satisfying these linear feasibility, independence and coverage conditions. Extreme rays need not be tested. Put $`F(z)=u+\sum_i z_i r_i`$. This list covers $`S`$ by the sets $`F(\mathbb N^a)`$.

Conversely, for every listed choice and every integer $`K\ge1`$,

```math
F\big([t,Kt]^a\cap\mathbb Z^a\big)\subseteq S
\qquad\text{for every integer }t\ge (n+1)D+nKD+1 .
```

Indeed each omitted product has both factors at least $`t`$ and every left side is at most $`(n+1)D+nDKt\le t^2`$. The retained constraints hold throughout the orthant. If $`a=0`$, coverage implies no large coordinates and the point itself is a solution.

Take $`K=2`$. A polynomial vanishing on these expanding grids vanishes identically after composition with $`F`$, by successive univariate interpolation. Thus the closure is exactly the union of the $`F(\mathbb C^a)`$. If a scalar polynomial takes only finitely many values, the product of its differences from those values vanishes on the grids. The polynomial ring is a domain, so one difference vanishes identically on each space. Conversely, constancy on each space suffices. In particular if $`S`$ is finite all its points lie in the box of side $`B_{n+1}`$.

## Why a single linear observation is eventually periodic

Write $`L(F(z))=b+\sum_i c_i z_i`$. If all coefficients vanish the contribution is the single value $`b`$, attained on a grid. If some $`c_i>0`$, choose a strictly positive integral vector $`v`$ with $`d=\sum c_i v_i>0`$ by increasing that entry. For each vector $`e`$ with entries in $`\{0,\ldots,d-1\}`$ take $`z=e+tv`$. With $`K=1+\max v_i`$ the grid bound applies for all $`t`$ above its threshold and at least $`d`$. Thus an entire positive tail of the progression

```math
b+\sum_i c_i e_i+td
```

belongs to $`L(S)`$. Every value from the containing orthant is in one of these residue classes by reducing $`z`$ modulo $`d`$. Hence these finitely many tails cover all sufficiently large positive values from this orthant. When no coefficient is positive the orthant is bounded above in the observation. Apply the same argument to $`-L`$ for the other end. The remaining finite interval is explicit, and membership at each integer is decidable by adding one linear equality to PQ. This proves effective semilinearity.

The scalar restriction is essential. The two-coordinate set $`0\le y\le x^2`$ is prequadratic. In any semilinear set with finite vertical fibres, every nonzero period in a linear component has positive first coordinate, so a common affine bound controls the second coordinate. Here no such bound exists.

## Short certificates

For dimension at least $`q`$ guess one listed choice of rank at least $`q`$. For an infinite polynomial image guess a choice and a component $`f`$ nonconstant after substitution. If its total degree is at most $`s`$, nonconstancy is witnessed by two parameter tuples from $`\{0,\ldots,s\}^a`$ giving distinct values, by interpolation. The tuples need only certify nonconstancy on the affine space. The grid proof transfers this to actual solutions. Equivalently a nonzero top homogeneous part of positive degree is nonzero at some $`v\in\{1,\ldots,s+1\}^a`$. The integral ray $`F(tv)`$ then lies in $`S`$ for all sufficiently large $`t`$ and has nonconstant observation.

All certificate integers have at most singly exponential bit length in the full input. Exact evaluations have this bound too, since binary exponents give at most singly exponential total degree. The checks therefore take nondeterministic exponential time. For hardness append a free coordinate to a PQ instance and observe that coordinate, or test dimension at least one. Both answers coincide with satisfiability of the original system, which is NEXPTIME-complete by [Cantone, Theorem 2](https://arxiv.org/html/2612.34346v2). $`\square`$
