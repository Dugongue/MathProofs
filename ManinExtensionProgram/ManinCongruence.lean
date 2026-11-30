import Mathlib.Data.Int.ModEq
import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Algebra.Group.Pi.Lemmas

namespace ManinCongruence

/-- Joint cocycle and boundary constraints reduce to one integer linear system. -/
theorem integral_congruence_system {I J : Type*} (m : ℤ)
    (check : (I → ℤ) →+ (J → ℤ)) (r : I → ℤ) (b : J → ℤ) :
    (∃ c : I → ℤ, check c = b ∧ ∀ i, r i ≡ c i [ZMOD m]) ↔
      ∃ w : I → ℤ, m • check w = b - check r := by
  constructor
  · rintro ⟨c, hc, hm⟩
    have hdiv (i : I) : m ∣ c i - r i := Int.modEq_iff_dvd.mp (hm i)
    choose w hw using hdiv
    have hcw : c = r + m • w := by
      funext i
      change c i = r i + m * w i
      exact add_comm (m * w i) (r i) ▸ (sub_eq_iff_eq_add.mp (hw i))
    refine ⟨w, ?_⟩
    rw [← hc, hcw, map_add, map_zsmul, add_comm (check r), add_sub_cancel_right]
  · rintro ⟨w, hw⟩
    refine ⟨r + m • w, ?_, ?_⟩
    · rw [map_add, map_zsmul, hw, add_sub_cancel]
    · intro i
      apply Int.modEq_iff_dvd.mpr
      change m ∣ r i + m * w i - r i
      rw [add_comm (r i), add_sub_cancel_right]
      exact dvd_mul_right m (w i)

/-- Composition kills the middle group when the quotient and subobject vanish under the
successive comparison maps. This is the coefficient induction in the finite descent proof. -/
theorem successive_comparisons_kill_middle
    {A B C : Type*} [AddGroup A] [AddGroup B] [AddGroup C]
    (i : A →+ B) (q : B →+ C) (u v : B →+ B) (vC : C →+ C)
    (exactAtB : ∀ b, q b = 0 → ∃ a, i a = b)
    (killSub : ∀ a, u (i a) = 0)
    (commQ : ∀ b, q (v b) = vC (q b))
    (killQuotient : ∀ c, vC c = 0) (b : B) : u (v b) = 0 := by
  have h : q (v b) = 0 := (commQ b).trans (killQuotient (q b))
  obtain ⟨a, ha⟩ := exactAtB (v b) h
  rw [← ha, killSub]

end ManinCongruence

#print axioms ManinCongruence.integral_congruence_system
#print axioms ManinCongruence.successive_comparisons_kill_middle
