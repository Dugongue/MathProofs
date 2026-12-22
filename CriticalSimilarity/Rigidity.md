# Critical bilinear oscillation and orthogonal flat pieces

For compactly supported probability measures $`\mu,\nu`$ on $`\mathbb R^r`$ write

```math
\mathcal B_\lambda=\sup_{|a|,|b|\le1}
\left|\iint e(\lambda x\cdot y)a(x)b(y)\,d\mu(x)d\nu(y)\right|,\qquad e(t)=\exp(2\pi i t).
```

Weights are measurable and may vary with frequency. Suppose $`\mu,\nu`$ satisfy upper Frostman bounds of respective exponents $`s,r-s`$ with $`0<s<r`$. Thus a ball of radius $`h`$ has mass at most $`Ch^s`$ for the first measure and $`Ch^{r-s}`$ for the second.

**Rigidity theorem.** The quantity $`\mathcal B_\lambda`$ tends to zero as $`|\lambda|\to\infty`$ unless $`s`$ is integral and the two measures charge affine planes of dimensions $`s,r-s`$ with orthogonal directions. Conversely such a pair prevents decay.

**Uniform version.** For each $`\epsilon>0`$ the number of dyadic shells $`2^j\le|\lambda|<2^{j+1}`$, $`j\ge0`$, with $`\mathcal B_\lambda>\epsilon`$ is uniformly bounded in either of the following cases.

* The distance from $`s`$ to the integers is bounded below by a positive constant.
* $`s`$ is integral and one of the measures, say $`\mu`$, satisfies the following estimate for every affine $`s`$-plane $`P`$, $`0<\tau\le1`$, $`0<R\le1`$, and every center $`z`$,

```math
\mu(B(z,R)\cap N_{\tau R}(P))\le C\tau^\kappa R^s,\qquad \kappa>0.
```

Here $`N_h`$ is the Euclidean $`h`$-neighborhood. The bound can depend on dimension, support radius, Frostman constants, $`\epsilon`$ and the stated separation or plane estimates. It bounds the number of shells rather than their locations. For broader context see [Backus, Leng and Tao](https://arxiv.org/abs/2302.11708) on quantitative fractal uncertainty under nonorthogonality. The proof here only assumes upper mass estimates for the qualitative conclusion.

## A progression at every resonant scale

Assume a shell admits such weights. The following reduction also works for the qualitative argument with any fixed positive threshold.

We use the standard Balog–Szemerédi–Gowers theorem and Freiman's theorem for torsion-free abelian groups in the following form. A finite $`D\subset\mathbb Z^r`$ with at least $`c|D|^3`$ solutions of $`a+b=c'+d`$ in $`D^4`$ has a subset of size $`\gg_c |D|`$ in a generalized arithmetic progression of bounded rank and box volume $`O_c(|D|)`$. Indeed the first theorem gives a subset of comparable size with bounded doubling, and the second gives the progression. We do not require uniqueness of the progression coordinates.

Write $`\sigma=s`$, $`\varepsilon=\epsilon`$ and fix the witnessing frequency and weights. Put $`M=\lceil C_0|\lambda|\rceil`$ and $`\delta=(M|\lambda|)^{-1/2}`$ with a sufficiently large fixed $`C_0`$. Round $`x,y`$ to $`\delta u,\delta v`$ for integer vectors $`u,v`$, using nearest points with fixed tie breaking. The error in the exponential is $`O(|\lambda|\delta)`$, less than $`\varepsilon/2`$ with this choice. The integer vectors have maximum norm less than $`M/8`$ by increasing $`C_0`$. The new phase is $`\pm u\cdot v/M`$.

Let $`p_u,q_v`$ be the two cell masses, and $`a_u,b_v`$ the integrals of the respective weights on the cells. Thus

```math

 |a_u|\le p_u\lesssim\delta^\sigma,\qquad
 |b_v|\le q_v\lesssim\delta^{r-\sigma}.

```

For $`F(v)=\sum_u a_u e(\pm u\cdot v/M)`$ we have $`\sum_v q_v|F(v)|\ge\varepsilon/2`$. Jensen's inequality and the bound on $`q_v`$ give

```math

 \sum_{v\in(\mathbb Z/M)^r}|F(v)|^4\gtrsim\delta^{-(r-\sigma)} .

```

By character orthogonality, division by $`M^r`$ and taking absolute values yield

```math

 \sum_{u_1+u_2=u_3+u_4}\prod_{i=1}^4 p_{u_i}\gtrsim\delta^\sigma .

```

The congruence is equality by the coordinate bounds, and $`M\asymp1/\delta`$.

Restrict to $`D=\{u:p_u\ge c_0\delta^\sigma\}`$ for sufficiently small fixed $`c_0>0`$. Terms with a light entry cost at most $`4c_0\delta^\sigma`$ by fixing the other three entries. Therefore $`D`$ has $`\gtrsim\delta^{-3\sigma}`$ additive quadruples and size comparable to $`\delta^{-\sigma}`$. Apply the two stated theorems and rescale. We obtain

```math

 P=z+\left\{\sum_{i=1}^k m_i v_i:0\le m_i<L_i,\ m_i\in\mathbb Z\right\},\qquad
 \prod_i L_i\lesssim\delta^{-\sigma}

```

with bounded $`k`$. There is a set $`U_\delta`$ of $`\mu`$-mass at least a fixed $`\kappa>0`$ covered by $`O(\delta^{-\sigma})`$ grid cells centered in $`P`$. We may omit side lengths one.

## How many coarser scales can overlap?

Fix this progression. For $`h\ge\delta`$ set

```math

 Q(h)=\#\{m\in\mathbb Z^k: |m_i|\le L_i,\ |Vm|\le h\},
 \qquad Vm=\sum_i m_i v_i ,

```

with Euclidean norm in the image. We claim

```math

 Q(h)\lesssim (h/\delta)^\sigma .
 \tag{3}

```

Choose a maximal $`3h`$-separated set in $`P`$, with one index per chosen point. Translates of the index set counted by $`Q(h)`$ by these indices are disjoint since their images lie in disjoint balls. They fit in an enlarged box of volume in lattice points at most $`4^k\prod L_i`$. Hence $`U_\delta`$ is covered by $`O(\delta^{-\sigma}/Q(h))`$ balls of radius $`O_r(h)`$. Frostman and the mass lower bound give (3).

Suppose $`U_\rho`$ from a coarser witness at mesh $`\rho\ge\delta`$ satisfies $`\mu(U_\rho\cap U_\delta)\ge\kappa^2/2`$. Some one of its $`O(\rho^{-\sigma})`$ cells captures $`\gtrsim\rho^\sigma`$ mass of $`U_\delta`$. Each fine cell has mass $`O(\delta^\sigma)`$, so $`\gtrsim(\rho/\delta)^\sigma`$ distinct fine centers lie within $`O_r(\rho)`$ of one another. Subtract the index of one of them. For a fixed sufficiently large $`C_r`$ this proves

```math

 Q(C_r\rho)\asymp(\rho/\delta)^\sigma .
 \tag{4}

```

## Integer slopes of the lattice count

As $`h`$ increases the real span $`W`$ of the counted lattice points is nested, so it takes at most $`k+1`$ values. On a range with fixed $`W`$ put $`m=\dim W`$, $`\Lambda=W\cap\mathbb Z^k`$ and

```math

 C_h=\{x\in W: |x_i|\le L_i,\ |Vx|\le h\}.

```

Then $`Q(h)`$ is comparable, up to constants depending only on $`k`$, to $`\operatorname{vol}_W(C_h)/\operatorname{covol}(\Lambda)`$. For the lower bound average the lattice count in translates of $`C_h/2`$ over a fundamental domain and difference from any one point in a maximizing translate. For the upper bound choose $`m`$ independent lattice points in $`C_h`$. Their centered fundamental parallelepiped lies in $`(m/2)C_h`$. Within each coset of their sublattice, its translates about counted points have disjoint interiors and lie in $`(1+m/2)C_h`$. Summing over cosets gives the bound. In dimension zero the count is one.

Use the Euclidean structure $`\sum_i x_i^2/L_i^2`$ on $`W`$. The index box section is between its unit ball and the ball of radius $`\sqrt{k}`$. In singular vector coordinates for $`V|_W`$ in this metric, let $`\gamma_i`$ be the positive singular values. The intersection of the box section with $`|Vx|\le h`$ has volume comparable to

```math

 C_W\prod_i\min(1,h/\gamma_i),

```

where $`C_W`$ is independent of $`h`$. Indeed take a rectangular box with these half-lengths and half-length one in kernel directions. Enlarging or shrinking by a dimension-dependent constant sandwiches the intersection, and the change of volume element is fixed.

On each of boundedly many intervals, therefore, $`Q(h)`$ is comparable to $`C h^j`$ for some integer $`0\le j\le r`$ with fixed comparison factors.

## From saturation to planes

Call a radius saturated if it satisfies the comparison in (4) with fixed constants, allowing the overlap threshold there to be reduced to $`\kappa^2/3`$. In the progression argument $`\kappa`$ denotes the lower mass bound for a witness, independent of the exponent in the plane estimate, which we denote below by $`\kappa_0`$. Count radii with bounded multiplicity per dyadic scale, as holds for the radii $`C_r\rho`$ from one witness per shell. On an interval of exponent $`j\ne s`$ the number of saturated scales is bounded in terms of the comparison constants and $`|j-s|^{-1}`$.

For $`j=s`$ consider two saturated radii $`h<R`$ in the same interval. Split intervals at all singular values and span changes, treating breakpoints as singleton intervals. We claim a fixed positive mass is carried by at most $`O(R^{-s})`$ balls of radius $`R`$, within each of which the selected points are within $`O(h)`$ of an affine $`s`$-plane. We may take $`R\le1`$ by ignoring boundedly many initial shells. The interesting case has $`R/h`$ large.

Indeed $`Q(R/16)\gtrsim Q(R)`$. Cover the symmetric convex body defining $`Q(R)`$ by boundedly many translates of its $`1/32`$ dilate, using a maximal separated set in its own norm and volume comparison. Within each translate subtract one lattice point from all others. All differences are counted at $`R/16`$. Now use the disjoint index translates argument at $`R/16`$ and saturation at $`R`$. It gives at most $`O(R^{-s})`$ clusters of centers of diameter below $`R`$, with room for the $`O_r(\delta)`$ cell radii since $`h\gtrsim\delta`$.

Within a cluster each index difference belongs to $`C_R`$. In the scaled Euclidean norm its length is at most $`\sqrt{k}`$. Exactly $`s`$ singular values exceed $`R`$ and every other one is at most $`h`$, since the same span and singular-value interval apply at both ends. Thus the differences of image points lie within $`\sqrt{k}h`$ of the span of the $`s`$ corresponding left singular vectors. Adding the cell radii proves the claim.

With the plane estimate, the covered mass is at most $`O((h/R)^{\kappa_0})`$. Thus $`R/h`$ stays bounded and each interval contributes only boundedly many dyadic scales. This completes the scale count in both uniform cases. Indeed for each fine witness only boundedly many coarser ones have overlap at least $`\kappa^2/3`$. For $`J`$ witnesses the sum of pairwise overlaps is at least $`\kappa^2 J^2`$ by Cauchy–Schwarz and at most $`O(J)+\kappa^2 J^2/3`$ by the count.

## The qualitative integer case

Suppose infinitely many distinct shells resonate at a fixed threshold. The first input must charge an affine $`s`$-plane. To see this, select witnesses at decreasing meshes with indicators converging weakly in $`L^2(\mu)`$ to $`f`$. Then $`\int f\,d\mu\ge\kappa`$, so $`\langle\mathbf1_{U_i},f\rangle`$ tends to $`\|f\|_2^2\ge\kappa^2`$. Discard an initial segment and thin recursively so that every pair of selected witnesses has overlap at least $`\kappa^2/3`$. The finitely many earlier constraints at each step follow from weak convergence.

For each fine witness, label all preceding radii $`C_r\rho`$ by their interval numbers in decreasing order of radius, including the associated integer exponents as separate data. The number of intervals is uniformly bounded. Pass to a diagonal subsequence of fine witnesses on which the data for each fixed preceding radius eventually stabilize. The limiting interval numbers are nondecreasing and bounded, hence constant on a tail. Its exponent must equal $`s`$ since other exponents allow only boundedly many saturated dyadic scales.

Fix a radius $`R`$ on this tail and choose successively smaller radii $`h`$ from it. For each pair choose a sufficiently fine witness where the two interval numbers agree. The cluster argument supplies a tube of width $`O(h)`$ about an affine $`s`$-plane with mass bounded below by a positive constant depending on $`R`$ alone and the fixed data. Planes meeting a fixed compact ball form a compact family, parametrized by their directions and closest points to the origin. Along a convergent subsequence the tubes inside the support eventually lie in every fixed neighborhood of the limiting plane. Continuity from above gives positive mass on that plane.

The same argument applies to the second measure. To pair the planes correctly, decompose each measure into its restrictions to all charged planes of the specified dimension and a remainder. There are at most countably many such planes since distinct ones intersect in a lower-dimensional set of zero mass by the Frostman bound. Ignore zero terms and normalize the others. Any pairing with a remainder tends to zero by the just-proved necessity applied to that pairing. On charged planes the restricted measures have bounded densities with respect to plane volume by the ball bounds. If their directions are not orthogonal, choose orthonormal coordinates with a nonzero coefficient of $`x_1y_1`$ in the restricted phase. For each fixed choice of the other coordinates, the pure terms in $`x_1,y_1`$ are absorbed into the weights. Plancherel and Cauchy–Schwarz give $`O(|\lambda|^{-1/2})`$ uniformly in those weights, using bounded densities and compact support. Integrating the remaining coordinates and truncating the countable decompositions proves decay in the absence of an orthogonal pair.

On an orthogonal pair the phase separates as a sum of functions of the two variables. Restrict the weights to the planes and cancel the two phases. The product of their masses is a positive lower bound at every frequency, proving the converse.
