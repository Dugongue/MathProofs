import CenterInput

open scoped symmDiff
open Relation

namespace EightBridge

open CoverFaces EightGeometry

inductive UsedTrail (G : BitVec 8 → Prop) (x : BitVec 8) : BitVec 8 → Nat → Finset (Fin 8) → Prop
  | refl : UsedTrail G x x 0 ∅
  | step {y k s} (p : UsedTrail G x y k s) (i : Fin 8) (gy : G y) (gz : G (flip y i)) :
      UsedTrail G x (flip y i) (k + 1) (insert i s)

theorem UsedTrail.forget {G : BitVec 8 → Prop} {x y : BitVec 8} {k s} (p : UsedTrail G x y k s) :
    Trail (Edge G) x y k := by
  induction p with
  | refl => exact .refl
  | step _ i gy gz ih => exact ih.step ⟨⟨i,rfl⟩,gy,gz⟩

theorem UsedTrail.extract {G : BitVec 8 → Prop} {x y : BitVec 8} {k} (p : Trail (Edge G) x y k) :
    ∃ s, UsedTrail G x y k s := by
  induction p with
  | refl => exact ⟨∅,.refl⟩
  | step _ e ih =>
    obtain ⟨i,rfl⟩ := e.1
    obtain ⟨s,p⟩ := ih
    exact ⟨insert i s,p.step i e.2.1 e.2.2⟩

theorem UsedTrail.append {G : BitVec 8 → Prop} {x y z : BitVec 8} {k l s t}
    (p : UsedTrail G x y k s) (q : UsedTrail G y z l t) : UsedTrail G x z (k+l) (s∪t) := by
  induction q with
  | refl => simpa using p
  | step _ i gv gw ih => simpa only [Finset.union_insert, Nat.add_assoc] using ih.step i gv gw

theorem UsedTrail.face {G : BitVec 8 → Prop} {x y : BitVec 8} {k s} (p : UsedTrail G x y k s) :
    OnFace (CubeModel.row x) s (CubeModel.row y) ∧ Reach (CubeModel.Slice G x s) x y := by
  induction p with
  | refl => exact ⟨face_refl _ _, .refl⟩
  | @step u l t p i gu gv ih =>
    have sub : t ⊆ insert i t := Finset.subset_insert _ _
    have fu := ih.1.trans sub
    have fv : OnFace (CubeModel.row x) (insert i t) (CubeModel.row (flip u i)) := by
      change OnFace (CubeModel.row x) (insert i t) (CubeModel.row (CubeModel.flip u i))
      rw [CubeModel.row_flip]
      exact face_flip fu (Finset.mem_insert_self _ _)
    have q : Reach (CubeModel.Slice G x (insert i t)) x u :=
      ReflTransGen.mono (fun _ _ e => ⟨e.1,⟨e.2.1.1,e.2.1.2.trans sub⟩,
        ⟨e.2.2.1,e.2.2.2.trans sub⟩⟩) _ _ ih.2
    exact ⟨fv,q.tail ⟨⟨i,rfl⟩,⟨gu,fu⟩,⟨gv,fv⟩⟩⟩

theorem UsedTrail.count {G : BitVec 8 → Prop} {x y : BitVec 8} {k s} (p : UsedTrail G x y k s) :
    2 * s.card ≤ k + CubeModel.dist x y := by
  induction p with
  | refl => simp [CubeModel.dist]
  | @step u k s p i gu gv ih =>
    change 2 * (insert i s).card ≤ k + 1 + (CubeModel.row x ∆ CubeModel.row (CubeModel.flip u i)).card
    rw [CubeModel.row_flip,← symmDiff_assoc]
    have changeCard := xor_card_change (CubeModel.row x ∆ CubeModel.row u) i
    change 2 * s.card ≤ k + (CubeModel.row x ∆ CubeModel.row u).card at ih
    by_cases hi : i ∈ s
    · rw [Finset.insert_eq_of_mem hi]
      have dec := changeCard.2
      omega
    · have no : i ∉ CubeModel.row x ∆ CubeModel.row u := by
        intro mem
        exact hi (p.face.1 (by simpa only [symmDiff_comm (CubeModel.row u) (CubeModel.row x)] using mem))
      rw [Finset.card_insert_of_notMem hi, changeCard.1 no]
      omega

theorem UsedTrail.lower_of_missing {G : BitVec 8 → Prop} {x y : BitVec 8} {k s} (p : UsedTrail G x y k s)
    {already : Finset (Fin 8)} (all : already ∪ s = Finset.univ) :
    CubeModel.dist x y + 2 * (Finset.univ \ (already ∪ (CubeModel.row x ∆ CubeModel.row y))).card ≤ k := by
  let d := CubeModel.row x ∆ CubeModel.row y
  have ds : d ⊆ s := by
    change CubeModel.row x ∆ CubeModel.row y ⊆ s
    rw [symmDiff_comm]
    exact p.face.1
  have missed : Finset.univ \ (already ∪ d) ⊆ s \ d := by
    intro i hi
    have no := (Finset.mem_sdiff.mp hi).2
    have any : i ∈ already ∪ s := all ▸ Finset.mem_univ i
    exact Finset.mem_sdiff.mpr ⟨(Finset.mem_union.mp any).resolve_left (fun e => no (Finset.mem_union_left _ e)),
      fun e => no (Finset.mem_union_right _ e)⟩
  have cm := Finset.card_le_card missed
  rw [Finset.card_sdiff_of_subset ds] at cm
  have lower := p.count
  have dd := Finset.card_le_card ds
  change d.card + 2 * (Finset.univ \ (already ∪ d)).card ≤ k
  change 2 * s.card ≤ k + d.card at lower
  omega

theorem CenterObstruction.uses_every_axis {G : BitVec 8 → Prop} {k l s}
    (h : CenterObstruction G k) (p : UsedTrail G 4 11 l s) : s = Finset.univ := by
  have i2 : (2 : Fin 8) ∈ s := p.face.1 (by decide)
  have i3 : (3 : Fin 8) ∈ s := p.face.1 (by decide)
  have beginWalk : UsedTrail G 0 4 1 {2} :=
    UsedTrail.refl.step 2 (h.core.left 2).1 h.core.p.1
  have whole : UsedTrail G 0 3 (1+l+1) s := by
    have q := (beginWalk.append p).step 3 h.core.q.1 (h.core.right 3).1
    have eq : ({2} : Finset (Fin 8)) ∪ s = s := Finset.union_eq_right.mpr (by simpa using i2)
    have last : flip 11 3 = 3 := by decide
    simpa only [eq,Finset.insert_eq_of_mem i3,last] using q
  by_contra proper
  exact no_proper_path h.original proper whole.face.2

end EightBridge
