# Arbitrarily large fixed distance gaps at integer times

**Theorem 7.** For every prescribed constant $\lambda>1$ there are positive rational masses $(1/2,1/2,\mu)$, rational $0<a<b$ with $b/a>\lambda^2$, and uniform bounds on positions and velocities and positive clearance such that every one-sided binary word $w$ occurs on a spatial Newtonian orbit. At each integer physical time $j\ge0$ the distance from body 3 to body 1 lies below $a$ or above $b$ according to $w_j$. If bit $j$ costs polynomial time in $1+j$, the initial state can be chosen polynomial-time computable in the requested number of bits.

Thus for **each** fixed multiplicative accuracy factor one fixed bounded three-positive-mass orbit gives an EXP-complete binary-time gap test. An approximate distance within that factor decides the test. The masses, orbit, bounds and units may depend on the chosen factor. A growing factor on one bounded separated orbit is excluded by the bounds themselves. The construction does not provide rational initial coordinates or the varying rational planar instances of [Doron-Arad and Mossel](https://arxiv.org/abs/2612.22767).

Ordinary positive entropy gives a symbolic system, but its two symbols might have nearly indistinguishable distances. We first force a large distance ratio **inside** a hyperbolic subsystem. The continuation and timing arguments are included in full.

## Choosing a flight pattern

Normalize the total mass and relative semimajor axis of an equal-mass binary to 1 and set $G=1$. Choose a sufficiently small positive rational eccentricity $e$. The primary separation $r(t)$ has period $P=2\pi$ and lies in $[1-e,1+e]$. For a massless axial particle the signed height $z$ and distance $D$ to a primary satisfy
$$
z''=-z/D^3,\qquad D^2=(r/2)^2+z^2.
$$
Use the classical Sitnikov–Alekseev–Moser coding theorem (Moser, *Stable and Random Motions in Dynamical Systems*, chapter on the Sitnikov problem, also [Vasiliev and Pavlov, Theorem 1](https://arxiv.org/pdf/1709.03939#page=7)). Every two-sided sequence of sufficiently large positive integer labels occurs on successive zero-to-zero flights. We use only that label $s$ gives duration between $(s-1)P$ and $(s+1)P$.

Choose a large fixed short label $m\ge10$. Acceleration is bounded by a constant $A$ because $r$ is bounded away from zero. On every short flight, Rolle's theorem bounds speed by $A(m+1)P$, hence $D$ by $C=1+A((m+1)P)^2$. Pick $H>4\lambda^2 C$. On an interval where $|z|\le H$ the restoring coefficient $1/D^3$ is at least $(1+H^2)^{-3/2}$. By Sturm comparison such an interval inside one flight has length at most $W=\pi(1+H^2)^{3/4}$. Since $|z|$ is strictly concave in a flight, outside the two end margins of length $W$ of any sufficiently long flight we have $D\ge H$.

Put $w_0=\lceil W/P\rceil+3$. Choose $K$ so large that both $K(m-1)$ and $5K(m-1)-K(m+1)$ exceed $20w_0$. Choose a long label $M$ with $M-1>20w_0$. Concatenate chunks consisting of one $M$ flight and then either $K$ or $5K$ short flights, with arbitrary binary choices in both directions.

The closure of these trajectories in phase modulo $P$, height and speed is compact by the same acceleration bound applied with maximum duration $(M+1)P$. Zero-crossing speeds are uniformly separated from zero. Otherwise uniform continuous dependence over starting phases gives an entire flight with $|z|\le1$, contradicting the preceding Sturm estimate with $H=1$ and the minimum flight duration. Thus crossings persist transversally in limits, with no new double zeros, and the separated labels and chunk description persist. On the compact section at starts of long flights the chunk return factors continuously onto the full binary shift. The roof is continuous, positive and bounded.

Lift the fair Bernoulli probability on chunks through this compact surjection (approximate by atomic measures, lift and average iterates). Take an ergodic component still projecting to Bernoulli, which exists by extremality. The suspension has positive entropy by Abramov's formula. Describing the same flow as the constant-roof suspension over pericentre phase gives an ergodic positive-entropy probability for the period map. For this measure any specified eventual chunk tail, even up to a finite shift, has probability zero. In the chunk suspension this follows from the Bernoulli projection and bounded roof. The condition is flow invariant, so the same null statement holds on the pericentre section.

## Detecting disagreement on the common time grid

Take two such pericentre histories whose forward chunk choices are not eventually equal up to a shift. At some common nonnegative period tick one must have $D\ge H$ while the other has $D\le C$.

Indeed at integer ticks in period units mark the closed integer intervals $I=[a,b]$ inside the long flights, rounding their ends inward. Their trimmed intervals $I^-=[a+w_0,b-w_0]$ have high distance. Ticks outside all long intervals have low distance. Ignore the finite initial fragment. In the absence of the stated contrast, each $I^-$ lies in a single long interval $J$ of the other history because its ticks are consecutive and different long intervals have nonempty gaps. The symmetric containment sends $J^-$ into an interval of the first history. Since $I^-$ has more than $2w_0$ ticks, it intersects $J^-$, so this interval must be $I$. Hence the correspondence preserves order and is bijective on tails, and matched endpoints differ by at most $w_0$. The gaps between successive intervals then differ by at most $2w_0$ ticks. Rounding changes each gap by at most two ticks. The two ranges of short-run durations are separated by more than $20w_0$, forcing identical eventual choices, a contradiction.

## Two loops with a prescribed contrast

Localize the periodic Hamiltonian $v^2/2-1/D$ by a smooth cutoff equal to 1 on a neighborhood of the compact trajectories and supported in a large disk in a torus. On a sufficiently small neighborhood of the pericentre support each one-period flight is unchanged. Let $g$ be the resulting smooth surface diffeomorphism.

We use [Sarig's double-chart construction, Proposition 3.4, Lemma 4.4 and Theorem 4.16](https://arxiv.org/pdf/1105.1650#page=25). Choose the hyperbolicity parameter $\chi$ strictly between zero and the measure entropy and sufficiently small chart error. We need three features.

* The countable locally finite graph of charts codes by a Hölder map intertwining shift and $g$. Almost every point has a chain with a vertex recurring infinitely often in the future.
* Agreement on a sufficiently long fixed centered window makes the images uniformly close. Choose the window so close that a point shadowing a pericentre history remains in the unchanged neighborhood and a contrast $C,H$ becomes at worst $2C,H/2$.
* Chains using only finitely many charts have uniformly hyperbolic images. To spell out this use of the charts, at each coded point the transition derivative in successive coordinates is diagonal with stable entry of modulus below $e^{-\chi}$ and unstable entry above $e^\chi$, up to an arbitrarily small fixed error as in Proposition 3.4. The inverse has the reverse estimates. Thus the unstable cone $|v_s|\le |v_u|$ is carried strictly inside itself and the larger component expands by at least $e^\chi-2\epsilon>1$ for sufficiently small entrywise error $\epsilon$. The inverse gives the stable cone. Iteration yields the two transverse invariant directions by the cone criterion. The coordinate changes and inverses at the coded points have uniformly bounded derivatives on a finite chart list, so the exponential estimates persist in the surface metric. The contracting directions are intrinsic even in case of multiple codes.

By local finiteness, some centered window of the chosen length recurs infinitely often along each of the recurrent chains (pass to a subsequence of visits to a recurring vertex). Shift each such chain to one of these recurrences. There are only countably many windows. Since each eventual tail class has measure zero, two chains with different eventual chunk tails can be chosen with the same recurrent centered window. Here one may first choose a full-measure set of points with codes. If each possible recurring window accounted for only one tail class, a countable union of null sets would contain that set.

By the grid argument their trajectories have the prescribed contrast at a common tick $j$. On each chain take a return to its centered window later than $j$ plus twice the window radius. The intervening chart words are loops of lengths $p,q$. Repeat the first $q$ times and the second $p$ times, obtaining two words of common length $pq$. Concatenate these words arbitrarily in both directions. Every join is legal and shadows the corresponding segment throughout, including near its endpoints, because the centered windows coincide. In particular every period step uses the original dynamics. At offset $j$ in each block the two words have separated distance ranges. This distinguishes any two distinct block sequences at some iterate. Compactness now gives a conjugacy from the full shift onto the coded set for $g^{pq}$. Shift the set forward by $j$ period steps so that the distinction is at its start. The set is hyperbolic by the finite-chart estimate. By compactness a small fixed positive rational delay $\tau$ still leaves the distance ratio strictly above $\lambda^2$.

## Continuation to positive mass

Here retain the original units. Put mass $\mu$ on the axis, let $R$ be the vector between equal primaries, and let $z$ measure the third body's signed displacement from their midpoint along the perpendicular. Symmetry preserves this configuration. Subtraction of Newton's equations gives
$$
R''=-R/r^3-\mu R/D^3,\qquad z''=-(1+\mu)z/D^3,\qquad r=|R|.
$$
Fix relative angular momentum $\ell=\sqrt{1-e^2}$, where $e$ is the eccentricity above. After removing translation and rotation the conserved energy is
$$
E=(r'^2+\ell^2/r^2)/8-1/(4r)+\mu z'^2/(2(1+\mu))-\mu/D.
$$
Indeed the reduced masses are $1/4$ and $\mu/(1+\mu)$. Fix $E=-1/8$. At $\mu=0$, $r'=0$, $r=1-e$, the derivative in $r$ is $(r-\ell^2)/(4r^3)\ne0$. Thus near the compact section the same energy and $r'=0$ determine the pericentre radius analytically in $(z,z',\mu)$. Radial acceleration there is strictly positive. The next minimum map in these coordinates is an analytic perturbation of the period map. Uniformly on a compact neighborhood of the finitely many intermediate sections, the two simple turning points per cycle persist and no others arise, since radial speed is bounded away from zero off their neighborhoods.

Hyperbolic continuation for the selected iterate therefore preserves the conjugate full shift for all sufficiently small fixed rational $\mu>0$. Compactness preserves a delayed ratio strictly above $\lambda^2$, clearance and bounded return times, with thresholds readjusted. Lift by taking initial angle zero, angular speed $\ell/r^2$, and center of mass and its velocity zero. The rotation angle subsequently has no effect on distance. So far only the sequence at delayed returns is controlled.

## Polynomial-time access to the initial state

Here is the computational step. For the map $F$ at fixed rational mass, let $H$ be the final conjugacy. A real vector is polynomial-time computable if a dyadic approximation within $2^{-n}$ costs polynomial time in $n$. We prove that $H(s)$ has this property whenever bit $s_i$ costs polynomial time in $1+|i|$ (index magnitude).

On a fixed compact neighborhood, $F$ is polynomial-time evaluable to precision $2^{-n}$. For clarity, one can adjoin inverse distances $u=1/|X|$ using $u'=-u^3 X\cdot X'$ to make the flight equations polynomial. The section initialization uses a simple algebraic root on a fixed isolating interval. On the bounded flight tubes a fixed complex polydisk enlargement has bounded polynomial field and derivative. Picard iteration on a sufficiently short fixed complex time disk therefore gives a uniform analytic bound. On half the disk Taylor truncation at degree $O(n)$ suffices by Cauchy's estimate. For rational starting approximations the coefficients through degree $k$ are obtained by polynomial convolutions and division by the next index. Their bit sizes are polynomial. Indeed for degree $d$ and common input and coefficient denominator $Q$, denominators divide $k!Q^{1+dk}$ by induction using the multinomial coefficients, and the analytic bound controls numerators. Round between a constant number of substeps with constant guard bits by bounded derivatives. At turning events use bisection in fixed transverse brackets, accepting a small residual when sign is unresolved since the derivative is bounded away from zero. This costs polynomial time as well. Fixed delays and Kepler scaling preserve the bound.

Agreement on $[-m,m]$ gives distance at most $C\theta^m$ for constants $C$ and $0<\theta<1$. Indeed uniform continuity makes the corresponding orbit segments uniformly close after discarding a fixed number of symbols at either end. The local product point formed from the unstable plaque of one and stable plaque of the other stays in the local charts by equivariance of the bracket for close pairs. Contract from the left endpoint on the stable plaque and from the right endpoint on the unstable plaque to the middle. Thus periodizing this window with $m=O(n+1)$ costs at most $2^{-n-2}$ in the central point.

For the true periodic orbit $x_j$ of that word use cyclic indices and the block sup norm. Set $R_j(y)=y_{j+1}-F(y_j)$. The inverse of $DR(x)$ has norm bounded by a constant $K$ independent of period. To solve $u_{j+1}=DF(x_j)u_j+f_j$, split each forcing at site $j+1$ into stable and unstable parts. Sum past stable contributions transported forward and subtract future unstable contributions transported backward. Both series converge geometrically with uniform projection bounds. Their sum is periodic by uniqueness of the bounded solution, since a nonzero homogeneous component grows in one direction.

Choose a small fixed $\epsilon>0$. By uniform continuity, a finite rational table on fixed-length cylinders approximates every $x_j$ within $\epsilon$ and every derivative block within $\epsilon$. Use the periodic extension to read the table. The resulting rational cyclic matrix $A$ approximates $DR(x)$ within $\epsilon$ in operator norm. For small enough $\epsilon$, $\|A^{-1}\|\le 2K$ by the Neumann series and
$$
\|I-A^{-1}DR(y)\|\le 1/2\quad\text{if }\|y-x\|\le 2\epsilon.
$$
Thus $y\mapsto y-A^{-1}R(y)$ contracts toward $x$ there. Start with the table and incur at most $\min(\epsilon/4,2^{-n-5})$ error per iteration, including rounding. The iterates stay in the ball and $O(n+1)$ iterations suffice. Rational inversion costs polynomial time by the determinant bit bounds on a matrix of order $O(n+1)$ with fixed-size entries. Bounded inverse norm controls errors in the residual. This proves the assertion without any algorithm for finding the horseshoe. Only a single finite table and fixed constants are hardwired for the entire shift.

## Synchronizing physical time

Write $\rho_\mu(s)$ for the time taken by one iterate $F$ from the section point coded by $s$ in the continued full shift. At zero mass this is a constant. By compactness there is a fixed $\eta>0$ such that at every coded return, changing the observation delay $\tau$ by up to $\eta$ still gives a ratio strictly above $\lambda^2$ between the two distance ranges, uniformly for sufficiently small masses. Take $\eta<\tau$.

Let $v_k$ be the supremum of differences in roof values over codes agreeing at indices $-k,\ldots,k$. Then
$$
\operatorname{osc}\rho_\mu + 2\sum_{k\ge0}v_k\longrightarrow0
\quad(\mu\to0).
$$
Indeed hyperbolic continuation is jointly continuous on the compact parameter interval times the shift. The finite-window estimate above is uniform here. The stable and unstable contraction bounds and local product radii can be chosen uniformly by persistence of strict cone bounds for a fixed iterate in a compact neighborhood. Joint continuity supplies the same discarded symbol margin. The return times have bounded derivatives on the compact section neighborhoods. Hence $v_k\le C\theta^k$ uniformly, and uniform convergence to the constant roof gives the limit by summation.

Fix a rational $b_0>0$ with $15b_0<\eta$, then fix a positive rational $\mu$ small enough that the displayed sum is below $b_0$. Omit the subscript on the roof. For each nonempty finite word $u$, let $S(u)$ be the total time over one copy in the two-sided periodic repetition of $u$. Put $S(\varnothing)=0$. Two estimates hold.

1. In **any** surrounding sequence, the time over $u$ differs from $S(u)$ by at most $b_0$. Sum $v_k$ using distance to the nearer endpoint. Each distance occurs at most twice.
2. Changing one letter in a period changes $S$ by at most $b_0$. At that letter pay the oscillation, and at cyclic distance $h\ge1$ pay $v_{h-1}$ at most twice.

If all periodic words have the same mean time $T$, use the prescribed bits directly, with a zero past. Every prefix has timing error at most $b_0$ by estimate 1.

Otherwise two periodic words have different means. Repeating to a common length and taking many copies makes the difference of their sums at least $20b_0$. Change letters one at a time from the word with smaller total toward the larger. By estimate 2 there are two words of equal length with difference in $[20b_0,21b_0]$. Let $T$ be the midpoint of their sums. These two words are now fixed.

For each desired bit choose one of the two words and overwrite its first letter with the bit. Relative to $T$ the actual time increment $d$ for this block satisfies, for every surrounding sequence,
$$
8b_0\le d\le12.5b_0\quad\text{for the longer choice},\qquad
-12.5b_0\le d\le-8b_0\quad\text{for the shorter}.
$$
The overwrite and the surroundings each cost at most $b_0$. With $j$ blocks already written, let $x$ be their actual total time minus $jT$. The future is unknown. Compute $y$ by approximating $S$ of the entire written prefix minus $jT$ to error at most $b_0$. Thus $|y-x|\le2b_0$ for **every** continuation. Choose the longer block when $y\le0$, the shorter otherwise. If $|x|\le15b_0$, then $|x+d|\le15b_0$. Indeed in the longer case $-15b_0\le x\le2b_0$, and in the shorter case $-2b_0<x\le15b_0$. Starting at zero this proves the invariant for the actual infinite sequence. There is no requirement to decide equality of real times. The comparison is on a specified rational approximation.

Set the past to zero. The delayed observation at actual time $\tau+jT$ differs from the prescribed delayed block start by less than $\eta$. Its bit is therefore correct. Shift the origin to $\tau$ and multiply lengths by $T^{-2/3}$ and times by $T^{-1}$, scaling velocities accordingly. Newton's equations retain the same masses. Choose rational $a,b$ strictly inside the rescaled separation interval with $b/a>\lambda^2$. This proves the integer-clock assertion.

### Cost and scope

In the equal-means case $T$ is the roof on a constant code. Otherwise it comes from two fixed periodic codes. In either case it is polynomial-time computable by the section algorithm. The choice between cases is nonuniform and independent of the message. To evaluate a prefix sum of length $N$, compute each roof on its cyclic shift to error below $b_0/(4N)$ and approximate $jT$ to error below $b_0/4$. Reading windows from the repeated prefix and applying the fixed table algorithm costs polynomial time in $N+1$. Each new block uses one such sum from the already stored prefix. Thus computing the first $n$ symbols of the control sequence takes polynomial time in $n+1$ given the first $n$ message bits. Computing the initial state now uses the section algorithm, the fixed delay and the scaling. Conversely the word is computable from that state by finite-time integration and the gap. This proves the degree assertion.

For the upper bound, on a bounded uniformly separated solution the fixed-time polynomial integration argument applies on a uniform tube at each unit step. A fixed Lipschitz bound $L>1$ on the unit flow there makes total error at most $(j+1)L^j$ times the largest local or initial error. With $O(j+1)$ working bits and sufficiently large constants this keeps all approximations inside the tube and resolves the fixed gap. Hence time polynomial in $j+1$ suffices, exponential in the binary length. For hardness take the word at index with binary expansion $1x$ to be the answer to bounded universal acceptance on $x=(M,y,1^t)$ within $2^t$ steps, with malformed inputs and index zero mapped to 0. Simulation is polynomial in the index. This language is EXP-complete by polynomial padding. The prescribed fixed approximation factor suffices to read the bits.

Finally the time-one map on a compact invariant set factors onto the full two-sided shift. Take the closure of all nonnegative integer translates of the states constructed above. All its forward observations lie in two disjoint closed ranges, and every one-sided word occurs. Intersect the nested forward images of this compact set. For any two-sided word take states realizing its tail from index $-n$ and translate them forward $n$ times. A convergent subsequence gives a point of the intersection realizing the whole word by continuity for every fixed positive or negative time. The observation map is continuous there by the gap and commutes with shift. This asserts a factor and requires no uniqueness of the physical state.

