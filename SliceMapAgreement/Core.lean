import Mathlib.Algebra.Module.Torsion.Field
import Mathlib.Algebra.Module.Basic
import Mathlib.Algebra.Field.Basic

namespace SliceAgreement

theorem twoMarksFixScale {k V : Type*} [Field k] [AddCommGroup V] [Module k V]
    (u x y : V) (hu : u ≠ 0) (c : k) :
    (∃ t : k, t • u = c • u ∧ t • x = y) ↔ c • x = y := by
  constructor
  · rintro ⟨t, h, hx⟩
    have hz : (t - c) • u = 0 := by rw [sub_smul, h, sub_self]
    have heq : t = c := sub_eq_zero.mp ((smul_eq_zero.mp hz).resolve_right hu)
    simpa [heq] using hx
  · intro h
    exact ⟨c, rfl, h⟩

end SliceAgreement
