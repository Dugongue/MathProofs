# OrientationReversingGradedSymmetriesAndNilmanifoldDegreeSigns

**Status: written proof, not independently audited.** Whether Z_{≤1} is a mapping degree set remains open.

The package [NilmanifoldTargetsAndTheDegreeSetZLeqOne](../NilmanifoldTargetsAndTheDegreeSetZLeqOne/) reduced the
realisation of Z_{≤1} = {…, −2, −1, 0, 1} to a sign condition (S): an inflexible chiral nilmanifold target whose
Carnot algebra carries a weight-W degree polynomial Π_c that is nonpositive and nonzero on integer matrices. The
candidate target was Dyer's nilmanifold. This package gives a general obstruction to (S) and applies it: (S) fails
for Dyer's target, under a stated reading of its structure constants.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1.2 | Π_c(A_α B) = det(α)·Π_c(B) for every graded automorphism α of the Carnot algebra | PROVED |
| **Thm 1.3** | If the Carnot algebra has a real graded automorphism of negative determinant, every pure-weight degree polynomial takes both signs or is zero, so (S) fails | PROVED |
| Cor 1.4 | Odd total weight W kills (S) (dilation by −1) | PROVED |
| Cor 1.5 | Multigraded Carnot algebras: (S) needs every component of the multiweight even (Heisenberg: (2,2)) | PROVED |
| Prop 2.1 | Filiform targets: Carnot algebra L_n allows (S) only for n ≡ 3 (mod 4); Q_n with n ≡ 0 (mod 4) fails | PROVED |
| Remark 3.1 | Dyer's algebra as printed in the literature violates Jacobi at (X1,X2,X5) and (X1,X2,X7), and its support is Z²-homogeneous, so the printed table records leading terms only | PROVED |
| **Prop 3.2** | Any algebra with the printed leading terms (weights 1,1,2,3,3,4,4,5,6) has lower central quotients of dimensions 2,1,2,2,1,1, total weight W = 29 (odd), multiweight (13,16): **(S) fails for Dyer's nilmanifold** | CONDITIONAL on that reading of Dyer's structure constants |

So the pure-weight route to Z_{≤1} is closed for Dyer's target: every free-nilpotent pure-weight source has a degree
set equal to {0} or meeting both signs.

## Open questions

1. An inflexible chiral nilmanifold of dimension ≥ 4 whose Carnot algebra has even total weight and no
   orientation-reversing graded automorphism (candidates: Carnot algebras L_n, n ≡ 3 mod 4; Q_n, n ≡ 2 mod 4; Carnot
   algebras whose reductive automorphisms are only the dilations), and (S) for it.
2. Dyer's exact structure constants from the original paper; the conclusion here assumes lower central quotient
   dimensions 2,1,2,2,1,1.
3. Mixed-weight sources into Dyer's nilmanifold.

## Credits

The realisation problem is due to C. Neofytidis, S. Wang and Z. Wang. The example is due to J. L. Dyer; its structure
constants are taken from the survey of J. M. Ancochea Bermúdez and R. Campoamor-Stursberg. The classification of
graded filiform algebras is due to M. Vergne. The reduction and the degree polynomial are from the repository package
cited above.

Full proofs: [Proof.md](Proof.md).
