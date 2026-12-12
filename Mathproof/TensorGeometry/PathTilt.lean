import Mathproof.TensorGeometry.BlockPath
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Fin

/-!
# Optimizing the middle site of an arbitrary sum of paths

In a direct sum with positive wire dimensions (a i, b i), put the endpoints
at 0 and 1 and the middle party at t. The direct sum and wire rules of
OpenAI's *Euclidean geometry in the asymptotic spectrum of tensors* give
the value P(t) = ∑ i, (a i)^t (b i)^(1-t).

The finite estimates below identify the optimum exponential growth factor
of shared-label extraction for the expanded powers, with no symmetry
hypothesis. We use exponential tilting, as in the classical Chernoff bound.
The tilt is selected by the sign of a weighted log ratio, including at
both endpoints. A second moment estimate avoids any integrality constraint
on the optimizing frequencies.
-/

namespace PathTilt

open Finset Real

variable {I : Type} [Fintype I]

def dims (a : I → ℕ) (n : ℕ) (u : Fin n → I) := ∏ j, a (u j)

def size (a b : I → ℕ) (n : ℕ) :=
  ∑ u, min (dims a n u) (dims b n u)

noncomputable def weight (a b : I → ℕ) (t : ℝ) (i : I) :=
  exp (t * log (a i) + (1-t) * log (b i))

noncomputable def price (a b : I → ℕ) (t : ℝ) := ∑ i, weight a b t i

private theorem mass (w : I → ℝ) (n : ℕ) :
    (∑ u : Fin n → I, ∏ j, w (u j)) = (∑ i, w i)^n := by
  rw [← Fintype.prod_sum (fun (_ : Fin n) i => w i)]
  simp

private theorem variance (w x : I → ℝ) (V : ℝ)
    (hx : ∑ i, w i * x i = 0) (hv : ∑ i, w i * (x i)^2 = (∑ i, w i) * V)
    (n : ℕ) :
    (∑ u : Fin n → I, (∏ j, w (u j)) * (∑ j, x (u j))^2) =
      (∑ i, w i)^n * (n * V) := by
  have step (z c : ℝ) :
      (∑ i, (w i * c) * (x i + z)^2) = (∑ i, w i) * (V * c + c * z^2) := by
    calc
      _ = ∑ i, ((w i * x i^2) * c + (w i * x i) * (2 * c * z) + w i * (c*z^2)) :=
        sum_congr rfl fun _ _ => by ring
      _ = _ := by rw [sum_add_distrib, sum_add_distrib, ← sum_mul, ← sum_mul,
          ← sum_mul, hx, hv]; ring
  induction n with
  | zero => simp
  | succ n ih =>
    rw [← Equiv.sum_comp (Fin.consEquiv (fun _ : Fin (n+1) => I)), Fintype.sum_prod_type]
    simp only [Fin.consEquiv, Equiv.coe_fn_mk, Fin.prod_univ_succ, Fin.sum_univ_succ,
      Fin.cons_zero, Fin.cons_succ]
    rw [sum_comm]
    simp_rw [step]
    rw [← mul_sum, sum_add_distrib, ← mul_sum, mass, ih, pow_succ, Nat.cast_succ]
    ring

private noncomputable def delta (a b : I → ℕ) (i : I) : ℝ := log (a i) - log (b i)

private theorem balance (a b : I → ℕ) :
    ∃ t ∈ Set.Icc (0 : ℝ) 1,
      let D := ∑ i, weight a b t i * delta a b i
      t * D ≤ 0 ∧ 0 ≤ (1-t)*D := by
  let D (t : ℝ) := ∑ i, weight a b t i * delta a b i
  by_cases h : 0 ≤ D 0
  · exact ⟨0, ⟨le_rfl, zero_le_one⟩, by simpa using h⟩
  by_cases k : D 1 ≤ 0
  · exact ⟨1, ⟨zero_le_one, le_rfl⟩, by simpa using k⟩
  have hc : Continuous D := by unfold D weight; fun_prop
  obtain ⟨t, ht, he⟩ := intermediate_value_Icc zero_le_one hc.continuousOn
    (show (0 : ℝ) ∈ Set.Icc (D 0) (D 1) from ⟨le_of_not_ge h, le_of_not_ge k⟩)
  refine ⟨t, ht, ?_⟩
  change t * D t ≤ 0 ∧ 0 ≤ (1-t)*D t
  simp [he]

private theorem estimate {t L R m r : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1)
    (hm : t*m ≤ 0 ∧ 0 ≤ (1-t)*m) (hr : 0 ≤ r) :
    exp (t*L+(1-t)*R) * (r^2 - (L-R-m)^2) ≤
      r^2 * exp r * min (exp L) (exp R) := by
  obtain ⟨ht0, ht1⟩ := ht
  obtain ⟨hm0, hm1⟩ := hm
  by_cases h : (L-R-m)^2 ≤ r^2
  · have hl : -r ≤ L-R-m := by nlinarith
    have hu : L-R-m ≤ r := by nlinarith
    have he : exp (t*L+(1-t)*R) ≤ exp r * min (exp L) (exp R) := by
      rw [mul_min_of_nonneg _ _ (exp_pos r).le, ← exp_add, ← exp_add, le_min_iff,
        exp_le_exp, exp_le_exp]
      constructor
      · nlinarith [mul_le_mul_of_nonneg_left hl (sub_nonneg.mpr ht1)]
      · nlinarith [mul_le_mul_of_nonneg_left hu ht0]
    rw [mul_comm, mul_assoc]
    exact mul_le_mul (sub_le_self _ (sq_nonneg _)) he (exp_pos _).le (sq_nonneg _)
  · exact le_trans (mul_nonpos_of_nonneg_of_nonpos (exp_pos _).le
      (sub_nonpos.mpr (le_of_not_ge h))) (by positivity)

private noncomputable def totalLog (a : I → ℕ) {n : ℕ} (u : Fin n → I) :=
  ∑ j, log (a (u j))

omit [Fintype I] in
private lemma dim_eq (a : I → ℕ) (ha : ∀ i, 0 < a i) {n : ℕ} (u : Fin n → I) :
    (dims a n u : ℝ) = exp (totalLog a u) := by
  unfold dims totalLog
  rw [Nat.cast_prod, exp_sum]
  exact prod_congr rfl fun j _ => (exp_log (Nat.cast_pos.mpr (ha _))).symm

omit [Fintype I] in
private lemma weight_eq (a b : I → ℕ) (t : ℝ) {n : ℕ} (u : Fin n → I) :
    (∏ j, weight a b t (u j)) = exp (t * totalLog a u + (1-t) * totalLog b u) := by
  unfold weight totalLog
  rw [mul_sum, mul_sum, ← sum_add_distrib, exp_sum]

private theorem upper (a b : I → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (n : ℕ) (s : ℝ) (hs : s ∈ Set.Icc (0 : ℝ) 1) :
    (size a b n : ℝ) ≤ price a b s ^ n := by
  unfold size price
  rw [Nat.cast_sum, ← mass]
  refine sum_le_sum fun u _ => ?_
  rw [Nat.cast_min, dim_eq a ha, dim_eq b hb, weight_eq]
  rcases le_total (totalLog a u) (totalLog b u) with h | h
  · exact (min_le_left _ _).trans (exp_le_exp.mpr
      (by nlinarith [mul_nonneg (sub_nonneg.mpr hs.2) (sub_nonneg.mpr h)]))
  · exact (min_le_right _ _).trans (exp_le_exp.mpr
      (by nlinarith [mul_nonneg hs.1 (sub_nonneg.mpr h)]))

theorem tilted_capacity (K : Type) [Field K] {I : Type} [Fintype I] [Nonempty I]
    (a b : I → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) :
    ∃ t ∈ Set.Icc (0 : ℝ) 1, ∃ V : ℝ, 0 ≤ V ∧ ∀ n : ℕ,
      (∀ (U : Type) [Fintype U] [DecidableEq U],
        BlockPath.Extract K (dims a n) (dims b n) U → Fintype.card U ≤ size a b n) ∧
      (∃ (U : Type) (_ : Fintype U) (_ : DecidableEq U),
        BlockPath.Extract K (dims a n) (dims b n) U ∧ Fintype.card U = size a b n) ∧
      (∀ s ∈ Set.Icc (0 : ℝ) 1, (size a b n : ℝ) ≤ price a b s ^ n) ∧
      price a b t ^ n ≤ 2 * exp (Real.sqrt (2*n*V+1)) * (size a b n : ℝ) := by
  classical
  obtain ⟨t, ht, hd⟩ := balance a b
  let w := weight a b t
  let P := ∑ i, w i
  have hw (i : I) : 0 < w i := exp_pos _
  have hp : 0 < P := sum_pos (fun i _ => hw i) univ_nonempty
  let D := ∑ i, w i * delta a b i
  change t*D ≤ 0 ∧ 0 ≤ (1-t)*D at hd
  let μ := D / P
  let x (i : I) := delta a b i - μ
  have hx : ∑ i, w i * x i = 0 := by
    simp only [x, mul_sub, sum_sub_distrib, ← sum_mul]
    exact sub_eq_zero.mpr (mul_div_cancel₀ D hp.ne').symm
  let V := (∑ i, w i * x i ^ 2) / P
  have hv : 0 ≤ V := div_nonneg
    (sum_nonneg fun i _ => mul_nonneg (hw i).le (sq_nonneg _)) hp.le
  have hv' : ∑ i, w i * x i^2 = P * V := (mul_div_cancel₀ _ hp.ne').symm
  refine ⟨t, ht, V, hv, fun n => ?_⟩
  obtain ⟨h1, h2⟩ := BlockPath.exact_subrank K (dims a n) (dims b n)
  refine ⟨h1, h2, upper a b ha hb n, ?_⟩
  let r := Real.sqrt (2*n*V+1)
  have hr : r^2 = 2*n*V+1 := Real.sq_sqrt (by positivity)
  have hr0 : 0 < r := Real.sqrt_pos.mpr (by positivity)
  have hm : t * (n*μ) ≤ 0 ∧ 0 ≤ (1-t) * (n*μ) := by
    unfold μ
    rw [← mul_div_assoc, ← mul_div_assoc, ← mul_div_assoc, mul_left_comm t,
      mul_left_comm (1-t)]
    exact ⟨div_nonpos_of_nonpos_of_nonneg
      (mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _) hd.1) hp.le,
      div_nonneg (mul_nonneg (Nat.cast_nonneg _) hd.2) hp.le⟩
  have hsum : P^n * r^2 - P^n * (n*V) ≤ r^2 * exp r * (size a b n : ℝ) := by
    have h (u : Fin n → I) : (∏ j, w (u j)) * (r^2 - (∑ j, x (u j))^2) ≤
        r^2 * exp r * (min (dims a n u) (dims b n u) : ℕ) := by
      have e : (∑ j, x (u j)) = totalLog a u - totalLog b u - n*μ := by
        simp [x, delta, totalLog, sum_sub_distrib]
      rw [e, Nat.cast_min, dim_eq a ha, dim_eq b hb, weight_eq]
      exact estimate ht hm hr0.le
    have hh := sum_le_sum (s := univ) (fun u _ => h u)
    simp only [mul_sub, sum_sub_distrib, ← sum_mul, mass, variance w x V hx hv',
      ← mul_sum, ← Nat.cast_sum] at hh
    exact hh
  change P^n ≤ 2 * exp r * (size a b n : ℝ)
  apply le_of_mul_le_mul_left _ (sq_pos_of_pos hr0)
  have hsmall : 2 * (n*V) ≤ r^2 := by rw [hr]; linarith
  linarith only [hsum, mul_le_mul_of_nonneg_left hsmall (pow_nonneg hp.le n)]

end PathTilt
