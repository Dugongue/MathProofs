import FourRuleInput
import CoreGuard
import TilePackedAssemble

namespace EightBridge

open EightGeometry
open CoreTileLean (Context fixedLit TrueLit labeling Geometry ConflictGroup allGroups RouteHypotheses
  four_sound no_retained_route)

theorem replay_geometry {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    {ctx : Context}
    (pins : ∀ p, fixedLit ctx p = true → TrueLit (labeling (chosenLabel G 0) (holeLabel G 0)) p) :
    Geometry (chosenLabel G 0) (holeLabel G 0) ctx := by
  have outer := label_outer (G := G) (root := 0)
  have independent := label_independent h.original.square h.original.active
  refine ⟨pins,?_,outer,independent,?_,?_⟩
  · intro x cp
    cases e : holeLabel G 0 x
    · rfl
    · exact ((holeLabel_true.mp e).1 (chosenLabel_true.mp cp)).elim
  · apply noShift_of_core h.original.square h.original.active h.core
      (fun _ w => (chosenLabel_true.mp w).1)
    intro i j ne
    obtain ⟨d,p,no⟩ := bad_iff.mp (h.allPorts i j ne)
    exact ⟨twoApart_iff_dist_two.mpr d,p,no⟩
  · exact four_sound outer independent (proper_four_of_proper h.original.proper)

theorem retained_route_contradiction {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    {g : ConflictGroup} (inCorpus : g ∈ allGroups) {p : Array (BitVec 8)} (member : p ∈ g.routes)
    (pins : ∀ q, fixedLit g.ctx q = true → TrueLit (labeling (chosenLabel G 0) (holeLabel G 0)) q)
    (route : RouteHypotheses (chosenLabel G 0) p) : False := by
  exact no_retained_route inCorpus member (replay_geometry h pins) route

end EightBridge
