# Artin groups containing an A₃ or B₃ parabolic have undecidable subgroup membership

Status: informal, not independently audited. Full proofs in `Proof.md`. Self-score: 5.5/10.

## Summary

Gray and Nyberg-Brodda (arXiv 2409.11335v3, §4) write that it is unknown exactly which Artin groups have decidable subgroup membership. Their undecidable cases come from an embedded A(C₄) ≅ F₂ × F₂ (their Theorem 4.5(ii)). The repository package FreeGenerationOfBraidsAndTheFourStrandWall (Top-20 item 9) showed that B₄ = A(A₃) already has undecidable subgroup membership, through Kazachkov's pentagon subgroup. Here that one group is pushed through standard parabolic subgroups (van der Lek). The result is a classification of the spherical (finite-type) Artin groups, with a single open family, A(H₃) × ℤᵏ.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | If the Coxeter graph of an Artin group A_S (any type) has an induced subgraph of type A₃ (labels 3, 3) or B₃ (labels 3, 4), then A_S has a fixed finitely generated free subgroup H and a computable sequence x_n with x_n ∈ H ⟺ n ∈ K (the halting set). Free generation of tuples (Kourovka 19.60) is co-c.e.-complete in A_S | PROVED modulo Kazachkov 2611.37215 Thm 1.5 and van der Lek's parabolic theorem |
| Thm 2 | **Spherical classification.** Let A_Γ be of spherical type. (a) If at most one component of Γ has rank ≥ 2, and that component has rank exactly 2, membership is decidable. (b) If two components have rank ≥ 2, or some component has rank ≥ 3 and is not H₃, membership is undecidable (Σ⁰₁-complete with one fixed subgroup). (c) Every remaining case is A(H₃) × ℤᵏ | (a) PROVED (Delgado–Ventura; finite index); (b) PROVED (Thm 1, Mikhailova); (c) OPEN |
| Cor 3 | Undecidable: A(B_n), A(C_n) for n ≥ 3; A(D_n) for n ≥ 4; A(E₆), A(E₇), A(E₈), A(F₄), A(H₄); the affine and hyperbolic Artin groups whose diagram contains an induced A₃ or B₃ (for instance Ã_n for n ≥ 3, B̃_n, C̃_n for n ≥ 3, D̃_n, Ẽ_n, F̃₄) | PROVED (Thm 1) |
| Prop 4 | Sphere braid groups: subgroup membership in B_n(S²) is decidable iff n ≤ 4 | PROVED modulo Kazachkov 1.2/1.5 (Mod(S₀,₅)) and Magnus's B_n(S²)/⟨Δ²⟩ ≅ Mod(S₀,ₙ) |
| Prop 5 | **Burau transfer.** If the reduced Burau representation of B₄ is faithful, then a fixed finitely generated subgroup of GL₃(ℤ[t, t⁻¹]) has undecidable membership. Contrapositive: an algorithm for membership in finitely generated subgroups of GL₃(ℤ[t, t⁻¹]) would prove that the Burau representation of B₄ is unfaithful | PROVED (an implication; both sides open) |
| Prop 6 | In A(H₃) neither known route applies: A(H₃) contains no F₂ × F₂ that comes from commuting parabolics, and no A₃ or B₃ parabolic | PROVED (diagram check); whether A(C₅) ≤ A(H₃) is OPEN |

## Which Top-20 items are combined

- Item 9 (subgroup membership undecidable in B₄; fixed free subgroup; caveat that power-marked answer sets are cosets, which applies here too).
- Item 10 (fixed-object form: one fixed subgroup H per group, index sets as in CancellationForcesCosetAnswerSetsInFixedSubgroupMembership).
- Coxeter-theoretic input: van der Lek's theorem that standard parabolic subgroups of every Artin group are Artin groups on the induced subdiagram.

## What is new

- The B₃-type, D₄, F₄, H₄ and E-type cases, and every non-spherical Artin group with an induced A₃ or B₃, as far as we found. Groups with an embedded F₂ × F₂ were known (Makanina; Gray–Nyberg-Brodda Thm 4.5(ii)). A(B₃) and A(D₄), for example, are new: A(B₃) has index 4 in B₄ and does not obviously contain F₂ × F₂.
- The spherical classification with the single open family A(H₃) × ℤᵏ.
- Prop 5, which ties an algorithmic question about 3 × 3 matrices over ℤ[t, t⁻¹] to the faithfulness of Burau for n = 4 (open since Burau 1936). F₂ × F₂ never embeds in GL₃ of a field, so Mikhailova's route is closed in dimension 3; the pentagon route is open exactly when Burau is faithful on it.

## Prior art

| Item | Source |
|---|---|
| Membership undecidable in B_n, n ≥ 5 | Makanina 1981 |
| Membership undecidable when A(C₄) ≤ A_S; "unknown exactly which Artin groups have decidable subgroup membership"; dihedral Artin groups are SLI groups (rational subset membership decidable) | Gray–Nyberg-Brodda, arXiv 2409.11335v3, Thm 4.5, Lemma 4.3, §4 |
| B₄, PB₄ undecidable | FreeGenerationOfBraidsAndTheFourStrandWall (from Kazachkov 2611.37215) |
| Parabolic subgroups of Artin groups | H. van der Lek, thesis, Nijmegen 1983 |
| A(B_n) ≅ subgroup of B_{n+1} of index n + 1 (first strand pure) | Crisp 1999; Lambropoulou 1994 |
| Membership in F_n × ℤᵐ decidable | Delgado–Ventura, J. Algebra 391 (2013) |

## Open questions

1. A(H₃): is subgroup membership decidable? Does A(H₃) contain A(C₅) or F₂ × F₂?
2. Free generation in A(I₂(m)) × ℤᵏ: decidable? (Done for B₃ in the braid package.)
3. Is the Burau representation of B₄ faithful on Kazachkov's pentagon copy inside PB₄? A yes would give undecidable membership in GL₃(ℤ[t, t⁻¹]) unconditionally.

## Credits

I. Kazachkov; R. D. Gray and C.-F. Nyberg-Brodda; H. van der Lek; J. Crisp; S. Lambropoulou; K. A. Mikhailova; T. A. Makanina; J. Delgado and E. Ventura; W. Magnus; W. Burau; S. Bigelow; D. Krammer.
