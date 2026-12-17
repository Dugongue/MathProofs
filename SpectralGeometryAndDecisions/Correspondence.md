# From invariant charges and rank cones to exact spectral limit sets

## An effective classification

Call a compact subset of a rational cube effectively closed relative to the halting problem if its relative open complement is a union of rational open boxes with a $\Sigma^0_2$ set of indices. Concretely enumerate possible exclusions together with witnesses. An exclusion is valid if its witness passes every finite check. In a countable cube use finite-coordinate cylinders. This is a description by negative information and does not provide a point of the set.

**Theorem.** Fix rational $1<D<2$ and a finite list of distinct rational stretches in $[1,2]$. There is a fixed rational affine embedding $L$ of the unit cube of the corresponding dimension into the measurement ball of [the drum theorem](Drums.md). For every nonempty compact connected $K$ in the unit cube the following are equivalent.

1. $K$ is effectively closed relative to the halting problem.
2. There is a computably presented Jordan drum with computable area and uniformly computable ordered eigenvalues at the specified stretches whose exact joint cluster set of normalized remainders is $L(K)$.

In the forward implication one can use the paired rooms with common geometric data and an ordinary computable algorithm, without a halting oracle. The test in the reverse direction needs neither the room description nor a bound on eigenvalue multiplicities. Connectedness is a hypothesis on the desired set. No general connectedness assertion for arbitrary drums is needed.

The forward construction also works in the countable cube with the affine profile embedding of Section 6 of [the drum theorem](Drums.md), using uniform convergence of profiles. This gives a realization of all the joint spectra of uniformly decidable events under invariant finitely additive probabilities, assuming the identification in [the invariant charge theorem](../InvariantChargeSpectra/Spectra.md). We prove the underlying effective construction here.

## 1. Scheduling visits without an oracle

Use the max metric on a finite cube or the weighted sum metric $\sum_{i\ge1}2^{-i}|x_i-y_i|$ on the countable cube. Both have effective finite rational nets. Finite-support rational points form the dense set in the countable case. Closed rational cylindrical boxes have computable distances, and all finite systems of closed box conditions, their open exclusions and rational linear inequalities can be tested by finite linear arithmetic after splitting disjunctions.

Arrange the given open boxes with their candidate witnesses as a computable list $U_i$, with an associated decidable check $R(i,s)$ for each stage. Repetition of a box for different witnesses is allowed. Define

$$
P_{m,s}=[0,1]^d\setminus
\bigcup_{\substack{i\le m\\ R(i,v)\ {\rm for\ all}\ v\le s}} U_i
$$

with the analogous countable product convention. For fixed $m$ these closed finite descriptions eventually stabilize to $P_m$. They increase in $s$, decrease in $m$, and $\bigcap_m P_m=K$. In particular $K\subseteq P_m$. By compactness $P_m$ lies in every prescribed neighborhood of $K$ for all sufficiently large $m$. No rate of stabilization is supplied.

For every $m\ge1$ take a finite cover by closed rational boxes of diameter at most $1/m$, cylindrical in the countable case. For each such box $B$ run one task. Search stages $s\ge m$ for $B\cap P_{m,s}\ne\varnothing$. On first success emit a rational point there and stop that task. Finite Boolean linear arithmetic supplies such a point, padded with zeros if needed. Dovetail with finite work at each global stage, in increasing stages $s$, and run each task only once to success.

Every box meeting $K$ eventually succeeds. Infinitely many points are emitted since $K$ is nonempty. Only finitely many come from bounded levels. For fixed $j$, all sufficiently late points satisfy the first $j$ stabilized exclusions since their levels and stages both tend to infinity. Hence the emitted sequence $x_1,x_2,\ldots$ has all cluster points in $K$, and every point of $K$ is approached by a subsequence. An early false exclusion can delay a visit but cannot permanently remove it.

## 2. Filling the jumps

The emitted sequence need not move by small steps. Straight interpolation between distant points could create unwanted limits. The following additional finite search preserves nonconvex sets.

Between $x_i$ and $x_{i+1}$ choose the largest $m\le i$ passing this test, evaluated at stage $i$ of the exclusion checks. Use a fixed finite rational $1/(10m)$-net of the cube and the two endpoints as vertices. Keep vertices within $1/m$ of $P_{m,i}$. Join two kept vertices when their distance is at most $1/m$. Require a path between the endpoints. If the approximation is empty the test fails. All distances in this finite test are rational and decidable by linear arithmetic, using only finitely many coordinates and zero padding beyond them. Use a single direct step if no level passes.

Each fixed $m$ eventually passes. Its approximation has stabilized and contains $K$. Both endpoints eventually lie within $1/(10m)$ of $K$. Any two points of $K$ can be joined by a chain in $K$ with successive distances below $1/(3m)$, since the chain components are relatively open and closed. Approximate the chain by the net. The resulting chain and its connections to the endpoints satisfy the test.

The selected levels therefore tend to infinity. For any fixed $j$ the interpolating vertices are eventually within a vanishing distance of $P_j$, by the prefix property. Thus they create no cluster points outside $K$. Keeping endpoints, including repeats, gives a computable sequence $y_i$ with exact cluster set $K$ and successive distances tending to zero. No decision of connectedness is part of the construction.

## 3. Passing from the schedule to a domain

In finite dimension choose the rational affine embedding into a closed subbox of the simplex interior constructed in [computable spectral limits](SpectralLimits.md). Lift each $L(y_i)$ by barycentric coordinates. In countable dimension take the measures $\mu_{y_i}$ of the infinite profile embedding. Both measure maps are continuous on compact spaces and computable in the weak metric. For the countable one the omitted tail after $k$ coordinates has mass at most $2^{-k}$. The lifted steps therefore tend to zero in the weak metric.

Interpolate on consecutive unit intervals, starting at time zero. At the clock $\log J_n$ choose pair parameters by effective rational approximation of the mixture weights. For countable mixtures truncate at $\lfloor\log_2(n+1)\rfloor$ and transfer the remainder to zero before rounding, so the total frequency rounding error also tends to zero. These prescriptions avoid taking a floor of an undecided computable real. One may interpolate using a rational approximation to the clock within $1/n$, since the path has a fixed Lipschitz bound.

The slow variation in the drum proof holds by the vanishing steps. The cluster set of the path is the lifted set, since interpolation within a vanishing step introduces no other limit. Equation (1) there proves the required assertion, including the profile version. All parameters used for the actual walls can be chosen rational before scaling by $r_n$, so the spectral computation in [Section 2 of the effective construction](SpectralLimits.md) applies. The geometry and its computability bounds are unchanged.

## 4. Recovering negative information from spectra

Suppose an area and ordered eigenvalues are computable as in the theorem. For each rational open box $U$ in measurement space and integer $m$, the following is semidecidable. There exists a rational $R>m$ away from the finitely many spectra with $F_R$ in $U$ at the listed evaluations. Dovetail over rational $R$ and candidate counts. At a fixed $R$, strict inequalities placing $R^2$ between consecutive eigenvalues in each list are semidecidable, as is membership of the resulting vector in $U$. Allow count zero below a first eigenvalue. All lists diverge to infinity.

An actual observation landing in the open box, including at a multiple eigenvalue, can be perturbed slightly to the right without changing any counts, by local finiteness and the convention of including ties. Continuity of the remaining factors preserves membership. A rational point strictly off the spectra can then be used. Thus existence of a real observation beyond $m$ is the very same test.

Enumerate with a halting oracle all pairs $(U,m)$ for which the test fails. Their boxes cover exactly the complement of the cluster set. A cluster point belongs to none of them. If every neighborhood of a point is visited arbitrarily late, nested neighborhoods produce a sequence converging to that point. This proves the converse after taking preimages under $L$. This argument avoids any claim that equality of computable eigenvalues is decidable.

## 5. Two transfers from previously developed results

**Invariant probabilities.** For uniformly decidable events $A_i$ on the positive integers, the source result [Which joint probabilities can computable events realize?](../InvariantChargeSpectra/Spectra.md) describes the joint probabilities under a single shift-invariant finitely additive probability by a $\Sigma^0_2$ family of finite-coordinate closed rational halfspaces. Each violated inequality is an effectively open union of rational cylinders. Therefore the joint spectrum has the required negative description. It is convex and nonempty in the setting of that result. The profile embedding realizes the whole joint spectrum on one computable domain, with a single frequency subsequence for all coordinates. Different subsequences for different coordinates would give only marginal ranges.

For a direct proof of the needed forward description in ordinary set theory, test a finite rational linear combination of the indicators, called $f$. Its maximal invariant average is the infimum over lengths $n$ of the supremum over starting positions of the average on an interval of length $n$. The upper bound follows by shift invariance, and the reverse follows by taking a weak-star limit point of nearly maximizing intervals of lengths tending to infinity, using subadditivity of the maximal sums. A strict rational upper cut on this maximum therefore has the form 'some length, some smaller rational bound, all starts'. The actual joint spectrum is compact convex by weak-star compactness and is determined by these finite-coordinate linear tests by separation. This derives the needed $\Sigma^0_2$ description independently of the harder realization direction of the source result.

**Linear rank cones.** For nonempty effectively closed convex $K$ in a finite cube, the same complement program gives the drum above and, by [Universal sections of a fixed linear rank cone](../UniversalRank/RankCone.md), Theorem 1, a rational parameter $a$ and a fixed linear rank projection with fiber at $(a,a^2)$ equal to $K$. After applying $L$, the fiber is exactly the joint spectral cluster set. The cone identification uses that earlier theorem. The spectral realization does not require its proof. The construction starts with the negative description of $K$. It does not extract that description from arbitrary rank inequalities.

For example the segment $[0,\alpha]$ for any upper semicomputable $\alpha$ in the unit interval supplies a common extremal value for a rank projection and a limiting spectral measurement after undoing the fixed affine calibration. A noncomputable endpoint is compatible with computability of each individual frequency. The broader relative description also includes nonconvex connected sets such as a circle, for which an affine image of a convex slice by itself could never suffice.
