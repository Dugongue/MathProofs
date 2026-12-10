# Sharp threshold index: connecting arguments and reconciliation

Status: informal, not independently audited. Every cell of the phase diagram in `README.md` is proved in the package named there; this file records (1) why universality always comes with a fixed universal object here, (2) the derivation of the cells that combine several packages, (3) the reconciliation of results proved independently in two packages, and (4) the evidence for the Plücker conjecture.

## 1. Universality is always fixed-object universality here

In every universal cell the reduction from the universal system 𝒮 (DPRM in straight-line form, Lemma 1.1 of FixedObjectUniversalityForDecisionProblems) produces an object depending on the pattern of 𝒮 only, and the two parameters e, n of 𝒮 enter as prescribed values (matrix or tensor entries, right sides of commutator equations written as w^e, w^n with w a fixed central element). These values enter linearly. This is the pinned-interface hypothesis of Theorem 2.1 there, so the same construction yields one fixed object X* with R_e = W_e, and Corollary 2.2 there gives the index-set complexities. The tensor package uses one varying entry (Σ⁰₁-complete section); the two-parameter form follows by the same pin with a second parameter.

## 2. Cells that combine several packages

**Finite fields (2a, last row).** Rank 1: polynomial (ThreeMechanismsPhaseDiagram 4.1). Rank 2: NP-hard by reducing fixed (q+1)-colourability (vertex v ↦ a row r_v and a column c_v with r_v·c_v = 0, both forced nonzero; an edge uv ↦ a row r_uv with r_uv·c_u = 0, r_uv·c_v = 1; colours = the q + 1 lines of F_q²), the graph reduction of the rank-two field argument whose ℚ-version is in RankTwoGeometricUniversality; in NP by guessing a factorisation. Rank ≥ 3 and t ≥ 2: in NP by guessing; NP-hard since rank 2 embeds (pin an extra identity block) and two-term rank one encodes polynomial systems over a finite field (ThreeMechanismsPhaseDiagram 1.1, valid over every domain).

**ℤ_(p), p ≥ 11 (2a).** Rank 2 universal: RankTwoCompletionAndTheUnitsOfTheRing, Cor. 3. Rank 1 decidable: same package (rank 1 over ℤ_(p) is decided by valuations). Rank ≥ 3 and t ≥ 2: Shitov's theorem and ThreeMechanismsPhaseDiagram 1.1 with POLY(ℤ_(p)) undecidable (same Corollary 3).

**ℚ[t] (2a).** Rank 2: ThreeMechanismsPhaseDiagram 3.1 (retraction ℚ[t] → ℚ, t ↦ 0, and Bhargava–Burungale). Rank 1, one term: ℚ[t] is a PID with computable ideals (ThreeMechanismsPhaseDiagram 4.2).

**Groups (2c).** Rows 2–4 combine OneCommutatorSystemsInClassTwoGroups (Thms 2, 3, 5) and OneCommutatorSystemsAndFibres (1.1, 2.1); the single-equation column is Duchin–Liang–Shapiro and Levine; the general-systems column is FixedSystemUniversalityInNilpotentGroups (Thm 3.1) and CommutatorInterfaceForGroupEquations (Thm 1.2). Rows 5–6 are SingleCommutatorEquationAndPluckerSections (Thms 2, 1).

**SL_n(ℤ) (2d).** FixedSystemsInArithmeticGroupsAndMinimality, Thms 1, 2; SL_2(ℤ) by Diekert–Elder Thm 14.2. Note the exact parallel with completion: rank-2 completion is decided inside SL_2(ℤ); the rank-3 carrier gadgets of FixedObjectUniversalityForDecisionProblems Thm 4.3 are, after the frame, computations in the Heisenberg unipotent radical of SL_3, which Theorem 1 of the arithmetic-groups package defines by equations.

## 3. Reconciliation of independent overlapping results

1. *All integral binary forms, one-term cross systems; unimodular same-set Gram systems.* Proved in CorrectionsToRankTwoIntegerMatrixCompletionIsDecidable (Thms 3, 4) and in RankLawForIntegralBilinearForms (1.1, 1.2) by the same argument (lattice condition = union of Γ(N)-cosets, a rational constraint). Credit once, to the rank-law package; the corrections package keeps them as audit corollaries. Both leave the non-unimodular same-set case open.
2. *Symplectic rank 2 versus 4 for cyclic γ_2; one-commutator systems in N_{r,2} decidable.* Proved in OneCommutatorSystemsInClassTwoGroups (Thms 2, 3, 5) and in OneCommutatorSystemsAndFibres (1.1, 2.1). The routes differ (the first builds a self-contained carrier gadget for non-unimodular symplectic values d_1 | d_2; the second derives universality from the rank law applied to the bipartite part of the form). The statements agree. Torsion: the first covers arbitrary torsion on the decidable side; both need γ_2 ≅ ℤ on the universal side.
3. *The single commutator equation.* OneCommutatorSystemsInClassTwoGroups Thm 5 and OneCommutatorSystemsAndFibres 2.1 cover systems in the free group N_{r,2} (complete graph); SingleCommutatorEquationAndPluckerSections Thm 2 covers one equation in every graph group N_Γ. Neither contains the other. For the free group the three proofs reduce to the same SL_2(ℤ) determinant systems.
4. *Imaginary quadratic PIDs.* RankTwoCompletionAndTheUnitsOfTheRing Thm 5 asserts decidability modulo Lohrey–Zetzsche Thm 18 and Wise; ThreeMechanismsPhaseDiagram lists ℤ[i] as open. The index follows the units package but marks the cell "modulo". The most likely gap: the transfer of decidability from a finite-index special subgroup to the Bianchi group for equations with repeated variables (not re-checked in the units package).

## 4. Evidence for the Plücker conjecture (README §7.3)

Let G be finitely generated, torsion-free, of class two, Ḡ = G/Z(G) ≅ ℤ^N, and K = ker(Λ²Ḡ ⊗ ℚ → γ_2(G) ⊗ ℚ) (the commutator relations). Call G *coordinate* if in some basis of Ḡ the space K is spanned by basis bivectors e_i∧e_j.

- *Cyclic γ_2.* Then dim K = (N choose 2) − 1. G is coordinate iff the commutator form has rank 2: if K is spanned by all basis bivectors but one, e_1∧e_2, then the form is a multiple of the coordinate π_12, of rank 2; conversely a rank-2 alternating form is, in a suitable basis, d·π_12 with G/Z(G) of rank 2 (since Ḡ is the quotient by the radical, N = 2). So for cyclic γ_2 "coordinate" is exactly the decidable side "G/Z(G) ≅ ℤ²", and non-coordinate is the universal side (symplectic rank ≥ 4). ✓
- *Free N_{r,2}*: K = 0, coordinate; decidable. ✓
- *H_3 × H_3*: K spanned by the four mixed bivectors, coordinate; decidable. ✓ *H_5*: K contains e_1∧f_1 − e_2∧f_2 and γ_2 is cyclic of form rank 4: not coordinate; universal. ✓
- *Graph groups N_Γ*: coordinate; the single equation is decidable (all systems: open). *G_λ of SingleCommutatorEquationAndPluckerSections Thm 1*: its relations include three-term combinations that cannot be made coordinate (otherwise Thm 2 would decide it); universal. ✓

This is the class-two form of mechanism (M1): a commutator relation with two or more Plücker terms is a second term inside one equation.

## 5. How the three mechanisms account for the settled cells

- Rank 2, one term, ℤ: no second term, no third coordinate (the rank-2 gadget obstruction, ThreeMechanismsPhaseDiagram 2.2), units {±1}: decidable. ✓
- Rank ≥ 3: third coordinate. ✓ Two terms: second term. ✓
- Rank 2 over ℚ, ℤ_(p), ℚ[t]: units. ✓ Over ℤ[i]: units finite, decidable (modulo). ✓
- 3-tensors, rank 2: the third mode supplies a pinned side that copies a variable between the other two modes (a third coordinate in the tensor sense). ✓
- Class two, cyclic γ_2: symplectic rank 4 contains a rank-3 bipartite piece (third coordinate). ✓ Multi-term commutator relations: second term. ✓
- SL_3(ℤ): Heisenberg radical (third coordinate); SL_2(ℤ): none. ✓
- Predictions: ℤ[1/p] and real quadratic O_K have infinite units, so rank 2 should be universal; F_q[t] and ℤ[t] have finite units, so rank 2 should be decidable.
