import CoreInput

open scoped symmDiff
open Relation

namespace EightBridge

open CoverFaces EightGeometry

theorem twoApart_iff_dist_two {x y : BitVec 8} : TwoApart x y ↔ CubeModel.dist x y = 2 := by
  constructor
  · rintro ⟨i,j,ne,rfl⟩
    have eq : CubeModel.row x ∆ CubeModel.row (flip (flip x i) j) = {i,j} := by
      change CubeModel.row x ∆ CubeModel.row (CubeModel.flip (CubeModel.flip x i) j) = _
      rw [CubeModel.row_flip, CubeModel.row_flip, flip_flip_diff _ ne]
    simp [CubeModel.dist,eq,ne]
  · intro d
    obtain ⟨i,j,ne,eq⟩ := Finset.card_eq_two.mp d
    exact ⟨i,j,ne,two_flip_of_diff ne eq⟩

def ShortPair (G : BitVec 8 → Prop) (x y : BitVec 8) : Prop :=
  CubeModel.dist x y = 2 ∧ CubeModel.Short G x y

theorem bad_iff {G : BitVec 8 → Prop} {x y : BitVec 8} :
    Bad G (ShortPair G) x y ↔ CubeModel.dist x y = 2 ∧ Reach G x y ∧ ¬ CubeModel.Short G x y := by
  rw [Bad, twoApart_iff_dist_two, ShortPair]
  tauto

theorem shortest_bad_exists {G : BitVec 8 → Prop} {x y : BitVec 8} (p : PhaseObstruction G x y) :
    ∃ u v k, PhaseObstruction G u v ∧ Trail (Edge G) u v k ∧ GloballyMinimal G (ShortPair G) k := by
  classical
  let lengths := fun k => ∃ u v, Bad G (ShortPair G) u v ∧ Trail (Edge G) u v k
  have someLength : ∃ k, lengths k := by
    obtain ⟨k, q⟩ := Trail.exists_of_reach p.path
    exact ⟨k,x,y,bad_iff.mpr ⟨p.distTwo,p.path,p.notShort⟩,q⟩
  obtain ⟨u,v,bad,q⟩ := Nat.find_spec someLength
  obtain ⟨d,walk,no⟩ := bad_iff.mp bad
  exact ⟨u,v,Nat.find someLength,
    ⟨p.square,p.squareOpposite,p.proper,d,walk,no,all_active_of_minimal p.proper d walk no⟩,
    q, fun z w k b t => Nat.find_min' someLength ⟨z,w,b,t⟩⟩

theorem trail_push {G H : BitVec 8 → Prop} (e : CubeModel.Symmetry 8)
    (map : ∀ z, G z → H (e.vertex z)) {x y : BitVec 8} {k : Nat} (p : Trail (Edge G) x y k) :
    Trail (Edge H) (e.vertex x) (e.vertex y) k := by
  induction p with
  | refl => exact .refl
  | step _ edge ih =>
    obtain ⟨⟨i,rfl⟩,gu,gv⟩ := edge
    exact ih.step ⟨⟨e.axes i,e.flip_map _ _⟩,map _ gu,map _ gv⟩

theorem minimum_pullback {G : BitVec 8 → Prop} {k : Nat} (e : CubeModel.Symmetry 8)
    (p : GloballyMinimal G (ShortPair G) k) :
    GloballyMinimal (fun u => G (e.vertex u)) (ShortPair (fun u => G (e.vertex u))) k := by
  intro u v k' b t
  apply p (e.vertex u) (e.vertex v) k' _ (trail_push e (fun _ hu => hu) t)
  obtain ⟨d, path, no⟩ := bad_iff.mp b
  apply bad_iff.mpr
  refine ⟨(e.dist_map u v).trans d, e.reach_map (fun _ hu => hu) path, ?_⟩
  intro short
  exact no (by simpa [CubeModel.Symmetry.symm] using
    e.symm.short_map (H := fun u => G (e.vertex u)) (fun w hw => by
      simpa [CubeModel.Symmetry.symm] using hw) short)

theorem trail_has_ends {G : BitVec 8 → Prop} {x y : BitVec 8} {k : Nat}
    (p : Trail (Edge G) x y (k + 2)) : ∃ u v, Edge G x u ∧ Trail (Edge G) u v k ∧ Edge G v y := by
  have head {z : BitVec 8} {m : Nat} (q : Trail (Edge G) x z (m + 1)) :
      ∃ u, Edge G x u ∧ Trail (Edge G) u z m := by
    induction m generalizing z with
    | zero =>
      cases q with
      | step q e => cases q; exact ⟨z,e,.refl⟩
    | succ m ih =>
      cases q with
      | step q e =>
        obtain ⟨u, hx, rest⟩ := ih q
        exact ⟨u,hx,rest.step e⟩
  cases p with
  | @step v _ _ q e =>
    obtain ⟨u, f, r⟩ := head q
    exact ⟨u,v,f,r,e⟩

end EightBridge
