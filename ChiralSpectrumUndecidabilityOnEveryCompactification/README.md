# ChiralSpectrumUndecidabilityOnEveryCompactification

**Chiral spectra of intersecting D6-branes on arbitrary integral 3-cycles of one fixed orientifold: decidable when the whole spectrum is prescribed, Σ⁰₁-complete for partial spectra once b₃ ≥ 6.**

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

## Summary

Fix a compact orientifold (X, σ) with O6-plane class o, tadpole class Q, and K-theory probe classes, and let D6-brane stacks wrap arbitrary integral 3-cycle classes. Split each class into its σ-even and σ-odd parts, x = Π + σΠ and y = Π − σΠ. Then the complete chiral spectrum of ∏U(N_a) (bifundamentals, image bifundamentals, symmetric and antisymmetric tensors) is exactly the integer matrix M_ab = ω(x_a, y_b). The tadpole is linear in the even parts, and K-theory together with the lattice gluing are congruences. Consequences: (1) every realisable spectrum has a chirality matrix of rank at most b₃/2 = h^{2,1} + 1. (2) When that rank is attained, realisability with exact tadpole, K-theory and O6-plane data is decidable on every orientifold lattice, tilted or glued lattices included, and also with all stacks required to be branes when the calibration is rational. The whole problem reduces to whether some g ∈ GL_r(ℤ) maps two fixed vectors to two fixed vectors under congruence and sign conditions. (3) For b₃ = 2 (rigid Calabi–Yau) every version is decidable, and for b₃ = 4 the full-spectrum problem is decidable. (4) Partial spectra are different: if some pairs of listed stacks may carry arbitrary chiral matter, the realisation problem is Σ⁰₁-complete on every compact orientifold with b₃ ≥ 6, so on every Calabi–Yau orientifold with h^{2,1} ≥ 2. Exact tadpole and K-theory cancellation are kept, at the cost of one unlisted filler stack. The proof uses elementary lattice gadgets and the DPRM theorem. (5) As a caution: complete bilinear data with arbitrary affine side constraints are undecidable, because affine families of integer matrices can encode Hilbert's tenth problem through unimodularity. So the decidability in (2) depends on the specific orbit shape of the tadpole and O6 constraints.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Even/odd dictionary: full intersection data ⟺ M_ab = β(x_a, y_b) and β(o, y_a); tadpole ⟺ Σ N_a x_a = Q; gluing and K-theory are congruences mod 4; β has elementary divisors in {1, 2} | PROVED |
| 1.2 | Rank bound: realisable ⇒ rank(I_ab − I_ab′, −I_aa′) ≤ b₃/2 | PROVED |
| 1.3 | For U(1) stacks the symmetric count determines I_aa′ when Q = κo, N_a ≠ κ | PROVED |
| A | Full spectrum (and visible-sector versions) with tadpole, K-theory, O6 data, rational brane positivity: decidable on every orientifold lattice when rank M = b₃/2 | PROVED |
| B | b₃ = 2: full, positive, visible (both kinds) and partial versions all decidable | PROVED |
| C | b₃ = 4: full spectrum decidable in all cases (anti-branes allowed); positive version decidable except one degenerate subcase | PROVED |
| D | Partial spectra (unlisted pairs free; listed pairs carry both I_ab and I_ab′): Σ⁰₁-complete on every compact orientifold with b₃ ≥ 6 (every CY orientifold with h^{2,1} ≥ 2), exact tadpole and K-theory, one unlisted stack | PROVED |
| 5.7 | Same with every stack a brane, for irrational calibration | CONDITIONAL (density of orbits of a finite-index subgroup of GL_r(ℤ) on irrational covectors) |
| E | "Is there g ∈ GL_r(ℤ) in a given affine family?" is Σ⁰₁-complete for fixed r ≥ r₀ (Valiant's determinantal universality) | PROVED |
| — | Full spectrum with rank M < b₃/2, b₃ ≥ 6 | OPEN (conjectured decidable) |
| — | Partial spectra for b₃ = 4 (single-term bipartite det systems on ℤ²) | OPEN |
| — | Low-energy spectra with merged representations (observed ∏SU(N) × U(1)_Y) | OPEN |

## Threshold summary (general integral classes)

| b₃ (CY: h^{2,1}) | full spectrum | partial spectrum |
|---|---|---|
| 2 (0) | decidable | decidable |
| 4 (1) | decidable | open |
| ≥ 6 (≥ 2) | decidable if rank M = b₃/2; open otherwise (conjectured decidable) | Σ⁰₁-complete |

## Scope

Chiral spectrum only. No moduli stabilisation; NSNS tadpoles and open-string tachyons in non-supersymmetric configurations are ignored. "Fixed compactification" means fixed topology and involution (L, ω, σ, [O6], probe classes); cycle classes are arbitrary integral classes, not factorizable or special Lagrangian ones. Theorem D is elementary, and its undecidability comes only from leaving chiral matter between some listed stacks unconstrained. With the complete spectrum prescribed, Theorems A to C show the general-class problem is decidable in every case treated here.

## Open questions

1. Is the full-spectrum problem decidable for degenerate spectra (rank M < b₃/2) when b₃ ≥ 6? A Smith-form reduction leaves a zero-pattern block tied to the rest only by the tadpole vector and the O6 functional.
2. Partial spectra for b₃ = 4: is the single-term bipartite system det(u_i, w_j) = c_ij on ℤ² decidable?
3. Low-energy spectra: can merging of representations under ∏SU(N_a) × U(1)_Y encode Diophantine problems on a fixed lattice?

## Credits

Y. Matiyasevich; M. Davis, H. Putnam, J. Robinson (DPRM theorem). L. G. Valiant (determinantal universality, 1979). R. Thom (representability of homology classes). R. Blumenhagen, M. Cvetič, P. Langacker, G. Shiu (hep-th/0502005) and F. Gmeiner, R. Blumenhagen, G. Honecker, D. Lüst, T. Weigand (hep-th/0510170) for the orientifold spectrum table and the even/odd basis formalism. A. Uranga (hep-th/0011048) for K-theory probe constraints. Companion package PriorArtAndRulesForBraneLandscapeDecidability for the rule set, the prior-art survey and the split-lattice case.
