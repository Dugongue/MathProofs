# Hilbert functions, sums of squares and small tangent spaces

These proofs concern general forms. Generality means a nonempty Zariski open set for each specified choice of numerical parameters.

## Fröberg's conjecture

Let $n$ be the number of variables and $d$ the smallest generator degree.

* [Parity and nested kernels](Parity.md) gives the predicted Hilbert function through $2d-n+1$ in arbitrary characteristic, for any number of generators of arbitrary prescribed degrees. For fixed $n$ and sufficiently large $d$ this gives the entire series with at least $2^{n-1}+1$ generators of the least degree.
* [An interval uniform in the number of variables](GeoFroberg.md) gives the prediction through $\lfloor7d/6\rfloor$ for $n\ge5$. [Asymptotic products](GeoAsymptoticFroberg.md) gives a separate argument for spaces without the nesting assumption, and treats independence through $2d-1$ below the critical count for large $d$.
* [The critical case](GeoCriticalFroberg.md) gives the full series in characteristic zero for $2^{n-1}$ equal-degree generators and fixed $n\ge3$ for large $d$.
* [The first Koszul degree](GeoSquares.md) and [a transfer using power substitutions](BeyondSquares.md) give the prediction through $(2+\delta_n)d$ for **fewer** than $2^{n-1}$ generators, even of unequal degrees, for fixed $n\ge3$ and large $d$ in arbitrary characteristic. Here $\delta_n>0$ depends only on $n$.

In particular for equal degrees in characteristic zero, fixed $n\ge3$ and large $d$, the interval through $(2+\delta_n)d$ holds uniformly in the number of generators. The general conjecture beyond these ranges is not asserted.

## Identifiability

Fix $m\ge2$ and a power $k\ge2$ over the complex numbers. For sufficiently large $d$, a general sum of $r<k^m$ powers of degree-$d$ forms in $m+1$ variables has a unique length-$r$ presentation modulo its natural symmetries.

* [Squares](GeoIdentifiability.md) have orthogonal symmetry. The proof uses Freiman dimension, associativity and varieties of minimal degree.
* [Higher powers](GeoPowers.md) admit permutations and individual roots of unity. The proof gives a strict multipoint Seshadri bound at $k^m-1$ points via integrality of all curve fibers of a general system. It includes an explicit degree threshold.

## Apolar algebras

[Small tangent spaces](GeoSmallTangents.md) gives a characteristic-independent induction in four variables starting from socle degree 27. The deduction of the Iarrobino–Kanev conjecture in the stated range uses prior work for the initial degrees and the other dimensions, including integer certificates from the cited preprint. Those certificates are external inputs and have not been independently reproduced here.

All proofs are informal research manuscripts for independent mathematical review.
