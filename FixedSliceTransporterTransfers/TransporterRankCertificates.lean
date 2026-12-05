import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Int.Basic
import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace TransporterRankCertificates

/-- The three corner dimensions determine equality of the multiplicities. -/
theorem weighted_corner_test {ι : Type*} [Fintype ι]
    (d a b : ι → ℤ) (hd : ∀ i, 0 < d i) :
    (∑ i, d i * a i ^ 2) + (∑ i, d i * b i ^ 2) =
        2 * (∑ i, d i * a i * b i) ↔ a = b := by
  have expand :
      (∑ i, d i * (a i - b i) ^ 2) =
        (∑ i, d i * a i ^ 2) + (∑ i, d i * b i ^ 2) -
          2 * (∑ i, d i * a i * b i) := by
    calc
      (∑ i, d i * (a i - b i) ^ 2) =
          ∑ i, (d i * a i ^ 2 + d i * b i ^ 2 - 2 * (d i * a i * b i)) := by
        apply Finset.sum_congr rfl
        intro i _
        ring
      _ = _ := by
        rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.mul_sum]
  constructor
  · intro h
    have hz : (∑ i, d i * (a i - b i) ^ 2) = 0 := by rw [expand, h, sub_self]
    have hn : ∀ i ∈ (Finset.univ : Finset ι), 0 ≤ d i * (a i - b i) ^ 2 :=
      fun i _ => mul_nonneg (le_of_lt (hd i)) (sq_nonneg _)
    funext i
    have hi := (Finset.sum_eq_zero_iff_of_nonneg hn).mp hz i (Finset.mem_univ i)
    have hs := (mul_eq_zero.mp hi).resolve_left (ne_of_gt (hd i))
    have hzero : a i - b i = 0 := by
      by_contra hne
      exact (mul_ne_zero hne hne) (by simpa [pow_two] using hs)
    exact sub_eq_zero.mp hzero
  · intro h
    subst b
    calc
      (∑ i, d i * a i ^ 2) + (∑ i, d i * a i ^ 2) =
          ∑ i, (d i * a i ^ 2 + d i * a i ^ 2) := by
            rw [Finset.sum_add_distrib]
      _ = ∑ i, 2 * (d i * a i * a i) := by
        apply Finset.sum_congr rfl
        intro i _
        ring
      _ = _ := by rw [Finset.mul_sum]

/-- An equivariant projection can only shorten a Frobenius orbit by a divisor. -/
theorem period_image_dvd {α β : Type*} {f : α → α} {g : β → β}
    {p : α → β} (hp : Function.Semiconj p f g) (x : α) :
    Function.minimalPeriod g (p x) ∣ Function.minimalPeriod f x := by
  exact (hp.mapsTo_ptsOfPeriod (Function.minimalPeriod f x) (Function.isPeriodicPt_minimalPeriod f x)).minimalPeriod_dvd

/-- Subdividing a component cover preserves the accepted degrees under mutual divisibility. -/
theorem accepted_degrees_iff {D E : Set ℕ}
    (hDE : ∀ d ∈ D, ∃ e ∈ E, e ∣ d)
    (hED : ∀ e ∈ E, ∃ d ∈ D, d ∣ e) (n : ℕ) :
    (∃ d ∈ D, d ∣ n) ↔ (∃ e ∈ E, e ∣ n) := by
  constructor
  · rintro ⟨d, hd, hdn⟩
    obtain ⟨e, he, hed⟩ := hDE d hd
    exact ⟨e, he, dvd_trans hed hdn⟩
  · rintro ⟨e, he, hen⟩
    obtain ⟨d, hd, hde⟩ := hED e he
    exact ⟨d, hd, dvd_trans hde hen⟩

end TransporterRankCertificates
