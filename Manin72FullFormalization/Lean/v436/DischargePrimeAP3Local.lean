import Mathproof.Manin72Full.DischargePrimeAP3Fourier

/-! # Lane P4d: local exponential sums for the singular series (step (2), local part)

Residues modulo `q` are the grid `{0,…,q-1}^ι` (`grid ι q`, vectors `r : ι → ℕ`). For a set `R` of
residues (the local image of a residue class, or the units of `𝓞 K / q` in coordinates) the local
exponential sum with multiplier `k` at frequency `ξ` is
`lsum q R k ξ = Σ_{r ∈ R} e(k ⟨ξ, r⟩ / q)`, so `A(ξ/q) = lsum q R 1 ξ / #R`.

* `lsum_grid`: dual orthogonality (`R` = everything).
* `lsum_compl`, `norm_lsum_le_compl`: for a nonzero frequency, `‖lsum R‖ ≤ #(complement of R)`.
  For the units of `𝓞 K / p` (complement `≤ n p^{n-1}`) this is `|A(a/p)| ≤ n/(p − n)`.
* `lsum_parseval`, `lsum_parseval_erase`: `Σ_ξ ‖lsum R k ξ‖² = q^n #R` when `k` is prime to `q`, and
  `Σ_{ξ ≠ 0} = q^n #R − #R²`.
* `ternary_identity_mod`, `lsum_ternary`: `Σ_ξ S₀(ξ) S₁(2ξ) S₂(−ξ) = q^n · #{(r,s,t) : r + 2s ≡ t}`.
  These are the local densities, and they make the singular series positive.
* `lsum_tail_bound`: `Σ_{ξ ≠ 0} ‖S₀(ξ) S₁(2ξ) S₂(−ξ)‖ ≤ #R₀ᶜ · √(#R₁ #R₁ᶜ) · √(#R₂ #R₂ᶜ)`. With
  `#Rⱼᶜ ≤ n p^{n-1}` and normalisation by `#R₀ #R₁ #R₂`, this is the singular-series tail bound
  `|𝔖_p − 1| ≤ (n/(p − n))²`.

Mathlib and the P4c Fourier file only.
-/

namespace ManinKP.PrimeAP3

open Complex Finset

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- A residue vector as an integer vector. -/
def zc (r : ι → ℕ) : ι → ℤ := fun i => (r i : ℤ)

lemma zc_injective : Function.Injective (zc : (ι → ℕ) → ι → ℤ) := by
  intro r r' h
  funext i
  have := congrFun h i
  simpa [zc] using this

/-- `zc` as an embedding. -/
def zcEmb : (ι → ℕ) ↪ (ι → ℤ) := ⟨zc, zc_injective⟩

lemma ph_zc_comm (q : ℕ) (ξ r : ι → ℕ) : ph q ξ (zc r) = ph q r (zc ξ) := by
  unfold ph zc
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  push_cast; ring

lemma ph_zero_left (q : ℕ) (x : ι → ℤ) : ph q (0 : ι → ℕ) x = 0 := by
  simp [ph]

/-- Local exponential sum `Σ_{r ∈ R} e(k ⟨ξ, r⟩ / q)`. -/
noncomputable def lsum (q : ℕ) (R : Finset (ι → ℕ)) (k : ℤ) (ξ : ι → ℕ) : ℂ :=
  ∑ r ∈ R, eC (k * ph q ξ (zc r))

lemma lsum_zero (q : ℕ) (R : Finset (ι → ℕ)) (k : ℤ) : lsum q R k 0 = R.card := by
  simp [lsum, ph_zero_left, eC_zero]

lemma lsum_eq_FT (q : ℕ) (R : Finset (ι → ℕ)) (k : ℤ) (ξ : ι → ℕ) :
    lsum q R k ξ = FT q (R.map zcEmb) (fun _ => 1) k ξ := by
  simp [lsum, FT, zcEmb]

/-- **Dual orthogonality**: the full residue sum. -/
theorem lsum_grid (q : ℕ) (hq : 0 < q) (k : ℤ) (ξ : ι → ℕ) :
    lsum q (grid ι q) k ξ =
      if ∀ i, (q : ℤ) ∣ k * ξ i then (q : ℂ) ^ Fintype.card ι else 0 := by
  unfold lsum
  have h : ∀ r : ι → ℕ, eC (k * ph q ξ (zc r)) = eC (ph q r (k • zc ξ)) := by
    intro r
    rw [ph_zsmul, ph_zc_comm]
  simp_rw [h]
  rw [orthN q hq]
  simp only [zc, Pi.smul_apply, smul_eq_mul]
  exact if_congr Iff.rfl rfl rfl

/-- For a nonzero frequency, a residue set and its complement have opposite sums. -/
theorem lsum_compl (q : ℕ) (hq : 0 < q) (R : Finset (ι → ℕ)) (hR : R ⊆ grid ι q) (k : ℤ)
    (ξ : ι → ℕ) (hξ : ¬ ∀ i, (q : ℤ) ∣ k * ξ i) :
    lsum q R k ξ = - lsum q (grid ι q \ R) k ξ := by
  have h := lsum_grid q hq k ξ
  rw [if_neg hξ] at h
  unfold lsum at h ⊢
  rw [← Finset.sum_sdiff hR] at h
  linear_combination h

/-- **Complement bound.** -/
theorem norm_lsum_le_compl (q : ℕ) (hq : 0 < q) (R : Finset (ι → ℕ)) (hR : R ⊆ grid ι q)
    (k : ℤ) (ξ : ι → ℕ) (hξ : ¬ ∀ i, (q : ℤ) ∣ k * ξ i) :
    ‖lsum q R k ξ‖ ≤ ((grid ι q \ R).card : ℝ) := by
  rw [lsum_compl q hq R hR k ξ hξ, norm_neg]
  unfold lsum
  calc _ ≤ ∑ r ∈ grid ι q \ R, ‖eC (k * ph q ξ (zc r))‖ := norm_sum_le _ _
    _ = _ := by simp [norm_eC]

/-- A nonzero grid frequency is not divisible by `q` in some coordinate. -/
lemma not_all_dvd_of_mem_erase {q : ℕ} {ξ : ι → ℕ} (hξ : ξ ∈ (grid ι q).erase 0) :
    ¬ ∀ i, (q : ℤ) ∣ 1 * ξ i := by
  intro h
  obtain ⟨hne, hg⟩ := Finset.mem_erase.1 hξ
  apply hne
  funext i
  have hi := Finset.mem_range.1 (Fintype.mem_piFinset.1 hg i)
  have h1 := h i
  rw [one_mul] at h1
  have h2 : q ∣ ξ i := by exact_mod_cast h1
  exact Nat.eq_zero_of_dvd_of_lt h2 hi

/-- Multiplication by `k` prime to `q` separates residues. -/
theorem sepMul_of_coprime (q : ℕ) (k : ℤ) (hk : IsCoprime k q) (R : Finset (ι → ℕ))
    (hR : R ⊆ grid ι q) : SepMul q k (R.map zcEmb) := by
  intro x hx x' hx' hd
  simp only [Finset.mem_map] at hx hx'
  obtain ⟨r, hr, rfl⟩ := hx
  obtain ⟨r', hr', rfl⟩ := hx'
  funext i
  have hri := Finset.mem_range.1 (Fintype.mem_piFinset.1 (hR hr) i)
  have hr'i := Finset.mem_range.1 (Fintype.mem_piFinset.1 (hR hr') i)
  have h1 : (q : ℤ) ∣ k * ((r i : ℤ) - r' i) := by
    have := hd i
    simpa [zcEmb, zc, Pi.smul_apply, smul_eq_mul] using this
  have h2 : (q : ℤ) ∣ (r i : ℤ) - r' i := hk.symm.dvd_of_dvd_mul_left h1
  have h3 : |(r i : ℤ) - r' i| < q := by
    rw [abs_lt]; constructor <;> omega
  have h4 := Int.eq_zero_of_abs_lt_dvd h2 h3
  simp only [zcEmb, Function.Embedding.coeFn_mk, zc]
  omega

/-- **Local Parseval.** -/
theorem lsum_parseval (q : ℕ) (hq : 0 < q) (k : ℤ) (hk : IsCoprime k q) (R : Finset (ι → ℕ))
    (hR : R ⊆ grid ι q) :
    ∑ ξ ∈ grid ι q, ‖lsum q R k ξ‖ ^ 2 = (q : ℝ) ^ Fintype.card ι * R.card := by
  simp_rw [lsum_eq_FT]
  rw [parseval q hq _ _ k (sepMul_of_coprime q k hk R hR)]
  simp

lemma zero_mem_grid {q : ℕ} (hq : 0 < q) : (0 : ι → ℕ) ∈ grid ι q :=
  Fintype.mem_piFinset.2 fun _ => Finset.mem_range.2 hq

/-- **Local Parseval without the zero frequency.** -/
theorem lsum_parseval_erase (q : ℕ) (hq : 0 < q) (k : ℤ) (hk : IsCoprime k q)
    (R : Finset (ι → ℕ)) (hR : R ⊆ grid ι q) :
    ∑ ξ ∈ (grid ι q).erase 0, ‖lsum q R k ξ‖ ^ 2 =
      (q : ℝ) ^ Fintype.card ι * R.card - (R.card : ℝ) ^ 2 := by
  have h := Finset.add_sum_erase _ (fun ξ => ‖lsum q R k ξ‖ ^ 2) (zero_mem_grid (ι := ι) hq)
  rw [lsum_parseval q hq k hk R hR, lsum_zero] at h
  simp only [Complex.norm_natCast] at h
  linarith

/-- **Ternary identity modulo `M`** (no separation hypothesis): the Fourier sum counts the triples
with `x + 2y ≡ z` coordinatewise modulo `M`. -/
theorem ternary_identity_mod (M : ℕ) (hM : 0 < M) (A₁ A₂ A₃ : Finset (ι → ℤ))
    (f₁ f₂ f₃ : (ι → ℤ) → ℝ) :
    ∑ ξ ∈ grid ι M, FT M A₁ f₁ 1 ξ * FT M A₂ f₂ 2 ξ * FT M A₃ f₃ (-1) ξ =
      (M : ℂ) ^ Fintype.card ι * ∑ x ∈ A₁, ∑ y ∈ A₂, ∑ z ∈ A₃,
        if ∀ i, (M : ℤ) ∣ (x + (2 : ℤ) • y - z) i then ((f₁ x * f₂ y * f₃ z : ℝ) : ℂ)
        else 0 := by
  unfold FT
  have hexp : ∀ ξ : ι → ℕ,
      (∑ x ∈ A₁, (f₁ x : ℂ) * eC ((1 : ℤ) * ph M ξ x)) *
        (∑ y ∈ A₂, (f₂ y : ℂ) * eC ((2 : ℤ) * ph M ξ y)) *
          (∑ z ∈ A₃, (f₃ z : ℂ) * eC ((-1 : ℤ) * ph M ξ z)) =
      ∑ x ∈ A₁, ∑ y ∈ A₂, ∑ z ∈ A₃,
        ((f₁ x : ℂ) * f₂ y * f₃ z) * eC (ph M ξ (x + (2 : ℤ) • y - z)) := by
    intro ξ
    rw [Finset.sum_mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun z _ => ?_
    rw [ph_sub, ph_add, ph_zsmul]
    have : ph M ξ x + (2 : ℤ) * ph M ξ y - ph M ξ z =
        (1 : ℤ) * ph M ξ x + (2 : ℤ) * ph M ξ y + (-1 : ℤ) * ph M ξ z := by push_cast; ring
    rw [this, eC_add, eC_add]
    ring
  simp_rw [hexp]
  rw [Finset.sum_comm, Finset.mul_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.sum_comm, Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [Finset.sum_comm, Finset.mul_sum]
  refine Finset.sum_congr rfl fun z _ => ?_
  rw [← Finset.mul_sum, orthN M hM]
  split_ifs
  · push_cast; ring
  · ring

/-- **Local ternary identity** (local density of `x + 2y = z` modulo `q`). -/
theorem lsum_ternary (q : ℕ) (hq : 0 < q) (R₀ R₁ R₂ : Finset (ι → ℕ)) :
    ∑ ξ ∈ grid ι q, lsum q R₀ 1 ξ * lsum q R₁ 2 ξ * lsum q R₂ (-1) ξ =
      (q : ℂ) ^ Fintype.card ι *
        ((∑ r ∈ R₀, ∑ s ∈ R₁, ∑ t ∈ R₂,
          if ∀ i, (q : ℤ) ∣ (r i : ℤ) + 2 * s i - t i then (1 : ℝ) else 0 : ℝ) : ℂ) := by
  simp_rw [lsum_eq_FT]
  rw [ternary_identity_mod q hq]
  congr 1
  simp only [Finset.sum_map, zcEmb, Function.Embedding.coeFn_mk, zc, Pi.sub_apply,
    Pi.add_apply, Pi.smul_apply, smul_eq_mul, mul_one]
  rw [Complex.ofReal_sum]
  refine Finset.sum_congr rfl fun r _ => ?_
  rw [Complex.ofReal_sum]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [Complex.ofReal_sum]
  refine Finset.sum_congr rfl fun t _ => ?_
  split_ifs with h <;> simp [h]

/-- **Singular-series tail bound at one modulus.** For `q` odd (so `2` is invertible), the
nonzero frequencies contribute at most `#R₀ᶜ · √(#R₁ #R₁ᶜ) · √(#R₂ #R₂ᶜ)`, written via Parseval
as `#R₀ᶜ · √(q^n #R₁ − #R₁²) · √(q^n #R₂ − #R₂²)`. -/
theorem lsum_tail_bound (q : ℕ) (hq : 0 < q) (h2 : IsCoprime (2 : ℤ) q)
    (R₀ R₁ R₂ : Finset (ι → ℕ)) (hR₀ : R₀ ⊆ grid ι q) (hR₁ : R₁ ⊆ grid ι q)
    (hR₂ : R₂ ⊆ grid ι q) :
    ∑ ξ ∈ (grid ι q).erase 0,
        ‖lsum q R₀ 1 ξ‖ * ‖lsum q R₁ 2 ξ‖ * ‖lsum q R₂ (-1) ξ‖ ≤
      ((grid ι q \ R₀).card : ℝ) *
        (Real.sqrt ((q : ℝ) ^ Fintype.card ι * R₁.card - (R₁.card : ℝ) ^ 2) *
          Real.sqrt ((q : ℝ) ^ Fintype.card ι * R₂.card - (R₂.card : ℝ) ^ 2)) := by
  have hm1 : IsCoprime (-1 : ℤ) q := isCoprime_one_left.neg_left
  rw [← lsum_parseval_erase q hq 2 h2 R₁ hR₁, ← lsum_parseval_erase q hq (-1) hm1 R₂ hR₂]
  have hb : ∀ ξ ∈ (grid ι q).erase 0,
      ‖lsum q R₀ 1 ξ‖ * ‖lsum q R₁ 2 ξ‖ * ‖lsum q R₂ (-1) ξ‖ ≤
        ((grid ι q \ R₀).card : ℝ) * (‖lsum q R₁ 2 ξ‖ * ‖lsum q R₂ (-1) ξ‖) := by
    intro ξ hξ
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_right
      (norm_lsum_le_compl q hq R₀ hR₀ 1 ξ (not_all_dvd_of_mem_erase hξ)) (by positivity)
  calc _ ≤ ∑ ξ ∈ (grid ι q).erase 0,
        ((grid ι q \ R₀).card : ℝ) * (‖lsum q R₁ 2 ξ‖ * ‖lsum q R₂ (-1) ξ‖) :=
        Finset.sum_le_sum hb
    _ = ((grid ι q \ R₀).card : ℝ) *
        ∑ ξ ∈ (grid ι q).erase 0, ‖lsum q R₁ 2 ξ‖ * ‖lsum q R₂ (-1) ξ‖ := by
        rw [Finset.mul_sum]
    _ ≤ _ := mul_le_mul_of_nonneg_left (sum_norm_mul_le _ _ _) (by positivity)

end ManinKP.PrimeAP3
