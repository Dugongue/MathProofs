import Mathlib.Algebra.BigOperators.Group.Finset.Basic

namespace TensorDeterminantPowers

/-- A Bézout identity synchronizes power solutions with product one. -/
theorem synchronized_powers {G ι : Type*} [CommGroup G] [Fintype ι]
    (n d k u : ι → ℤ) (m : ℤ) (r : ι → G)
    (hker : ∀ i (x : G), x ^ n i = 1 ↔ x ^ d i = 1)
    (hm : ∀ i, k i * d i = m)
    (hbezout : ∑ i, k i * u i = 1) :
    (∃ c : ι → G, (∀ i, c i ^ n i = r i ^ n i) ∧ ∏ i, c i = 1) ↔
      (∏ i, r i) ^ m = 1 := by
  let R := ∏ i, r i
  change (∃ c : ι → G, (∀ i, c i ^ n i = r i ^ n i) ∧ ∏ i, c i = 1) ↔ R ^ m = 1
  constructor
  · rintro ⟨c, hc, hp⟩
    have hratio (i : ι) : (r i * (c i)⁻¹) ^ d i = 1 := by
      apply (hker i _).mp
      rw [mul_zpow, inv_zpow, hc, mul_inv_cancel]
    have hpower (i : ι) : (r i * (c i)⁻¹) ^ m = 1 := by
      rw [← hm i, zpow_mul', hratio, one_zpow]
    have htotal : (∏ i, r i * (c i)⁻¹) = R := by
      rw [Finset.prod_mul_distrib, Finset.prod_inv_distrib, hp]
      simp [R]
    rw [← htotal, ← Finset.prod_zpow]
    exact Finset.prod_eq_one fun i _ => hpower i
  · intro hR
    let v : ι → ℤ := fun i => k i * u i
    let c : ι → G := fun i => r i * (R ^ v i)⁻¹
    refine ⟨c, ?_, ?_⟩
    · intro i
      have hd : (R ^ v i) ^ d i = 1 := by
        rw [← zpow_mul]
        have he : v i * d i = m * u i := by
          calc
            v i * d i = (k i * d i) * u i := by dsimp [v]; ac_rfl
            _ = m * u i := by rw [hm i]
        rw [he, zpow_mul, hR, one_zpow]
      have hn := (hker i _).mpr hd
      simp [c, mul_zpow, hn]
    · have hv : (∑ i, v i) = 1 := hbezout
      dsimp [c]
      have hprod (s : Finset ι) : (∏ i ∈ s, R ^ v i) = R ^ (∑ i ∈ s, v i) := by
        classical
        induction s using Finset.induction_on with
        | empty => simp
        | @insert a s ha ih => rw [Finset.prod_insert ha, Finset.sum_insert ha, ih, zpow_add]
      rw [Finset.prod_mul_distrib, Finset.prod_inv_distrib, hprod, hv]
      simp [R]

end TensorDeterminantPowers
