# TwoCoveringsAndRanksInsideFourProductSystems

**Status: written proof, not independently audited.**

H_n asks whether a linear system over Z plus n product constraints l·l′ = l″ (integer affine forms) has an integer
solution. [CongruentNumbersInsideThreeProductSystems](../CongruentNumbersInsideThreeProductSystems/) placed rank
positivity for elliptic curves with full rational 2-torsion inside the support-3 part of three-product systems. This
package asks where rational points on nontrivial 2-coverings (Tate–Shafarevich-type elements) fit, and what can be
said about the support-2 stratum.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1.2 | For E: y² = (x − e_1)(x − e_2)(x − e_3) and a nontrivial class ξ = (b_1, b_2), the 2-covering C_ξ has a rational point iff one of 15 explicit H_4 instances is solvable. The instances are four squares tied by two linear relations, with the nonvanishing condition replaced by a parity congruence. Each is a determined instance of exact rank 2 | PROVED (Kummer map / 2-descent quoted) |
| Cor 1.3 | If H_4 is decidable, then for every E/Q with full rational 2-torsion, E(Q)/2E(Q), the rank, and the image of the 2-Selmer group in Ш[2] are computable unconditionally. Today this needs finiteness of Ш[2^∞] | PROVED (reduction) |
| Rem 1.4 | No presentation of C_ξ itself with three products exists when C_ξ(Q) = ∅ (from the earlier three-product-curve theorem); the natural shared-square construction exists exactly when C_ξ has a rational point. Other H_3 encodings remain open | PROVED / OPEN |
| Prop 2.1 | Support-2 three-product disjuncts are decidable when the argument lattice has rank ≤ 3, or when the individually affine product's right side lies in the span of its own two arguments and 1 | PROVED (Siegel / Grunewald–Segal, Baker–Coates, genus-zero algorithms quoted) |
| Prop 2.2 | Every remaining support-2 disjunct is equivalent to finitely many special quartic equations in ≤ 5 integer unknowns (the individually affine product is a graph over a codimension-one lattice, after congruences) | PROVED |
| Rem 2.3 | Every support-2 cone disjunct (both equations homogeneous quadratic) is decidable in any number of unknowns. This sharpens the earlier "no smooth genus-one cone in four unknowns" remark; rational points on curves can enter support 2 only through non-cone encodings | PROVED |
| — | A recognised open problem inside the non-cone support-2 stratum; deciding it (product × Pell included) | OPEN |

## Open questions

1. Put the 2-covering question, or the rank, into H_3 by an encoding that does not present C_ξ as a three-product curve.
2. Decide the special quartics of Prop 2.2, starting with the case where the individually affine product asks that an
   affine function on a quadric factor with both factors in prescribed residue classes.
3. Curves without full rational 2-torsion: their 2-coverings are quartic double covers, and four products do not
   obviously suffice.

## Credits

J. H. Silverman and J. W. S. Cassels (2-descent with full 2-torsion, 2-coverings, Ш); C. L. Siegel, F. Grunewald and
D. Segal (one quadratic equation); A. Baker and J. Coates (genus one); D. Poulakis and E. Voskresenskaya (genus zero).
The three-product framework and the class R_3 are from the repository packages ProductSystemsExactRankReduction,
ThreeProductGenusOneCurves and CongruentNumbersInsideThreeProductSystems. That a 2-covering is a pair of diagonal
quadrics is classical; no priority is claimed for the descent ingredients.

Full proofs: [Proof.md](Proof.md).
