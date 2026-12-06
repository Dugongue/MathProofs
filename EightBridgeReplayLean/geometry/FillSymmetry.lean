import FourProjection
import CubeSymmetry

open scoped symmDiff

namespace EightBridge

open EightGeometry
open CoverFaces

theorem even_affine_parity (axes : Equiv.Perm (Fin 8)) {b : Finset (Fin 8)} (even : ¬ odd b) (x : BitVec 8) :
    odd (CubeModel.row ((CubeModel.affine axes b).vertex x)) ↔ odd (CubeModel.row x) := by
  rw [CubeModel.affine_row]
  unfold odd at even ⊢
  rw [xor_parity,Finset.card_map]
  omega

theorem independent_pullback {G : BitVec 8 → Prop} (independent : IndependentOpposite G)
    (t : CubeModel.Symmetry 8) : IndependentOpposite (fun u => G (t.vertex u)) := by
  intro x i notx
  change G (t.vertex (CubeModel.flip x i))
  rw [t.flip_map]
  exact independent _ _ notx

theorem fillEven_affine (axes : Equiv.Perm (Fin 8)) {b : Finset (Fin 8)} (even : ¬ odd b)
    (G : BitVec 8 → Prop) :
    fillEven (fun u => G ((CubeModel.affine axes b).vertex u)) =
      fun u => fillEven G ((CubeModel.affine axes b).vertex u) := by
  funext u
  apply propext
  unfold fillEven
  rw [even_affine_parity axes even]

theorem projected_bad_pair_even {G : BitVec 8 → Prop} {a x y : BitVec 8} {s : Finset (Fin 8)}
    (d : CubeModel.dist x y = 2) (path : Reach (CubeModel.Slice (fillEven G) a s) x y)
    (bad : ¬ CubeModel.Short (CubeModel.Slice (fillEven G) a s) x y) : ¬ odd (CubeModel.row x) := by
  intro ox
  have ne : x ≠ y := by rintro rfl; simp [CubeModel.dist] at d
  obtain ⟨_, first, _⟩ := path.cases_head.resolve_left ne
  obtain ⟨_, _, last⟩ := path.cases_tail.resolve_left ne.symm
  obtain ⟨i,j,ij,diff⟩ := Finset.card_eq_two.mp d
  have middleFace : OnFace (CubeModel.row a) s (CubeModel.row (flip x i)) := by
    change OnFace (CubeModel.row a) s (CubeModel.row (CubeModel.flip x i))
    rw [CubeModel.row_flip]
    exact face_flip first.2.1.2 (face_pair first.2.1.2 last.2.2.2 (by simp [diff]))
  have middleEven : ¬ odd (CubeModel.row (flip x i)) := by
    change ¬ odd (CubeModel.row (CubeModel.flip x i))
    rw [CubeModel.row_flip,odd_flip]
    exact not_not_intro ox
  exact bad (short_of_tooShort d (tooShort_of_shape ij diff first.2.1 last.2.2
    (Or.inl ⟨Or.inr middleEven,middleFace⟩)))

end EightBridge
