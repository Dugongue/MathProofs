# A sharp stability transition in adaptive low-rank tomography

Work over the real, complex or quaternion division algebra of real dimension $a=1,2,4$ respectively. The unknown is a positive semidefinite Hermitian $n$ by $n$ matrix of trace one and rank at most $r$, $1\le r<n$. Each adaptive query at a unit vector $v$ returns the real scalar $v^*Xv$ with additive error at most $\epsilon$. We count scalar expectations, with no statistical sampling or computation cost assigned. Put
$$
 d=r-1+a\sum_{j=1}^r(n-j).
$$

**Theorem.** Exact recovery needs precisely $d+1$ deterministic adaptive readings. The optimal worst-case budget for uniform Frobenius error $O_{n,r}(\epsilon^\theta)$ at all sufficiently small tolerances is
$$
 \begin{cases}
 d+1 & 0<\theta\le 1/2,\\
 d+n-r & 1/2<\theta\le1.
 \end{cases}
$$
Any uniform $o(\sqrt\epsilon)$ guarantee requires the second budget. Both upper bounds use finite menus. There is no eigenvalue floor or genericity assumption. The Lipschitz scheme even excludes higher-rank trace-one positive alternatives beyond $O_{n,r}(\epsilon)$ consistent with the same transcript.

For complex matrices the transition is from $2nr-r^2$ to $2nr-r^2+n-r-1$. For pure states it is from $2n-1$ to $3n-3$. The gap disappears at $r=n-1$.

For related element probing by Schur complements see [Baldwin, Deutsch and Kalev](https://arxiv.org/abs/1510.02736). For the real pure-state endpoints and adaptive dimension arguments see [Adaptive recovery](../ExactObservationTheorems/Adaptive.md). Use right vector spaces over the quaternions.

## 1. A dimension bound even for tolerance-dependent policies

The rank-$j$ stratum is a real analytic semialgebraic manifold of dimension $j-1+a\sum_{i=1}^j(n-i)$. In a chart given by a positive definite principal block of size $j$, that block and the remaining off-diagonal rectangle are free. The last block is forced by Schur complementation. Normalizing trace removes one dimension. The compact closure of the top stratum has frontier of codimension at least two since the dimension increment from $r-1$ to $r$ is $1+a(n-r)$ for $r>1$.

We prove a general fact. On the compact closure of any nonempty bounded real analytic semialgebraic $d$-manifold without boundary in Euclidean space with frontier of dimension at most $d-2$, every adaptive list of $d$ linear readings leaves a fibre of diameter bounded below by a positive constant depending only on the model. Here $d\ge1$. Choices need not vary continuously. Polynomial probes of fixed bounded degree work as well.

Use compactly supported flat chains modulo two. Write $F(Z)$ for the infimum of masses of fillings of a cycle $Z$. A nonzero cycle has positive filling cost by the flat norm. Use slicing by Lipschitz functions and the Euclidean isoperimetric inequality
$$
 F(Z)\le C_p\,{\rm mass}(Z)^{1+1/p}\qquad(p=\dim Z>0).
$$
See Federer, *Geometric Measure Theory*, §§4.2.26 and 4.3, and [Ambrosio and Katz](https://arxiv.org/abs/1004.1374) for the modulo-$p$ inequality. Fillings may be projected onto a common closed ball by nearest point projection. All probes are Lipschitz there.

The closure of such a $p$-manifold carries the multiplicity-one mod-two cycle. For the integration and boundary conventions see [Hardt, Lambrechts, Turchin and Volić, Section 3](https://palmer.wellesley.edu/~ivolic/pdf/Papers/RHTSAS-AGTFormat-Ismar-July-2011.pdf). Use a compatible semialgebraic triangulation and sum top simplices modulo two, so orientations are immaterial. Internal facets cancel in pairs and the frontier supports no facets. For almost every level of a probe, the slice is the multiplicity-one chain of the regular level on the manifold, with frontier of dimension at most $p-3$. Indeed stratify the frontier and use Sard's theorem there and on the manifold, then the slicing theorem. In dimension zero the slice has even cardinality.

The volumes, numbers of components and final point counts arising by taking at most $d$ such levels and restricting to connected components are uniformly bounded. For clarity, bounded-degree probes form a finite-dimensional semialgebraic family. Level sets, closures and connected components in fibres again belong to finitely many semialgebraic families by Hardt triviality. Apply this inductively even if the actual policy selects parameters nondefinably. Uniform finiteness bounds the generic intersection counts with complementary affine planes. The Cauchy–Crofton formula then bounds volumes inside the fixed ball.

Maintain a cycle of the indicated type inside the current exact fibre with $F(Z)\ge f>0$ and mass at most $M$, where $M$ is the uniform bound. For $p>0$ take a component of the open part whose closure has filling cost at least $f$ divided by the uniform component bound, by subadditivity. Its frontier stays inside the previous frontier. Relabel this cycle and lower bound as $Z,f$. If the next probe is constant there, answer that value and retain the cycle.

Otherwise the distribution of its values under the mass measure has no atoms by real analyticity and connectedness. Partition the value axis into at most $2+2M/\tau$ consecutive slabs of mass at most $\tau$ using good cut levels, for any small $\tau>0$. For example perturb quantile cuts of mass spacing $\tau/2$ slightly to good levels. Include outside cuts with zero slices. If each cut cycle had filling cost less than $\tau$, choose fillings of mass at most $\tau$, taking zero on the outside. Each slab restriction plus its two adjacent fillings is a $p$-cycle of mass at most $3\tau$. These cycles sum to $Z$ by cancellation. Hence
$$
 f\le (2+2M/\tau) C_p (3\tau)^{1+1/p},
$$
impossible for sufficiently small $\tau$ depending only on the previous bounds. Answer at a cut with cost at least $\tau$ and retain that slice. After $d$ queries a positive filling bound persists independently of the policy. A cycle with bounded mass and small support diameter has small filling cost by coning to a support point, also for even zero-cycles. Thus two separated states remain. Exact answers are admissible at every tolerance, giving the first lower bound.

## 2. The stronger obstruction for stability

Answer zero on the first $n-r$ probes. Their common orthogonal complement contains an $r$-plane $U$. Let $X$ be its orthogonal projector divided by $r$. Answer the following $d-1$ probes at $X$. Some unit tangent at $X$ to the rank-$r$ stratum annihilates all these $d-1$ differentials. It annihilates the earlier differentials too since the corresponding nonnegative functions vanish at $X$.

A curve with this velocity differs from $X$ by distance at least $t/2$ at time $t>0$ small and gives the entire transcript within $O(t^2)$. Both estimates are uniform. In coordinates adapted to $U$, perturb the leading block and rectangle linearly along the tangent, fill the remaining block by Schur complementation and divide by the trace. The leading block starts at $I_r/r$ and perturbations have norm at most one, so second derivatives are bounded in a fixed neighbourhood. Conjugation back preserves norms. Taking $t$ a sufficiently small constant times $\sqrt\epsilon$ proves the stronger lower bound.

## 3. Stable elimination

Obtain the diagonal by $n-1$ coordinate readings and the known trace. All diagonal errors are at most $n\epsilon$. Given a pivot $i$, each other entry in its column costs $a$ readings by using normalized sums of the two coordinate vectors with a unit real-basis scalar on one of them. Subtracting the two diagonal terms recovers the real components by polarization. This works over the quaternions because the scalar pairing is the real part of the conjugate product.

At each stage the true remaining positive block $S$ is the principal block of the input minus the corresponding part of the rank-one terms already removed. Its diagonal and any requested column are therefore available to error $E=O_{n,r}(\epsilon)$ entrywise. Use a known upper bound $E$ in the recursion, valid simultaneously for all consistent states, enlarging the constant after each pivot. Choose an index maximizing the estimated diagonal. If the maximum is at most $4E$, every entry of $S$ is at most $5E$ in norm by positivity. Stop with zero remainder. Otherwise the true pivot $p$ is at least $3E$ and the maximum true diagonal is at most $p+2E$. In particular the pivot column $u$ has entries of size at most $2p$. For the estimated values the entrywise difference
$$
 \widehat u\widehat u^*/\widehat p-uu^*/p
$$
is $O(E)$ by expanding the numerator and using $\widehat p\ge 2p/3$. Thus the inductive error assertion holds with a larger fixed constant. Subtract the rank-one term and delete the pivot row and column. The true residual is positive and its rank drops by one.

After $r$ steps there is no remaining signal. This costs at most
$$
 n-1+a\sum_{j=1}^r(n-j)=d+n-r .
$$
Any higher-rank trace-one positive matrix consistent with this transcript obeys the same estimates. At an early stop its residual is small. At a full stop its residual diagonal is small because the rank-bounded input has zero remainder and both estimates come from the same data. Positivity controls the entire residual. The output may be replaced by a nearest admissible matrix at cost at most a factor of two.

## 4. Saving readings at the square-root scale

Perform only $r-1$ full elimination steps, retaining the early stop. In the remaining block, now of rank at most one, choose the next pivot as before. For each other entry $u_j$ of that column measure only $a-1$ real components. Its squared norm is $p S_{jj}$. The square of the omitted component is obtained by subtracting the measured component squares from this product. Using the diagonal estimates and truncating negative results at zero estimates its absolute value to $O(\sqrt{\epsilon})$, since the squared error in the sense of the difference of squares is $O(\epsilon)$. Thus at most $2^{n-r}$ candidate columns suffice. With suitable signs one column has entry errors $O(\sqrt{\epsilon})$.

Clip each column entry radially to the ball of radius $4\widehat p$, which contains the true entry. Form the rank-one terms using denominator $\widehat p$. The clipped norm bound makes this operation uniformly Lipschitz in the entries and the denominator on this cone, by the same expansion as in Section 3. Adding back previous terms yields a finite list of matrices, at least one within $O_{n,r}(\sqrt\epsilon)$ of the true matrix.

One last reading resolves the list uniformly. For any bounded number of unit Hermitian matrices there is a unit vector whose quadratic readings on all of them have absolute values bounded below by a common positive constant depending only on the number and dimension. Each individual zero set has empty interior by polarization and real analyticity. Compactness of the space of lists and continuity give both a uniform constant and a finite menu by taking a finite subcover. Apply this to normalized nonzero pair differences, padding by repeats when necessary. Choose a list member closest in this reading to the received value. Its reading differs from that of the good list member by $O(\sqrt\epsilon)$, hence so does its matrix in Frobenius norm. A singleton needs no comparison. At $\epsilon=0$ the same procedure is exact.

The cost is
$$
 n-1+a\sum_{j=1}^{r-1}(n-j)+(a-1)(n-r)+1=d+1.
$$
The finite sign list can be exponentially long. The theorem is about scalar measurement complexity.

## 5. An exact adaptive dimension law with faults

The argument of Section 1 also gives the following result for every compact model described in its general statement. Let $p_t(x)$ be a polynomial in the state and parameters, with $t$ in a nonempty open subset of Euclidean space, and suppose the family separates points of the model. Allow $b$ arbitrary corruptions and $e$ flagged erasures in addition to bounded noise on all remaining readings. Then the minimum budget for **any uniformly vanishing error** equals that for exact recovery:
$$
 d+1+2b+e .
$$
At this budget one gets a power law $O(\epsilon^\nu)$ for some $\nu>0$ depending on the model and family and fault budgets. The menu is finite. Policies may depend on tolerance. The same statement holds with a fixed semialgebraic parameter set if every pair of distinct states can be separated simultaneously with any finite list of other distinct pairs.

For necessity take the two states a uniformly positive distance apart in the shared transcript of length $d$. Erase $e$ subsequent answers and then return $b$ answers from each state in succession. Each state explains this transcript within budget. This lower bound holds even for arbitrary polynomial readings of fixed bounded degree from Section 1.

For sufficiency use the finite-list argument of [Adaptive recovery](../ExactObservationTheorems/Adaptive.md), here made over the reals. At zero noise track every set of points agreeing with any $i\le d$ earlier nonerased answers. Maintain dimension at most $d-i$. Each is semialgebraic of uniformly bounded complexity. Partition each into connected real analytic semialgebraic manifolds, in uniformly bounded number by semialgebraic cell decomposition with parameters (or uniform smooth stratification into Nash cells). Pick a pair of points on each positive-dimensional piece and require the next query to separate them. Also separate all distinct pairs in the union of the finite sets for $i=d$. This is a bounded number of tests. A single probe meeting all of them exists by hypothesis, or by taking the product of the nonzero difference polynomials on the open parameter set. A fixed finite menu suffices by spanning the dual of the bounded-degree polynomial space restricted to the parameter set by point evaluations. On every positive-dimensional piece the probe is nonconstant analytic, so every level drops dimension. Thus the induction holds and no two states agree with the same $d+1$ readings. Two explanations would share at least that many good positions.

To pass to bounded noise, clip all unflagged replies to one compact interval containing the noiseless ranges of the menu. Define the terminal loss to be the diameter of the set of all states consistent with the transcript within the specified tolerance and fault budget, taking the empty diameter as zero. This loss is upper semicontinuous jointly in answers and tolerance by compactness and the closed finite union of consistency conditions. Propagate it backwards by maximizing over replies, including legal erasures, and minimizing over the finite probe menu. Each step preserves upper semicontinuity, since the reply space is compact and the action set finite. The value at the root is zero at tolerance zero, hence tends to zero. All operations are semialgebraic by quantifier elimination. One-variable semialgebraic growth gives a positive power bound. Returning any consistent state gives that guarantee.

For trace-one low-rank matrices use unit probes. Simultaneous separation follows by normalizing a vector avoiding finitely many proper quadratic zero sets. Thus the fault law applies to the full rank-bounded model, with no assertion here of a particular exponent in the presence of faults.
