# Tensor isomorphism, smooth Fano hypersurfaces and stabilizer quotients

**Research proofs for review.** The geometry and polynomial-map reductions are unconditional in the stated models. The subgroup methods specify what must be supplied or recovered. No priority claim is made. Unrestricted reduction of special-linear tensor isomorphism to ordinary tensor isomorphism over $\mathbb F_3$ and the unrestricted UP upper bound remain open.

## Main theorem

For every fixed prime $p$, ordinary three-tensor isomorphism (TI) over finite fields of characteristic $p$ reduces in deterministic polynomial time to **abstract isomorphism of smooth Fano hypersurfaces of degree $p+1$ over the prime field**. The reverse reduction holds over the prime field in dimension at least four. For each format all the constructed hypersurfaces have the same zeta function. Even their functors of points on finite commutative $\mathbb F_p$-algebras are naturally isomorphic.

The [cubic construction](algebra.md) and [hypersurface theorem](counting.md) give the proof. The first builds a cubic whose polarization remembers the entire typed comparison. The second uses a homogeneous degree $p+1$ form $P$ obtained from the cubic and writes the hypersurface as
$$
 P(x)+(x^{[p]})^t u+(x^{[p]})^t y-(y^{[p]})^t x
                   +(u^{[p]})^t v-(v^{[p]})^t u=0 .
$$
The five terms after $P$ enforce smoothness and cancel dependence on $P$ in the character sums. Full polarization kills those terms. Its radical singles out the quotient carrying the encoded data.

* Over $\mathbb F_2$ the output cubics are rational by projection to two complementary planes. Over $\mathbb F_3$ the output quartics have a generically double cover of a product of projective spaces. In every case the hypersurfaces admit a degree-$p$ purely inseparable parametrization.
* With Frobenius marking, two outputs are isomorphic over the algebraic closure exactly when the original inputs compare over their prescribed finite field. Without the marking, for a single prime-field tensor the construction has linear variable count. In that version one zeta class contains $p^{\Omega(n^3)}$ distinct prime-field isomorphism classes along the output dimensions $4n-2$.
* A supplied rational projective isomorphism gives an original comparison by linear algebra. Every such comparison has the same explicit lift count, given in [equation (3)](counting.md). In particular automorphism orders transfer up to a known factor.
* The finite-algebra statement uses a field-compatible point matching followed by smooth lifting in local rings. It gives no global regular isomorphism. The distinction matters even when testing every finite extension and all finite infinitesimal thickenings together.

## Polynomial permutations

[Section 5](counting.md#5-polynomial-permutations-with-a-common-square) gives degree-$p$ homogeneous polynomial maps whose **compositional square is entrywise $p^2$-powering**. All are conjugate as permutations over every finite extension, compatibly across fields. Linear conjugacy of the maps still captures TI, even if the comparison problem allows independent affine changes on the two sides. The result holds for formal equations and for functions on prime-field points. In the binary case the permutations on the original points are quadratic involutions.

## Signs and stabilizers

The following three results use ordinary TI decisions over $\mathbb F_3$ or construct explicit diagrams.

| Starting point | Result |
|---|---|
| [A finite subgroup whose regular module occurs in bounded tensor degree](circuits.md) | Construct the exact comparison set modulo that subgroup after alignment. The self group becomes its normalizer quotient. A cyclic three-group of arbitrary order needs degree at most three. Boundedly many cyclic stages also suffice. |
| [An accessible projected prime-power subgroup, at a fixed prime other than three](matrix.md) | Construct an equivariant polynomial-size set spanning the represented algebra. Logarithmic bounds on multiplicity times endomorphism-field degree suffice for ordinary TI to recover the joint signs. With supplied Sylow two-subgroups and no multiplicity bound, reduce to fixed signs on commutator-fixed spaces. |
| [Matched nilpotent actions on a measured orthogonal space](structure.md) | After removing paired layers, only one-dimensional sign types need further determinant tests. For a supplied odd Sylow subgroup outside characteristic three, only its fixed space remains. A spinor test can still encode full SL with an explicit central fixed-point-free cyclic Sylow subgroup. |

These are compatible with the [previous alignment and projection results](../ExteriorSquaresAndTensorOrientation/README.md). A supplied Sylow three-subgroup of the full self group meeting the regular summand test can be divided out of its normalizer without losing any attainable sign. The resulting group has order prime to three. If a projected Sylow two-subgroup is then accessible, the fixed-sign reduction applies to the new diagram. A supplied subgroup of a projected group alone does not give a lift for the normalizer quotient construction.

On the hypersurfaces, all rational ambient comparison determinants over $\mathbb F_3$ are already positive. The original three signs survive on intrinsic subquotients with designated bases. Thus the subquotient problem still captures SL. Replacing those tests by a single ambient determinant would lose the requested information.

In particular the hard rigid case remains. A trivial self group makes all signs fixed and supplies no nontrivial subgroup with which to shrink a large unknown linear identification. No smoothness or point-count argument here recovers that identification with ordinary decisions alone.

All arguments are pure mathematics. There are no computational experiments or proof-assistant checks.
