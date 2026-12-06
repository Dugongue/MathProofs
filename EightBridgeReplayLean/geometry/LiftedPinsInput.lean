import FixedInput
import TileCaseThree

namespace EightBridge

open EightGeometry
open CoreTileLean (Context P Q D U V low core outside distance xor)

local infixl:65 " +^ " => xor

private abbrev bit (i : Fin 8) := BitVec.ofNat 8 (2^i.val)

private theorem chosen_false {G : BitVec 8 → Prop} {x : BitVec 8} (h : ¬ Chosen G 0 x) :
    chosenLabel G 0 x = false := by
  cases eq : chosenLabel G 0 x
  · rfl
  · exact (h (chosenLabel_true.mp eq)).elim

private theorem hole_false {G : BitVec 8 → Prop} {x : BitVec 8} (h : ¬ Hole G 0 x) :
    holeLabel G 0 x = false := by
  cases eq : holeLabel G 0 x
  · rfl
  · exact (h (holeLabel_true.mp eq)).elim

private theorem core_label_present {G : BitVec 8 → Prop} (h : CoreLabel G) {x : BitVec 8}
    (m : core.contains x = true) : Chosen G 0 x := by
  have table : core = [4,11,5,6,0,12,10,9,15,3] := by decide
  rw [table] at m
  simp only [List.contains_iff_mem,List.mem_cons,List.mem_nil_iff,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact h.p
  · exact h.q
  · exact h.left 0
  · exact h.left 1
  · exact h.left 2
  · exact h.left 3
  · exact h.right 0
  · exact h.right 1
  · exact h.right 2
  · exact h.right 3

private theorem core_label_absent {G : BitVec 8 → Prop} (h : CoreLabel G) {x : BitVec 8}
    (small : x.toNat < 16) (m : core.contains x = false) : ¬ Chosen G 0 x := by
  have table : ∀ x : Fin 256, x.val < 16 → core.contains ⟨x⟩ = false →
      (⟨x⟩ : BitVec 8) ∈ [1,2,7,8,13,14] := by decide +kernel
  have f := table x.toFin small m
  change x ∈ ([1,2,7,8,13,14] : List (BitVec 8)) at f
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at f
  rcases f with rfl|rfl|rfl|rfl|rfl|rfl
  all_goals first | exact h.h1.1 | exact h.h2.1 | exact h.h7.1 | exact h.h8.1 | exact h.h13.1 | exact h.h14.1

private theorem high_mask {x : BitVec 8} (m : x ∈ ([16,32,64] : List (BitVec 8))) :
    ∃ i : Fin 8, 4 ≤ i.val ∧ i ≠ 7 ∧ x = bit i := by
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at m
  rcases m with rfl|rfl|rfl
  · exact ⟨4,by decide,by decide,by decide⟩
  · exact ⟨5,by decide,by decide,by decide⟩
  · exact ⟨6,by decide,by decide,by decide⟩

theorem CenterObstruction.center_min {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    (k : Nat) (t : Trail (Edge G) 4 11 k) : n ≤ k := by
  have a : Edge G 0 4 := ⟨⟨2,by decide⟩,(h.core.left 2).1,h.core.p.1⟩
  have b : Edge G 11 3 := ⟨⟨3,by decide⟩,h.core.q.1,(h.core.right 3).1⟩
  have lower := h.minimum 0 3 _ (bad_iff.mpr ⟨h.original.distTwo,h.original.path,h.original.notShort⟩)
    (((Trail.single a).append t).step b)
  omega

theorem fixed_of_lifted {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    (tower : TowerFacts G) {e f : Fin 8} (lift : LiftedCenter G n e f) (kind : Nat)
    (radius : ∀ x, outside ⟨kind,bit e,bit f⟩ x = true → ¬ Chosen G 0 x)
    (radius241 : kind = 3 → ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x) :
    FixedInput (chosenLabel G 0) (holeLabel G 0) ⟨kind,bit e,bit f⟩ := by
  have bad : ∀ i j, i ≠ j → Bad G (CubeModel.Short G) (leftPort i) (rightPort j) := by
    intro i j ne
    obtain ⟨d,p,no⟩ := bad_iff.mp (h.allPorts i j ne)
    exact ⟨twoApart_iff_dist_two.mpr d,p,no⟩
  have empty := empty_shifted_ports h.original.square h.original.active h.core tower (good_upper_facet h)
    bad (fun k t => (h.length).trans (h.center_min k t)) lift.hiE lift.hiF lift.notDE lift.notDF
    lift.entry lift.exit lift.inner.reach
  have axis {a} (m : a ∈ low) := low_mask_index (List.contains_iff_mem.mpr m)
  have tpos (k : kind = 3) := case_three_tile_poles h.original.square h.original.active lift (radius241 k)
  refine ⟨fun _ _ m => chosenLabel_true.mpr (core_label_present h.core m),
    fun _ s m => chosen_false (core_label_absent h.core s m),
    fun x m => chosen_false (radius x m), ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro g mem
    exact ⟨chosenLabel_true.mpr (tower.poles g mem).1,chosenLabel_true.mpr (tower.poles g mem).2⟩
  · exact ⟨chosenLabel_true.mpr lift.pins.pD,chosenLabel_true.mpr lift.pins.qD,
      chosenLabel_true.mpr lift.entry,chosenLabel_true.mpr lift.exit,
      chosenLabel_true.mpr lift.pins.pDef,chosenLabel_true.mpr lift.pins.qDef⟩
  · intro a mem
    obtain ⟨i,rfl⟩ := axis mem
    exact ⟨chosenLabel_true.mpr (lift.pins.left i),chosenLabel_true.mpr (lift.pins.right i)⟩
  · intro ty g gm ne
    obtain ⟨i,hi,ni,rfl⟩ := high_mask gm
    exact chosenLabel_true.mpr ((tpos ty).1 i hi ni (fun eq => ne (congrArg bit eq)))
  · intro ty g gm ne
    obtain ⟨i,hi,ni,rfl⟩ := high_mask gm
    exact chosenLabel_true.mpr ((tpos ty).2 i hi ni (fun eq => ne (congrArg bit eq)))
  · intro a mem
    obtain ⟨i,rfl⟩ := axis mem
    exact ⟨chosen_false (empty.1 i),chosen_false (empty.2 i)⟩
  · intro x a b
    have h := lift.pins.leftBalanced (atDE x e) ⟨a,b⟩
    change Hole G 0 (flip (flip (flip (flip x 7) e) 7) e) at h
    rw [flip_comm (flip x 7) e 7, flip_cancel, flip_cancel] at h
    exact chosen_false h.1
  · intro x a b
    have h := lift.pins.rightBalanced (atDE x f) ⟨a,b⟩
    change Hole G 0 (flip (flip (flip (flip x 7) f) 7) f) at h
    rw [flip_comm (flip x 7) f 7, flip_cancel, flip_cancel] at h
    exact chosen_false h.1
  · intro x a b
    have h := lift.pins.balancedDef (atDEF x e f) ⟨a,b⟩
    have cancel : atDEF (atDEF x e f) e f = x := by
      change flip (flip (flip (flip (flip (flip x 7) e) f) 7) e) f = x
      rw [flip_comm (flip (flip x 7) e) f 7, flip_comm (flip x 7) e 7, flip_cancel,
        flip_comm (flip x e) f e, flip_cancel, flip_cancel]
    exact hole_false (cancel ▸ h)

end EightBridge
