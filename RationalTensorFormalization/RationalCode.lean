import Mathlib.Computability.Primrec.List
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

namespace RationalTensorComputability

/-- The triple `(p,n,d)` represents the fraction `(p-n)/(d+1)`.
The representation permits redundant encodings and has a positive denominator at every code. -/
abbrev RationalCode := ℕ × ℕ × ℕ

namespace RationalCode

def value (q : RationalCode) : ℚ :=
  ((q.1 : ℚ) - (q.2.1 : ℚ)) / (q.2.2 + 1)

def zero : RationalCode := (0, 0, 0)
def one : RationalCode := (1, 0, 0)

def plus (a b : RationalCode) : RationalCode :=
  let d := a.2.2 + 1
  let e := b.2.2 + 1
  (a.1 * e + b.1 * d, a.2.1 * e + b.2.1 * d, d * e - 1)

def times (a b : RationalCode) : RationalCode :=
  (a.1 * b.1 + a.2.1 * b.2.1,
   a.1 * b.2.1 + a.2.1 * b.1,
   (a.2.2 + 1) * (b.2.2 + 1) - 1)

def equal (a b : RationalCode) : Bool :=
  let d := a.2.2 + 1
  let e := b.2.2 + 1
  decide (a.1 * e + b.2.1 * d = b.1 * d + a.2.1 * e)

@[simp] theorem value_zero : value zero = 0 := by simp [value, zero]
@[simp] theorem value_one : value one = 1 := by simp [value, one]

private theorem den_product (d e : ℕ) :
    (((d + 1) * (e + 1) - 1 : ℕ) : ℚ) + 1 = ((d : ℚ) + 1) * ((e : ℚ) + 1) := by
  have h : 0 < (d + 1) * (e + 1) := by positivity
  exact_mod_cast Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.mpr (Nat.ne_of_gt h))

theorem value_plus (a b : RationalCode) : value (plus a b) = value a + value b := by
  simp only [value, plus, den_product, Nat.cast_add, Nat.cast_mul, Nat.cast_one]
  have ha : (a.2.2 : ℚ) + 1 ≠ 0 := by positivity
  have hb : (b.2.2 : ℚ) + 1 ≠ 0 := by positivity
  field_simp
  ring

theorem value_times (a b : RationalCode) : value (times a b) = value a * value b := by
  simp only [value, times, den_product, Nat.cast_add, Nat.cast_mul]
  have ha : (a.2.2 : ℚ) + 1 ≠ 0 := by positivity
  have hb : (b.2.2 : ℚ) + 1 ≠ 0 := by positivity
  field_simp
  ring

theorem equal_true_iff (a b : RationalCode) : equal a b = true ↔ value a = value b := by
  have ha : (a.2.2 : ℚ) + 1 ≠ 0 := by positivity
  have hb : (b.2.2 : ℚ) + 1 ≠ 0 := by positivity
  rw [value, value, div_eq_div_iff ha hb]
  simp only [equal, decide_eq_true_eq]
  constructor
  · intro h
    have hq := congrArg (fun n : ℕ => (n : ℚ)) h
    simp only [Nat.cast_add, Nat.cast_mul, Nat.cast_one] at hq
    linear_combination hq
  · intro h
    have hq : (a.1 : ℚ) * ((b.2.2 : ℚ) + 1) + (b.2.1 : ℚ) * ((a.2.2 : ℚ) + 1) =
      (b.1 : ℚ) * ((a.2.2 : ℚ) + 1) + (a.2.1 : ℚ) * ((b.2.2 : ℚ) + 1) := by
      linear_combination h
    exact_mod_cast hq

theorem value_surjective : Function.Surjective value := by
  intro q
  refine ⟨(q.num.toNat, (-q.num).toNat, q.den - 1), ?_⟩
  have hden : ((q.den - 1 : ℕ) : ℚ) + 1 = (q.den : ℚ) := by
    exact_mod_cast Nat.sub_add_cancel q.den_pos
  have hnum : (q.num.toNat : ℚ) - ((-q.num).toNat : ℚ) = (q.num : ℚ) := by
    exact_mod_cast Int.toNat_sub_toNat_neg q.num
  simpa only [value, hden, hnum] using Rat.num_div_den q

open Primrec

theorem prim_plus : Primrec₂ plus := by
  let a := @fst RationalCode RationalCode _ _
  let b := @snd RationalCode RationalCode _ _
  have da := nat_add.comp (snd.comp (snd.comp a)) (const 1)
  have db := nat_add.comp (snd.comp (snd.comp b)) (const 1)
  exact
    (nat_add.comp (nat_mul.comp (fst.comp a) db) (nat_mul.comp (fst.comp b) da)).pair
      ((nat_add.comp (nat_mul.comp (fst.comp (snd.comp a)) db)
          (nat_mul.comp (fst.comp (snd.comp b)) da)).pair
        (nat_sub.comp (nat_mul.comp da db) (const 1)))

theorem prim_times : Primrec₂ times := by
  let a := @fst RationalCode RationalCode _ _
  let b := @snd RationalCode RationalCode _ _
  have ap := fst.comp a
  have an := fst.comp (snd.comp a)
  have bp := fst.comp b
  have bn := fst.comp (snd.comp b)
  have da := nat_add.comp (snd.comp (snd.comp a)) (const 1)
  have db := nat_add.comp (snd.comp (snd.comp b)) (const 1)
  exact
    (nat_add.comp (nat_mul.comp ap bp) (nat_mul.comp an bn)).pair
      ((nat_add.comp (nat_mul.comp ap bn) (nat_mul.comp an bp)).pair
        (nat_sub.comp (nat_mul.comp da db) (const 1)))

theorem prim_equal : Primrec₂ equal := by
  let a := @fst RationalCode RationalCode _ _
  let b := @snd RationalCode RationalCode _ _
  have da := nat_add.comp (snd.comp (snd.comp a)) (const 1)
  have db := nat_add.comp (snd.comp (snd.comp b)) (const 1)
  exact
    (Primrec.eq.comp
      (nat_add.comp (nat_mul.comp (fst.comp a) db) (nat_mul.comp (fst.comp (snd.comp b)) da))
      (nat_add.comp (nat_mul.comp (fst.comp b) da) (nat_mul.comp (fst.comp (snd.comp a)) db))).decide

end RationalCode
end RationalTensorComputability
