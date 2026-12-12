import Mathproof.TensorGeometry.ExtremalPrices
import Mathlib.Data.Nat.Choose.Vandermonde
import Mathlib.Algebra.CharP.Lemmas
import Mathlib.RingTheory.Polynomial.Basic

/-!
# Weighted tricolored sum-free bounds in finite abelian p-groups

The cyclic factors can have different prime-power orders. Frobenius makes
the binomial coefficient at index q − 1 a detector of residue q − 1 in
characteristic p. Two Vandermonde expansions then express a zero-sum
test as a three-site tensor on triples of indices of total degree q − 1.

This gives a division-free form of the group algebra bound for tricolored
sum-free sets, with independent geometric weights in each cyclic factor.
-/

namespace PrimePowerFilter

open Finset Polynomial

variable {p : ℕ} [Fact p.Prime]

private theorem residue (k n : ℕ) :
    ((n.choose (p ^ k - 1) : ℕ) : ZMod p) =
      if n % (p ^ k) = p ^ k - 1 then 1 else 0 := by
  have hp : 0 < p ^ k := pow_pos (Fact.out : Nat.Prime p).pos _
  have step (m : ℕ) :
      (((m + p ^ k).choose (p ^ k - 1) : ℕ) : ZMod p) = (m.choose (p ^ k - 1) : ZMod p) := by
    rw [← coeff_X_add_one_pow, ← coeff_X_add_one_pow, pow_add,
      add_pow_char_pow X 1 p k, one_pow, mul_add, mul_one, coeff_add, coeff_mul_X_pow',
      if_neg (by omega), zero_add]
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n < p ^ k
    · rw [Nat.mod_eq_of_lt hn]
      by_cases e : n = p ^ k - 1
      · rw [if_pos e, e, Nat.choose_self, Nat.cast_one]
      · rw [if_neg e, Nat.choose_eq_zero_of_lt (by omega), Nat.cast_zero]
    · have hs := step (n - p ^ k)
      rw [Nat.sub_add_cancel (le_of_not_gt hn)] at hs
      rw [hs, ih _ (by omega), ← Nat.mod_eq_sub_mod (le_of_not_gt hn)]

private theorem zero_test (k : ℕ) (x y z : ZMod (p ^ k)) :
    (if x + y + z = 0 then (1 : ZMod p) else 0) =
      ((x.val + (y.val + (z - 1).val)).choose (p ^ k - 1) : ZMod p) := by
  rw [residue, ← ZMod.val_natCast, Nat.cast_add, Nat.cast_add, ZMod.natCast_zmod_val,
    ZMod.natCast_zmod_val, ZMod.natCast_zmod_val, ← add_assoc, ← add_sub_assoc]
  have val : (-1 : ZMod (p ^ k)).val = p ^ k - 1 := by
    generalize hn : p ^ k = n
    have hp : 0 < n := hn ▸ pow_pos (Fact.out : Nat.Prime p).pos _
    cases n with
    | zero => omega
    | succ n => exact ZMod.val_neg_one n
  rw [← val]
  simp only [(ZMod.val_injective (p ^ k)).eq_iff, sub_eq_iff_eq_add, neg_add_cancel]

private abbrev T (d : ℕ) := Σ a : ↥(antidiagonal d), ↥(antidiagonal a.val.2)

variable {d : ℕ}

private theorem degrees (t : T d) :
    t.1.val.1 + (t.2.val.1 + t.2.val.2) = d := by
  rw [mem_antidiagonal.mp t.2.property]
  exact mem_antidiagonal.mp t.1.property

private def left (t : T d) : Fin (d + 1) := ⟨t.1.val.1, by have h := degrees t; omega⟩
private def middle (t : T d) : Fin (d + 1) := ⟨t.2.val.1, by have h := degrees t; omega⟩
private def right (t : T d) : Fin (d + 1) := ⟨t.2.val.2, by have h := degrees t; omega⟩

private theorem vandermonde (x y z d : ℕ) :
    ((x + (y + z)).choose d : ZMod p) =
      ∑ t : T d, (x.choose (left t).val : ZMod p) *
        ((y.choose (middle t).val : ZMod p) * (z.choose (right t).val : ZMod p)) := by
  rw [Nat.add_choose_eq, Nat.cast_sum, Fintype.sum_sigma,
    Finset.sum_subtype (antidiagonal d) (fun _ => Iff.rfl)]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Nat.cast_mul, Nat.add_choose_eq, Nat.cast_sum,
    Finset.sum_subtype (antidiagonal a.val.2) (fun _ => Iff.rfl), Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => by rw [Nat.cast_mul]; rfl

/-- Geometric weights avoiding division, even at zero parameters. -/
def weight (a b : ℕ) (j : Fin (d + 1)) := a ^ j.val * b ^ (d - j.val)

private theorem weight_product (a b : ℕ) (t : T d) :
    weight a b (left t) * (weight a b (middle t) * weight a b (right t)) =
      (a * b ^ 2) ^ d := by
  have total : (left t).val + ((middle t).val + (right t).val) = d := degrees t
  have rest : d - (left t).val + (d - (middle t).val + (d - (right t).val)) = 2 * d := by omega
  calc
    _ = (a ^ (left t).val * (a ^ (middle t).val * a ^ (right t).val)) *
        (b ^ (d - (left t).val) * (b ^ (d - (middle t).val) * b ^ (d - (right t).val))) := by
      unfold weight
      ac_rfl
    _ = _ := by rw [← pow_add, ← pow_add, ← pow_add, ← pow_add, total, rest,
      mul_pow, pow_mul]

variable {I U : Type} [Fintype I] [Fintype U]

/-- The three lists may be different. The only coordinatewise zero sums
are exactly the triples with coincident labels. For every choice of
integer weights a and b, the label count obeys the product bound. -/
theorem matching_bound (k : I → ℕ) (x y z : U → ∀ i, ZMod (p ^ k i))
    (matching : ∀ u v w, (∀ i, x u i + y v i + z w i = 0) ↔ u = v ∧ v = w)
    (a b : I → ℕ) :
    Fintype.card U ^ 3 * (∏ i, (a i * b i ^ 2) ^ (p ^ k i - 1)) ≤
      (∏ i, ∑ j : Fin (p ^ k i - 1 + 1), weight (a i) (b i) j) ^ 3 := by
  classical
  let d (i : I) := p ^ k i - 1
  let W (s : ∀ i, Fin (d i + 1)) := ∏ i, weight (a i) (b i) (s i)
  have price : (∑ s, W s) ≤ ∏ i, ∑ j : Fin (d i + 1), weight (a i) (b i) j := by
    rw [Fintype.prod_sum]
  let f (x : U → ∀ i, ZMod (p ^ k i)) (s : ∀ i, Fin (d i + 1)) (u : U) :=
    ∏ i, ((x u i).val.choose (s i).val : ZMod p)
  refine SupportPrices.weight_bound (fun t : ∀ i, T (d i) => fun i => left (t i))
    (fun t => fun i => middle (t i)) (fun t => fun i => right (t i))
    (f x) (f y) (f (fun u i => z u i - 1)) ?_ W W W price price price ?_
  · intro u v w
    have h (i : I) : (if x u i + y v i + z w i = 0 then (1 : ZMod p) else 0) =
        ∑ t : T (d i), ((x u i).val.choose (left t).val : ZMod p) *
          (((y v i).val.choose (middle t).val : ZMod p) *
            ((z w i - 1).val.choose (right t).val : ZMod p)) :=
      (zero_test (k i) _ _ _).trans (vandermonde _ _ _ _)
    simp only [f, ← Finset.prod_mul_distrib]
    rw [← Fintype.prod_sum (fun i (t : T (d i)) =>
      ((x u i).val.choose (left t).val : ZMod p) *
        (((y v i).val.choose (middle t).val : ZMod p) *
          ((z w i - 1).val.choose (right t).val : ZMod p)))]
    simp only [← h]
    by_cases e : u = v ∧ v = w
    · rw [if_pos e]
      simp [(matching u v w).mpr e]
    · obtain ⟨i, hi⟩ := not_forall.mp (fun h => e ((matching u v w).mp h))
      rw [if_neg e]
      exact (Finset.prod_eq_zero (mem_univ i) (if_neg hi)).symm
  · intro t
    simp only [W, ← Finset.prod_mul_distrib, weight_product]
    exact le_rfl

end PrimePowerFilter

#print axioms PrimePowerFilter.matching_bound
