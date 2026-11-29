import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Group.Hom.Basic

theorem orientation_character {V : Type*} [AddCommGroup V]
    (parity chi : V →+ ZMod 2)
    (h : ∀ v, parity v = 0 → chi v = 0) :
    chi = 0 ∨ chi = parity := by
  classical
  have bits : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
  by_cases hz : ∀ v, chi v = 0
  · exact Or.inl (AddMonoidHom.ext fun v => hz v)
  · obtain ⟨t, ht⟩ := Classical.not_forall.mp hz
    have hct := (bits (chi t)).resolve_left ht
    have hpt := (bits (parity t)).resolve_left (fun h0 => ht (h t h0))
    right
    apply AddMonoidHom.ext
    intro v
    rcases bits (parity v) with hv | hv
    · exact (h v hv).trans hv.symm
    · have hdiff := h (v - t) (by rw [map_sub, hv, hpt, sub_self])
      rw [map_sub, sub_eq_zero] at hdiff
      exact hdiff.trans (hct.trans hv.symm)
