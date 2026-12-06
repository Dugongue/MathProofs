import Reframe
import CenterLift

open scoped symmDiff

namespace EightBridge

open EightGeometry

theorem good_upper_facet {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n) :
    CubeModel.Good (DSide G) := by
  let s := (Finset.univ : Finset (Fin 8)).erase 7
  have hs : s ≠ Finset.univ := by decide
  have eq : DSide G = CubeModel.Slice G 128 s := by
    funext x
    apply propext
    apply and_congr_right
    intro _
    have at7 : (7 : Fin 8) ∈ CubeModel.row (128 : BitVec 8) := by decide
    change x.getLsbD (7 : Fin 8).val = true ↔ CubeModel.row x ∆ CubeModel.row (128 : BitVec 8) ⊆ s
    rw [← CubeModel.mem_row x 7]
    constructor
    · intro mem a ha
      apply Finset.mem_erase.mpr
      refine ⟨?_, Finset.mem_univ _⟩
      rintro rfl
      exact (Finset.mem_symmDiff.mp ha).elim (fun h => h.2 at7) (fun h => h.2 mem)
    · intro face
      by_contra no
      exact Finset.notMem_erase 7 _ (face (Finset.mem_symmDiff.mpr (Or.inr ⟨at7,no⟩)))
  exact eq.symm ▸ h.original.proper _ _ hs

theorem hard_edge_center_lifted {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    {kind : Fin 8} (hard : kind = 0 ∨ kind = 3 ∨ kind = 5)
    (a : ¬ G (EightOrbit.representatives kind).1) (b : ¬ G (EightOrbit.representatives kind).2) :
    ∃ e f : Fin 8, LiftedCenter G n e f := by
  have classify : kind.val = 0 ∨ kind.val = 3 ∨ kind.val = 5 := by
    rcases hard with eq | eq | eq <;> rw [eq] <;> decide
  have eq : CoreTileLean.edge kind.val = EightOrbit.representatives kind := by
    rcases hard with eq | eq | eq <;> rw [eq] <;> decide
  have radius := hard_radius113 h.original.square h.original.active classify
    (by rw [eq]; exact a) (by rw [eq]; exact b)
  exact center_lifted h (tower_facts h.original.square h.original.active h.core radius)
    (good_upper_facet h)

end EightBridge
