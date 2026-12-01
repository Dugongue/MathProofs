import Mathlib.Data.Nat.ModEq

namespace QuiverExtensionAudit

theorem quotientResidue (x d n : ℕ) :
    (x % (d * n)) / d = (x / d) % n := by
  simpa only [Nat.mul_comm d n] using Nat.mod_mul_left_div_self x d n

end QuiverExtensionAudit

#print axioms QuiverExtensionAudit.quotientResidue
