import IndependentFill

open scoped symmDiff
open Relation

namespace EightBridge

open EightGeometry

local instance (x : Finset (Fin 8)) : Decidable (odd x) :=
  inferInstanceAs (Decidable (x.card % 2 = 1))

private theorem projected4_odd {G : BitVec 8 → Prop} {u : BitVec 8}
    (hu : odd (CubeModel.row u)) (yes : CoreSlice (fillEven G) u) : G u :=
  yes.1.resolve_right (fun even => even hu)

theorem four_projection_retains_failure {G : BitVec 8 → Prop}
    (independent : IndependentOpposite G) (walk : Reach (CoreSlice (fillEven G)) 0 3)
    (bad : ¬ CubeModel.Short (CoreSlice (fillEven G)) 0 3) :
    Reach (CoreSlice G) 0 3 ∧ ¬ CubeModel.Short (CoreSlice G) 0 3 := by
  let P := CoreSlice (fillEven G)
  have neq : (0 : BitVec 8) ≠ 3 := by decide
  obtain ⟨u, first, _⟩ := walk.cases_head.resolve_left neq
  obtain ⟨v, _, last⟩ := walk.cases_tail.resolve_left neq.symm
  have d : CubeModel.dist (0 : BitVec 8) 3 = 2 := by decide
  have diff : CubeModel.row (0 : BitVec 8) ∆ CubeModel.row (3 : BitVec 8) = {0,1} := by decide
  have ne01 : (0 : Fin 8) ≠ 1 := by decide
  have noShape : ¬ ShortShape P 0 3 0 1 :=
    fun sh => bad (short_of_tooShort d (tooShort_of_shape ne01 diff first.2.1 last.2.2 sh))
  have absent1 : ¬ G 1 := fun yes => noShape (.inl ⟨.inl yes, by decide⟩)
  have absent2 : ¬ G 2 := fun yes => noShape (.inr (.inl ⟨.inl yes, by decide⟩))
  have no4 : G 4 → ¬ G 7 := by
    intro a b
    apply noShape
    exact .inr (.inr ⟨2,by decide,by decide,⟨.inl a,by decide⟩,⟨.inl b,by decide⟩,
      .inl ⟨.inr (by decide),by decide⟩⟩)
  have no8 : G 8 → ¬ G 11 := by
    intro a b
    apply noShape
    exact .inr (.inr ⟨3,by decide,by decide,⟨.inl a,by decide⟩,⟨.inl b,by decide⟩,
      .inl ⟨.inr (by decide),by decide⟩⟩)
  have initCases : u = 1 ∨ u = 2 ∨ u = 4 ∨ u = 8 := by
    obtain ⟨axis,form⟩ := first.1
    have test : ∀ a : Fin 8, (flip 0 a).toNat < 16 →
        flip 0 a = 1 ∨ flip 0 a = 2 ∨ flip 0 a = 4 ∨ flip 0 a = 8 := by decide
    exact form.symm ▸ test axis (form ▸ first.2.2.2)
  have terminalCases : v = 1 ∨ v = 2 ∨ v = 7 ∨ v = 11 := by
    obtain ⟨axis,form⟩ := unit_reverse last.1
    have test : ∀ a : Fin 8, (flip 3 a).toNat < 16 →
        flip 3 a = 1 ∨ flip 3 a = 2 ∨ flip 3 a = 7 ∨ flip 3 a = 11 := by decide
    exact form.symm ▸ test axis (form ▸ last.2.1.2)
  have forceEven {z : BitVec 8} (small : z.toNat < 16) (even : ¬ odd (CubeModel.row z)) : G z := by
    by_contra absent
    have test : ∀ w : Fin 256, w.val < 16 → (CubeModel.row (⟨w⟩ : BitVec 8)).card % 2 ≠ 1 →
        (∃ a : Fin 8, flip ⟨w⟩ a = 1 ∨ flip ⟨w⟩ a = 2) ∨
          (⟨w⟩ : BitVec 8) = 12 ∨ (⟨w⟩ : BitVec 8) = 15 := by decide +kernel
    rcases test z.toFin small even with near | twelve | fifteen
    · obtain ⟨a, one | two⟩ := near
      · exact absent1 (one ▸ independent z a absent)
      · exact absent2 (two ▸ independent z a absent)
    · change z = 12 at twelve
      subst z
      have g4 : G 4 := independent 12 3 absent
      have g8 : G 8 := independent 12 2 absent
      rcases terminalCases with eq | eq | eq | eq <;> subst v
      · exact absent1 (projected4_odd (by decide) last.2.1)
      · exact absent2 (projected4_odd (by decide) last.2.1)
      · exact no4 g4 (projected4_odd (by decide) last.2.1)
      · exact no8 g8 (projected4_odd (by decide) last.2.1)
    · change z = 15 at fifteen
      subst z
      have g7 : G 7 := independent 15 3 absent
      have g11 : G 11 := independent 15 2 absent
      rcases initCases with eq | eq | eq | eq <;> subst u
      · exact absent1 (projected4_odd (by decide) first.2.2)
      · exact absent2 (projected4_odd (by decide) first.2.2)
      · exact no4 (projected4_odd (by decide) first.2.2) g7
      · exact no8 (projected4_odd (by decide) first.2.2) g11
  have reflect (z : BitVec 8) (yes : P z) : CoreSlice G z :=
    ⟨yes.1.elim id (forceEven yes.2),yes.2⟩
  refine ⟨ReflTransGen.mono (fun a b e => ⟨e.1,reflect a e.2.1,reflect b e.2.2⟩) _ _ walk, ?_⟩
  rintro ⟨t, ht, face, path⟩
  apply bad
  exact ⟨t, ht, face, ReflTransGen.mono (fun _ _ e => ⟨e.1,
    ⟨⟨Or.inl e.2.1.1.1,e.2.1.1.2⟩,e.2.1.2⟩,⟨⟨Or.inl e.2.2.1.1,e.2.2.1.2⟩,e.2.2.2⟩⟩) _ _ path⟩

end EightBridge
