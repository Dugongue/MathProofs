import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Topology.Instances.Matrix
import Mathlib.Topology.Sequences
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Robust finite tests for marker memory

The application uses the optimal-limit and raw-marker minor results of the
binary deletion channel project (FrameClosure and Part1Theorem). They are
explicit hypotheses here. The transfer applies to any family with these
properties. Predictor entries can have either sign and unbounded magnitude.
-/

namespace DeletionTransfer

open Filter Topology Finset
noncomputable section
set_option autoImplicit false

abbrev Word := List Bool

variable {S : Type*} (mass : S → Word → ℝ) (rate : S → ℝ) (C : ℝ)

/-- Pointwise limits of maximizing sequences are attained by optimizers. -/
def ClosedOptimum : Prop :=
  ∀ (u : ℕ → S) (v : Word → ℝ),
    (∀ w, Tendsto (fun i => mass (u i) w) atTop (𝓝 (v w))) →
    Tendsto (fun i => rate (u i)) atTop (𝓝 C) →
    ∃ s, mass s = v ∧ rate s = C

/-- A minor of prescribed size exists at every optimizer supporting the marker. -/
def MarkerMinor (z : Word) (r : ℕ) : Prop :=
  ∀ s, rate s = C → 0 < mass s z →
    ∃ X Y : Fin (r + 1) → Word,
      (Matrix.of fun i j => mass s (X i ++ z ++ Y j)).det ≠ 0

/-- One finite collection of cylinder queries separates an entire rate band
from all real factorizations, including factorizations chosen after the law. -/
theorem uniform_test
    (bounds : ∀ s w, mass s w ∈ Set.Icc (0 : ℝ) 1)
    (cap : ∀ s, rate s ≤ C) (closed : ClosedOptimum mass rate C)
    (z : Word) (r : ℕ) (minor : MarkerMinor mass rate C z r)
    (τ : ℝ) (hτ : 0 < τ) :
    ∃ N : ℕ, ∃ δ : ℝ, 0 < δ ∧
      ∀ s, C - δ < rate s → τ ≤ mass s z →
      ∀ A B : Word → Fin r → ℝ, ∃ x y : Word, x.length ≤ N ∧ y.length ≤ N ∧
        δ < |mass s (x ++ z ++ y) - ∑ k, A x k * B y k| := by
  by_contra! h
  let e : ℕ → ℝ := fun n => 1 / ((n : ℝ) + 1)
  have he : Tendsto e atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  choose u hu hz A B hfit using fun n => h n (e n) (by unfold e; positivity)
  have box : IsCompact (Set.univ.pi (fun _ : Word => Set.Icc (0 : ℝ) 1)) :=
    isCompact_univ_pi fun _ => isCompact_Icc
  have hb (n : ℕ) : mass (u n) ∈ Set.univ.pi (fun _ : Word => Set.Icc (0 : ℝ) 1) :=
    fun w _ => bounds _ w
  obtain ⟨v, _, φ, hφ, hv⟩ := box.tendsto_subseq hb
  have hw (w : Word) : Tendsto (fun j => mass (u (φ j)) w) atTop (𝓝 (v w)) :=
    tendsto_pi_nhds.mp hv w
  have ht : Tendsto (fun n => C - e n) atTop (𝓝 C) := by
    simpa using (tendsto_const_nhds (x := C)).sub he
  have hr : Tendsto (fun n => rate (u n)) atTop (𝓝 C) :=
    ht.squeeze tendsto_const_nhds (fun n => (hu n).le) (fun n => cap _)
  obtain ⟨s, hs, hsC⟩ := closed (fun j => u (φ j)) v hw (hr.comp hφ.tendsto_atTop)
  have hsz : 0 < mass s z := by
    rw [hs]
    exact hτ.trans_le (ge_of_tendsto' (hw z) fun j => hz (φ j))
  obtain ⟨X, Y, hdet⟩ := minor s hsC hsz
  rw [hs] at hdet
  let p : ℕ → Word → Word → ℝ := fun n x y => ∑ k, A n x k * B n y k
  have hp (x y : Word) : Tendsto (fun j => p (φ j) x y) atTop (𝓝 (v (x ++ z ++ y))) := by
    have hclose : ∀ᶠ j in atTop,
        |mass (u (φ j)) (x ++ z ++ y) - p (φ j) x y| ≤ e (φ j) := by
      filter_upwards [hφ.tendsto_atTop.eventually (eventually_ge_atTop x.length),
        hφ.tendsto_atTop.eventually (eventually_ge_atTop y.length)] with j hx hy
      exact hfit (φ j) x y hx hy
    have he' : Tendsto (fun j => e (φ j)) atTop (𝓝 0) := he.comp hφ.tendsto_atTop
    have hl := (hw (x ++ z ++ y)).sub he'
    have hh := (hw (x ++ z ++ y)).add he'
    rw [sub_zero] at hl
    rw [add_zero] at hh
    apply hl.squeeze' hh
    · filter_upwards [hclose] with j hj
      linarith [(abs_le.mp hj).2]
    · filter_upwards [hclose] with j hj
      linarith [(abs_le.mp hj).1]
  have hc : Continuous (fun a : Word → Word → ℝ =>
      (Matrix.of fun i j => a (X i) (Y j)).det) :=
    Continuous.matrix_det (continuous_matrix fun i j =>
      (continuous_apply (Y j)).comp (continuous_apply (X i)))
  have hm : Tendsto (fun j => p (φ j)) atTop (𝓝 (fun x y => v (x ++ z ++ y))) :=
    tendsto_pi_nhds.mpr fun x => tendsto_pi_nhds.mpr fun y => hp x y
  have hd : Tendsto (fun j => (Matrix.of fun i k => p (φ j) (X i) (Y k)).det) atTop
      (𝓝 (Matrix.of fun i k => v (X i ++ z ++ Y k)).det) :=
    hc.continuousAt.tendsto.comp hm
  obtain ⟨j, hj⟩ := (hd.eventually_ne hdet).exists
  let L : Matrix (Fin (r + 1)) (Fin r) ℝ := Matrix.of fun i => A (φ j) (X i)
  let R : Matrix (Fin r) (Fin (r + 1)) ℝ := Matrix.of fun k i => B (φ j) (Y i) k
  have hne : (L * R).det ≠ 0 := hj
  have hle := (Matrix.rank_mul_le_left L R).trans L.rank_le_card_width
  rw [Matrix.rank_of_det_ne_zero hne, Fintype.card_fin, Fintype.card_fin] at hle
  exact Nat.not_succ_le_self r hle

/-- The same tests work on every sufficiently large rectangular block. The
left and right lengths may differ. In a stationary law the sum is the signed
error on the event that the left part ends in x and the right starts in y.
Taking the marker empty gives tests on ordinary two-sided block laws. -/
theorem fixed_window_test
    (bounds : ∀ s w, mass s w ∈ Set.Icc (0 : ℝ) 1)
    (cap : ∀ s, rate s ≤ C) (closed : ClosedOptimum mass rate C)
    (z : Word) (r : ℕ) (minor : MarkerMinor mass rate C z r)
    (τ : ℝ) (hτ : 0 < τ)
    (words : ℕ → Finset Word)
    (prefixSum : ∀ s n w, ∑ u ∈ words n, mass s (u ++ w) = mass s w)
    (suffixSum : ∀ s n w, ∑ u ∈ words n, mass s (w ++ u) = mass s w) :
    ∃ N : ℕ, ∃ δ : ℝ, 0 < δ ∧
      ∀ s, C - δ < rate s → τ ≤ mass s z →
      ∀ L R : ℕ, N ≤ L → N ≤ R →
      ∀ A B : Word → Fin r → ℝ, ∃ x y : Word, x.length ≤ N ∧ y.length ≤ N ∧
        x.length ≤ L ∧ y.length ≤ R ∧
        δ < |∑ u ∈ words (L - x.length), ∑ v ∈ words (R - y.length),
          (mass s (u ++ x ++ z ++ (y ++ v)) - ∑ k, A (u ++ x) k * B (y ++ v) k)| := by
  obtain ⟨N, δ, hd, ht⟩ := uniform_test mass rate C bounds cap closed z r minor τ hτ
  refine ⟨N, δ, hd, ?_⟩
  intro s hs hz L R hL hR A B
  obtain ⟨x, y, hx, hy, hxy⟩ := ht s hs hz
    (fun x k => ∑ u ∈ words (L - x.length), A (u ++ x) k)
    (fun y k => ∑ v ∈ words (R - y.length), B (y ++ v) k)
  refine ⟨x, y, hx, hy, hx.trans hL, hy.trans hR, ?_⟩
  have hm (u : Word) :
      ∑ v ∈ words (R - y.length), mass s (u ++ x ++ z ++ (y ++ v)) =
      mass s (u ++ (x ++ z ++ y)) := by
    simpa only [List.append_assoc] using suffixSum s (R - y.length) (u ++ x ++ z ++ y)
  have hf (u : Word) :
      ∑ v ∈ words (R - y.length), ∑ k, A (u ++ x) k * B (y ++ v) k =
      ∑ k, A (u ++ x) k * ∑ v ∈ words (R - y.length), B (y ++ v) k := by
    rw [sum_comm]
    simp only [mul_sum]
  simp only [sum_sub_distrib, hm, prefixSum, hf]
  rw [sum_comm]
  simp only [sum_mul] at hxy
  exact hxy

end
end DeletionTransfer
