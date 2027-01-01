# Three numbers at one unknown instant

Start with a countable menu of preparations. Each preparation is a probability distribution on finitely many unit vectors, interpreted as initial velocities by a common linear map. At an unknown time a sensor measures the mean vertical velocity and two time derivatives. The **three numbers can be mixed up and even the derivative orders forgotten**. They determine the second moment of the preparation and the time.

Two numbers cannot do this in general, even if their labels are kept. The obstruction applies to arbitrary smooth, possibly nonlinear processing of any finite number of derivatives. The proof uses the geometry of the differential relations among successive derivatives.

## 1. The sharp count

Let $B$ be the weak unit ball of real $\ell^2$. Use a real linear family $L$ of horizontal solenoidal initial velocities on $\mathbb R^3$, small in $H^{1/2}$ and bounded into Fourier $L^2$ with every exponential weight $e^{n|\xi|}$. The equations are unforced incompressible Navier–Stokes with viscosity one. Write $u_x$ for the global solution from $Lx$. Put

$$
F_\mu(t)=\int u_{x,3}(t,0)\,d\mu(x),\qquad
X_\mu=\int x\otimes x\,d\mu(x).
$$

**Theorem 1.** Given any countable collection of finitely supported probability laws on the unit sphere, one may choose $L$ so that for every law in the collection, every $t>0$ and every three distinct nonnegative integers $i,j,k$, the multiset

$$
\{F_\mu^{(i)}(t),F_\mu^{(j)}(t),F_\mu^{(k)}(t)\}
\tag{1}
$$

determines $(X_\mu,t)$ within this model. Order zero means the value. Neither the orders nor their assignment have to be given. The observation point can even be chosen separately for each number from a prescribed countable set, with its label lost. We make no claim of recovering the orders or sites.

The family can be chosen spatially entire, arbitrarily small in any prescribed finite set of exponential norms, with the same radial energy spectrum for all unit inputs and a positive scaled isometry for kinetic norm. We may require at the same time that the whole scalar trace at the origin separates **all** probability measures on $B$, as in [Entire initial velocities, §1](../UniversalSampling/Entire.md).

For example include every finite algebraic probability law on finitely supported algebraic unit vectors. There is no advance dimension, rank or atom bound. Any subcollection on which the second moment is injective can be recovered in full.

**Theorem 2.** Suppose the full scalar trace separates all probabilities on $B$. Even on the following much smaller countable collection, no two smooth finite-order channels at one unknown instant suffice for the second moment on any open interval of positive times. Fix pairwise orthogonal unit vectors $v_i$, and take all finite rational mixtures of the symmetric laws on $\{v_i,-v_i\}$. The $v_i$ may have disjoint supports and be copies of a single column of the matrix (4) in [Three coordinates](Rank.md), with exactly three nonzero entries.

By two channels we mean any smooth function with values in $\mathbb R^2$ of

$$
(t,F_\mu(t),F_\mu'(t),\ldots,F_\mu^{(m)}(t))
\tag{2}
$$

for any fixed $m$, defined on an open neighborhood of these data for the real mixtures. The channels can include the time itself. The ambiguity obtained is between **different second moments**. This is a sharp result within the class of families retaining full trace separation. It concerns smooth finite-order channels and exact readings.

## 2. Differentiating the remote pressure response

We use [Unlabelled sampling, §§2–4](../UnlabelledSampling/Blind.md), abbreviated U. We explain the extra uniformity needed for derivatives and the change from independent input vectors to second moments.

At any bounded-frequency starting map fix a background solution $u$ from one input. Let $f$ be a real horizontal solenoidal Schwartz field supported in a fresh open annulus in Fourier space. Translate it by $R e_3$ to get $f_R$. Write $v_R$ for the coefficient of $\lambda^2$ in the solution from $u(0)+\lambda f_R$. By U, (3), at a fixed observation point $z$,

$$
R^4 v_{R,3}(t,z)\longrightarrow
\kappa\left(
\int_0^t A_f(s)\,ds-
\partial_3u_3(t,z)\int_0^t(t-s) A_f(s)\,ds\right),
\quad A_f(s)=\|e^{s\Delta} f\|_2^2,\quad \kappa=3/(4\pi).
\tag{3}
$$

For translations $R,S$ tending to infinity with $S/R\ge2$, the mixed quadratic term multiplied by $R^2S^2$ tends to zero by U, (5). Both statements persist after any fixed number of time differentiations on compact positive time intervals.

Indeed the scaled holomorphic functions on the left and in the mixed estimate are locally bounded in an open sector about the positive axis. To check this use the mild formulas of U along rays, say $|\arg t|<\pi/6$, on each bounded segment. The background is uniformly bounded in space there. Near zero this follows by the short-time Sobolev contraction along the rays with the same integrable derivative cost, and away from zero by the Fourier estimate of [Entire, §2](../UniversalSampling/Entire.md). The free translated heat flow is bounded by a constant times $(1+|y-Re_3|)^{-4}$ by integration by parts on its Fourier support. The kernel of the projected heat derivative satisfies the same bound $C(\sqrt{|t|}+|y|)^{-4}$ as in U. For the pressure term integrate the third derivatives of the complex heat kernel at $t+s$ for real $s\ge0$, bounded by

$$
C(|t|+s)^{-3}\exp(-c|y|^2/(|t|+s)).
$$

This integral represents the required kernel by the Fourier transform. The ordinary first derivative satisfies the bound directly. Thus the absolute convolution estimate U, (4), its Volterra iteration and its product estimate (5) apply unchanged with $|t|$. After scaling this gives the claimed local boundedness at the sensor. Normal convergence follows from the real limits and holomorphic uniqueness by the normal family theorem, and differentiation follows by Cauchy's formula.

## 3. Why different orders cannot cancel

Compare two triples after fixing a proposed matching, laws $\mu,\nu$, and times $t,t'$. Suppose $(X_\mu,t)\ne(X_\nu,t')$. Let $c$ be any nonzero real vector of three coefficients. Apply its linear combination to the three differences. Perturb $L$ in directions $x\mapsto\langle h,x\rangle f_R$ with a common input vector $h$.

Consider the limit in (3) for this combination, divided by $\kappa$, as a linear functional of $A_f$. It is a compactly supported distribution in $s$. At the largest derivative order $d$ used with nonzero coefficient on either side, the first term of (3) contributes the endpoint functional $A_f^{(d-1)}(t)$ for $d\ge1$, or integration up to the endpoint for $d=0$. Its multiplier on the first side is the corresponding coefficient times $\langle h,X_\mu h\rangle$. The second side has the negative counterpart. Within each side an order appears at most once. The second term of (3) has one extra integration. By Leibniz's rule its endpoint derivatives have order at most $d-2$ and for $d=0$ its density is continuous at the positive endpoint. The other sensor sites make no difference to the leading term.

If the times differ, select an endpoint with maximal order and choose $h$ with positive quadratic form there. The other endpoint contributes no singularity there. If the times agree, the coefficient at this order is the quadratic form of a nontrivial linear combination of $X_\mu,X_\nu$. These operators are different and both have trace one, hence linearly independent. Choose $h$ making this form nonzero. In both cases the limiting distribution is nonzero, using the jump of the density when $d=0$.

Some $f$ in the fresh annulus detects this distribution. Otherwise concentrate the squared Fourier mass of $f$ in shrinking opposite balls at radius $r$ with unit total kinetic norm, using horizontal perpendiculars away from the vertical axis. Then $A_f$ tends in each finite smooth norm on bounded intervals to $e^{-2r^2s}$. The distribution's Laplace transform would vanish on an open interval. It is entire by compact support and hence vanishes identically. This forces the distribution to vanish, for instance by approximating smooth functions in the required finite derivative norm on a compact interval by polynomials, integrating approximations to the highest derivative.

For the chosen $h,f$ take as many translations $R_i=2^i R$ as desired, scaling each direction by $R_i^2$. The Hessian matrices tend to a nonzero scalar diagonal matrix by §2. This proves arbitrarily high rank for every nonzero scalar combination of rows.

## 4. Eliminating all coincidences

For each fixed pair of laws, lists of orders, assignments of sites and matching, exhaust the relevant time pairs by compact patches in $(0,\infty)^2$. When the second moments agree omit the diagonal and stay at distance at least $1/n$ from it in the exhaustion. There are two real parameters and three equations.

For clarity the perturbation argument U, §4 works as follows. Truncate a starting map at a large frequency and take fresh annular variations as above. Choose a finite-dimensional common span on which the Hessian rank of every unit scalar combination stays at least five, by compactness of the patch times the coefficient sphere and nonzero minors. The same holds in a small perturbation box by continuity. In perturbation coordinates $b\in\mathbb R^M$, if the three rows have dependent differentials, some unit combination has zero gradient in $b$. Five gradient equations solve for five coordinates of $b$ locally, with only two times and two sphere coordinates as additional parameters. So their projection to the box is null by countably many Lipschitz charts of dimension at most $M-1$. At the remaining zeros the three original equations solve for three coordinates, with two extra time variables, again a null projection. Parameter regularity follows from positive-time holomorphy and the locally convergent small-data series.

An arbitrarily small variation therefore avoids every coincidence on the patch. It can be completed to preserve the radial spectrum by U, (7). The angular isometry there is placed in two unused latitude bands, which one can reserve when choosing the probes. At fixed bounded frequency support the added modes converge weakly to zero uniformly on the parameter ball. The resulting readings converge to those before completion by finite-product approximation of the bounded Fourier kernels and a uniform tail bound. The convergence holds for the derivatives too by local holomorphic boundedness and Cauchy's formula. Thus the strict positive minimum of the norm of the difference vector persists.

Absence of coincidences on the patch is open by continuity. Intersect these countably many open dense sets in the Baire space of U, §2. We may include the generic full trace conditions there, including [Clock speeds, §1](../Clockless/Speed.md). This proves Theorem 1.

The proof also permits a countable menu of triples of constant real linear combinations of derivatives. Require the three coefficient lists in each triple to be linearly independent, allowing the menu choice and matching to be unknown. Indeed after combining the rows each side gives a nonzero polynomial in differentiation. Use the largest order remaining on either side. Here all orders on a given side should be taken at the same site so cancellation of higher terms is exact.

## 5. Why two smooth channels fail

Write $f_i$ for the trace of the symmetric preparation on $\{v_i,-v_i\}$. The differences $f_i-f_0$, $i\ge1$, are linearly independent on any open interval. Indeed analyticity extends a dependence to all positive times. Splitting a signed combination of the laws of total mass zero into its positive and negative parts would contradict full trace separation, since the supports are disjoint.

Let $m$ be the order in (2). Use $m+2$ independent differences. Their Wronskian is nonzero at some time in the proposed interval. To recall the analytic argument, at any interior point row-reduce the Taylor series to distinct vanishing orders. The first term of the Wronskian is a nonzero multiple of the Vandermonde in those orders, by the monic falling-factorial polynomials. On a smaller interval the matrix stays invertible.

For real weights interior to this finite simplex the map taking time and weights to

$$
(t,y_0,\ldots,y_m,y_{m+1}),\qquad y_i=F_\mu^{(i)}(t),
$$

therefore has open image and smooth local inverse. Restrict to a small open product box in this image. Write $\Phi(t,y_0,\ldots,y_m)$ for the two proposed channels. At a given base point $p=(t,y_0,\ldots,y_m)$ the possible instantaneous tangent vectors of the output, obtained by choosing the last coordinate $b=y_{m+1}$, are

$$
d\Phi_p(D+b Z),\qquad
D=\partial_t+\sum_{i=0}^{m-1}y_{i+1}\partial_{y_i},
\qquad Z=\partial_{y_m}.
\tag{4}
$$

The fields $D,Z$ and their brackets span the entire tangent space. Indeed $[\partial_{y_i},D]=\partial_{y_{i-1}}$ for $1\le i\le m$, and $D$ supplies the time direction.

Suppose first that $\Phi$ has rank two somewhere. Work in an open submersion patch. We claim there are two lifts of a common output with nonparallel tangent vectors (4). Otherwise, choose a lift where the tangent is nonzero. Such a lift exists, since if all vanished then $D,Z$ and their brackets would annihilate both outputs, contradicting rank two. Locally choose a smooth section of $\Phi$ through this base point, keeping its $b$ fixed. Its tangent assignment (4) defines a nonvanishing smooth vector field on an output neighborhood. By the supposed parallelism, (4) everywhere over that neighborhood lies in its line. Varying $b$ shows that $d\Phi(D)$ and $d\Phi(Z)$ both lie in that line. Straighten the nonvanishing output field locally and pull back its transverse coordinate. The pullback has nonzero differential by submersion, but $D,Z$ and hence all their brackets annihilate it. This contradiction proves the claim.

At these two lifts choose the corresponding real weights. The equality of outputs at their respective times is transverse in the two time variables by (4). The implicit function theorem preserves equality at nearby times under **independent** small perturbations of both weight vectors. Choose distinct rational weight vectors there. Their second moments differ since the projections onto $v_i$ recover the weights.

If the maximal rank is one, restrict to a constant-rank patch with image in a smooth arc. Again some tangent in (4) is nonzero by the bracket argument. Use a local coordinate on the arc. Holding the output value fixed, solve for time under arbitrary sufficiently small perturbations of the weights by the implicit function theorem. Two distinct rational choices again suffice. Rank zero gives a locally constant output. This proves Theorem 2.

## 6. From one instant to a graph invariant

For each graph allow a center which is uniform on a full real orthonormal basis built from signed row and column permutations of the single four-by-four matrix (4) of [Three coordinates](Rank.md) in dimension $D$. At each vertex use a uniform law on $r$ members of such a basis, allowing the basis and block decomposition to change. Include each sign with equal probability in each law. All preparations are on the unit sphere and have zero first moment. Their second moments are $I_D/D$ and $P_i/r$ for rank-$r$ projections $P_i$.

Use (1) once for each law, with arbitrary unrelated positive observation times. This determines every one of these matrices in the common coordinate space. The distance on the recovered matrices is half trace norm. Its value on each center-vertex pair is $1-r/D$ by diagonalization. An edge has distance one exactly when $P_i P_j=0$, since the positive spectral test of the difference must accept the first state with certainty and reject the second with certainty.

Consequently the radius infimum under perfect edge distinguishability is $1-1/h_C(G)$, where $h_C$ is the infimum of $D/r$ under this block rule and exact edge orthogonality. For each rational $q>2$ and every nested pair $A\subseteq B$ of enumerable and $\Pi^0_2$ predicates, the graphs in [Three coordinates, Theorem 1](Rank.md) have complementary Lovász number $q$, attain radius $1-1/q$ precisely on $A$, and have that infimum precisely on $B$. All dimensions use the same family and the same three-number rule. The two-channel lower bound in §5 is for the broader rational mixture problem. The radius is measured on recovered moments and there is no assertion of numerical stability.

**One fixed menu, two different thresholds.** Keep exactly this matrix for every experiment. The larger menu of all finite rational distributions on its columns with independent uniform sign includes the hard family of §5 by taking disjoint blocks. It also contains every witness just used, and every pair of distributions on two fixed orthogonal columns mixed with the fair-bit probabilities of [Unverified lists, §1](Lists.md). In this last case the mixing probability is recovered by testing the second moment on the first column. Hence the same three readings at an unknown instant identify the count equivalence class in that proof. The list criterion concerns the finite descriptions of the preparations.

A useful distinction is that the dimension of the block pattern is fixed while the number of blocks is unrestricted. There is **no computable upper bound** in graph order and precision $k$ for the number of blocks needed to get within $2^{-k}$ of the stated radius, even if the bound is required only on graphs from the totality family having that infimum. Otherwise at each $k$ exhaust the finitely many choices up to the bound. Requiring a successful choice at every $k$ would give a co-enumerable test for totality. The same argument shows that one cannot bound the number of nonzero moment eigenvalues on the center in terms of those two integers. Three scalar readings per law suffice simultaneously at every precision.
