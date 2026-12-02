import Lean

namespace RademacherThreshold

theorem lower_comparison : (21 : Nat) ^ 13 < 13 ^ 13 * 2 ^ 9 := by decide

theorem upper_comparison : (125 : Nat) ^ 250 * 2 ^ 173 < 202 ^ 250 := by decide

theorem concentrated_endpoint : (5000 : Nat) < 5069 := by decide

end RademacherThreshold
