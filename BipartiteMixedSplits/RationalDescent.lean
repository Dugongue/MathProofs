import Mathlib.Algebra.MvPolynomial.Variables
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.RingTheory.Localization.NumDen
import Mathlib.RingTheory.Polynomial.UniqueFactorization

/-!
# Descent from the rational function field

If a rational function has a representation avoiding each variable individually, it is
a constant. This works over all fields, including finite fields. It is the descent used
in Geelen–Iwata, Proposition 3.1.3.
-/

namespace MatchingRank

open MvPolynomial

variable {F : Type*} [Field F] {σ : Type*}

private theorem vars_subset_of_dvd_nonzero {p q : MvPolynomial σ F}
    (h : p ∣ q) (hq : q ≠ 0) : p.vars ⊆ q.vars := by
  obtain ⟨r, rfl⟩ := h
  intro i hi
  rw [mem_vars_iff_degreeOf_ne_zero] at hi ⊢
  have hp : p ≠ 0 := left_ne_zero_of_mul hq
  have hr : r ≠ 0 := right_ne_zero_of_mul hq
  rw [degreeOf_mul_eq hp hr]
  exact fun hsum => hi (Nat.eq_zero_of_add_eq_zero_right hsum)

/-- A fraction whose numerator and denominator can simultaneously avoid any given variable,
with the representatives allowed to vary with the variable, belongs to the base field. -/
theorem rational_constant_of_avoiding_each_variable
    {L : Type*} [Field L] [Algebra (MvPolynomial σ F) L]
    [IsFractionRing (MvPolynomial σ F) L] (x : L)
    (h : ∀ i : σ, ∃ (p q : MvPolynomial σ F), q ≠ 0 ∧ i ∉ p.vars ∧ i ∉ q.vars ∧
      x = algebraMap (MvPolynomial σ F) L p / algebraMap (MvPolynomial σ F) L q) :
    ∃ c : F, x = algebraMap (MvPolynomial σ F) L (C c) := by
  let P := MvPolynomial σ F
  by_cases hx : x = 0
  · exact ⟨0, by simp [hx]⟩
  let a := IsFractionRing.num P x
  let b : P := IsFractionRing.den P x
  have ha : a ≠ 0 := fun ha => hx (IsFractionRing.eq_zero_of_num_eq_zero ha)
  have hb : b ≠ 0 := mem_nonZeroDivisors_iff_ne_zero.mp (IsFractionRing.den P x).property
  have hab : IsRelPrime a b := IsFractionRing.num_den_reduced P x
  have hrep : algebraMap P L a / algebraMap P L b = x := IsFractionRing.mk'_num_den' P x
  have hboth (i : σ) : i ∉ a.vars ∧ i ∉ b.vars := by
    obtain ⟨p, q, hq, hip, hiq, hfrac⟩ := h i
    have hmapinj : Function.Injective (algebraMap P L) := IsFractionRing.injective P L
    have hqb : algebraMap P L b ≠ 0 := fun h0 => hb (hmapinj (h0.trans (map_zero _).symm))
    have hqq : algebraMap P L q ≠ 0 := fun h0 => hq (hmapinj (h0.trans (map_zero _).symm))
    have he : a * q = p * b := by
      apply hmapinj
      simpa only [map_mul] using (div_eq_div_iff hqb hqq).mp (hrep.trans hfrac)
    have hp : p ≠ 0 := by
      intro hp
      rw [hp, zero_mul] at he
      exact mul_ne_zero ha hq he
    have hpa : a ∣ p := hab.dvd_of_dvd_mul_right (he ▸ dvd_mul_right a q)
    have hqb' : b ∣ q := hab.symm.dvd_of_dvd_mul_left (he.symm ▸ dvd_mul_left b p)
    exact ⟨fun hm => hip (vars_subset_of_dvd_nonzero hpa hp hm),
      fun hm => hiq (vars_subset_of_dvd_nonzero hqb' hq hm)⟩
  have ha' : a = C (a.coeff 0) := vars_eq_empty_iff_eq_C.mp
    (Finset.eq_empty_iff_forall_notMem.mpr fun i => (hboth i).1)
  have hb' : b = C (b.coeff 0) := vars_eq_empty_iff_eq_C.mp
    (Finset.eq_empty_iff_forall_notMem.mpr fun i => (hboth i).2)
  refine ⟨a.coeff 0 / b.coeff 0, ?_⟩
  calc
    x = algebraMap P L a / algebraMap P L b := hrep.symm
    _ = algebraMap P L (C (a.coeff 0)) / algebraMap P L (C (b.coeff 0)) :=
      congrArg₂ (· / ·) (congrArg (algebraMap P L) ha') (congrArg (algebraMap P L) hb')
    _ = algebraMap P L (C (a.coeff 0 / b.coeff 0)) :=
      (map_div₀ ((algebraMap P L).comp C) _ _).symm

end MatchingRank
