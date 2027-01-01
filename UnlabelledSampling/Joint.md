# Losing the labels while matching lower moments

The pressure argument of [Unlabelled sampling](Blind.md) allows a different unknown position for every observation. Here the position is a random part of each trial, possibly dependent on the input. Its distribution is among the unknowns. The price for a position drawn from a countable set is again zero, even though conditional on the underlying state the experiment cancels every moment below a prescribed order.

## 1. Statement

Use a compact metric state space $K$ of covering dimension at most $d$, a countably infinite set $T$ of positive times, and $N(d,s)=2s(d+1)-1$. We can use the same field map and the same selected copy of $K$ as in [Blind, Theorem 1](Blind.md). For every $m\ge2$ there is a fixed pair of randomized preparations for each state $x$. The two preparations give unit inputs to the common horizontal flow family, with equal moments at every order below $m$. The observation is the difference of their mean vertical velocities at time $t$ and point $z$, denoted by $V_m(x,z,t)$.

Draw at most $s$ possible triples $(x,z,a)$ with an unknown probability law $\nu$. The point $z$ and delay $a\ge0$ are fixed within a trial, and the additional preparation randomness has its prescribed conditional law. Each reported number is

$$
\int V_m(x,z,t+a)\,d\nu(x,z,a).
$$

Allow either an arbitrary prescribed countable set of locations, costing $p=0$, or arbitrary locations in $\mathbb R^3$, costing $p=3$.

* Without delays, **any $N(d+p,s)$ unlabelled readings** at distinct times in $T$ determine the full joint law of state and location.
* With delays, $N(d+p+1,s)$ readings determine that same marginal even with all labels lost. They determine the full triple law if the nominal times are attached, or if $T$ has unique unordered pair sums.

The same preparations work for all $s$. Sparsity refers to the underlying law before the auxiliary randomization. For $p=0$ without delays the count is sharp in the worst case by restricting to one known point and applying the continuous lower bound in [Universal sampling, §3](../UniversalSampling/Sampling.md). The other counts are upper bounds. As in Blind, adding $2e+b$ readings handles $e$ arbitrary replacements and $b$ erasures.

## 2. Independent copies

Take countably many orthogonal copies of the parity construction of [One time, every order, §2](../ContrastThresholds/Windows.md) for each order $m$, all in the auxiliary coordinates of Blind, §2. In either preparation draw the copy number $j\ge1$ with probability $2^{-j}$. In that copy take $m-1$ fixed unit vectors and a final one equal to the coded unit input $X(y)$, where $y$ denotes the cube parameter. Give each slot two orthogonal coordinate copies, all slot spaces disjoint. Choose one member per slot and divide the sum by $\sqrt m$. The two preparations choose the binary string uniformly among even and odd strings respectively.

Every term of degree below $m$ in a product of linear functionals misses a bit and cancels. At degree $m$ the difference of moments tested on a vector $u$ in a single copy equals

$$
2^{-j}2^{1-m}m!\,m^{-m/2}
\prod_{\ell=1}^m\langle a_\ell^0-a_\ell^1,u\rangle ,
$$

where $a_\ell^0,a_\ell^1$ are the two images of the vector in that slot. Indeed only terms using all slots once remain. The product recovers the final vector by varying the last part of $u$. This cancellation also holds conditional on the sensor location and delay. In particular the initial field moments alone need not distinguish laws differing only in location. The time observations recover that extra information.

## 3. Separating a signed list of space-time points at degree $m$

Let $\sigma$ be a nonzero real signed measure on a finite set of distinct pairs $(z,t)$ with $t>0$. In any open annulus the symmetric $m$-linear vertical velocity coefficient from [Law, §4](../ContrastThresholds/Law.md), integrated against $\sigma$, is nonzero for some real horizontal solenoidal Schwartz arguments with Fourier support there. We give the argument because separating points at just one location would be insufficient.

First use two complex plane waves with orthogonal frequencies $k,l$, sum $\xi$ with nonzero vertical component, and nonparallel horizontal projections. Give each frequency $k$ the polarization $(-k_2,k_1,0)$, and likewise for $l$. The quadratic coefficient is a nonzero multiple of $t e^{-|\xi|^2t} e^{i\xi\cdot z}$ by the pressure calculation in [Sampling, §6](../UniversalSampling/Sampling.md). Insert $m-2$ copies of a constant horizontal velocity not orthogonal to $\xi$. Galilean translation gives an additional nonzero constant times $t^{m-2}$. Such a split is possible for every $\xi$ with nonzero horizontal and vertical components. Use $k,l=\xi/2\pm v$ with $v$ horizontal perpendicular to $\xi$ of length $|\xi|/2$.

The function

$$
\sum_{(z,t)}\sigma_{z,t}\,t^{m-1}e^{-|\xi|^2t}e^{i\xi\cdot z}
$$

cannot vanish identically on this set. Choose a ray separating the projections of the finitely many distinct locations. Multiply by the inverse Gaussian of the smallest time with nonzero coefficients. Along the ray this would make a nonzero finite exponential sum tend to zero at infinity, impossible since its long-interval mean square tends to the sum of squared absolute coefficients.

Approximate the constant inputs by low-frequency waves with rescaled horizontal polarizations. Then remove the rescalings. The mixed coefficient is real analytic in the freely varied frequencies away from zero partial sums, and continuous even there, by the finite ordered heat integrals. The excluded subspaces have codimension three, so the complement is connected. Thus nonvanishing is possible inside any chosen product of open balls in the annulus. Replacing waves by narrow bumps and adjoining their reflected support gives the assertion for real fields by complex multilinearity. In particular latitude bands for angular completion may be left free.

## 4. Eliminating exceptional coincidences

Use the ordered pairs of schedules and compact parameter patches of Blind, §§4–6. Now include the locations in the underlying atoms and retain them when grouping the signed rows. For any nonzero row combination on an independent patch there is a state $y$ with a nonzero signed list $\sigma$ of space-time points after grouping and cancellation. Let $F$ be the $r$-vector of record differences on that patch. As in Blind write $a_0$ for the parameter size, with $a_0<r$. We prove the needed open density, replacing the Hessian step by the following higher derivative argument.

Truncate the starting map $L_0$ in frequency. For fixed parameters and a unit vector $c$ of row coefficients, consider one copy $j$. A variation of $L_0$ on that copy can prescribe independent horizontal field images for the first bit-zero vectors in the first $m-1$ slots, and can act by a linear functional on the bit-zero subspace of the final slot selecting $X(y)$ among the finitely many distinct state vectors. This uses their independence in Blind, §2. Set it to zero elsewhere. At **zero background** the $m$th derivative of the scalar $c\cdot F$ in this direction, after division by $2^{-j}$, is nonzero for suitable choices of these images in a fresh annulus. Indeed the parity sum retains exactly the mixed coefficient of §3 on the selected list. Every term missing a slot, even one repeated to higher degree in another slot, cancels.

This remains true for all sufficiently large $j$ at background $L_0$. The inputs to different copies are orthogonal, so for each fixed state the initial fields in these copies tend weakly to zero in Fourier $L^2$. Their common Fourier support is bounded. The $m$th derivative in the fixed field directions converges to the one at zero background, by the finite-product kernel approximation of Blind, §4, applied to each multilinear coefficient. The tail is uniformly small since differentiation costs at most the degree to the power $m$ in a series converging with room to spare. The other copies make zero contribution to this derivative. In a sufficiently small parameter neighborhood the same choice works, with a nonzero derivative on any desired finite number of distinct sufficiently late copies. For clarity, the convergence is uniform over compact sets of parameters. The input vectors within each copy are isometric images of a fixed compact set, so a finite net suffices for weak convergence against a fixed test function. All prescribed variations here are bounded linear maps, chosen once at the center of the neighborhood.

Choose $k>a_0+r-1$ independent copy directions this way for each neighborhood of parameter and unit coefficient pairs. Use a finite cover, with disjoint groups of $k$ late copies, possible by the uniform convergence just noted. Shrink to compact patches inside the neighborhoods. Vary the field map by one scalar per direction. Within a group each scalar affects its own copy only. Hence the derivative of $c\cdot F$ with respect to each of these scalars depends on no other scalar, and its derivative of order $m-1$ in that scalar is nonzero throughout a sufficiently small perturbation box.

At a rank failure some unit $c$ annihilates the derivative matrix. In the corresponding group all $k$ first derivatives of the scalar combination vanish. Stratify by their zero multiplicities, between one and $m-1$. For multiplicity $l$ use the equation that the derivative of order $l$ of the scalar combination is zero, with derivative of order $l+1$ nonzero. The Jacobian of the selected equations in those $k$ scalars is diagonal invertible. Their solution sets are locally Lipschitz graphs as in Blind, §4. Since $k>a_0+r-1$ the projection to perturbations is null. At regular zeros of $F$ solve instead for $r>a_0$ variables. Uniform convergence of the preparation sums and all needed derivatives follows from the geometric weights and the same uniform solution bounds.

This excludes every zero on the patch by an arbitrarily small perturbation, and the angular completion of Blind, (7), restores the radial spectrum while preserving the strict minimum. Thus the required condition is open dense.

## 5. Counting parameters

For the linear relations of Blind, §5, use $(y,z)$ as the state index. The signed rows retain both the point and the time, as required in §3. For countably many sites enumerate their assignments to the atoms. For unrestricted sites include three real parameters per atom on bounded patches. The ordered pair of laws therefore costs at most $2s(d+p)+2(s-1)$ parameters before delays, and $2s$ more with delays. In the unique-pair-sums case the possible one-row loss is again matched by a delay hyperplane. Thus §4 applies to exactly the row counts in §1.

Take the countable intersection with the requirements of Blind. In the small-fiber argument of Blind, §7, push forward only the state in $K$, keeping the site and any delay unchanged in the coupling. This proves simultaneous identification as claimed. The same family can also satisfy the full joint law theorem of [Random sensor](Sensor.md) because its requirements are open dense intersections in the same relative space. The infinite-sequence result there uses ordinary unpaired inputs, without this auxiliary randomization.

## 6. One reading with random time, point and input

There is a further simultaneous conclusion for finite algebraic experiments. Specify any countable alphabet of nonzero input vectors in the parameter ball, any countable set of positive times and any countable set of sites. For the **ordinary** flow, one exact grand mean

$$
\int u_{x,3}(t,z)\,d\nu(x,z,t)
$$

determines every finitely supported signed measure on these triples with real algebraic masses. This includes arbitrary dependence among the three choices. The alphabet can include all finitely supported algebraic unit vectors. The countability restriction here includes the weights. Arbitrary real weights would already preclude injectivity on probabilities supported on three fixed triples.

To prove it allow also a scalar $\alpha\in[0,1]$ multiplying the low-frequency map in Blind, §2. At every $\alpha>0$ the test at infinity is unchanged since the leading profile is multiplied by $\alpha^2$. The open dense requirements of Blind and §§1–5 here remain open dense in the product space, by continuity and density at each fixed positive $\alpha$. The jet requirements of [Random sensor, §7](Sensor.md) work likewise. Choose the smallness bounds by seminorms, allowing all radial contractions toward zero.

Take a nonzero signed measure as above. Group it by the finitely many distinct space-time pairs. For some group the measure on the input vectors is nonzero. For some unit $e$ and integer $m\ge2$ its integral of $\langle x,e\rangle^m$ is nonzero. For instance choose a direction giving distinct nonzero projections of the finite set and use the Vandermonde matrix with powers starting at two. Integrating that power in each group gives a nonzero signed list $\sigma$ of space-time points.

By §3 and real polarization there is a horizontal field $f$ on any fresh frequency annulus with nonzero degree-$m$ vertical coefficient integrated against $\sigma$. Use the test map $x\mapsto\langle x,e\rangle f$. Then the analytic grand mean along scalar multiples of this map has a nonzero degree-$m$ coefficient, and hence is nonzero at arbitrarily small amplitudes. Complete the radial norm as in Blind, (7), retaining nonvanishing by continuity of the finite readings under the angular approximation.

This witness has zero low band. For density start at any bounded-frequency truncation, placing the witness above it. On the segment toward the witness the radial property holds by disjointness, and the low multiplier scales toward zero. The grand mean is real analytic along the segment and nonzero at the witness, so it is nonzero arbitrarily close to the starting map. This proves open density. Intersect over the countably many signed measures and impose $\alpha>0$. Differences of admissible measures are on the same list, which proves the assertion.

In particular both the calibrated comparisons in [Circuits](Circuits.md) and the finite algebraic distance experiments in [Radius](Radius.md) can use this one family. Their arguments use only the equality or distinctness furnished by one-time identification, together with algebraic identities on the initial laws. No evaluation procedure for an arbitrary real number is inferred.

## 7. A random clock with a continuous distribution

In fact the grand mean in §6 separates **any prescribed countable collection of joint laws**, even with arbitrary dependence and continuous distributions, provided the laws differ away from zero input. The times for each law must lie in some compact subinterval of $(0,\infty)$. No boundedness or moment condition on the sites is needed. The single map may depend on the countable collection.

There is also a version with no restriction on the number of hypotheses. Fix a compact positive time interval and allow the initial-field map to vary over experiments, keeping the law on parameter, site and time unchanged. A countable list of maps of the kind constructed here suffices to determine **all** joint probability laws on this product, up to the distribution of time and site at zero input. Thus there is a distinction between one scalar for countably many hypotheses and countably many scalar experiments for unrestricted laws.

To prove the first assertion take a difference $\nu$ of laws. For some unit $e$ and $m\ge2$ the signed measure

$$
d\sigma(z,t)=\int_B \langle x,e\rangle^m\,d\nu(x,z,t)
$$

is nonzero, where $B$ is the weak parameter ball and the equation denotes weighted pushforward. Indeed otherwise on each space-time Borel set the corresponding parameter measure annihilates all such powers. Polarization, approximation of first powers by $s(1-(1-s^2)^n)$ on $[-1,1]$, and polynomial density show that each such measure is supported at zero. Rectangles then give the same conclusion for $\nu$.

We extend §3 for this $\sigma$. Spatial Fourier transforms need not be analytic, so we keep the **total** output frequency fixed during continuation. By Fourier uniqueness there is a vector $\xi$ with nonzero horizontal and vertical parts for which the complex time measure

$$
\omega(dt)=\int e^{i\xi\cdot z}\,d\sigma(z,t)
$$

is nonzero. Indeed for some time set the spatial measure is nonzero, and its Fourier transform is continuous. Choose two waves with sum $\xi$ and nonparallel horizontal projections. Their heat rate sum $r=|k|^2+|\xi-k|^2$ ranges over an open interval avoiding $|\xi|^2$, by varying $k$. With the remaining arguments constant horizontal velocities, the mixed coefficient integrated against the measure is a nonzero scalar factor times

$$
\int t^{m-2}\frac{e^{-rt}-e^{-|\xi|^2t}}{|\xi|^2-r}\,d\omega(t).
$$

This is the two-wave Duhamel integral and the same Galilean factor as in §3. It cannot vanish on that interval. Otherwise the Laplace transform of $t^{m-2}\omega$ would be constant by analyticity, hence zero by decay at positive infinity. Compact time support and polynomial density would give $\omega=0$.

Approximate the constants by waves tending to zero, adjusting one of the other frequencies to maintain total $\xi$. After removing nonzero polarization scalings we have a nonzero mixed coefficient on the affine space of labelled frequencies with sum $\xi$. On this space its integrated value is real analytic off zero proper partial sums. The spatial phase is fixed, the time integrals are over bounded intervals and every remaining multiplier is analytic there. The excluded affine sets have codimension three within this space, and the complement is connected. Therefore we can place **all** frequencies above any given truncation radius, still with total $\xi$, still with nonzero coefficient. Indeed there is a relatively open set of such configurations near the horizontal plane. Take large positive multiples of one horizontal vector for $m-1$ waves and their negative sum plus $\xi$ for the last. The latitude bands of Blind, (7), remain free.

Take narrow Fourier bumps at the chosen frequencies. After integration the coefficients converge to the plane-wave values by dominated convergence, using the finite total variation and the bounded time interval. This step needs no uniform spatial approximation. Real polarization on the reflected support gives a single real profile with nonzero diagonal coefficient. The proof of §6 now applies. Angular completion converges locally uniformly in space and the small-data bounds at positive times are uniform over all sites, so convergence after integration follows by domination. The grand mean is analytic on the interpolation segment by the same uniform series bounds. This proves the required open density for each difference. Countable intersection gives the first assertion.

For the second assertion restrict the observations to the given time interval. The space of continuous functions on this product with the topology of uniform convergence on compact subsets is second countable, by exhaustion by spatial balls and separability of each compact function space. Consider the subset of readings from maps satisfying all previously requested generic conditions and a fixed common smallness bound. Such readings are continuous by [Random sensor, §2](Sensor.md). Take a countable dense subset of these readings. If two laws have equal integrals on this subset, they agree on every reading in the subset's closure within that family by local uniform convergence and the common global bound on this time interval. But for any difference away from zero input the open dense requirement just proved can be added to the previous requirements. Some reading in the family separates that difference, proving the claim.
