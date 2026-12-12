import Mathlib.Algebra.Star.Basic
import Mathlib.Tactic.NoncommRing

namespace TensorTransport

/-- A congruence preserving a quadratic refinement modulo the first ideal
lifts to an isometry. The filtration can be the powers J^(2^i).
The map tracks the residue of the initial choice. -/
theorem liftQuadratic {R S : Type*} [Ring R] [StarRing R] [Ring S]
    (double : ∀ x : R, x + x = 0)
    (π : R →+* S) (F : ℕ → Set R)
    (addF : ∀ i, ∀ a ∈ F i, ∀ b ∈ F i, a + b ∈ F i)
    (starF : ∀ i, ∀ a ∈ F i, star a ∈ F i)
    (leftF : ∀ i, ∀ a ∈ F i, ∀ r : R, r * a ∈ F i)
    (deepen : ∀ i, ∀ a ∈ F i, ∀ b ∈ F i, a * b ∈ F (i+1))
    (kill : ∀ i, ∀ a ∈ F i, π a = 0)
    (n : ℕ) (last : ∀ a ∈ F n, a = 0)
    (w y c a : R) (hw : w + star w = 1)
    (ha : a ∈ F 0) (hy : star y * w * y = w + (c + star c) + a) :
    ∃ z : R, π z = π y ∧ star z * z = 1 ∧
      ∃ d : R, star z * w * z = w + (d + star d) := by
  have step : ∀ i : ℕ, ∃ z d b : R, π z = π y ∧ b ∈ F i ∧
      star z * w * z = w + (d + star d) + b := by
    intro i
    induction i with
    | zero => exact ⟨y, c, a, rfl, ha, hy⟩
    | succ i ih =>
      obtain ⟨z, d, b, hz, hb, he⟩ := ih
      refine ⟨z * (1 + b), star (1 + b) * d * (1 + b) + star b * w,
        star b * (w * b) + star b * b + b * b + star b * (b * b), ?_, ?_, ?_⟩
      · simp [kill i b hb, hz]
      · have hs := starF i b hb
        have hbb : b * b ∈ F (i+1) := deepen i b hb b hb
        exact addF _ _ (addF _ _ (addF _ _
          (deepen i _ hs _ (leftF i b hb w)) _ (deepen i _ hs _ hb))
          _ hbb) _ (leftF _ _ hbb _)
      · have h : b + w * b = star w * b := by
          calc
            _ = (w + star w) * b + w * b := by rw [hw, one_mul]
            _ = star w * b + (w * b + w * b) := by noncomm_ring
            _ = _ := by rw [double, add_zero]
        rw [star_mul, mul_assoc (star (1+b)) (star z),
          ← mul_assoc _ z (1+b), mul_assoc (star (1+b)) _ z, he]
        simp only [star_add, star_mul, star_star, star_one]
        have hh : star w * b = b + w * b := h.symm
        rw [hh]
        noncomm_ring
  obtain ⟨z, d, b, hz, hb, he⟩ := step n
  rw [last b hb, add_zero] at he
  refine ⟨z, hz, ?_, d, he⟩
  have hs := congrArg star he
  simp only [star_add, star_mul, star_star] at hs
  calc
    _ = star z * (w + star w) * z := by rw [hw, mul_one]
    _ = star z * w * z + star z * (star w * z) := by noncomm_ring
    _ = w + star w + (d + d) + (star d + star d) := by
      rw [he, hs]
      abel
    _ = 1 := by rw [double, double, hw, add_zero, add_zero]

end TensorTransport
