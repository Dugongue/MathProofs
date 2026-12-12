import Mathproof.TensorGeometry.BlockPath
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.Linarith

/-!
# A midpoint price beats every bipartition

Take the direct sum of a d-dimensional wire AB and a d-dimensional wire BC.
All three parties see the block label. In the expanded n-fold product,
choosing AB in k copies gives a path of dimensions (d^k, d^(n-k)).
There are binomial(n,k) such blocks, indexed below by a second finite label.

Putting A,B,C at 0, 1/2, 1 gives spectral value √d + √d by the wire and
direct sum rules of OpenAI's *Euclidean geometry in the asymptotic spectrum
of tensors*. The three cut ranks are d+1, 2d, d+1. The squared midpoint
value 4d is strictly smaller than the square of every cut rank for d > 1.

We prove finite estimates for the expanded block tensor over any field.
With 2m copies, the optimum lies between (4d)^m / (2m+1) and (4d)^m.
Taking roots gives the midpoint prediction. No existence theorem for a
spectral point is used in the proof of the estimates.
-/

open BlockPath (Extract)

namespace BlockPath

open Finset

abbrev Blocks (n : ℕ) := Σ k : Fin (n+1), Fin (n.choose k.val)

def leftDim (d n : ℕ) (i : Blocks n) := d ^ i.1.val

def rightDim (d n : ℕ) (i : Blocks n) := d ^ (n - i.1.val)

def labels (d n : ℕ) : ℕ :=
  ∑ i : Blocks n, min (leftDim d n i) (rightDim d n i)

theorem count_labels (d n : ℕ) :
    labels d n = ∑ k ∈ range (n+1), n.choose k * min (d^k) (d^(n-k)) := by
  unfold labels
  rw [Fintype.sum_sigma, ← Fin.sum_univ_eq_sum_range]
  simp [leftDim, rightDim]

theorem midpoint_rate (K : Type) [Field K] (d m : ℕ) (hd : 1 < d) :
    (∀ (U : Type) [Fintype U] [DecidableEq U],
      Extract K (leftDim d (2*m)) (rightDim d (2*m)) U →
      Fintype.card U ≤ labels d (2*m)) ∧
    (∃ (U : Type) (_ : Fintype U) (_ : DecidableEq U),
      Extract K (leftDim d (2*m)) (rightDim d (2*m)) U ∧
      Fintype.card U = labels d (2*m)) ∧
    labels d (2*m) ≤ (4*d)^m ∧ (4*d)^m ≤ (2*m+1) * labels d (2*m) ∧
    4*d < (d+1)^2 ∧ 4*d < (2*d)^2 := by
  obtain ⟨hu, hl⟩ := exact_subrank K (leftDim d (2*m)) (rightDim d (2*m))
  refine ⟨hu, hl, ?_, ?_, ?_, ?_⟩
  · rw [count_labels]
    calc
      _ ≤ ∑ k ∈ range (2*m+1), (2*m).choose k * d^m := by
        refine sum_le_sum fun k _ => Nat.mul_le_mul_left _ ?_
        rcases le_total k m with h | h
        · exact (min_le_left _ _).trans (Nat.pow_le_pow_right (by omega) h)
        · exact (min_le_right _ _).trans (Nat.pow_le_pow_right (by omega) (by omega))
      _ = (4*d)^m := by rw [← sum_mul, Nat.sum_range_choose, pow_mul, mul_pow]; rfl
  · rw [count_labels, mul_pow]
    calc
      _ ≤ ((2*m+1) * (2*m).choose m) * d^m :=
        Nat.mul_le_mul_right _ (Nat.four_pow_le_two_mul_add_one_mul_central_binom m)
      _ ≤ _ := by
        rw [mul_assoc]
        refine Nat.mul_le_mul_left _ ?_
        have h := single_le_sum
          (f := fun k => (2*m).choose k * min (d^k) (d^(2*m-k)))
          (fun _ _ => Nat.zero_le _) (show m ∈ range (2*m+1) by rw [mem_range]; omega)
        simpa only [show 2*m-m = m by omega, min_self] using h
  · nlinarith
  · nlinarith

end BlockPath
