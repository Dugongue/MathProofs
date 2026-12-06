import AxisPrefix
import LiftedPinsInput
import TileEligible
import TileCap
import TileLocal4_Complete

namespace EightBridge

open EightGeometry
open CoreTileLean (distance outside RouteHypotheses)
open CoreTileLean.Enumeration (case4 case4DirectNoRoute Fits push)

theorem case_three_profile_excluded {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    (no113 : ¬ G 113) (no241 : ¬ G 241) (lift : LiftedCenter G n 4 5) : False := by
  have radius := radius_avoid h.original.square h.original.active no113 no241
    (⟨7,by decide⟩ : EightGeometry.Unit 113 241)
  have r113 (x : BitVec 8) (near : distance x 113 ≤ 2) := radius x (Or.inl near)
  have r241 (_ : case4.type = 3) (x : BitVec 8) (near : distance x 241 ≤ 2) := radius x (Or.inr near)
  have tower := tower_facts h.original.square h.original.active h.core r113
  have good := good_upper_facet h
  have fromOutside (x : BitVec 8) (out : outside case4 x = true) : ¬ Chosen G 0 x := by
    apply radius x
    simpa [outside,case4,CoreTileLean.edge] using out
  have notOutside (x : BitVec 8) (chosen : Chosen G 0 x) : outside case4 x = false := by
    cases eq : outside case4 x
    · rfl
    · exact (fromOutside x eq chosen).elim
  obtain ⟨r,P⟩ := tile_center_array h lift
  have cap := (tile_center_cap h tower good lift P r113).trans (by decide : 51 ≤ 52)
  have laws := path_laws_of_bounds h tower good lift P case4 (by decide) (by decide)
    notOutside r113 r241 cap
    (fun _ _ e f => fitted_prefix_bound h P.route (.of_reached e) f)
    (fun s x m e f => fitted_prefix_bound h P.route (.step (.of_reached e) x true) (by
      simpa [Fits,push,List.reverse_cons,List.append_assoc] using f))
    (fun s x m e f => fitted_prefix_bound h P.route (.step (.of_reached e) x false) (by
      simpa [Fits,push,List.append_assoc] using f))
  have fixed := fixed_of_lifted h tower lift 3 fromOutside r241
  have geom := replay_geometry h fixed.check
  have m : r.size - 1 = n := by rw [P.route.size]; omega
  have runs : RouteHypotheses (chosenLabel G 0) r := checked_route_hypotheses
    (fun _ p => (chosenLabel_true.mp p).1)
    (fun i u e => chosenLabel_true.mpr (P.route.selected i u e))
    P.route.edges P.route.first (by rw [m]; exact P.route.last) h.core h.allPorts (by rw [m]; exact h.minimum)
  exact case4DirectNoRoute laws geom (by simpa using runs)

end EightBridge
