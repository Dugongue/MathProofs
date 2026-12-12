import Mathproof.H10NumberFields.R7DProp314

/-!
# `R7D.Gap_WeakApprox` is a theorem

Source: arXiv 2611.16130 v1, §3.1 ((3.1)–(3.3)) and the proof of Proposition 3.14 (v1 l.1306–1338).
The paper chooses `D` by weak approximation at `∞, 2, 3, 5, 7` and then `t` by weak approximation
again. For an integer `z` both choices can be made explicit, which is what is done here:

* `|z| = s k²` with `s` squarefree; `g = gcd(s, 210)`, `s' = s/g`, `r s' ≡ 1 (mod M)`,
  `M = 2⁴3²5²7²`; `δ = sgn(z) g r`, so `δ z = (g k)² N₀` with `N₀ = s' r ≡ 1 (mod M)`.
  `D = {±g r : g ∣ 210, r < M}` is finite.
* `μ = sgn(z) 2^e μ₀` (`s = 2^e s₀`, `μ₀ ≡ 7 s₀ (mod 8)`), so `μ z = 4^e μ₀ s₀ k²`, `μ₀ s₀ ≡ 7`.
* `t = a/(b g k)` with `b = 1 + M N₀ (3|z|)` and `a ≡ 1 (mod M)` the largest with `N₀ a² ≤ b²`.
  Then `U = Q/(μP)`, `H = E/(μP)²`, `P = b² + N₀a²`, `Q = b² − N₀a²`, `E = (μP)² − μ z Q²`.

The local facts used by v1 ("`H ∈ ℚ_q^{×2}`", "a norm from an unramified extension has even
valuation") are replaced by two descent lemmas on `η c² = …` (`sqclass_int`, `jacobi_beta`); the
second is Mathlib's `jacobiSym.prime_dvd_of_eq_neg_one` iterated.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8A

/-! ## Two descent lemmas -/

theorem sq_dvd_of_sq_dvd_mul_sq {q η c : ℕ} (hq : q.Prime) (hc : ¬ q ∣ c)
    (h : (q : ℤ) ^ 2 ∣ (η : ℤ) * (c : ℤ) ^ 2) : q ^ 2 ∣ η := by
  have h' : q ^ 2 ∣ η * c ^ 2 := by exact_mod_cast h
  have hcop : Nat.Coprime (q ^ 2) (c ^ 2) :=
    Nat.Coprime.pow 2 2 ((Nat.Prime.coprime_iff_not_dvd hq).mpr hc)
  exact hcop.dvd_of_dvd_mul_right h'

/-- **Local square class at an odd-valuation-free place.** If `η c² = q^{2s} X₁² − Y` with
`q ∤ X₁`, `q^{2s+j} ∣ Y` and `η` squarefree, then `q ∤ η` and `η c₁² ≡ X₁² (mod q^j)` for some
`c₁` prime to `q`. (This is "`H ∈ ℚ_q^{×2}`" of v1 Prop. 3.14, in the form it is used.) -/
theorem sqclass_int {q : ℕ} (hq : q.Prime) {η : ℕ} (hη : Squarefree η) {X₁ : ℤ} {j : ℕ}
    (hj : 1 ≤ j) (hX : ¬ (q : ℤ) ∣ X₁) :
    ∀ (s c : ℕ) (Y : ℤ), (q : ℤ) ^ (2 * s + j) ∣ Y →
      (η : ℤ) * (c : ℤ) ^ 2 = (q : ℤ) ^ (2 * s) * X₁ ^ 2 - Y →
      ¬ q ∣ η ∧ ∃ c₁ : ℕ, ¬ q ∣ c₁ ∧ (q : ℤ) ^ j ∣ X₁ ^ 2 - η * (c₁ : ℤ) ^ 2 := by
  have hqZ : Prime (q : ℤ) := Nat.prime_iff_prime_int.mp hq
  have hq0 : (q : ℤ) ≠ 0 := by exact_mod_cast hq.ne_zero
  intro s
  induction s with
  | zero =>
    intro c Y hY h
    simp only [mul_zero, pow_zero, one_mul, zero_add] at hY h
    have hqY : (q : ℤ) ∣ Y := (dvd_pow_self _ (by omega)).trans hY
    have hX2 : ¬ (q : ℤ) ∣ X₁ ^ 2 := fun hd => hX (hqZ.dvd_of_dvd_pow hd)
    refine ⟨fun hd => hX2 ?_, c, fun hd => hX2 ?_, ?_⟩
    · have : (q : ℤ) ∣ (η : ℤ) * (c : ℤ) ^ 2 := Dvd.dvd.mul_right (by exact_mod_cast hd) _
      have := dvd_add this hqY
      rwa [h, sub_add_cancel] at this
    · have : (q : ℤ) ∣ (η : ℤ) * (c : ℤ) ^ 2 :=
        Dvd.dvd.mul_left (dvd_pow (by exact_mod_cast hd) two_ne_zero) _
      have := dvd_add this hqY
      rwa [h, sub_add_cancel] at this
    · have : X₁ ^ 2 - (η : ℤ) * (c : ℤ) ^ 2 = Y := by rw [h]; ring
      rw [this]; exact hY
  | succ s ih =>
    intro c Y hY h
    obtain ⟨y, rfl⟩ := hY
    have hq2 : (q : ℤ) ^ 2 ∣ (η : ℤ) * (c : ℤ) ^ 2 := by
      rw [h]
      refine dvd_sub (Dvd.dvd.mul_right (pow_dvd_pow _ (by omega)) _)
        (Dvd.dvd.mul_right (pow_dvd_pow _ (by omega)) _)
    have hqc : q ∣ c := by
      by_contra hc
      have := sq_dvd_of_sq_dvd_mul_sq hq hc hq2
      exact hq.one_lt.ne' (Nat.isUnit_iff.mp (hη q (by rw [← sq]; exact this)))
    obtain ⟨c', rfl⟩ := hqc
    refine ih c' ((q : ℤ) ^ (2 * s + j) * y) (dvd_mul_right _ _) ?_
    apply mul_left_cancel₀ (pow_ne_zero 2 hq0)
    have e1 : (q : ℤ) ^ (2 * (s + 1) + j) = (q : ℤ) ^ 2 * (q : ℤ) ^ (2 * s + j) := by
      rw [← pow_add]; ring_nf
    have e2 : (q : ℤ) ^ (2 * (s + 1)) = (q : ℤ) ^ 2 * (q : ℤ) ^ (2 * s) := by
      rw [← pow_add]; ring_nf
    rw [e1, e2] at h
    push_cast at h
    linear_combination h

/-- **The norm lemma** (v1 Prop. 3.14, "`H` would be a non-zero norm from the unramified
extension"): if `η c² = X² − βW²` with `η` squarefree, `q ∣ η` an odd prime, `c ≠ 0`, then
`(β/q) ≠ −1`. -/
theorem jacobi_ne_neg_one {q β η : ℕ} (hq : q.Prime) (hη : Squarefree η) (hqη : q ∣ η) :
    ∀ (c : ℕ) (X W : ℤ), c ≠ 0 → (η : ℤ) * (c : ℤ) ^ 2 = X ^ 2 - β * W ^ 2 →
      jacobiSym β q ≠ -1 := by
  have := Fact.mk hq
  have hq0 : (q : ℤ) ≠ 0 := by exact_mod_cast hq.ne_zero
  intro c
  induction c using Nat.strong_induction_on with
  | _ c ih =>
    intro X W hc h hJ
    have hd : (q : ℤ) ∣ X ^ 2 - (β : ℤ) * W ^ 2 := by
      rw [← h]; exact Dvd.dvd.mul_right (by exact_mod_cast hqη) _
    obtain ⟨⟨X', rfl⟩, ⟨W', rfl⟩⟩ := jacobiSym.prime_dvd_of_eq_neg_one hJ hd
    have hq2 : (q : ℤ) ^ 2 ∣ (η : ℤ) * (c : ℤ) ^ 2 := by
      rw [h]; exact ⟨X' ^ 2 - β * W' ^ 2, by ring⟩
    have hqc : q ∣ c := by
      by_contra hc'
      have := sq_dvd_of_sq_dvd_mul_sq hq hc' hq2
      exact hq.one_lt.ne' (Nat.isUnit_iff.mp (hη q (by rw [← sq]; exact this)))
    obtain ⟨c', rfl⟩ := hqc
    have hc' : c' ≠ 0 := by rintro rfl; simp at hc
    refine ih c' ?_ X' W' hc' ?_ hJ
    · have := hq.one_lt
      exact lt_mul_left (Nat.pos_of_ne_zero hc') this
    · apply mul_left_cancel₀ (pow_ne_zero 2 hq0)
      push_cast at h
      linear_combination h

theorem jacobi_eq_one_of_sqclass {q η c₁ : ℕ} (hq : q.Prime) (hq2 : q ≠ 2) (hη : ¬ q ∣ η)
    (hc : ¬ q ∣ c₁) {X₁ : ℤ} (hX : ¬ (q : ℤ) ∣ X₁) (h : (q : ℤ) ∣ X₁ ^ 2 - η * (c₁ : ℤ) ^ 2) :
    jacobiSym η q = 1 := by
  have := Fact.mk hq
  have hcop : ∀ {x : ℤ}, ¬ (q : ℤ) ∣ x → x.gcd q = 1 := by
    intro x hx
    exact Int.isCoprime_iff_gcd_eq_one.mp
      ((Prime.coprime_iff_not_dvd (Nat.prime_iff_prime_int.mp hq)).mpr hx).symm
  have h1 : jacobiSym ((η : ℤ) * (c₁ : ℤ) ^ 2) q = jacobiSym (X₁ ^ 2) q := by
    apply jacobiSym.mod_left'
    exact Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
      (Int.emod_eq_zero_of_dvd (by rw [← neg_sub]; exact (dvd_neg).mpr h))
  rw [jacobiSym.mul_left, jacobiSym.sq_one' (hcop hX), jacobiSym.pow_left,
    jacobiSym.sq_one (hcop (by exact_mod_cast hc)), mul_one] at h1
  exact h1


/-! ## Arithmetic helpers -/

theorem int_odd_sq_mod8 {x : ℤ} (hx : ¬ (2 : ℤ) ∣ x) : (8 : ℤ) ∣ x ^ 2 - 1 := by
  obtain ⟨y, rfl⟩ : ∃ y, x = 2 * y + 1 := ⟨x / 2, by omega⟩
  obtain ⟨w, hw⟩ := Int.even_mul_succ_self y
  exact ⟨w, by linear_combination 4 * hw⟩

theorem nat_odd_sq_mod8 {x : ℕ} (hx : x % 2 = 1) : x ^ 2 % 8 = 1 := by
  have h : x % 8 = 1 ∨ x % 8 = 3 ∨ x % 8 = 5 ∨ x % 8 = 7 := by omega
  rcases h with h | h | h | h <;> rw [Nat.pow_mod, h]

/-- The modulus `M = 2⁴3²5²7²`. -/
abbrev Mmod : ℕ := 176400

/-- The finite set `D` of v1 §3.1, made explicit: `±g r` with `g ∣ 210`, `r < M`. -/
def Dset : Finset ℚ :=
  (((({1, -1} : Finset ℤ) ×ˢ Nat.divisors 210) ×ˢ Finset.range Mmod)).image
    fun x : (ℤ × ℕ) × ℕ => ((x.1.1 * (x.1.2 : ℤ) * (x.2 : ℤ) : ℤ) : ℚ)

theorem modEq_one_pow_add {M a b : ℤ} (ha : a ≡ 1 [ZMOD M]) (hb : b ≡ 1 [ZMOD M]) :
    b ^ 2 + a ^ 2 ≡ 2 [ZMOD M] := by
  have := (hb.pow 2).add (ha.pow 2)
  simpa using this


theorem not_dvd_sg_two_pow {q : ℕ} (hq : q.Prime) (hq2 : q ≠ 2) {sg : ℤ} (hsg : sg = 1 ∨ sg = -1)
    (e : ℕ) : ¬ (q : ℤ) ∣ sg * 2 ^ e := by
  have hqZ : Prime (q : ℤ) := Nat.prime_iff_prime_int.mp hq
  intro h
  rcases hqZ.dvd_or_dvd h with h | h
  · rcases hsg with rfl | rfl
    · exact hqZ.not_dvd_one h
    · exact hqZ.not_dvd_one (by simpa using h)
  · have h2 : (q : ℤ) ∣ 2 := hqZ.dvd_of_dvd_pow h
    have : q ∣ 2 := by exact_mod_cast h2
    exact hq2 ((Nat.prime_dvd_prime_iff_eq hq Nat.prime_two).mp this)

/-- **`R7D.Gap_WeakApprox` holds**, with the explicit `D = Dset`. -/
theorem gap_WeakApprox_proved : R7D.Gap_WeakApprox := by
  refine ⟨Dset, fun z hz0 => ?_⟩
  set n := z.natAbs with hn_def
  have hn : 0 < n := Int.natAbs_pos.mpr hz0
  obtain ⟨sg, hsg, hz⟩ : ∃ sg : ℤ, (sg = 1 ∨ sg = -1) ∧ z = sg * n := by
    rcases Int.natAbs_eq z with h | h
    · exact ⟨1, Or.inl rfl, by rw [one_mul]; exact h⟩
    · exact ⟨-1, Or.inr rfl, by rw [neg_one_mul]; exact h⟩
  have hsg2 : sg * sg = 1 := by rcases hsg with rfl | rfl <;> norm_num
  -- `|z| = k² s`
  obtain ⟨s, k, hs0, hk0, hsk, hssq⟩ := Nat.sq_mul_squarefree_of_pos hn
  -- `μ`
  obtain ⟨e, s₀, he, hs₀, hs₀odd⟩ : ∃ e s₀ : ℕ, e ≤ 1 ∧ s = 2 ^ e * s₀ ∧ s₀ % 2 = 1 := by
    by_cases h2 : 2 ∣ s
    · obtain ⟨s₀, rfl⟩ := h2
      refine ⟨1, s₀, le_refl _, by ring, ?_⟩
      by_contra h
      have : 2 * 2 ∣ 2 * s₀ := Nat.mul_dvd_mul_left 2 (by omega)
      exact absurd (Nat.isUnit_iff.mp (hssq 2 this)) (by norm_num)
    · exact ⟨0, s, by norm_num, by ring, by omega⟩
  set μ₀ := (7 * s₀) % 8 with hμ₀_def
  have hμ₀ : μ₀ = 1 ∨ μ₀ = 3 ∨ μ₀ = 5 ∨ μ₀ = 7 := by omega
  have hμ₀s₀ : (μ₀ * s₀) % 8 = 7 := by
    have h : s₀ % 8 = 1 ∨ s₀ % 8 = 3 ∨ s₀ % 8 = 5 ∨ s₀ % 8 = 7 := by omega
    rw [Nat.mul_mod, hμ₀_def, Nat.mul_mod 7]
    rcases h with h | h | h | h <;> rw [h]
  have hμ₀0 : μ₀ ≠ 0 := by omega
  have hμ₀210 : μ₀ ∣ 210 := by rcases hμ₀ with h | h | h | h <;> rw [h] <;> norm_num
  set μ : ℤ := sg * (2 ^ e * μ₀) with hμ_def
  have hμM : μ ∈ R3B.multM := by
    have he' : e = 0 ∨ e = 1 := by omega
    rcases hsg with rfl | rfl <;> rcases he' with rfl | rfl <;>
      rcases hμ₀ with h | h | h | h <;> rw [hμ_def, h] <;> norm_num [R3B.multM]
  have hμ0 : μ ≠ 0 := R3B.multM_ne_zero μ hμM
  have hμabs : 1 ≤ 2 ^ e * μ₀ := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by positivity) hμ₀0)
  have hμz : μ * z = ((2 ^ e * μ₀ * n : ℕ) : ℤ) := by
    rw [hμ_def, hz]; push_cast; linear_combination (2 ^ e * (μ₀ : ℤ) * (n : ℤ)) * hsg2
  have hμ2 : μ ^ 2 = ((2 ^ e * μ₀ : ℕ) : ℤ) ^ 2 := by
    rw [hμ_def]; push_cast; linear_combination ((2 : ℤ) ^ e * (μ₀ : ℤ)) ^ 2 * hsg2
  -- `β`
  have hμs₀pos : 0 < μ₀ * s₀ := Nat.mul_pos (Nat.pos_of_ne_zero hμ₀0) (by omega)
  obtain ⟨β, c₀, hβ0, hc₀0, hβc, hβsq⟩ := Nat.sq_mul_squarefree_of_pos hμs₀pos
  have hn_eq : n = k ^ 2 * (2 ^ e * s₀) := by rw [← hsk, hs₀]
  set kβ : ℕ := 2 ^ e * k * c₀ with hkβ
  have hμzβ : μ * z = (β : ℤ) * (kβ : ℤ) ^ 2 := by
    rw [hμz, hn_eq, hkβ]; push_cast
    have : ((μ₀ : ℤ) * (s₀ : ℤ)) = (c₀ : ℤ) ^ 2 * β := by exact_mod_cast hβc.symm
    linear_combination (2 ^ e * 2 ^ e * (k : ℤ) ^ 2) * this
  have hc₀odd : c₀ % 2 = 1 := by
    by_contra h
    have h2 : 2 ∣ c₀ ^ 2 * β := Dvd.dvd.mul_right (dvd_pow (by omega) two_ne_zero) _
    rw [hβc] at h2; omega
  have hβ7 : β % 8 = 7 := by
    have := nat_odd_sq_mod8 hc₀odd
    rw [← hμ₀s₀, ← hβc, Nat.mul_mod, this, one_mul, Nat.mod_mod]
  -- `δ`
  set g := Nat.gcd s 210 with hg_def
  have hg0 : 0 < g := Nat.gcd_pos_of_pos_left _ hs0
  set s' := s / g with hs'_def
  have hss' : s = g * s' := (Nat.mul_div_cancel' (Nat.gcd_dvd_left s 210)).symm
  have hs'cop : Nat.Coprime s' 210 := by
    refine Nat.coprime_of_dvd fun p hp h1 h2 => ?_
    have hpg : p ∣ g := Nat.dvd_gcd (hss' ▸ Dvd.dvd.mul_left h1 g) h2
    have : p * p ∣ s := hss' ▸ Nat.mul_dvd_mul hpg h1
    exact hp.one_lt.ne' (Nat.isUnit_iff.mp (hssq p this))
  have hs'M : Nat.Coprime s' Mmod :=
    Nat.Coprime.coprime_dvd_right (by norm_num [Mmod] : Mmod ∣ 210 ^ 4)
      (Nat.Coprime.pow_right 4 hs'cop)
  obtain ⟨r, hrM, hr⟩ := Nat.exists_mul_mod_eq_one_of_coprime hs'M (by norm_num [Mmod])
  set N₀ := s' * r with hN₀_def
  have hN₀0 : 0 < N₀ := by
    rcases Nat.eq_zero_or_pos N₀ with h | h
    · rw [h] at hr; simp at hr
    · exact h
  set δ : ℚ := ((sg * (g : ℤ) * (r : ℤ) : ℤ) : ℚ) with hδ_def
  have hδD : δ ∈ Dset := by
    refine Finset.mem_image.mpr ⟨((sg, g), r), ?_, rfl⟩
    simp only [Finset.mem_product, Finset.mem_insert, Finset.mem_singleton, Finset.mem_range,
      Nat.mem_divisors]
    exact ⟨⟨hsg, Nat.gcd_dvd_right s 210, by norm_num⟩, hrM⟩
  have hnq : (n : ℚ) = (k : ℚ) ^ 2 * ((g : ℚ) * (s' : ℚ)) := by
    have h := hn_eq
    rw [← hs₀, hss'] at h
    rw [h]; push_cast; ring
  have hδz : δ * (z : ℚ) = ((g * k : ℕ) : ℚ) ^ 2 * (N₀ : ℚ) := by
    rw [hδ_def, hz]; push_cast; rw [hnq]
    have : ((sg : ℚ) * sg) = 1 := by exact_mod_cast hsg2
    rw [hN₀_def]; push_cast
    linear_combination ((g : ℚ) ^ 2 * r * k ^ 2 * s') * this
  -- `t`
  set b : ℕ := 1 + Mmod * N₀ * (3 * n) with hb_def
  have hbX : Mmod * N₀ * (3 * n) < b := by rw [hb_def, add_comm]; exact Nat.lt_succ_self _
  have h3n : 0 < N₀ * (3 * n) := by positivity
  have hMb : Mmod ≤ b := by
    have : Mmod ≤ Mmod * (N₀ * (3 * n)) := Nat.le_mul_of_pos_right Mmod h3n
    rw [← mul_assoc] at this; omega
  have hN₀b : N₀ ≤ b := by
    have h1 : N₀ ≤ Mmod * N₀ := Nat.le_mul_of_pos_left N₀ (by norm_num [Mmod])
    have h2 : Mmod * N₀ ≤ Mmod * N₀ * (3 * n) := Nat.le_mul_of_pos_right _ (by positivity)
    omega
  set j := Nat.findGreatest (fun j => N₀ * (1 + Mmod * j) ^ 2 ≤ b ^ 2) b with hj_def
  set a : ℕ := 1 + Mmod * j with ha_def
  have ha : N₀ * a ^ 2 ≤ b ^ 2 := by
    refine Nat.findGreatest_spec (P := fun j => N₀ * (1 + Mmod * j) ^ 2 ≤ b ^ 2) (Nat.zero_le b) ?_
    simp only [mul_zero, add_zero, one_pow, mul_one]
    exact le_trans hN₀b (Nat.le_self_pow two_ne_zero b)
  have ha' : b ^ 2 < N₀ * (a + Mmod) ^ 2 := by
    by_contra hcon
    push_neg at hcon
    by_cases hjb : j + 1 ≤ b
    · refine Nat.findGreatest_is_greatest (P := fun j => N₀ * (1 + Mmod * j) ^ 2 ≤ b ^ 2)
        (Nat.lt_succ_self _) hjb ?_
      show N₀ * (1 + Mmod * (j + 1)) ^ 2 ≤ b ^ 2
      rw [show 1 + Mmod * (j + 1) = a + Mmod by rw [ha_def]; ring]
      exact hcon
    · have hjle : j ≤ b := Nat.findGreatest_le b
      have hjb' : j = b := by omega
      have h0 : b ≤ Mmod * b := Nat.le_mul_of_pos_left b (by norm_num [Mmod])
      have h1 : b < a + Mmod := by rw [ha_def, hjb']; omega
      have h2 : b ^ 2 < (a + Mmod) ^ 2 := Nat.pow_lt_pow_left h1 two_ne_zero
      have h3 : (a + Mmod) ^ 2 ≤ N₀ * (a + Mmod) ^ 2 := Nat.le_mul_of_pos_left _ hN₀0
      omega
  have hab : a ≤ b := by
    have : a ^ 2 ≤ b ^ 2 := le_trans (Nat.le_mul_of_pos_left _ hN₀0) ha
    exact (Nat.pow_le_pow_iff_left two_ne_zero).mp this
  have hb0 : 0 < b := by omega
  have hgk : 0 < g * k := Nat.mul_pos hg0 hk0
  set t : ℚ := (a : ℚ) / ((b : ℚ) * ((g * k : ℕ) : ℚ)) with ht_def
  have hδzt : δ * (z : ℚ) * t ^ 2 = (N₀ : ℚ) * (a : ℚ) ^ 2 / (b : ℚ) ^ 2 := by
    rw [hδz, ht_def]
    have : ((g * k : ℕ) : ℚ) ≠ 0 := by exact_mod_cast hgk.ne'
    have : (b : ℚ) ≠ 0 := by exact_mod_cast hb0.ne'
    field_simp
  -- `P`, `Q`, `E`
  set P : ℤ := (b : ℤ) ^ 2 + (N₀ : ℤ) * (a : ℤ) ^ 2 with hP_def
  set Q : ℤ := (b : ℤ) ^ 2 - (N₀ : ℤ) * (a : ℤ) ^ 2 with hQ_def
  have hQ0 : 0 ≤ Q := by rw [hQ_def, sub_nonneg]; exact_mod_cast ha
  have hN₀a0 : (0 : ℤ) ≤ (N₀ : ℤ) * (a : ℤ) ^ 2 := by positivity
  have hP0 : 0 < P := by rw [hP_def]; positivity
  have hQlt : Q < 3 * N₀ * Mmod * b := by
    have h1 : (b : ℤ) ^ 2 < N₀ * ((a : ℤ) + Mmod) ^ 2 := by exact_mod_cast ha'
    have h2 : (a : ℤ) ≤ b := by exact_mod_cast hab
    have h3 : (Mmod : ℤ) ≤ b := by exact_mod_cast hMb
    have h4 : (0 : ℤ) < N₀ := by exact_mod_cast hN₀0
    have h5 : (N₀ : ℤ) * (2 * a * Mmod + Mmod ^ 2) ≤ N₀ * (3 * Mmod * b) := by
      apply mul_le_mul_of_nonneg_left _ h4.le
      nlinarith only [h2, h3]
    rw [hQ_def]; nlinarith only [h1, h5]
  set E : ℤ := (μ * P) ^ 2 - μ * z * Q ^ 2 with hE_def
  have hEpos : 0 < E := by
    have hb3 : (3 * N₀ * Mmod * n : ℤ) < b := by
      have : 3 * N₀ * Mmod * n < b := by
        have e1 : 3 * N₀ * Mmod * n = Mmod * N₀ * (3 * n) := by ring
        rw [e1]; exact hbX
      exact_mod_cast this
    have hn1 : (1 : ℤ) ≤ n := by exact_mod_cast hn
    have hb0' : (0 : ℤ) < b := by exact_mod_cast hb0
    have hnQ : (n : ℤ) * Q < (b : ℤ) ^ 2 := by
      have : (n : ℤ) * Q ≤ n * (3 * N₀ * Mmod * b) :=
        mul_le_mul_of_nonneg_left hQlt.le (by positivity)
      nlinarith only [this, hb3, hb0']
    have hQb : Q < (b : ℤ) ^ 2 := by nlinarith only [hnQ, hn1, hQ0]
    have hbP : (b : ℤ) ^ 2 ≤ P := by rw [hP_def]; linarith
    have hnQ2 : (n : ℤ) * Q ^ 2 < P ^ 2 := by
      have k1 : (n : ℤ) * Q ^ 2 ≤ (b : ℤ) ^ 2 * Q := by
        have := mul_le_mul_of_nonneg_right hnQ.le hQ0
        nlinarith only [this]
      have k2 : (b : ℤ) ^ 2 * Q < (b : ℤ) ^ 2 * (b : ℤ) ^ 2 :=
        mul_lt_mul_of_pos_left hQb (by positivity)
      have k3 : (b : ℤ) ^ 2 * (b : ℤ) ^ 2 ≤ P ^ 2 := by
        rw [sq P]; exact mul_le_mul hbP hbP (by positivity) hP0.le
      linarith
    have hm1 : (1 : ℤ) ≤ ((2 ^ e * μ₀ : ℕ) : ℤ) := by exact_mod_cast hμabs
    have hEeq : E = ((2 ^ e * μ₀ : ℕ) : ℤ) * (((2 ^ e * μ₀ : ℕ) : ℤ) * P ^ 2 - n * Q ^ 2) := by
      rw [hE_def, mul_pow, hμ2, hμz]; push_cast; ring
    have k1 : P ^ 2 ≤ ((2 ^ e * μ₀ : ℕ) : ℤ) * P ^ 2 := le_mul_of_one_le_left (sq_nonneg _) hm1
    rw [hEeq]
    exact mul_pos (by linarith) (by linarith)
  -- `H`
  have hH : R3B.H μ δ (z : ℚ) t = (E : ℚ) / ((μ : ℚ) * (P : ℚ)) ^ 2 := by
    unfold R3B.H R3B.U
    simp only [Rat.cast_id]
    rw [hδzt]
    have hb' : (b : ℚ) ≠ 0 := by exact_mod_cast hb0.ne'
    have hP' : (P : ℚ) ≠ 0 := by exact_mod_cast hP0.ne'
    have hμ' : (μ : ℚ) ≠ 0 := by exact_mod_cast hμ0
    have hden : (b : ℚ) ^ 2 + N₀ * a ^ 2 ≠ 0 := by
      have : (0 : ℚ) < (b : ℚ) ^ 2 + N₀ * a ^ 2 := by positivity
      exact this.ne'
    have hPq : (P : ℚ) = (b : ℚ) ^ 2 + N₀ * a ^ 2 := by rw [hP_def]; push_cast; ring
    have hQq : (Q : ℚ) = (b : ℚ) ^ 2 - N₀ * a ^ 2 := by rw [hQ_def]; push_cast; ring
    have hEq : (E : ℚ) = ((μ : ℚ) * P) ^ 2 - μ * z * Q ^ 2 := by rw [hE_def]; push_cast; ring
    rw [hEq, hPq, hQq]
    field_simp
  -- `η`
  obtain ⟨η, c, hη0, hc0, hηc, hηsq⟩ := Nat.sq_mul_squarefree_of_pos
    (show 0 < E.toNat by omega)
  have hEη : (η : ℤ) * (c : ℤ) ^ 2 = E := by
    have : ((c ^ 2 * η : ℕ) : ℤ) = ((E.toNat : ℕ) : ℤ) := by rw [hηc]
    push_cast at this
    rw [Int.toNat_of_nonneg hEpos.le] at this
    linear_combination this
  -- congruences mod `M`
  have hbM : (b : ℤ) ≡ 1 [ZMOD Mmod] := by
    rw [hb_def]; push_cast
    exact (Int.modEq_iff_dvd.mpr ⟨(N₀ * (3 * n) : ℤ), by ring⟩).symm
  have haM : (a : ℤ) ≡ 1 [ZMOD Mmod] := by
    rw [ha_def]; push_cast
    exact (Int.modEq_iff_dvd.mpr ⟨(j : ℤ), by ring⟩).symm
  have hN₀M : (N₀ : ℤ) ≡ 1 [ZMOD Mmod] := by
    show (N₀ : ℤ) % (Mmod : ℤ) = 1 % (Mmod : ℤ)
    rw [← Int.natCast_mod, hN₀_def, hr]; rfl
  have hPM : (Mmod : ℤ) ∣ 2 - P := by
    have := (hbM.pow 2).add (hN₀M.mul (haM.pow 2))
    have := this.dvd
    simpa [hP_def] using this
  have hQM : (Mmod : ℤ) ∣ Q := by
    have := (hbM.pow 2).sub (hN₀M.mul (haM.pow 2))
    have h' : (Mmod : ℤ) ∣ (N₀ : ℤ) * (a : ℤ) ^ 2 - (b : ℤ) ^ 2 := by simpa using this.dvd
    rw [hQ_def]; exact dvd_sub_comm.mp h'
  -- the local lemma at an odd prime of `β`
  have hYβ : μ * z * Q ^ 2 = (β : ℤ) * (kβ : ℤ) ^ 2 * Q ^ 2 := by rw [hμzβ]
  have keyq : ∀ q : ℕ, q.Prime → q ≠ 2 → ∀ (s : ℕ) (X₁ : ℤ), ¬ (q : ℤ) ∣ X₁ →
      (q : ℤ) ^ (2 * s + 1) ∣ μ * z * Q ^ 2 → (μ * P) ^ 2 = (q : ℤ) ^ (2 * s) * X₁ ^ 2 →
      ¬ q ∣ η ∧ jacobiSym η q = 1 := by
    intro q hq hq2 s X₁ hX₁ hY hXX
    obtain ⟨h1, c₁, hc₁, hd⟩ := sqclass_int hq hηsq le_rfl hX₁ s c (μ * z * Q ^ 2) hY
      (by rw [hEη, hE_def, hXX])
    exact ⟨h1, jacobi_eq_one_of_sqclass hq hq2 h1 hc₁ hX₁ (by simpa using hd)⟩
  have hPq3 : ∀ q : ℕ, q ∣ 210 → q.Prime → q ≠ 2 → ¬ (q : ℤ) ∣ P := by
    intro q hq210 hq hq2 hd
    have hqM : (q : ℤ) ∣ Mmod := by exact_mod_cast hq210.trans (by norm_num [Mmod] : 210 ∣ Mmod)
    have h2 : (q : ℤ) ∣ 2 := by
      have := dvd_add (hqM.trans hPM) hd
      simpa using this
    have : q ∣ 2 := by exact_mod_cast h2
    exact hq2 ((Nat.prime_dvd_prime_iff_eq hq Nat.prime_two).mp this)
  have hβprime : ∀ q ∈ β.primeFactors, ¬ q ∣ η ∧ jacobiSym η q = 1 := by
    intro q hqβ
    obtain ⟨hq, hqβ', -⟩ := Nat.mem_primeFactors.mp hqβ
    have hqZ : Prime (q : ℤ) := Nat.prime_iff_prime_int.mp hq
    have hq2 : q ≠ 2 := by rintro rfl; omega
    have hqY : (q : ℤ) ∣ μ * z * Q ^ 2 := by
      rw [hYβ]; exact Dvd.dvd.mul_right (Dvd.dvd.mul_right (by exact_mod_cast hqβ') _) _
    have hμq : ¬ q ∣ μ₀ → ¬ (q : ℤ) ∣ μ := by
      intro h hd
      rw [hμ_def, ← mul_assoc] at hd
      rcases hqZ.dvd_or_dvd hd with h' | h'
      · exact not_dvd_sg_two_pow hq hq2 hsg e h'
      · exact h (by exact_mod_cast h')
    by_cases hq210 : q ∣ 210
    · have hq357 : q = 3 ∨ q = 5 ∨ q = 7 := by
        have h210 : q ∣ 2 * 3 * 5 * 7 := hq210
        rcases (Nat.Prime.dvd_mul hq).mp h210 with h | h7
        · rcases (Nat.Prime.dvd_mul hq).mp h with h | h5
          · rcases (Nat.Prime.dvd_mul hq).mp h with h2' | h3
            · exact absurd ((Nat.prime_dvd_prime_iff_eq hq Nat.prime_two).mp h2') hq2
            · exact Or.inl ((Nat.prime_dvd_prime_iff_eq hq Nat.prime_three).mp h3)
          · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp h5))
        · exact Or.inr (Or.inr ((Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp h7))
      have hq2M : (q : ℤ) ^ 2 ∣ Q := by
        have : q ^ 2 ∣ Mmod := by rcases hq357 with rfl | rfl | rfl <;> norm_num [Mmod]
        exact (by exact_mod_cast this : (q : ℤ) ^ 2 ∣ (Mmod : ℤ)).trans hQM
      have hq3 : (q : ℤ) ^ 3 ∣ μ * z * Q ^ 2 := by
        obtain ⟨w, hw⟩ := hq2M; rw [hw]; exact ⟨q * μ * z * w ^ 2, by ring⟩
      by_cases hqμ : q ∣ μ₀
      · have hμ₀q : μ₀ = q := by
          rcases hμ₀ with h | h | h | h <;> rw [h] at hqμ ⊢
          · exact absurd (Nat.le_of_dvd one_pos hqμ) (by have := hq.two_le; omega)
          · exact ((Nat.prime_dvd_prime_iff_eq hq Nat.prime_three).mp hqμ).symm
          · exact ((Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp hqμ).symm
          · exact ((Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp hqμ).symm
        refine keyq q hq hq2 1 (sg * 2 ^ e * P) ?_ (by simpa using hq3) ?_
        · intro hd
          rcases hqZ.dvd_or_dvd hd with h' | h'
          · exact not_dvd_sg_two_pow hq hq2 hsg e h'
          · exact hPq3 q hq210 hq hq2 h'
        · rw [hμ_def, hμ₀q]; push_cast; ring
      · refine keyq q hq hq2 0 (μ * P) ?_ (by simpa using hqY) (by ring)
        intro hd
        rcases hqZ.dvd_or_dvd hd with h' | h'
        · exact hμq hqμ h'
        · exact hPq3 q hq210 hq hq2 h'
    · have hqμ₀ : ¬ q ∣ μ₀ := fun h => hq210 (h.trans hμ₀210)
      have hqs₀ : q ∣ s₀ := by
        have : q ∣ μ₀ * s₀ := by rw [← hβc]; exact Dvd.dvd.mul_left hqβ' _
        exact ((Nat.Prime.dvd_mul hq).mp this).resolve_left hqμ₀
      have hqs' : q ∣ s' := by
        have h1 : q ∣ g * s' := by rw [← hss', hs₀]; exact Dvd.dvd.mul_left hqs₀ _
        have h2 : ¬ q ∣ g := fun h => hq210 (h.trans (Nat.gcd_dvd_right s 210))
        exact ((Nat.Prime.dvd_mul hq).mp h1).resolve_left h2
      have hqN₀ : (q : ℤ) ∣ (N₀ : ℤ) := by exact_mod_cast Dvd.dvd.mul_right hqs' r
      have hPq : ¬ (q : ℤ) ∣ P := by
        intro hd
        have hb1 : (q : ℤ) ∣ (b : ℤ) - 1 := by
          rw [hb_def]; push_cast
          exact ⟨Mmod * (N₀ / q : ℤ) * (3 * n), by
            obtain ⟨w, hw⟩ := hqN₀
            rw [hw, Int.mul_ediv_cancel_left _ (by exact_mod_cast hq.ne_zero)]; ring⟩
        have h1 : (q : ℤ) ∣ P - 1 := by
          have : P - 1 = ((b : ℤ) - 1) * ((b : ℤ) + 1) + (N₀ : ℤ) * (a : ℤ) ^ 2 := by
            rw [hP_def]; ring
          rw [this]
          exact dvd_add (Dvd.dvd.mul_right hb1 _) (Dvd.dvd.mul_right hqN₀ _)
        have : (q : ℤ) ∣ 1 := by have := dvd_sub hd h1; simpa using this
        exact hqZ.not_dvd_one this
      refine keyq q hq hq2 0 (μ * P) ?_ (by simpa using hqY) (by ring)
      intro hd
      rcases hqZ.dvd_or_dvd hd with h' | h'
      · exact hμq hqμ₀ h'
      · exact hPq h'
  -- `η ≡ 1 (mod 8)`
  have hη8 : η % 8 = 1 := by
    obtain ⟨w, hw⟩ := hPM
    set P₁ : ℤ := 1 - 88200 * w with hP₁
    have hPP₁ : P = 2 * P₁ := by rw [hP₁]; linear_combination -hw
    have hP₁odd : ¬ (2 : ℤ) ∣ P₁ := by rw [hP₁]; omega
    have hμ₀odd : ¬ (2 : ℤ) ∣ (μ₀ : ℤ) := by
      have : μ₀ % 2 = 1 := by omega
      omega
    have hsgodd : ¬ (2 : ℤ) ∣ sg := by rcases hsg with rfl | rfl <;> norm_num
    have hX₁ : ¬ (2 : ℤ) ∣ sg * μ₀ * P₁ := by
      intro hd
      rcases Int.prime_two.dvd_or_dvd hd with h | h
      · rcases Int.prime_two.dvd_or_dvd h with h | h
        · exact hsgodd h
        · exact hμ₀odd h
      · exact hP₁odd h
    obtain ⟨Q', hQ'⟩ : (16 : ℤ) ∣ Q := (by norm_num [Mmod] : (16 : ℤ) ∣ (Mmod : ℤ)).trans hQM
    have hdiv : (2 : ℤ) ^ (2 * (e + 1) + 3) ∣ μ * z * Q ^ 2 := by
      rw [hμz, hQ']; push_cast
      have he' : e = 0 ∨ e = 1 := by omega
      rcases he' with rfl | rfl
      · exact ⟨μ₀ * n * Q' ^ 2 * 8, by ring⟩
      · exact ⟨μ₀ * n * Q' ^ 2 * 4, by ring⟩
    obtain ⟨h2η, c₁, hc₁, hd8⟩ := sqclass_int Nat.prime_two hηsq (j := 3) (by norm_num) hX₁
      (e + 1) c (μ * z * Q ^ 2) (by exact_mod_cast hdiv)
      (by rw [hEη, hE_def, hμ_def, hPP₁]; push_cast; ring)
    have hc₁' : ¬ (2 : ℤ) ∣ (c₁ : ℤ) := by exact_mod_cast hc₁
    have k1 := int_odd_sq_mod8 hX₁
    have k2 := int_odd_sq_mod8 hc₁'
    have k3 : (8 : ℤ) ∣ 1 - (η : ℤ) := by
      have : (1 : ℤ) - η = (sg * μ₀ * P₁) ^ 2 - η * (c₁ : ℤ) ^ 2 + η * ((c₁ : ℤ) ^ 2 - 1)
          - ((sg * μ₀ * P₁) ^ 2 - 1) := by ring
      rw [this]
      exact dvd_sub (dvd_add (by simpa using hd8) (Dvd.dvd.mul_left k2 _)) k1
    omega
  -- `(3.7)`
  have hcop : Nat.Coprime β η := Nat.coprime_of_dvd fun q hq h1 h2 =>
    (hβprime q (Nat.mem_primeFactors.mpr ⟨hq, h1, hβ0.ne'⟩)).1 h2
  have hJη : ∀ q ∈ β.primeFactors, jacobiSym (η : ℤ) q = 1 := fun q hq => (hβprime q hq).2
  have hJβ : ∀ q ∈ η.primeFactors, jacobiSym (β : ℤ) q = 1 := by
    intro q hq
    obtain ⟨hqp, hqη, -⟩ := Nat.mem_primeFactors.mp hq
    have hqβ : ¬ q ∣ β := fun h =>
      (hβprime q (Nat.mem_primeFactors.mpr ⟨hqp, h, hβ0.ne'⟩)).1 hqη
    have hne := jacobi_ne_neg_one hqp hηsq hqη c (μ * P) ((kβ : ℤ) * Q) hc0.ne'
      (by rw [hEη, hE_def, hμzβ]; ring)
    have hgcd : (β : ℤ).gcd q = 1 := by
      rw [Int.gcd_natCast_natCast]
      exact Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hqp).mpr hqβ)
    rcases jacobiSym.eq_one_or_neg_one hgcd with h | h
    · exact h
    · exact absurd h hne
  -- conclusion
  have hkβ0 : 0 < kβ := by rw [hkβ]; positivity
  have hE0 : (E : ℚ) ≠ 0 := by exact_mod_cast hEpos.ne'
  have hμP : (μ : ℚ) * (P : ℚ) ≠ 0 :=
    mul_ne_zero (by exact_mod_cast hμ0) (by exact_mod_cast hP0.ne')
  refine ⟨μ, hμM, δ, hδD, t, β, η, ⟨hβ0, hη0, hβsq, hηsq, hcop, hβ7, hη8, hJη, hJβ⟩, ?_, ?_,
    ⟨kβ, by exact_mod_cast hkβ0.ne', by exact_mod_cast hμzβ⟩, ⟨(c : ℚ) / ((μ : ℚ) * P), ?_, ?_⟩⟩
  · rw [hδzt]
    have : (0 : ℚ) ≤ (N₀ : ℚ) * (a : ℚ) ^ 2 / (b : ℚ) ^ 2 := by positivity
    linarith
  · rw [hH]; exact div_ne_zero hE0 (pow_ne_zero 2 hμP)
  · exact div_ne_zero (by exact_mod_cast hc0.ne') hμP
  · rw [hH, div_pow, ← mul_div_assoc]
    congr 1
    exact_mod_cast hEη.symm

end R8A
end H10NumberFields

#print axioms H10NumberFields.R8A.gap_WeakApprox_proved
