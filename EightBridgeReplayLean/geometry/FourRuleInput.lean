import CenterInput
import RouteTransfer
import TileFourSound

open scoped symmDiff
open Relation

namespace EightBridge

open EightGeometry CoverFaces

set_option maxRecDepth 20000

noncomputable def chosenLabel (G : BitVec 8 → Prop) (root x : BitVec 8) : Bool :=
  @decide (Chosen G root x) (Classical.propDecidable _)

noncomputable def holeLabel (G : BitVec 8 → Prop) (root x : BitVec 8) : Bool :=
  @decide (Hole G root x) (Classical.propDecidable _)

@[simp] theorem chosenLabel_true {G : BitVec 8 → Prop} {root x : BitVec 8} :
    chosenLabel G root x = true ↔ Chosen G root x := by simp [chosenLabel]

@[simp] theorem holeLabel_true {G : BitVec 8 → Prop} {root x : BitVec 8} :
    holeLabel G root x = true ↔ Hole G root x := by simp [holeLabel]

theorem label_outer {G : BitVec 8 → Prop} {root : BitVec 8} (x y : BitVec 8)
    (adj : CoreTileLean.adj x y = true) (no : chosenLabel G root x = false)
    (yes : chosenLabel G root y = true) : holeLabel G root x = true := by
  apply holeLabel_true.mpr
  exact ⟨fun w => Bool.false_ne_true (no.symm.trans (chosenLabel_true.mpr w)),y,
    chosenLabel_true.mp yes,unit_reverse (unit_of_adj adj)⟩

theorem label_independent {G : BitVec 8 → Prop} {root : BitVec 8}
    (sq : SquareRule G) (active : AllActive G root) (x y : BitVec 8)
    (adj : CoreTileLean.adj x y = true) (hx : holeLabel G root x = true) : holeLabel G root y = false := by
  cases h : holeLabel G root y
  · rfl
  · exact (hole_independent sq active (holeLabel_true.mp hx) (holeLabel_true.mp h) (unit_of_adj adj)).elim

theorem component_proper {G : BitVec 8 → Prop} {root : BitVec 8}
    (proper : ∀ a s, s ≠ Finset.univ → CubeModel.Good (CubeModel.Slice G a s)) :
    ∀ a s, s ≠ Finset.univ → CubeModel.Good (CubeModel.Slice (Chosen G root) a s) := by
  intro a s hs x y d path
  have ne : x ≠ y := by rintro rfl; simp [CubeModel.dist] at d
  obtain ⟨_, first, _⟩ := path.cases_head.resolve_left ne
  have cx := first.2.1.1
  have r : Reach (CubeModel.Slice G a s) x y := ReflTransGen.mono (fun _ _ e =>
    ⟨e.1,⟨e.2.1.1.1,e.2.1.2⟩,⟨e.2.2.1.1,e.2.2.2⟩⟩) _ _ path
  obtain ⟨t, ht, fy, q⟩ := proper a s hs x y d r
  have lift {z : BitVec 8} (p : Reach (CubeModel.Slice (CubeModel.Slice G a s) x t) x z) :
      Chosen G root z ∧ Reach (CubeModel.Slice (CubeModel.Slice (Chosen G root) a s) x t) x z := by
    induction p with
    | refl => exact ⟨cx,.refl⟩
    | tail _ e ih =>
      have cv := chosen_extend ih.1 e.1 e.2.2.1.1
      exact ⟨cv,ih.2.tail ⟨e.1,⟨⟨ih.1,e.2.1.1.2⟩,e.2.1.2⟩,⟨⟨cv,e.2.2.1.2⟩,e.2.2.2⟩⟩⟩
  exact ⟨t,ht,fy,(lift q).2⟩

private abbrev bit (a : Fin 8) : BitVec 8 := BitVec.ofNat 8 (2^a.val)

private theorem is_axis {x : BitVec 8} (h : CoreTileLean.axes.contains x = true) :
    ∃ a : Fin 8, x = bit a := by
  have table : ∀ w : Fin 256, CoreTileLean.axes.contains ⟨w⟩ = true →
      ∃ a : Fin 8, (⟨w⟩ : BitVec 8) = bit a := by decide
  exact table x.toFin h

private theorem axis_of_face_flip {x : BitVec 8} {i : Fin 8} {s : Finset (Fin 8)}
    (h : OnFace (CubeModel.row x) s (CubeModel.row (flip x i))) : i ∈ s := by
  unfold OnFace at h
  change CubeModel.row (CubeModel.flip x i) ∆ CubeModel.row x ⊆ s at h
  rw [CubeModel.row_flip,symmDiff_comm,symmDiff_symmDiff_cancel_left] at h
  exact h (by simp)

theorem proper_four_of_proper {G : BitVec 8 → Prop} {root : BitVec 8}
    (proper : ∀ a s, s ≠ Finset.univ → CubeModel.Good (CubeModel.Slice G a s)) :
    CoreTileLean.ProperFour (chosenLabel G root) := by
  intro x a b e f good y cx cy m chain present inside
  have haxes := (Bool.and_eq_true_iff.mp good).1
  have mem : ∀ w ∈ [a,b,e,f], CoreTileLean.axes.contains w = true := List.all_eq_true.mp haxes
  obtain ⟨i,rfl⟩ := is_axis (mem a (by simp))
  obtain ⟨j,rfl⟩ := is_axis (mem b (by simp))
  obtain ⟨k,rfl⟩ := is_axis (mem e (by simp))
  obtain ⟨l,rfl⟩ := is_axis (mem f (by simp))
  have valid : ∀ i j k l : Fin 8, CoreTileLean.goodAxes (bit i) (bit j) (bit k) (bit l) = true → i ≠ j := by
    decide +kernel
  have ij := valid i j k l good
  let s : Finset (Fin 8) := {i,j,k,l}
  have sc : s.card ≤ 4 := (Finset.card_insert_le _ _).trans
    (Nat.succ_le_succ ((Finset.card_insert_le _ _).trans
      (Nat.succ_le_succ ((Finset.card_insert_le _ _).trans (by simp)))))
  have proper_s : s ≠ Finset.univ := by
    intro eq
    simp [eq] at sc
  let P := CubeModel.Slice (Chosen G root) x s
  have fx : OnFace (CubeModel.row x) s (CubeModel.row x) := face_refl _ _
  have flip_face {u : BitVec 8} (h : OnFace (CubeModel.row x) s (CubeModel.row u))
      (a : Fin 8) (ha : a ∈ s) (b : Bool) :
      OnFace (CubeModel.row x) s (CubeModel.row (CoreTileLean.xor u (if b then bit a else 0))) := by
    cases b
    · simpa [CoreTileLean.xor] using h
    · change OnFace (CubeModel.row x) s (CubeModel.row (CubeModel.flip u a))
      rw [CubeModel.row_flip]
      exact face_flip h ha
  have fy : OnFace (CubeModel.row x) s (CubeModel.row y) :=
    flip_face (flip_face fx i (by simp [s]) true) j (by simp [s]) true
  have fm (w : BitVec 8) (hw : w ∈ m) : OnFace (CubeModel.row x) s (CubeModel.row w) := by
    obtain ⟨ai,aj,ak,al,form⟩ := inside w hw
    rw [form]
    exact flip_face (flip_face (flip_face (flip_face fx i (by simp [s]) ai)
      j (by simp [s]) aj) k (by simp [s]) ak) l (by simp [s]) al
  have trace : Reach P x y := (trail_of_chain (G := P)
    ⟨chosenLabel_true.mp cx,fx⟩ ⟨chosenLabel_true.mp cy,fy⟩
    (fun w hw => ⟨chosenLabel_true.mp (List.all_eq_true.mp present w hw),fm w hw⟩) chain).reach
  have diff : CubeModel.row x ∆ CubeModel.row y = {i,j} := by
    change CubeModel.row x ∆ CubeModel.row (CubeModel.flip (CubeModel.flip x i) j) = _
    rw [CubeModel.row_flip,CubeModel.row_flip,flip_flip_diff _ ij]
  have d : CubeModel.dist x y = 2 := by simp [CubeModel.dist,diff,ij]
  have short := component_proper proper x s proper_s x y d trace
  rcases shape_of_short ij diff short with direct | direct | ⟨c,ci,cj,one,two,_⟩
  · exact .inl (chosenLabel_true.mpr direct.1)
  · exact .inr (.inl (chosenLabel_true.mpr direct.1))
  · have cm : c ∈ s := axis_of_face_flip one.2
    simp only [s,Finset.mem_insert,Finset.mem_singleton] at cm
    rcases cm with eq | eq | eq | eq
    · exact (ci eq).elim
    · exact (cj eq).elim
    · subst c; exact .inr (.inr (.inl ⟨chosenLabel_true.mpr one.1,chosenLabel_true.mpr two.1⟩))
    · subst c; exact .inr (.inr (.inr ⟨chosenLabel_true.mpr one.1,chosenLabel_true.mpr two.1⟩))

end EightBridge
