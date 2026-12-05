# Lean companion

Six theorems passed independent Lean 4.33.0 kernel and transitive-axiom checks. They establish the scalar affine-history criterion, strict monotonicity of the terminating clock codes, impossibility of infinite ticking, recovery of the code from a finite traversal, the forward uniqueness criterion via a path parametrization, and isolation of one integral matrix root coordinate by two commutation tests and the determinant. The full classification of periodic systems and the geometric realizations have written proofs.

```lean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Order.Monotone.Basic
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Tactic.Abel
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FinCases

namespace ExactManinLens

theorem affine_history_iff (q b : ℤ) (hq : 2 ≤ q) :
    (∃ x : ℕ → ℤ, ∀ n, x n = q * x (n + 1) + b) ↔
      ∃ z : ℤ, z = q * z + b := by
  constructor
  · rintro ⟨x, hx⟩
    let y (n : ℕ) : ℤ := (q - 1) * x n + b
    have step (n : ℕ) : y n = q * y (n + 1) := by
      dsimp [y]
      rw [hx n]
      ring
    have hex : ∃ k : ℕ, ∃ n, (y n).natAbs = k := ⟨_, 0, rfl⟩
    classical
    obtain ⟨n, hn⟩ := Nat.find_spec hex
    have hle : Nat.find hex ≤ (y (n+1)).natAbs :=
      Nat.find_min' hex ⟨n+1, rfl⟩
    have hmul := congrArg Int.natAbs (step n)
    rw [Int.natAbs_mul] at hmul
    have hq' : 2 ≤ q.natAbs := by omega
    have hz : (y (n+1)).natAbs = 0 := by
      rw [← hn] at hle
      nlinarith
    have hy : y (n+1) = 0 := by simpa using hz
    dsimp [y] at hy
    exact ⟨x (n+1), by linarith⟩
  · rintro ⟨z, hz⟩
    exact ⟨fun _ => z, fun _ => hz⟩

/-- There are arbitrarily long terminating computations in this clock. -/
def clockCode : ℕ → ℤ
  | 0 => 0
  | n+1 => 4 * clockCode n + 1

theorem clockCode_nonneg (n : ℕ) : 0 ≤ clockCode n := by
  induction n with
  | zero => decide
  | succ n ih => simp only [clockCode]; omega

theorem clockCode_strictMono : StrictMono clockCode := by
  apply strictMono_nat_of_lt_succ
  intro n
  have h := clockCode_nonneg n
  change clockCode n < 4 * clockCode n + 1
  omega

theorem no_infinite_clock : ¬ ∃ c : ℕ → ℤ, ∀ n, c n = 4 * c (n+1) + 1 := by
  intro h
  obtain ⟨z, hz⟩ := (affine_history_iff 4 1 (by decide)).mp h
  omega

/-- A finite traversal with terminal zero has exactly one initial code. -/
theorem finite_clock_code {c : ℕ → ℤ} (n : ℕ)
    (h : ∀ i < n, c i = 4 * c (i+1) + 1) (h0 : c n = 0) :
    c 0 = clockCode n := by
  induction n generalizing c with
  | zero => exact h0
  | succ n ih =>
    have ht := ih (c := fun i => c (i+1)) (by
      intro i hi
      exact h (i+1) (by omega)) h0
    change c 1 = clockCode n at ht
    rw [h 0 (by omega), ht]
    rfl


/-- Integrate a sequence of corrections to the selected successor. -/
def integrate {V : Type*} [AddCommGroup V] (F : V → V) (a : V)
    (u : ℕ → V) : ℕ → V
  | 0 => a
  | n+1 => F (integrate F a u n) + u n

/-- The forward half of the affine-strip fiber formula, with the starting state fixed. -/
def successorEquiv {V : Type*} [AddCommGroup V] (F : V → V)
    (K : AddSubgroup V) (a : V) :
    {x : ℕ → V // x 0 = a ∧ ∀ n, x (n+1) - F (x n) ∈ K} ≃ (ℕ → K) where
  toFun x n := ⟨x.val (n+1) - F (x.val n), x.property.2 n⟩
  invFun u := ⟨integrate F a (fun n => (u n : V)), rfl, fun n => by
    simpa only [integrate, add_sub_cancel_left] using (u n).property⟩
  left_inv x := by
    apply Subtype.ext
    funext n
    induction n with
    | zero => exact x.property.1.symm
    | succ n ih =>
      change F (integrate F a _ n) + (x.val (n+1) - F (x.val n)) = x.val (n+1)
      change integrate F a _ n = x.val n at ih
      rw [ih]
      abel
  right_inv u := by
    funext n
    apply Subtype.ext
    change (F _ + (u n : V)) - F _ = (u n : V)
    abel

/-- Forward paths are unique exactly when the group of allowed corrections is trivial. -/
theorem forward_unique_iff {V : Type*} [AddCommGroup V] (F : V → V)
    (K : AddSubgroup V) (a : V) :
    Subsingleton {x : ℕ → V // x 0 = a ∧ ∀ n, x (n+1) - F (x n) ∈ K}
      ↔ Subsingleton K := by
  let e := successorEquiv F K a
  constructor
  · intro h
    let := h
    refine ⟨fun x y => ?_⟩
    have he := congrArg e (Subsingleton.elim (e.symm (fun _ => x)) (e.symm (fun _ => y)))
    simpa using congrFun he 0
  · intro h
    let := h
    exact ⟨fun x y => e.injective (Subsingleton.elim _ _)⟩


private def unitEntry (i j : Fin 3) : Matrix (Fin 3) (Fin 3) ℤ :=
  fun a b => if a = i ∧ b = j then 1 else 0

def root12 (s : ℤ) : Matrix (Fin 3) (Fin 3) ℤ :=
  fun a b => if a = b then 1 else if a = 0 ∧ b = 1 then s else 0

/-- Two commutation tests and determinant one isolate a unique integral root coordinate.
Commuting with a matrix unit is equivalent to commuting with its elementary transvection. -/
theorem pure_root_coordinate (M : Matrix (Fin 3) (Fin 3) ℤ) (hd : M.det = 1)
    (hA : M * unitEntry 0 2 = unitEntry 0 2 * M)
    (hB : M * unitEntry 2 1 = unitEntry 2 1 * M) : ∃! s, M = root12 s := by
  have a (i j : Fin 3) := congrArg (fun N : Matrix (Fin 3) (Fin 3) ℤ => N i j) hA
  have b (i j : Fin 3) := congrArg (fun N : Matrix (Fin 3) (Fin 3) ℤ => N i j) hB
  have h10 : M 1 0 = 0 := by simpa [Matrix.mul_apply, Fin.sum_univ_three, unitEntry] using a 1 2
  have h20 : M 2 0 = 0 := by simpa [Matrix.mul_apply, Fin.sum_univ_three, unitEntry] using a 2 2
  have h21 : M 2 1 = 0 := by simpa [Matrix.mul_apply, Fin.sum_univ_three, unitEntry] using (a 0 1).symm
  have h02 : M 0 2 = 0 := by simpa [Matrix.mul_apply, Fin.sum_univ_three, unitEntry] using b 0 1
  have h12 : M 1 2 = 0 := by simpa [Matrix.mul_apply, Fin.sum_univ_three, unitEntry] using b 1 1
  have h22 : M 2 2 = M 0 0 := by simpa [Matrix.mul_apply, Fin.sum_univ_three, unitEntry] using (a 0 2).symm
  have h11 : M 1 1 = M 2 2 := by simpa [Matrix.mul_apply, Fin.sum_univ_three, unitEntry] using (b 2 1).symm
  rw [Matrix.det_fin_three] at hd
  simp only [h10, h20, h21, h02, h12, h11, h22, mul_zero, zero_mul, add_zero, sub_zero] at hd
  have hfac : (M 0 0 - 1) * ((M 0 0)^2 + M 0 0 + 1) = 0 := by nlinarith
  have hpos : 0 < (M 0 0)^2 + M 0 0 + 1 := by nlinarith [sq_nonneg (2 * M 0 0 + 1)]
  have h00 : M 0 0 = 1 := by
    rcases mul_eq_zero.mp hfac with h | h <;> omega
  refine ⟨M 0 1, ?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [root12, h10, h20, h21, h02, h12, h11, h22, h00]
  · intro s hs
    simpa [root12] using (congrArg (fun N : Matrix (Fin 3) (Fin 3) ℤ => N 0 1) hs).symm

end ExactManinLens
```
