# Bounded integral tensor isomorphism is NP-complete

**Status: written proof, not independently audited.**

Tensor isomorphism over Z with the witness matrices restricted to a fixed box [−N, N] is NP-complete for every N ≥ 1. This already holds for tensors of format 1 × 1 × c, where the unbounded problem is a gcd test.

So bounding the witness turns integral TI into an NP-complete problem, which is not TI-complete unless the polynomial hierarchy collapses. The same barrier closes a proposed route to cross-characteristic reductions through bounded integral systems.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | BoxKnap(N): ∃ x ∈ [−N, N]^n with Σ x_i a_i = t is NP-complete for every fixed N ≥ 1 (from monotone 1-in-3 SAT) | PROVED (elementary; standard style) |
| 2 | (Theorem 3) BoxTI_Z(N) is NP-complete for every fixed N ≥ 1, under deterministic Karp reductions, already in format 1 × 1 × c; also with N in the input | PROVED |
| 3 | Unbounded integral TI in format 1 × 1 × c is in P (gcd) | PROVED (trivial) |
| 4 | BoxTI_Z(N) ≤ TI over a finite field (Karp or bounded-error randomized many-one) ⇒ coNP ⊆ AM and PH = Σ₂^p; the converse reduction holds trivially | PROVED (from KNOWN TI ∈ coAM and Boppana–Håstad–Zachos) |
| 5 | Proposed non-covariant cross-characteristic gadget: TI_{F_p} → bounded integral system → TI_{F_ℓ}, with the second map defined on all systems. Implies coNP ⊆ AM; the specialisation idea is one-directional | KILLED (conditional on PH not collapsing) |
| 6 | Integral TI restricted to witnesses of a fixed polynomial bit length: in NP; hardness | OPEN |
| 7 | Cross-characteristic reductions through non-NP-hard intermediates | OPEN |

Action convention and box: Proof.md §0. The box constrains A, B, C, not their inverses.

## Known versus new

- **Known:** monotone 1-in-3 SAT is NP-complete (Schaefer 1978). Digit-packing of linear systems into one knapsack equation is standard. Finite-field TI is in NP ∩ coAM by the graph non-isomorphism protocol. NP ⊆ coAM collapses PH (Boppana–Håstad–Zachos 1987). Decidability of unbounded integral TI is due to Grunewald–Segal, and 2 × 2 × 2 integral TI is equivalent to principality decision (Grochow–Qiao–Stange–Sun 2026).
- **Not found in the literature:** NP-completeness of tensor isomorphism over Z with box-bounded witnesses (row 2), and the barrier statement for bounded-system cross-characteristic gadgets (row 5).

## Weakest step

Row 6: the "polynomial bit length" version is not covered. Theorem 3 needs the box to be small relative to the entries; once N ≥ L|t| the same instances become trivial. The companion package ExponentialWitnessesForIntegralTensorIsomorphism shows that this version is a genuine restriction of integral TI.

## Relation to bilinear Manin problems

For every fixed nonzero bilinear form B, box-solvability of B-systems over Z is NP-complete, while the unbounded problem is equivalent to the halting set (FeasibleManinBilinearSystems, PolynomialIsomorphismOfManinBilinearProblems). Integral TI shows the same "box makes it NP-complete" phenomenon, but its unbounded version is decidable, not halting-hard.

## Credits

T. J. Schaefer; R. B. Boppana, J. Håstad, S. Zachos; S. Goldwasser, M. Sipser; F. Grunewald, D. Segal; J. A. Grochow, Y. Qiao, K. E. Stange, X. Sun.
