# Higher-order Goldbach signs and integral additivity at gap two

## What is proved for tensors

Take two integer three-tensors of integral rank exactly two above their respective rational third flattening ranks. The [gap-two theorem](GapTwo.md) gives **exact integral additivity** if either tensor satisfies any of three conditions.

* Its third slices generate every integer matrix in their rational span.
* Its rational tensor rank exceeds its third flattening rank, even by just one.
* At some prime where the flattening rank is preserved, the tensor rank over that prime field exceeds the flattening rank.

The [two-dimensional cross span](TwoCross.md) and [three-dimensional cross span](ThreeCross.md) arguments continue the earlier case analysis. The last case uses [simultaneous elimination of two products](Elimination.md). The remaining possibility has two nonsplit slice lattices and neither block exhibits a rank gap over the rationals or at a prime of full flattening rank. We do not resolve arbitrary gap-two pairs or arbitrary lists of such tensors.

## What is proved for Goldbach

For even $n\ge4$, $R$ counts ordered prime pairs. The [higher-order tests](Filters.md) at even orders have the form
$$
G_k=-R+T_k+\frac{P(1/D)}{4n},\qquad T_k\ge0.
$$
Here $P(t)=\sum_{p\le n-2} t^{\Omega(n-p)-1}$ over primes, and $D=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil$. The regularizing term lies in $(0,1/4]$.

* [High orders](HighOrders.md) bounds the positive tail above and below at every sufficiently large target with a fixed least omitted prime $q$. In the specified growing range of orders its ratio two orders later is asymptotic to $(qD-1)^{-2}$. The note also gives explicit stopping rules valid at all targets, including a change of variable for the Taylor approximation.
* [Integer recovery](Congruences.md) uses residues at $-3$ and a real error interval to recover the exact count from still fewer Taylor coefficients. The saving in the sufficient number of coefficients tends to infinity. This is a statement about the data needed for reconstruction. Direct prime-pair counting may be easier.
* [The filter law](FilterLaw.md) estimates the signs up to any fixed normalized error outside a power-saving exceptional set, including a possible real-zero term. [The nonresidue estimate](Nonresidues.md) shows that a sufficiently close real zero of a specified character type would force simultaneous positive signs on many represented targets for any fixed finite list of orders. Existence of such a zero is not assumed in the unconditional results.

The tail estimates and exact reconstruction do not prove that the constant coefficient $R$ is positive. Even a single unrepresented target would defeat all the signs. **Goldbach remains unresolved.**

The main arguments are written proofs, without Lean verification. [Reproducible checks](Checks.md) test the arithmetic, finite character identities and the local choices in the elimination argument. Earlier supporting proofs are included so the package can be read independently.
