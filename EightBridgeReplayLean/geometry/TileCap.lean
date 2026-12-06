import TileLow
import Mathlib.Order.Interval.Finset.Nat

namespace EightGeometry

open EightBridge (CenterObstruction)
open CoreTileLean (distance)
set_option maxRecDepth 20000

private def BulkSet : Finset (Fin 256) :=
  Finset.univ.filter fun v => let x := (BitVec.ofFin v : Vertex)
    x.getLsbD 7 = true ∧ 3 ≤ HighCount x ∧ 2 ≤ FromT x

theorem tile_center_cap {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (tower : TowerFacts G) (good : CubeModel.Good (DSide G))
    (lift : LiftedCenter G M e f) (P : TileCenterPath G M e f r)
    (radius : ∀ x, distance x 113 ≤ 2 → ¬ Chosen G 0 x) : M ≤ 51 := by
  let row (i : Nat) : Vertex := r[i]?.getD 0
  have hit (i : Nat) (hi : i ≤ M) : r[i]? = some (row i) := by
    cases eq : r[i]? with
    | none =>
      have n := Array.getElem?_eq_none_iff.mp eq
      rw [P.route.size] at n
      omega
    | some x => simp [row,eq]
  let indices := Finset.Icc 4 (M - 4)
  have long := h.length
  have view := P.view h
  have noRep (i j : Nat) (ij : i < j) (jh : j ≤ M) (same : row i = row j) : False := by
    have trace : Trail (Edge G) (row i) (row j) 0 := same ▸ .refl
    have lower := view.sep i j _ _ _ (by omega) (hit i (by omega)) (hit j jh) trace
    omega
  have inj : Set.InjOn (fun i => (row i).toFin) indices := by
    intro i iIn j jIn eq
    have ih := (Finset.mem_Icc.mp iIn).2
    have jh := (Finset.mem_Icc.mp jIn).2
    have same : row i = row j := congrArg BitVec.ofFin eq
    by_contra ne
    cases lt_or_gt_of_ne ne with
    | inl ij => exact noRep i j ij (by omega) same
    | inr ij => exact noRep j i ij (by omega) same.symm
  have sub : indices.image (fun i => (row i).toFin) ⊆ BulkSet := by
    intro v found
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp found
    obtain ⟨lo,up⟩ := Finset.mem_Icc.mp hi
    have hrow := hit i (by omega)
    have du := P.upstairs i _ (by omega) (by omega) hrow
    have high := bulk_high h tower good lift lo up du (view.base _ _ hrow)
      (view.side _ _ (by omega) (by omega) hrow) (view.front _ _ hrow) (view.back _ _ hrow)
    have low := P.bulk_low h tower good lift radius (by omega) (by omega) hrow
    rw [BulkSet, Finset.mem_filter]
    exact ⟨Finset.mem_univ _,du,high,low⟩
  have le := Finset.card_le_card sub
  have count : BulkSet.card = 44 := by decide
  rw [Finset.card_image_of_injOn inj, count] at le
  change (Finset.Icc 4 (M - 4)).card ≤ 44 at le
  rw [Nat.card_Icc] at le
  omega

end EightGeometry
