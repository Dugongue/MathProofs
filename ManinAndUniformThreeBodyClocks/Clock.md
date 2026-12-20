# An equally spaced clock for three positive masses

**Theorem.** There are fixed positive rational masses $(1/2,1/2,\mu)$, constants $0<a<b$ rational and a uniform compact bound on positions and velocities and positive lower bound on all mutual distances, with the following property. For **every** infinite binary word $w$ there is a spatial Newtonian solution within those bounds whose distance from body 3 to body 1 at physical time $j$ is below $a$ if $w_j=0$ and above $b$ if $w_j=1$, for every integer $j\ge0$. If symbol $j$ costs polynomial time in $1+j$, the initial state can be chosen polynomial-time computable in the requested number of bits.

In particular, for polynomial-time computable states in this bounded, separated regime the languages obtainable by polynomial-time reductions to a binary-time distance test with a fixed gap are **exactly EXP**. One fixed state suffices as a complete problem. The word and the resulting initial state can also be chosen of the same Turing degree for arbitrary words.

This addresses a variant of the fixed-data question raised by [Doron-Arad and Mossel](https://arxiv.org/abs/2612.22767). The state can have irrational coordinates, motion is spatial and the gap is constant. The argument is existential in the choice of finite tables. The central issue is that a return to a section need not occur at the scheduled physical time. The proof below controls that discrepancy for all future continuations.

## From flight times to a compact hyperbolic set

Normalize total primary mass and relative semimajor axis to 1 and take $G=1$. Write $r$ for primary separation, $P=2\pi$, and choose a sufficiently small positive rational eccentricity. The axial separation from the primary midpoint satisfies
$$
z''=-z((r/2)^2+z^2)^{-3/2},\qquad D^2=(r/2)^2+z^2.
$$
Use the classical Sitnikov coding theorem as stated by [Vasiliev and Pavlov, Theorem 1](https://arxiv.org/pdf/1709.03939#page=7). For large fixed $m$, every two-sided sequence in $\{m,m+5\}$ occurs as successive zero-gap labels. We only use that a gap labelled $s$ lies in $[(s-1)P,(s+1)P]$.

In phase modulo $P$, height and velocity, take the closure of the union of all these trajectories. It is compact. Indeed acceleration is bounded by a constant $A$, and on each gap of length at most $B=(m+6)P$ Rolle's theorem bounds speed by $AB$ and height by $AB^2$. Crossing speeds are bounded away from zero. Otherwise continuous dependence uniformly over starting phase gives an entire gap with $|z|\le1$. The coefficient in $z''+qz=0$ is then at least $2^{-3/2}$, so Sturm comparison bounds the gap by $\pi 2^{3/4}$, impossible. Thus limits still have transversal zeros in both directions with the same gap restrictions, by taking convergent subsequences of crossing times and using uniqueness at a double zero.

The zero section, with both velocity signs, has a continuous first return and continuous roof. Its return factors onto the full two-shift by the separated gap intervals. This gives positive flow entropy. In detail, lift the Bernoulli probability through the compact surjection (lift finite atomic approximations and take a weak limit), then average its iterates to obtain an invariant lift. Entropy is at least $\log 2$. Abramov's suspension formula divides by the finite mean gap. The same flow is a constant-roof suspension over the pericentre phase section, hence the period map there has positive entropy on the compact slice.

Localize the time-periodic Hamiltonian $v^2/2-1/D$ by a smooth spatial cutoff equal to 1 on a neighborhood of the compact trajectories and supported inside a large disk on a torus. Take an ergodic positive-entropy measure on the slice by the variational principle and ergodic decomposition. It is hyperbolic by Ruelle's inequality for the map and inverse in dimension two. [Katok approximation in Avila, Crovisier and Wilkinson, Theorem 3.3](https://www.math.uchicago.edu/~wilkinso/papers/acw2-14Sept2017.pdf#page=9) gives a positive-entropy horseshoe arbitrarily close to its support. Choose it close enough that every intermediate flight for one period stays in the unchanged region, by compactness and continuous dependence. On a horseshoe the dynamics has a finite type symbolic presentation by a conjugacy (use a clopen Markov partition on the zero-dimensional basic set). Two distinct equal-length loops at one vertex give a full two-shift for an iterate by free concatenation. Denote the resulting conjugacy by $h$.

Two points of this set can be chosen unequal even up to simultaneous negation of height and speed. Their distances differ at some rational delay $\tau\in(0,P)$, since identical squared heights throughout an interval imply equal or opposite solutions by uniqueness on a nonzero subinterval. Continuity gives two disjoint central cylinders of the same odd length with strictly separated distances at that delay. Concatenate their words with the first center at coordinate zero. For a new fixed iterate $F$ of the period map we now have a hyperbolic full shift whose current bit is distinguished by distance after delay $\tau$. Keep the original units for now.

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

Hyperbolic continuation for the selected iterate therefore preserves the conjugate full shift for all sufficiently small fixed rational $\mu>0$. Compactness preserves the delayed distance gap, clearance and bounded return times, with thresholds readjusted. Lift by taking initial angle zero, angular speed $\ell/r^2$, and center of mass and its velocity zero. The rotation angle subsequently has no effect on distance. So far only the sequence at delayed returns is controlled.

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

Write $\rho_\mu(s)$ for the time taken by one iterate $F$ from the section point coded by $s$ in the continued full shift. At zero mass this is a constant. By compactness there is a fixed $\eta>0$ such that at every coded return, changing the observation delay $\tau$ by up to $\eta$ still gives strict separation of the two distance ranges, uniformly for sufficiently small masses. Take $\eta<\tau$.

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

Set the past to zero. The delayed observation at actual time $\tau+jT$ differs from the prescribed delayed block start by less than $\eta$. Its bit is therefore correct. Shift the origin to $\tau$ and multiply lengths by $T^{-2/3}$ and times by $T^{-1}$, scaling velocities accordingly. Newton's equations retain the same masses. Choose rational $a,b$ strictly inside the rescaled separation interval. This proves the integer-clock assertion.

### Cost and scope

In the equal-means case $T$ is the roof on a constant code. Otherwise it comes from two fixed periodic codes. In either case it is polynomial-time computable by the section algorithm. The choice between cases is nonuniform and independent of the message. To evaluate a prefix sum of length $N$, compute each roof on its cyclic shift to error below $b_0/(4N)$ and approximate $jT$ to error below $b_0/4$. Reading windows from the repeated prefix and applying the fixed table algorithm costs polynomial time in $N+1$. Each new block uses one such sum from the already stored prefix. Thus computing the first $n$ symbols of the control sequence takes polynomial time in $n+1$ given the first $n$ message bits. Computing the initial state now uses the section algorithm, the fixed delay and the scaling. Conversely the word is computable from that state by finite-time integration and the gap. This proves the degree assertion.

For the upper bound, on a bounded uniformly separated solution the fixed-time polynomial integration argument applies on a uniform tube at each unit step. A fixed Lipschitz bound $L>1$ on the unit flow there makes total error at most $(j+1)L^j$ times the largest local or initial error. With $O(j+1)$ working bits and sufficiently large constants this keeps all approximations inside the tube and resolves the fixed gap. Hence time polynomial in $j+1$ suffices, exponential in the binary length. For hardness take the word at index with binary expansion $1x$ to be the answer to bounded universal acceptance on $x=(M,y,1^t)$ within $2^t$ steps, with malformed inputs and index zero mapped to 0. Simulation is polynomial in the index. This language is EXP-complete by polynomial padding. Equivalently a fixed multiplicative approximation factor $\lambda>1$ with $\lambda^2<b/a$ suffices to read the bits.

Finally the time-one map on a compact invariant set factors onto the full two-sided shift. Take the closure of all nonnegative integer translates of the states constructed above. All its forward observations lie in two disjoint closed ranges, and every one-sided word occurs. Intersect the nested forward images of this compact set. For any two-sided word take states realizing its tail from index $-n$ and translate them forward $n$ times. A convergent subsequence gives a point of the intersection realizing the whole word by continuity for every fixed positive or negative time. The observation map is continuous there by the gap and commutes with shift. This asserts a factor and requires no uniqueness of the physical state.

### Lean proof of the single-step inequality

The following lemma checks only the linear inequality used in the induction, with the two bounds on the increment doubled to avoid fractions.

```lean
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
theorem boundedDrift (b x y d : ℝ) (hb : 0 < b)
    (hx : -15*b ≤ x ∧ x ≤ 15*b) (hy : -2*b ≤ y-x ∧ y-x ≤ 2*b)
    (hp : y ≤ 0 → 8*b ≤ d ∧ 2*d ≤ 25*b)
    (hn : 0 < y → -25*b ≤ 2*d ∧ d ≤ -8*b) :
    -15*b ≤ x+d ∧ x+d ≤ 15*b := by
  rcases le_or_gt y 0 with h | h
  · obtain ⟨h₁,h₂⟩ := hp h
    constructor <;> linarith [hx.1,hx.2,hy.1,hy.2]
  · obtain ⟨h₁,h₂⟩ := hn h
    constructor <;> linarith [hx.1,hx.2,hy.1,hy.2]
```
