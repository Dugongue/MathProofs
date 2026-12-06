import CaseThreeFinal
import MinimumNine

namespace EightBridge

theorem minimum_nine_of_remaining_cases
    (independent : ∀ G k, CenterObstruction G k → IndependentOpposite G → False)
    (first : ∀ G k, CenterObstruction G k → ¬ G 49 → ¬ G 113 → False)
    (last : ∀ G k, CenterObstruction G k → ¬ G 112 → ¬ G 113 → False) :
    MinimumAboveSeven := by
  classical
  apply minimum_nine_iff_eight_excluded.mpr
  intro eight
  obtain ⟨G,k,h⟩ := shortest_center_input eight
  by_cases alone : IndependentOpposite G
  · exact independent G k h alone
  · obtain ⟨K,kind,bad,kindRule,a,b⟩ := hard_opposite_of_nonindependent h alone
    rcases kindRule with rfl | rfl | rfl
    · exact first K k bad a b
    · exact case_three_opposite_excluded bad a b
    · exact last K k bad a b

end EightBridge
