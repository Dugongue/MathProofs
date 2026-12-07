import Mathproof.Manin72Full.DischargePrimeAP3Local

/-! # Lane P4d: CRT multiplicativity of the local exponential sums (step (2))

For coprime `q₁, q₂` and residue sets `R₁ ⊆ grid q₁`, `R₂ ⊆ grid q₂`, the CRT-product set
`crtSet q₁ q₂ R₁ R₂ = {r mod q₁q₂ : r mod q₁ ∈ R₁, r mod q₂ ∈ R₂}` has
`lsum (q₁q₂) (crtSet …) k ξ = lsum q₁ R₁ k (u₁ ξ) · lsum q₂ R₂ k (u₂ ξ)`
whenever `u₁ q₂ + u₂ q₁ ≡ 1 (mod q₁q₂)` (`exists_crt_coeffs`). This makes the singular series an
Euler product: `A(ξ/q₁q₂) = A(u₁ξ/q₁) A(u₂ξ/q₂)`.
-/

namespace ManinKP.PrimeAP3

open Complex Finset

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Coordinatewise reduction modulo `q`. -/
def modv (q : ℕ) (r : ι → ℕ) : ι → ℕ := fun i => r i % q

/-- Coordinatewise CRT lift. -/
def crtv {q₁ q₂ : ℕ} (h : Nat.Coprime q₁ q₂) (r₁ r₂ : ι → ℕ) : ι → ℕ :=
  fun i => (Nat.chineseRemainder h (r₁ i) (r₂ i) : ℕ)

/-- The CRT-product residue set modulo `q₁ q₂`. -/
def crtSet (q₁ q₂ : ℕ) (R₁ R₂ : Finset (ι → ℕ)) : Finset (ι → ℕ) :=
  (grid ι (q₁ * q₂)).filter fun r => modv q₁ r ∈ R₁ ∧ modv q₂ r ∈ R₂

/-- CRT coefficients `u₁ q₂ + u₂ q₁ = 1 + m q₁ q₂`. -/
theorem exists_crt_coeffs {q₁ q₂ : ℕ} (h : Nat.Coprime q₁ q₂) (hq₁ : 0 < q₁) (hq₂ : 0 < q₂) :
    ∃ u₁ u₂ : ℕ, ∃ m : ℤ, ((u₁ * q₂ + u₂ * q₁ : ℕ) : ℤ) = 1 + m * (q₁ * q₂) := by
  have hb := Nat.gcd_eq_gcd_ab q₁ q₂
  rw [h] at hb
  set a := Nat.gcdA q₁ q₂
  set b := Nat.gcdB q₁ q₂
  have h1 : (0 : ℤ) < q₁ := by exact_mod_cast hq₁
  have h2 : (0 : ℤ) < q₂ := by exact_mod_cast hq₂
  have e1 : 0 ≤ b % (q₁ : ℤ) := Int.emod_nonneg _ h1.ne'
  have e2 : 0 ≤ a % (q₂ : ℤ) := Int.emod_nonneg _ h2.ne'
  refine ⟨(b % (q₁ : ℤ)).toNat, (a % (q₂ : ℤ)).toNat, -(b / q₁) - a / q₂, ?_⟩
  push_cast
  rw [Int.toNat_of_nonneg e1, Int.toNat_of_nonneg e2, Int.emod_def, Int.emod_def]
  push_cast at hb
  linear_combination -hb

lemma eC_mul_shift (k : ℤ) (a b : ℝ) (m : ℤ) (h : b = a + m) : eC (k * b) = eC (k * a) := by
  rw [h, mul_add, eC_add, show (k : ℝ) * m = ((k * m : ℤ) : ℝ) by push_cast; ring, eC_int,
    mul_one]

/-- The phase splits along CRT. -/
lemma ph_crt (q₁ q₂ : ℕ) (hq₁ : 0 < q₁) (hq₂ : 0 < q₂) (u₁ u₂ : ℕ) (m : ℤ)
    (hu : ((u₁ * q₂ + u₂ * q₁ : ℕ) : ℤ) = 1 + m * (q₁ * q₂)) (ξ r : ι → ℕ) :
    ph q₁ (fun i => ξ i * u₁) (zc (modv q₁ r)) + ph q₂ (fun i => ξ i * u₂) (zc (modv q₂ r)) =
      ph (q₁ * q₂) ξ (zc r) +
        ((∑ i, (ξ i : ℤ) * ((r i : ℤ) * m - u₁ * (r i / q₁ : ℕ) - u₂ * (r i / q₂ : ℕ)) : ℤ) :
          ℝ) := by
  have hq₁' : (q₁ : ℝ) ≠ 0 := by exact_mod_cast hq₁.ne'
  have hq₂' : (q₂ : ℝ) ≠ 0 := by exact_mod_cast hq₂.ne'
  have hu' : (u₁ : ℝ) * q₂ + u₂ * q₁ = 1 + m * (q₁ * q₂) := by exact_mod_cast hu
  unfold ph modv zc
  simp only [Nat.cast_mul, Int.cast_natCast, Int.cast_sum, Int.cast_mul, Int.cast_sub,
    div_eq_mul_inv, Finset.sum_mul]
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  have m1 : ((r i % q₁ : ℕ) : ℝ) = r i - q₁ * (r i / q₁ : ℕ) := by
    have := Nat.mod_add_div (r i) q₁
    have : ((r i % q₁ + q₁ * (r i / q₁) : ℕ) : ℝ) = r i := by exact_mod_cast this
    push_cast at this; linarith
  have m2 : ((r i % q₂ : ℕ) : ℝ) = r i - q₂ * (r i / q₂ : ℕ) := by
    have := Nat.mod_add_div (r i) q₂
    have : ((r i % q₂ + q₂ * (r i / q₂) : ℕ) : ℝ) = r i := by exact_mod_cast this
    push_cast at this; linarith
  rw [m1, m2]
  field_simp
  linear_combination (ξ i : ℝ) * (r i : ℝ) * hu'

/-- **CRT multiplicativity of local sums.** -/
theorem lsum_crt {q₁ q₂ : ℕ} (h : Nat.Coprime q₁ q₂) (hq₁ : 0 < q₁) (hq₂ : 0 < q₂)
    (u₁ u₂ : ℕ) (m : ℤ) (hu : ((u₁ * q₂ + u₂ * q₁ : ℕ) : ℤ) = 1 + m * (q₁ * q₂))
    (R₁ R₂ : Finset (ι → ℕ)) (hR₁ : R₁ ⊆ grid ι q₁) (hR₂ : R₂ ⊆ grid ι q₂) (k : ℤ)
    (ξ : ι → ℕ) :
    lsum (q₁ * q₂) (crtSet q₁ q₂ R₁ R₂) k ξ =
      lsum q₁ R₁ k (fun i => ξ i * u₁) * lsum q₂ R₂ k (fun i => ξ i * u₂) := by
  have hmod1 : ∀ r₁ r₂ : ι → ℕ, r₁ ∈ R₁ → modv q₁ (crtv h r₁ r₂) = r₁ := by
    intro r₁ r₂ hr; funext i
    have hlt := Finset.mem_range.1 (Fintype.mem_piFinset.1 (hR₁ hr) i)
    have := (Nat.chineseRemainder h (r₁ i) (r₂ i)).prop.1
    unfold Nat.ModEq at this
    simp only [modv, crtv]
    rw [this, Nat.mod_eq_of_lt hlt]
  have hmod2 : ∀ r₁ r₂ : ι → ℕ, r₂ ∈ R₂ → modv q₂ (crtv h r₁ r₂) = r₂ := by
    intro r₁ r₂ hr; funext i
    have hlt := Finset.mem_range.1 (Fintype.mem_piFinset.1 (hR₂ hr) i)
    have := (Nat.chineseRemainder h (r₁ i) (r₂ i)).prop.2
    unfold Nat.ModEq at this
    simp only [modv, crtv]
    rw [this, Nat.mod_eq_of_lt hlt]
  unfold lsum
  rw [Finset.sum_mul_sum, ← Finset.sum_product']
  refine Finset.sum_nbij' (fun r => (modv q₁ r, modv q₂ r)) (fun p => crtv h p.1 p.2)
    ?_ ?_ ?_ ?_ ?_
  · intro r hr
    have hr' := (Finset.mem_filter.1 hr).2
    exact Finset.mem_product.2 hr'
  · rintro ⟨r₁, r₂⟩ hp
    obtain ⟨h1, h2⟩ := Finset.mem_product.1 hp
    refine Finset.mem_filter.2 ⟨?_, ?_⟩
    · exact Fintype.mem_piFinset.2 fun i => Finset.mem_range.2
        (Nat.chineseRemainder_lt_mul h _ _ hq₁.ne' hq₂.ne')
    · simp only at h1 h2 ⊢
      rw [hmod1 r₁ r₂ h1, hmod2 r₁ r₂ h2]
      exact ⟨h1, h2⟩
  · intro r hr
    have hg := (Finset.mem_filter.1 hr).1
    funext i
    have hlt := Finset.mem_range.1 (Fintype.mem_piFinset.1 hg i)
    have hu := Nat.chineseRemainder_modEq_unique h (z := r i)
      (a := r i % q₁) (b := r i % q₂) (Nat.mod_modEq _ _).symm (Nat.mod_modEq _ _).symm
    unfold Nat.ModEq at hu
    have hlt2 := Nat.chineseRemainder_lt_mul h (r i % q₁) (r i % q₂) hq₁.ne' hq₂.ne'
    simp only [crtv, modv]
    rw [Nat.mod_eq_of_lt hlt, Nat.mod_eq_of_lt hlt2] at hu
    exact hu.symm
  · rintro ⟨r₁, r₂⟩ hp
    obtain ⟨h1, h2⟩ := Finset.mem_product.1 hp
    simp only at h1 h2 ⊢
    rw [hmod1 r₁ r₂ h1, hmod2 r₁ r₂ h2]
  · intro r _
    simp only
    rw [← eC_add, ← mul_add, ph_crt q₁ q₂ hq₁ hq₂ u₁ u₂ m hu ξ r]
    exact (eC_mul_shift k _ _ _ rfl).symm

end ManinKP.PrimeAP3
