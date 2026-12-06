import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace SmallIntegralFibre

/-- A plane conic with nonnegative value on integral coordinates. -/
def conic {R : Type*} [CommRing R] (s r : R) : R :=
  s * (s + 1) + r ^ 2 + s * r

/-- The parameter enters only in the quadratic equation u = v t. -/
def HasPoint {R : Type*} [CommRing R] (t : R) : Prop :=
  ∃ v z u s r : R, v * z = 1 ∧ u = v * t ∧ conic s r + 6 * u ^ 2 = 0

theorem conic_nonneg (s r : ℤ) : 0 ≤ conic s r := by
  rcases le_or_gt 0 s with hs | hs
  · have h : 0 ≤ s * (3 * s + 4) := mul_nonneg hs (by omega)
    unfold conic
    nlinarith [sq_nonneg (2 * r + s)]
  · by_cases hneg : s = -1
    · subst s
      have h : 0 ≤ r * (r - 1) := by
        rcases le_or_gt r 0 with hr | hr
        · exact mul_nonneg_of_nonpos_of_nonpos hr (by omega)
        · exact mul_nonneg hr.le (by omega)
      unfold conic
      nlinarith
    · have h : 0 ≤ s * (3 * s + 4) :=
        mul_nonneg_of_nonpos_of_nonpos hs.le (by omega)
      unfold conic
      nlinarith [sq_nonneg (2 * r + s)]

/-- Integral solvability is exactly the zero test. -/
theorem integer_point_iff (t : ℤ) : HasPoint t ↔ t = 0 := by
  constructor
  · rintro ⟨v, z, u, s, r, hv, hu, heq⟩
    have hv0 : v ≠ 0 := by
      intro hzero
      simp [hzero] at hv
    have hu0 : u = 0 := by
      by_contra hne
      have hpos : 0 < u ^ 2 := sq_pos_of_ne_zero hne
      have hnonneg := conic_nonneg s r
      linarith
    rw [hu0] at hu
    exact (mul_eq_zero.mp hu.symm).resolve_left hv0
  · rintro rfl
    exact ⟨1, 1, 0, 0, 0, by norm_num [conic]⟩

/-- Every parameter has a rational point. -/
theorem rational_point (t : ℚ) : HasPoint t := by
  by_cases ht : t = 0
  · subst t
    exact ⟨1, 1, 0, 0, 0, by norm_num [conic]⟩
  · refine ⟨2 / (25 * t), 25 * t / 2, 2 / 25, -24 / 25, 0, ?_, ?_, ?_⟩
    · field_simp [ht]
    · field_simp [ht]
    · norm_num [conic]

/-- If p divides 6t² then the point with v=z=1 and r=0 lifts modulo
every positive power of p. This includes the prime 2 and parameters divisible
by the residue characteristic. -/
theorem lifts_mod_powers (p t : ℤ) (ht : p ∣ 6 * t ^ 2) (n : ℕ) :
    ∃ s : ℤ, p ∣ s ∧ p ^ (n + 1) ∣ s * (s + 1) + 6 * t ^ 2 := by
  induction n with
  | zero =>
    exact ⟨0, dvd_zero p, by simpa using ht⟩
  | succ n ih =>
    obtain ⟨s, ⟨k, hk⟩, ⟨q, hq⟩⟩ := ih
    refine ⟨s - p ^ (n + 1) * q, ⟨k - p ^ n * q, ?_⟩,
      ⟨-2 * k * q + p ^ n * q ^ 2, ?_⟩⟩
    · rw [hk, pow_succ]
      ring
    · calc
        _ = (s * (s + 1) + 6 * t ^ 2) -
            (2 * s + 1) * (p ^ (n + 1) * q) + (p ^ (n + 1) * q) ^ 2 := by ring
        _ = _ := by
          rw [hq, hk]
          simp only [pow_succ]
          ring

theorem integral_rational_and_lifting (t : ℤ) :
    (HasPoint t ↔ t = 0) ∧ HasPoint (t : ℚ) ∧
      ∀ p : ℤ, p ∣ 6 * t ^ 2 → ∀ n : ℕ,
        ∃ s : ℤ, p ∣ s ∧ p ^ (n + 1) ∣ s * (s + 1) + 6 * t ^ 2 :=
  ⟨integer_point_iff t, rational_point _, fun p h n => lifts_mod_powers p t h n⟩

/-- Over an ordered field the conic expression is bounded below by −1/3,
even without the discreteness of integer coordinates. -/
theorem ordered_bound {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (s r u : K) (h : conic s r + 6 * u ^ 2 = 0) :
    18 * u ^ 2 ≤ 1 := by
  unfold conic at h
  nlinarith [sq_nonneg (2 * r + s), sq_nonneg (3 * s + 2)]

/-- At a zero of the affine conic its two partial derivatives do not both
vanish, including in residue characteristics two and three. -/
theorem conic_regular {K : Type*} [Field K] (s r : K) (h : conic s r = 0) :
    2 * s + 1 + r ≠ 0 ∨ 2 * r + s ≠ 0 := by
  by_cases h₁ : 2 * s + 1 + r = 0
  · right
    intro h₂
    have hs : s = -(2 * r) := by linear_combination h₂
    have hthree : 3 * r = 1 := by
      rw [hs] at h₁
      linear_combination -h₁
    have hc : conic s r = r * (3 * r - 2) := by
      rw [hs]
      unfold conic
      ring
    rw [hthree] at hc
    have hr : r = 0 := by linear_combination hc - h
    rw [hr] at hthree
    norm_num at hthree
  · exact Or.inl h₁

end SmallIntegralFibre

