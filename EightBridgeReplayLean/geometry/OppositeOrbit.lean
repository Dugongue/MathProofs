import DirectEdges
import OppositeOrbitData

open scoped symmDiff

namespace EightOrbit

open EightGeometry
open CoreTileLean (distance)

def representatives : Fin 8 → BitVec 8 × BitVec 8
  | 0 => (49,113)
  | 1 => (116,244)
  | 2 => (112,240)
  | 3 => (113,241)
  | 4 => (116,112)
  | 5 => (112,113)
  | 6 => (244,240)
  | _ => (240,241)

private def coreRows : List (BitVec 8) := [0,3,4,5,6,9,10,11,12,15]

private def Frame.axis (f : Frame) (i : Fin 8) : Fin 8 :=
  Fin.ofNat 8 (f.axisCode / 2^(3*i.val))

private def Frame.rowImage (f : Frame) (x : BitVec 8) : Finset (Fin 8) :=
  CubeModel.row f.shift ∆ (CubeModel.row x).image f.axis

private def Frame.targets (f : Frame) : BitVec 8 × BitVec 8 :=
  let p := representatives f.kind
  if f.reverse then p.swap else p

private def Frame.valid (f : Frame) (x y : BitVec 8) : Prop :=
  (∀ i j, f.axis i = f.axis j → i = j) ∧
  (∀ i, i.val < 4 ↔ (f.axis i).val < 4) ∧
  ((f.rowImage 4 = CubeModel.row 4 ∧ f.rowImage 11 = CubeModel.row 11) ∨
    (f.rowImage 4 = CubeModel.row 11 ∧ f.rowImage 11 = CubeModel.row 4)) ∧
  f.rowImage f.targets.1 = CubeModel.row x ∧ f.rowImage f.targets.2 = CubeModel.row y

local instance (f : Frame) (x y : BitVec 8) : Decidable (f.valid x y) := by
  unfold Frame.valid
  infer_instance

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem orbitTable : ∀ (x : Fin 256) (d : Fin 8),
    coreRows.all (fun z => (2 < distance ⟨x⟩ z) && (2 < distance (flip ⟨x⟩ d) z)) = true →
    (frameAt (8*x.val+d.val)).valid ⟨x⟩ (flip ⟨x⟩ d) := by decide +kernel

private theorem chosen_of_mem_core {G : BitVec 8 → Prop} (c : CoreLabel G) (x : BitVec 8)
    (mem : x ∈ coreRows) : Chosen G 0 x := by
  simp only [coreRows,List.mem_cons,List.mem_nil_iff,or_false] at mem
  rcases mem with h | h | h | h | h | h | h | h | h | h <;> subst x
  · exact c.left 2
  · exact c.right 3
  · exact c.p
  · exact c.left 0
  · exact c.left 1
  · exact c.right 1
  · exact c.right 0
  · exact c.q
  · exact c.left 3
  · exact c.right 2

theorem normalized_opposite_edge {G : BitVec 8 → Prop} {n : Nat}
    (obstruction : EightBridge.CenterObstruction G n) {x y : BitVec 8}
    (nx : ¬ G x) (ny : ¬ G y) (xy : EightGeometry.Unit x y) :
    ∃ (t : CubeModel.Symmetry 8) (kind : Fin 8),
      (∀ i, i.val < 4 ↔ (t.axes i).val < 4) ∧
      ((t.vertex 4 = 4 ∧ t.vertex 11 = 11) ∨ (t.vertex 4 = 11 ∧ t.vertex 11 = 4)) ∧
      ¬ G (t.vertex (representatives kind).1) ∧ ¬ G (t.vertex (representatives kind).2) := by
  obtain ⟨d,rfl⟩ := xy
  have far := radius_avoid obstruction.original.square obstruction.original.active nx ny
    (⟨d,rfl⟩ : EightGeometry.Unit x (flip x d))
  have admiss : coreRows.all (fun z => (2 < distance x z) &&
      (2 < distance (flip x d) z)) = true := by
    apply List.all_eq_true.mpr
    intro z mem
    have c := chosen_of_mem_core obstruction.core z mem
    have flipDistance (a b : BitVec 8) : distance a b = distance b a := by
      simp [distance,CoreTileLean.xor,BitVec.xor_comm]
    have a : 2 < distance x z := by
      by_contra! h
      exact far z (.inl (by rwa [flipDistance])) c
    have b : 2 < distance (flip x d) z := by
      by_contra! h
      exact far z (.inr (by rwa [flipDistance])) c
    simp [a,b]
  let f := frameAt (8*x.toNat+d.val)
  have ⟨injective,low,poles,first,second⟩ : f.valid x (flip x d) :=
    orbitTable x.toFin d admiss
  have surj : Function.Surjective f.axis :=
    ((Fintype.bijective_iff_injective_and_card f.axis).mpr ⟨injective,rfl⟩).2
  let p := Equiv.ofBijective f.axis ⟨injective,surj⟩
  let t := CubeModel.affine p (CubeModel.row f.shift)
  have equation (w : BitVec 8) : CubeModel.row (t.vertex w) = f.rowImage w := by
    rw [CubeModel.affine_row, Finset.map_eq_image]
    rfl
  have image_eq {v w : BitVec 8} (h : f.rowImage v = CubeModel.row w) : t.vertex v = w :=
    CubeModel.row_injective ((equation v).trans h)
  refine ⟨t,f.kind,low,?_,?_⟩
  · exact poles.imp (fun h => ⟨image_eq h.1,image_eq h.2⟩) (fun h => ⟨image_eq h.1,image_eq h.2⟩)
  · cases h : f.reverse
    · change f.rowImage (if f.reverse then (representatives f.kind).swap else representatives f.kind).1 = _ at first
      change f.rowImage (if f.reverse then (representatives f.kind).swap else representatives f.kind).2 = _ at second
      simp only [h,Bool.false_eq_true,if_false] at first second
      have left : t.vertex (representatives f.kind).1 = x := image_eq first
      have right : t.vertex (representatives f.kind).2 = flip x d := image_eq second
      exact ⟨fun g => nx (left ▸ g),fun g => ny (right ▸ g)⟩
    · change f.rowImage (if f.reverse then (representatives f.kind).swap else representatives f.kind).1 = _ at first
      change f.rowImage (if f.reverse then (representatives f.kind).swap else representatives f.kind).2 = _ at second
      simp only [h,if_true,Prod.swap] at first second
      have left : t.vertex (representatives f.kind).1 = flip x d := image_eq second
      have right : t.vertex (representatives f.kind).2 = x := image_eq first
      exact ⟨fun g => ny (left ▸ g),fun g => nx (right ▸ g)⟩

end EightOrbit
