import Mathproof.H10NumberFields.R3BLemma310

/-!
# the class-group / CRT half of Lemma 3.10 (arXiv 2612.08971, l.1912–1925)

`R3B.Gap_Lemma310_CRT` is proved outright (`gap_Lemma310_CRT_proved`).

Proof, following the paper:
* finiteness of the class group (`NumberField.RingOfIntegers.instFintypeClassGroup`): pick integral
  representatives `J_C` of every class and non-zero `c_C ∈ J_C`; put `c₀ = ∏ c_C`, `c = c₀²`,
  `S_c = {v : c₀ ∈ v}`;
* write `g = α/δ`, `g₁ = αδ`, `(g₁) = E² I` with `I` squarefree (`exists_sq_mul_squarefree` in the
  UFM of ideals), `x E = y J_C` (`ClassGroup.mk0_eq_mk0_iff`), so `g' := g₁ x² / y²` is integral with
  `(g') = J_C² I`; since `c₀² I ⊆ (g')` and `I ⊄ v²`, `v(g') ≤ 2 v(c₀) + 1` at every place;
* a common denominator `d` of the array, and the Chinese remainder theorem
  (`IsDedekindDomain.exists_forall_sub_mem_ideal`) at the places dividing `c₀ d g'`, to precision
  `v(d) + 1`, for the `eᵢ` (`i ≥ 1`), with target the successful row where `v(g)` is odd and
  `v ∉ S_c`, and `0` elsewhere; `e₀ = 1 - ∑ eᵢ`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R4B

open NumberField IsDedekindDomain
open scoped nonZeroDivisors

section Helpers

variable {k : Type} [Field k] [NumberField k]

theorem alg_ne_zero {a : 𝓞 k} (ha : a ≠ 0) : algebraMap (𝓞 k) k a ≠ 0 :=
  (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective (𝓞 k) k)).mpr ha

theorem le_ord_iff_mem (v : HeightOneSpectrum (𝓞 k)) {a : 𝓞 k} (ha : a ≠ 0) (n : ℕ) :
    (n : ℤ) ≤ ord k v (algebraMap (𝓞 k) k a) ↔ a ∈ v.asIdeal ^ n := by
  rw [← HeightOneSpectrum.intValuation_le_pow_iff_mem (v := v)]
  have hne : v.intValuation a ≠ 0 := by
    rw [← HeightOneSpectrum.valuation_of_algebraMap (K := k) (v := v), Ne, map_eq_zero]
    exact alg_ne_zero ha
  unfold ord
  rw [HeightOneSpectrum.valuation_of_algebraMap (K := k) (v := v),
    ← WithZero.log_le_iff_le_exp hne]
  constructor <;> intro h <;> omega

theorem ord_le_of_dvd (v : HeightOneSpectrum (𝓞 k)) {a b : 𝓞 k} (ha : a ≠ 0) (hb : b ≠ 0)
    (h : a ∣ b) : ord k v (algebraMap (𝓞 k) k a) ≤ ord k v (algebraMap (𝓞 k) k b) := by
  obtain ⟨c, rfl⟩ := h
  have hc : c ≠ 0 := right_ne_zero_of_mul hb
  rw [map_mul, R2D.ord_mul v (alg_ne_zero ha) (alg_ne_zero hc)]
  have := R2D.ord_alg_nonneg v c
  omega

theorem isInt_of_ord (x : k) (h : ∀ v : HeightOneSpectrum (𝓞 k), x ≠ 0 → 0 ≤ ord k v x) :
    R3B.IsInt x := by
  by_cases hx : x = 0
  · exact ⟨0, by simp [hx]⟩
  obtain ⟨a, ha⟩ := HeightOneSpectrum.mem_integers_of_valuation_le_one (R := 𝓞 k) (K := k)
    (x := x) (h := fun v => by
      have h1 := h v hx
      have hne : v.valuation k x ≠ 0 := (Valuation.ne_zero_iff _).mpr hx
      unfold ord at h1
      have h2 : WithZero.log (v.valuation k x) ≤ 0 := by omega
      rw [WithZero.log_le_iff_le_exp hne] at h2
      simpa using h2)
  exact ⟨a, ha⟩

theorem ord_Q (v : HeightOneSpectrum (𝓞 k)) {a b g : k} (ha : a ≠ 0) (hb : b ≠ 0) (hg : g ≠ 0) :
    ord k v (a ^ 2 * b ^ 2 / g) = 2 * ord k v a + 2 * ord k v b - ord k v g := by
  rw [R2D.ord_div v (mul_ne_zero (pow_ne_zero 2 ha) (pow_ne_zero 2 hb)) hg,
    R2D.ord_mul v (pow_ne_zero 2 ha) (pow_ne_zero 2 hb), R2D.ord_pow v ha, R2D.ord_pow v hb]
  push_cast; ring

theorem isInt_Q {a b g : k} (ha : a ≠ 0) (hg : g ≠ 0)
    (h : ∀ v : HeightOneSpectrum (𝓞 k), b ≠ 0 → ord k v g ≤ 2 * ord k v a + 2 * ord k v b) :
    R3B.IsInt (a ^ 2 * b ^ 2 / g) := by
  apply isInt_of_ord
  intro v hQ
  have hb : b ≠ 0 := by rintro rfl; apply hQ; simp
  rw [ord_Q v ha hb hg]
  have := h v hb
  omega

theorem span_ne_zero {a : 𝓞 k} (ha : a ≠ 0) : Ideal.span {a} ≠ (0 : Ideal (𝓞 k)) := by
  rw [Ideal.zero_eq_bot, Ne, Ideal.span_singleton_eq_bot]; exact ha

/-- The finite set of places at which a non-zero integer `a` vanishes. -/
noncomputable def supp {a : 𝓞 k} (ha : a ≠ 0) : Finset (HeightOneSpectrum (𝓞 k)) :=
  (Ideal.finite_factors (span_ne_zero ha)).toFinset

theorem mem_supp {a : 𝓞 k} (ha : a ≠ 0) (v : HeightOneSpectrum (𝓞 k)) :
    v ∈ supp ha ↔ a ∈ v.asIdeal := by
  rw [supp, Set.Finite.mem_toFinset, Set.mem_setOf_eq, Ideal.dvd_span_singleton]

end Helpers

/-- **The class-group / CRT half of Lemma 3.10 of arXiv 2612.08971 (l.1912–1925), proved.** -/
theorem gap_Lemma310_CRT_proved : R3B.Gap_Lemma310_CRT := by
  intro k _ _
  classical
  -- class representatives and the integer `c₀`
  have hrep : ∀ C : ClassGroup (𝓞 k), ∃ J : (Ideal (𝓞 k))⁰, ClassGroup.mk0 J = C :=
    fun C => ClassGroup.mk0_surjective C
  choose J hJ using hrep
  have hel : ∀ C, ∃ a : 𝓞 k, a ∈ (J C : Ideal (𝓞 k)) ∧ a ≠ 0 := fun C =>
    Submodule.exists_mem_ne_zero_of_ne_bot (by
      intro h; apply nonZeroDivisors.coe_ne_zero (J C); rw [h, Ideal.zero_eq_bot])
  choose cC hcC hcC0 using hel
  obtain ⟨c₀, hc₀def⟩ : ∃ c₀ : 𝓞 k, c₀ = ∏ C, cC C := ⟨_, rfl⟩
  have hc₀ : c₀ ≠ 0 := by
    rw [hc₀def]; exact Finset.prod_ne_zero_iff.mpr (fun C _ => hcC0 C)
  have hc₀J : ∀ C, c₀ ∈ (J C : Ideal (𝓞 k)) := fun C => by
    obtain ⟨m, hm⟩ := Finset.dvd_prod_of_mem cC (Finset.mem_univ C)
    rw [hc₀def, hm]; exact Ideal.mul_mem_right _ _ (hcC C)
  have hA0 : ∀ v : HeightOneSpectrum (𝓞 k), 0 ≤ ord k v (algebraMap (𝓞 k) k c₀) :=
    fun v => R2D.ord_alg_nonneg v c₀
  have ha2 : ∀ v : HeightOneSpectrum (𝓞 k),
      ord k v (algebraMap (𝓞 k) k (c₀ ^ 2)) = 2 * ord k v (algebraMap (𝓞 k) k c₀) := fun v => by
    rw [map_pow, R2D.ord_pow v (alg_ne_zero hc₀)]; push_cast; ring
  refine ⟨c₀ ^ 2, supp hc₀, pow_ne_zero 2 hc₀, fun v hv => ?_, ?_⟩
  · rw [ha2, R2D.ord_alg_eq_zero v (fun h => hv ((mem_supp hc₀ v).mpr h))]; simp
  intro q r _ x hcond
  obtain ⟨hg0, hcond2⟩ := hcond
  -- `g = α / δ`
  obtain ⟨⟨α, δ⟩, hαδ⟩ := IsLocalization.surj (nonZeroDivisors (𝓞 k)) (x (Fin.last _))
  simp only at hαδ
  have hδ : (δ : 𝓞 k) ≠ 0 := nonZeroDivisors.coe_ne_zero δ
  have hα : α ≠ 0 := by
    rintro rfl
    rw [map_zero] at hαδ
    exact mul_ne_zero hg0 (alg_ne_zero hδ) hαδ
  have hg₁ : α * (δ : 𝓞 k) ≠ 0 := mul_ne_zero hα hδ
  -- `(g₁) = E² I`, `I` squarefree
  obtain ⟨E, I, hEI, hIsq⟩ := exists_sq_mul_squarefree (Ideal.span {α * (δ : 𝓞 k)})
  have hE : E ≠ 0 := by
    rintro rfl
    apply span_ne_zero hg₁
    rw [← hEI]; simp
  have hEmem : E ∈ (Ideal (𝓞 k))⁰ := mem_nonZeroDivisors_of_ne_zero hE
  obtain ⟨x₁, y₁, hx₁, hy₁, hxy⟩ :=
    ClassGroup.mk0_eq_mk0_iff.mp (hJ (ClassGroup.mk0 ⟨E, hEmem⟩)).symm
  obtain ⟨JJ, hJJ⟩ : ∃ JJ : Ideal (𝓞 k), JJ = (J (ClassGroup.mk0 ⟨E, hEmem⟩) : Ideal (𝓞 k)) :=
    ⟨_, rfl⟩
  have hc₀JJ : c₀ ∈ JJ := by rw [hJJ]; exact hc₀J _
  change Ideal.span {x₁} * E = Ideal.span {y₁} * _ at hxy
  rw [← hJJ] at hxy
  have key : Ideal.span {α * (δ : 𝓞 k) * x₁ ^ 2} = Ideal.span {y₁ ^ 2} * (JJ ^ 2 * I) := by
    rw [← Ideal.span_singleton_mul_span_singleton, ← Ideal.span_singleton_pow,
      ← Ideal.span_singleton_pow, ← hEI]
    calc E ^ 2 * I * Ideal.span {x₁} ^ 2 = (Ideal.span {x₁} * E) ^ 2 * I := by ring
      _ = (Ideal.span {y₁} * JJ) ^ 2 * I := by rw [hxy]
      _ = Ideal.span {y₁} ^ 2 * (JJ ^ 2 * I) := by ring
  have hdvd : y₁ ^ 2 ∣ α * (δ : 𝓞 k) * x₁ ^ 2 := by
    have hle : Ideal.span ({α * (δ : 𝓞 k) * x₁ ^ 2} : Set (𝓞 k)) ≤
        Ideal.span ({y₁ ^ 2} : Set (𝓞 k)) := by
      rw [key]
      exact (Ideal.mul_le_left : Ideal.span ({y₁ ^ 2} : Set (𝓞 k)) * (JJ ^ 2 * I) ≤ _)
    exact Ideal.span_singleton_le_span_singleton.mp hle
  obtain ⟨g₂, hg₂⟩ := hdvd
  have hlhs : α * (δ : 𝓞 k) * x₁ ^ 2 ≠ 0 := mul_ne_zero hg₁ (pow_ne_zero 2 hx₁)
  have hg₂0 : g₂ ≠ 0 := by rintro rfl; rw [mul_zero] at hg₂; exact hlhs hg₂
  have hspan : Ideal.span {g₂} = JJ ^ 2 * I := by
    apply mul_left_cancel₀ (span_ne_zero (pow_ne_zero 2 hy₁))
    rw [Ideal.span_singleton_mul_span_singleton, ← hg₂, key]
  -- the bound `v(g') ≤ 2 v(c₀) + 1`
  have hbound : ∀ v : HeightOneSpectrum (𝓞 k),
      ord k v (algebraMap (𝓞 k) k g₂) ≤ 2 * ord k v (algebraMap (𝓞 k) k c₀) + 1 := by
    intro v
    obtain ⟨i, hiI, hiP⟩ : ∃ i ∈ I, i ∉ v.asIdeal ^ 2 := by
      by_contra hcon
      push_neg at hcon
      have hdv : v.asIdeal * v.asIdeal ∣ I := by
        rw [← sq, Ideal.dvd_iff_le]; exact hcon
      exact v.isPrime.ne_top (Ideal.isUnit_iff.mp (hIsq _ hdv))
    have hi0 : i ≠ 0 := by rintro rfl; exact hiP (Submodule.zero_mem _)
    have hi1 : ord k v (algebraMap (𝓞 k) k i) ≤ 1 := by
      by_contra hcon
      exact hiP ((le_ord_iff_mem v hi0 2).mp (by push_cast; omega))
    have hmem : c₀ ^ 2 * i ∈ Ideal.span {g₂} := by
      rw [hspan]; exact Ideal.mul_mem_mul (Ideal.pow_mem_pow hc₀JJ 2) hiI
    have hle := ord_le_of_dvd v hg₂0 (mul_ne_zero (pow_ne_zero 2 hc₀) hi0)
      (Ideal.mem_span_singleton.mp hmem)
    rw [map_mul, R2D.ord_mul v (alg_ne_zero (pow_ne_zero 2 hc₀)) (alg_ne_zero hi0), ha2] at hle
    omega
  -- the square-class representative
  have hg₂k : (algebraMap (𝓞 k) k) α * (algebraMap (𝓞 k) k) (δ : 𝓞 k) * (algebraMap (𝓞 k) k) x₁ ^ 2 = (algebraMap (𝓞 k) k) y₁ ^ 2 * (algebraMap (𝓞 k) k) g₂ := by
    have := congrArg (algebraMap (𝓞 k) k) hg₂; simpa [map_mul, map_pow] using this
  obtain ⟨s, hsdef⟩ : ∃ s : k, s = (algebraMap (𝓞 k) k) y₁ / ((algebraMap (𝓞 k) k) x₁ * (algebraMap (𝓞 k) k) (δ : 𝓞 k)) := ⟨_, rfl⟩
  have hs : s ≠ 0 := by
    rw [hsdef]
    exact div_ne_zero (alg_ne_zero hy₁) (mul_ne_zero (alg_ne_zero hx₁) (alg_ne_zero hδ))
  have hgs : x (Fin.last _) = (algebraMap (𝓞 k) k) g₂ * s ^ 2 := by
    rw [hsdef, div_pow, mul_div_assoc',
      eq_div_iff (pow_ne_zero 2 (mul_ne_zero (alg_ne_zero hx₁) (alg_ne_zero hδ)))]
    linear_combination ((algebraMap (𝓞 k) k) x₁ ^ 2 * (algebraMap (𝓞 k) k) (δ : 𝓞 k)) * hαδ + hg₂k
  have hpar : ∀ v : HeightOneSpectrum (𝓞 k),
      Odd (ord k v (x (Fin.last _))) ↔ Odd (ord k v ((algebraMap (𝓞 k) k) g₂)) := by
    intro v
    rw [hgs, R2D.ord_mul v (alg_ne_zero hg₂0) (pow_ne_zero 2 hs), R2D.ord_pow v hs]
    push_cast
    constructor
    · rintro ⟨m, hm⟩; exact ⟨m - ord k v s, by omega⟩
    · rintro ⟨m, hm⟩; exact ⟨m + ord k v s, by omega⟩
  -- a common denominator `d` of the array
  obtain ⟨⟨d, hdmem⟩, hd⟩ := IsLocalization.exist_integer_multiples (nonZeroDivisors (𝓞 k))
    (Finset.univ : Finset (Fin q × Fin r)) (fun p => R3B.ent x p.1 p.2)
  have hd0 : d ≠ 0 := nonZeroDivisors.ne_zero hdmem
  have hot : ∀ (v : HeightOneSpectrum (𝓞 k)) (i : Fin q) (j : Fin r), R3B.ent x i j ≠ 0 →
      - ord k v ((algebraMap (𝓞 k) k) d) ≤ ord k v (R3B.ent x i j) := by
    intro v i j ht
    obtain ⟨z, hz⟩ := hd (i, j) (Finset.mem_univ _)
    simp only [Algebra.smul_def] at hz
    have hdt : (algebraMap (𝓞 k) k) d * R3B.ent x i j ≠ 0 := mul_ne_zero (alg_ne_zero hd0) ht
    have h1 := R2D.ord_alg_nonneg v z
    have hz' : (algebraMap (𝓞 k) k) z = (algebraMap (𝓞 k) k) d * R3B.ent x i j := hz
    rw [hz', R2D.ord_mul v (alg_ne_zero hd0) ht] at h1
    omega
  -- the CRT data
  have hT0 : c₀ * d * g₂ ≠ 0 := mul_ne_zero (mul_ne_zero hc₀ hd0) hg₂0
  obtain ⟨T, hT⟩ : ∃ T : Finset (HeightOneSpectrum (𝓞 k)), T = supp hT0 := ⟨_, rfl⟩
  have hmemT : ∀ v, v ∈ T ↔ c₀ * d * g₂ ∈ v.asIdeal := fun v => by rw [hT, mem_supp]
  obtain ⟨N, hN⟩ : ∃ N : HeightOneSpectrum (𝓞 k) → ℕ,
      ∀ v, N v = (ord k v ((algebraMap (𝓞 k) k) d)).toNat + 1 := ⟨_, fun _ => rfl⟩
  have hNge : ∀ v, ord k v ((algebraMap (𝓞 k) k) d) + 1 = (N v : ℤ) := fun v => by
    rw [hN]; push_cast; rw [Int.toNat_of_nonneg (R2D.ord_alg_nonneg v d)]
  have hrow : ∀ v : HeightOneSpectrum (𝓞 k),
      c₀ ∉ v.asIdeal ∧ Odd (ord k v (x (Fin.last _))) →
        ∃ i : Fin q, ∀ j : Fin r, R2D.InMax k v (R3B.ent x i j) := fun v h =>
    hcond2 v (by rw [Finset.mem_coe, mem_supp]; exact h.1) h.2
  choose istar hstar using hrow
  obtain ⟨tgt, htgt⟩ : ∃ tgt : HeightOneSpectrum (𝓞 k) → Fin q → 𝓞 k, ∀ v i, tgt v i =
      if h : c₀ ∉ v.asIdeal ∧ Odd (ord k v (x (Fin.last _))) then
        (if i = istar v h then 1 else 0) else 0 := ⟨_, fun _ _ => rfl⟩
  have hcrt : ∀ i : Fin q, ∃ e : 𝓞 k, ∀ v (hv : v ∈ T), e - tgt v i ∈ v.asIdeal ^ N v :=
    fun i => by
      obtain ⟨e, he⟩ := IsDedekindDomain.exists_forall_sub_mem_ideal (s := T)
        (fun v => v.asIdeal) N (fun v _ => v.prime)
        (fun v _ w _ hvw h => hvw (HeightOneSpectrum.ext h)) (fun v => tgt v.1 i)
      exact ⟨e, fun v hv => he v hv⟩
  choose eA heA using hcrt
  obtain ⟨e0A, he0A⟩ : ∃ e0A : 𝓞 k, e0A = 1 - ∑ i, eA i := ⟨_, rfl⟩
  -- the local estimates
  have hnotT : ∀ v, v ∉ T → ord k v ((algebraMap (𝓞 k) k) d) = 0 := fun v hv =>
    R2D.ord_alg_eq_zero v (fun hdP => hv ((hmemT v).mpr
      (Ideal.mul_mem_right _ _ (Ideal.mul_mem_left _ _ hdP))))
  have htgt0 : ∀ v i, tgt v i = 0 → eA i ≠ 0 →
      ord k v ((algebraMap (𝓞 k) k) d) ≤ ord k v ((algebraMap (𝓞 k) k) (eA i)) ∧ (v ∈ T → ord k v ((algebraMap (𝓞 k) k) d) + 1 ≤ ord k v ((algebraMap (𝓞 k) k) (eA i))) := by
    intro v i h0 he
    by_cases hvT : v ∈ T
    · have hm := heA i v hvT
      rw [h0, sub_zero] at hm
      have h1 := (le_ord_iff_mem v he (N v)).mpr hm
      have h2 := hNge v
      exact ⟨by omega, fun _ => by omega⟩
    · have h1 := hnotT v hvT
      have h2 := R2D.ord_alg_nonneg v (eA i)
      exact ⟨by omega, fun h => absurd h hvT⟩
  have he0mem : ∀ v, v ∈ T → ∀ h : c₀ ∉ v.asIdeal ∧ Odd (ord k v (x (Fin.last _))),
      e0A ∈ v.asIdeal ^ N v := by
    intro v hvT h
    have hs1 : ∑ i, tgt v i = 1 := by
      simp only [htgt, dif_pos h]
      simp
    have he : e0A = -∑ i, (eA i - tgt v i) := by
      rw [he0A, Finset.sum_sub_distrib, hs1]; ring
    rw [he]
    exact neg_mem (Ideal.sum_mem _ (fun i _ => heA i v hvT))
  have hodd1 : ∀ v : HeightOneSpectrum (𝓞 k), c₀ ∉ v.asIdeal →
      ord k v ((algebraMap (𝓞 k) k) g₂) = 0 ∨ (ord k v ((algebraMap (𝓞 k) k) g₂) = 1 ∧ v ∈ T ∧ Odd (ord k v (x (Fin.last _)))) := by
    intro v hcP
    have hoc := R2D.ord_alg_eq_zero v hcP
    have hb := hbound v
    have hg0' := R2D.ord_alg_nonneg v g₂
    by_cases h0 : ord k v ((algebraMap (𝓞 k) k) g₂) = 0
    · exact Or.inl h0
    · have h1 : ord k v ((algebraMap (𝓞 k) k) g₂) = 1 := by
        change ord k v (algebraMap (𝓞 k) k g₂) ≤ _ at hb; omega
      refine Or.inr ⟨h1, (hmemT v).mpr (Ideal.mul_mem_left _ _
        (R2D.mem_of_ord_pos v (by omega))), (hpar v).mpr (by rw [h1]; exact odd_one)⟩
  -- the coefficients
  obtain ⟨e, hedef⟩ : ∃ e : Fin (q + 1) → k, e = Fin.cons ((algebraMap (𝓞 k) k) e0A) (fun i => (algebraMap (𝓞 k) k) (eA i)) :=
    ⟨_, rfl⟩
  have he0 : e 0 = (algebraMap (𝓞 k) k) e0A := by rw [hedef]; rfl
  have hes : ∀ i : Fin q, e i.succ = (algebraMap (𝓞 k) k) (eA i) := fun i => by rw [hedef]; rfl
  refine ⟨(algebraMap (𝓞 k) k) g₂, s, e, hs, alg_ne_zero hg₂0, hgs, ?_, ⟨g₂, rfl⟩, ?_, ?_⟩
  · rw [Fin.sum_univ_succ, he0]
    simp only [hes]
    rw [he0A, map_sub, map_one, map_sum]; ring
  · -- `c² e₀² / g'`
    rw [he0]
    refine isInt_Q (alg_ne_zero (pow_ne_zero 2 hc₀)) (alg_ne_zero hg₂0) (fun v hb => ?_)
    have hb' : e0A ≠ 0 := by rintro rfl; exact hb (map_zero _)
    rw [ha2]
    have hob := hbound v
    have hog0 := R2D.ord_alg_nonneg v g₂
    have hoe := R2D.ord_alg_nonneg v e0A
    have hoc := hA0 v
    by_cases hcP : c₀ ∈ v.asIdeal
    · have := R2D.one_le_ord_alg v hc₀ hcP; omega
    · have hoc0 := R2D.ord_alg_eq_zero v hcP
      rcases hodd1 v hcP with h0 | ⟨h1, hvT, hodd⟩
      · omega
      · have hm := he0mem v hvT ⟨hcP, hodd⟩
        have h2 := (le_ord_iff_mem v hb' (N v)).mpr hm
        have h3 := hNge v
        have h4 := R2D.ord_alg_nonneg v d
        omega
  · -- `c² (eᵢ tᵢⱼ)² / g'`
    intro i j
    rw [hes]
    refine isInt_Q (alg_ne_zero (pow_ne_zero 2 hc₀)) (alg_ne_zero hg₂0) (fun v hb => ?_)
    have he : eA i ≠ 0 := by intro h0; apply hb; rw [h0]; simp
    have ht : R3B.ent x i j ≠ 0 := by rintro h; apply hb; rw [h, mul_zero]
    rw [ha2, R2D.ord_mul v (alg_ne_zero he) ht]
    have hob := hbound v
    have hog0 := R2D.ord_alg_nonneg v g₂
    have hoe := R2D.ord_alg_nonneg v (eA i)
    have hoc := hA0 v
    have hot' := hot v i j ht
    have hod := R2D.ord_alg_nonneg v d
    by_cases hcP : c₀ ∈ v.asIdeal
    · have h1 := R2D.one_le_ord_alg v hc₀ hcP
      have hvT : v ∈ T := (hmemT v).mpr (Ideal.mul_mem_right _ _ (Ideal.mul_mem_right _ _ hcP))
      have h0 : tgt v i = 0 := by
        rw [htgt, dif_neg (fun h => h.1 hcP)]
      have h2 := (htgt0 v i h0 he).2 hvT
      omega
    · have hoc0 := R2D.ord_alg_eq_zero v hcP
      rcases hodd1 v hcP with hg0' | ⟨h1, hvT, hodd⟩
      · have h0 : tgt v i = 0 := by
          rw [htgt, dif_neg]
          rintro ⟨_, hodd⟩
          rw [hpar v, hg0'] at hodd
          exact absurd hodd (by decide)
        have h2 := (htgt0 v i h0 he).1
        omega
      · by_cases hi : i = istar v ⟨hcP, hodd⟩
        · have hin := hstar v ⟨hcP, hodd⟩ j
          rw [← hi] at hin
          rcases hin with hz | hpos
          · exact absurd hz ht
          · omega
        · have h0 : tgt v i = 0 := by rw [htgt, dif_pos ⟨hcP, hodd⟩, if_neg hi]
          have h2 := (htgt0 v i h0 he).2 hvT
          omega

end R4B
end H10NumberFields

#print axioms H10NumberFields.R4B.gap_Lemma310_CRT_proved
