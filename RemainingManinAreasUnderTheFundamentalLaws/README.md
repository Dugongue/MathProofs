# The remaining areas of the Manin programme under the fundamental laws

**Status:** informal, not independently audited. Theorems A, B and C are proved in `Proof.md`; Theorem A uses Dimitrov–Gao–Habegger, arXiv 2001.10276, Theorem 1.1 (opened); Theorem B(ii) uses Wilkie's model completeness and o-minimality of ℝ_exp and the Pillay–Steinhorn/Knight theorem that o-minimal structures are NIP (cited by name). Rows of the placement table are labelled "corollary" (a short derivation is given), "placement" (the law names the mechanism, the proof stays in the source) or "outside" (no law applies).

## 1. Question

Round 1 produced Laws I–IV (FundamentalLawsOfTheManinProgrammeIndex, b91824b). Several areas of the programme were barely touched: the VP vs VNP hub, TI/GI and special-linear orbit problems, the uniformity statements around the announced Alpöge results, abc and Vojta, K₀(Var) and F₁, Schanuel, the fidelity and ghost hierarchies, and the Hexagon papers. For each: is it a corollary of Laws I–IV, does it need a fifth law, or is it outside?

## 2. Summary of the answers

| Area | Answer | Where |
|---|---|---|
| TI, GI, TI_SL, code equivalence, restriction | **needs Law V** (torsor law); frame type | TorsorLawForOrbitAndIsomorphismProblems |
| Fidelity and ghost hierarchies | **retired** by a theorem (fidelity ∞ does not see programmability) | FidelityIsOrthogonalToProgrammability |
| Uniformity (uniform Mordell, Caporaso–Harris–Mazur type statements) | **not a separate law**; a uniform bound in terms of a shadow invariant forces that invariant to be computably unbounded along any universal family (Theorem A) | this package |
| Schanuel, ℝ_exp, ℂ_exp | **corollary** of Laws I and IV: o-minimal expansions of fields are never programmable whatever Schanuel says; ℂ_exp, (ℂ; +, ·, sin) and (ℂ; +, ·, cos) are programmable by the trap move (Theorem B) | this package |
| Binomial equations, F₁ blueprints of relation length ≤ 2 | **corollary** of Law IV on tori: pp-sets of (K^×; ·, constants) are cosets, never programmable (Theorem C); third monomial = second-term move of Law I (placement) | this package |
| abc, Vojta, effective Mordell (announced) | **placement** in Law III plus a second rigid mechanism (hyperbolic finiteness with height bounds); universality concentrates on special cores | §4 |
| K₀(Var), local–global kernel of K₀ | **placement** in Law III (torsor criterion, round 1) and the Galois structure axis | §4 |
| VP ≠ VNP and the permanent/determinant hub | **outside** as a proof; **placed** on Law II's counting rung (cancellation by the sign character) | §4 |
| Boolean Laurent semiring 𝔹[ℤ] (Σ⁰₁-complete, idempotent) | **open test case** for Law I's necessity beyond bilinear interfaces | §4 |

## 3. New theorems

**Theorem A (uniformity forces the shadow to carry universality).** Let g ≥ 2 and d ≥ 1. Let (C_b / F_b)_{b ∈ ℕ} be a computable family of smooth projective geometrically irreducible curves of genus g over number fields of degree ≤ d, and let e ↦ b(e) be computable with #C_{b(e)}(F_{b(e)}) = |W_e| whenever the c.e. set W_e is finite. Then the Mordell–Weil rank e ↦ rk Jac(C_{b(e)})(F_{b(e)}) is not bounded by any computable function of e.

The same holds abstractly (Theorem A₀): whenever the finite witness sets of a family are bounded by F(σ(b)) for a computable F and some invariant σ, every "count-programming" of the family makes σ computably unbounded. Status: proved; the curve case is modulo Dimitrov–Gao–Habegger Theorem 1.1, #C(F) ≤ c(g, d)^{1 + ρ}. The unknown constant c(g, d) does no harm: the argument only needs that *some* computable bound exists.

*Reading.* Under the uniform Mordell bound, universality of point counts on curves — if it occurs at all — has to be carried by the linear shadow (the Mordell–Weil rank), and in an uncomputable way. This is the uniformity analogue of Law III: uniform bounds are not a separate law, they are a constraint that pushes universality into the shadow.

**Theorem B (Schanuel area).**
(i) (ℂ; +, ·, exp) is programmable: {z : exp z = 1} = 2πiℤ is pp-definable without parameters, and (2πiℤ, 2πiℤ, ℂ; +, ·) is a full integral gate. The same holds for (ℂ; +, ·, sin) (zero set πℤ) and (ℂ; +, ·, cos) (differences of zeros give πℤ).
(ii) No o-minimal expansion of an ordered field is programmable; in particular (ℝ; +, ·, exp), ℝ_an and ℝ_an,exp carry no fixed existential formula realising every c.e. set. Whatever the truth of Schanuel's conjecture, Th_∃(ℝ_exp), decidable or not, is never fixed-instance universal (U2); any undecidability would have to come from the zero-recognition problem, not from a definable gate.
Status: (i) proved modulo Law I (Theorem U/P and Prop R4 of FullGateLawForExistentialUniversality); the Σ⁰₁-hardness part for ℂ_exp is prior art (Laczkovich; Kirby, arXiv 1407.1068, as recorded in the Schanuel campaign). (ii) proved modulo Wilkie and Pillay–Steinhorn/Knight (cited by name) and Theorem T of Law I.

**Theorem C (binomial structures are rectangular).** For any field K and any set of constants, every pp-definable subset of (K^×)^n in the structure (K^×; ·, constants) is empty or a coset of a pp-definable subgroup; this structure is never programmable, even when its pp-theory is undecidable. Proved (Law IV, Theorem 1, for abelian groups).

## 4. Placement and corollary table

| Local result (package, sha) | Law | Kind | Reading |
|---|---|---|---|
| ABCLogicalStrengthAndDecisionBarrier 19ca9cf ("no abc form decides a Σ⁰₁-complete row") | I | corollary | rows carrying a full gate are programmable, hence Σ⁰₁-hard; no true arithmetical hypothesis makes a Σ⁰₁-complete set decidable |
| UniformABCCurvesNumberFieldsAndTowers c7e14e1 (uniform effective abc decides the 1-dimensional layer except genus one; undecidable families need fibre dimension ≥ 2) | III + hyperbolic rigidity | placement | genus 0: local–global; genus 1: linear shadow (Mordell–Weil, Ш); genus ≥ 2: finiteness with height bounds (second rigid mechanism); a gate needs fibre dimension ≥ 2 |
| AbcCoreLawForDiophantineDecision ad51da3; SpecialCoreLawForDiophantineDecision 46e6077; RationalPointsConcentrateOnArithmeticallySpecialVarieties | III | placement | universality lives on special (non-hyperbolic) cores, where neither rigid mechanism applies |
| GenusOneLayerTuringEquivalencesAndHypothesisLadder afb184d (genus-one layer ≡_T ranks) | III, Thm A | placement | the linear shadow is the whole content; Theorem A shows ranks must be uncomputably unbounded along any count-universal curve family |
| UniformMordellCountClausesVacuityAndHierarchyPlacement (alpoge-41 index) | Thm A | corollary | the uniform count is the F of Theorem A₀ |
| RealExponentialDecidabilityIsZeroRecognition e09a24c (Th(ℝ, exp) ≤_T 0′; decidable ⇔ zero test) | IV, I (Thm B) | corollary | the only possible undecidability is (U1); never programmable |
| ExistentialTheoriesOfComplexAndPseudoExponentiation b9bedd9 | I (Thm B) | corollary | trap move on the kernel 2πiℤ |
| MonoidSchemeShadowOfManinsTheorem 9038dd0 (binomial H10 NP-c over ℤ; 3 monomials = full H10) | IV (Thm C), I | corollary / placement | binomial = coset structure on the torus; third monomial = second-term move |
| BlueprintRelationLengthAndTheManinHierarchy b29fdc3 (length ≤ 2 decidable) | IV | placement | length-2 relations are monomial equalities, rectangular on the unit part |
| BooleanLaurentSemiringIsUndecidable 7dfcbde | I? | open | idempotent addition, so no pp-interpreted output addition is visible; either 𝔹[ℤ] pp-interprets a full gate in a non-obvious way, or it is a counterexample to "gate necessary" outside bilinear interfaces |
| LinearShadowLaw… Theorem C ([P] = [A] in K₀ iff torsor has a point) | III | corollary (round 1) | the K₀ class sees exactly the torsor's point |
| LocalGlobalKernelOfTheGrothendieckRingFromHyperbolicTwists (joint Alpöge index) | III (structure axis) | placement | a Ш for K₀: classes killed by every completion, produced by Galois twists |
| GrothendieckRingNotReduced, GrothendieckRingNilradical | — | outside | a structural theorem about the motivic ring, not a decision statement |
| VP ≠ VNP (Hexagon 2611.00954, D. Ganz) | II | placement | determinant = signed count, cancellation by the sign character (the only nontrivial one-dimensional character of S_n); permanent = count without cancellation; in characteristic 2 the sign is trivial and perm = det, as Law II predicts. The laws do not prove non-uniform lower bounds |
| Hexagon Σ¹₁ compiler 2612.00734 | fidelity | retired | see FidelityIsOrthogonalToProgrammability |
| Hexagon 2612.00981 (almost-all four-tensor gap; AlmostAllFourTensorIsomorphismGap c3436c3) | V | placement | orbit rung |
| TI/GI and SL-orbit runs | V | corollary | see TorsorLawForOrbitAndIsomorphismProblems |

## 5. Consequences outside the programme

| Consequence | Field | Status |
|---|---|---|
| Along any computable family of genus-g curves whose rational-point counts realise every finite c.e. set, Jacobian ranks are not bounded by any computable function | arithmetic geometry | proved (Theorem A, modulo DGH Thm 1.1) |
| ℂ with exp, sin or cos has a fixed existential formula realising every c.e. set; no o-minimal expansion of ℝ has one | model theory of analytic functions | proved modulo Law I and Wilkie / Pillay–Steinhorn |
| Multiplicative (binomial, toric) existential problems over any field are never fixed-instance universal | algebraic tori | proved |

## 6. Not-a-renaming test

Theorem A passes: no source states that uniform bounds force an uncomputable rank along universal families (the uniformity sources give upper bounds, not this constraint). Theorem B passes in part: Σ⁰₁-hardness for ℂ_exp is known; programmability and the o-minimal ceiling as a statement about Schanuel's area are not in the sources. Theorem C is a direct corollary of Law IV and is listed for the recovery, not as new. The placements are placements.

## 7. Prior art

V. Dimitrov, Z. Gao, P. Habegger (arXiv 2001.10276, Theorem 1.1); L. Caporaso, J. Harris, B. Mazur; L. Merel; S. Kleene (recursion theorem); A. Wilkie; A. Pillay, C. Steinhorn, J. Knight; M. Laczkovich; J. Kirby (arXiv 1407.1068); A. Garreta, A. Miasnikov, D. Ovchinnikov; L. Valiant; P. Bürgisser; M. Bhargava, A. Burungale; P. Koymans, C. Pagano. Cited by name except where a number is given.

## 8. Open questions

1. Does 𝔹[ℤ] pp-interpret a full integral gate?
2. Theorem A for existence rather than counts: does a computable family of genus-g curves whose point *existence* realises every c.e. set force unbounded ranks? (Counts are needed in the proof.)
3. Is there a computable family of curves of fixed genus whose point counts realise every finite c.e. set at all? By Theorem A this would give a computable family with uncomputably unbounded ranks.

## Credits

The packages named in §4; the Hexagon papers of D. Ganz; the round-1 laws.
