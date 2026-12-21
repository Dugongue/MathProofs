# One common parameter for sparse scalar lists and arbitrary lacunary motions

The two kinds of parameter freedom in [TrimmedFibres](TrimmedFibres.md) and [AllVelocities](AllVelocities.md) can be used together. Taking an intersection of two independently produced sets of scales would not justify this, even if both had Hausdorff dimension one.

**Theorem.** Fix $\epsilon,g,\mathcal U$ as in [the trimmed theorem](TrimmedFibres.md). There is a compact $E\subset[0,1]$ of measure greater than $1-\epsilon$ with the same two nullity conclusions for all the prescribed sequences. A full-measure Borel subset $E_*\subset E$ has the following property. Take

* any sequence $x_j\in E_*$ and $u^{(j)}\in\mathcal U$,
* any bounded admissible speed list $(w_i)$ as in [AllVelocities](AllVelocities.md), with a corresponding family of functions $f_i(0)=0$, $w_i\le |f_i'|\le 2w_i$ on $[0,1]$, sharing a common Hölder bound on their derivatives,
* bases $y_i$ from any finite subset of $E_*$, or all from one compact set of a fixed increasing exhaustion of a full-measure subset of $E_*$.

There are $\delta_j>0$ tending to zero depending only on the first group of data such that for every $c_j=O(\delta_j)$, the solutions of
$$
 x_j+t c_j u_l^{(j)}\in E_* \quad(j,l\ge1),
 \qquad y_i+f_i(t)\in E_*\quad(\text{all }i)
$$
have Hausdorff dimension one and infinite Hausdorff $g$-measure in every $(0,\eta)$ with $0<\eta\le1$. Either group of constraints may be absent. All choices can be made after the host is constructed. In particular the linear motions $f_i(t)=t v_i$ allow completely independent velocities with bounded counts in each multiplicative factor of two.

## Construction

Follow [TrimmedFibres](TrimmedFibres.md), with its first group of linear motions called the prescribed group below. Use $2h+2$ periodic fine frequencies at stage $h$. As in [AllCoefficients](AllCoefficients.md), within the gate the periodic deletion requires **all** these stripes simultaneously. The scale exclusion proof works unchanged with $2h+2$ in place of $h+1$: choose the probe count using the probability of hitting a box of volume $p^{2h+2}$, then impose the finite lower bounds on the successive frequencies. The fixed-scale nullity test still uses the separate random deletion.

For $E_*$ keep the earlier endpoint and gate conditions of the trimmed proof. Replace the divergence condition there by the requirement that eventually **at most one** frequency per stage satisfies $\|Qx\|\le2p$, using distance to the nearest integer. This leaves full measure since even the union of the stripes at a stage has measure at most $4(2h+2)p$, summable by our choice of $p=p_h$. We use this allowance in choosing the safe coordinate and in preserving the watched positions.

Handle the motion group with maximum speed parameter $h$, at most $h$ parameters in each dyadic factor of two, derivative Hölder bound $h$ and exponent $1/h$. Retain for its gate test the speeds at least $\gamma/2$ as in [AllVelocities](AllVelocities.md). Watch its first $h$ terms whose $w_i$ is at least $1/h$, keeping these too. Include the usual at most $h^2$ watched positions of the prescribed group. As before watches apply after the initial stage in each starting band. All lower speed bounds for watches in the previous-endpoint and gate preimage estimates remain valid, since these estimates need only monotonicity and the lower derivative bound, with upper derivative bound at most $2h$. Choose $p$ sufficiently small for the stated budget, all these estimates and the lacunary bound below. It can be chosen before making the gate.

## The first coordinates

Use the first $2h+1$ frequencies for the prescribed group. In the rank separation step there are at most $h$ unsafe frequencies, since any $h+1$ of them would give the same independence contradiction, using their original order. There are also at most $h$ distinct frequencies that are bad at one of the at most $h$ prescribed bases, provided each base has at most one bad coordinate. This leaves a safe frequency $j$ with $\|Q_j x_l\|>2p$ at every active prescribed base. Consequently the safe displacement bound protects all retained prescribed terms from the periodic deletion.

For every watched point of **both** groups, impose the $4hp$ stripe clearances at the other first $2h$ frequencies. The estimates of Section 3 of [TrimmedFibres](TrimmedFibres.md) still apply with adjusted constants. In detail, on a union $W$ of at most $C$ intervals, a watching trajectory of the second group at frequency $Q$ spends at most
$$
 16hp |W|+2Ch2^b/Q
$$
inside this stripe. This follows by integrating along the monotone image with upper-to-lower derivative ratio at most two. The same bound holds for the linear watches. There are at most $h^2+h$ watches, so we can make the relative loss below $1/(10(2h+1))$ on the required sets by choosing $p$ small first and taking each successive $Q$ sufficiently large. Component counts are bounded uniformly using monotonicity and bounded total variation. The rank integral is applied only to the prescribed group, and the safe index itself carries no watch clearance requirement. The resulting good set in each permitted depth-$b$ interval $J$ has length at least $D|J|/8$ as in that proof, with a uniformly bounded number of interval components. The constant $D=(p/4)^{N_1}$ uses an upper bound $N_1$ for the number of retained prescribed positions.

## The last coordinate

At $Q=Q_{2h+2}$ protect every retained motion and every watched prescribed point, with margin $4hp$. In the notation of [the finite phase estimate](AllVelocities.md) there are at most $h+h^2$ speeds in a factor of two. For the prescribed watches use their absolute velocities as speed parameters. Thus one may choose the grouping factor $L$ first using $h+h^2$ and then take $p$ so small that the estimate holds with $4hp$ in place of $3p$. All these speeds are bounded between $\min(\gamma/2,1/h)$ and $h$, so the phase estimate guarantees a fraction $c>0$ known before $b$.

To use that estimate on the surviving union of intervals in $J$, subdivide into dyadic cells of one much finer depth $b'$ and keep cells contained in the union. The uniform component bound gives a single $b'$ retaining at least $D|J|/16$. Choose $Q$ sufficiently large for the phase estimate at this depth for every $d\le b$ and phase amplitude $R=Q2^{-d}$. This order also permits the required lower bounds on $Q$ in the exclusion test. The good fraction of $J$ is now at least $cD/16$. The last coordinate protects the motion group regardless of the bases' stripe values.

## Transfer and iteration

For the fine marks use the combined count $N$ of retained positions as an upper bound. The number of sup norm boxes for the motion trajectories has logarithm $o(1/\Delta)$ by the interpolation estimate of [AllVelocities](AllVelocities.md). The additional prescribed data need only polynomially many boxes, using the bases and velocities. Separate all finite choices of positions and watches, and select representatives from the actual tuples passing the required base tests with $J$ permitted. The bounded differences proof for the marks therefore retains a fraction at least $cD(1-p)^{9N}/64$ of $J$ with the required clearance. In transferring a representative to its box, take $Q_{2h+2}\Delta$ sufficiently small and then take a sufficiently fine final depth. A prescribed base has margin greater than $2p$ at the representative's safe index and the representative's common displacement tolerance is $p/4$. Hence each transferred prescribed position is still outside the stripe of radius $p$ in that coordinate. The motion group keeps the last stripe clearance above $2hp$, and watched positions keep this same bound at every coordinate except possibly the one safe index. These are exactly the tests needed at the next level of typicality.

Allowing for the initial discarding of at most half the subintervals, take $\sigma_h=cD(1-p)^{9N}/128$, known before choosing $b$. The gauge estimate and activation thresholds of the trimmed proof now apply verbatim, with the new at-most-one-bad-coordinate property in place of the divergence condition. A motion base needs only the uniform gate and earlier-endpoint clearance, available from a common threshold for a finite set or on the compact exhaustion. All motion speeds are bounded for the family under consideration. Hence the initial band can be taken small enough for all of them, independently of their number. Every fixed motion eventually becomes a watched position. Exact endpoint coincidences again discard at most countably many scales by strict monotonicity. This proves all the conclusions. $\square$
