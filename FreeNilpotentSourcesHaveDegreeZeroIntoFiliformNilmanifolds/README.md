# Free-nilpotent sources have degree zero into filiform nilmanifolds

**Status: written proof, not independently audited.** Whether Z_{≤1} = {…, −2, −1, 0, 1} is a mapping degree set
remains open.

The package [NilmanifoldTargetsAndTheDegreeSetZLeqOne](../NilmanifoldTargetsAndTheDegreeSetZLeqOne/) reduced Z_{≤1} to a
sign condition (S): an inflexible chiral nilmanifold N and a pure-weight homology class of a free nilpotent algebra whose
degree polynomial Π_c into N is nonpositive and not identically zero. The package
[OrientationReversingGradedSymmetriesAndNilmanifoldDegreeSigns](../OrientationReversingGradedSymmetriesAndNilmanifoldDegreeSigns/)
killed odd total weight and orientation-reversing graded symmetries, leaving filiform targets with Carnot algebra L_n,
n ≡ 3 (mod 4), as candidates. This package shows such targets exist (Favre's algebra), and that the free-source route
still gives only degree 0 into them.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For any Carnot target G with d generators: all pure-weight degree polynomials Π_c (every rank k, class s) vanish iff the volume class of G pulls back to zero in H^n of the free nilpotent algebra f_{d,s₀}, s₀ = class of G | PROVED |
| Thm 3 | Separation criterion: if some multidegree functional puts every element of ker(f_{d,s} → G) strictly above a complement, the pull-back of the volume class is nonzero iff G is itself free nilpotent | PROVED |
| **Thm 4** | For Carnot algebra L_n, n ≥ 4 (separate by y-degree): the pull-back vanishes, so **every free-nilpotent pure-weight source has degree set {0}** into any nilmanifold with Carnot algebra L_n | PROVED |
| Prop 5 | A characteristically nilpotent rational filiform g with gr g = L_n, n ≡ 3 (mod 4), gives D(N, N) = {0, 1} (inflexible and chiral) | PROVED |
| Example | Favre's 7-dimensional algebra is such a target (Jacobi identity and gr g = L_7 checked by hand; characteristic nilpotence as cited) | PROVED modulo cited CN |
| Cor 6 | The L_n candidates, Favre's nilmanifold included, do not realise Z_{≤1} through pure-weight free sources | PROVED |

Sanity checks: n = 3 (Heisenberg, = free nilpotent of class 2) gives Π = c·det(A)², as in the parent package; n = 5 is
checked by an explicit cochain computation.

## Open questions

1. Carnot algebras Q_n (n even), where the separation criterion does not apply: does the volume class survive pull-back
   to f_{2,n−1}? (Q_n with n ≡ 2 mod 4 is still allowed by the sign obstruction.)
2. Mixed-weight source classes (weight below W), whose degrees are not leading-term polynomials.
3. Any Carnot algebra admitting an inflexible chiral filtered deformation for which the volume class survives in the
   free nilpotent algebra of the same class; Theorem 3 says the defining relations must not have extremal multidegree.

## Credits

The realisation problem is due to C. Neofytidis, S. Wang and Z. Wang. The example algebra is due to G. Favre, taken from
the survey of J. M. Ancochea Bermúdez and R. Campoamor-Stursberg on characteristically nilpotent Lie algebras. The
classification of naturally graded filiform algebras (L_n, Q_n) is due to M. Vergne. Poincaré duality for Lie algebra
cohomology of unimodular algebras is classical (Hazewinkel). Builds on the two repository packages cited above.

Full proofs: [Proof.md](Proof.md).
