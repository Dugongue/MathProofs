import ProperData
import WitnessParents

open scoped symmDiff
open Relation
open CoverFaces

namespace ObstructionNine
namespace ProperCertificate

theorem row_injective_bounded {m n : Nat} (hm : m < 512) (hn : n < 512)
    (eq : row m = row n) : m = n := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < 9
  · have h : (⟨i,hi⟩ : Axis) ∈ row m ↔ (⟨i,hi⟩ : Axis) ∈ row n := by rw [eq]
    simp only [row_mem] at h
    cases a : m.testBit i <;> cases b : n.testBit i <;> simp_all
  · have bound : 512 ≤ 2 ^ i := by
      change 2 ^ 9 ≤ 2 ^ i
      exact Nat.pow_le_pow_right (by decide : 0 < (2 : Nat)) (Nat.le_of_not_gt hi)
    rw [Nat.testBit_lt_two_pow (lt_of_lt_of_le hm bound),
      Nat.testBit_lt_two_pow (lt_of_lt_of_le hn bound)]

theorem witness_hasCut {p q : Nat} {k : Axis}
    (h : containsCut witnessCuts p q k = true) :
    ∃ c, valid c = true ∧ c.source = p ∧ c.target = q ∧ c.fixed = k := by
  obtain ⟨c,hc,hfields⟩ := List.any_eq_true.mp h
  have h' : c.source = p ∧ c.target = q ∧ c.fixed = k := by
    simpa only [Bool.and_eq_true, beq_iff_eq, and_assoc] using hfields
  exact ⟨c, List.all_eq_true.mp verifiedCuts c hc, h'⟩

theorem valid_split {c : Cut} (h : valid c = true) :
    onSide c c.source = true ∧ onSide c c.target = false ∧
    ∀ m ∈ support, ∀ n ∈ support, onSide c m = true → onFacet c m = true →
      onFacet c n = true → bits (diagonal m n) = 2 → onSide c n = true := by
  have hinfo : onSide c c.source = true ∧ (!onSide c c.target) = true ∧
      support.all (fun x => support.all (fun y =>
        !(onSide c x && onFacet c x && onFacet c y && (bits (diagonal x y) == 2)) ||
          onSide c y)) = true := by
    simpa only [valid, Bool.and_eq_true, and_assoc] using h
  have targetFalse : onSide c c.target = false := by
    have hh := hinfo.2.1
    cases e : onSide c c.target <;> simp_all
  refine ⟨hinfo.1,targetFalse,?_⟩
  intro m hm n hn ms mf nf d
  have hclose := List.all_eq_true.mp (List.all_eq_true.mp hinfo.2.2 m hm) n hn
  simpa [ms,mf,nf,d] using hclose

theorem cut_blocks {p q : Nat} (hp : p ∈ support) (hq : q ∈ support) {base s : Row}
    (pface : OnFace base s (row p)) {k : Axis} (pinned : k ∉ s)
    (has : containsCut witnessCuts p q k = true) :
    ¬ ReflTransGen (Neighbor (Slice red base s)) (row p) (row q) := by
  obtain ⟨c,hc,cs,ct,ck⟩ := witness_hasCut has
  obtain ⟨sourcePos,targetNeg,propagate⟩ := valid_split hc
  rw [cs] at sourcePos
  rw [ct] at targetNeg
  let P (z : Row) : Prop := ∃ m ∈ support, row m = z ∧ onSide c m = true
  have step {u v : Row} (e : Neighbor (Slice red base s) u v) (hu : P u) : P v := by
    obtain ⟨m,hm,mu,ms⟩ := hu
    obtain ⟨n,hn,nv⟩ := support_row e.2.1.1
    have facet_m : onFacet c m = true := by
      have eq := bit_eq_of_onFace e.1.2 pface mu.symm rfl pinned
      simp [onFacet,ck,cs,eq]
    have facet_n : onFacet c n = true := by
      have eq := bit_eq_of_onFace e.2.1.2 pface nv.symm rfl pinned
      simp [onFacet,ck,cs,eq]
    have dd : bits (diagonal m n) = 2 := by
      rw [bits_dist (lt_of_support hm) (lt_of_support hn),mu,nv]
      exact neighbor_distance e
    exact ⟨n,hn,nv,propagate m hm n hn ms facet_m facet_n dd⟩
  intro pth
  have inductionProof {v} (t : ReflTransGen (Neighbor (Slice red base s)) (row p) v) : P v := by
    induction t with
    | refl => exact ⟨p,hp,rfl,sourcePos⟩
    | tail _ edge ih => exact step edge ih
  obtain ⟨m,hm,eq,pos⟩ := inductionProof pth
  have e := row_injective_bounded (lt_of_support hm) (lt_of_support hq) eq
  subst m
  simp [targetNeg] at pos

theorem helper_sound {p q : Nat} (hp : p ∈ support) (hq : q ∈ support)
    {i j k : Axis} (h : helper supportMask p q i j k = true) :
    red ((row p ∆ {i}) ∆ {k}) ∧ red ((row q ∆ {j}) ∆ {k}) := by
  have hb : supportMask.testBit (flip (flip p i) k) = true ∧
      supportMask.testBit (flip (flip q j) k) = true := by
    simpa only [helper,Bool.and_eq_true] using h
  have one := (verifiedSupport ⟨flip (flip p i) k, flip_bound (flip_bound (lt_of_support hp) i) k⟩).mp hb.1
  have two := (verifiedSupport ⟨flip (flip q j) k, flip_bound (flip_bound (lt_of_support hq) j) k⟩).mp hb.2
  exact ⟨by simpa only [row_flip] using one, by simpa only [row_flip] using two⟩

theorem classify_sound {p q : Nat} (hp : p ∈ support) (hq : q ∈ support)
    {i j : Axis} (ne : i ≠ j)
    (hd : (row p ∆ row q).card = 4) (hi : i ∈ row p ∆ row q) (hj : j ∈ row p ∆ row q) :
    classifies witnessCuts supportMask p q i j = true := by
  have check := List.all_eq_true.mp (List.all_eq_true.mp verifiedPairs p hp) q hq
  have d : bits (diagonal p q) = 4 := (bits_dist (lt_of_support hp) (lt_of_support hq)).trans hd
  simp only [pairCheck, d, beq_self_eq_true, if_true] at check
  have memDirs (k : Axis) (h : k ∈ row p ∆ row q) :
      k ∈ coords.filter (fun k => (diagonal p q).testBit k.val) := by
    apply List.mem_filter.mpr
    refine ⟨by simp [coords],?_⟩
    rw [← row_mem, diagonal, row_xor]
    exact h
  have hc := List.all_eq_true.mp (List.all_eq_true.mp check i (memDirs i hi)) j (memDirs j hj)
  simpa [ne] using hc

end ProperCertificate
end ObstructionNine
