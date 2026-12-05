import Mathlib.Data.Nat.Squarefree
import Mathlib.Data.Finsupp.SMul
import Mathlib.Data.Int.Basic

namespace AnchorNormalization

private theorem nat_contents_coprime {a b l r z t delta : ℕ} (ht : Squarefree t)
    (hleft : t = delta * l * b) (hright : t = delta * a * r)
    (hrow : l * r = a * z) : Nat.Coprime a b := by
  apply Nat.coprime_of_dvd
  intro p hp ha hb
  have hprod : p ∣ l * r := by
    rw [hrow]
    exact dvd_mul_of_dvd_left ha z
  have hsquare : p * p ∣ t := by
    rcases hp.prime.dvd_mul.mp hprod with hl | hr
    · rw [hleft, mul_assoc]
      exact dvd_mul_of_dvd_right (mul_dvd_mul hl hb) delta
    · rw [hright, mul_assoc]
      exact dvd_mul_of_dvd_right (mul_dvd_mul ha hr) delta
  exact hp.prime.not_isUnit (ht p hsquare)

/-- The single squarefree probe makes every clone integral after anchor normalization. -/
theorem squarefree_probe_descent {a b l r z t delta x y : ℤ} (ht : Squarefree t)
    (hleft : t = delta * l * b) (hright : t = delta * a * r)
    (hrow : l * r = a * z) (hclone : x * b = a * y) : a ∣ x ∧ b ∣ y := by
  have hcop : Nat.Coprime a.natAbs b.natAbs := nat_contents_coprime
    (Int.squarefree_natAbs.mpr ht)
    (by simpa only [Int.natAbs_mul] using congrArg Int.natAbs hleft)
    (by simpa only [Int.natAbs_mul] using congrArg Int.natAbs hright)
    (by simpa only [Int.natAbs_mul] using congrArg Int.natAbs hrow)
  have hcloneNat : x.natAbs * b.natAbs = a.natAbs * y.natAbs := by
    simpa only [Int.natAbs_mul] using congrArg Int.natAbs hclone
  constructor
  · apply Int.natAbs_dvd_natAbs.mp
    exact hcop.dvd_mul_right.mp ⟨y.natAbs, hcloneNat⟩
  · apply Int.natAbs_dvd_natAbs.mp
    apply hcop.symm.dvd_mul_left.mp
    exact ⟨x.natAbs, hcloneNat.symm.trans (Nat.mul_comm _ _)⟩

private theorem nat_scale_dvd_of_power_dvd {c x r : ℕ} (hc : c ≠ 0)
    (hbound : ∀ p, c.factorization p ≤ r) (hpow : c ^ r ∣ x ^ (r + 1)) : c ∣ x := by
  by_cases hx : x = 0
  · simp [hx]
  apply (Nat.factorization_le_iff_dvd hc hx).mp
  rw [Finsupp.le_def]
  intro p
  have hval := (Nat.factorization_le_iff_dvd
    (pow_ne_zero r hc) (pow_ne_zero (r + 1) hx)).mpr hpow p
  have hgeom : r * c.factorization p ≤ (r + 1) * x.factorization p := by
    simpa only [Nat.factorization_pow, Finsupp.smul_apply, nsmul_eq_mul, Nat.cast_id] using hval
  by_contra! hlt
  have hstep : x.factorization p + 1 ≤ c.factorization p := by omega
  have hmul :
      (r + 1) * x.factorization p + (r + 1) ≤ r * c.factorization p + c.factorization p := by
    calc
      (r + 1) * x.factorization p + (r + 1) =
          (r + 1) * (x.factorization p + 1) := by rw [Nat.mul_add, Nat.mul_one]
      _ ≤ (r + 1) * c.factorization p := Nat.mul_le_mul_left _ hstep
      _ = _ := by rw [Nat.add_mul, Nat.one_mul]
  have hmax := hbound p
  omega

/-- The power relation from a homogeneous gate chain recovers divisibility by its anchor. -/
theorem scale_dvd_of_power_dvd {c x : ℤ} {r : ℕ} (hc : c ≠ 0)
    (hbound : ∀ p, c.natAbs.factorization p ≤ r) (hpow : c ^ r ∣ x ^ (r + 1)) :
    c ∣ x := by
  apply Int.natAbs_dvd_natAbs.mp
  have hnat : c.natAbs ^ r ∣ x.natAbs ^ (r + 1) := by
    simpa only [Int.natAbs_pow] using Int.natAbs_dvd_natAbs.mpr hpow
  exact nat_scale_dvd_of_power_dvd (Int.natAbs_ne_zero.mpr hc) hbound hnat

end AnchorNormalization

#print axioms AnchorNormalization.squarefree_probe_descent
#print axioms AnchorNormalization.scale_dvd_of_power_dvd
