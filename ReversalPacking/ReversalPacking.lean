import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Complementary rounding combines the reversal idea of Xuda Ye and Zhihan Zhang,
*Factoring Integer Polynomials by Random Projections*, lemma on halving
the total degree, with the cap saturation argument for packing weights.
-/
namespace ReversalPacking
variable {I : Type*} [LinearOrder I]

def Corner (σ : I → I) (c : ℝ) (q : I → ℝ) : Prop :=
  (∀ i, q i + q (σ i) = c) ∧ ∀ i, σ i ≠ i → q i = 0 ∨ q i = c

noncomputable def snap (σ : I → I) (c : ℝ) (p : I → ℝ) (i : I) : ℝ :=
  if σ i = i then c / 2
  else if p i < p (σ i) ∨ (p i = p (σ i) ∧ i < σ i) then 0 else c

theorem snap_corner (σ : I → I) (hσ : Function.Involutive σ)
    (c : ℝ) (p : I → ℝ) : Corner σ c (snap σ c p) := by
  constructor
  · intro i
    by_cases h : σ i = i
    · simp [snap, h]
    have k := Ne.symm h
    unfold snap
    rw [hσ i, if_neg h, if_neg k]
    rcases lt_trichotomy (p i) (p (σ i)) with a | a | a
    · simp [a, a.ne, a.ne', a.not_gt]
    · rcases lt_or_gt_of_ne k with b | b <;> simp [a, b, b.not_gt]
    · simp [a, a.ne', a.not_gt]
  · intro i h
    simp only [snap, if_neg h]
    split <;> simp

noncomputable def floorCost (σ : I → I) (c : ℝ) (i : I) : ℝ :=
  if σ i = i then c ^ 2 / 4 else 0

theorem distance (σ : I → I) (c : ℝ) (p : I → ℝ)
    (hp : ∀ i, 0 ≤ p i) (hs : ∀ i, p i + p (σ i) = c)
    (i : I) :
    |p i - snap σ c p i| = (if σ i = i then 0 else min (p i) (c - p i)) := by
  have a := hs i
  have b := hp (σ i)
  unfold snap
  by_cases h : σ i = i
  · rw [h] at a
    rw [if_pos h, if_pos h, show p i - c / 2 = 0 by linarith, abs_zero]
  rw [if_neg h, if_neg h]
  split
  next t =>
    have l : p i ≤ c - p i := by rcases t with t | ⟨t, _⟩ <;> linarith
    rw [sub_zero, abs_of_nonneg (hp i), min_eq_left l]
  next t =>
    have l : p (σ i) ≤ p i := le_of_not_gt (fun e => t (Or.inl e))
    rw [abs_of_nonpos (by linarith : p i - c ≤ 0), min_eq_right (by linarith)]
    ring


theorem optimal (σ : I → I) (c : ℝ) (p : I → ℝ)
    (hp : ∀ i, 0 ≤ p i) (hs : ∀ i, p i + p (σ i) = c)
    (q : I → ℝ) (hq : Corner σ c q) (i : I) :
    |p i - snap σ c p i| ≤ |p i - q i| := by
  rw [distance σ c p hp hs]
  split
  next => exact abs_nonneg _
  next h =>
    rcases hq.2 i h with e | e
    · rw [e, sub_zero, abs_of_nonneg (hp i)]
      exact min_le_left _ _
    · rw [e, abs_sub_comm]
      exact (min_le_right _ _).trans (le_abs_self _)

theorem local_defect (σ : I → I) (c : ℝ) (p : I → ℝ)
    (hp : ∀ i, 0 ≤ p i) (hs : ∀ i, p i + p (σ i) = c) (i : I) :
    let d := |p i - snap σ c p i|
    d ≤ c / 2 ∧ p i * (c - p i) - floorCost σ c i = d * (c - d) := by
  dsimp only
  rw [distance σ c p hp hs]
  have a := hs i
  have b := hp i
  unfold floorCost
  by_cases h : σ i = i
  · rw [h] at a
    rw [if_pos h, if_pos h, show p i = c / 2 by linarith]
    constructor
    · linarith
    · ring
  rw [if_neg h, if_neg h]
  rcases le_total (p i) (c - p i) with e | e
  · rw [min_eq_left e, sub_zero]
    exact ⟨by linarith, rfl⟩
  · rw [min_eq_right e]
    exact ⟨by linarith, by ring⟩

/-- Weighted stability above the unavoidable fixed point contribution. -/
theorem stability [Fintype I] (σ : I → I) (hσ : Function.Involutive σ)
    (c : ℝ) (p w : I → ℝ) (hp : ∀ i, 0 ≤ p i)
    (hs : ∀ i, p i + p (σ i) = c) (hw : ∀ i, 0 ≤ w i) :
    ∃ q, Corner σ c q ∧
      (∀ r, Corner σ c r → ∀ i, |p i - q i| ≤ |p i - r i|) ∧
      (c / 2) * (∑ i, w i * |p i - q i|) ≤
        ∑ i, w i * (p i * (c - p i) - floorCost σ c i) ∧
      (∑ i, w i * (p i * (c - p i) - floorCost σ c i)) ≤
        c * (∑ i, w i * |p i - q i|) := by
  refine ⟨snap σ c p, snap_corner σ hσ c p, optimal σ c p hp hs, ?_, ?_⟩
  all_goals
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    obtain ⟨a, b⟩ := local_defect σ c p hp hs i
    rw [b, ← mul_assoc (w i), mul_comm _ (w i * _)]
    apply mul_le_mul_of_nonneg_left _ (mul_nonneg (hw i) (abs_nonneg _))
    linarith [abs_nonneg (p i - snap σ c p i)]

end ReversalPacking
#print axioms ReversalPacking.stability
