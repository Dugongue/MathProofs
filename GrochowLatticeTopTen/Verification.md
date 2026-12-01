# Verification and scope

The tensor proof was reviewed for covariance, recognition and exact witness recovery, count of common invariant subspaces, both adjoint types of commutant fields, Fourier estimates for the partial and full Grams, and the primary-sector moment bounds. The finite controls used all 64 alternating matrices of side four over \(\mathbb F_2\), all 59,049 symmetric matrices of side four over \(\mathbb F_3\), and twelve covariance checks at side eight.

The arithmetic proof was reviewed for the Schur–Zassenhaus fixed-point argument on each component torsor, the upper-central-series power bound, the quantitative Chow-form reduction and quotient-identity specialization. The distribution circuits have identical common headers, and the conditional distances are zero if any degree accepts and one if all pairs of orbits are disjoint. Exhaustive controls tested 102,170 affine permutations of small abelian primary groups.

The quiver proof was reviewed for the projective determinant stabilizer including its tangent scheme, explicit regular frames, entire orbit intervals and associated-graded recovery. Sixty finite-field encodings checked the anchor recovery under random conjugations, and 1,733 exact evaluations checked the determinant formula. The flag statement concerns the labelled triple representation.

The pencil proof was independently reviewed for the variable slice mixer with at most two spectral points, descent of bounded-monomial-support derivations, and the rectangular lower-bound specialization. Finite controls checked 1,014 kernel transports and 3,915 padded-size cases. Lean verified both statements in PencilCore.lean, including the power transport and the one-factor identity. The transitive dependencies are among propext and Quot.sound. These formal checks cover the stated identities. The full proof-complexity theorem is written.

The estimated positions compare with the Grochow research ranking, with unrelated previous top-30 results excluded from the comparison. Public priority and external peer review remain open.
