# Short isomorphisms of class-2 nilpotent groups

Status: written proof, not independently audited.

Torsion-free class-2 nilpotent groups given by integral structure constants (an alternating tensor A: Z^n × Z^n → Z^m). The height of an isomorphism is the largest Mal'cev coordinate of the images of the generators. Details in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For every fixed N ≥ 1, deciding whether there is an isomorphism G_A → G_B of height ≤ N is NP-complete (deterministic Karp reductions). Membership also with N in unary or binary. | PROVED |
| 1′ | Hardness holds on pairs of presentations of the same group H_3(Z)^k × Z^r, so the isomorphism problem itself is trivial on the hard instances. | PROVED |
| 2 | Tensor form: bounded-height integral pseudo-isometry of alternating tensors is NP-complete for every fixed height bound, even on always-pseudo-isometric pairs. | PROVED (same proof) |
| 3 | The same for stem groups (Z(G) = [G, G], no radical). | OPEN |

Mechanism: the integral automorphism group of H_3(Z)^k × Z^r contains the shear Hom(Y, Z^r); a change of presentation turns the coset of automorphisms into an ℓ∞ closest-vector problem, and a block-permutation lemma (pseudo-isometries of a sum of hyperbolic planes with independent values permute the planes) rules out every other way to meet the height bound.

## Known versus new

- Known: isomorphism of f.g. nilpotent groups is decidable (Grunewald–Segal); over F_q, alternating pseudo-isometry (class-2 exponent-p group isomorphism) is TI-complete and in NP ∩ coAM (Grochow–Qiao), hence not NP-complete unless the polynomial hierarchy collapses; ℓ∞ closest vector is NP-complete (van Emde Boas).
- Not found in the literature: NP-completeness of the bounded-height integral isomorphism problem.

## Weakest step

The block-permutation lemma (rank of A(y, ·) counts blocks). The construction uses an abelian direct factor; the stem case is open.

## Open questions

- Stem groups (rad A = 0); groups with a fixed number of central generators m.
- Inapproximability of the least height of an isomorphism.
- Whether bounded-height integral 3-tensor isotopism (three independent GL_n(Z)) admits the same gadget.

## Credits

R. Baer; F. Grunewald, D. Segal; J. A. Grochow, Y. Qiao; P. van Emde Boas; T. J. Schaefer; F. Manin (Conjecture 7.2, whose feasible version motivated the bounded model).
