import TrailBounds
import ShortTrace

open scoped symmDiff
open Relation

namespace EightBridge

open CoverFaces EightGeometry

theorem no_proper_path {G : BitVec 8 → Prop} {x y a : BitVec 8} {s : Finset (Fin 8)}
    (h : PhaseObstruction G x y) (hs : s ≠ Finset.univ) :
    ¬ Reach (CubeModel.Slice G a s) x y := by
  intro p
  obtain ⟨t, ht, face, q⟩ := h.proper a s hs x y h.distTwo p
  exact h.notShort ⟨t, ht, face, ReflTransGen.mono (fun _ _ e => ⟨e.1,
    ⟨e.2.1.1.1,e.2.1.2⟩, ⟨e.2.2.1.1,e.2.2.2⟩⟩) _ _ q⟩

theorem disjoint_exit_axes {G : BitVec 8 → Prop} (p : PhaseObstruction G 0 3)
    (gx : G 0) (gy : G 3) {i j : Fin 8} (gi : G (flip 0 i)) (gj : G (flip 3 j)) :
    i ≠ 0 ∧ i ≠ 1 ∧ j ≠ 0 ∧ j ≠ 1 ∧ i ≠ j := by
  have diag : CubeModel.row (0 : BitVec 8) ∆ CubeModel.row (3 : BitVec 8) = {0,1} := by decide
  have ne01 : (0 : Fin 8) ≠ 1 := by decide
  have noShape : ¬ ShortShape G 0 3 0 1 := fun sh =>
    p.notShort (short_of_tooShort p.distTwo (tooShort_of_shape ne01 diag gx gy sh))
  have no0 : ¬ G (flip 0 0) := fun hc => noShape (Or.inl hc)
  have no1 : ¬ G (flip 0 1) := fun hc => noShape (Or.inr (Or.inl hc))
  have i0 : i ≠ 0 := fun hi => no0 (hi ▸ gi)
  have i1 : i ≠ 1 := fun hi => no1 (hi ▸ gi)
  refine ⟨i0,i1,?_,?_,?_⟩
  · rintro rfl
    have flipEq : flip 3 0 = flip 0 1 := by decide
    exact no1 (flipEq ▸ gj)
  · rintro rfl
    have flipEq : flip 3 1 = flip 0 0 := by decide
    exact no0 (flipEq ▸ gj)
  · rintro rfl
    have hole : Hole G 0 (flip 0 0) := ⟨fun c => no0 c.1, 0, ⟨gx,.refl⟩, ⟨0,rfl⟩⟩
    have lift := hole_is_isolated p.square p.active hole i
    rw [flip_comm] at lift
    exact noShape (Or.inr (Or.inr ⟨i,i0,i1,gi,gj,Or.inl lift⟩))

theorem core_of_normalized_exits {G : BitVec 8 → Prop} (p : PhaseObstruction G 0 3)
    (g0 : G 0) (g3 : G 3) (g4 : G 4) (g11 : G 11) : CoreLabel G := by
  apply normalized_core p.square p.active g0 g3 g4 g11 p.path
  · exact fun fast => p.notShort (short_of_tooShort p.distTwo fast)
  · intro path
    have small : ∀ w : BitVec 8, w.toNat < 16 →
        OnFace (CubeModel.row (0 : BitVec 8)) ({0,1,2,3} : Finset (Fin 8)) (CubeModel.row w) := by
      have table : ∀ w : Fin 256, w.val < 16 →
          CubeModel.row (⟨w⟩ : BitVec 8) ∆ CubeModel.row (0 : BitVec 8) ⊆
            ({0,1,2,3} : Finset (Fin 8)) := by decide +kernel
      intro ⟨w⟩ h
      exact table w h
    have q : Reach (CubeModel.Slice G 0 ({0,1,2,3} : Finset (Fin 8))) 0 3 :=
      ReflTransGen.mono (fun u v e => ⟨e.1, ⟨e.2.1.1,small u e.2.1.2⟩,
        ⟨e.2.2.1,small v e.2.2.2⟩⟩) _ _ path
    exact no_proper_path p (by decide) q

theorem normalize_core {H : BitVec 8 → Prop} (p : PhaseObstruction H 0 3) :
    ∃ K, PhaseObstruction K 0 3 ∧ CoreLabel K := by
  have distinct : (0 : BitVec 8) ≠ 3 := by decide
  obtain ⟨u, e, _⟩ := p.path.cases_head.resolve_left distinct
  obtain ⟨v, _, f⟩ := p.path.cases_tail.resolve_left distinct.symm
  obtain ⟨i, ei⟩ := e.1
  obtain ⟨j, ej⟩ := unit_reverse f.1
  have gi : H (flip 0 i) := by
    change H (CubeModel.flip 0 i)
    rw [← ei]
    exact e.2.2
  have gj : H (flip 3 j) := ej ▸ f.2.1
  obtain ⟨i0, i1, j0, j1, ij⟩ := disjoint_exit_axes p e.2.1 f.2.2 gi gj
  let src : Fin 4 → Fin 8 := lowAxis
  let dst : Fin 4 → Fin 8 := fun a => if a = 0 then 0 else if a = 1 then 1 else if a = 2 then i else j
  have srcInj : Function.Injective src := fun a b h => Fin.ext (congrArg (fun k : Fin 8 => k.val) h)
  have dstInj : Function.Injective dst := by
    intro a b hab
    fin_cases a <;> fin_cases b <;> simp_all [dst] <;> grind
  obtain ⟨pi, pi_eq⟩ := Equiv.Perm.exists_extending_pair src dst srcInj dstInj
  let t := CubeModel.affine pi ∅
  have pi0 : pi 0 = 0 := pi_eq 0
  have pi1 : pi 1 = 1 := pi_eq 1
  have pi2 : pi 2 = i := pi_eq 2
  have pi3 : pi 3 = j := pi_eq 3
  have tx : t.vertex 0 = 0 := by
    apply CubeModel.row_injective
    have zero : CubeModel.row (0 : BitVec 8) = ∅ := by decide
    change CubeModel.row ((CubeModel.affine pi ∅).vertex (0 : BitVec 8)) = _
    rw [CubeModel.affine_row,zero,Finset.map_empty]
    simp
  have ty : t.vertex 3 = 3 := by
    apply CubeModel.row_injective
    have rows : CubeModel.row (3 : BitVec 8) = {0,1} := by decide
    change CubeModel.row ((CubeModel.affine pi ∅).vertex (3 : BitVec 8)) = _
    rw [CubeModel.affine_row, rows]
    simp [pi0,pi1]
  have pp := p.pullback t
  rw [← tx, ← ty, t.vertex.symm_apply_apply, t.vertex.symm_apply_apply] at pp
  let K := fun z => H (t.vertex z)
  change PhaseObstruction K 0 3 at pp
  have tk (a : Fin 8) : t.axes a = pi a := rfl
  have t4 : t.vertex 4 = flip 0 i := by
    have eq : (4 : BitVec 8) = CubeModel.flip 0 2 := by decide
    rw [eq, t.flip_map, tx, tk, pi2]
    rfl
  have t11 : t.vertex 11 = flip 3 j := by
    have eq : (11 : BitVec 8) = CubeModel.flip 3 3 := by decide
    rw [eq, t.flip_map, ty, tk, pi3]
    rfl
  refine ⟨K, pp, core_of_normalized_exits pp ?_ ?_ ?_ ?_⟩
  · change H (t.vertex (0 : BitVec 8))
    rw [tx]
    exact e.2.1
  · change H (t.vertex (3 : BitVec 8))
    rw [ty]
    exact f.2.2
  · change H (t.vertex (4 : BitVec 8))
    rw [t4]
    exact gi
  · change H (t.vertex (11 : BitVec 8))
    rw [t11]
    exact gj

theorem normalized_core_input (h : FaceMinimalObstruction 8) :
    ∃ G, PhaseObstruction G 0 3 ∧ CoreLabel G := by
  obtain ⟨G, x, y, sample⟩ := phase_obstruction_of_obstruction_eight h
  obtain ⟨H, p⟩ := normalize_pair sample
  exact normalize_core p

end EightBridge
