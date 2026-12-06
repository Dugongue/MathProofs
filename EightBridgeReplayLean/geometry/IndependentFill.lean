import ObstructionInput
import ShortTrace

open scoped symmDiff
open Relation

namespace EightBridge

open EightGeometry

def fillEven (G : BitVec 8 → Prop) (x : BitVec 8) : Prop := G x ∨ ¬ odd (CubeModel.row x)

def IndependentOpposite (G : BitVec 8 → Prop) : Prop :=
  ∀ x i, ¬ G x → G (flip x i)

theorem fillEven_short_reflects {G : BitVec 8 → Prop} (independent : IndependentOpposite G)
    {x y : BitVec 8} (even : ¬ odd (CubeModel.row x)) (d : CubeModel.dist x y = 2)
    (gx : G x) (gy : G y) (short : CubeModel.Short (fillEven G) x y) :
    CubeModel.Short G x y := by
  obtain ⟨a,b,ab,diff⟩ := Finset.card_eq_two.mp d
  have ey : ¬ odd (CubeModel.row y) := fun py => even ((odd_of_dist_two d).mpr py)
  have flip_odd (v : BitVec 8) (i : Fin 8) (ev : ¬ odd (CubeModel.row v)) :
      odd (CubeModel.row (flip v i)) := by
    change odd (CubeModel.row (CubeModel.flip v i))
    rw [CubeModel.row_flip, odd_flip]
    exact ev
  have lift (v : BitVec 8) (i : Fin 8) (ev : ¬ odd (CubeModel.row v))
      (yes : fillEven G (flip v i)) : G (flip v i) :=
    yes.resolve_right (fun no => no (flip_odd v i ev))
  apply short_of_tooShort d
  apply tooShort_of_shape ab diff gx gy
  by_cases first : G (flip x a)
  · exact Or.inl first
  by_cases second : G (flip x b)
  · exact Or.inr (Or.inl second)
  rcases shape_of_short ab diff short with f | f | ⟨j,ja,jb,u,v,_⟩
  · exact (first (lift x a even f)).elim
  · exact (second (lift x b even f)).elim
  · refine Or.inr (Or.inr ⟨j,ja,jb,lift x j even u,lift y j ey v,Or.inl ?_⟩)
    rw [flip_comm]
    exact independent _ _ first

theorem fillEven_preserves_failure {G : BitVec 8 → Prop} (independent : IndependentOpposite G)
    {x y : BitVec 8} (even : ¬ odd (CubeModel.row x)) (d : CubeModel.dist x y = 2)
    (walk : Reach G x y) (bad : ¬ CubeModel.Short G x y) :
    Reach (fillEven G) x y ∧ ¬ CubeModel.Short (fillEven G) x y := by
  have ne : x ≠ y := by rintro rfl; simp [CubeModel.dist] at d
  obtain ⟨_, e, _⟩ := walk.cases_head.resolve_left ne
  obtain ⟨_, _, f⟩ := walk.cases_tail.resolve_left ne.symm
  exact ⟨ReflTransGen.mono (fun _ _ e => ⟨e.1,Or.inl e.2.1,Or.inl e.2.2⟩) _ _ walk,
    fun s => bad (fillEven_short_reflects independent even d e.2.1 f.2.2 s)⟩

end EightBridge
