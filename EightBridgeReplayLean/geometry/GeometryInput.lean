import BridgeCube
import ActiveHoles

open scoped symmDiff
open Relation

namespace EightBridge

open CoverFaces

theorem triple_of_delta {R : Vertex (Fin 8) → Prop}
    (h : CoverBridge.DeltaThrough 3 R) : EightGeometry.TripleExchange (fun x => R (CubeModel.row x)) := by
  classical
  intro x i j k ij ik jk rx ry
  simp only [← show CubeModel.flip = EightGeometry.flip from rfl, CubeModel.row_flip] at ry ⊢
  let u := CubeModel.row x
  let v := ((u ∆ {i}) ∆ {j}) ∆ {k}
  have diff : u ∆ v = {i, j, k} := by
    dsimp only [v]
    rw [← symmDiff_assoc u (u ∆ {i} ∆ {j}), ← symmDiff_assoc u (u ∆ {i}),
      symmDiff_symmDiff_cancel_left]
    ext a
    simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
    grind
  have card : (u ∆ v).card ≤ 3 := by simp [diff, ij, ik, jk]
  have hi : i ∈ u ∆ v := by simp [diff]
  rcases h u v rx ry card i hi with one | ⟨e, he, ne, two⟩
  · exact Or.inl one
  · rw [diff] at he
    simp only [Finset.mem_insert, Finset.mem_singleton] at he
    rcases he with rfl | rfl | rfl
    · exact (ne rfl).elim
    · exact Or.inr (Or.inl (by simpa only [← flip_flip_diff u ij,
        symmDiff_symmDiff_cancel_left] using two))
    · exact Or.inr (Or.inr (by simpa only [← flip_flip_diff u ik,
        symmDiff_symmDiff_cancel_left] using two))

theorem square_of_delta {R : Vertex (Fin 8) → Prop}
    (h : CoverBridge.DeltaThrough 3 R)
    (h' : CoverBridge.DeltaThrough 3 (fun u => ¬ R u)) :
    EightGeometry.SquareRule (fun x => phase R (CubeModel.row x)) := by
  let parity := fun x : BitVec 8 => odd (CubeModel.row x)
  let G := fun x : BitVec 8 => phase R (CubeModel.row x)
  have par : ∀ x i, parity (EightGeometry.flip x i) ↔ ¬ parity x := by
    intro x i
    change odd (CubeModel.row (CubeModel.flip x i)) ↔ _
    rw [CubeModel.row_flip]
    exact odd_flip _ _
  have orig : EightGeometry.Original G parity = fun x => R (CubeModel.row x) := by
    funext x
    apply propext
    dsimp [EightGeometry.Original,G,parity,phase]
    tauto
  apply EightGeometry.square_rule_of_triple_exchange (G := G) par
  · rw [orig]
    exact triple_of_delta h
  · rw [orig]
    exact triple_of_delta h'

theorem all_active_of_minimal {G : BitVec 8 → Prop} {x y : BitVec 8}
    (proper : ∀ a s, s ≠ Finset.univ → CubeModel.Good (CubeModel.Slice G a s))
    (d : CubeModel.dist x y = 2) (p : ReflTransGen (CubeModel.PhaseEdge G) x y)
    (bad : ¬ CubeModel.Short G x y) : EightGeometry.AllActive G x := by
  classical
  intro i
  by_contra absent
  let s : Vertex (Fin 8) := Finset.univ.erase i
  have proper_s : s ≠ Finset.univ := by
    intro e
    have mem : i ∈ s := e ▸ Finset.mem_univ i
    exact Finset.notMem_erase i _ mem
  have lift {z} (q : ReflTransGen (CubeModel.PhaseEdge G) x z) :
      OnFace (CubeModel.row x) s (CubeModel.row z) ∧
      ReflTransGen (CubeModel.PhaseEdge (CubeModel.Slice G x s)) x z := by
    induction q with
    | refl => exact ⟨face_refl _ _, .refl⟩
    | @tail u v q e ih =>
      obtain ⟨⟨j, rfl⟩, gu, gv⟩ := e
      have ne : j ≠ i := by
        rintro rfl
        exact absent ⟨u, ⟨gu, q⟩, gv⟩
      have fv : OnFace (CubeModel.row x) s (CubeModel.row (CubeModel.flip u j)) := by
        rw [CubeModel.row_flip]
        exact face_flip ih.1 (Finset.mem_erase.mpr ⟨ne, Finset.mem_univ _⟩)
      exact ⟨fv, ih.2.tail ⟨⟨j, rfl⟩, ⟨gu, ih.1⟩, ⟨gv, fv⟩⟩⟩
  obtain ⟨t, ht, fy, trace⟩ := proper x s proper_s x y d (lift p).2
  exact bad ⟨t, ht, fy, ReflTransGen.mono (fun _ _ e => ⟨e.1, ⟨e.2.1.1.1,e.2.1.2⟩,
    ⟨e.2.2.1.1,e.2.2.2⟩⟩) _ _ trace⟩

end EightBridge
