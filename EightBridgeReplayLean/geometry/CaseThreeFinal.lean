import CaseThreeReplay
import HighLift

namespace EightBridge

open EightGeometry

theorem case_three_opposite_excluded {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    (no113 : ¬ G 113) (no241 : ¬ G 241) : False := by
  have far := radius_avoid h.original.square h.original.active no113 no241
    (⟨7,by decide⟩ : EightGeometry.Unit 113 241)
  have tower := tower_facts h.original.square h.original.active h.core (fun x q => far x (Or.inl q))
  obtain ⟨e,f,lift⟩ := center_lifted h tower (good_upper_facet h)
  obtain ⟨K,normalized,a,b,newLift⟩ := case_three_lift_normalized h no113 no241 lift
  exact case_three_profile_excluded normalized a b newLift

end EightBridge
