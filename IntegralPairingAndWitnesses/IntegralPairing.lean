import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace IntegralPairing

/-- Remove left and right upper unipotents from a determinant-one matrix. -/
theorem determinantCell (a b c d : ℤ) (h : a * d - b * c = 1) :
    ∃ k m n : ℤ,
      (a % c) * (d % c) - k * c = 1 ∧
      a = a % c + m * c ∧ d = d % c + c * n ∧
      b = k + m * (d % c) + n * (a % c) + m * c * n := by
  let m := a / c
  let n := d / c
  have ha : a % c = a - m * c := by
    have e := Int.emod_add_ediv_mul a c
    dsimp [m]
    linear_combination e
  have hd : d % c = d - c * n := by
    have e := Int.emod_add_ediv_mul d c
    dsimp [n]
    linear_combination e
  refine ⟨b - m * d - n * a + m * c * n, m, n, ?_⟩
  rw [ha, hd]
  refine ⟨?_, by ring, by ring, by ring⟩
  linear_combination h

/-- Incidence equations imposing addition and multiplication on integral wires. -/
theorem arithmeticIncidences (a b s p : ℤ) :
    (∃ j k : ℤ, -b + j = 0 ∧ a - s + j = 0 ∧ k - b = 0 ∧ a * k - p = 0) ↔
      s = a + b ∧ p = a * b := by
  constructor
  · rintro ⟨j, k, hj, hs, hk, hp⟩
    constructor
    · linear_combination hj - hs
    · linear_combination a * hk - hp
  · rintro ⟨rfl, rfl⟩
    exact ⟨b, b, by ring, by ring, by ring, by ring⟩

end IntegralPairing
