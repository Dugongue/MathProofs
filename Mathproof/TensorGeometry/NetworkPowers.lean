import Mathproof.TensorGeometry.NetworkBlocks

/-!
# Finite extraction from powers of a sum of three wires

Each factor is a direct sum of three blocks, one q-dimensional wire
on each pair of three sites. Expand 3k factors. Group the choices into
three successive words of length k, cyclically renaming the choices in
the second and third words. For each resulting block, the tuple of labels
on an edge with r wires has q^r possible values. We index it by Fin (q^r).

For every field we bound every linear diagonal extraction and construct
one approaching the equilateral price. The loss in the construction comes
from a pigeonhole step and a progression-free subset. The upper bound is
exactly the 3k-th power of the score 3 q^(2/3) in the Euclidean tensor
geometry of OpenAI.
-/

namespace TensorGeometry.Powers

open Finset

abbrev Word (k : ℕ) := Fin k → Fin 3
abbrev Choice (k : ℕ) := Word k × Word k × Word k

def count {k : ℕ} (u : Word k) (i : Fin 3) : ℕ :=
  (univ.filter fun j => u j = i).card

def a (q k : ℕ) (w : Choice k) : ℕ :=
  q ^ (count w.1 0 + count w.2.1 1 + count w.2.2 2)

def b (q k : ℕ) (w : Choice k) : ℕ :=
  q ^ (count w.1 1 + count w.2.1 2 + count w.2.2 0)

def c (q k : ℕ) (w : Choice k) : ℕ :=
  q ^ (count w.1 2 + count w.2.1 0 + count w.2.2 1)

def Extract (K : Type) [Field K] (q k : ℕ) (U : Type) [DecidableEq U] :=
  TensorGeometry.Blocks.Extract K (a q k) (b q k) (c q k) U

private lemma total {k : ℕ} (u : Word k) : count u 0 + count u 1 + count u 2 = k := by
  have hh := card_eq_sum_card_fiberwise (s := univ) (t := univ) (f := u)
    (fun _ _ => mem_univ _)
  rw [Fin.sum_univ_three, card_univ, Fintype.card_fin] at hh
  exact hh.symm

private lemma bounded {k : ℕ} (u : Word k) (i : Fin 3) : count u i < k+1 :=
  Nat.lt_succ_of_le ((card_filter_le _ _).trans (by simp))

private def kind {k : ℕ} (u : Word k) : Fin (k+1) × Fin (k+1) :=
  (⟨_,bounded u 0⟩,⟨_,bounded u 1⟩)

private lemma same {k : ℕ} (u v : Word k) (h : kind u = kind v) :
    count u 0 = count v 0 ∧ count u 1 = count v 1 ∧ count u 2 = count v 2 := by
  have h0 : count u 0 = count v 0 := congrArg (fun t => t.1.val) h
  have h1 : count u 1 = count v 1 := congrArg (fun t => t.2.val) h
  exact ⟨h0,h1,by have := total u; have := total v; omega⟩

private lemma dense (k : ℕ) :
    ∃ S : Finset (Word k), 3^k ≤ (k+1)^2 * S.card ∧
      ∀ u ∈ S, ∀ v ∈ S, kind u = kind v := by
  let H := Fin (k+1) × Fin (k+1)
  let F (t : H) := univ.filter fun u : Word k => kind u = t
  obtain ⟨t,_,ht⟩ := univ.exists_max_image (fun s => (F s).card) univ_nonempty
  refine ⟨F t, ?_, ?_⟩
  · have hc : (univ : Finset (Word k)).card = ∑ s : H, (F s).card :=
      card_eq_sum_card_fiberwise (f := kind) (fun _ _ => mem_univ _)
    have hh := hc.trans_le (sum_le_sum (fun s hs => ht s hs))
    simpa [H, Word, Fintype.card_fun, sq] using hh
  · intro u hu v hv
    exact (mem_filter.mp hu).2.trans (mem_filter.mp hv).2.symm

private lemma balanced {k : ℕ} (q : ℕ) (w : Choice k)
    (h₁ : kind w.2.1 = kind w.1) (h₂ : kind w.2.2 = kind w.1) :
    a q k w = q^k ∧ b q k w = q^k ∧ c q k w = q^k := by
  obtain ⟨h0,h1,h2⟩ := same _ _ h₁
  obtain ⟨g0,g1,g2⟩ := same _ _ h₂
  have ht := total w.1
  unfold a b c
  refine ⟨?_,?_,?_⟩ <;> congr 1 <;> omega

private lemma volume (q k : ℕ) (w : Choice k) : a q k w * b q k w * c q k w = (q^k)^3 := by
  unfold a b c
  rw [← pow_add, ← pow_add, ← pow_mul]
  have h1 := total w.1
  have h2 := total w.2.1
  have h3 := total w.2.2
  congr 1
  omega

private lemma size (k : ℕ) : Fintype.card (Choice k) = 27^k := by
  simp only [Choice, Word, Fintype.card_prod, Fintype.card_fun, Fintype.card_fin,
    ← mul_pow]
  norm_num

theorem optimal (K : Type) [Field K] (q k : ℕ) (hq : 0 < q) :
    (∀ (U : Type) [Fintype U] [DecidableEq U], Extract K q k U →
      Fintype.card U ≤ (27*q^2)^k) ∧
    ∀ n : ℕ, 2*n+1 ≤ q^k →
      ∃ (U : Type) (_ : Fintype U) (_ : DecidableEq U), Extract K q k U ∧
        27^k * (2*n+1) * rothNumberNat n ≤ (k+1)^6 * Fintype.card U := by
  obtain ⟨hi,lo⟩ := Blocks.optimal K (a q k) (b q k) (c q k) ((q^k)^3)
    (pow_pos (pow_pos hq _) _) (volume q k)
  constructor
  · intro U _ _ he
    have hh := hi U he
    rw [size] at hh
    apply (Nat.pow_le_pow_iff_left (by decide : 3 ≠ 0)).mp
    refine hh.trans_eq ?_
    rw [mul_pow, mul_pow, pow_right_comm q 2 k, pow_right_comm (q^k) 2 3]
  · intro n hn
    obtain ⟨S,hs,hk⟩ := dense k
    let P : Finset (Choice k) := S ×ˢ (S ×ˢ S)
    have good (w : Choice k) (hw : w ∈ P) :
        2*n+1 ≤ a q k w ∧ 2*n+1 ≤ b q k w ∧ 2*n+1 ≤ c q k w := by
      obtain ⟨h1,h23⟩ := mem_product.mp hw
      obtain ⟨h2,h3⟩ := mem_product.mp h23
      obtain ⟨ha,hb,hc⟩ := balanced q w (hk _ h2 _ h1) (hk _ h3 _ h1)
      rw [ha,hb,hc]
      exact ⟨hn,hn,hn⟩
    obtain ⟨T,ht,hD⟩ := lo P n good
    refine ⟨P × Fin (2*n+1) × T, inferInstance, _, hD, ?_⟩
    have hc : 27^k ≤ (k+1)^6 * P.card := by
      have h3 := Nat.pow_le_pow_left hs 3
      rw [pow_right_comm 3 k 3, mul_pow, ← pow_mul (k+1) 2 3] at h3
      rw [show (3:ℕ)^3 = 27 by decide] at h3
      simpa [P, card_product, pow_succ, mul_assoc] using h3
    rw [Fintype.card_prod, Fintype.card_prod, Fintype.card_fin, Fintype.card_coe,
      Fintype.card_coe, ht]
    exact (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hc)).trans_eq (by ring)

end TensorGeometry.Powers
