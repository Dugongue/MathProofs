# The exact cost of observing an unknown finite mixture

Suppose an initial state ranges over a compact metric space $K$ of covering dimension at most $d$. An unknown probability law on $K$ has at most $s$ atoms, with arbitrary real probabilities and unknown locations. How many scalar observations are needed to identify it?

The sharp worst-case answer is

$$
N(d,s)=2s(d+1)-1.
$$

The lower bound holds even for arbitrary continuous functions **of the law**, with no linearity assumption. The upper bound needs only the mean vertical velocity at the origin of an unforced three-dimensional Navier–Stokes flow, measured at prescribed times. All the initial fields are horizontal. They have identical radial energy spectra and the linear heat signal vanishes. We may even cancel every moment of the initial field below an arbitrarily prescribed order before observing.

Two issues matter here. The choice of how states are represented by fields is part of the upper bound. And a single family of fields works for every compact space, by permitting different subsets of its coordinates. We first prove the dimension theorem. Sections 4–7 prove a stronger realization theorem that turns arbitrary continuous tests into exact velocity observations.

## 1. Statements

Write $\mathcal P_s(K)$ for the probability laws with at most $s$ atoms, with the weak topology. This space is compact as the image of $K^s$ times the closed simplex of weights. Suppose $d\ge0$, $s\ge1$ are integers.

**Theorem A.** For every $K$ as above, one can choose any finite number $h$ of continuous tests on $K$ so that the integrals of **any** $N(d,s)$ of them determine each law in $\mathcal P_s(K)$. This works simultaneously for all $s$ for which $N(d,s)\le h$. For a single compact $K_d$ of dimension $d$ independent of $s$, no continuous map from $\mathcal P_s(K_d)$ to $\mathbb R^{N(d,s)-1}$ is injective.

Consequently the exact worst-case cost with up to $e$ arbitrary scalar errors and $b$ known erasures is

$$
N(d,s)+2e+b .
\tag{1}
$$

Errors here are arbitrary replacements in a bounded number of positions. This does not model small errors in every position.

**Theorem B.** Specify any countable set of positive times, such as all positive rational times. One fixed linear family of horizontal solenoidal fields on $\mathbb R^3$ realizes the following for **every finite list of distinct times** from that set. The initial fields extend holomorphically to $\mathbb C^3$. The family is arbitrarily small on the parameter unit ball in any prescribed finite set of Sobolev norms and is a positive multiple of an isometry in kinetic norm. The unforced viscosity-one flows are global and regular at positive times.

For any compact metric space $K$ and any continuous map $F:K\to\mathbb R^h$, choose a subset of the coordinates of the family. Among unit inputs supported there, require the vertical velocity at the origin to be $O(t^{-2})$ at infinity, and orient by a designated positive coordinate. The entire resulting space of inputs is a copy of $K$. On this copy the vector of vertical velocities at the $h$ listed times is exactly

$$
c+\delta F(x),\qquad \delta>0 ,
\tag{2}
$$

for a fixed vector $c$ and scalar $\delta$. They may depend on the experiment but are independent of $x$. Hence averaging implements the tests of Theorem A. The representation of $K$ may depend on the finite schedule and chosen tests. It is independent of which readings survive, the unknown law and its support size.

There is also a version for each $m\ge2$ using a fixed pair of randomized preparations of each such input. In this version take a difference of the two means as one scalar test. The two initial laws agree on all moments of orders less than $m$, even conditional on $x$, and (2) holds for the differences. For any two different mixing laws on $K$, the corresponding signed contrasts first differ in moment order **exactly** $m$. The same sequence of fields works for all orders. The decay test and orientation specify the underlying inputs. The auxiliary preparations are unrestricted unit inputs to the same flow family.

The selected copy may depend on the order. More strongly, **any finite list of orders can be used together on one copy** with arbitrary tests assigned separately to each order. One can include ordinary readings, counted as order one. At a given order one can also replace distinct times by linearly independent compactly supported finite signed time measures in $(0,\infty)$ from a prescribed countable list. In particular the tests can use overlapping time averages. A test is the integral of the response against its assigned measure.

The very same family identifies arbitrary input laws on the parameter ball from every infinite sequence of positive times tending to zero, even modulo errors smaller than every power of time. It can satisfy the simultaneous countable-alphabet and algebraic-input assertions of [Entire, Theorem 2](Entire.md) as well. These last statements use the ordinary mean record.

**Theorem C.** There is also a choice of representation of each $K$ independent of the times, for which almost every $N(d,s)$-tuple in any positive window suffices. One can take a single Cantor set of times in that window such that every choice of $N(d,s)$ distinct times from it suffices. This holds simultaneously for all $s$ and all the indicated orders, including ordinary readings. This conclusion uses a generic choice of times in place of the prescribed finite list in Theorem B.

In all three statements the inverse of a continuous identifying vector on $\mathcal P_s(K)$ is continuous on its image by compactness. There is no uniform conditioning estimate across these constructions.

## 2. Achieving the bound by affine independence

Fix $s$, put $n=N(d,s)$ and consider $C(K,\mathbb R^n)$ with its uniform norm. To distinguish all pairs of laws it suffices to separate, for each positive integer $j$, the compact set of pairs admitting representations on two lists of at most $s$ points with every cross distance at least $1/j$. Indeed for two different finitely supported laws subtract their common mass at each point and renormalize the two remainders by their common total. Equality of integrals would persist, and the remaining finite supports are disjoint.

Separation on such a compact set is open. For density start with any continuous map. Take a finite open cover of mesh below $1/j$ on which the map has arbitrarily small oscillation. Refine to a finite open cover of multiplicity at most $d+1$ and take a subordinate partition of unity. Assign each member a vector close to the value at one of its points, in general affine position. This is possible because each new vector need avoid only finitely many proper affine spans. Taking their partition-weighted sum approximates the given map uniformly.

Each integral over a law in question is a convex combination of at most $s(d+1)$ assigned vectors. For two cross-separated supports the two lists of active cover members are disjoint. The total number of vectors is at most $2s(d+1)=n+1$, so affine independence precludes equality. This proves density. Baire's theorem and the open coordinate projections from $C(K,\mathbb R^h)$ now give simultaneous identification for all requested sublists and support sizes. The same argument works for countably many tests with the product topology.

## 3. A lower bound even for nonlinear observations

Use the $d$-skeleton $P$ of a simplex on $2d+3$ vertices, namely probability vectors with at most $d+1$ nonzero coordinates. Let $K_d$ consist of countably many disjoint copies of $P$ converging to a single extra point, the one-point compactification of their topological sum. It has dimension $d$ since one cover member covers the tail and the finitely many remaining clopen copies have dimension $d$.

Fix $s$ copies. Put $n=2s(d+1)-1$. In each of $s$ blocks take a vector $z_i\in\mathbb R^{2d+3}$ with coordinate sum zero. The unit sphere of the direct sum is $S^n$. Subtract the median from every coordinate of each block, and split the result into its positive and negative parts $p_i,q_i$, both nonnegative. Each has at most $d+1$ positive entries. Negating $z$ exchanges the two lists. They cannot all vanish, since a constant block of sum zero vanishes.

Let $a_i,b_i$ be their respective coordinate sums, $a=\sum_i a_i$, $b=\sum_i b_i$. When $a>0$ form the law $\mu_+$ with mass $a_i/a$ at $p_i/a_i$ in copy $i$, skipping zero masses. Define $\mu_-$ similarly. The laws are continuous wherever defined, as seen by testing against continuous functions. When both exist their supports are disjoint, since in any shared copy the two barycentric coordinate supports are disjoint.

For a proposed continuous map $G\colon\mathcal P_s(K_d)\to\mathbb R^{n-1}$ form the odd map

$$
z\longmapsto (a-b,\ aG(\mu_+)-bG(\mu_-))\in\mathbb R^n .
$$

Terms with zero prefactor are defined as zero. Boundedness of $G$ gives continuity there. Borsuk–Ulam gives a zero, at which $a=b>0$ and the two distinct laws have equal images. This median argument is a direct form of the deleted-join obstruction for a self-dual simplex skeleton, related to [Bier's sphere construction](https://arxiv.org/abs/1002.1211).

For (1), two noiseless answer lists must differ in more than $2e+b$ positions. Otherwise erase up to $b$ differing positions and split the remaining differences into two sets of size at most $e$ to make the received lists identical. Thus after dropping any $2e+b$ positions the remaining map must be injective. With too few positions even to drop that many, ambiguity is immediate. Conversely the upper construction gives the required distance, proving (1). For clean data the continuous lower bound also applies to adaptive questioning whenever the final transcript is a continuous function of the law.

## 4. Selecting compact spaces with differentiable coordinates

Let $Q=[-1,1]^{\mathbb N}$ with metric $\sum_i2^{-i}|z_i-z_i'|$. We need a Lipschitz encoding $X:Q\to E$ into the unit sphere of real $\ell^2$ which is differentiable in any finite set of interior variables with continuous derivatives, and whose derivatives in the first $h$ variables are independent at zero for every $h$. We also require that

* every closed subset of $Q$ is selectable on the image by deleting coordinates,
* the entire image is given by countably many finite-coordinate homogeneous quadratics on the unit sphere with a positive constant coordinate,
* the barycenter of $X$ determines every probability law on $Q$.

The square-root closure in [the original compact-space construction, §5](../OneCubicAndOneSensor/Sensor.md) is inconvenient for derivatives. Instead we force boundedness of characters by the growth of powers.

Take a countable unital rational algebra $\mathcal A$ of smooth cylinder functions generated by the coordinate functions and nonnegative smooth bumps positive exactly on basic rational open boxes relative to $Q$. Include enough boxes to form a basis. Write $L_f$ for a Lipschitz bound in the displayed metric, finite by dependence on finitely many coordinates. Use a coordinate with weight $w_f>0$ for each distinct $f$, chosen with

$$
\sum_f w_f^2(1+\|f\|_\infty+L_f)^2<\infty .
$$

Moreover for every $g\in\mathcal A$ with $\|g\|_\infty\le1$ arrange $w_{g^n}\ge c_g n^{-3}$ for $n\ge1$, with $c_g>0$. Indeed take the maximum, or supremum, with these additional lower bounds. Their total additional squared cost is bounded by the sum over $g,n$ of $c_g^2 n^{-6}(2+nL_g)^2$, finite for suitably small $c_g$.

Use $X(z)=(w_f f(z))_f/D(z)$ where $D$ is the norm of the numerator. It is bounded below by $w_1$. The estimates give the asserted Lipschitz and differentiation properties by uniform convergence of the tails in Hilbert norm. The ratios to the constant coordinate recover the original variables up to fixed factors, proving derivative independence as well as injectivity. Barycenters recover all integrals of $f/D$. Polynomial density on the cube gives the measure divided by $D$, hence the measure itself.

For $y_f=x_f/w_f$ impose

$$
y_1(y_{f+g}-y_f-y_g)=0,\qquad y_1 y_{fg}=y_f y_g .
$$

A zero constant coordinate forces all coordinates to vanish by the square equations. Otherwise $\chi(f)=y_f/y_1$ is a unital rational character. For $\|g\|_\infty\le1$ the numbers $w_{g^n}|\chi(g)|^n$ are bounded, forcing $|\chi(g)|\le1$. Scaling by rational bounds yields $|\chi(f)|\le\|f\|_\infty$. Hence the character is evaluation on $Q$, by polynomial density and the bounds on the coordinate functions. Normalization with $x_1>0$ gives exactly $X$. For a closed subset delete all bump coordinates vanishing on it. Each point outside is detected by one deleted bump. The argument also covers the empty space.

Enlarge $E$ by disjoint auxiliary coordinate spaces for the paired experiments below. Add the squares of all auxiliary coordinates to the list of equations. All preparations use the same initial-field map. The equations constrain only the base inputs.

## 5. The response required of the fluid

For a linear field map $L$ write $v_x(t)$ for the vertical velocity at the origin from $Lx$. The ordinary response is $v_{X(z)}$. For order $m\ge2$ use the construction of [One time, every order, §2](../ContrastThresholds/Windows.md). Explicitly choose orthogonal pairs of copies in the auxiliary space for each slot and each $m$. The first $m-1$ slots have fixed unit vectors $a_i$ and the last has $a_m=X(z)$. For $b\in\{0,1\}^m$ use the unit coefficient vector

$$
Y_b(z)=m^{-1/2}\sum_{i=1}^m a_i^{b_i},
$$

where the superscript selects a copy. Take the uniform average over even strings minus that over odd strings. Denote this response by $V_m(z,t)$ and the ordinary one by $V_1(z,t)$. Writing $D_i a_i=a_i^0-a_i^1$, the signed input measure annihilates moments below $m$ and its order-$m$ polynomial is

$$
2^{1-m}m!\,m^{-m/2}\prod_{i=1}^m\langle D_i a_i,u\rangle .
\tag{3}
$$

Indeed a term missing a bit cancels. Each surviving term uses every bit once. Mixing over $z$ leaves just the last factor averaged, so §4 proves the first-discrepancy claim. The coefficient-space assertion passes to actual initial fields since $L$ will be a scaled isometry in kinetic norm.

Let a schedule have $h$ rows $(m_i,\sigma_i)$, with $m_i$ a positive integer and $\sigma_i$ a prescribed time measure, including point masses at prescribed times. Within each order the assigned measures must be linearly independent. There are only countably many schedules. We will arrange for every schedule

$$
\det\left[\int\partial_{z_j}V_{m_i}(0,t)\,d\sigma_i(t)\right]_{1\le i,j\le h}\ne0 .
\tag{4}
$$

In addition the given quadratics must be equivalent to the late decay test and the full time record must identify all input laws. We give the details because neither law identification on a window nor generic sampling by itself would give (4) at prescribed times.

## 6. Realizing the derivatives at prescribed times

Use the homogeneous expansion of [Law, §§2 and 4](../ContrastThresholds/Law.md), with $U_p$ the term of degree $p$ in the initial velocity. Fix one requirement (4). Consider first its rows of a single order $m$. Put $p=m$ for a paired response and $p=2$ for an ordinary response. The leading possible homogeneous term in each entry of these rows is of degree $p$ in $L$. Before time integration it is a fixed nonzero multiple of the vertical component of the symmetric $p$-linear form of $U_p$ on the images by $L$ of

$$
A_1,\ldots,A_{p-1},B_j .
\tag{5}
$$

In the ordinary case these vectors are $X(0),\partial_j X(0)$. In the paired case they are $D_i a_i$ for $i<m$ and $D_m\partial_j X(0)$, by the same expansion as (3). All $p-1+h$ vectors together are independent by §4 and orthogonality. Different orders use mutually orthogonal spaces. Partition the $h$ derivative columns into sets of the sizes of the respective row groups. When assigning images freely we set the image of $B_j$ to zero outside the columns belonging to that order. Thus it is enough to make the leading matrix invertible on each diagonal block. The free heat response vanishes for horizontal fields.

**A single annulus.** In any open frequency annulus we can find a horizontal solenoidal field map $T$ with common radial spectrum on the unit sphere, supported there, for which the leading matrix on (5) is invertible. First prescribe the images freely, without the common spectrum.

For complex plane waves take one fixed frequency $k=(a,0,0)$ with $a>0$ and variable frequencies $l_j=(0,b_j,c)$ with $c\ne0$ and distinct positive $b_j$. Use horizontal polarizations $b(\xi)=(-\xi_2,\xi_1,0)$. For the remaining $p-2$ fixed inputs initially use the constant horizontal velocity $(1,0,0)$. The two-wave quadratic vertical coefficient is a nonzero multiple of

$$
t\exp(-(|k|^2+|l_j|^2)t)
$$

since $k\cdot l_j=0$ and the pressure factor $(k+l_j)_3(b(k)\cdot l_j)(b(l_j)\cdot k)$ is nonzero. Transport by the constant velocity multiplies the mixed coefficient by a nonzero multiple of $(-iat)^{p-2}$ by Galilean translation, as in Law, §4. Consequently, up to nonzero column factors the available columns within the block are

$$
\left(\int t^{p-1}e^{-rt}\,d\sigma_i(t)\right)_{i:m_i=m},
\qquad r=a^2+b_j^2+c^2 .
$$

They span the whole row space as $b_j>0$ varies. Otherwise a nonzero linear combination of the measures multiplied by $t^{p-1}$ would have Laplace transform zero on an open ray. Compact support makes that transform entire, so differentiation at zero and polynomial density force the weighted measure to vanish. The supports avoid zero, contradicting independence. Choose a basis of these columns for each block.

Approximate the constant inputs by frequencies tending to zero with rescaled polarizations, then remove the nonzero rescalings. The block determinant is continuous even at zero partial frequencies since every projected derivative multiplier extends there by zero. As a function of all the labeled frequencies it is real analytic off the finitely many zero partial sums within each column, by the finite tree integrals for $U_p$. The shared fixed inputs use the same variables across all columns. These exceptional linear subspaces have codimension three, so their complement is connected. The determinant is nonzero somewhere on that complement by continuity and the preceding example. It therefore cannot vanish on the product of any open frequency balls inside the annulus.

Choose the balls in a narrow angular region, and replace each wave by a smooth Fourier bump with integral one times its polarization. Continuity gives a nonzero determinant with sufficiently small supports. Enlarge the allowed region by reflection through zero. The complex profiles are the complexification of the real-field profiles there and the determinant is polynomial in those inputs. If it vanished on all real fields it would vanish on the complexification by polynomial identity. Thus real profiles suffice.

Assign these images on (5), extending by zero on the orthogonal complement of their span. Write $T_r^0$ for the resulting map to angular Fourier profiles at radius $r$. Choose a bounded nonnegative function $\tau(r)$ supported on a closed subannulus dominating $\|T_r^0\|$. Complete the map at each radius to

$$
T_r=T_r^0+J_M(\tau(r)^2 I-(T_r^0)^*T_r^0)^{1/2}.
\tag{6}
$$

Here $J_M$ is an angular isometry into a disjoint pair of latitude bands with azimuthal orders at least $M$ as in Law, §5. All operators act on real Hilbert spaces with Fourier reality imposed. The square root is measurable, for example by polynomial approximation on the bounded spectral interval. The squared angular norm is exactly $\tau(r)^2\|x\|^2$. The added terms tend weakly to zero in Fourier $L^2$ for each input as $M$ increases, by orthogonality of azimuthal modes. With bounded Fourier support their heat evolutions converge to zero locally uniformly in space and on every bounded time interval including zero. This follows from compactness of the family of evaluation kernels there in Fourier $L^2$. All are globally bounded in uniform norm. Local uniform convergence with uniform global bounds passes through each fixed finite bilinear recurrence by truncating the integrable spatial kernel and using the integrable time bound $C(t-s)^{-1/2}$. Hence for large $M$ the leading matrix is still invertible. This proves the annulus assertion.

**Simultaneous choice with spatially entire data.** Take the low-frequency map of [the periodic realization theorem, §§1–4](../OneCubicAndOneSensor/Sensor.md) for the equations in §4, supported in the unit ball. Enumerate the schedules, giving each a disjoint open subannulus in $2<r<3$. Choose its map $T_i$ as above, rescaled to operator norm at most one into kinetic $L^2$. Use

$$
L=\alpha L_{\rm low}+\epsilon\sum_{i\ge1}2^{-i}\beta_i T_i+U,\qquad
0\le\alpha,\beta_i\le1 ,
\tag{7}
$$

where $U$ has the radial norm property, is supported at radii at least four, and has finite operator norm into every exponentially weighted space of [Entire, §1](Entire.md). Take $L_{\rm low},\epsilon$ small and let $U$ vary in a sufficiently small open neighborhood of zero in the relative topology of Entire, §7. Impose enough smallness for the homogeneous expansion with room to spare and any requested finite collection of Sobolev norms. The supports are disjoint, giving the common radial spectrum. Use the product of the parameter intervals and the indicated neighborhood. This is a Baire space since the closed radial condition and closed support condition in the complete metrizable space of Entire leave a complete space before the open restriction. The map to $L$ is continuous, since on the subannuli every fixed exponential weight is uniformly bounded.

For the tail at infinity the difference of the free field from the low-frequency free solution decays exponentially by the spectral gap. [Law, §8](../ContrastThresholds/Law.md) applies unchanged and gives a difference of order $O(t^{-2})$ in velocity. The periodic leading quadratic profile of the low part is multiplied by $\alpha^2$, and the remainder stays $O(t^{-2})$ by the periodic realization theorem. For $\alpha>0$ this gives exactly the desired decay test.

Each determinant (4) is continuous and is nonzero somewhere with $U=0$. Indeed set all other coefficients to zero and vary just its own annulus coefficient from zero. The term of degree $\sum_i\max(2,m_i)$ has nonzero coefficient by the leading matrix construction. From any parameter point take the segment toward this witness. The high part $U$ is only scaled down, so choose its small neighborhood by seminorm bounds to keep this segment admissible. The determinant is real analytic along the segment by the convergent solution series including first derivatives, uniformly over the compact set of observation times. Nonzero values thus occur arbitrarily near the starting point. This proves that (4) is open dense.

The countable jet approximation requirements of Entire, §7, are also open dense on this parameter space. Indeed truncate $U$ above a large radius while retaining all lower terms, then apply Entire, §§5–6, to this bounded-frequency background. The new packet and angular completion are placed above the truncation radius in $U$ and change it arbitrarily little in the finitely many relevant seminorms. This preserves the radial condition separately on $U$. Baire now gives every (4), positive $\alpha$ and all the jet requirements at once. Thus the conclusions of Entire, Theorem 1, apply.

Finally to impose the additional countable-alphabet and algebraic-input assertions use the dilation $\lambda Lx(\lambda\,\cdot)$ of Entire, §9, with $\lambda$ near one and the initial bounds chosen with room to spare. Each (4) for the dilated responses is real analytic in $\lambda>0$ by the positive-time sector estimates on compact sets, also for signed time measures and the first parameter derivatives. It is nonzero at one. The additional countable sets of exceptional dilations can be avoided simultaneously with those in Entire. Dilation preserves the decay test and all identifications at time zero.

## 7. Implementing arbitrary continuous tests

Fix a schedule, possibly using several orders. Near $0$ in $Q$, split $z$ into the first $h$ coordinates $u$ and the remaining tail $w$. Let $H(u,w)$ be the vector of its $h$ integrated responses. It is continuous with continuous partial derivative in $u$ by §4 and the convergent expansion. Put $c=H(0,0)$ and $J=\partial_u H(0,0)$. For all sufficiently small $w$ and $y-c$, the equation $H(u,w)=y$ has a solution $u=\phi(y,w)$ depending continuously on both arguments. Indeed on a small closed ball in the interior variables the map

$$
u\longmapsto u-J^{-1}(H(u,w)-y)
$$

has derivative norm below $1/2$ by (4) and continuity. Make its value at zero smaller than half the radius. Uniform contraction then proves the assertion.

Embed $K$ into the small tail neighborhood by a map $w(x)$, for instance using scaled distances to a countable dense set. Choose $\delta>0$ small enough that $c+\delta F(K)$ lies in the allowed range. The graph

$$
x\longmapsto (\phi(c+\delta F(x),w(x)),w(x))
$$

is a homeomorphism onto a closed subset of $Q$. Select it by deleting the indicated bump coordinates. This proves (2) on the entire oriented admissible set, hence Theorem B. Even if all the requested functions are constant the tail still separates the states.

## 8. One representation independent of the times

We finish with the generic schedule assertion. The argument uses the principle of finite witnesses for analytic families, as in [Amir, Gortler, Avni, Ravina and Dym](https://arxiv.org/abs/2306.06529). Here the parameter space can be an arbitrary compact metric space, and analyticity is required only in the single time variable.

First embed $K$ in $Q$ so that at some sequence of scales $r_l\downarrow0$ its image $A$ is covered by at most $r_l^{-d-1/l}$ balls of radius $r_l$. To see this, in $C(K,Q)$ approximate any map by a partition-of-unity interpolation of finite-coordinate points of the cube on a fine cover of multiplicity at most $d+1$. Its image is contained in a finite union of simplices of dimension at most $d$, coverable by $O(r^{-d})$ balls of radius $r/2$. For each $l$ the desired covering by open balls at some $0<r<1/l$ is therefore an open dense condition, by compactness and taking $r$ sufficiently small. Injectivity is also residual. For each $j$ distinguish all pairs at distance at least $1/j$ by inserting a scaled embedding in unused tail coordinates after truncating a given map. Separation on that compact set is open. Baire gives the required embedding, passing to decreasing scales if necessary. Select $A$ by §4.

Fix $s,m$ and put $n=2s(d+1)-1$. Parameterize two laws by

$$
P=A^{2s}\times\Delta_{s-1}^2
$$

with the product maximum metric. At the selected scales this space is covered by $O(r_l^{-2sd-2s/l-2(s-1)})$ balls of radius $O(r_l)$. In particular its Hausdorff dimension is at most $n-1$. For $p\in P$ writing the two laws as $\mu,\mu'$, put

$$
g(p,t)=\int_A V_m(z,t)\,d(\mu-\mu')(z).
$$

For unequal laws this is analytic and not identically zero. For $m=1$ use law identification. For $m\ge2$ use (3) and signed-measure identification from Law. On compact positive time intervals each time derivative is jointly continuous and uniformly Lipschitz in $p$. Indeed §4 gives the Lipschitz input map, the multilinear solution series converges with a margin on a complex time neighborhood by Law, §10, and taking input differences costs at most a factor of the degree in that majorant. Cauchy estimates give the same conclusion for each fixed derivative. Integration here is a finite weighted sum.

The bad time tuples $(t_1,\ldots,t_n)$ are those where an unequal pair has $g(p,t_i)=0$ for all $i$. Stratify the incidences by the positive finite multiplicities $q_i$ of these zeros. Locally on each such piece the time tuple is a Lipschitz function of $p$ on a subset of $P$. Indeed the derivative of order $q_i-1$ vanishes there and its next derivative stays bounded away from zero in a product neighborhood. The mean value theorem in time and the parameter Lipschitz bound give the assertion, including for multiple zeros. Second countability gives countably many patches. Each Lipschitz graph function extends to the closure of its parameter subset by completeness, giving a compact image in $\mathbb R^n$ of dimension at most $n-1$. Hence the bad tuples are contained in a countable union of compact null sets with empty interior.

Finally list these forbidden compact sets over all $s,m$. Inside any positive window start with a closed interval of positive length. At each stage choose two disjoint smaller intervals inside every preceding interval, with lengths tending uniformly to zero. Require that this stage avoid the first finitely many forbidden sets, increasing by one each time, on all ordered products of distinct new intervals of the appropriate arity. Choose the centers first. Each excluded condition on distinct centers is nowhere dense by openness of coordinate projection, and only finitely many apply. Avoid coincidences and then shrink about the centers by closedness. In the resulting Cantor set every tuple of distinct points eventually lies in distinct intervals, proving Theorem C.

The lower bound and (1) apply also to these time-independent representations. The sharpness is universal over compacta of the given dimension. Particular state spaces may need fewer tests.
