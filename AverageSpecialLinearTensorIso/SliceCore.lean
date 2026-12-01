import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Group.Commute.Basic

namespace AverageSpecialLinearSlices

/-- Fixing one invertible slice turns strict equivalence into simultaneous conjugacy. -/
theorem normalize_iff {M : Type*} [Monoid M] (A B P Q : Mˣ)
    (a b : M) (h : (B : M) = (P : M) * (A : M) * (Q : M)) :
    b = (P : M) * a * (Q : M) ↔
      b * (↑B⁻¹ : M) = (P : M) * (a * (↑A⁻¹ : M)) * (↑P⁻¹ : M) := by
  have hi : (↑B⁻¹ : M) = (↑Q⁻¹ : M) * (↑A⁻¹ : M) * (↑P⁻¹ : M) := by
    have hu : B = P * A * Q := Units.ext h
    rw [hu, mul_inv_rev, mul_inv_rev]
    simp only [Units.val_mul, mul_assoc]
  constructor
  · intro hab
    rw [hab, hi]
    simp [mul_assoc, ← mul_assoc (Q : M)]
  · intro hab
    have hback := congrArg (fun x : M => x * (B : M)) hab
    change b * (↑B⁻¹ : M) * (B : M) =
      (P : M) * (a * (↑A⁻¹ : M)) * (↑P⁻¹ : M) * (B : M) at hback
    conv at hback => rhs; rw [h]
    simpa [mul_assoc, ← mul_assoc (↑P⁻¹ : M), ← mul_assoc (↑A⁻¹ : M)] using hback

/-- Given one invertible intertwiner, all intertwiners form a translate of the commutant. -/
theorem intertwiner_iff {M I : Type*} [Monoid M] (a b : I → M)
    (P : Mˣ) (h : ∀ i, b i * (P : M) = (P : M) * a i) (X : M) :
    (∀ i, b i * X = X * a i) ↔
      (∀ i, a i * ((↑P⁻¹ : M) * X) = ((↑P⁻¹ : M) * X) * a i) := by
  have hg (i : I) : a i * (↑P⁻¹ : M) = (↑P⁻¹ : M) * b i := by
    have hh := congrArg (fun x : M => (↑P⁻¹ : M) * (x * (↑P⁻¹ : M))) (h i)
    change (↑P⁻¹ : M) * (b i * (P : M) * (↑P⁻¹ : M)) =
      (↑P⁻¹ : M) * ((P : M) * a i * (↑P⁻¹ : M)) at hh
    simpa [mul_assoc, ← mul_assoc (↑P⁻¹ : M), ← mul_assoc (b i)] using hh.symm
  constructor
  · intro hx i
    rw [← mul_assoc, hg i, mul_assoc, hx i, mul_assoc]
  · intro hx i
    have hh := congrArg (fun x : M => (P : M) * x) (hx i)
    change (P : M) * (a i * ((↑P⁻¹ : M) * X)) =
      (P : M) * (((↑P⁻¹ : M) * X) * a i) at hh
    rw [← mul_assoc (a i), hg i] at hh
    simpa [← mul_assoc] using hh

/-- The determinant tests for reciprocal scalar rescaling of the two large modes. -/
theorem reciprocal_rescale_iff {G : Type*} [CommGroup G] (a b : G) (n : ℕ) :
    (∃ s : G, s ^ n * a = 1 ∧ (s ^ n)⁻¹ * b = 1) ↔
      a * b = 1 ∧ ∃ t : G, t ^ n = a := by
  constructor
  · rintro ⟨s, ha, hb⟩
    have ea : a = (s ^ n)⁻¹ := by
      calc
        a = (s ^ n)⁻¹ * (s ^ n * a) := by simp
        _ = (s ^ n)⁻¹ := by rw [ha, mul_one]
    have eb : b = s ^ n := by
      calc
        b = s ^ n * ((s ^ n)⁻¹ * b) := by simp
        _ = s ^ n := by rw [hb, mul_one]
    refine ⟨by rw [ea, eb, inv_mul_cancel], s⁻¹, ?_⟩
    rw [inv_pow, ea]
  · rintro ⟨hab, t, rfl⟩
    refine ⟨t⁻¹, by rw [inv_pow, inv_mul_cancel], ?_⟩
    simpa [inv_pow] using hab

end AverageSpecialLinearSlices
