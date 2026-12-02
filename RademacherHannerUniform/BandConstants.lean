import Lean

namespace RademacherUniform

-- The exact integer inequalities below clear the positive denominators
-- in the margins of the analytic proofs.

theorem khintchine_comparison : 2 * 707 ^ 2 < (1000 : Nat) ^ 2 := by decide

theorem smoothing_margin :
    1 * 8 * 125 * 81 + 3 * 1000 * 125 * 81 + 16 * 209 * 1000 * 8 <
      (707 : Nat) * 8 * 125 * 81 := by decide

theorem block_count_limit :
    4 * 125 ^ 2 + 16 ^ 2 < (246 : Nat) * 16 ^ 2 := by decide

theorem star_margin : (125 : Nat) ≤ 8 * 16 := by decide

theorem perturbation_margin : (3 : Nat) < 4 ∧ (1000 : Nat) < 4 ^ 5 := by decide

theorem diffuse_margin :
    150000 + 9 + 168000 < (400000 : Nat) := by decide

theorem near_equal_margins :
    (3 : Nat) * 4 ^ 2 < 7 ^ 2 ∧ (17 : Nat) < 20 ∧ (15 : Nat) < 16 := by decide

end RademacherUniform
