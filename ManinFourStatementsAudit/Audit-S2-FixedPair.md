# Audit S2: one fixed pair realising every c.e. set

Statement audited (user's wording): *For each simply-connected finite Y that is not a rational H-space, there is a single finite pair (X, A) such that the boundary map with degrees (e, n) on two spheres extends iff n ∈ W_e. So the extension problem is halting-complete with the pair fixed and only one degree varying.*

Packages: PortfolioTop30/ManinExtensions.md (§ "A common arithmetic input", §2), BilinearDiophantineUndecidability/PROOF.md (Theorem 1, "Topological consequence"), ManinExtensionComplexityAndFibrewise/FibrewiseLifting.md §6 (Lemma F8.4). Current GitHub text, not the stale clone.

## 1. Verdict table

| # | Sentence / claim | Verdict |
|---|---|---|
| 1 | "One fixed pair (X, A) realises every c.e. set" | VERIFIED-MODULO Manin 2007.10632 Thm 8.1 construction (§8, read), Koymans–Pagano 2412.01768v3 Thm 1.2 (read), DPRM; **OVERSTATED in one respect**: true for a fixed finite CW (polyhedral) pair with the map described by the two degrees; in the simplicial input model the two spheres must be subdivided depending on (e, n) (see F1) |
| 2 | "for each simply-connected finite Y not a rational H-space" | VERIFIED-MODULO Manin Thm 8.1 (exactly his hypothesis) |
| 3 | "a single finite pair (X, A)", dim X = d + 1 (package) | VERIFIED: in Manin's construction X depends only on the coefficient arrays, the number of variables/equations and fixed Y-data; dims: fat wedges ≤ d − 1, cylinders ≤ d, equation cells d + 1 |
| 4 | "the boundary map with degrees (e, n) on two spheres" | VERIFIED with precise reading: f is fixed on all other summands, and on the two distinguished d-spheres it is γ∘(deg e), γ∘(deg n) for one fixed γ ∈ π_d(Y) of infinite order. "Degrees" is shorthand for this (F3) |
| 5 | "extends iff n ∈ W_e" | VERIFIED-MODULO the cited theorems; the arithmetic core (readout, pinning, assembly of the fixed raw family) re-derived and Lean-checked, conditional on the named predicate hypothesis |
| 6 | "halting-complete with the pair fixed and only one degree varying" | VERIFIED: fix e = e₀ with W_{e₀} m-complete; the section is W_{e₀}, so Σ⁰₁-complete (both bounds hold since the set *equals* W_{e₀}) |
| 7 | Package: "each right side is carried solely by the map on its corresponding d-sphere" | VERIFIED from Manin §8: equation cell q is attached along τ([S^d_q] − Σ a^q_ij[φ_ij]); c_q enters only through f on S^d_q |
| 8 | Package: "integral right-hand sides have integral homotopy lifts" | VERIFIED with corrected reason (F2): every integer vector is a pairing vector because the ζ basis of V^d is taken dual to a Z-basis of π_d(Y)/torsion (Manin, proof of Lemma 8.5); Manin's proof of 8.1 says only "a basis" |
| 9 | Package: rescaling by Manin's exponent/scaling constants uniform in (e, n) | GAP-REPAIRED (repair is in the package, FibrewiseLifting §6 F8.4, re-derived here): when Y is a rational H-space through d − 1 every lower-cell obstruction is torsion for every partial lift, so the r_i are products of torsion orders of π_m(Y), m ≤ d − 2, independent of the axes; τ (torsion exponent of π_d) makes the top-cell equations independent of lifts. Modulo Porter's additivity of the pinch (as Manin uses) |
| 10 | Readout: s in a minimal ideal of C_ℚ, Ann(s) maximal, "image of T is j iff Ts = js" | VERIFIED; Lean-checked (`annS_isMaximal_of_minimal`, `exists_annS_isMaximal`, `exists_readout_element`, `readout_hom`) |
| 11 | δ = B(P_s e_a, f_b) ≠ 0 exists | VERIFIED; Lean-checked (`exists_pin_indices`) |
| 12 | Torsion-freeness gives e = e′ from one equation | VERIFIED; Lean-checked (`pin_center`) |
| 13 | Common arithmetic input: O_K = C^m/L, KP Thm 1.2, DPRM, four squares | VERIFIED-MODULO KP Thm 1.2 (quoted: "Let K be a number field. Then Z is Diophantine over O_K.") and DPRM. Only one fixed K is needed, so no uniformity in K is required. The transfer through the C-module presentation is correct (C → K lands in O_K; image an order; L finitely generated; multiplication table with C-coefficients exists). Not Lean-checked (entered as `CommonPredicateSpec`) |
| 14 | Π⁰₂ consequences (equality of two sections; fullness) | VERIFIED (classical Rogers index-set facts transported by D_e = W_e; package hardness sketch correct) |
| 15 | Prior art statement ("earlier fixed-source and fixed-target results precede this") | VERIFIED; CKMVW 1302.2370 Thm 1.1 (a) fixed target, (b) fixed source (A, X), target varying. No published pair-and-target-fixed statement located; for Y = S^{2k} it is a routine corollary of CKMVW §5.1 plus a parametric universal Diophantine equation (F5) |

## 2. Corrected wording (for an outside mathematician)

Let Y be a simply connected finite CW complex that is not a rational H-space, and let d be the least degree for which the Postnikov stage Y_d is not a rational H-space. Then there exist a finite CW pair (X, A) with dim X = d + 1, in which A is a wedge of spheres containing two distinguished d-spheres S₁, S₂, a map f₀ from the remaining wedge summands of A to Y, and a class γ ∈ π_d(Y) of infinite order, with the following property. For e, n ≥ 0 let f_{e,n}: A → Y be f₀ on the other summands and γ precomposed with a degree-e (resp. degree-n) self-map on S₁ (resp. S₂). Then f_{e,n} extends to X if and only if n ∈ W_e, for a standard numbering (W_e) of the c.e. sets. In particular, fixing e at an index of the halting set, extendability of f_{e,n} over the fixed pair (X, A) into the fixed target Y is a Σ⁰₁-complete property of the single integer n. (If maps are presented simplicially, the two distinguished spheres must be subdivided according to (e, n); with X, A, Y and their triangulations all fixed there are only finitely many simplicial maps.) The proof uses Manin's construction for his Theorem 8.1 (arXiv 2007.10632), a uniform form of his Lemma 8.4, Koymans–Pagano's Theorem 1.2 (Z is Diophantine in every ring of integers), and the DPRM theorem.

## 3. Findings

- **F1 (scope, user sentence and package §2 "Fix the pair").** "A single finite pair" is correct topologically, but in Manin's and CKMVW's input model (finite simplicial complexes, simplicial map f) a fixed triangulated A and fixed triangulated Y admit only finitely many simplicial maps, so the fixed-pair problem would be trivially decidable. The package's parenthesis "subdivisions allowed when using simplicial encodings" is the needed repair; the summary sentence should carry it, or say "fixed CW pair, map specified by (e, n)".
- **F2 (package §2 "Fix the pair", sentence "The fixed targets here are integral combinations of pairings and hence have integral homotopy lifts").** The conclusion is right but the reason is not the one given: every integer vector is realised because Manin's ζ basis of V^d is dual to a Z-basis of π_d(Y)/torsion (stated in his proof of Lemma 8.5, not in the proof of 8.1). With an arbitrary basis the pairings are rational. Also Manin's "ρ1π_{d1}(Y) = Z^m" holds only modulo torsion. Both harmless; state them.
- **F3 (user sentence, "degrees (e, n)").** The varying data are the classes eγ, nγ on two fixed d-spheres for one fixed γ; the remaining summands carry a fixed map. "Degree" should be read as precomposition with a degree-e self-map; with that reading the sentence is exact.
- **F4 (uniform scaling).** Manin's Lemma 8.4 as written tracks a rational lift and could need axis-dependent scaling; the repair (all lower obstructions torsion for every partial lift when Y is a rational H-space through d − 1; constants are products of |Tors π_m(Y)|, m ≤ d − 2) is in FibrewiseLifting §6 and is correct. I re-derived the key step: in degree N = Σ_{i∈S} n_i − 1 the fat wedge T_S has H^N(T_S; Q) = 0 (all n_i ≥ 2), so a map into a product of rational Eilenberg–MacLane spaces extends over the top cell and the obstruction is rationally zero. Fixed slots are never rescaled; the variable slots end at fixed multiples R₁, R₂. Manin's mapping cylinders of degrees ρ1, ρ2 must use these R's.
- **F5 (novelty).** CKMVW Thm 1.1 fixes the target (pair varies) or the source pair (target varies). With both fixed and only the map varying, a version for Y = S^{2k} follows from CKMVW §5.1 (constants are Hopf invariants on S^{4k−1}_q, X depends only on the a_ij) plus a universal Diophantine equation whose parameters appear only in constant terms (Jones). The new content of S2 is the extension to every target in Manin's negative class, through Manin's general B and the readout trick. Priority provisional.
- **F6 (no error found in the arithmetic).** The readout, the choice of (a, b), the one-equation pinning and the converse are correct. The Lean formalisation confirms them with no extra hypotheses beyond those stated.

## 4. Lean

File: `Mathproof/LibraryBridges/Claude/FixedPairReadout_20261210.lean` (Lean v4.33 tree), namespace `Audit20261210.S2`. Builds on `ManinBilinearAdjoints` (centre API), `ManinBilinearCenterCompiler` (`compileCenterSystem`, `centerConstraints_iff`, `gateConstraint_iff`), `ManinBilinearNormalization` (`rawSat_frameEquations_iff`) and Mathlib `Computability` (`ManyOneReducible`, `ManyOneEquiv`, `ComputablePred.halting_problem`, `Nat.Partrec.Code.exists_code`).

Build: `build-locked.sh Mathproof.LibraryBridges.Claude.FixedPairReadout_20261210`, compiled cleanly on the first attempt (exit 0). There is no `sorry`, no `native_decide` and no new `axiom`.

Headline declarations (exact statements abbreviated only in the binders):

- (a) `readout_hom {K} [Ring K] (φ : A →+* K) (s : A) (hφ : ∀ x, φ x = 0 ↔ x * s = 0) (T : A) (j : ℤ) : φ T = (j : K) ↔ T * s = (j : A) * s`. A ring map whose kernel is Ann(s) reads `T` as the integer `j` exactly when `Ts = js`.
- (a) `readout_quotient (s T : A) (j : ℤ) : Ideal.Quotient.mk (annS s) T = (j : A ⧸ annS s) ↔ T * s = (j : A) * s`.
- (a) `annS_isMaximal_of_minimal (hs : s ≠ 0) (hmin : ∀ J : Ideal A, J ≤ Ideal.span {s} → J = ⊥ ∨ J = Ideal.span {s}) : (annS s).IsMaximal`.
- (a) `exists_annS_isMaximal [IsArtinian A A] [Nontrivial A] : ∃ s : A, s ≠ 0 ∧ (annS s).IsMaximal`. This is the package's "minimal nonzero ideal of C_ℚ" step.
- (a) `exists_readout_element [Algebra ℚ A] [IsArtinian A A] [Nontrivial A] (ι : C →+* A) (hι : Injective ι) (hden : ∀ a, ∃ N : ℕ, N ≠ 0 ∧ ∃ c, ι c = N * a) : ∃ s : C, s ≠ 0 ∧ (annS (ι s)).IsMaximal ∧ ∀ T j, Ideal.Quotient.mk (annS (ι s)) (ι T) = j ↔ T * s = j * s`. This gives the denominators cleared, with `s ∈ C` and the residue field `A ⧸ Ann(ι s)`.
- (b) `pin_center (u₀ : U) (v₀ : V) (s : Center β) (hδ : β (left s.val u₀) v₀ ≠ 0) (k e' : ℤ) : β (left (((e' : ℤ) : Center β) * s).val u₀) v₀ = k • β (left s.val u₀) v₀ ↔ k = e'`. This is the one-equation pinning, with target `ℤ^p`.
- (b) `exists_pin_indices (e f bases) (hl hr : zero radicals) (s : Center β) (hs : s ≠ 0) : ∃ i j, β (left s.val (e i)) (f j) ≠ 0`.
- (c) `rawSat_pinned_iff`: `compileCenterSystem … gs ++ [pin z1 a j w1, pin z2 a j w2]` is raw-solvable iff some centre assignment satisfies `gs` and `β(P_{x z1} e_a, f_j) = w1`, `β(P_{x z2} e_a, f_j) = w2`. This re-runs the frame normalisation with the two extra equations.
- (c) `pinnedSystem_iff … (hspec : CommonPredicateSpec B b gs r1 r2 φ R) (k l : ℕ) : rawSat B (pinnedSystem B e f g b gs r1 r2 N cs a j (B (left sC.val (e a)) (f j)) k l) ↔ R k l`.
- (c) `pinnedSystem_shape`: the family is `S0 ++ [(row1, ofFn (k • δ)), (row2, ofFn (l • δ))]` with `S0, row1, row2` fixed. Only two right sides vary.
- (c) `pinnedSystem_computable : Computable (fun kl => pinnedSystem … kl.1 kl.2)`.
- (c) `univRel k l := (eval (ofNat Code k) l).Dom`, and `univRel_section_undecidable : ∃ k0, ¬ ComputablePred (fun l => univRel k0 l)`, obtained from Mathlib `ComputablePred.halting_problem` and `Nat.Partrec.Code.exists_code`.
- (c) `pinned_family_realises_universal … (hspec : CommonPredicateSpec B b gs r1 r2 φ univRel)`. The conclusion has five parts:
  - `∀ k l, rawSat B (Sys k l) ↔ univRel k l`;
  - `Computable (fun kl => Sys kl.1 kl.2)`;
  - `ManyOneEquiv (fun kl => rawSat B (Sys kl.1 kl.2)) (fun kl => univRel kl.1 kl.2)`;
  - `ManyOneReducible (fun kl => univRel kl.1 kl.2) (rawSat B)`;
  - `∃ k0, ¬ ComputablePred (fun l => rawSat B (Sys k0 l))`.

Named hypothesis (the only non-proved input): `CommonPredicateSpec B b gs r1 r2 φ R` says `∀ T1 T2, (∃ x, gs holds ∧ x r1 = T1 ∧ x r2 = T2) ↔ ∃ e' n' : ℕ, φ T1 = e' ∧ φ T2 = n' ∧ R e' n'`. Its docstring cites Koymans–Pagano Thm 1.2 plus DPRM plus the O_K = C^m/L transfer. It is a derived statement, not a verbatim published theorem; its derivation is audited above (row 13) but is not formalised. The other hypotheses (`hφ`, `hδ`, `hcs`, `hN`) are inhabited by the lemmas in (a) and (b) and by the finite gate list. The radical-quotient hypotheses `hleft`/`hright` hold for `reduced B` (`reduced_left_injective`, `reduced_right_injective`). `rawSat_reduced` moves the family back to the original `B`.

Axiom output (`AXIOMS_NO_OPEN=1 build-module.sh --axioms …`, exit 0): `readout_hom`, `readout_quotient`, `annS_isMaximal_of_minimal`, `exists_annS_isMaximal`, `exists_readout_element`, `pin_center`, `exists_pin_indices`, `rawSat_pinned_iff`, `pinnedSystem_iff`, `pinnedSystem_computable`, `univRel_section_undecidable`, `pinned_family_realises_universal` all depend on `[propext, Classical.choice, Quot.sound]`.

Not formalised:
1. All topology: Manin Thm 8.1, the §8 construction, the uniform Lemma 8.4, Porter additivity. No Lean statement of the topological theorem is given, not even as a hypothesis.
2. The derivation of `CommonPredicateSpec`.
3. Building `C_ℚ` for the actual centre. `exists_readout_element` is stated for an abstract `ι : C → A` with the `C ⊗ ℚ` properties.
4. The Π⁰₂ consequences.

- What I reused: v4.33 `ManinBilinearAdjoints` (`left`, `Center`, `center_eq_iff_basis`), `ManinBilinearCenterCompiler` (`compileCenterSystem`, `centerConstraints_iff`, `gateConstraint_iff`, `matchesColumns`), `ManinBilinearNormalization` (`rawSat_frameEquations_iff`, `installColumns`), `ManinBilinearInput`, `ManinBilinearIntComputable` (`primrec2_int_mul`, `primrec_int_ofNat`) and `ManinBilinearArithmetic` (`computablePred_pullback`, `Gate`, `basisDecode`).
- What I found in v4.36 but did not use:
  - a checked DPRM (`ManinKPFreerPort.lean`: `REPred.dioph`, `REPred.dioph_nat`);
  - `SystemDiophantine (integerImage (𝓞 K))`, that is Z Diophantine in O_K (`ManinKPAssemble`, `Manin72Full/TotallyRealAssemble`, `GlueKPLiteral`);
  - `KPDPRM.imposeIntegers_correct` / `intGateDefinable_of_systemDiophantine`.
- Together these are exactly the ingredients for discharging `CommonPredicateSpec`. The missing piece is the transfer of a Diophantine definition from O_K to C through the residue map C → O_K and a finite C-module presentation.
- The v4.36 Manin 7.2 proof does not contain this transfer. It reduces C to domains and then to number rings by many-one reductions (`koymansPaganoFiniteFree_iff_numberRings`, `orderToIntegers`), not by relative definability, so it gives undecidability but not the fixed recognising predicate.
- A side remark that confirms the readout is needed: Z·1 is not Diophantine in C = Z × Z (Diophantine subsets of a product ring are products), so "T ∈ Z·1_C" cannot replace the residue-field readout.
- Porting the file to v4.36 to use those pieces would be the next step. It was not done in this search.

## 5. Sources actually opened

- Manin, *Rational homotopy type and computability*, arXiv 2007.10632 (PDF), §7 end and all of §8: Theorem 8.1, Lemmas 8.2, 8.4, 8.5, proof of 8.1, examples.
- Koymans–Pagano, arXiv 2412.01768v3 (PDF), p. 2: Theorems 1.1 and 1.2.
- Čadek, Krčál, Matoušek, Vokřínek, Wagner, *Extendability of continuous maps is undecidable*, arXiv 1302.2370 (PDF): Theorem 1.1 (a), (b); §5.1, §5.2.
- Package texts (GitHub, current): PortfolioTop30/ManinExtensions.md; BilinearDiophantineUndecidability/PROOF.md; ManinExtensionComplexityAndFibrewise/FibrewiseLifting.md §§5–6.
