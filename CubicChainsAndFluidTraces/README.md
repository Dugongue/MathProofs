# Cubic chains and fluid traces

[Two ends of one observation](TwoEnds.md) uses one fixed list of horizontal initial velocities for the three-dimensional Navier–Stokes equations. The free heat flow gives zero vertical velocity everywhere. For the nonlinear flow we read only the vertical velocity at the origin.

* At time zero compare two finite sets of equally excited fields by asking whether their readings approach one another. For every decision oracle $A$, keeping one member of each marked pair according to $A$, this relation has a polynomial-time complete invariant relative to $A$. Selecting a canonical representative in polynomial time relative to $A$ is equivalent to $\mathsf P^A=\mathsf{NP}^A$.
* At infinity keep exactly the same fields. Allow real unit coefficients subject to one linear equation $a=rb$. The set of slopes admitting decay $o(t^{-3/2})$ is complete analytic. The corresponding set of nonnegative integers is $\Sigma^1_1(A)$-complete. Replacing little oh by big oh admits every real slope.
* For a sequence of prime slopes the passing directions are homeomorphic to spaces of infinite chains on one smooth rational affine cubic. Each chain matches the image ideals of consecutive bottom lattice lines under two integral covectors related by a single shear.

The short-time test uses finite names. The late-time test quantifies over a Hilbert sphere. Neither assertion presumes a finite procedure for measuring the limit.

## Proofs and further results

1. [Two ends of one observation](TwoEnds.md) proves the simultaneous statement by superposing two initial data maps and controlling the nonlinear interaction in both time limits.
2. [Canonization](Canonization.md) proves a threshold for positive incidences. Two groups of harmonics admit a minimum representative by integral flow. Three groups suffice for equivalence with $\mathsf P=\mathsf{NP}$. A signed construction gives the oracle result.
3. [Traces at time zero](Trace.md) proves the sharp exceptional dimension $2(1-s)$ for $1/2<s<1$. At $H^1$ the vertical trace always vanishes. At $B^1_{2,\infty}$ every compact metrizable space occurs as a space of passing directions, and an arbitrarily slow diverging loss allows every Polish space.
4. [Decay at infinity](Signal.md) proves the non-Borel projection theorem with orthogonal band-limited data of identical radial energy spectrum on the unit sphere.
5. [Two consecutive pairings](Lifts.md) gives the cubic and the homeomorphism. Every finite chain length is possible at every designated starting prime. The ranks of well-founded examples are cofinal in the computable ordinals.
6. [Strong approximation](Approximation.md) gives a separate family of sections on the parameter space of a single cubic. Integral solubility can be undecidable even with pairwise isomorphic local models on the distinguished subsequence. Over any number field, strong approximation after arbitrary codimension-two deletions holds exactly when the omitted places include a finite or complex place.

These are informal mathematical proofs. The constructions use the earlier [velocity observation](../OneCubicAndOneSensor/Sensor.md) and [cubic realization](../EverywhereLocal/Cubics.md).
