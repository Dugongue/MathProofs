# The rank law for integral bilinear forms

Status: informal, not independently audited. Proved modulo Diekert–Elder (arXiv 1701.03297, Theorem 14.2: existential theory with rational constraints of finitely generated virtually free groups is decidable).

**Question.** Fix an integral bilinear form B (a lattice, an intersection form). Given a partial table of values B(u_i, v_j) = c_ij, are there integer vectors realising it?

**Theorem (rank law).** For one value per equation and independent row and column unknowns:
- if rank B ≤ 2 the problem is decidable, for every integral form (unimodular or not, symmetric, alternating or neither);
- if rank B ≥ 3 there is one fixed partial table, with two entries varying linearly in parameters e, n, that is realisable iff n ∈ W_e. So it is undecidable, Σ⁰₁-complete, and every index-set question about that single table has its classical exact complexity.

The rank is the only invariant that matters: discriminant, signature and unimodularity play no role.

| Theorem | Statement | Status |
|---|---|---|
| 1.1 | Cross systems decidable for every integral B of rank ≤ 2 (new for non-unimodular forms: the lattice condition is a union of Γ(N)-cosets, a rational constraint) | proved mod Diekert–Elder |
| 1.2 | One-family (Gram) systems, self-pairings allowed, decidable for every unimodular binary form (U, ⟨1⟩⊕⟨±1⟩, det) | proved mod Diekert–Elder; symmetric case also in earlier unpublished notes of this project |
| 2.1 | Fixed universal pattern for every integral B of rank ≥ 3 (new for non-unimodular forms: Smith frame plus forced row scaling) | proved, self-contained |
| 2.3 | Same for one-family systems, with no self-pairing needed | proved |
| 4.1 | Compact oriented 2k-manifolds: realising a partial table of intersection numbers of k-classes is decidable iff rank Q_X ≤ 2; closed 4-manifolds: b_2 ≤ 2 decidable (S⁴, ℂP², S²×S², ℂP²#ℂP̄²), b_2 ≥ 3 universal (K3, ℂP²#2ℂP̄²); surfaces: torus decidable, genus ≥ 2 universal | proved (corollary) |
| 4.2 | K3 Néron–Severi lattices: Picard number ≤ 2 decidable, ≥ 3 universal, for any discriminant | proved (corollary) |
| 4.3 | "Decidable iff O(B) virtually free" refuted (O(B) finite for definite forms of every rank); the right group is the pair group, of finite index in GL_ρ(ℤ) | proved |

**Prior art and relation to earlier packages.**
- Rank-two integer completion decidable (standard pairing): ManinAIFrontiers/completion (public repository), and Theorem A of RankTwoIntegerMatrixCompletionIsDecidable. Theorem 1.1 adds the lattice constraint.
- Rank-three integer completion undecidable: Shitov, arXiv 1611.01559, Theorem 7 (over every pair of commutative rings R ⊂ S). Fixed-pattern form for the standard pairing: FixedObjectUniversalityForDecisionProblems, Theorem 4.3. Theorem 2.1 extends it to every integral form of rank ≥ 3.
- Diekert–Elder, arXiv 1701.03297.

**Open.** One-family systems for non-unimodular binary forms (e.g. ⟨1⟩ ⊕ ⟨2⟩, with self-pairings): the reduction produces equations twisted by a partial isomorphism between finite-index subgroups of SL_2(ℤ) (Proof §3). Complexity of Theorem 1.1 beyond PSPACE (the standard case is NP-complete by the repository package cited above).

**Credits.** Diekert and Elder (equations with rational constraints in virtually free groups); Shitov (rank-three completion).
