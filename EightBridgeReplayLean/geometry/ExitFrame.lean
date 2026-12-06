import CoreInput

open scoped symmDiff

namespace EightBridge

open CoverFaces EightGeometry

theorem exit_frame {i j : Fin 8} (i0 : i ≠ 0) (i1 : i ≠ 1)
    (j0 : j ≠ 0) (j1 : j ≠ 1) (ij : i ≠ j) :
    ∃ t : CubeModel.Symmetry 8, t.vertex 0 = 0 ∧ t.vertex 3 = 3 ∧
      t.vertex 4 = flip 0 i ∧ t.vertex 11 = flip 3 j := by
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
  have tk (a : Fin 8) : t.axes a = pi a := rfl
  have t4 : t.vertex 4 = flip 0 i := by
    have eq : (4 : BitVec 8) = CubeModel.flip 0 2 := by decide
    rw [eq, t.flip_map, tx, tk, pi2]
    rfl
  have t11 : t.vertex 11 = flip 3 j := by
    have eq : (11 : BitVec 8) = CubeModel.flip 3 3 := by decide
    rw [eq, t.flip_map, ty, tk, pi3]
    rfl
  exact ⟨t, tx, ty, t4, t11⟩

end EightBridge
