# Subgroup membership is undecidable in Aut(F_2) and Out(F_3)

> **Correction (2026-12-12).** Undecidable subgroup membership in Out(F_n) for n ≥ 3 is **not new**. F_2 × F_2 embeds in Out(F_3): fix a and b, and send c ↦ ucv (the subgroup used by Bogopolski–Martino–Ventura, arXiv 0712.3104). Mikhailova's construction then applies. See the package OutF3IA3AndGenusThreeTorelliContainFTwoTimesFTwo. What remains new here:
> - the Aut(F_2) case;
> - the fixed universal free subgroup;
> - the free-generation thresholds (Theorem B).

Status: informal, not independently audited. Full proofs are in `Proof.md`. The results are proved modulo three cited inputs, used as stated: Kazachkov, arXiv 2611.37215, Theorems 1.2 and 1.5 (a fixed finitely generated free subgroup of the pentagon group A(C_5) with undecidable membership); Yang–Zhang, arXiv 2612.10525, Lemma 3.3; and the classical isomorphism B_4/Z(B_4) ≅ Aut⁺(F_2) of Dyer, Formanek and Grossman (Arch. Math. 38 (1982)), cited and not re-derived.

## Summary

The earlier package FreeGenerationOfBraidsAndTheFourStrandWall put a copy of A(C_5) * ℤ² inside the pure braid group PB_4, meeting the centre ⟨Δ²⟩ trivially. Since B_4/Z(B_4) is the orientation-preserving subgroup of index two in Aut(F_2), the same copy sits in Aut(F_2). Aut(F_2) embeds in Aut(F_n) for n ≥ 2 and in Out(F_n) for n ≥ 3. This gives complete thresholds for the two families:

- subgroup membership in Aut(F_n) is decidable iff n ≤ 1;
- subgroup membership in Out(F_n) is decidable iff n ≤ 2.

The same thresholds hold for Neumann's free-generation question (Kourovka 19.60) for tuples. Each undecidable case is fixed-object universal: one fixed finitely generated free subgroup H and a computable family of automorphisms φ_{e,n} with φ_{e,n} ∈ H iff n ∈ W_e.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1 | B_4/Z(B_4) ≅ Aut⁺(F_2), the index-two subgroup of automorphisms acting on F_2^ab with determinant 1 | KNOWN (Dyer–Formanek–Grossman 1982) |
| Lemma 2 | A(C_5) * ℤ² embeds in Aut⁺(F_2), by fixed computable words | PROVED, from Lemmas 1.1–1.3 of FreeGenerationOfBraidsAndTheFourStrandWall and Lemma 1 |
| Lemma 3 | Aut(F_2) embeds in Aut(F_n) for n ≥ 2 and in Out(F_n) for n ≥ 3 | PROVED (elementary) |
| **Theorem A** | There are a fixed finitely generated free subgroup H ≤ Aut(F_2) and a computable family φ_{e,n} ∈ Aut(F_2) with φ_{e,n} ∈ H ⟺ n ∈ W_e. Hence subgroup membership is Σ⁰₁-complete, with one fixed subgroup, in Aut(F_n) for every n ≥ 2 and in Out(F_n) for every n ≥ 3 | PROVED modulo Kazachkov 1.5 and Lemma 1 |
| Theorem A′ | Decidable side: Aut(F_0), Aut(F_1) ≅ ℤ/2 and Out(F_0), Out(F_1), Out(F_2) ≅ GL_2(ℤ) have decidable subgroup membership | PROVED (classical: finite or virtually free) |
| **Theorem B** | Whether a finite tuple freely generates a free group is co-c.e.-complete in Aut(F_n) for n ≥ 2 and in Out(F_n) for n ≥ 3, already for tuples of one fixed length in which all entries but one are fixed and the last runs through a conjugacy class. It is decidable in Out(F_2) and in Aut(F_1) | PROVED modulo Kazachkov 1.5, Yang–Zhang 3.3 and Lemma 1 |
| Corollary C | For the one fixed subgroup H of Theorem A, with R_e = {n : φ_{e,n} ∈ H}: "R_e finite" is Σ⁰₂-complete, "cofinite" and "decidable" are Σ⁰₃-complete, "Turing-complete" is Σ⁰₄-complete, and every nontrivial property of R_e is undecidable | PROVED (index sets of the c.e. sets, as in FixedObjectUniversalityForDecisionProblems, Cor. 2.2) |
| Proposition D | Equations versus membership. In right-angled Artin groups and in hyperbolic groups, no fixed system of equations with constants is programmable along any computable port, because their existential theories with constants are decidable. Yet A(C_5) and hyperbolic groups built by the Rips construction have a fixed subgroup that is programmable | PROVED as a corollary of the cited decidability theorems |

## What is new

- Aut(F_2) and Out(F_3) were not previously known to have undecidable subgroup membership, as far as we found. For Aut(F_3) and Aut(F_n), n ≥ 4, undecidability is older: F_2 × F_2 embeds there, and Mikhailova's subgroup applies (used, for example, by Bogopolski–Martino–Ventura, arXiv 0712.3104). The new contribution is the rank-two case Aut(F_2) and the Out(F_3) case. We did not settle whether F_2 × F_2 embeds in Aut(F_2) or Out(F_3); F_2 × F_2 does not embed in B_4 (Akimenkov, as recorded by Gray–Nyberg-Brodda), so the Mikhailova route is at least not the obvious one there. The pentagon group gives the result without that question.
- Out(F_3) surjects onto GL_3(ℤ), where subgroup membership is OPEN (SL_3(ℤ) contains neither F_2 × F_2 nor A(C_5); see SubgroupMembershipInSL3ZAndTheZariskiDenseCore). Theorem A shows that the undecidability appears one level up, in Out(F_3), before abelianisation.
- Theorem B improves the range Aut(F_n), n ≥ 4, of the braid package to n ≥ 2, and adds Out(F_n), n ≥ 3, with matching decidable cases below.

## Prior art

| Item | Source |
|---|---|
| Membership undecidable in F_n × F_n, hence in every group containing it (SL_4(ℤ), Aut(F_n) for n ≥ 3, Mod(S) for genus ≥ 2) | Mikhailova (1958); the Aut(F_3) case through F_2 × F_2 ≤ Aut(F_3) appears in Bogopolski–Martino–Ventura, arXiv 0712.3104 |
| Membership in A(Γ) is decidable iff Γ has no induced cycle of length ≥ 4; Mod(S) decidable iff virtually free or one exceptional surface | Kazachkov, arXiv 2611.37215 (abstract read) |
| Membership undecidable in B_4 and PB_4 | FreeGenerationOfBraidsAndTheFourStrandWall, Theorem A (open in Gray–Nyberg-Brodda, arXiv 2409.11335) |
| B_4/Z(B_4) ≅ Aut⁺(F_2) | Dyer–Formanek–Grossman, Arch. Math. 38 (1982) 404–409; recorded in Bardakov, arXiv math/0301247 |
| Free generation by integer matrices undecidable (Neumann's question) | Yang–Zhang, arXiv 2612.10525 |

Neither Gray–Nyberg-Brodda nor the abstract of Kazachkov mentions Aut(F_2) or Out(F_n).

## Open questions

1. SL_3(ℤ): is subgroup membership decidable? Out(F_3) → GL_3(ℤ) does not transport undecidability downwards, because the kernel (the Torelli subgroup) is large.
2. Is the existential theory of Aut(F_2) (equations with constants) decidable? If it is, Aut(F_2) is a second example, after RAAGs, of a group where a fixed subgroup is programmable but no fixed system of equations is.
3. Pairs: is free generation of two automorphisms of F_2 co-c.e.-complete? The two-element construction of the braid package needs B_N with N large.

## Credits

J. Dyer, E. Formanek, E. Grossman; I. Kazachkov; J. Yang, X. Zhang; S. Kim, T. Koberda; K. A. Mikhailova; O. Bogopolski, A. Martino, E. Ventura; V. Bardakov; R. D. Gray, C.-F. Nyberg-Brodda; V. Diekert, M. Lohrey, A. Muscholl; F. Dahmani, V. Guirardel; E. Rips.
