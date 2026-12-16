import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Diffuse averaging of finite schedules

All the estimates use finite additivity alone. A single charge works for
arbitrarily many rows, with a different cutoff for each row and tolerance.
-/

namespace DiffuseAveraging

structure Charge where
  mass : Set ℕ → ℝ
  nonneg : ∀ s, 0 ≤ mass s
  total : mass Set.univ = 1
  split : ∀ s t, mass (s ∩ t) + mass (s \ t) = mass s
  finite : ∀ s, s.Finite → mass s = 0

open scoped Classical
noncomputable section

def bit (s : Set ℕ) (n : ℕ) : ℝ := if n ∈ s then 1 else 0

variable {ι : Type*} (μ : Charge)

private theorem restricted (E : ι → Set ℕ) (a : ι → ℝ) (N : ℕ)
    (I : Finset ι) (s : Set ℕ) (b : ℝ)
    (h : ∀ n ∈ s, N ≤ n → b ≤ ∑ i ∈ I, a i * bit (E i) n) :
    b * μ.mass s ≤ ∑ i ∈ I, a i * μ.mass (s ∩ E i) := by
  induction I using Finset.induction_on generalizing s b with
  | empty =>
    rw [Finset.sum_empty]
    by_cases hb : b ≤ 0
    · exact mul_nonpos_of_nonpos_of_nonneg hb (μ.nonneg _)
    have hf : s.Finite := by
      apply (Finset.range N).finite_toSet.subset
      intro n hn
      apply Finset.mem_range.mpr
      by_contra! hN
      exact hb (by simpa using h n hn hN)
    rw [μ.finite s hf, mul_zero]
  | @insert j I hj ih =>
    simp only [Finset.sum_insert hj] at h ⊢
    have left := ih (s ∩ E j) (b - a j) (by
      intro n hn hnN
      have p := h n hn.1 hnN
      rw [bit, if_pos hn.2, mul_one] at p
      linarith)
    have right := ih (s \ E j) b (by
      intro n hn hnN
      have p := h n hn.1 hnN
      rw [bit, if_neg hn.2, mul_zero, zero_add] at p
      exact p)
    have parts : (∑ i ∈ I, a i * μ.mass ((s ∩ E j) ∩ E i)) +
        (∑ i ∈ I, a i * μ.mass ((s \ E j) ∩ E i)) =
        ∑ i ∈ I, a i * μ.mass (s ∩ E i) := by
      rw [← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro i _
      rw [← mul_add, Set.inter_right_comm s (E j) (E i),
        show (s \ E j) ∩ E i = (s ∩ E i) \ E j from
          Set.ext fun _ => ⟨fun h => ⟨⟨h.1.1, h.2⟩, h.1.2⟩,
            fun h => ⟨⟨h.1.1, h.2⟩, h.1.2⟩⟩,
        μ.split]
    have q := add_le_add left right
    rw [parts] at q
    linarith only [q, congrArg (fun x : ℝ => b * x) (μ.split s (E j))]

/-- Every finite signed test passes to the same event marginals.
No common rate of convergence, or even convergence of individual bits, is used. -/
theorem signed_transfer (E : ι → Set ℕ) (a : ι → ℝ) (I : Finset ι) (b : ℝ)
    (h : ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
      b - ε ≤ ∑ i ∈ I, a i * bit (E i) n) :
    b ≤ ∑ i ∈ I, a i * μ.mass (E i) := by
  by_contra! hlt
  let ε := (b - ∑ i ∈ I, a i * μ.mass (E i)) / 2
  obtain ⟨N, hN⟩ := h ε (by unfold ε; linarith)
  have q := restricted μ E a N I Set.univ (b - ε) (fun n _ => hN n)
  simp only [μ.total, mul_one, Set.univ_inter] at q
  unfold ε at q
  linarith

include μ

variable {V : Type*} {K : Type*} [Fintype K]

def Stable (R : V → V → Prop) (S : Set V) : Prop :=
  ∀ v ∈ S, ∀ w ∈ S, ¬ R v w

/-- A finite palette with fixed nonnegative costs may change all its classes
at every stage. If each vertex demand is asymptotically met, one finitely additive
fractional coloring meets every demand exactly as a lower bound, at the same
total cost. The classes may be partial, for instance on growing finite subgraphs. -/
theorem fractional_coloring (R : V → V → Prop)
    (C : K → ℕ → Set V) (stable : ∀ k n, Stable R (C k n))
    (cost : K → ℝ) (hc : ∀ k, 0 ≤ cost k) (d : V → ℝ)
    (cover : ∀ v, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
      d v - ε ≤ ∑ k, cost k * bit {m | v ∈ C k m} n) :
    ∃ ν : Set (Set V) → ℝ,
      (∀ A, 0 ≤ ν A) ∧ ν Set.univ = ∑ k, cost k ∧
      (∀ A B, ν (A ∩ B) + ν (A \ B) = ν A) ∧
      ν {S | ¬ Stable R S} = 0 ∧
      ∀ v, d v ≤ ν {S | v ∈ S} := by
  refine ⟨fun A => ∑ k, cost k * μ.mass (C k ⁻¹' A), ?_, ?_, ?_, ?_, ?_⟩
  · intro A
    exact Finset.sum_nonneg fun k _ => mul_nonneg (hc k) (μ.nonneg _)
  · simp [μ.total]
  · intro A B
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro k _
    rw [← mul_add]
    exact congrArg (fun x => cost k * x) (μ.split (C k ⁻¹' A) (C k ⁻¹' B))
  · apply Finset.sum_eq_zero
    intro k _
    have he : C k ⁻¹' {S | ¬ Stable R S} = ∅ := by
      ext n
      simp [stable k n]
    rw [he, μ.finite _ Set.finite_empty, mul_zero]
  · intro v
    exact signed_transfer μ (fun k => {m | v ∈ C k m}) cost Finset.univ (d v) (cover v)

#print axioms signed_transfer
#print axioms fractional_coloring

end
end DiffuseAveraging
