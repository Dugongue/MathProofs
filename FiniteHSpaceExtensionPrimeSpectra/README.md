# Exact prime spectra of finite H-space extension problems

**Status: written proof, not independently audited.** Two corollaries are CONDITIONAL on Hexagon works, at the step named below. Full statements and proofs: [Proof.md](Proof.md).

Fix a finite simply connected simplicial complex Y and d ≥ 3. EXT(Y, d) asks whether a simplicial map f: A → Y on a subcomplex of a finite complex X (dim X ≤ d) extends to X. Assume all π_i(Y), i < d, are finite and not all trivial. Let P_Y be the set of primes dividing some |π_i(Y)|, i < d, and m = ∏ P_Y. EXT(Y, d) is a finite-template CSP, with template 𝕎 the simplices of the Postnikov stage W = P_{d−1}Y up to dimension d, the face relations, and marks. For a template C, S(C) is the set of primes p for which C pp-constructs linear equations over F_p.

## Results

| # | Statement | Status |
|---|---|---|
| A | If W is an H-space, then for every l coprime to m there is a strictly cyclic, strictly idempotent simplicial map W^l → W. Hence 𝕎, 𝕎 with all singletons, and its core have idempotent cyclic polymorphisms of every arity coprime to m. | PROVED |
| B | If W is an H-space, S(core 𝕎) = S(𝕎) = S(𝕎 + singletons) = P_Y. The core has a cyclic (or WNU) polymorphism of arity l iff gcd(l, m) = 1. If W is not an H-space, S is the set of all primes. | PROVED |
| C | If W is an H-space, 𝕎 (cochain model) is strongly balanced; counting strict extensions is in FP. | PROVED (a strict form of a known translation argument) |
| D | EXT(Y, d) is definable in fixed-point logic with rank over the fields F_p, p ∈ Ω, iff W is an H-space and P_Y ⊆ Ω. In that case one counting-free solvability sentence over the F_p, p ∈ P_Y, suffices. | "only if" PROVED; "if" CONDITIONAL on Hexagon 2612.00676, Theorem 1 |
| E | Same criterion for definability of every bit of the number of strict extensions, and of the threshold query. | "only if" PROVED; "if" CONDITIONAL on Hexagon 2612.00692, Theorem 1 |

D answers, conditionally on 2612.00676, the "exact prime spectrum" question left open in [HexagonManinCrossovers §X1](../HexagonManinCrossovers). That earlier conditional upper bound needed every prime up to the size of the core. Now the rank-logic characteristics coincide with the primes in the modulus of the complexity class: EXT(Y, d) is coMod_mL-complete, by [BoundedWidthExtension](../BoundedWidthExtension) Theorem 3.

## Idea of the main step

Theorem A is the converse of the known fact that a cyclic polymorphism of prime arity r forces r to be invertible on all homotopy groups. Its proof has three steps.

1. The based homotopy classes of maps from a finite complex into such an H-space form a finite loop. Its order is prime to l (counting through the Postnikov tower).
2. Orbit counting gives a C_l-invariant homotopy class of retractions of W^l onto its diagonal.
3. A stage-by-stage strict lift is obtained by averaging cochains over C_l. The averaged lift stays in the right homotopy class, because the good lifts form a coset of a C_l-stable subgroup.

Products of cyclic terms then cover all arities coprime to m.

## Conditions

- Hexagon 2612.00676, Theorem 1 (sufficiency: WNU core with S(C) ⊆ Ω gives FPR_Ω). Only §1–2 of that paper were read; the upper bound proof (§3–6) was not checked.
- Hexagon 2612.00692, Theorem 1, (3) ⇒ (1). Only §1 was read.
- Internal inputs: the strictly unital cochain multiplication and the gadgets of [BoundedWidthExtension](../BoundedWidthExtension) §1.1 and §4.

## Open

- FPR-definability of the number of *homotopy classes* of extensions.
- The fibrewise analogue, for lifting along a map with finite fibre homotopy.
- Infinite homotopy groups, where the template is infinite.

## Credits

- Hexagon 2612.00676, Qian Peng and Peiwei Wu, *Exact Prime Spectra of Rank Logic for Finite-Domain and Valued CSPs*.
- Hexagon 2612.00692, Qian Peng and Peiwei Wu, *Exact Counting Constraint Satisfaction Problems in Prime-Field Rank Logic*.
- Hexagon 2612.00515, Qian Peng and Peiwei Wu, *A prime-field rank logic dichotomy for finite-template CSPs* (earlier bound).
- Published: Barto–Opršal–Pinsker (pp-constructions), Grädel–Pakusa (rank logic lower bounds), Dyer–Richerby (strong balance), Maróti–McKenzie (WNU), May (minimal simplicial complexes).
