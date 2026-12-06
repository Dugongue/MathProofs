import CubeSymmetry
import CoreRadial

open scoped symmDiff
open Relation

namespace EightBridge

open CoverFaces EightGeometry

theorem xor_card_change {I : Type*} [DecidableEq I] (s : Finset I) (i : I) :
    (i ∉ s → (s ∆ {i}).card = s.card + 1) ∧ s.card ≤ (s ∆ {i}).card + 1 := by
  have add (h : i ∉ s) : s ∆ {i} = insert i s := by
    ext j
    simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
    by_cases e : j = i <;> simp_all
  refine ⟨fun h => by rw [add h, Finset.card_insert_of_notMem h], ?_⟩
  by_cases h : i ∈ s
  · have erase : s ∆ {i} = s.erase i := by
      ext j
      simp only [Finset.mem_symmDiff, Finset.mem_erase, Finset.mem_singleton]
      by_cases e : j = i <;> simp_all
    rw [erase, Finset.card_erase_of_mem h]
    omega
  · rw [add h, Finset.card_insert_of_notMem h]
    omega

theorem trail_axis_bound {G : BitVec 8 → Prop} {x y : BitVec 8} {k : Nat}
    (path : Trail (Edge G) x y k) : ∃ s : Finset (Fin 8),
    OnFace (CubeModel.row x) s (CubeModel.row y) ∧
    Reach (CubeModel.Slice G x s) x y ∧ 2 * s.card ≤ k + CubeModel.dist x y := by
  induction path with
  | refl => exact ⟨∅, face_refl _ _, .refl, by simp [CubeModel.dist]⟩
  | @step z u m _ edge ih =>
    obtain ⟨s, face, walk, bound⟩ := ih
    obtain ⟨⟨i, rfl⟩, gz, gu⟩ := edge
    let t := insert i s
    have contain : s ⊆ t := Finset.subset_insert _ _
    have fz := face.trans contain
    have fu : OnFace (CubeModel.row x) t (CubeModel.row (flip z i)) := by
      change OnFace (CubeModel.row x) t (CubeModel.row (CubeModel.flip z i))
      rw [CubeModel.row_flip]
      exact face_flip fz (Finset.mem_insert_self _ _)
    have lifted : Reach (CubeModel.Slice G x t) x z := by
      apply ReflTransGen.mono _ _ _ walk
      intro a b e
      exact ⟨e.1, ⟨e.2.1.1, e.2.1.2.trans contain⟩, ⟨e.2.2.1, e.2.2.2.trans contain⟩⟩
    refine ⟨t, fu, lifted.tail ⟨⟨i, rfl⟩, ⟨gz, fz⟩, ⟨gu, fu⟩⟩, ?_⟩
    change 2 * t.card ≤ m + 1 + (CubeModel.row x ∆ CubeModel.row (CubeModel.flip z i)).card
    rw [CubeModel.row_flip, ← symmDiff_assoc]
    have toggle := xor_card_change (CubeModel.row x ∆ CubeModel.row z) i
    change 2 * s.card ≤ m + (CubeModel.row x ∆ CubeModel.row z).card at bound
    by_cases hi : i ∈ s
    · have eq : t.card = s.card := by simp [t, hi]
      rw [eq]
      have dec := toggle.2
      omega
    · have no : i ∉ CubeModel.row x ∆ CubeModel.row z := by
        intro mem
        exact hi (face (by simpa only [symmDiff_comm (CubeModel.row z) (CubeModel.row x)] using mem))
      have eq : t.card = s.card + 1 := Finset.card_insert_of_notMem hi
      rw [eq, toggle.1 no]
      omega

theorem obstruction_length {G : BitVec 8 → Prop} {x y : BitVec 8}
    (h : PhaseObstruction G x y) {k : Nat} (path : Trail (Edge G) x y k) : 14 ≤ k := by
  obtain ⟨s, _, walk, bound⟩ := trail_axis_bound path
  have full : s = Finset.univ := by
    by_contra proper
    obtain ⟨t, ht, on, p⟩ := h.proper x s proper x y h.distTwo walk
    apply h.notShort
    exact ⟨t, ht, on, ReflTransGen.mono (fun _ _ edge => ⟨edge.1,
      ⟨edge.2.1.1.1, edge.2.1.2⟩, ⟨edge.2.2.1.1,edge.2.2.2⟩⟩) _ _ p⟩
  rw [full, h.distTwo] at bound
  simp at bound
  omega

end EightBridge
