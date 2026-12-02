import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

namespace HilbertGrochow

def conjugatePairBlock {R : Type*} [CommRing R]
    (t trace normSq step invStep : R) : Matrix (Fin 2) (Fin 2) R :=
  !![0, -normSq * t ^ 2 * invStep; step, trace * t]

theorem conjugatePairBlock_annihilates {R : Type*} [CommRing R]
    (t trace normSq step invStep : R) (h : step * invStep = 1) :
    let C := conjugatePairBlock t trace normSq step invStep
    C * C - (trace * t) • C + (normSq * t ^ 2) • 1 = 0 := by
  have hleft : normSq * t ^ 2 * invStep * step = normSq * t ^ 2 := by
    calc
      _ = (normSq * t ^ 2) * (step * invStep) := by ring
      _ = _ := by rw [h, mul_one]
  dsimp only
  ext i j
  fin_cases i <;> fin_cases j <;> simp [conjugatePairBlock]
  · rw [hleft, neg_add_cancel]
  · ring
  · rw [mul_comm step (normSq * t ^ 2 * invStep), hleft, neg_add_cancel]

def orderedAction {V : Type*} (factor : ℕ → V → V) (v : V) : ℕ → V
  | 0 => v
  | n + 1 => factor n (orderedAction factor v n)

theorem orderedAction_mem {V : Type*} (filtration : ℕ → Set V)
    (factor : ℕ → V → V) (n : ℕ)
    (hstep : ∀ i < n, ∀ v ∈ filtration i, factor i v ∈ filtration (i + 1))
    (v : V) (hv : v ∈ filtration 0) :
    orderedAction factor v n ∈ filtration n := by
  induction n with
  | zero => exact hv
  | succ n ih =>
    exact hstep n (Nat.lt_succ_self n) _ (ih fun i hi =>
      hstep i (Nat.lt_trans hi (Nat.lt_succ_self n)))

theorem orderedAction_annihilates {V : Type*} [Zero V] (filtration : ℕ → Set V)
    (factor : ℕ → V → V) (n : ℕ)
    (hstep : ∀ i < n, ∀ v ∈ filtration i, factor i v ∈ filtration (i + 1))
    (hfinal : ∀ v ∈ filtration n, v = 0) (v : V) (hv : v ∈ filtration 0) :
    orderedAction factor v n = 0 :=
  hfinal _ (orderedAction_mem filtration factor n hstep v hv)

end HilbertGrochow
