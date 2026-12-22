# Simultaneous avoidance for finite lists of mixed phases

Let $`A`$ be any infinite subset of the real line. For a compact $`E`$ write $`D_K(E)`$ for the list of slope vectors $`v\in\mathbb R^K`$ for which some translations $`b_l`$ satisfy

```math
\forall a\in A\quad\exists l\in\{1,\ldots,K\}\quad b_l+a v_l\in E.
```

This is Borel by projecting closed conditions in compact parameter boxes and taking countable unions. A zero coordinate is permitted in this definition, simplifying the nullity statement.

**Theorem.** For every $`\eta>0`$ one compact $`E\subset[0,1]`$ of measure greater than $`1-\eta`$ has the following property for all finite $`K`$. Let $`\mu,\nu`$ be compactly supported Frostman probabilities on $`\mathbb R^d,\mathbb R^e`$ of exponents $`s,t`$. Consider a list

```math
v_l(x,y)=x^{\mathsf T}B_l y+f_l(x)+g_l(y)
```

with arbitrary real Borel summands. Suppose every $`B_l`$ has rank at least $`r\ge1`$. Then $`v(x,y)\notin D_K(E)`$ for $`\mu\times\nu`$ almost every pair under any of the following conditions.

* $`s+t>d+e-r`$.
* $`s+t=d+e-r`$ and $`s`$ is nonintegral.
* $`s+t=d+e-r`$, $`0<s-d+r<r`$ is integral, and one input satisfies the plane estimate of the [rigidity theorem](Rigidity.md) in its ambient space, for planes of its own dimension exponent.

**Nonlinear version.** Replace the bilinear terms by $`C^{2,\alpha}`$ functions $`\phi_l(x,y)`$ with $`\alpha>0`$. Assume also that the supports can be covered by $`O(h^{-s})`$ and $`O(h^{-t})`$ cubes of side $`h`$, respectively, for all small $`h`$. The conclusion holds on the locus where every mixed Hessian has rank at least $`r`$. In particular it applies to Ahlfors regular inputs there. All data may be chosen after $`E`$.

For example if $`d=e=1`$ and $`0<s,t<1`$ with $`s+t=1`$, the linear conclusion applies to any finite list of nonzero multiples of $`xy`$ with arbitrary separate terms added. Even independent translations and a different choice of list entry for every point of $`A`$ cannot cover the pattern almost surely. The conclusion is a statement about parameter measures. It does not eliminate every individual exceptional slope.

For background on the Fourier approach see [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734). The list introduces combinations of mixed terms whose ranks can collapse even if all individual terms are invertible. We use different frequencies for the entries and separate the monomials of all minors before taking a common scale.

## Reduction to a square pairing

For a matrix $`B`$ of rank $`q\ge r`$, factor $`x^{\mathsf T}By=Lx\cdot Ry`$ through surjections onto $`\mathbb R^q`$ by singular value decomposition. Bound the matrix norm and reciprocals of nonzero singular values. The projected measures have Frostman exponents $`s-d+q,t-e+q`$. Indeed the preimage of a ball of radius $`h`$ in bounded support lies in $`O(h^{-(d-q)})`$ balls of radius $`O(h)`$ for the first projection and likewise for the second. At equality with $`q=r`$ the plane estimate passes to the projection too. The preimage of a projected $`(s-d+q)`$-plane is an affine $`s`$-plane, and the tube width increases by at most a fixed factor. Apply the estimate inside the same covering balls, adjusting the constants for large radii.

The projected exponents sum to at least $`q`$. If greater, lower them to complementary noninteger exponents strictly between zero and $`q`$. At equality use the stated nonintegrality or plane hypothesis. Bounded weights descend to bounded weights by taking the Radon–Nikodym derivatives of the projected weighted measures relative to the projections. The uniform part of the [rigidity theorem](Rigidity.md) therefore bounds the number of dyadic shells with weighted oscillation greater than any given $`\epsilon>0`$.

We group data into countably many classes by bounding dimensions, support radii, Frostman constants and the reciprocal strict slack or reciprocal distance from the integers, as applicable. In the plane case bound the constants and reciprocal decay exponent. In the strict case one can specify the finitely many rational choices of lowered exponents, one pair per rank. Include bounds for the nonlinear covering constants and the $`C^{2,\alpha}`$ norms on bounded boxes with a margin around the supports, lowering $`\alpha`$ to a positive rational if necessary. Local versions follow by exhaustion. There is no bound required on $`f_l,g_l`$.

## Keeping all active ranks

Write $`C_l`$ for the matrices at a point, either constant or mixed Hessians. In each class also bound their norms and the reciprocals of **all nonzero coefficients** of every minor polynomial of $`\sum_l z_l C_l`$. In the nonlinear case this is a condition on points, so each class determines a measurable locus for the particular list. The union of the classes covers the required locus since there are only finitely many coefficients.

Fix a small deletion allowance $`p>0`$. Put $`c=p/(2K)`$ and use a periodic triangular tent $`\psi(u)=\max(1-\|u\|/c,0)`$ with distance to the nearest integer. Its Fourier coefficients are nonnegative of sum one and its mean is $`c`$, by normalized self-convolution of an interval indicator. Choose $`H`$ so the product tent on $`\mathbb T^K`$ has Fourier mass less than $`c^K/2`$ outside $`[-H,H]^K`$.

Let $`D_l=(1+\min(d,e))^l`$. Choose a large integer $`T`$. For every nonzero integer vector $`k`$ in this box the matrix

```math
C(k)=\sum_l k_l T^{D_l}C_l
```

has rank at least $`r`$ and uniformly controlled nonzero singular values. In fact substitution into each minor polynomial gives distinct powers of $`T`$ for distinct surviving monomials by base expansion. An active matrix has a nonzero $`r`$-minor, so its pure degree-$`r`$ monomial survives in that minor. Every nonzero substituted polynomial has leading coefficient bounded below in magnitude, while all coefficients are bounded above in terms of the class and $`H`$. One sufficiently large $`T`$ makes all nonzero polynomials bounded away from zero. Apply the resulting lower minor bound at the actual rank and the upper matrix norm bound to bound the smallest nonzero singular value. The bounds can depend on $`T`$.

## The deletion

Choose $`M`$ points $`a_i`$ approaching a finite accumulation point from one side with distances decreasing at least eightfold, in that order. For unbounded $`A`$ without a finite accumulation point, any cover by finitely many translates requires some slope to vanish. In this case replace $`A`$ in the proof by an auxiliary bounded infinite sequence, since a zero slope also covers that sequence whenever $`E`$ is nonempty.

For a positive integer $`F`$ delete from the unit interval all $`z`$ with $`\|FT^{D_l}z\|<c`$ for at least one $`l`$, of total cost at most $`p`$. If the pattern survives with slope list $`v`$, the product of the tents on the $`K`$ translated images vanishes for each $`a_i`$. Expanding and discarding translation phases yields

```math
c^K/2\le\sum_{0<\|k\|_\infty\le H}\widehat{\psi^{\otimes K}}(k)|Z_k|,\qquad
Z_k=M^{-1}\sum_i e\left(Fa_i\sum_l k_lT^{D_l}v_l\right).
```

Take $`M`$ sufficiently large before choosing $`F`$. In the bilinear case take $`F`$ large enough that every $`F|a_i-a_j|\ge1`$ for distinct indices. For fixed $`k`$ the square integral of $`Z_k`$ is bounded by

```math
M^{-1}+\epsilon+2D(\epsilon)/M,
```

where $`D(\epsilon)`$ is the uniform shell count for $`C(k)`$, maximized over the finitely many $`k`$. Indeed the separate terms give weights of modulus one. For fixed $`i`$ the frequencies $`F|a_i-a_j|`$, $`j>i`$, lie between $`7/8`$ and one times $`F`$ times the $`i`$th distance to the limit. Shells for distinct first indices are disjoint. Only $`D(\epsilon)`$ first indices can meet exceptional shells. Weighted Cauchy–Schwarz in the tent inequality bounds the mass of surviving pairs by $`4c^{-2K}`$ times this second moment bound.

## A common localization for nonlinear phases

Fix a small $`\tau>0`$. Use disjoint grid cubes of side $`h=F^{-\gamma}`$ with $`1/(2+\alpha)<\gamma<1/2`$. Discard cubes of mass less than $`\tau h^s`$ or $`\tau h^t`$ in the respective input. Their aggregate loss is $`O(\tau)`$ by the covering bounds. After normalization and dilation by $`1/h`$ each retained restriction satisfies the original mass and plane estimates with constants enlarged in terms of $`\tau`$ and dimension only.

In each retained product box meeting the specified locus choose a point of that locus as Taylor center. Expand each $`\phi_l`$ there. Apart from functions of one variable block and an error $`O(h^{2+\alpha})`$, the phase is the mixed quadratic term with matrix $`C_l`$ at this same point. In the rescaled variables the mixed term acquires a factor $`h^2`$. For fixed $`H,T,M`$ and chosen points $`a_i`$, the error in each exponential of the square expansion is $`O(Fh^{2+\alpha})=o(1)`$ uniformly. At the same time $`Fh^2\to\infty`$, so all the rescaled pair frequencies eventually exceed one. Their shell separation is unchanged.

Apply the preceding second moment estimate on the **whole** normalized product box, using the same matrix for every frequency therein. This bounds the integral on its part of the locus by nonnegativity. Summing with the box masses gives a survival bound

```math
O(\tau)+4c^{-2K}\left(M^{-1}+\epsilon+2D_\tau(\epsilon)/M+o(1)\right).
```

Given a target mass, choose $`\tau`$, then $`\epsilon`$, then $`M`$, then $`F`$. The choices are uniform in the class since all input measures obey the prescribed bounds, and the covering estimate can be required below a fixed class-dependent radius. No conditional independence inside the locus was assumed.

Finally assign to each class infinitely many tests with summable positive costs of total less than $`\eta`$ over all classes, and target masses tending to zero along each class. The complement of the union of open holes in $`[0,1]`$ is compact and has the required measure. For each given list and inputs, the null conclusions on the countably many loci give the claimed result.
