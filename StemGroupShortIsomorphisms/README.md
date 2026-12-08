# Short isomorphisms of stem class-2 nilpotent groups

Status: written proof, not independently audited.

Torsion-free class-2 nilpotent groups given by integral structure constants (a nondegenerate alternating tensor A: Z^n × Z^n → Z^m). The height of an isomorphism is the largest Mal'cev coordinate of the images of the generators. This package settles the stem case (centre = derived subgroup) left open in the package BoundedHeightNilpotentIsomorphism. Details in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For every fixed N ≥ 1, deciding whether two stem torsion-free class-2 groups admit an isomorphism of height ≤ N is NP-complete (deterministic Karp reductions); membership also with N in unary or binary. | PROVED |
| 1′ | Hardness holds with m = 2 central generators, on two presentations of the same group H_{2a+1}(Z) × H_{2b+1}(Z), a ≠ b. | PROVED |
| 2 | Tensor form: bounded-height integral pseudo-isometry of nondegenerate alternating tensors with 2-dimensional values is NP-complete for every fixed bound. | PROVED (same proof) |
| 3 | The same with m = 1 (one Heisenberg group; "short symplectic basis"). | OPEN |
| 4 | The same for directly indecomposable stem groups. | OPEN |

Mechanism: the free parameter is a symplectic transvection a_1 ↦ a_1 + Σ x_l ρ_l inside one Heisenberg factor (compensated by σ_l ↦ σ_l − x_l b_1). A change of presentation turns the coset of automorphisms into an ℓ∞ closest-vector problem whose constraint rows live in a second Heisenberg factor of different rank. A rank-count lemma shows that every pseudo-isometry preserves the two factors, so the constraint rows cannot be disturbed.

## Known versus new

- Known: isomorphism of f.g. nilpotent groups is decidable (Grunewald–Segal); over F_q, alternating pseudo-isometry is TI-complete and in NP ∩ coAM (Grochow–Qiao); ℓ∞ closest vector is NP-complete (van Emde Boas).
- Not found in the literature: NP-completeness of bounded-height isomorphism for stem class-2 groups.

## Weakest step

The inherited NP-completeness of the bounded lattice problem (a direct 1-in-3-SAT encoding, re-checked here for N = 1).

## Open questions

- One central generator (m = 1).
- Directly indecomposable stem groups.
- Inapproximability of the least height.

## Credits

R. Baer; F. Grunewald, D. Segal; J. A. Grochow, Y. Qiao; P. van Emde Boas; T. J. Schaefer.
