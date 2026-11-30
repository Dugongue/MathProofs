import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.RingTheory.Norm.Basic
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.Ring

/-! Algebraic certificates for the affine global-field smoothing construction. -/

open scoped BigOperators

namespace ExactSmoothingFibers

section GeneralRing

variable {R : Type*} [CommRing R]

def fiberValue (d : ℕ) (b : ℕ → R) (y : R) : R :=
  y ^ d + ∑ i ∈ Finset.range d, b i * y ^ i

def clearedValue (d : ℕ) (b : ℕ → R) (δ z : R) : R :=
  (δ * z + 1) ^ d +
    ∑ i ∈ Finset.range d, b i * δ ^ (d - i) * (δ * z + 1) ^ i

/-- The cleared equation is a unit over the deleted fiber. -/
theorem clearedValue_zero (d : ℕ) (b : ℕ → R) (z : R) :
    clearedValue d b 0 z = 1 := by
  unfold clearedValue
  rw [Finset.sum_eq_zero]
  · simp
  · intro i hi
    have h : d - i ≠ 0 := Nat.ne_of_gt (Nat.sub_pos_of_lt (Finset.mem_range.mp hi))
    simp [zero_pow h]

/-- Translating by the inverse clears the denominator without a degree assumption. -/
theorem clearedValue_factor (d : ℕ) (b : ℕ → R) (δ inv z : R)
    (hinv : δ * inv = 1) :
    clearedValue d b δ z = δ ^ d * fiberValue d b (z + inv) := by
  have hshift : δ * z + 1 = δ * (z + inv) := by rw [mul_add, hinv]
  unfold clearedValue fiberValue
  rw [hshift, mul_pow, mul_add (δ ^ d), Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro i hi
  have hpow : δ ^ (d - i) * δ ^ i = δ ^ d := by
    rw [← pow_add, Nat.sub_add_cancel (Nat.le_of_lt (Finset.mem_range.mp hi))]
  rw [mul_pow, ← hpow]
  ring

end GeneralRing

section Field

variable {K : Type*} [Field K]

/-- The explicit inverse map identifies the two root sets over any field. -/
theorem clearedValue_eq_zero_iff (d : ℕ) (b : ℕ → K) (δ z : K) :
    clearedValue d b δ z = 0 ↔ δ ≠ 0 ∧ fiberValue d b (z + δ⁻¹) = 0 := by
  by_cases hδ : δ = 0
  · subst δ
    simp [clearedValue_zero]
  · rw [clearedValue_factor d b δ δ⁻¹ z (mul_inv_cancel₀ hδ)]
    simp [hδ]

open Polynomial

noncomputable def fiberPolynomial (d : ℕ) (b : ℕ → K) : Polynomial K :=
  fiberValue d (fun i => C (b i)) X

noncomputable def clearedPolynomial (d : ℕ) (b : ℕ → K) (δ : K) : Polynomial K :=
  clearedValue d (fun i => C (b i)) (C δ) X

theorem clearedPolynomial_eval (d : ℕ) (b : ℕ → K) (δ z : K) :
    (clearedPolynomial d b δ).eval z = clearedValue d b δ z := by
  simp [clearedPolynomial, clearedValue, eval_finsetSum]

theorem fiberPolynomial_eval (d : ℕ) (b : ℕ → K) (y : K) :
    (fiberPolynomial d b).eval y = fiberValue d b y := by
  simp [fiberPolynomial, fiberValue, eval_finsetSum]

theorem clearedPolynomial_eq_comp (d : ℕ) (b : ℕ → K) {δ : K} (hδ : δ ≠ 0) :
    clearedPolynomial d b δ =
      C (δ ^ d) * (fiberPolynomial d b).comp (X + C δ⁻¹) := by
  have h : (C δ : Polynomial K) * C δ⁻¹ = 1 := by
    rw [← C_mul, mul_inv_cancel₀ hδ, C_1]
  rw [clearedPolynomial, clearedValue_factor d _ _ _ _ h]
  simp [fiberPolynomial, fiberValue, add_comp, sum_comp]

/-- The translated root is simple whenever the original root is simple. -/
theorem clearedPolynomial_derivative_eval (d : ℕ) (b : ℕ → K)
    {δ : K} (hδ : δ ≠ 0) (z : K) :
    (clearedPolynomial d b δ).derivative.eval z =
      δ ^ d * (fiberPolynomial d b).derivative.eval (z + δ⁻¹) := by
  rw [clearedPolynomial_eq_comp d b hδ, derivative_mul, derivative_C, zero_mul,
    zero_add, derivative_comp, derivative_add, derivative_X, derivative_C,
    add_zero, one_mul, eval_mul, eval_C, eval_comp, eval_add, eval_X, eval_C]

theorem clearedPolynomial_simple_root_iff (d : ℕ) (b : ℕ → K) (δ z : K) :
    ((clearedPolynomial d b δ).eval z = 0 ∧
      (clearedPolynomial d b δ).derivative.eval z ≠ 0) ↔
    δ ≠ 0 ∧ (fiberPolynomial d b).eval (z + δ⁻¹) = 0 ∧
      (fiberPolynomial d b).derivative.eval (z + δ⁻¹) ≠ 0 := by
  rw [clearedPolynomial_eval, clearedValue_eq_zero_iff, fiberPolynomial_eval]
  constructor
  · rintro ⟨⟨hδ, hroot⟩, hderiv⟩
    refine ⟨hδ, hroot, ?_⟩
    simpa [clearedPolynomial_derivative_eval d b hδ z, pow_ne_zero d hδ] using hderiv
  · rintro ⟨hδ, hroot, hderiv⟩
    refine ⟨⟨hδ, hroot⟩, ?_⟩
    simpa [clearedPolynomial_derivative_eval d b hδ z, pow_ne_zero d hδ] using hderiv

/-- The rational-points step for the whole pullback, with an explicit inverse to projection. -/
theorem pullback_unique_witness {X : Type*} (f : X → K) (d : ℕ)
    (b : K → ℕ → K) (δ : K → K) (y₀ : K)
    (curve : ∀ t y, (δ t ≠ 0 ∧ fiberValue d (b t) y = 0) ↔ t = 0 ∧ y = y₀)
    (x : X) (z : K) :
    clearedValue d (b (f x)) (δ (f x)) z = 0 ↔
      f x = 0 ∧ z = y₀ - (δ 0)⁻¹ := by
  rw [clearedValue_eq_zero_iff, curve]
  constructor
  · rintro ⟨hx, hz⟩
    rw [hx] at hz
    exact ⟨hx, eq_sub_of_add_eq hz⟩
  · rintro ⟨hx, hz⟩
    rw [hx, hz, sub_add_cancel]
    exact ⟨rfl, rfl⟩

/-- A field norm compresses an arbitrary finite system without losing or adding roots. -/
theorem norm_compression_zero_iff {L I : Type*} [Field L] [Algebra K L]
    [Fintype I] (basis : Module.Basis I K L) (values : I → K) :
    Algebra.norm K (∑ i, values i • basis i) = 0 ↔ ∀ i, values i = 0 := by
  rw [Algebra.norm_eq_zero_iff_of_basis basis, ← basis.equivFun_symm_apply]
  constructor
  · intro h i
    have he : values = 0 := basis.equivFun.symm.injective (by simpa using h)
    exact congrFun he i
  · intro h
    have he : values = 0 := funext h
    simp [he]

/-- The displayed positive-characteristic cover has unit derivative in its monic variable. -/
theorem artinSchreier_derivative (p : ℕ) [CharP K p] (a : K) :
    ((X : Polynomial K) ^ p - X - C a).derivative = -1 := by
  simp [derivative_X_pow]

end Field

def localSelector (w : ℚ) : ℚ :=
  (w ^ 2 - 13) * (w ^ 2 - 17) * (w ^ 2 - 221)

theorem localSelector_no_rat_root (w : ℚ) : localSelector w ≠ 0 := by
  intro h
  rcases mul_eq_zero.mp h with hp | hp
  · rcases mul_eq_zero.mp hp with h₁₃ | h₁₇
    · exact (by norm_num : ¬ IsSquare (13 : ℚ)) ⟨w, by simpa [pow_two] using (sub_eq_zero.mp h₁₃).symm⟩
    · exact (by norm_num : ¬ IsSquare (17 : ℚ)) ⟨w, by simpa [pow_two] using (sub_eq_zero.mp h₁₇).symm⟩
  · exact (by norm_num : ¬ IsSquare (221 : ℚ)) ⟨w, by simpa [pow_two] using (sub_eq_zero.mp hp).symm⟩

/-- The local-witness branch cannot introduce spurious rational solutions. -/
theorem rationalSelector_forces_zero (e w : ℚ)
    (hSel : e * localSelector w = 0) (hPin : (1 - e) * w = 0) :
    e = 0 ∧ w = 0 := by
  have he : e = 0 := (mul_eq_zero.mp hSel).resolve_right (localSelector_no_rat_root w)
  exact ⟨he, by simpa [he] using hPin⟩

end ExactSmoothingFibers

#print axioms ExactSmoothingFibers.clearedValue_zero
#print axioms ExactSmoothingFibers.clearedValue_factor
#print axioms ExactSmoothingFibers.clearedValue_eq_zero_iff
#print axioms ExactSmoothingFibers.clearedPolynomial_simple_root_iff
#print axioms ExactSmoothingFibers.pullback_unique_witness
#print axioms ExactSmoothingFibers.norm_compression_zero_iff
#print axioms ExactSmoothingFibers.artinSchreier_derivative
#print axioms ExactSmoothingFibers.rationalSelector_forces_zero
