import Mathproof.H10NumberFields.R4AFrobSplit
import Mathproof.H10NumberFields.R3BLemma310
import Mathproof.H10NumberFields.R2DSquareDenom
import TauCeti.NumberTheory.NumberField.LocalGlobal.DecompositionGroup
import TauCeti.NumberTheory.Chebotarev.RamifiedPrimes

/-!
# valuation lemmas for Definition 3.11 (arXiv 2612.08971)

* `inMax_algebraMap_iff`, `ord_algebraMap`: `m_w ∩ K = m_v` and `w|_K = e(w|v) · v` for `w | v`.
* `inMax_smul_iff`, `exists_place_smul`, `exists_smul_of_liesOver`: Galois conjugation of places.
* `exists_root_of_inMax`: a monic `f ∈ 𝓞 K[Y]` with `f(y) ∈ m_v` for some `y ∈ K` has a root mod `v`
  in `𝓞 K` (`y` is `v`-integral since the valuation ring is integrally closed; then approximate).
* `odd_ord_Rpol_iff`: for `R(T) = ∏_{θ ∈ Θ} (T - θ)` (formula (3.1)), `|Θ|` even and `v ∉ S₀`,
  `v(R(T))` is odd iff `v` is a contact prime of `T`; `ord_Rpol_of_pole`: deep poles give
  `v(R(T)) = |Θ| v(T)`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R4A

open NumberField IsDedekindDomain Polynomial
open scoped Pointwise

/-! ## Basic `ord` / `InMax` facts -/

section Basic

variable {k : Type} [Field k] [NumberField k]

theorem inMax_iff_val (v : HeightOneSpectrum (𝓞 k)) (x : k) :
    R2D.InMax k v x ↔ v.valuation k x < 1 := R3B.inMax_iff_val v x

theorem ord_nonneg_iff_val (v : HeightOneSpectrum (𝓞 k)) {x : k} (hx : x ≠ 0) :
    0 ≤ ord k v x ↔ v.valuation k x ≤ 1 := by
  have hne : v.valuation k x ≠ 0 := (Valuation.ne_zero_iff _).mpr hx
  unfold ord
  rw [← WithZero.exp_log hne]
  rw [WithZero.exp_log hne]
  constructor
  · intro h
    have h2 : WithZero.log (v.valuation k x) ≤ 0 := by omega
    rw [WithZero.log_le_iff_le_exp hne] at h2
    simpa using h2
  · intro h
    have h2 : WithZero.log (v.valuation k x) ≤ 0 := by
      rw [WithZero.log_le_iff_le_exp hne]; simpa using h
    omega

theorem ord_pos_iff_inMax (v : HeightOneSpectrum (𝓞 k)) {x : k} (hx : x ≠ 0) :
    0 < ord k v x ↔ R2D.InMax k v x := by
  unfold R2D.InMax; simp [hx]

theorem ord_zero (v : HeightOneSpectrum (𝓞 k)) : ord k v (0 : k) = 0 := by simp [ord]

theorem ord_prod (v : HeightOneSpectrum (𝓞 k)) (s : Finset k) (g : k → k)
    (h : ∀ x ∈ s, g x ≠ 0) : ord k v (∏ x ∈ s, g x) = ∑ x ∈ s, ord k v (g x) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [ord]
  | insert a s ha ih =>
    have h1 : g a ≠ 0 := h a (Finset.mem_insert_self a s)
    have h2 : ∀ x ∈ s, g x ≠ 0 := fun x hx => h x (Finset.mem_insert_of_mem hx)
    rw [Finset.prod_insert ha, Finset.sum_insert ha,
      R2D.ord_mul v h1 (Finset.prod_ne_zero_iff.mpr h2), ih h2]

/-- `InMax` is closed under subtraction. -/
theorem inMax_sub (v : HeightOneSpectrum (𝓞 k)) {x y : k} (hx : R2D.InMax k v x)
    (hy : R2D.InMax k v y) : R2D.InMax k v (x - y) := by
  rw [inMax_iff_val] at *
  exact lt_of_le_of_lt (Valuation.map_sub _ _ _) (max_lt hx hy)

theorem inMax_add (v : HeightOneSpectrum (𝓞 k)) {x y : k} (hx : R2D.InMax k v x)
    (hy : R2D.InMax k v y) : R2D.InMax k v (x + y) := by
  rw [inMax_iff_val] at *
  exact lt_of_le_of_lt (Valuation.map_add _ _ _) (max_lt hx hy)

/-- `InMax` times an integral element. -/
theorem inMax_mul (v : HeightOneSpectrum (𝓞 k)) {x y : k} (hx : R2D.InMax k v x)
    (hy : v.valuation k y ≤ 1) : R2D.InMax k v (x * y) := by
  rw [inMax_iff_val] at *
  rw [map_mul]
  exact lt_of_le_of_lt (by simpa using mul_le_mul' (le_refl _) hy) hx

theorem inMax_alg_iff (v : HeightOneSpectrum (𝓞 k)) (r : 𝓞 k) :
    R2D.InMax k v (algebraMap (𝓞 k) k r) ↔ r ∈ v.asIdeal := by
  rw [inMax_iff_val]
  exact HeightOneSpectrum.valuation_lt_one_iff_mem v r

theorem val_intCast_le_one (v : HeightOneSpectrum (𝓞 k)) (z : ℤ) : v.valuation k (z : k) ≤ 1 := by
  have := HeightOneSpectrum.valuation_le_one (K := k) v (z : 𝓞 k)
  simpa using this

/-! Helpers (same statements as in `R4BLemma310CRT`, reproved here so
this file does not depend on a file of the same round). -/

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

theorem isInt_of_ord (x : k) (h : ∀ v : HeightOneSpectrum (𝓞 k), x ≠ 0 → 0 ≤ ord k v x) :
    R3B.IsInt x := by
  by_cases hx : x = 0
  · exact ⟨0, by simp [hx]⟩
  obtain ⟨a, ha⟩ := HeightOneSpectrum.mem_integers_of_valuation_le_one (R := 𝓞 k) (K := k)
    (x := x) (h := fun v => (ord_nonneg_iff_val v hx).mp (h v hx))
  exact ⟨a, ha⟩

theorem span_ne_zero {a : 𝓞 k} (ha : a ≠ 0) : Ideal.span {a} ≠ (0 : Ideal (𝓞 k)) := by
  rw [Ideal.zero_eq_bot, Ne, Ideal.span_singleton_eq_bot]; exact ha

/-- The finite set of places at which a non-zero integer `a` vanishes. -/
noncomputable def supp {a : 𝓞 k} (ha : a ≠ 0) : Finset (HeightOneSpectrum (𝓞 k)) :=
  (Ideal.finite_factors (span_ne_zero ha)).toFinset

theorem mem_supp {a : 𝓞 k} (ha : a ≠ 0) (v : HeightOneSpectrum (𝓞 k)) :
    v ∈ supp ha ↔ a ∈ v.asIdeal := by
  rw [supp, Set.Finite.mem_toFinset, Set.mem_setOf_eq, Ideal.dvd_span_singleton]

end Basic

/-! ## Extensions -/

section Ext

variable {K M : Type} [Field K] [NumberField K] [Field M] [NumberField M] [Algebra K M]

theorem valuation_algebraMap_pow (v : HeightOneSpectrum (𝓞 K)) (w : HeightOneSpectrum (𝓞 M))
    [w.asIdeal.LiesOver v.asIdeal] (x : K) :
    w.valuation M (algebraMap K M x) = v.valuation K x ^ (w.asIdeal.ramificationIdx (𝓞 K)) :=
  (HeightOneSpectrum.valuation_liesOver M v w x).symm

theorem ramIdx_ne_zero (v : HeightOneSpectrum (𝓞 K)) (w : HeightOneSpectrum (𝓞 M))
    [w.asIdeal.LiesOver v.asIdeal] : w.asIdeal.ramificationIdx (𝓞 K) ≠ 0 :=
  (Ideal.ramificationIdx_pos_of_isDedekindDomain' w.asIdeal v.ne_bot).ne'

theorem inMax_algebraMap_iff (v : HeightOneSpectrum (𝓞 K)) (w : HeightOneSpectrum (𝓞 M))
    [w.asIdeal.LiesOver v.asIdeal] (x : K) :
    R2D.InMax M w (algebraMap K M x) ↔ R2D.InMax K v x := by
  rw [inMax_iff_val, inMax_iff_val, valuation_algebraMap_pow v w]
  have he := ramIdx_ne_zero v w
  constructor
  · intro h
    by_contra h'
    exact absurd h (not_lt.mpr (one_le_pow₀ (not_lt.mp h')))
  · intro h
    exact pow_lt_one₀ zero_le h he

theorem ord_algebraMap (v : HeightOneSpectrum (𝓞 K)) (w : HeightOneSpectrum (𝓞 M))
    [w.asIdeal.LiesOver v.asIdeal] (x : K) :
    ord M w (algebraMap K M x) = (w.asIdeal.ramificationIdx (𝓞 K) : ℤ) * ord K v x := by
  unfold ord
  rw [valuation_algebraMap_pow v w, WithZero.log_pow, nsmul_eq_mul]
  ring

/-- A place of `M` above `v`. -/
theorem exists_place_over (v : HeightOneSpectrum (𝓞 K)) :
    ∃ w : HeightOneSpectrum (𝓞 M), w.asIdeal.LiesOver v.asIdeal := by
  haveI : v.asIdeal.IsMaximal := v.isMaximal
  obtain ⟨P, hPm, hPl⟩ :=
    Ideal.exists_maximal_ideal_liesOver_of_isIntegral (S := 𝓞 M) v.asIdeal
  exact ⟨⟨P, hPm.isPrime, Ideal.ne_bot_of_liesOver_of_ne_bot v.ne_bot P⟩, hPl⟩

theorem liesOver_under (w : HeightOneSpectrum (𝓞 M)) :
    w.asIdeal.LiesOver (HeightOneSpectrum.under (𝓞 K) w).asIdeal := ⟨rfl⟩

theorem under_eq_of_liesOver (v : HeightOneSpectrum (𝓞 K)) (w : HeightOneSpectrum (𝓞 M))
    [h : w.asIdeal.LiesOver v.asIdeal] : HeightOneSpectrum.under (𝓞 K) w = v :=
  HeightOneSpectrum.ext h.over.symm

/-- Unramified places have `e = 1`. -/
theorem ramIdx_eq_one_of_notMem (v : HeightOneSpectrum (𝓞 K))
    (hv : v ∉ NumberField.Chebotarev.ramifiedPrimes K M) (w : HeightOneSpectrum (𝓞 M))
    [hw : w.asIdeal.LiesOver v.asIdeal] : w.asIdeal.ramificationIdx (𝓞 K) = 1 := by
  rw [NumberField.Chebotarev.mem_ramifiedPrimes_iff, not_not] at hv
  haveI : Algebra.IsUnramifiedAt (𝓞 K) w.asIdeal := hv w.asIdeal
  exact Ideal.ramificationIdx_eq_one_of_isUnramifiedAt

variable [IsGalois K M]

theorem inMax_smul_iff (τ : M ≃ₐ[K] M) {w w' : HeightOneSpectrum (𝓞 M)}
    (h : w.asIdeal = τ • w'.asIdeal) (x : M) :
    R2D.InMax M w (τ x) ↔ R2D.InMax M w' x := by
  rw [inMax_iff_val, inMax_iff_val,
    HeightOneSpectrum.valuation_apply_eq_of_asIdeal_eq_smul τ h x]

/-- The conjugate place `τ⁻¹ w`. -/
theorem exists_place_smul (τ : M ≃ₐ[K] M) (w : HeightOneSpectrum (𝓞 M)) :
    ∃ w' : HeightOneSpectrum (𝓞 M), w.asIdeal = τ • w'.asIdeal := by
  let e := MulSemiringAction.toRingEquiv (M ≃ₐ[K] M) (𝓞 M) τ
  have hmc : Ideal.map (e : 𝓞 M →+* 𝓞 M) (w.asIdeal.comap (e : 𝓞 M →+* 𝓞 M)) = w.asIdeal :=
    Ideal.map_comap_of_surjective _ e.surjective _
  refine ⟨⟨w.asIdeal.comap (e : 𝓞 M →+* 𝓞 M), Ideal.comap_isPrime _ _, ?_⟩, ?_⟩
  · intro hb
    apply w.ne_bot
    rw [← hmc, hb, Ideal.map_bot]
  · rw [Ideal.pointwise_smul_def]
    exact hmc.symm

/-- Conjugate places lie over the same place of `K`. -/
theorem liesOver_of_smul (τ : M ≃ₐ[K] M) {w w' : HeightOneSpectrum (𝓞 M)}
    (h : w.asIdeal = τ • w'.asIdeal) (v : HeightOneSpectrum (𝓞 K)) [w.asIdeal.LiesOver v.asIdeal] :
    w'.asIdeal.LiesOver v.asIdeal := by
  refine ⟨?_⟩
  ext r
  rw [Ideal.under, Ideal.mem_comap, (Ideal.mem_of_liesOver w.asIdeal v.asIdeal r)]
  rw [← inMax_alg_iff, ← inMax_alg_iff]
  have e1 : algebraMap (𝓞 M) M (algebraMap (𝓞 K) (𝓞 M) r) =
      algebraMap K M (algebraMap (𝓞 K) K r) := by
    rw [← IsScalarTower.algebraMap_apply, ← IsScalarTower.algebraMap_apply]
  rw [e1, ← inMax_smul_iff τ h, AlgEquiv.commutes]

/-- Galois acts transitively on the places above `v`. -/
theorem exists_smul_of_liesOver (v : HeightOneSpectrum (𝓞 K)) (w w' : HeightOneSpectrum (𝓞 M))
    [w.asIdeal.LiesOver v.asIdeal] [w'.asIdeal.LiesOver v.asIdeal] :
    ∃ τ : M ≃ₐ[K] M, w.asIdeal = τ • w'.asIdeal := by
  obtain ⟨τ, hτ⟩ := Ideal.exists_smul_eq_of_isGaloisGroup v.asIdeal w'.asIdeal w.asIdeal
    (M ≃ₐ[K] M)
  exact ⟨τ, hτ.symm⟩

end Ext

/-! ## Roots modulo `v` -/

section Root

variable {K : Type} [Field K] [NumberField K]

/-- If `ord_v y ≥ 0`, then `y` is congruent mod `m_v` to an element of `𝓞 K`. -/
theorem exists_approx (v : HeightOneSpectrum (𝓞 K)) {y : K} (hy : v.valuation K y ≤ 1) :
    ∃ r : 𝓞 K, R2D.InMax K v (y - algebraMap (𝓞 K) K r) := by
  classical
  by_cases hy0 : y = 0
  · exact ⟨0, Or.inl (by simp [hy0])⟩
  obtain ⟨a, b, hb, hab⟩ := IsFractionRing.div_surjective (A := 𝓞 K) y
  have hb0 : b ≠ 0 := nonZeroDivisors.ne_zero hb
  have hbK : algebraMap (𝓞 K) K b ≠ 0 := alg_ne_zero hb0
  have ha0 : a ≠ 0 := by
    rintro rfl; apply hy0; rw [← hab]; simp
  have haK : algebraMap (𝓞 K) K a ≠ 0 := alg_ne_zero ha0
  -- CRT: `t ≡ 1 (mod v)`, `t ∈ u^{ord_u b}` at the other places dividing `b`
  let T : Finset (HeightOneSpectrum (𝓞 K)) := insert v (supp hb0)
  let n : HeightOneSpectrum (𝓞 K) → ℕ := fun u =>
    if u = v then 1 else (ord K u (algebraMap (𝓞 K) K b)).toNat
  let x : T → 𝓞 K := fun u => if u.1 = v then 1 else 0
  obtain ⟨t, ht⟩ := IsDedekindDomain.exists_forall_sub_mem_ideal (s := T)
    (fun u => u.asIdeal) n (fun u _ => u.prime)
    (fun u _ u' _ h => fun e => h (HeightOneSpectrum.ext e)) x
  have htv : t - 1 ∈ v.asIdeal := by
    have := ht v (Finset.mem_insert_self _ _)
    simpa [x, n] using this
  have htv' : t ∉ v.asIdeal := by
    intro h
    exact v.isPrime.ne_top ((Ideal.eq_top_iff_one _).mpr (by
      have := v.asIdeal.sub_mem h htv
      simpa using this))
  have ht0 : t ≠ 0 := by rintro rfl; exact htv' (zero_mem _)
  have htK : algebraMap (𝓞 K) K t ≠ 0 := alg_ne_zero ht0
  -- `z = y t` is integral
  have hz : R3B.IsInt (y * algebraMap (𝓞 K) K t) := by
    apply isInt_of_ord
    intro u _
    rw [← hab, div_mul_eq_mul_div, R2D.ord_div u (mul_ne_zero haK htK) hbK,
      R2D.ord_mul u haK htK]
    have hA := R2D.ord_alg_nonneg u a
    have hT := R2D.ord_alg_nonneg u t
    by_cases huv : u = v
    · subst huv
      have hy' := (ord_nonneg_iff_val u hy0).mpr hy
      rw [← hab, R2D.ord_div u haK hbK] at hy'
      rw [R2D.ord_alg_eq_zero u htv']
      omega
    · by_cases hub : b ∈ u.asIdeal
      · have huT : u ∈ T := Finset.mem_insert_of_mem ((mem_supp hb0 u).mpr hub)
        have h1 := ht u huT
        simp only [x, n, huv, if_false, sub_zero] at h1
        have h2 := (le_ord_iff_mem u ht0 _).mpr h1
        have h3 : ((ord K u (algebraMap (𝓞 K) K b)).toNat : ℤ) = ord K u (algebraMap (𝓞 K) K b) :=
          Int.toNat_of_nonneg (R2D.ord_alg_nonneg u b)
        omega
      · rw [R2D.ord_alg_eq_zero u hub]
        omega
  obtain ⟨z, hzK⟩ := hz
  obtain ⟨t', i, hi, hti⟩ := v.isMaximal.exists_inv htv'
  refine ⟨z * t', ?_⟩
  have hdiff : y - algebraMap (𝓞 K) K (z * t') = y * algebraMap (𝓞 K) K i := by
    have : algebraMap (𝓞 K) K i = 1 - algebraMap (𝓞 K) K t' * algebraMap (𝓞 K) K t := by
      rw [← map_mul, ← map_one (algebraMap (𝓞 K) K), ← map_sub]
      congr 1
      linear_combination hti
    rw [this, map_mul, hzK]
    ring
  rw [hdiff, mul_comm]
  exact inMax_mul v ((inMax_alg_iff v i).mpr hi) hy

/-- **A root modulo `v`.** If `f ∈ 𝓞 K[Y]` is monic and `f(y) ∈ m_v` for some `y ∈ K`, then `f`
has a root modulo `v` in `𝓞 K`. -/
theorem exists_root_of_inMax (v : HeightOneSpectrum (𝓞 K)) {f : Polynomial (𝓞 K)} (hf : f.Monic)
    {y : K} (hy : R2D.InMax K v (f.eval₂ (algebraMap (𝓞 K) K) y)) :
    ∃ y' : 𝓞 K, f.eval y' ∈ v.asIdeal := by
  classical
  let A : ValuationSubring K := (v.valuation K).valuationSubring
  have hmemA : ∀ r : 𝓞 K, algebraMap (𝓞 K) K r ∈ A := fun r =>
    (Valuation.mem_valuationSubring_iff _ _).mpr (HeightOneSpectrum.valuation_le_one v r)
  let ι : 𝓞 K →+* A := (algebraMap (𝓞 K) K).codRestrict A hmemA
  have hι : (algebraMap A K).comp ι = algebraMap (𝓞 K) K := by ext r; rfl
  rw [inMax_iff_val] at hy
  -- `y ∈ A`
  have hyA : y ∈ A := by
    have hdeg : f.natDegree ≠ 0 := by
      intro h0
      have h1 : f = 1 := eq_one_of_monic_natDegree_zero hf h0
      rw [h1, eval₂_one, map_one] at hy
      exact lt_irrefl _ hy
    let z : A := ⟨f.eval₂ (algebraMap (𝓞 K) K) y, le_of_lt hy⟩
    have hfm : (f.map ι).Monic := hf.map ι
    have hdeg' : (C z).degree < (f.map ι).degree := by
      rw [hf.degree_map ι]
      refine lt_of_le_of_lt degree_C_le ?_
      rw [degree_eq_natDegree hf.ne_zero]
      exact_mod_cast Nat.pos_of_ne_zero hdeg
    have hint : IsIntegral A y := by
      refine ⟨f.map ι - C z, hfm.sub_of_left hdeg', ?_⟩
      rw [eval₂_sub, eval₂_map, hι, eval₂_C]
      simp [z]
    obtain ⟨a, ha⟩ := IsIntegrallyClosed.isIntegral_iff.mp hint
    rw [← ha]; exact a.2
  obtain ⟨r, hr⟩ := exists_approx v hyA
  refine ⟨r, ?_⟩
  rw [← inMax_alg_iff]
  -- `f(y) - f(r)` is divisible by `y - r` in `A`
  obtain ⟨g, hg⟩ := Polynomial.sub_dvd_eval_sub (⟨y, hyA⟩ : A) (ι r) (f.map ι)
  have hK : f.eval₂ (algebraMap (𝓞 K) K) y - algebraMap (𝓞 K) K (f.eval r) =
      (y - algebraMap (𝓞 K) K r) * (g : K) := by
    have := congrArg (algebraMap A K) hg
    rw [map_sub, map_mul, eval_map, eval_map, hom_eval₂, hom_eval₂, hι, map_sub] at this
    have e1 : algebraMap A K (ι r) = algebraMap (𝓞 K) K r := rfl
    rw [e1, eval₂_at_apply] at this
    exact this
  have hdiff : R2D.InMax K v (f.eval₂ (algebraMap (𝓞 K) K) y - algebraMap (𝓞 K) K (f.eval r)) := by
    rw [hK]; exact inMax_mul v hr g.2
  have := inMax_sub v ((inMax_iff_val v _).mpr hy) hdiff
  simpa using this

end Root

/-! ## The polynomial `R(T) = ∏ (T - θ)` -/

section Rpol

variable {K : Type} [Field K] [NumberField K]

/-- Formula (3.1): `R(T) = ∏_{θ ∈ Θ} (T - θ)`. -/
noncomputable def Rpol (Mk : Marks K) (T : K) : K := ∏ θ ∈ Mk.Θ, (T - θ)

theorem sub_ne_zero_of_notMem {Mk : Marks K} {T : K} (hT : T ∉ Mk.Θ) :
    ∀ θ ∈ Mk.Θ, T - θ ≠ 0 := fun θ hθ h => hT (by rw [sub_eq_zero.mp h]; exact hθ)

theorem Rpol_ne_zero {Mk : Marks K} {T : K} (hT : T ∉ Mk.Θ) : Rpol Mk T ≠ 0 :=
  Finset.prod_ne_zero_iff.mpr (sub_ne_zero_of_notMem hT)

/-- A pole of `T` deeper than every mark: `v(T - θ) = v(T)` and `v(R(T)) = |Θ| v(T)`. -/
theorem ord_Rpol_of_pole (Mk : Marks K) (v : HeightOneSpectrum (𝓞 K)) {T : K} (hT : T ∉ Mk.Θ)
    (hneg : ord K v T < 0) (hlt : ∀ θ ∈ Mk.Θ, θ ≠ 0 → ord K v T < ord K v θ) :
    (∀ θ ∈ Mk.Θ, ord K v (T - θ) = ord K v T) ∧
      ord K v (Rpol Mk T) = Mk.Θ.card * ord K v T := by
  have hT0 : T ≠ 0 := by rintro rfl; rw [ord_zero] at hneg; exact lt_irrefl _ hneg
  have h1 : ∀ θ ∈ Mk.Θ, ord K v (T - θ) = ord K v T := by
    intro θ hθ
    by_cases h0 : θ = 0
    · rw [h0, sub_zero]
    · exact R2D.ord_sub_of_lt v hT0 h0 (hlt θ hθ h0)
  refine ⟨h1, ?_⟩
  rw [Rpol, ord_prod v _ _ (sub_ne_zero_of_notMem hT), Finset.sum_congr rfl h1,
    Finset.sum_const, nsmul_eq_mul]

/-- **Parity of `v(R(T))`.** For `v ∉ S₀`, `T ∉ Θ` and `|Θ|` even, `v(R(T))` is odd exactly at the
contact primes of `T`. -/
theorem odd_ord_Rpol_iff (Mk : Marks K) (v : HeightOneSpectrum (𝓞 K)) (hv : v ∉ Mk.S₀) {T : K}
    (hT : T ∉ Mk.Θ) (hev : Even Mk.Θ.card) :
    Odd (ord K v (Rpol Mk T)) ↔ IsContactPrime Mk T v := by
  classical
  have hne := sub_ne_zero_of_notMem hT
  by_cases hneg : ord K v T < 0
  · obtain ⟨h1, h2⟩ := ord_Rpol_of_pole Mk v hT hneg (fun θ hθ _ => lt_of_lt_of_le hneg
      (Mk.integral v hv θ hθ))
    constructor
    · intro hodd
      rw [h2] at hodd
      exact absurd hodd (Int.not_odd_iff_even.mpr (by
        obtain ⟨k, hk⟩ := hev
        exact ⟨k * ord K v T, by rw [hk]; push_cast; ring⟩))
    · rintro ⟨_, θ, hθ, hpos, _⟩
      rw [h1 θ hθ] at hpos
      exact absurd hpos (not_lt.mpr hneg.le)
  · push Not at hneg
    have hTval : v.valuation K T ≤ 1 := by
      by_cases hT0 : T = 0
      · rw [hT0, map_zero]; exact zero_le
      · exact (ord_nonneg_iff_val v hT0).mp hneg
    have hnn : ∀ θ ∈ Mk.Θ, 0 ≤ ord K v (T - θ) := by
      intro θ hθ
      rw [ord_nonneg_iff_val v (hne θ hθ)]
      refine le_trans (Valuation.map_sub _ _ _) (max_le hTval ?_)
      by_cases hθ0 : θ = 0
      · rw [hθ0, map_zero]; exact zero_le
      · exact (ord_nonneg_iff_val v hθ0).mp (Mk.integral v hv θ hθ)
    have huniq : ∀ θ ∈ Mk.Θ, ∀ θ' ∈ Mk.Θ, 0 < ord K v (T - θ) → 0 < ord K v (T - θ') →
        θ = θ' := by
      intro θ hθ θ' hθ' h h'
      by_contra hne'
      have hd := Mk.distinct v hv θ' hθ' θ hθ (Ne.symm hne')
      have hθθ : θ' - θ ≠ 0 := sub_ne_zero.mpr (Ne.symm hne')
      have hm := inMax_sub v ((ord_pos_iff_inMax v (hne θ hθ)).mp h)
        ((ord_pos_iff_inMax v (hne θ' hθ')).mp h')
      rw [show (T - θ) - (T - θ') = θ' - θ by ring] at hm
      rw [← ord_pos_iff_inMax v hθθ, hd] at hm
      exact lt_irrefl _ hm
    rw [Rpol, ord_prod v _ _ hne]
    by_cases hex : ∃ θ ∈ Mk.Θ, 0 < ord K v (T - θ)
    · obtain ⟨θ₀, hθ₀, hpos⟩ := hex
      have hsum : ∑ θ ∈ Mk.Θ, ord K v (T - θ) = ord K v (T - θ₀) := by
        refine Finset.sum_eq_single θ₀ (fun θ hθ hne' => ?_) (fun h => absurd hθ₀ h)
        have h0 := hnn θ hθ
        by_contra hz
        exact hne' (huniq θ hθ θ₀ hθ₀ (lt_of_le_of_ne h0 (Ne.symm hz)) hpos)
      rw [hsum]
      constructor
      · intro hodd; exact ⟨hv, θ₀, hθ₀, hpos, hodd⟩
      · rintro ⟨_, θ, hθ, hp, hodd⟩
        rwa [huniq θ hθ θ₀ hθ₀ hp hpos] at hodd
    · push Not at hex
      have hsum : ∑ θ ∈ Mk.Θ, ord K v (T - θ) = 0 :=
        Finset.sum_eq_zero (fun θ hθ => le_antisymm (hex θ hθ) (hnn θ hθ))
      rw [hsum]
      constructor
      · intro h; exact absurd h (by decide)
      · rintro ⟨_, θ, hθ, hp, _⟩
        exact absurd hp (not_lt.mpr (hex θ hθ))

end Rpol

end R4A
end H10NumberFields
