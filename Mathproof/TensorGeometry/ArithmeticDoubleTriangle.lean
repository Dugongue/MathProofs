import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.NormNum

/-!
# Copying through two parallel binary triangles

A pair of binary indices at each edge is a four-valued wire. A monomial
local map reads one pair of wire values per output label and multiplies it
by an arbitrary integer. In the simultaneous approximation model of OpenAI,
*Arithmetic tensor geometry*, §1, we allow arbitrary multiples of q at
each entry.

The exact minimum squared error for n shared labels is n − 9, truncated
at zero. The extremizer uses nine labels. To see why ten are impossible,
take a wire value used by at least three labels. Its neighboring values
on a second wire each occur at most twice. All remaining values on that
wire occur at most three times.
-/

namespace ArithmeticDoubleTriangle

open Finset

private theorem packing {I : Type} [Fintype I] (x y z : I → Fin 4)
    (h : ∀ i j k, x i = x k → y i = y j → z j = z k → i = j ∧ j = k) :
    Fintype.card I ≤ 9 := by
  classical
  let X := fun a => univ.filter fun i => x i = a
  let Y := fun b => univ.filter fun i => y i = b
  have cX : ∑ a, (X a).card = Fintype.card I := by
    simpa [X] using sum_card_fiberwise_eq_card_filter univ univ x
  have cY : ∑ b, (Y b).card = Fintype.card I := by
    simpa [Y] using sum_card_fiberwise_eq_card_filter univ univ y
  by_contra! hm
  obtain ⟨a, ha⟩ : ∃ a, 3 ≤ (X a).card := by
    by_contra! hsmall
    have hs : (∑ a, (X a).card) ≤ ∑ _a : Fin 4, 2 :=
      sum_le_sum fun i _ => by have := hsmall i; omega
    rw [cX] at hs
    norm_num at hs
    omega
  let N := (X a).image y
  have xy (i j) (hx : x i = x j) (hy : y i = y j) : i = j :=
    (h i j j hx hy rfl).1
  have hN : N.card = (X a).card := by
    apply card_image_of_injOn
    intro i hi j hj hxy
    exact xy _ _ (((mem_filter.mp hi).2).trans (mem_filter.mp hj).2.symm) hxy
  have hb (b : Fin 4) (_ : b ∈ univ) :
      (Y b).card + (if b ∈ N then 1 else 0) ≤ 3 := by
    by_cases hn : b ∈ N
    · rw [if_pos hn]
      obtain ⟨r, hr, hrb⟩ := mem_image.mp hn
      have hra : x r = a := (mem_filter.mp hr).2
      have hsub : X a ∩ Y b ⊆ {r} := by
        intro i hi
        obtain ⟨hi1, hi2⟩ := mem_inter.mp hi
        exact mem_singleton.mpr (xy i r ((mem_filter.mp hi1).2.trans hra.symm)
          ((mem_filter.mp hi2).2.trans hrb.symm))
      have hI := card_le_card hsub
      rw [card_singleton] at hI
      have hinj : Set.InjOn z (↑(X a ∪ Y b) : Set I) := by
        intro i hi j hj hz
        simp only [mem_coe, mem_union, X, Y, mem_filter, mem_univ, true_and] at hi hj
        rcases hi with hi | hi <;> rcases hj with hj | hj
        · exact (h i i j (hi.trans hj.symm) rfl hz).2
        · exact (h r j i (hra.trans hi.symm) (hrb.trans hj.symm) hz.symm).2.symm
        · exact (h r i j (hra.trans hj.symm) (hrb.trans hi.symm) hz).2
        · exact (h j i j rfl (hj.trans hi.symm) hz).1.symm
      have hu := card_le_univ ((X a ∪ Y b).image z)
      rw [card_image_of_injOn hinj, Fintype.card_fin] at hu
      have hcount := card_union_add_card_inter (X a) (Y b)
      omega
    · rw [if_neg hn, add_zero]
      have bound : (Y b).card ≤ (univ.erase a).card := by
        apply card_le_card_of_injOn x
        · intro i hi
          refine mem_erase.mpr ⟨fun hx => hn ?_, mem_univ _⟩
          exact mem_image.mpr ⟨i, mem_filter.mpr ⟨mem_univ _, hx⟩, (mem_filter.mp hi).2⟩
        · intro i hi j hj hx
          exact xy _ _ hx ((mem_filter.mp hi).2.trans (mem_filter.mp hj).2.symm)
      simpa using bound
  have hs := sum_le_sum hb
  rw [sum_add_distrib, cY, sum_boole] at hs
  simp [hN] at hs
  omega

private def x₀ : Fin 9 → Fin 4 := ![0,0,0,1,2,3,1,2,3]
private def y₀ : Fin 9 → Fin 4 := ![1,2,3,0,0,0,2,3,1]
private def z₀ : Fin 9 → Fin 4 := ![1,2,3,1,2,3,0,0,0]

private theorem code : ∀ i j k, x₀ i = x₀ k ∧ y₀ i = y₀ j ∧ z₀ j = z₀ k ↔ i = j ∧ j = k := by
  decide +kernel

theorem double_triangle (n e q : ℕ) (hq : 1 < q) :
    (∃ (x y y' z z' x' : Fin n → Fin 4) (a b c : Fin n → ℤ)
       (G : Fin n → Fin n → Fin n → ℤ),
     (∑ i, ∑ j, ∑ k, ((if i = j ∧ j = k then (1 : ℤ) else 0) -
       (if x i = x' k ∧ y i = y' j ∧ z j = z' k then a i * b j * c k else 0) -
       (q : ℤ) * G i j k).natAbs ^ 2) ≤ e) ↔ n ≤ 9 + e := by
  constructor
  · rintro ⟨x, y, y', z, z', x', a, b, c, G, he⟩
    let E := fun i j k => (if i = j ∧ j = k then (1 : ℤ) else 0) -
      (if x i = x' k ∧ y i = y' j ∧ z j = z' k then a i * b j * c k else 0) -
      (q : ℤ) * G i j k
    let cost := fun i => ∑ j, ∑ k, (E i j k).natAbs ^ 2
    let s := univ.filter fun i => cost i = 0
    have hs : (sᶜ).card ≤ e := by
      calc
        _ = ∑ _i ∈ sᶜ, 1 := by simp
        _ ≤ ∑ i ∈ sᶜ, cost i := by
          refine sum_le_sum fun i hi => Nat.one_le_iff_ne_zero.mpr ?_
          simpa [s] using hi
        _ ≤ ∑ i, cost i := sum_le_sum_of_subset (subset_univ _)
        _ ≤ e := he
    let p := q.minFac
    have : Fact p.Prime := ⟨Nat.minFac_prime (by omega)⟩
    have hq0 : (q : ZMod p) = 0 := (ZMod.natCast_eq_zero_iff _ _).mpr (Nat.minFac_dvd _)
    have eq (i j k : ↥s) :
        (if x i.val = x' k.val ∧ y i.val = y' j.val ∧ z j.val = z' k.val then
          (a i.val : ZMod p) * b j.val * c k.val else 0) =
        if i = j ∧ j = k then 1 else 0 := by
      have h0 : cost i.val = 0 := (mem_filter.mp i.property).2
      simp only [cost, sum_eq_zero_iff, mem_univ, forall_const] at h0
      have hz : E i.val j.val k.val = 0 := by simpa using h0 j.val k.val
      have hc := congrArg (fun w : ℤ => (w : ZMod p)) hz
      symm
      simpa [E, hq0, sub_eq_zero] using hc
    have diag (i : ↥s) :
        (x i.val = x' i.val ∧ y i.val = y' i.val ∧ z i.val = z' i.val) ∧
        (a i.val : ZMod p) ≠ 0 ∧ (b i.val : ZMod p) ≠ 0 ∧ (c i.val : ZMod p) ≠ 0 := by
      have d := eq i i i
      split at d
      · rename_i h
        refine ⟨h, ?_, ?_, ?_⟩ <;> intro hz <;> simp [hz] at d
      · simp at d
    have hp : s.card ≤ 9 := by
      rw [← Fintype.card_coe]
      refine packing (fun i => x i.val) (fun j => y j.val) (fun k => z k.val) ?_
      intro i j k hx hy hz
      have hd := eq i j k
      by_contra hn
      rw [if_neg hn, if_pos ⟨hx.trans (diag k).1.1, hy.trans (diag j).1.2.1,
        hz.trans (diag k).1.2.2⟩] at hd
      exact mul_ne_zero (mul_ne_zero (diag i).2.1 (diag j).2.2.1) (diag k).2.2.2 hd
    rw [card_compl, Fintype.card_fin] at hs
    omega
  · intro h
    obtain ⟨s, _, hcard⟩ := exists_subset_card_eq
      (s := (univ : Finset (Fin n))) (n := min n 9) (by simp)
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card ↥s ≤ Fintype.card (Fin 9) by simp [hcard])
    let g := fun i => if hi : i ∈ s then f ⟨i, hi⟩ else 0
    let x := fun i => x₀ (g i)
    let y := fun i => y₀ (g i)
    let z := fun i => z₀ (g i)
    let a := fun i => if i ∈ s then (1 : ℤ) else 0
    have value (i j k : Fin n) (hi : i ∈ s) :
        (if x i = x k ∧ y i = y j ∧ z j = z k then a i * a j * a k else 0) =
          if i = j ∧ j = k then 1 else 0 := by
      unfold x y z
      simp only [code]
      by_cases hj : j ∈ s
      · by_cases hk : k ∈ s
        · simp [a, g, hi, hj, hk]
        · have hjk : j ≠ k := by rintro rfl; contradiction
          simp [a, hk, hjk]
      · have hij : i ≠ j := by rintro rfl; contradiction
        simp [a, hj, hij]
    refine ⟨x, y, y, z, z, x, a, a, a, fun _ _ _ => 0, ?_⟩
    calc
      _ = ∑ i : Fin n, if i ∈ sᶜ then 1 else 0 := by
        refine sum_congr rfl fun i _ => ?_
        by_cases hi : i ∈ s
        · simp [value i _ _ hi, hi]
        · rw [Fintype.sum_eq_single i (fun j hj => by simp [a, hi, Ne.symm hj])]
          simp [a, hi, apply_ite Int.natAbs]
      _ = (sᶜ).card := by rw [sum_boole]; simp only [Nat.cast_id, filter_mem_eq_inter, univ_inter]
      _ ≤ e := by rw [card_compl, Fintype.card_fin]; omega

end ArithmeticDoubleTriangle

