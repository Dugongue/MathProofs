# Formal auxiliary lemmas

## Degree descent along a polynomial orbit

Over any characteristic-zero field, the derivative equations for the relation polynomials force descent to a constant relation with an explicit degree bound. In the proof for weighted Artinian algebras, the coefficient field can be taken to be the fraction field of the weighted polynomial ring. The construction of the orbit and the initial equality of weighted degrees appear in the mathematical proof.

```lean
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.Linarith

open Polynomial

theorem orbit_relation_descent {K : Type*} [Field K] [CharZero K] {m : ℕ}
    (F : Fin m → K[X]) (H : Fin m → Fin m → K[X])
    (d : Fin m → ℚ) (B s : ℚ) (hB : 0 ≤ B) (hs : s ≤ B)
    (der : ∀ i, (F i).derivative = ∑ j, H i j * F j)
    (control : ∀ i j, H i j ≠ 0 → j < i ∧
      B * ((H i j).natDegree : ℚ) ≤ d i - s - d j)
    (start : Fin m) (hstart : F start ≠ 0)
    (sharp : d start = B * ((F start).natDegree : ℚ)) :
    ∃ j, F j ≠ 0 ∧ (F j).natDegree = 0 ∧ d j ≤ (start.val : ℚ) * (B - s) := by
  classical
  let defect (i : Fin m) : ℚ := d i - B * ((F i).natDegree : ℚ)
  have descend (i : Fin m) : F i ≠ 0 → ∃ j, F j ≠ 0 ∧
      (F j).natDegree = 0 ∧ d j ≤ defect i + (i.val : ℚ) * (B - s) := by
    induction i using Fin.strong_induction_on with
    | _ i ih =>
      intro hFi
      by_cases hi : (F i).natDegree = 0
      · refine ⟨i, hFi, hi, ?_⟩
        simpa [defect, hi] using
          (show d i ≤ d i + (i.val : ℚ) * (B - s) from
            le_add_of_nonneg_right (mul_nonneg (Nat.cast_nonneg _) (sub_nonneg.mpr hs)))
      have hd : (F i).derivative ≠ 0 := Polynomial.derivative_ne_zero.mpr hi
      let k := (F i).derivative.natDegree
      have hc : (F i).derivative.coeff k ≠ 0 := by
        simpa only [k, Polynomial.coeff_natDegree] using (Polynomial.leadingCoeff_ne_zero.mpr hd)
      have term : ∃ j, (H i j * F j).coeff k ≠ 0 := by
        by_contra! h
        apply hc
        rw [der i, Polynomial.finsetSum_coeff]
        exact Finset.sum_eq_zero fun j _ => h j
      obtain ⟨j, hj⟩ := term
      have hp : H i j * F j ≠ 0 := by intro hz; simp [hz] at hj
      have hH : H i j ≠ 0 := left_ne_zero_of_mul hp
      have hF : F j ≠ 0 := right_ne_zero_of_mul hp
      obtain ⟨lt, bound⟩ := control i j hH
      have ha : k ≤ (H i j).natDegree + (F j).natDegree := by
        rw [← Polynomial.natDegree_mul hH hF]
        exact Polynomial.le_natDegree_of_ne_zero hj
      have hk : k + 1 = (F i).natDegree := by
        dsimp [k]
        rw [Polynomial.natDegree_derivative]
        omega
      have ht : ((F i).natDegree : ℚ) ≤ ((H i j).natDegree : ℚ) + ((F j).natDegree : ℚ) + 1 := by
        exact_mod_cast (show (F i).natDegree ≤ (H i j).natDegree + (F j).natDegree + 1 by omega)
      have hprev : defect j ≤ defect i + (B - s) := by
        dsimp [defect]
        nlinarith [mul_le_mul_of_nonneg_left ht hB]
      obtain ⟨l, hl, hal, dl⟩ := ih j lt hF
      refine ⟨l, hl, hal, ?_⟩
      have idx : (j.val : ℚ) + 1 ≤ (i.val : ℚ) := by
        exact_mod_cast (show j.val + 1 ≤ i.val from lt)
      nlinarith [mul_le_mul_of_nonneg_right idx (sub_nonneg.mpr hs)]
  obtain ⟨j, hj, hdeg, hbound⟩ := descend start hstart
  exact ⟨j, hj, hdeg, by simpa [defect, sharp] using hbound⟩
```

## A missing valuation over the binary Laurent-series field

When two nonzero Laurent series over the binary field sum to a monomial of order $h$, their product cannot have order $2h$. This proves the middle-order exclusion in the valuation example.

```lean
import Mathlib.RingTheory.LaurentSeries
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

theorem binary_laurent_gap (h : ℤ) (x y : LaurentSeries (ZMod 2))
    (hx : x ≠ 0) (hy : y ≠ 0) (hs : x + y = HahnSeries.single h 1) :
    (x * y).order ≠ 2 * h := by
  intro hp
  rw [HahnSeries.order_mul hx hy] at hp
  have coeffEq (j : ℤ) := congrArg (fun z : LaurentSeries (ZMod 2) => z.coeff j) hs
  have smaller (a b : LaurentSeries (ZMod 2)) (ha : a ≠ 0)
      (hab : a + b = HahnSeries.single h 1) (lt : a.order < h) (gt : h < b.order) : False := by
    have eqn := congrArg (fun z : LaurentSeries (ZMod 2) => z.coeff a.order) hab
    change (a + b).coeff a.order = _ at eqn
    rw [HahnSeries.coeff_add, HahnSeries.coeff_eq_zero_of_lt_order (lt.trans gt),
      add_zero, HahnSeries.coeff_single_of_ne lt.ne] at eqn
    exact ha (HahnSeries.coeff_order_eq_zero.mp eqn)
  rcases lt_trichotomy x.order h with low | mid | high
  · exact smaller x y hx hs low (by omega)
  · have yo : y.order = h := by omega
    have ex : x.coeff h ≠ 0 := mid ▸ (HahnSeries.coeff_order_eq_zero.not.mpr hx)
    have ey : y.coeff h ≠ 0 := yo ▸ (HahnSeries.coeff_order_eq_zero.not.mpr hy)
    have eqn := coeffEq h
    change (x + y).coeff h = _ at eqn
    simp only [HahnSeries.coeff_add, HahnSeries.coeff_single_same] at eqn
    exact (by decide : ∀ a b : ZMod 2, a ≠ 0 → b ≠ 0 → a + b ≠ 1) _ _ ex ey eqn
  · exact smaller y x hy (by simpa [add_comm] using hs) (by omega) high
```
