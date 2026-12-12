import Mathproof.H10NumberFields.R2DProp313

/-!
# the elementary half of the square-denominator predicate, over any number field

[BB26, Lemma 2.2] (Bhargava–Burungale, arXiv 2611.16130v2, over `ℚ`): if
`(1 - c)(s⁴ - c²)(t⁴ - c²) = z²` has a solution then `c` has no negative odd valuation.
[BB26-Th, Thm. A] (unpublished) is the number-field version of such a "square denominator"
predicate *together with* the containment `ℤ ⊆ Ψ`. The exclusion half is elementary and holds over
every number field; it is proved here (`squareDenom_noNegOdd`). Only the containment, which over
`ℚ` needs rank-one quadratic twists of congruent-number curves ([BB26, Thm. 2.3], via
Tian–Yuan–Zhang), remains unpublished.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R2D

open NumberField IsDedekindDomain

variable {K : Type} [Field K] [NumberField K]

theorem ord_neg (v : HeightOneSpectrum (𝓞 K)) (x : K) : ord K v (-x) = ord K v x := by
  unfold ord; rw [Valuation.map_neg]

theorem ord_sub_of_lt (v : HeightOneSpectrum (𝓞 K)) {x y : K} (hx : x ≠ 0) (hy : y ≠ 0)
    (h : ord K v x < ord K v y) : ord K v (x - y) = ord K v x := by
  have hvx : v.valuation K x ≠ 0 := (Valuation.ne_zero_iff _).mpr hx
  have hvy : v.valuation K y ≠ 0 := (Valuation.ne_zero_iff _).mpr hy
  have hlt : v.valuation K y < v.valuation K x := by
    rw [← not_le, ← WithZero.log_le_log hvx hvy]
    unfold ord at h
    omega
  unfold ord
  rw [Valuation.map_sub_eq_of_lt_left _ hlt]

theorem ord_zero' (v : HeightOneSpectrum (𝓞 K)) : ord K v (0 : K) = 0 := by simp [ord]

/-- `s⁴ - c²` is non-zero with even valuation when `v(c)` is odd. -/
theorem quartic_even (v : HeightOneSpectrum (𝓞 K)) {c : K} (hc : c ≠ 0)
    (hodd : Odd (ord K v c)) (s : K) :
    s ^ 4 - c ^ 2 ≠ 0 ∧ Even (ord K v (s ^ 4 - c ^ 2)) := by
  have hc2 : c ^ 2 ≠ 0 := pow_ne_zero _ hc
  have hoc2 : ord K v (c ^ 2) = 2 * ord K v c := by rw [ord_pow v hc]; push_cast; ring
  by_cases hs : s = 0
  · subst hs
    refine ⟨by simpa using hc2, ?_⟩
    rw [show (0 : K) ^ 4 - c ^ 2 = -(c ^ 2) by ring, ord_neg, hoc2]
    exact even_two_mul _
  · have hs4 : s ^ 4 ≠ 0 := pow_ne_zero _ hs
    have hos4 : ord K v (s ^ 4) = 4 * ord K v s := by rw [ord_pow v hs]; push_cast; ring
    have hne : ord K v (s ^ 4) ≠ ord K v (c ^ 2) := by
      rw [hos4, hoc2]
      intro h
      obtain ⟨m, hm⟩ := hodd
      omega
    have hdiff : s ^ 4 - c ^ 2 ≠ 0 := by
      intro h0
      apply hne
      rw [sub_eq_zero.mp h0]
    refine ⟨hdiff, ?_⟩
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · rw [ord_sub_of_lt v hs4 hc2 hlt, hos4]
      exact ⟨2 * ord K v s, by ring⟩
    · rw [show s ^ 4 - c ^ 2 = -(c ^ 2 - s ^ 4) by ring, ord_neg,
        ord_sub_of_lt v hc2 hs4 hlt, hoc2]
      exact even_two_mul _

/-- **Exclusion half of the square-denominator predicate** ([BB26, Lemma 2.2] over `ℚ`), over every
number field: if `v(c)` is negative and odd, `(1 - c)(s⁴ - c²)(t⁴ - c²)` is never a square. -/
theorem squareDenom_noNegOdd (v : HeightOneSpectrum (𝓞 K)) {c : K}
    (hneg : ord K v c < 0) (hodd : Odd (ord K v c)) :
    ¬ ∃ s t z : K, (1 - c) * (s ^ 4 - c ^ 2) * (t ^ 4 - c ^ 2) = z ^ 2 := by
  rintro ⟨s, t, z, hz⟩
  have hc : c ≠ 0 := by
    rintro rfl; rw [ord_zero'] at hneg; exact lt_irrefl _ hneg
  have h1c : ord K v (1 - c) = ord K v c := by
    rw [show (1 : K) - c = -(c - 1) by ring, ord_neg]
    apply ord_sub_of_lt v hc one_ne_zero
    simpa [ord] using hneg
  have h1c0 : (1 : K) - c ≠ 0 := by
    intro h0; rw [h0, ord_zero'] at h1c; rw [← h1c] at hneg; exact lt_irrefl _ hneg
  obtain ⟨hs0, hse⟩ := quartic_even v hc hodd s
  obtain ⟨ht0, hte⟩ := quartic_even v hc hodd t
  have hP0 : (1 - c) * (s ^ 4 - c ^ 2) * (t ^ 4 - c ^ 2) ≠ 0 :=
    mul_ne_zero (mul_ne_zero h1c0 hs0) ht0
  have hz0 : z ≠ 0 := by rintro rfl; apply hP0; rw [hz]; ring
  have hord := congrArg (ord K v) hz
  rw [ord_mul v (mul_ne_zero h1c0 hs0) ht0, ord_mul v h1c0 hs0, h1c, ord_pow v hz0] at hord
  obtain ⟨a, ha⟩ := hse
  obtain ⟨b, hb⟩ := hte
  obtain ⟨m, hm⟩ := hodd
  push_cast at hord
  omega

end R2D
end H10NumberFields

#print axioms H10NumberFields.R2D.squareDenom_noNegOdd
