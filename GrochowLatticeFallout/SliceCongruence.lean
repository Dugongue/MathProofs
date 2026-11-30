import Mathlib.Algebra.Group.Basic

namespace GrochowLatticeFallout

/-- Under the first congruence equation, the second is an intertwining equation. -/
theorem labeledCongruence_iff {G : Type*} [Group G]
    (Uadj G₂ U G₁ J₂ J₁ : G) (h : Uadj * G₂ * U = G₁) :
    Uadj * G₂ * J₂ * U = G₁ * J₁ ↔ J₂ * U = U * J₁ := by
  rw [← h]
  constructor
  · intro hc
    apply mul_left_cancel (a := Uadj * G₂)
    simpa only [mul_assoc] using hc
  · intro hj
    simpa only [mul_assoc] using congrArg (fun x => Uadj * G₂ * x) hj

end GrochowLatticeFallout
