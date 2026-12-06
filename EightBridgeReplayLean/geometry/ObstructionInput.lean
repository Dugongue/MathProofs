import GeometryInput

open scoped symmDiff
open Relation

namespace EightBridge

open CoverFaces

structure PhaseObstruction (G : BitVec 8 → Prop) (x y : BitVec 8) : Prop where
  square : EightGeometry.SquareRule G
  squareOpposite : EightGeometry.SquareRule (fun u => ¬ G u)
  proper : ∀ a s, s ≠ Finset.univ → CubeModel.Good (CubeModel.Slice G a s)
  distTwo : CubeModel.dist x y = 2
  path : ReflTransGen (CubeModel.PhaseEdge G) x y
  notShort : ¬ CubeModel.Short G x y
  active : EightGeometry.AllActive G x

theorem phase_obstruction_of_obstruction_eight (h : FaceMinimalObstruction 8) :
    ∃ (G : BitVec 8 → Prop) (x y : BitVec 8), PhaseObstruction G x y := by
  classical
  obtain ⟨R, rd, bd, proper, failure⟩ := h
  let P := fun x : BitVec 8 => phase R (CubeModel.row x)
  let Q := fun x : BitVec 8 => phase (fun u => ¬ R u) (CubeModel.row x)
  have nQ : (fun x => ¬ Q x) = P := by
    funext x
    apply propext
    simp [Q, P, phase_not]
  have nP : (fun x => ¬ P x) = Q := by
    funext x
    exact propext (phase_not R (CubeModel.row x)).symm
  have sqP : EightGeometry.SquareRule P := square_of_delta rd bd
  have sqQ : EightGeometry.SquareRule Q := square_of_delta bd (by simpa only [not_not] using rd)
  have propP : ∀ a s, s ≠ Finset.univ → CubeModel.Good (CubeModel.Slice P a s) := by
    intro a s hs
    exact cube_good_of_bridges (proper _ _ hs).1 (proper _ _ hs).2
  have propQ : ∀ a s, s ≠ Finset.univ → CubeModel.Good (CubeModel.Slice Q a s) := by
    intro a s hs
    exact cube_good_of_bridges (proper _ _ hs).2 (by simpa only [not_not] using (proper _ _ hs).1)
  have fullSlice {G : BitVec 8 → Prop} (a : BitVec 8) : CubeModel.Slice G a Finset.univ = G := by
    funext u
    apply propext
    simp [CubeModel.Slice, OnFace]
  have oneBad : ¬ CubeModel.Good P ∨ ¬ CubeModel.Good Q := by
    by_contra h
    push Not at h
    have rp : BridgeGood (Slice R (CubeModel.row (0 : BitVec 8)) Finset.univ) :=
      bridges_of_cube_good (by rw [fullSlice]; exact h.1) (by rw [fullSlice]; exact h.2)
    have bp : BridgeGood (Slice (fun u => ¬ R u) (CubeModel.row (0 : BitVec 8)) Finset.univ) := by
      apply bridges_of_cube_good (R := fun u => ¬ R u)
      · rw [fullSlice]
        exact h.2
      · rw [fullSlice]
        simpa only [not_not] using h.1
    have full {S : Vertex (Fin 8) → Prop} : Slice S (CubeModel.row (0 : BitVec 8)) Finset.univ = S := by
      funext u
      apply propext
      simp [Slice, OnFace]
    rw [full] at rp bp
    exact failure.elim (fun b => b rp) (fun b => b bp)
  have pack {G : BitVec 8 → Prop} (sq : EightGeometry.SquareRule G)
      (op : EightGeometry.SquareRule (fun u => ¬ G u))
      (pr : ∀ a s, s ≠ Finset.univ → CubeModel.Good (CubeModel.Slice G a s))
      (b : ¬ CubeModel.Good G) : ∃ x y, PhaseObstruction G x y := by
    unfold CubeModel.Good at b
    push Not at b
    obtain ⟨x, y, d, t, nt⟩ := b
    exact ⟨x, y, sq, op, pr, d, t, nt, all_active_of_minimal pr d t nt⟩
  rcases oneBad with b | b
  · exact ⟨P, pack sqP (nP.symm ▸ sqQ) propP b⟩
  · exact ⟨Q, pack sqQ (nQ.symm ▸ sqP) propQ b⟩

end EightBridge
