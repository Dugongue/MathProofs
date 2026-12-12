import Mathlib.RingTheory.Int.Basic
import Mathlib.RingTheory.UniqueFactorizationDomain.Multiplicity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace FewVar

/-!
# Three integer witnesses compressed to one

A nested pair of square-root equations and one bilinear congruence can be
checked with a single integer variable. The equation is quartic in that
variable. All coefficients are polynomial in the input, so they can
themselves be polynomials in other variables.

This is a special case of the integral-branch certificate problem in
Z.-W. Sun and J. Xie, *On Hilbert's tenth problem with 4 or 5 unknowns*,
Lemma 3.1 and Corollary 3.1 (Hexagon 2612.00568v1). We give an explicit
quartic by integer arithmetic, with a pointwise description of its roots.
-/

section Formula

variable {R : Type*} [CommRing R]

/-- A polynomial offset large enough even for negative coefficients. -/
def pad (v z : R) : R := 2 + v ^ 2 + z

def rightCoeff (a m v h : R) : R := v + m * pad v ((h ^ 2 * a) ^ 2)

/-- Constant and linear parts of (r + h x)² (b + c x) modulo x² − a. -/
def low (a b c r h : R) : R := (r ^ 2 + a * h ^ 2) * b + 2 * r * h * c * a

def high (a b c r h : R) : R := (r ^ 2 + a * h ^ 2) * c + 2 * r * h * b

def leftCoeff (a b c m u r h : R) : R :=
  u + m * pad u ((low a b c r h) ^ 2 + (high a b c r h) ^ 2)

/-- This expression has degree four in w. -/
def normForm (a b c s r h w : R) : R :=
  (w ^ 2 + a * s ^ 2 - low a b c r h) ^ 2 -
    a * (2 * s * w + high a b c r h) ^ 2

/-- The sole new unknown is t. The leading coefficient in t is m⁴. -/
def quartic (a b c m n u v h t : R) : R :=
  let r := rightCoeff a m v h
  let s := leftCoeff a b c m u r h
  normForm a b c s r h (m * t - n)

end Formula

private theorem bigPad (m v z b : ℤ) (hm : m ≠ 0) (hb : b ^ 2 ≤ z) :
    |b| < |v + m * pad v z| := by
  have bv : 2 * |v| ≤ v ^ 2 + 1 := by nlinarith [sq_abs v, sq_nonneg (|v| - 1)]
  have bb : 2 * |b| ≤ b ^ 2 + 1 := by nlinarith [sq_abs b, sq_nonneg (|b| - 1)]
  have hs : |b| + |v| < pad v z := by
    unfold pad
    nlinarith [sq_nonneg b, sq_nonneg v]
  have hp : 0 ≤ pad v z := by linarith [abs_nonneg v, abs_nonneg b]
  have hm' : 1 ≤ m ∨ m ≤ -1 := by omega
  rcases hm' with hm' | hm'
  · have hh := mul_le_mul_of_nonneg_right hm' hp
    linarith [neg_le_abs v, le_abs_self (v + m * pad v z)]
  · have hh := mul_le_mul_of_nonneg_right hm' hp
    linarith [le_abs_self v, neg_le_abs (v + m * pad v z)]

private theorem noSmall (b s k : ℤ) (hs : |b| < |s|) (he : s * k = b) : k = 0 := by
  by_contra hk
  have hk' : 1 ≤ |k| := by
    have : |k| ≠ 0 := abs_ne_zero.mpr hk
    have := abs_nonneg k
    omega
  have le := mul_le_mul_of_nonneg_left hk' (abs_nonneg s)
  rw [mul_one, ← abs_mul, he] at le
  exact hs.not_ge le

private theorem decode (q d a : ℤ) (hd : d ≠ 0) (he : q ^ 2 = a * d ^ 2) :
    ∃ x : ℤ, x ^ 2 = a ∧ q = d * x := by
  have dv : d ^ 2 ∣ q ^ 2 := ⟨a, he.trans (mul_comm _ _)⟩
  obtain ⟨x, hx⟩ := (UniqueFactorizationMonoid.pow_dvd_pow_iff_dvd (by decide : 2 ≠ 0)).mp dv
  refine ⟨x, ?_, hx⟩
  rw [hx, mul_pow, mul_comm a] at he
  exact mul_left_cancel₀ (pow_ne_zero 2 hd) he

private theorem reduce (a b c s r h w x : ℤ) (hx : x ^ 2 = a) :
    (w - s * x) ^ 2 - (r + h * x) ^ 2 * (b + c * x) =
    (w ^ 2 + a * s ^ 2 - low a b c r h) - (2 * s * w + high a b c r h) * x := by
  unfold low high
  rw [← hx]
  ring

private theorem norm_iff (a b c s r h w : ℤ)
    (hr : |h ^ 2 * a| < |r|)
    (hl : |low a b c r h| < |s|) (hh : |high a b c r h| < |s|) :
    normForm a b c s r h w = 0 ↔
    ∃ x y : ℤ, x ^ 2 = a ∧ y ^ 2 = b + c * x ∧ w = s * x + r * y + h * x * y := by
  let q := w ^ 2 + a * s ^ 2 - low a b c r h
  let d := 2 * s * w + high a b c r h
  change q ^ 2 - a * d ^ 2 = 0 ↔ _
  rw [sub_eq_zero]
  constructor
  · intro eq
    by_cases hd : d = 0
    · have hw : -2 * w = 0 :=
        noSmall _ _ _ hh (by unfold d at hd; linear_combination -hd)
      have hw0 : w = 0 := by omega
      have hq : q = 0 := by rw [hd] at eq; nlinarith
      have ha : a * s = 0 := noSmall _ _ _ hl (by
        unfold q at hq
        rw [hw0] at hq
        linear_combination hq)
      have hs : s ≠ 0 := by
        intro hzero
        rw [hzero, abs_zero] at hl
        exact hl.not_ge (abs_nonneg _)
      have ha0 := (mul_eq_zero.mp ha).resolve_right hs
      have hr0 : r ≠ 0 := by
        intro hzero
        rw [hzero, abs_zero] at hr
        exact hr.not_ge (abs_nonneg _)
      have hb : b = 0 := by
        simp [q, low, hw0, ha0, hr0] at hq
        exact hq
      exact ⟨0, 0, by simp [ha0], by simp [hb], by simp [hw0]⟩
    obtain ⟨x, hx, hq⟩ := decode q d a hd eq
    have hrx : r + h * x ≠ 0 := by
      intro hz
      have he : r ^ 2 = h ^ 2 * a := by
        rw [show r = -(h * x) by omega, neg_sq, mul_pow, hx]
      have hr0 := noSmall _ _ r hr (by rw [← he, sq])
      rw [hr0, abs_zero] at hr
      exact hr.not_ge (abs_nonneg _)
    have ident := reduce a b c s r h w x hx
    change _ = q - d * x at ident
    rw [hq, sub_self, sub_eq_zero, mul_comm ((r + h * x) ^ 2)] at ident
    obtain ⟨y, hy, he⟩ := decode _ _ _ hrx ident
    exact ⟨x, y, hx, hy, by linear_combination he⟩
  · rintro ⟨x, y, hx, hy, hw⟩
    have ident := reduce a b c s r h w x hx
    change _ = q - d * x at ident
    have hw' : w - s * x = (r + h * x) * y := by linear_combination hw
    rw [hw', mul_pow, hy, sub_self, eq_comm, sub_eq_zero] at ident
    rw [ident, mul_pow, hx, mul_comm]

/-- Each root decodes to an integral branch. The residue shifts keep
the two coordinates distinguishable without factoring the modulus. -/
theorem root_iff (a b c m n u v h t : ℤ) (hm : m ≠ 0) :
    quartic a b c m n u v h t = 0 ↔
    ∃ x y : ℤ, x ^ 2 = a ∧ y ^ 2 = b + c * x ∧
      m * t - n = leftCoeff a b c m u (rightCoeff a m v h) h * x +
        rightCoeff a m v h * y + h * x * y := by
  apply norm_iff
  · exact bigPad m v _ _ hm le_rfl
  · apply bigPad m u _ _ hm
    exact le_add_of_nonneg_right (sq_nonneg _)
  · apply bigPad m u _ _ hm
    exact le_add_of_nonneg_left (sq_nonneg _)

/-- Eliminate two integer witnesses. There are no sign conditions on
the inputs and no assumptions on common factors. -/
theorem compress (a b c m n u v h : ℤ) (hm : m ≠ 0) :
    (∃ x y k : ℤ, x ^ 2 = a ∧ y ^ 2 = b + c * x ∧
      n + u * x + v * y + h * x * y = m * k) ↔
    ∃ t : ℤ, quartic a b c m n u v h t = 0 := by
  let r := rightCoeff a m v h
  let s := leftCoeff a b c m u r h
  let i := pad u ((low a b c r h) ^ 2 + (high a b c r h) ^ 2)
  let j := pad v ((h ^ 2 * a) ^ 2)
  have hs : s = u + m * i := rfl
  have hr : r = v + m * j := rfl
  constructor
  · rintro ⟨x, y, k, hx, hy, hk⟩
    refine ⟨k + i * x + j * y, (root_iff _ _ _ _ _ _ _ _ _ hm).mpr ⟨x, y, hx, hy, ?_⟩⟩
    change _ = s * x + r * y + h * x * y
    rw [hs, hr]
    linear_combination -hk
  · rintro ⟨t, ht⟩
    obtain ⟨x, y, hx, hy, he⟩ := (root_iff _ _ _ _ _ _ _ _ _ hm).mp ht
    refine ⟨x, y, t - i * x - j * y, hx, hy, ?_⟩
    change _ = s * x + r * y + h * x * y at he
    rw [hs, hr] at he
    linear_combination -he

end FewVar
