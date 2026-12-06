import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.ZMod.Basic
import Mathlib.NumberTheory.SumFourSquares
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace QuadraticIntegralFibres

open scoped BigOperators

def triangular {R : Type*} [CommRing R] (x : R) : R := x * (x + 1)

def positivePair {R : Type*} [CommRing R] (x y : R) : R :=
  x ^ 2 + x * y + y ^ 2

/-- The coordinates of a fixed system of quadratic equations. The unit
equation makes the factor v a unit over every coefficient ring. -/
def System {R : Type*} [CommRing R] (t v z u : R)
    (a b r : Fin 4 → R) : Prop :=
  v * z = 1 ∧ u = v * t ∧
    (∑ i, (triangular (a i) + triangular (b i))) +
      4 * u ^ 2 + positivePair (r 0) (r 1) + positivePair (r 2) (r 3) = 2

def Realizable {R : Type*} [CommRing R] (t : R) : Prop :=
  ∃ v z u : R, ∃ a b r : Fin 4 → R, System t v z u a b r

private theorem realize_of_squares {R : Type*} [CommRing R]
    (t v z u : R) (a : Fin 4 → R) (hv : v * z = 1) (hu : u = v * t)
    (hs : ∑ i, a i ^ 2 = 1 - 2 * u ^ 2) : Realizable t := by
  refine ⟨v, z, u, a, fun i => a i - 1, 0, hv, hu, ?_⟩
  have hzero : positivePair (0 : R) 0 = 0 := by simp [positivePair]
  simp only [Pi.zero_apply, hzero, add_zero]
  have hsum : (∑ i, (triangular (a i) + triangular (a i - 1))) =
      2 * (∑ i, a i ^ 2) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    unfold triangular
    ring
  rw [hsum, hs]
  ring

private theorem triangular_nonneg (x : ℤ) : 0 ≤ triangular x := by
  rcases le_or_gt 0 x with h | h
  · exact mul_nonneg h (by omega)
  · exact mul_nonneg_of_nonpos_of_nonpos h.le (by omega)

private theorem positivePair_nonneg (x y : ℤ) : 0 ≤ positivePair x y := by
  unfold positivePair
  nlinarith [sq_nonneg x, sq_nonneg y, sq_nonneg (x + y)]

/-- The quadratic system over the integers tests whether its parameter is zero. -/
theorem integral_iff_zero (t : ℤ) : Realizable t ↔ t = 0 := by
  constructor
  · rintro ⟨v, z, u, a, b, r, hv, hu, h⟩
    have hv0 : v ≠ 0 := by
      intro hzero
      simp [hzero] at hv
    have hsum : 0 ≤ ∑ i, (triangular (a i) + triangular (b i)) :=
      Finset.sum_nonneg fun i _ => add_nonneg (triangular_nonneg _) (triangular_nonneg _)
    have hu0 : u = 0 := by
      by_contra hne
      have hsq : 0 < u ^ 2 := sq_pos_of_ne_zero hne
      have hlarge : 1 ≤ u ^ 2 := by omega
      have hr₁ := positivePair_nonneg (r 0) (r 1)
      have hr₂ := positivePair_nonneg (r 2) (r 3)
      linarith
    rw [hu0, eq_comm] at hu
    exact (mul_eq_zero.mp hu).resolve_left hv0
  · rintro rfl
    refine realize_of_squares 0 1 1 0 ![1, 0, 0, 0] (by norm_num) (by norm_num) ?_
    norm_num [Fin.sum_univ_succ]

/-- Every rational parameter admits a rational point. -/
theorem rational_point (t : ℚ) : Realizable t := by
  by_cases ht : t = 0
  · subst t
    refine realize_of_squares 0 1 1 0 ![1, 0, 0, 0] (by norm_num) (by norm_num) ?_
    norm_num [Fin.sum_univ_succ]
  · refine realize_of_squares t (2 / (3 * t)) (3 * t / 2) (2 / 3)
      ![-1 / 3, 0, 0, 0] ?_ ?_ ?_
    · field_simp [ht]
    · field_simp [ht]
    · norm_num [Fin.sum_univ_succ]

/-- Every residue parameter admits a point, including modulo powers of two. -/
theorem modular_point (n : ℕ) [NeZero n] (t : ZMod n) : Realizable t := by
  let w : ZMod n := 1 - 2 * t ^ 2
  obtain ⟨a, b, c, d, h⟩ := Nat.sum_four_squares w.val
  have hm : (a : ZMod n) ^ 2 + (b : ZMod n) ^ 2 + (c : ZMod n) ^ 2 +
      (d : ZMod n) ^ 2 = w := by
    rw [← ZMod.natCast_zmod_val w]
    simpa only [Nat.cast_add, Nat.cast_pow] using congrArg (fun q : ℕ => (q : ZMod n)) h
  apply realize_of_squares t 1 1 t ![a, b, c, d] (by simp) (by simp)
  simpa [w, Fin.sum_univ_succ, add_assoc] using hm

theorem integral_and_local (t : ℤ) :
    (Realizable t ↔ t = 0) ∧ Realizable (t : ℚ) ∧
      ∀ (n : ℕ) [NeZero n], Realizable (t : ZMod n) :=
  ⟨integral_iff_zero t, rational_point _, fun n _ => modular_point n _⟩

end QuadraticIntegralFibres

