import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace PortfolioTopologyAudit

/-- Scalar two-row determinant, used both by the Whitehead chart and by
the normalization of the Heisenberg characters. -/
def detRow {R : Type*} [CommRing R] (a b : R × R) : R :=
  a.1 * b.2 - a.2 * b.1

/-- Coordinates relative to an oriented anchor pair of determinant one. -/
def anchored {R : Type*} [CommRing R] (a b x : R × R) : R × R :=
  (detRow x b, detRow a x)

/-- The normalized coordinates preserve all minors over every commutative ring. -/
theorem anchored_preserves_det {R : Type*} [CommRing R] (a b x y : R × R)
    (h : detRow a b = 1) :
    detRow (anchored a b x) (anchored a b y) = detRow x y := by
  calc
    _ = detRow a b * detRow x y := by unfold anchored detRow; ring
    _ = _ := by rw [h, one_mul]

/-- The normalized coordinates are exact, including their inverse. -/
theorem anchored_left_inverse {R : Type*} [CommRing R] (a b x : R × R)
    (h : detRow a b = 1) :
    ((anchored a b x).1 * a.1 + (anchored a b x).2 * b.1,
     (anchored a b x).1 * a.2 + (anchored a b x).2 * b.2) = x := by
  have h1 : (anchored a b x).1 * a.1 + (anchored a b x).2 * b.1 =
      detRow a b * x.1 := by unfold anchored detRow; ring
  have h2 : (anchored a b x).1 * a.2 + (anchored a b x).2 * b.2 =
      detRow a b * x.2 := by unfold anchored detRow; ring
  rw [h] at h1 h2
  exact Prod.ext (h1.trans (one_mul _)) (h2.trans (one_mul _))

/-- The finite rectangular coefficient test is equivalent to the ordered
bilinear witness test in the determinant-one chart. -/
theorem coefficient_fiber_iff
    {R : Type*} [CommRing R] {ι κ τ : Type*} [Fintype ι] [Fintype κ]
    (B : τ → ι → κ → R) (w : τ → R) :
    (∃ (a b : R × R) (L : ι → R × R) (P : κ → R × R),
      detRow a b = 1 ∧ (∀ i, detRow a (L i) = 0) ∧
      (∀ j, detRow (P j) b = 0) ∧
      ∀ t, (∑ i, ∑ j, B t i j * detRow (L i) (P j)) = w t) ↔
    (∃ (u : ι → R) (v : κ → R), ∀ t, (∑ i, ∑ j, B t i j * (u i * v j)) = w t) := by
  constructor
  · rintro ⟨a, b, L, P, h, hL, hP, hw⟩
    refine ⟨fun i => detRow (L i) b, fun j => detRow a (P j), ?_⟩
    intro t
    have hm : ∀ i j, detRow (L i) (P j) = detRow (L i) b * detRow a (P j) := by
      intro i j
      rw [← anchored_preserves_det a b (L i) (P j) h]
      change detRow (detRow (L i) b, detRow a (L i))
        (detRow (P j) b, detRow a (P j)) = _
      rw [hL i, hP j]
      simp [detRow]
    simpa only [hm] using hw t
  · rintro ⟨u, v, h⟩
    refine ⟨(1, 0), (0, 1), (fun i => (u i, 0)), (fun j => (0, v j)), ?_, ?_, ?_, ?_⟩
    · simp [detRow]
    · intro i; simp [detRow]
    · intro j; simp [detRow]
    · intro t; simpa only [detRow, Prod.fst, Prod.snd, mul_zero, sub_zero] using h t

/-- The exact rank-one square matrix has at most the two sign-related
factorizations used for Hopf-image decidability. -/
theorem outer_product_eq_sign {R : Type*} [CommRing R] [IsDomain R]
    {ι : Type*} (x y : ι → R)
    (h : ∀ i j, x i * x j = y i * y j) :
    x = y ∨ x = -y := by
  classical
  by_cases hx : ∃ i, x i ≠ 0
  · obtain ⟨i, hi⟩ := hx
    have hs : (x i - y i) * (x i + y i) = 0 := by
      calc
        _ = x i * x i - y i * y i := by ring
        _ = 0 := sub_eq_zero.mpr (h i i)
    rcases mul_eq_zero.mp hs with hsub | hadd
    · have he : x i = y i := sub_eq_zero.mp hsub
      left
      funext j
      apply mul_left_cancel₀ hi
      simpa only [← he] using h i j
    · have he : y i = -x i := by
        calc
          _ = (x i + y i) - x i := by ring
          _ = _ := by rw [hadd, zero_sub]
      right
      funext j
      change x j = -y j
      apply mul_left_cancel₀ hi
      simpa only [he, neg_mul, mul_neg] using h i j
  · left
    funext i
    have hxi : x i = 0 := by by_contra hn; exact hx ⟨i, hn⟩
    rw [hxi]
    have hy : y i * y i = 0 := by simpa [hxi] using (h i i).symm
    exact (Or.elim (mul_eq_zero.mp hy) id id).symm

/-- Integral wire coordinates in the six-manifold construction are
multiples of six once their diagonal quadratic coordinates are. -/
theorem six_dvd_of_six_dvd_square (x : ℤ) (h : 6 ∣ x * x) : 6 ∣ x := by
  have h0 : (x * x) % 6 = 0 := Int.emod_eq_zero_of_dvd h
  rw [Int.mul_emod] at h0
  have h1 : 0 ≤ x % 6 := Int.emod_nonneg _ (by decide)
  have h2 : x % 6 < 6 := Int.emod_lt_of_pos _ (by decide)
  have hz : x % 6 = 0 := by
    have cases : x % 6 = 0 ∨ x % 6 = 1 ∨ x % 6 = 2 ∨
        x % 6 = 3 ∨ x % 6 = 4 ∨ x % 6 = 5 := by omega
    rcases cases with h | h | h | h | h | h <;> simp [h] at h0 ⊢
  exact Int.dvd_of_emod_eq_zero hz

/-- The selector polynomial for the fixed Heisenberg instance. -/
def selectorJ {R : Type*} [CommRing R] (f t u : R) : R :=
  (u ^ 2 + 2) * ((t * f) ^ 2 + (t - 1) ^ 2)

/-- Over the integers, the component with an invertible selector cannot
contribute spurious witnesses. The original residual vanishes exactly. -/
theorem int_selector_iff (f : ℤ) :
    (∃ t u b w : ℤ, b ^ 2 = b ∧ b * selectorJ f t u = 0 ∧
      (1 - b) * (w * selectorJ f t u - 1) = 0 ∧ b * w = 0) ↔ f = 0 := by
  constructor
  · rintro ⟨t, u, b, w, hb, hz, hs, hw⟩
    have hb' : b * (b - 1) = 0 := by
      calc
        _ = b ^ 2 - b := by ring
        _ = 0 := sub_eq_zero.mpr hb
    have ha : (0 : ℤ) ≤ u ^ 2 + 2 := by nlinarith [sq_nonneg u]
    have hq : (0 : ℤ) ≤ (t * f) ^ 2 + (t - 1) ^ 2 :=
      add_nonneg (sq_nonneg _) (sq_nonneg _)
    rcases mul_eq_zero.mp hb' with hb0 | hb1
    · have hunit : w * selectorJ f t u = 1 := by simpa [hb0, sub_eq_zero] using hs
      have hseed : 0 ≤ selectorJ f t u := mul_nonneg ha hq
      have hwpos : 1 ≤ w := by
        by_contra! hn
        have hnon : w * selectorJ f t u ≤ 0 :=
          mul_nonpos_of_nonpos_of_nonneg (by omega) hseed
        omega
      have hupper : selectorJ f t u ≤ 1 := by
        have hw' := mul_le_mul_of_nonneg_right hwpos hseed
        simpa [hunit] using hw'
      have hq0 : (t * f) ^ 2 + (t - 1) ^ 2 = 0 := by
        by_contra hn
        have hq' : 1 ≤ (t * f) ^ 2 + (t - 1) ^ 2 := by omega
        have hh := mul_le_mul_of_nonneg_left hq' ha
        rw [mul_one, ← selectorJ] at hh
        nlinarith [sq_nonneg u]
      simp [selectorJ, hq0] at hunit
    · have hb1' : b = 1 := by omega
      have hj : selectorJ f t u = 0 := by simpa [hb1'] using hz
      have hu : u ^ 2 + 2 ≠ 0 := by nlinarith [sq_nonneg u]
      have hq0 : (t * f) ^ 2 + (t - 1) ^ 2 = 0 :=
        (mul_eq_zero.mp hj).resolve_left hu
      have ht : t = 1 := by nlinarith [sq_nonneg (t * f), sq_nonneg (t - 1)]
      simp [ht] at hq0
      nlinarith [sq_nonneg f]
  · intro h
    subst f
    exact ⟨1, 0, 1, 0, by simp [selectorJ]⟩

/-- The same selector has a witness for every residual whenever two
or three is a unit, as in the two local branches. -/
theorem local_selector (R : Type*) [CommRing R] (f : R)
    (h : (∃ w : R, w * 2 = 1) ∨ (∃ w : R, w * 3 = 1)) :
    ∃ t u b w : R, b ^ 2 = b ∧ b * selectorJ f t u = 0 ∧
      (1 - b) * (w * selectorJ f t u - 1) = 0 ∧ b * w = 0 := by
  rcases h with ⟨w, hw⟩ | ⟨w, hw⟩
  · refine ⟨0, 0, 0, w, ?_⟩
    simp [selectorJ, hw]
  · refine ⟨0, 1, 0, w, ?_⟩
    have h12 : (1 : R) + 2 = 3 := by ring
    simp [selectorJ, h12, hw]

/-- Unit degree on the varying sphere marking forces the genuine affine input. -/
theorem integral_unit_marking (a t u w n : ℤ)
    (hu : a * u = t ^ 2) (hw : a * w = u ^ 2)
    (hmark : (1 + n ^ 2) * a - 2 * n * t + u = 1) :
    a = 1 ∧ t = n ∧ u = n ^ 2 := by
  have ha : a = a ^ 2 + (t - n * a) ^ 2 := by
    calc
      _ = a * ((1 + n ^ 2) * a - 2 * n * t + u) := by rw [hmark, mul_one]
      _ = a ^ 2 + n ^ 2 * a ^ 2 - 2 * n * t * a + a * u := by ring
      _ = _ := by rw [hu]; ring
  have hnon : 0 ≤ a * (a - 1) := by
    rcases (show a ≤ 0 ∨ 1 ≤ a by omega) with h | h
    · exact mul_nonneg_of_nonpos_of_nonpos h (by omega)
    · exact mul_nonneg (by omega) (by omega)
  have hz : a * (a - 1) + (t - n * a) ^ 2 = 0 := by
    calc
      _ = a ^ 2 + (t - n * a) ^ 2 - a := by ring
      _ = 0 := sub_eq_zero.mpr ha.symm
  obtain ⟨ha0, ht0⟩ := (add_eq_zero_iff_of_nonneg hnon (sq_nonneg _)).mp hz
  have htm : (t - n * a) * (t - n * a) = 0 := by simpa only [pow_two] using ht0
  have ht : t = n * a := sub_eq_zero.mp ((mul_eq_zero.mp htm).elim id id)
  rcases mul_eq_zero.mp ha0 with hzero | hone
  · have hh : u = 0 := by
      have huu : u * u = 0 := by simpa [hzero, pow_two] using hw.symm
      exact (mul_eq_zero.mp huu).elim id id
    simp [hzero, hh, ht] at hmark
  · have hona : a = 1 := sub_eq_zero.mp hone
    have htn : t = n := by simpa [hona] using ht
    exact ⟨hona, htn, by simpa [hona, htn] using hu⟩
#print axioms integral_unit_marking
#print axioms anchored_preserves_det
#print axioms anchored_left_inverse
#print axioms coefficient_fiber_iff
#print axioms outer_product_eq_sign
#print axioms six_dvd_of_six_dvd_square
#print axioms int_selector_iff
#print axioms local_selector
end PortfolioTopologyAudit