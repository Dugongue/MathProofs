# A non-Borel decay problem in a pencil of hyperplanes for one regular fluid

Consider the unforced incompressible Navier–Stokes equations on $\mathbb R^3$ at viscosity one. Ask about the decay of the vertical component at the origin. All initial velocities below are horizontal, smooth, band limited, of finite energy and arbitrarily small in $H^4$ on the parameter unit sphere. They generate global regular solutions. The linear heat evolution has zero vertical component everywhere.

**Theorem A.** There is a single orthogonal sequence of initial velocities, with two distinguished coefficients $a,b$, for which the following set of real numbers is complete analytic and hence not Borel.

$$
\left\{r\in\mathbb R\ \middle|\
\begin{array}{l}
\text{some real unit coefficient vector with }a=rb\\
\text{gives }u_3(t,0)=o(t^{-3/2})\text{ as }t\to\infty
\end{array}
\right\}.
\tag{1}
$$

The coefficients range over a real $\ell^2$ unit sphere. The restriction to nonnegative **integer** values of $r$ can simultaneously be lightface $\Sigma^1_1$-complete, in particular beyond the entire arithmetical hierarchy. No noncomputable information is needed in choosing the fields. Only the one real coefficient in a linear constraint changes. The rows of that constraint form the orbit of one elementary shear.

There is a sharp distinction between big and little oh. In this same example the big-oh test $u_3(t,0)=O(t^{-3/2})$ succeeds for every real $r$. Even on a **compact** family of unit inputs over which this big-oh bound is uniform, the little-oh test has exactly the same complete analytic projection (1). The input directions witnessing the big-oh bound can all have identical radial energy spectra. In fact this spectral equality holds on the whole parameter unit sphere.

Here analytic in the descriptive sense means a projection of a Borel set in a product of Polish spaces. Completeness will be by continuous reduction of every analytic subset of Baire space. We use the standard closed-set projection characterization, as in A. S. Kechris, *Classical Descriptive Set Theory*, §§14 and 27. The non-Borel assertion is about existence **over the constrained family**. For each individual input the decay condition is Borel.

**Theorem B.** In a common orthogonal sequence, by specifying which auxiliary fields are permitted, the sets (1) are **exactly all analytic subsets of the real line**. A stronger statement realizes every Polish space as the space of passing directions modulo sign, and every continuous real function on that space as the ratio $a/b$. In these realizations all passing directions have $b\ne0$.

There is a geometric version. For a fixed projective scheme $X/\mathbb Q$ in a given embedding, use the same construction with a finite block of distinguished coordinates instead of just two. The projective images of passing directions can be exactly any analytic subset of $X(\mathbb R)$. In [the companion arithmetic result](Lifts.md) this gives a sharp classification of integral pairing spectra with a decay requirement on lifts, using one smooth rational affine cubic.

## 1. The two decay scales

We use the analytic estimates of [One velocity observation, §§1–4](../OneCubicAndOneSensor/Sensor.md), here called the quadratic construction. We first prove a refinement. Let $x$ be the coefficient vector. Specify

* countably many homogeneous quadratic equations $Q_i(x)=0$, each involving finitely many coordinates,
* a sequence $b_j(x)$ of individual coordinates multiplied by arbitrary positive constants, allowing repetitions.

There exists a bounded linear map $L$ into real horizontal solenoidal fields, a positive scalar times an isometry in $L^2$, with the following conclusions for the solution from $Lx$, $\|x\|\le1$.

1. If a quadratic equation fails, the big-oh test fails.
2. If all equations hold and $(b_j(x))$ is bounded, the big-oh test holds. Under these hypotheses the little-oh test holds **exactly when $b_j(x)\to0$**.
3. The big-oh estimate is uniform over solutions of the equations with a common bound on the sequence. At almost every radius $0<r\le1$ the angular $L^2$ norm of $\widehat{Lx}$ is $\kappa r^{-6/5}\|x\|$ with $\kappa>0$ arbitrarily small. It is zero outside the unit ball.

In every application below the equations themselves give a common bound on the sequence on the unit sphere. The second scale lets us test convergence without putting an infinite disjunction inside a polynomial equation.

### An annular field

Use the Fourier transform and $\mathcal B$ of the quadratic construction, with $H_t=e^{t\Delta}$. There is a real horizontal solenoidal Schwartz field $F$, supported in Fourier space on a compact annulus, such that

$$
q(s)=\mathcal B(H_\cdot F,H_\cdot F)_3(s,0),\qquad q(1)\ne0.
$$

Moreover it uses just one absolute angular order $m$, an odd multiple of three, in the azimuthal tangent frame. Indeed reserve such an order. In §3 of the quadratic construction the angular integral of the interaction of the two opposite orders with opposite reflection parities is nonzero on an open set of pairs of unequal radii. Localize the two inputs to sufficiently narrow smooth bumps at these radii. The complex interaction is then nonzero. Add the reflected conjugates and choose the phase of one input to give nonzero real part. Only the opposite orders contribute at the origin, and the two self terms vanish by reflection. This also gives a direct choice without homogeneous profiles. Smoothness holds since the angular bumps avoid the poles.

Write $P(s)=s^{3/2}q(s)$. With constants depending only on $F$,

$$
|P(s)|\le C\min(s^{5/2},s^{-1/2}) .
\tag{2}
$$

For small $s$ the bounded Fourier supports give $q(s)=O(s)$ by the time integral. For large $s$ the free fields decay exponentially in $L^2$ and $L^\infty$. Use the $L^\infty$ bound $C s^{-2}$ of the projected derivative kernel on the first half of the integral and its integrable $L^1$ bound on the second half, as in §2 there.

### Placing the annuli

First work before the common small factor $\kappa$. At radii at most one use the quadratic construction on the list $Q_i$, reserving order $m$ and infinitely many other unused orders. Omit its final norm-filling fields and choose its coefficients so the angular norm squared is

$$
r^{-12/5}\sum_i d_i x_i^2,\qquad 0\le d_i\le1/4 .
$$

The quadratic vertical output at the origin from this part is $t^{-13/10}H_x(\log t)+O(t^{-2})$, where $H_x$ is continuous periodic and vanishes identically exactly when all equations hold. The uniform convergence of its series and the assertion about zeros follow from §§1 and 4 of that construction.

Add the fields

$$
\sum_{j\ge1} b_j(x) R_j^{-2} F(\cdot/R_j).
\tag{3}
$$

Choose increasing powers of two $R_j$ large enough that $R_{j+1}\ge R_j^{10}$, $\|b_j\|\le R_j^{1/20}$ and the supporting annuli are disjoint inside the unit ball. Require also that any two such annuli are separated by at least a factor four in radius. At an active radius $r\asymp1/R_j$ the angular norm per unit coefficient is at most $C R_j^{1+1/20}$ by Fourier scaling. This is at most $r^{-6/5}/2$ by making the radii sufficiently small. Each $b_j$ uses just one coordinate. Hence the resulting angular norm squared is still diagonal in the coordinates, with entries bounded by $r^{-12/5}/2$.

Fill the remaining squared norm at each radius using one new distinct angular order per coordinate, all odd multiples of three. Take even parity under reflection across the horizontal plane, with the reality symmetry, as in §4 of the quadratic construction. The radial coefficients are simply the nonnegative square roots of the deficits. Each filler has zero quadratic vertical self-observation by reflection and distinct absolute orders have zero cross observation by rotation. The same rotation argument separates (3) from the first part. All series define fields by angular orthogonality, and pass to the bilinear time integral by the absolute bounds there or by $H^4$ convergence at each fixed time.

Multiply the entire data map by $\kappa$. The smallness and angular hypotheses of §2 of the quadratic construction hold, and rotation by $\pi/3$ acts by minus the identity on these initial fields. That section gives a uniform $O(t^{-2})$ error after retaining just the quadratic vertical term at the origin. In particular we are estimating the actual velocity, including all higher interactions.

### Cross terms and exact detection

The diagonal terms of (3) contribute to $t^{3/2}u_3(t,0)$ exactly

$$
\kappa^2\sum_j b_j(x)^2 P(t/R_j^2).
\tag{4}
$$

For $j<i$ the two input Fourier $L^1$ norms without their coefficients are bounded by $C R_j^{-2}$ and $C R_i^{-2}$. The output frequency has magnitude comparable to $R_j^{-1}$ by the annular separation. Both the summed input heat rate and the output heat rate are at least $c/R_j^2$. Thus the absolute cross contribution after time normalization, up to the fixed common factor, is at most

$$
C |b_j(x)b_i(x)|\, t^{5/2} R_j^{-3} R_i^{-2}e^{-ct/R_j^2}
\le C R_j^{1/20}R_i^{1/20}(R_j/R_i)^2 .
$$

The last bound is summable over $j<i$ by the growth of the scales. Each pair tends to zero, so the sum is uniformly $o(1)$. Combining the estimates gives

$$
t^{3/2}u_3(t,0)=\kappa^2\left(t^{1/5}H_x(\log t)
+\sum_j b_j(x)^2P(t/R_j^2)\right)+o(1).
\tag{5}
$$

Even without the bounded-sequence hypothesis the sum in (5) is $O(t^{1/20})$. Indeed $b_j^2\le R_j^{1/10}$ and (2) permits factoring out $t^{1/20}$ and summing geometric tails on both sides of $R_j=\sqrt t$. Thus if $H_x$ is nonzero its recurring peaks make the normalized velocity unbounded.

If $(b_j(x))$ is bounded, the sum is bounded by (2) and geometric separation, and tends to zero when $b_j(x)\to0$ by removing a finite initial segment and bounding the tail by its squared supremum. Conversely at $t=R_j^2$ the terms other than $j$ cost at most a constant times

$$
\sum_{i<j} R_i/R_j+\sum_{i>j}(R_j/R_i)^5=o(1)
$$

for bounded coefficients. The surviving value is $b_j(x)^2P(1)$ with $P(1)\ne0$. This proves the refinement.

## 2. A compact space of big-oh directions

Here is an explicit quadratic model so that no nonuniform enumeration of continuous functions is needed. Write $D=[0,1]^{\mathbb N}$, reserving coordinates $d_j$ for a sequence to be tested for convergence to zero. The rest may contain any other countable array of coordinates.

Use one coordinate $y_f$ for every formal expression on $D$ built from coordinate functions, rational constants in $[0,1]$, products, square roots and truncated differences $f\dotminus g=\max(f-g,0)$. Distinct expressions can represent the same function. Write $h=y_1$. Impose the following equations, multiplying each linear equation by $h$.

$$
\begin{aligned}
y_c&=ch &&(c\text{ constant}),\\
h y_{fg}&=y_f y_g,\qquad y_{\sqrt f}^2=h y_f,\\
y_{f\dotminus g}-y_{g\dotminus f}&=y_f-y_g,\qquad
y_{f\dotminus g}y_{g\dotminus f}=0 .
\end{aligned}
\tag{6}
$$

Here $fg$ denotes a formal product. If $h=0$, use $f f$ for every $f$ to see that all coordinates are zero. Otherwise $y_f/h\ge0$ by the square-root equation for $f$. The truncated difference rules now force the intended values, and one must also impose $y_f/h\le1$ on the original coordinate functions. For those $f$ add $y_f+y_{1\dotminus f}=h$, again multiplied by $h$. Induction on expressions proves that the nonzero solutions are exactly scaled evaluations.

In actual Hilbert coordinates put $x_f=w_f y_f$ with $w_f=2^{-i}$ for expression number $i\ge1$. Extra copies of any needed coordinates can be included by the same rule with different indices, using formal multiplication by one. The projective directions are the normalized evaluations modulo sign. They are homeomorphic to $D$, since the tails are uniformly square summable, the constant coordinate bounds the norm away from zero before normalization and the original coordinates separate points. We always use the representative with $h>0$. On the unit sphere $h$ has uniform positive upper and lower bounds.

For the sequence in Section 1 take $b_j(x)=y_{d_j}$. Then (6) and the added equations give exactly the big-oh directions, uniformly on the compact set of those directions. The little-oh directions correspond to

$$
d_j\longrightarrow0 .
\tag{7}
$$

We can impose **any closed subset** $C\subset D$ by forbidding selected auxiliary fields. Indeed the open complement is a union of basic rational boxes. For each box the product of positive parts of the strict defining differences is positive exactly there. Forbid the coefficient of a separate formal copy of that product. This operation never changes the fields retained. In the effective case, when the complement is an effectively enumerated union, one may instead keep the entire list and add the equations $y_f^2=0$ for the forbidden coordinates to the quadratic construction at the outset. This gives one effective presentation without a decision procedure for which fields to forbid.

In particular for **any** $G_\delta$ subset $G$ of a compact metric space $A$ the big-oh directions can be $A$ and the little-oh directions precisely $G$. Embed $A$ as a closed subset of the unused cube coordinates. Write $G=\bigcap_n O_n$ with $O_n$ relatively open, $n\ge1$. Let $e_n$ be the distance to $A\setminus O_n$, truncated at one and taken as one for empty complement. In the tested coordinates put the graph of the continuous functions

$$
d_{n,l}(z)=2^{-n}\max(0,1-l e_n(z)),\qquad n,l\ge1 ,
\tag{8}
$$

in any enumeration of the pairs without repetition. The graph is compact. Condition (7) holds exactly on $G$, since each fixed row eventually vanishes on $O_n$ and is constantly $2^{-n}$ off it.

## 3. Every Polish space and every analytic projection

A Polish space is a separable completely metrizable space. Any such space $Y$ embeds as a $G_\delta$ subset of a compact metric space. For example embed it by bounded distances to a countable dense set into the cube and take the closure. In that closure, for every $n$ take the union of open sets of ambient diameter less than $1/n$ whose nonempty traces on $Y$ have diameter less than $1/n$ in its complete metric. Their intersection is precisely $Y$. Indeed a sequence from $Y$ approaching any point of that intersection is Cauchy in the complete metric and must converge in $Y$.

Given a continuous real function $g$ on $Y$, encode its graph using two extra cube coordinates

$$
u=\frac{\max(g,0)}{1+|g|},\qquad
v=\frac{\max(-g,0)}{1+|g|}.
$$

Then $uv=0$ and $u+v<1$ on the graph. Use the compact closure of the graph for $A$. The graph is still homeomorphic to $Y$ and is $G_\delta$ by the preceding argument applied in its closure. Use (8) to single it out. To make the parameter pencil literally two Hilbert coordinates, reserve two new slots with equal fixed weights, with logical values

$$
a'=y_u-y_v,\qquad b'=h-y_u-y_v .
$$

Enforce these identities by homogeneous linear equations multiplied by $h$. To eliminate spurious solutions at $h=0$ impose also $(a')^2=(y_u-y_v)^2$ and $(b')^2=(h-y_u-y_v)^2$. These additions are fixed once for the whole construction. After the common weighting the two actual coefficients $a,b$ give $a/b=g$ on the passing directions. Consequently (1) gives exactly the range of $g$.

Every nonempty analytic subset of $\mathbb R$ is the continuous image of a Polish space, for example by projecting a closed subset of $\mathbb R\times\mathbb N^{\mathbb N}$. The empty set is easy to impose as well. Conversely for any fixed closed subspace of permitted coefficients the unit sphere in it is Polish. The observation is continuous in the input at every positive time by small-data well-posedness, and continuous in time. The little-oh condition is Borel by using integer error indices and integer cutoffs and testing all later rational times. Thus (1) is analytic by projection. This proves Theorem B.

For a finite block of projective coordinates, given any analytic subset $S$ of the real points of a fixed projective scheme, take its inverse image on the ordinary unit sphere of representatives. This is analytic by continuous pullback. Realize a Polish parametrization as above, putting the components of the unit vector into the compact graph by positive and negative parts. Use matched weights on the output block and impose the signed differences as for $a'$ above. Then projectivization gives exactly $S$. In this statement $S$ is a subset of actual points. Nilpotents can be recorded by the polynomial observation equations of [the quadratic construction, §7](../OneCubicAndOneSensor/Sensor.md), but cannot be distinguished by a set of points.

## 4. One fixed pencil, including the integer indices

We give the closed subset of Section 2 explicitly in order to obtain both assertions of Theorem A for a single pencil. A tree is a prefix-closed set of finite sequences of natural numbers. A branch is an infinite sequence whose every finite prefix belongs to the tree. Index the finite sequences effectively by $i\ge1$.

Use a bit sequence $O$ specifying which vertices are allowed. For every real parameter in the Cantor set

$$
r(O)=\frac14+\frac12\sum_{i\ge1}2O_i3^{-i}
$$

ask for a branch using only allowed vertices. This coding is a continuous injection into $(0,1)$. Code a proposed branch by rows of bits $p_{n,l}$, each row nonincreasing in $l\ge1$. A finite natural number is represented by that many initial ones followed by zeros. In the compact space of all rows allow also the all-one row. Put $d_{n,l}=2^{-n}p_{n,l}$ in the coordinates of (7). Thus (7) means exactly that **every** row encodes a finite number. Each completed finite branch prefix is recognized by finitely many bits. Forbid such a prefix if its vertex bit in $O$ is zero. This is a closed restriction on the compact space of codes, since each violation is open. Include the empty prefix in this test.

Use a second component of the compact space to handle the integers $e\ge0$. Code $e$ by a row of $e$ ones followed by zeros, allowing the extra value infinity. Choose an effective universal list of trees $T_e$ whose nonempty-branch index set is lightface $\Sigma^1_1$-complete. Use the same branch rows as before. Forbid a finite prefix outside $T_e$ when the index row specifies a finite $e$. Again all the restrictions are closed. In this component the parameter is $r=e$.

For precision about the universal list, use the effective closed-set projection definition of lightface analytic sets. Enumerate programs listing forbidden finite strings. For each program take the tree of strings $\sigma$ with no forbidden prefix seen in its first $|\sigma|$ steps, including any shorter prefix. The test is finite, prefix closed and uniform. The infinite branches are exactly the sequences avoiding every enumerated forbidden cylinder. Fixing a natural input in a uniform enumeration reduces membership in any effective projection to existence of a branch in one of these trees. Conversely existence of such a branch is itself an effective projection. This proves the stated completeness. The description by forbidden cylinders also absorbs arithmetical tests on a sequence by adding witness functions for the existential number quantifiers and testing each finite violation. In particular all arithmetical sets and their complements are effective projections. The universal diagonal argument below works effectively as well, so a complete example cannot be arithmetical.

In both components take $u=r/(1+r)$ and $v=0$, with $u=1$ for the infinite integer row. These coordinates are continuous on their compact parameter spaces. The infinity value never satisfies $a=rb$ for finite $r$. Use the disjoint union of both components and a third compact component supplying a big-oh direction for **every** real slope. On this third component take $uv=0$, $u+v\le1$ with $u,v\ge0$, and all tested $d_j=1$. It never supplies a little-oh witness. A finite discrete tag separates the components. Unused cube coordinates may be fixed to zero.

All these restrictions specify one effectively closed subset of the cube. The bit and monotonicity conditions, forbidden prefixes and coordinate equalities can be tested for violations by open rational boxes. The geometric tail in the ternary series gives a uniform modulus, as does $e/(1+e)\to1$ on the unary index compactification. Thus there is no need to decide extendibility of any tree in constructing the quadratic list. A pencil member at a nonnegative integer admits a little-oh witness exactly for the corresponding tree with a branch. This gives the integer assertion of Theorem A.

To see continuous completeness on the Cantor part, write any analytic subset of Baire space as the projection of a closed set of pairs of sequences. Form the tree of equal-length paired prefixes meeting that closed set. For a given first sequence, allow a second prefix when the corresponding paired prefix is in this tree. Each vertex bit depends only on a finite prefix of the first sequence. A branch is exactly a witness in the given closed set, by closedness. This proves the desired reduction. For completeness, a universal analytic relation on pairs of Baire sequences is obtained by making the first sequence code the paired-prefix tree and asking for a branch over the second. Its sections exhaust analytic sets. If its diagonal complement were analytic, it would be one of its sections, a contradiction at that section's own index. Since Borel sets are closed under complements and are analytic, a complete analytic set is not Borel. For the effective version use a universal enumeration of forbidden-cylinder programs on pairs of a number and a sequence and the same diagonal at natural indices.

Finally the rows $a-rb$ are an elementary unipotent orbit on a two-coordinate block with identity elsewhere. Restricting the pencil to the integers therefore uses powers of a single integral transvection. Neither the real nor the integer version restricts the witnesses to rational directions.

## 5. Effectivity and uniformity

For the fixed pencil, enumerate the equations of (6) and all additional equations as a total list with padding. These are rational quadrics. The weights and scalings in the Hilbert coordinates are rational. The construction of the basis may be taken effective in the norm representation of $H^4$, as follows.

The frequency and coefficient choices for the periodic part are those in [§8 of the quadratic construction](../OneCubicAndOneSensor/Sensor.md). The proof there uses nested rational intervals and the effective integrable majorants of the two-wave integrals. Reserving one unused angular order does not affect it. For $F$ one may take smooth annular bumps of the same explicit kind with rational locations and widths, and either real or purely imaginary phase. The strict inequality at time one is witnessed on some such choice by the argument above. The integrals on compact annuli admit rational enclosures by continuity, with the projected derivative multiplier bounded by $C|k|$ at its apparent singularity. A finite bound for the angular norm on that annulus suffices to choose the $R_j$ effectively with the displayed strict separations.

For each input basis vector the squared contribution of periodic channels after the first $N$ equations is bounded after angular normalization by a fixed geometric tail, by the choices in the quadratic construction. The annuli past a prescribed index are confined to a ball of effectively shrinking radius. Omitting that ball altogether costs at most the square root of a constant times $\int_0^\eta r^{2-12/5}\,dr$ in $H^4$ for radius $\eta<1$, by the exact radial bound. On the remaining compact radial region only finitely many annuli occur, and the fillers use square roots of nonnegative functions with computable norm bounds. These facts give effective norm approximations, also across the single radial cutoff. The overall small multiplier may be a fixed rational. All uses of effectivity describe the information in the fields, with no numerical verification of a fluid trajectory.

The whole unit sphere has the same leading energy laws of [§10 of the quadratic construction](../OneCubicAndOneSensor/Sensor.md), including all fixed fractional Sobolev orders and time derivatives. Indeed that proof uses only the exact angular norm, horizontal initial fields, the rotation character and the uniform estimates of §2 there. All are unchanged. Thus (1) remains complete analytic within one common leading energy hierarchy.

## 6. Sharp Borel complexity before projection

On the compact space of big-oh directions a single observation test can also attain the largest Borel complexity possible for this limit. At any fixed time the observation is continuous. The little-oh condition is a countable intersection of countable unions of closed sets, by imposing bounds $1/n$ on the normalized absolute value at all rational times after some integer cutoff. This class is denoted $\Pi^0_3$.

Already the construction with all the tested coordinates free is $\Pi^0_3$-complete under continuous reductions from Baire space. Given a set $\bigcap_n\bigcup_j F_{n,j}$ with the $F_{n,j}$ closed, for an input sequence $y$ and stage $l\ge1$ take the smallest $j\le l$ whose $F_{n,j}$ meets the cylinder of the first $l$ entries of $y$, using $l+1$ if none does. This index is nondecreasing with $l$ and depends continuously on the input. It stabilizes exactly if $y\in\bigcup_j F_{n,j}$, by closedness. Set $d_{n,l}=2^{-n}$ when that row's index increases and zero otherwise, with indices starting at one and initial index zero. The resulting continuous map into $D$ has coordinates tending to zero exactly on the original set. Section 2 gives the claim. This distinguishes the Borel complexity of the test on a direction from the complete analytic complexity after imposing the pencil and asking for existence.
