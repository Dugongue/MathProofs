# Audit S4: function rings and the sandwich theorem

S4 (verbatim): "Function rings: the threshold is dimension 2. Hilbert's tenth problem is undecidable for every ring between Q[z₁, z₂] and the continuous functions C² → C, including entire functions of two variables. A solvable system always has a polynomial solution, and an unsolvable one has no continuous solution. In one variable, continuous functions C → C are decidable, as are all five real classes (C⁰, C^k, C^∞, C^ω, Nash) on curves. O(C) in one variable is still open."

## 1. Verdict table

| # | Sentence | Verdict |
|---|---|---|
| 1 | "the threshold is dimension 2" | **OVERSTATED.** |
| 2 | "H10 is undecidable for every ring between Q[z₁,z₂] and C(C²,C), including entire functions of two variables" | **VERIFIED-MODULO** classical inputs (see §3). The language must be stated: coefficients in Z[z₁,z₂]. |
| 3 | "A solvable system always has a polynomial solution, and an unsolvable one has no continuous solution" | **FALSE as written** (for arbitrary systems). True for the systems S_G produced by the reduction. |
| 4 | "In one variable, continuous functions C → C are decidable" | **VERIFIED-MODULO** cited singularity theory (generic fibration, Lê's Milnor fibration on singular spaces, collar retraction, constancy along Whitney strata, computable Whitney stratifications) |
| 5 | "as are all five real classes (C⁰, C^k, C^∞, C^ω, Nash) on curves" | **VERIFIED-MODULO**, with the scope fixed: every real algebraic curve over the real algebraic numbers, any singularities, any embedding dimension. This rests on a chain of nine unaudited packages, spot-checked here and not fully re-derived. |
| 6 | "O(C) in one variable is still open" | **VERIFIED** by literature check |

Details for row 1. The claim is true in two settings:
- continuous complex-valued functions, with the threshold at complex dimension 2;
- the five real classes on real algebraic sets, with the threshold at real dimension 2.

It is false as a statement about function rings in general:
- Q[z] and C[z] are undecidable in one variable (Denef 1978).
- Entire functions of order ≤ ρ in one variable are undecidable (Pasten, arXiv 2406.12791, Thm 1.2).
- O(C) itself is open.

Details for row 3. The counterexample is X² = 2. It is solvable in O(C²) and in C(C², C) by the constant √2, and it has no solution in Q[z₁,z₂].

## 2. Corrected wording (for an outside mathematician)

> **Function rings (informal proofs, not independently refereed).**
>
> **(a) Two complex variables.** Consider polynomial systems with coefficients in Z[z₁, z₂], that is, the language {0, 1, +, ·, z₁, z₂}. Solvability of such systems is undecidable in every ring R with Q[z₁, z₂] ⊆ R ⊆ C(C², C). Examples are O(C²), entire functions of finite order, and smooth or continuous complex-valued functions on C².
>
> One computable family of systems S_G, indexed by integer polynomial systems G, works for all these rings at once:
> - if G has an integer solution, S_G has a solution with entries in Q[z₁, z₂];
> - if G has no integer solution, S_G has no solution even in C(C², C).
>
> The forward direction is algebra on an explicit affine surface over Q: a theorem-of-the-cube normalisation of line bundles on E^m. The backward direction is a cup-product (Euler class) obstruction.
>
> More generally, the result holds for any Q-algebra R with a ring map to C(T, C) and two elements whose induced map T → C² has a continuous section over a ball. For the polynomial ring alone, undecidability is Denef's theorem (1978). Pheidas–Vidaux (arXiv 1711.09412) proved undecidability for O(C²) only with an added evaluation predicate.
>
> **(b) One variable.** Solvability over C(C, C), with constant z and coefficients in Q̄[z], is decidable. Hence no family of the type in (a) exists in one complex variable.
>
> On the real side, solvability is decidable over C⁰, C^k (1 ≤ k < ∞), C^∞, C^ω and Nash functions on any real algebraic curve defined over the real algebraic numbers, with arbitrary singularities, the constants being the coordinate functions. The same problem is undecidable over every ring of continuous real functions containing the Nash functions on a real algebraic set of dimension ≥ 2, by a word-problem encoding.
>
> So for continuous complex functions the threshold is complex dimension 2. For the five real classes it is real dimension 2.
>
> The threshold does not extend to all function rings:
> - Q[z] is undecidable (Denef).
> - Entire functions of bounded order in one variable are undecidable (Pasten).
> - H10 for O(C) with coefficients in Z[z] remains open, as do C^∞(C) and C^ω(C) (complex-valued, one complex variable).

## 3. Findings

**F1 (main sentence verified; the language must be stated).** I re-derived every step of the sandwich package Proof.md listed below:
- Lemma 2.1, Lemma 3.2, Theorem A, §5 and Theorem B;
- [HT2] §2.1(⇒), §3.3, §4.4 and §5(⇒).

No mathematical error was found. The coefficients are Z[g₁,g₂]; for C1 these are z₁, z₂ with no normalisation. Without z₁, z₂ the problem over C(C²,C) or O(C²) reduces to H10 over C, which is decidable (as remarked in the package itself, §7 C4). The user's sentence omits this.

"Between" means subrings containing Q[z₁,z₂]. The package's general form, Theorem B (any Q-algebra with a map to C(T,C) and two constants with a local section over a ball in C²), is strictly more general than the sentence.

Classical inputs, cited and not re-proved:
- DPRM;
- NS(E^m)_Q ≅ Sym_m(Q) for the non-CM curve y² = x³ − x + 1 (j = −6912/23, checked);
- the Lefschetz hyperplane theorem with Z coefficients;
- the theorem of the cube;
- Bertini with a nodal base curve (§3.4);
- effective Hardt triviality (only for computability of G ↦ S_G).

**F2 (minor wording gap, repaired).** Location: Proof.md §4, (a)⇒(b), step 5, "H⁰ of the relevant Hom bundle is a Q-form of a one-dimensional space". This is correct only on the projective Σ. On the affine W_G, H⁰ is infinite-dimensional.

Repair: the isomorphism ψ^*O(O)|_Σ ≅ O_Σ(Σ k_s D_s) holds on projective, geometrically connected Σ, where the Hom bundle has h⁰ = 1. Alternatively, units of W_G are constants because the [h_s]|_Σ are independent, and Hilbert 90 finishes.

**F3 (sentence 3 is false for general systems).** Over C(C²,C) or O(C²), the equation X² = 2 is solvable but has no solution in Q[z₁,z₂]. Likewise, "unsolvable over Q[z]" does not imply "no continuous solution". The sentence must be restricted to the systems S_G of the reduction (Theorem B and Theorem A(a)⇔(d)). For those systems, "solvable" means "G solvable over Z", and the polynomial solution lies in Q[z₁, z₂], not merely C[z₁, z₂].

**F4 ("threshold is dimension 2" overstated).** Location: user summary. The packages themselves are careful about this: ContinuousComplexFunctionsOneVariable §0 and §8 state the dichotomy only for continuous functions. The counterexamples are those given under row 1.

Two further points:
- The complex and real thresholds are in different dimensions. Real-valued C(R²) is undecidable (RealFunctionRingsHilbertTenth), while complex-valued C(C, C) on the same real plane is decidable. The real encoding uses open targets {g > 0}, and positivity is not expressible in a complex-valued ring.
- Among complex rings in one variable, only C⁰ is proved decidable. C^∞(C) is conditional on "Lemma R" (SmoothSectionsHolomorphicGermCriterion README, last rows), and C^ω(C) is open.

The "Lemma R" condition applies only to complex-valued smooth functions of one complex variable, not to the real classes.

**F5 (real side: scope and stale documentation).** The assembly for "all five real classes on curves":

| Class | Where it is proved |
|---|---|
| C⁰ | RealFunctionRingsDimensionDichotomy T5 |
| C^k, ordinary singular points | Dichotomy |
| C¹, every curve | RealFunctionRingsSingularCurves Thm C |
| C^k, double points (cusps, tacnodes) | DifferentiableFunctionsOnCuspsAndTacnodes |
| C^k, every plane curve | DifferentiableFunctionsOnPlaneCurveSingularities |
| C^k, every space curve | DifferentiableFunctionsOnSpaceCurves Thm 3, which inherits the curve framework of Dichotomy §3 and RealFunctionRingsOneVariable Lemmas 5.1, 5.4 |
| C^∞ | SmoothFunctionsOnSingularCurves: flat extension, now with full proof; uses the Dichotomy Thm 4 framework and Greenberg |
| C^ω, Nash | AnalyticNashSingularCurvesAndRigidGerms Thm 1 (local rings), plus SingularCurves Thm E (global = neighbourhood = local) |

Thm E uses Cartan B and the Coste–Ruiz–Shiota Nash extension property. The latter is cited only through Fernando–Ghiloni arXiv 2506.18347, not from the original.

Status of the inputs:
- Artin approximation, Greenberg, Hironaka, Efroymson and Whitney extension are classical theorems, so "conditional" there just means "cited".
- All packages are "written proof, not independently audited". I spot-checked the status chain and the key lemmas. I did not re-derive the C^k Whitney-field estimates.

Stale text (no mathematical contradiction, but the repo disagrees with itself):
- The Dichotomy README and Proof.md still list O1 (C^k at cusps) and O2 (N_nb on singular curves) as OPEN.
- The DifferentiableFunctionsOnSpaceCurves README says "Nash neighbourhood rings N_nb on singular curves remain open, as in the earlier folders".
- RealFunctionRingsSingularCurves Thm E and Corollary E′ close O2.

Scope: the curves are real algebraic over Q^rc and the constants are the coordinates. C^k(X) means restrictions of ambient C^k functions. Curves with transcendental coefficients are not covered.

**F6 (real dimension ≥ 2).** I re-derived the R^n case (RealFunctionRingsHilbertTenth §2–4): open target {g > 0} squeezed between regular neighbourhoods of a presentation complex; computable Fejér loops; Efroymson or Whitney approximation; H = g(F)^{−1/2}. It is correct modulo Novikov–Boone and the approximation theorems.

The bottom of the real sandwich is the Nash functions, not polynomials. R[x] is excluded, and it is undecidable by Denef anyway. The extension to arbitrary X of dimension ≥ 2 (Dichotomy T1) was not re-derived in full.

**F7 (one complex variable, C⁰).** The global criterion (Theorem 2) is re-derived. It uses the free π₁ of C ∖ B, the graph spine L ⊂ Y, and relative homotopy lifting. The tube-component test for fixed Milnor components (§5 step 5) is correct.

The local lemmas (3.1, 3.2) depend on (T2)–(T4): Lê's Milnor fibration on a singular V, the collar retraction via the a_f condition (Briançon–Maisonobe–Merle), and constancy along strata. These are cited and not re-proved; I did not open those sources. The decision procedure relies on computable Whitney stratifications.

Also re-derived: Theorem 3 (no sandwich-type reduction in one variable) and Proposition 5 (Picard and units examples). Theorem 3 is formalized abstractly.

**F8 (prior art).**
- Bottom of the sandwich: Denef (1978) for R[z], R a domain. The statement was read as quoted in Pheidas–Vidaux 1711.09412, Introduction; the original was not opened.
- O(C²): Pheidas–Vidaux 1711.09412, Theorem 1(2), prove p.e.-definability of Z in H_{z̄} only with the binary predicate Eval₀. Their Question 1 asks whether Eval is p.e.-definable in the plain L_{z₁,z₂}-structure.
- Pasten 2406.12791, Introduction, says the holomorphic case in ≥ 2 variables "has also been settled", citing PV. That refers to the language with the predicate.
- I found no published plain-language result for O(C²) or for rings of continuous functions. The package's claim is new relative to what I could find; no priority is asserted.

**F9 (O(C) open).**
- Pasten 2406.12791, abstract: "One of the main open problems ... is the case of the ring of complex entire functions in one variable".
- Garcia-Fritz–Pasten 2308.05714, abstract: "an outstanding open case".
- Known undecidable subrings: exponential polynomials (2004.00612), lacunary entire functions of finite order (2308.05714), and order ≤ ρ (2406.12791).
- A web search (December 2026) found no resolution.

## 4. Lean


There are two files. Both build clean, with no `sorry`, no `native_decide` and no new axiom.


(a) Sandwich and undecidability transfer.
- `Solvable C R S := ∃ x : ℕ → R, ∀ p ∈ S, aeval x p = 0`, for `S : List (MvPolynomial ℕ C)` and a `C`-algebra `R`.
- `Solvable.map`: solutions transport along any `C`-algebra map. Injectivity is not needed, which matches the package's remark on χ.
- `sandwich (i : A →ₐ[C] R) (j : R →ₐ[C] T) (P) (S) (hfwd : ∀ n, P n → Solvable C A (S n)) (hbwd : ∀ n, Solvable C T (S n) → P n) : ∀ n, Solvable C R (S n) ↔ P n`.
- `undecidable_of_sandwich ... (decZ) (hZ : H10ZUndecidable decZ) (dec) (f) (hf : Computable f) (hfwd) (hbwd) : ¬ ComputablePred (fun c => Solvable C R (dec c))`.
  - `H10ZUndecidable decZ := ¬ ComputablePred (fun n => Solvable ℤ ℤ (decZ n))` is the named CLASSICAL input (MRDP). It is faithful when `decZ` is a standard Gödel numbering. Mathlib's `NumberTheory.Dioph` has no full MRDP.
  - File (2) removes this input.
- `no_sandwich_reduction_of_decidable_top`: if H10 over the top ring `T` is decidable, no computable family with the forward property at `A` and the backward property at `T` exists. This is the abstract Theorem 3 of ContinuousComplexFunctionsOneVariable.

(b) Quadratic lift (sandwich package, Lemma 2.1).
- `CubeIdentity Q := ∀ x y z, Q (x+y+z) - Q (x+y) - Q (x+z) - Q (y+z) + Q x + Q y + Q z = 0`, and `polar Q x y := Q (x+y) - Q x - Q y`.
- `quadratic_lift [Fintype ι] [LinearOrder ι] (h : CubeIdentity Q) (he : ∀ x, Q (-x) = Q x) (x : ι → ℤ) : Q x = ∑ p, (x p ^ 2) • Q (Pi.single p 1) + ∑ p, ∑ q ∈ univ.filter (· < p), (x p * x q) • polar Q (Pi.single p 1) (Pi.single q 1)`.
  - This holds in any abelian group `G` (for example Pic, which has 2-torsion) with no division by 2. It is exactly P̃(x xᵀ) = Q(x).
  - Supporting lemmas: `cube_zero`, `polar_add_left`, `polar_self` (B(x,x) = 2Q(x), from evenness), `Q_zsmul` (Q(kx) = k²Q(x)).
  - The theorem of the cube itself (that `x ↦ φ_x^*O(O)` satisfies `CubeIdentity`), and evenness (`[−1]^*O(O) ≅ O(O)`), are the geometric hypotheses.
- `twist_rank_one (o o' : ι) (Q1 : E) (x) (hx : x o = x o') : twist o o' Q1 (fun i j => x i * x j) = fun p => (x p * x o) • Q1`, plus `twist_add`. This is the Pic⁰ part of Lemma 3.2(ii): the linear twist T absorbs the bilinear discrepancy from translating φ_x by x₀Q₁.

(c) Cup-product rigidity ([HT2] 3.3 and §5 steps 5–6).
- `rigid_of_symm_zero (M : Matrix (Fin 2) (Fin 2) ℤ) (h : Jm * M + (Jm * M)ᵀ = 0) : M = M 0 0 • 1`, with `Jm = !![0,1;-1,0]`.
- `cup_rigidity (M : ι → Matrix (Fin 2) (Fin 2) ℤ) (o) (ho : M o = 1) (hNS : ∀ q, q ≠ o → (M o)ᵀ * Jm * M q + ((M o)ᵀ * Jm * M q)ᵀ = 0) : ∃ n : ι → ℤ, n o = 1 ∧ (∀ p, M p = n p • 1) ∧ ∀ p q, (M p)ᵀ * Jm * M q = (n p * n q) • Jm`.
  - In words: if a, b ∈ H¹(E^m) restrict to the identity on the boundary factor and a∧b is a Néron–Severi class, then a = φ_n^*α*, b = φ_n^*β*, and a∧b has the mixed blocks of [n nᵀ].

- Reused: `ManinKP.Manin72Unconditional.manin72 : ∀ B ≠ 0, ¬ ComputablePred (ManinBilinear.rawSat B)`, the full Manin 7.2 stack, and `ManinBilinear.rawSat`/`RawSystem` (ManinBilinearInput.lean, which has a concrete Primcodable encoding).
- `undecidable_of_sandwich_src`: the transfer from any Primcodable source predicate with `¬ ComputablePred`.
- `undecidable_of_sandwich_manin72 (B) (hB : B ≠ 0) (i : A →ₐ[C] R) (j : R →ₐ[C] T) (dec) (f : RawSystem → ℕ) (hf : Computable f) (hfwd : ∀ S, rawSat B S → Solvable C A (dec (f S))) (hbwd : ∀ S, Solvable C T (dec (f S)) → rawSat B S) : ¬ ComputablePred (fun c => Solvable C R (dec c))`.
  - The source of undecidability is now Lean-proved, with no MRDP hypothesis. The rawSat systems are integer quadratic Diophantine systems, so the package's reduction applies to them.
- `no_sandwich_reduction_manin72`: the one-variable no-go, with the same source.

**Axiom output** (`build-module.sh --axioms` and `build436.sh --axioms`, with AXIOMS_NO_OPEN=1 because the module names are not namespaces):

```
'Audit20261210.S4.sandwich' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit20261210.S4.undecidable_of_sandwich' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit20261210.S4.no_sandwich_reduction_of_decidable_top' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit20261210.S4.quadratic_lift' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit20261210.S4.twist_rank_one' depends on axioms: [Quot.sound]
'Audit20261210.S4.rigid_of_symm_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit20261210.S4.cup_rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit20261210.S4.undecidable_of_sandwich_manin72' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit20261210.S4.no_sandwich_reduction_manin72' depends on axioms: [propext, Classical.choice, Quot.sound]
```

**Not formalized.**
- Theorems A/B as statements about the concrete S_G. They enter only as `hfwd` and `hbwd`, and are not discharged, so the Lean headline is a conditional transfer, not the undecidability of H10 over O(C²).
- The Euler-class obstruction ([HT2] 2.1(⇒)), Lefschetz, and the local-cohomology computation of H²(W_G).
- NS(E^m) ≅ Sym_m for non-CM E, i.e. the injectivity used to pass from [n nᵀ] ∈ [Λ_Q] to Q_j(n) = 0.
- The theorem of the cube itself, Bertini, effective Hardt triviality, and the construction of W_G.
- All one-variable and real-curve decidability results (singularity theory, Whitney extension, Artin/Greenberg approximation). None are in Mathlib or PaperLib.

**Reuse search.**
- `gh search code` found a theorem-of-the-cube development in an external repository (AxiomMath/Stacks, `StacksFrontier/AlgebraicGeometry/Cube/*`, `ZPowPullbackSymmetric.lean`). It is unverified here and on a different toolchain, so it was not cloned or used. It is a candidate for discharging the `CubeIdentity` hypothesis later.

## 5. Sources actually opened

- GitHub `Dugongue/MathProofs` main, Proof.md and README.md of all fifteen S4 packages: HilbertTenthSandwichFunctionRings, HilbertTenthEntireTwoVariables, ContinuousComplexFunctionsOneVariable, RealFunctionRingsHilbertTenth, RealFunctionRingsOneVariable, RealFunctionRingsDimensionDichotomy, RealFunctionRingsSingularCurves, AnalyticNashSingularCurvesAndRigidGerms, DifferentiableFunctionsOnCuspsAndTacnodes, DifferentiableFunctionsOnPlaneCurveSingularities, DifferentiableFunctionsOnSpaceCurves, SmoothFunctionsOnSingularCurves, SmoothSectionsHolomorphicGermCriterion, SmoothEntireFunctionsOneComplexVariable, RealAnalyticVersusSmoothOneComplexVariable.
  - The four complex and real-R^n packages were read in full.
  - The real-curve packages: READMEs in full, plus status tables and the cited sections (RealFunctionRingsSingularCurves §6).
- arXiv 1711.09412v1 (Pheidas–Vidaux): abstract, Introduction, Theorem 1, Questions 1–2.
- arXiv 2406.12791 (Pasten): abstract, Introduction, Theorems 1.1–1.2.
- arXiv 2308.05714 (Garcia-Fritz–Pasten): abstract.
- arXiv 2004.00612 (Chompitaki–Garcia-Fritz–Pasten–Pheidas–Vidaux): abstract.
- Not opened, cited only as the packages cite them: Denef 1978; Mumford (theorem of the cube); Birkenhake–Lange (NS of E^m); Lê 1977; Briançon–Maisonobe–Merle; Verdier; Fernando–Ghiloni 2506.18347; Coste–Ruiz–Shiota; BCR §8.8.
