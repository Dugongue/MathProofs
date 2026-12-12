import Mathproof.ManinCubicHub
import Mathproof.ManinSquareBlocks
import Mathlib.Order.Interval.Finset.Nat

/-!
# Simultaneous agreement on disjoint square intervals

A fixed component of a cubic graph and a fixed quadratic image give the
same answers on a marked ray. Each row of a uniformly enumerable array
can be read at the actual positions of the ray on its own set of full
intervals between squares. The program recovers its absolute position
using its own index, the interval number and the offset inside it.
-/

namespace ManinBilinear.SquareAgreement

open FixedMachine FixedImage SquareBlocks CubicEdits ProductEdit MvPolynomial
open Nat.Partrec (Code)
open Encodable (encode)

def band (e a : ℕ) := ∃ n, a.sqrt = slot e n

theorem disjoint {e f a : ℕ} (h : band e a) (k : band f a) : e = f := by
  obtain ⟨n,hn⟩ := h
  obtain ⟨m,hm⟩ := k
  exact (slot_eq (hn.symm.trans hm)).1

private theorem read_at (c : Code) (x a : ℕ) (hs : a.sqrt = slot (encode c) x) :
    V a ↔ 0 ∈ c.eval (Nat.pair x (blockOffset a)) := by
  constructor
  · rintro ⟨⟨⟨k,d⟩,y⟩,h,he⟩
    obtain ⟨hc,hx⟩ := slot_eq (hs.symm.trans h)
    have hcd : c = d := Encodable.encode_injective hc
    subst d
    change x = y at hx
    subst y
    exact Code.evaln_sound (k := k) he
  · intro h
    obtain ⟨k,hk⟩ := Code.evaln_complete.mp h
    exact ⟨((k,c),x),hs,hk⟩

private def position (z : Code × ℕ) : ℕ × ℕ :=
  let i := z.2.unpair.1
  let t := z.2.unpair.2.unpair
  (i, slot (encode (z.1.curry i)) t.1 ^ 2 + t.2)

private theorem position_primrec : Primrec position := by
  have hi : Primrec (fun z : Code × ℕ => z.2.unpair.1) :=
    Primrec.fst.comp (Primrec.unpair.comp Primrec.snd)
  have ht : Primrec (fun z : Code × ℕ => z.2.unpair.2.unpair) :=
    Primrec.unpair.comp (Primrec.snd.comp (Primrec.unpair.comp Primrec.snd))
  exact hi.pair (Primrec.nat_add.comp (Primrec.nat_pow.comp
    (primrec_slot.comp (Primrec.encode.comp (Code.primrec₂_curry.comp Primrec.fst hi))
      (Primrec.fst.comp ht)) (Primrec.const 2)) (Primrec.snd.comp ht))

theorem track {R : ℕ × ℕ → Prop} (h : REPred R) :
    ∃ f : ℕ → ℕ, Primrec f ∧ Function.Injective f ∧
      ∀ i a, band (f i) a → (V a ↔ R (i,a)) := by
  have he : REPred (fun z => R (position z)) := Partrec.comp h position_primrec.to_comp
  have hf : Partrec fun z : Code × ℕ =>
      (Part.assert (R (position z)) fun _ => Part.some ()).map fun _ => (0 : ℕ) :=
    he.map (Computable.const (0 : ℕ)).to₂
  obtain ⟨c,hc⟩ := Code.fixed_point₂ hf.to₂
  refine ⟨fun i => encode (c.curry i), ?_, ?_, ?_⟩
  · exact Primrec.encode.comp (Code.primrec₂_curry.comp (Primrec.const c) Primrec.id)
  · exact fun _ _ hij => (Code.curry_inj (Encodable.encode_injective hij)).2
  · rintro i a ⟨n,hn⟩
    have eq : slot (encode (c.curry i)) n ^ 2 + blockOffset a = a := by
      rw [← hn,blockOffset,Nat.add_sub_of_le (Nat.sqrt_le' a)]
    rw [read_at (c.curry i) n a hn,Code.eval_curry,hc]
    simp [position,eq]

open Finset
open scoped Classical

noncomputable def hits (e N : ℕ) := ((range N).filter (band e)).card

theorem exact_count (e n : ℕ) :
    hits e ((2^(e+1)*n)^2) = 2^(e+1)*n^2 + n := by
  let d := 2^(e+1)
  have hd : 0 < 2^e := pow_pos (by decide) _
  have lo (i : ℕ) : d*i ≤ slot e i := by
    unfold d slot
    rw [pow_succ]
    nlinarith
  have hi (i : ℕ) : slot e i < d*(i+1) := by
    unfold d slot
    rw [pow_succ]
    nlinarith
  let B (i : ℕ) := Ico (slot e i ^ 2) ((slot e i + 1)^2)
  have mem (a i : ℕ) : a ∈ B i ↔ a.sqrt = slot e i := by
    rw [eq_comm (a := Nat.sqrt a),Nat.eq_sqrt']
    exact mem_Ico
  have eq : (range ((d*n)^2)).filter (band e) = (range n).biUnion B := by
    ext a
    simp only [mem_filter,mem_range,band,mem_biUnion,mem,← Nat.sqrt_lt']
    constructor
    · rintro ⟨h, i, he⟩
      refine ⟨i,?_,he⟩
      by_contra! hni
      rw [he] at h
      exact (not_le_of_gt h) ((Nat.mul_le_mul_left d hni).trans (lo i))
    · rintro ⟨i,hin,he⟩
      refine ⟨?_,i,he⟩
      rw [he]
      exact (hi i).trans_le (Nat.mul_le_mul_left d hin)
  have sep : Set.PairwiseDisjoint (↑(range n) : Set ℕ) B := by
    intro i _ j _ hij
    apply Finset.disjoint_left.mpr
    intro a hai haj
    exact hij (slot_eq (((mem a i).mp hai).symm.trans ((mem a j).mp haj))).2
  change ((range ((d*n)^2)).filter (band e)).card = _
  rw [eq,card_biUnion sep]
  have size (i : ℕ) : (B i).card = 2*slot e i + 1 := by
    unfold B
    rw [Nat.card_Ico,show (slot e i + 1)^2 = slot e i ^ 2 + (2*slot e i+1) by ring]
    omega
  simp only [size]
  clear eq sep
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ,ih,pow_succ (2 : ℕ) e]
    unfold slot
    ring

theorem universal_agreement :
    ∃ (G : Program) (S I : Type) (_ : Fintype S) (_ : Fintype I)
      (P : MvPolynomial (Bool ⊕ Vars S I) ℤ),
      P.totalDegree ≤ 3 ∧
      (∀ t x, ∃! c : ℤ, eval (pack t c x) P = 0) ∧
      (∀ n : ℕ, Chain (fun v => eval v P = 0)
        (pack 0 0 (endpoint S I 0 0)) (pack 1 0 (endpoint S I n 1)) ↔
        ∃ x, form G x x = v G n) ∧
      ∀ R : ℕ × ℕ → Prop, REPred R →
        ∃ f : ℕ → ℕ, Primrec f ∧ Function.Injective f ∧
          (∀ i j a, band (f i) a → band (f j) a → i = j) ∧
          (∀ i n, hits (f i) ((2^(f i+1)*n)^2) = 2^(f i+1)*n^2 + n) ∧
          ∀ i a, band (f i) a → ((∃ x, form G x x = v G a) ↔ R (i,a)) := by
  obtain ⟨G,_,hg,_⟩ := universal_line V_re
  obtain ⟨S,I,fs,fi,P,hd,hu,_,_,he⟩ := CubicHub.one_component V_re
  refine ⟨G,S,I,fs,fi,P,hd,hu,fun n => (he n).trans (hg n).symm,?_⟩
  intro R h
  obtain ⟨f,hf,hinj,hh⟩ := track h
  exact ⟨f,hf,hinj,fun _ _ _ hi hj => hinj (disjoint hi hj),
    fun i => exact_count (f i),fun i a ha => (hg a).trans (hh i a ha)⟩

end ManinBilinear.SquareAgreement
