import Mathlib

/-!
# Hilbert's tenth problem over number fields: statements and interfaces

This file fixes, for all four lanes, the exact statements used in the formalization of

  arXiv 2612.08971 (Bhargava–Burungale), Corollary 1.4 + DPRM:
  abc over K  ⇒  ℤ is Diophantine in K  ⇒  H10 over K is undecidable.

Contents.
* A verbatim copy of Alpöge's announced statement `AbcInequalityFields.Statement`
  (file AbcInequalityFields.lean of the announced statements), with only the
  `theorem statement : Statement := sorry` line dropped.
* `IsDiophantine`, `IntegersDiophantine`, `H10Decidable`.
* Definitions 1.2 and 1.3 of 2612.08971 (marks, contact primes, `D_Θ`, pole bounds,
  admissible parameters), the height hypothesis (1.1), and the interface propositions
  `TheoremB`, `Lemma51`, `DPRMTransfer` proved by lanes L2–L4.

No `sorry`, no `axiom`.
-/

set_option autoImplicit false
set_option relaxedAutoImplicit false
set_option maxSynthPendingDepth 3

/-! ## Alpöge's statement, verbatim -/

namespace AbcInequalityFields

section

namespace AbcStatement

open NumberField Height IsDedekindDomain Real Module

variable {F : Type} [Field F] [NumberField F]

noncomputable def absoluteLogHeight (x : F) : ℝ := logHeight₁ x / finrank ℚ F

noncomputable def logarithmicRadical (x : F) : ℝ :=
  (∑ᶠ (v : HeightOneSpectrum (𝓞 F)) (_ : v.valuation F x ≠ 1 ∨ v.valuation F (x - 1) ≠ 1),
    log (Ideal.absNorm v.asIdeal)) / finrank ℚ F

end AbcStatement

end

section

namespace AbcStatement

def tower : ℕ → ℕ → ℕ
  | 0, x => x
  | h + 1, x => 2 ^ tower h x

end AbcStatement

end

section

namespace AbcStatement

open NumberField Real Module

def SharpInequalityAt (d : ℕ) (ε C : ℝ) : Prop :=
  ∀ (F : Type) [Field F] [NumberField F], finrank ℚ F = d → ∀ x : F, x ≠ 0 → x ≠ 1 →
    absoluteLogHeight x ≤ (1 + ε) * (logarithmicRadical x + log |(discr F : ℝ)| / d) + C

end AbcStatement

end

section

namespace AbcStatement

def SharpInequalityAllDegrees : Prop := ∀ d n : ℕ,
  SharpInequalityAt d (1 / (n + 1)) (2 ^ 2 ^ 2 ^ ((d + 3).factorial ^ (80 * (d + 1)) * (n + 2) ^ (d + 1)) : ℕ)

end AbcStatement

end

namespace Arithmetic.FixedDegree

open AbcStatement NumberField

def SharpInequalityFixedDegree : Prop := ∀ d n : ℕ, SharpInequalityAt d (1 / (n + 1)) (2 ^ 2 ^ ((d + 3).factorial ^ 160 * (n + 2) ^ 2) : ℕ)

end Arithmetic.FixedDegree

namespace Arithmetic.AllDegreesForm.BoundedDegree

open NumberField Module AbcStatement

def InequalityFixedDegree : Prop := ∀ (t : ℕ) (F : Type) [Field F] [NumberField F] (x : F), x ≠ 0 → x ≠ 1 →
  absoluteLogHeight x ≤ (1 + 1 / ((t : ℝ) + 1)) * logarithmicRadical x + (tower 2 (2 ^ 16 * (t + 2)) : ℕ) *
    (Real.log |(discr F : ℝ)| / finrank ℚ F + (1 + Real.log (finrank ℚ F)) ^ 2 ^ (2 ^ 13 * (t + 2)))

end Arithmetic.AllDegreesForm.BoundedDegree

def Statement : Prop :=
  AbcStatement.SharpInequalityAllDegrees ∧
  Arithmetic.FixedDegree.SharpInequalityFixedDegree ∧
  Arithmetic.AllDegreesForm.BoundedDegree.InequalityFixedDegree

end AbcInequalityFields

/-! ## Diophantine sets, H10 -/

namespace H10NumberFields

open NumberField IsDedekindDomain Module

section Dioph

variable (K : Type) [Field K]

/-- `S ⊆ Kⁿ` is Diophantine over `K`: it is the projection to the first `n` coordinates of the
`K`-solutions of a finite system `p 0 = … = p (k-1) = 0` of polynomial equations with
coefficients in `K` in `n + m` variables (the paper's convention, 2612.08971 §1, §4.4). -/
def IsDiophantine {n : ℕ} (S : Set (Fin n → K)) : Prop :=
  ∃ (m k : ℕ) (p : Fin k → MvPolynomial (Fin n ⊕ Fin m) K),
    S = {x | ∃ y : Fin m → K, ∀ i, MvPolynomial.eval (Sum.elim x y) (p i) = 0}

/-- `ℤ` (as a subset of `K¹`) is Diophantine over `K`. -/
def IntegersDiophantine : Prop :=
  IsDiophantine K {x : Fin 1 → K | ∃ z : ℤ, x 0 = (z : K)}

/-- Code of a monomial `c · α^{e₀} · x₀^{e₁} · x₁^{e₂} ⋯` : the pair `(c, [e₀, e₁, e₂, …])`. -/
abbrev MonoCode := ℤ × List ℕ
/-- Code of a polynomial: the list of its monomial codes (summed). -/
abbrev PolyCode := List MonoCode
/-- Code of a finite system of polynomial equations. -/
abbrev SysCode := List PolyCode

variable {K}

/-- `∏_{j} x_{i+j}^{e_j}`. -/
def evalExps (x : ℕ → K) : ℕ → List ℕ → K
  | _, [] => 1
  | i, e :: es => x i ^ e * evalExps x (i + 1) es

/-- Value of a monomial code at `α` and `x`. -/
def evalMono (α : K) (x : ℕ → K) : MonoCode → K
  | (c, []) => (c : K)
  | (c, e₀ :: es) => (c : K) * α ^ e₀ * evalExps x 0 es

/-- Value of a polynomial code. -/
def evalPoly (α : K) (x : ℕ → K) (p : PolyCode) : K := (p.map (evalMono α x)).sum

variable (K)

/-- The system coded by `s` has a solution in `K` (variables `x₀, x₁, …`, finitely many used). -/
def Solvable (α : K) (s : SysCode) : Prop := ∃ x : ℕ → K, ∀ p ∈ s, evalPoly α x p = 0

/-- **H10 over `K` is decidable.**

Encoding. Fix a primitive integral element `α` (`K = ℚ(α)`, `α ∈ 𝓞 K`). An instance is a finite
system of polynomial equations in variables `x₀, x₁, …` with coefficients in `ℤ[α]`. Every such
polynomial is a `ℤ`-linear combination of monomials `α^{e₀} x₀^{e₁} x₁^{e₂} ⋯`, so it is coded by a
list of pairs `(c, [e₀, e₁, …]) : ℤ × List ℕ` (`MonoCode`); the coefficient of a monomial in the
`x`'s is then the element `∑ c α^{e₀}` of `ℤ[α]`, i.e. its coordinate vector in the basis
`1, α, α², …` up to reduction by the minimal polynomial (duplicate representations are allowed,
exactly as in 2612.08971 §4.4). Codes are lists of integers and naturals, so they carry the
standard `Primcodable` structure and "decidable" means `ComputablePred`. Equations with
coefficients in `K = ℚ(α)` reduce to these by clearing one common integer denominator.

We take `∃ α`: H10 is decidable if it is decidable for *some* primitive integral `α`. The
negation, which is what we prove, therefore asserts undecidability for *every* such `α`
(the choice of `α` is in any case immaterial: different choices are related by a computable
translation of codes).

Non-triviality: `exists_primitive_integral` (the quantifier over `α` is inhabited),
`solvable_nil` / `not_solvable_one` (the solvability predicate is not constant), and
`solvable_sub_alpha` (the code really refers to `α`). -/
def H10Decidable [NumberField K] : Prop :=
  ∃ α : K, IsIntegral ℤ α ∧ IntermediateField.adjoin ℚ {α} = ⊤ ∧ ComputablePred (Solvable K α)

end Dioph

/-! ## Definitions 1.2, 1.3 of arXiv 2612.08971 -/

section Marks

variable (K : Type) [Field K] [NumberField K]

/-- The normalized discrete valuation `v : K → ℤ` at a finite place (value group `ℤ`, `v(π) = 1`
for a uniformizer; junk value `0` at `x = 0`). Defined from Mathlib's `ℤᵐ⁰`-valued
`HeightOneSpectrum.valuation` (the one Alpöge's `logarithmicRadical` uses), whose value at a
uniformizer is `exp (-1)`. -/
noncomputable def ord (v : HeightOneSpectrum (𝓞 K)) (x : K) : ℤ :=
  - WithZero.log (v.valuation K x)

/-- Data of §1.2 of 2612.08971: a finite set `Θ ⊂ K` of marks containing `0`, and a finite set
`S₀` of finite places outside which the marks are integral and have distinct reductions. -/
structure Marks where
  Θ : Finset K
  S₀ : Finset (HeightOneSpectrum (𝓞 K))
  zero_mem : (0 : K) ∈ Θ
  integral : ∀ v, v ∉ S₀ → ∀ θ ∈ Θ, 0 ≤ ord K v θ
  distinct : ∀ v, v ∉ S₀ → ∀ θ ∈ Θ, ∀ θ' ∈ Θ, θ ≠ θ' → ord K v (θ - θ') = 0

variable {K}

/-- **Definition 1.2** (contact primes). For `T ∈ K \ Θ`, a finite place `v ∉ S₀` with
`v(T - θ)` positive and odd for some `θ ∈ Θ`. -/
def IsContactPrime (M : Marks K) (T : K) (v : HeightOneSpectrum (𝓞 K)) : Prop :=
  v ∉ M.S₀ ∧ ∃ θ ∈ M.Θ, 0 < ord K v (T - θ) ∧ Odd (ord K v (T - θ))

/-- **Definition 1.2**: `D_Θ(T) = ∏_{v contact prime of T} N v` (absolute norm). For `T ∉ Θ`
there are finitely many contact primes; `finprod` is used as the product. -/
noncomputable def contactNorm (M : Marks K) (T : K) : ℕ :=
  ∏ᶠ (v : HeightOneSpectrum (𝓞 K)) (_ : IsContactPrime M T v), Ideal.absNorm v.asIdeal

variable (K)

/-- Prescribed pole data: `S_p ⊆ S₀` and positive integers `b_v` for `v ∈ S_p`. -/
structure PoleBounds (M : Marks K) where
  Sp : Finset (HeightOneSpectrum (𝓞 K))
  Sp_sub : Sp ⊆ M.S₀
  b : HeightOneSpectrum (𝓞 K) → ℕ
  b_pos : ∀ v ∈ Sp, 0 < b v

/-- `v` splits completely in `H/K`: every prime of `𝓞 H` above `v` has ramification index `1`
and inertia degree `1`. -/
def SplitsCompletelyIn (H : Type) [Field H] [Algebra K H] (v : HeightOneSpectrum (𝓞 K)) : Prop :=
  ∀ P : Ideal (𝓞 H), P.IsPrime → P.LiesOver v.asIdeal →
    P.ramificationIdx (𝓞 K) = 1 ∧ P.inertiaDeg (𝓞 K) = 1

variable {K}

/-- **Definition 1.3** (admissible parameters). `T ∈ K \ Θ` with
(1) `τ(T) > 0` for every real embedding `τ`;
(2) `v(T) ≤ -b_v` for `v ∈ S_p`;
(3) every contact prime of `T` splits completely in `H/K`. -/
def Admissible (H : Type) [Field H] [Algebra K H] (M : Marks K) (B : PoleBounds K M) (T : K) :
    Prop :=
  T ∉ M.Θ ∧ (∀ τ : K →+* ℝ, 0 < τ T) ∧ (∀ v ∈ B.Sp, ord K v T ≤ -(B.b v : ℤ)) ∧
    ∀ v, IsContactPrime M T v → SplitsCompletelyIn K H v

/-- The absolute logarithmic Weil height `h`, exactly Alpöge's `absoluteLogHeight`
(`Height.logHeight₁ x / [K : ℚ]`). -/
noncomputable abbrev h (x : K) : ℝ := AbcInequalityFields.AbcStatement.absoluteLogHeight x

/-- **(1.1)**: `h(T) ≤ C · D_Θ(T)^κ` for every admissible `T`. -/
def HeightHypothesis (H : Type) [Field H] [Algebra K H] (M : Marks K) (B : PoleBounds K M)
    (C κ : ℝ) : Prop :=
  ∀ T : K, Admissible H M B T → h T ≤ C * (contactNorm M T : ℝ) ^ κ

end Marks

/-! ## Interfaces proved by lanes L2–L4 -/

/-- **Theorem B** of arXiv 2612.08971 (l.237): for any number field `K`, any data
`Θ, H, S₀, S_p, b` and any `C, κ > 0` with (1.1) for all admissible `T`, `ℤ` is Diophantine
in `K`. (Lanes L3 + L4.) -/
def TheoremB : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
    [FiniteDimensional K H] [IsGalois K H] (M : Marks K) (B : PoleBounds K M) (C κ : ℝ),
    0 < C → 0 < κ → HeightHypothesis H M B C κ → IntegersDiophantine K

/-- **Lemma 5.1** of arXiv 2612.08971 (l.1652), in Alpöge's form of abc: if `Θ` consists of
`m ≥ 5` distinct rational marks including zero (with any admissible `S₀`), then
`h(T) ≪ 1 + log D_Θ(T)` for all `T ∈ K \ Θ`. -/
def Lemma51 : Prop :=
  AbcInequalityFields.Statement →
    ∀ (K : Type) [Field K] [NumberField K] (M : Marks K),
      (∀ θ ∈ M.Θ, ∃ q : ℚ, θ = algebraMap ℚ K q) → 5 ≤ M.Θ.card →
        ∃ C : ℝ, ∀ T : K, T ∉ M.Θ → h T ≤ C * (1 + Real.log (contactNorm M T : ℝ))

/-- **DPRM transfer**: if `ℤ` is Diophantine in `K`, then H10 over `K` is undecidable
(DPRM: H10(ℤ) undecidable; plus 2612.08971 §4.4 encoding). -/
def DPRMTransfer : Prop :=
  ∀ (K : Type) [Field K] [NumberField K], IntegersDiophantine K → ¬ H10Decidable K

/-! ## Basic non-triviality facts about the encoding -/

section Sanity

variable {K : Type} [Field K]

theorem solvable_nil (α : K) : Solvable K α [] := ⟨fun _ => 0, by simp⟩

/-- The one-equation system `1 = 0` has no solution. -/
theorem not_solvable_one (α : K) : ¬ Solvable K α [[(1, [])]] := by
  rintro ⟨x, hx⟩
  have := hx [(1, [])] (by simp)
  simp [evalPoly, evalMono] at this

/-- The system `x₀ - α = 0` is solvable (with `x₀ = α`): codes do refer to `α`. -/
theorem solvable_sub_alpha (α : K) : Solvable K α [[(1, [0, 1]), (-1, [1])]] := by
  refine ⟨fun _ => α, ?_⟩
  intro p hp
  simp only [List.mem_singleton] at hp
  subst hp
  simp [evalPoly, evalMono, evalExps]

/-- `∅` and `Kⁿ` are Diophantine, so `IsDiophantine` is a non-constant predicate whenever the
two differ. -/
theorem isDiophantine_univ (n : ℕ) : IsDiophantine K (Set.univ : Set (Fin n → K)) :=
  ⟨0, 0, Fin.elim0, by ext x; simp⟩

theorem isDiophantine_empty (n : ℕ) : IsDiophantine K (∅ : Set (Fin n → K)) :=
  ⟨0, 1, fun _ => 1, by ext x; simp⟩

/-- A primitive integral element exists in every number field, so the `∃ α` in `H10Decidable`
is not vacuous. -/
theorem exists_primitive_integral (K : Type) [Field K] [NumberField K] :
    ∃ α : K, IsIntegral ℤ α ∧ IntermediateField.adjoin ℚ {α} = ⊤ := by
  obtain ⟨α, hα⟩ := Field.exists_primitive_element ℚ K
  have hα' : IsAlgebraic ℤ α := (IsFractionRing.isAlgebraic_iff ℤ ℚ K).mpr (.of_finite ℚ α)
  obtain ⟨y, hy0, hy⟩ := hα'.exists_integral_multiple
  refine ⟨y • α, hy, ?_⟩
  rw [eq_top_iff, ← hα, IntermediateField.adjoin_simple_le_iff]
  have hmem : y • α ∈ IntermediateField.adjoin ℚ {y • α} :=
    IntermediateField.mem_adjoin_simple_self ℚ _
  have key := (IntermediateField.adjoin ℚ {y • α}).smul_mem hmem (x := ((y : ℚ)⁻¹ : ℚ))
  have hy0' : (y : K) ≠ 0 := by exact_mod_cast hy0
  have e : ((y : ℚ)⁻¹ : ℚ) • (y • α) = α := by
    rw [Algebra.smul_def, zsmul_eq_mul, map_inv₀, map_intCast, ← mul_assoc,
      inv_mul_cancel₀ hy0', one_mul]
  rwa [e] at key

end Sanity

end H10NumberFields
