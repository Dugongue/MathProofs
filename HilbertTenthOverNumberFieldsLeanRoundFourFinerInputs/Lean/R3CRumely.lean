import Mathproof.H10NumberFields.R2DProp313
import Mathproof.H10NumberFields.L4Section4
import PaperLib.Shlapentokh.HasseMinkowski
import TauCeti.NumberTheory.DedekindDomain.FiniteApproximation
import TauCeti.NumberTheory.LocalField.Squares
import TauCeti.NumberTheory.LocalField.NatCastValuation
import TauCeti.RingTheory.DedekindDomain.AdicValuation.Basic
import TauCeti.RingTheory.DedekindDomain.AdicValuation.ValuativeRel

/-!
# `R2D.Gap_Rumely` discharged

`R2D.Gap_Rumely` (Rumely 1980, §3): for every number field `k` and finite place `v`, the
valuation ring `{x : v(x) ≥ 0}` is Diophantine over `k`.

Proof (a Poonen/Shlapentokh-style quaternion argument instead of Rumely's original one):

1. **Two places at once** (`pair_diophPred`). For distinct finite places `v, v'` take `π ∈ 𝓞 k`
   that is a uniformizer at both, and `k₀ > v(2), v'(2)`. Then
   `c(x) = π^(2k₀-1) + (π x)^(2k₀)` is nonzero, and it is a nonsquare in `k_v` exactly when
   `v(x) ≥ 0` (odd valuation if `x` is integral; a deep unit times a square otherwise). The same
   holds at `v'`. The Pfister criterion `PaperLib.Shlapentokh.exists_pfister_repr_iff_not_isSquare`
   (rank-3 and rank-4 Hasse–Minkowski over any number field, from TauCeti's Hasse norm theorem)
   gives `a, b` with: `c ≠ 0` is represented by `a y₁² + b y₂² - a b y₃²` iff `c` is a nonsquare
   at both `v` and `v'`. So `O_v ∩ O_{v'}` is Diophantine.
2. **One place** (`gap_rumely_proved`). Take two more places `v₁ ≠ v₂`, both different from
   `v`. Then `v(x) ≥ 0` iff there are `u, u'` with `u u' = 1`, `u, u' ∈ O_v ∩ O_{v₂}` and
   `u x ∈ O_v ∩ O_{v₁}`. The implication from right to left is valuation arithmetic. For the
   converse, CRT gives `u ∈ 𝓞 k` that is a unit at `v` and `v₂` and deep in `v₁`.

The two lemmas `exists_simultaneous_uniformizer` and `local_square_integrator` are copied verbatim
(names unchanged, made non-private) from formal-papers
`PaperLib/NumberTheory/Diophantine/Shlapentokh/ValuationDescent.lean` (local copy
formal-papers Shlapentokh/ValuationDescent.lean); credit to its
authors. Everything else here is new.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R3C

open NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum Manin72Full.Dioph MvPolynomial

/-! ### Copied from PaperLib (ValuationDescent.lean, §3) -/

lemma exists_simultaneous_uniformizer {K : Type*} [Field K] [NumberField K]
    {v v' : HeightOneSpectrum (𝓞 K)} (hvv' : v ≠ v') :
    ∃ π : 𝓞 K,
      v.valuation K (algebraMap (𝓞 K) K π) = WithZero.exp (-1 : ℤ) ∧
      v'.valuation K (algebraMap (𝓞 K) K π) = WithZero.exp (-1 : ℤ) := by
  let I : Ideal (𝓞 K) := v.asIdeal ^ 2 * v'.asIdeal ^ 2
  have hI : I ≠ ⊥ := by
    have h1 : v.asIdeal ^ 2 ≠ ⊥ := pow_ne_zero 2 v.ne_bot
    have h2 : v'.asIdeal ^ 2 ≠ ⊥ := pow_ne_zero 2 v'.ne_bot
    exact mul_ne_zero h1 h2
  classical
  let _ := IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain (𝓞 K) v.ne_bot
    (Localization.AtPrime v.asIdeal)
  let _ := IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain (𝓞 K) v'.ne_bot
    (Localization.AtPrime v'.asIdeal)
  obtain ⟨ϖ, hϖ⟩ :=
    IsDiscreteValuationRing.exists_irreducible (Localization.AtPrime v.asIdeal)
  obtain ⟨ϖ', hϖ'⟩ :=
    IsDiscreteValuationRing.exists_irreducible (Localization.AtPrime v'.asIdeal)
  let x : (w : HeightOneSpectrum (𝓞 K)) → Localization.AtPrime w.asIdeal := fun w =>
    if hwv : w = v then hwv ▸ ϖ
    else if hwv' : w = v' then hwv' ▸ ϖ'
    else 0
  obtain ⟨π, hπ⟩ := TauCeti.DedekindDomain.exists_forall_sub_mem_map_localizationAtPrime hI x
  have hval_at : ∀ (w : HeightOneSpectrum (𝓞 K))
      (ϖw : Localization.AtPrime w.asIdeal),
      Irreducible ϖw →
      algebraMap (𝓞 K) (Localization.AtPrime w.asIdeal) π - ϖw ∈
        I.map (algebraMap (𝓞 K) (Localization.AtPrime w.asIdeal)) →
      I ≤ w.asIdeal ^ 2 →
      w.valuation K (algebraMap (𝓞 K) K π) = WithZero.exp (-1 : ℤ) := by
    intro w ϖw hϖw hsub hIle
    let _ := IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain (𝓞 K) w.ne_bot
      (Localization.AtPrime w.asIdeal)
    let loc := Localization.AtPrime w.asIdeal
    have hmax : w.asIdeal.map (algebraMap (𝓞 K) loc) = IsLocalRing.maximalIdeal loc :=
      IsLocalization.AtPrime.map_eq_maximalIdeal w.asIdeal loc
    have hsub_sq : algebraMap (𝓞 K) loc π - ϖw ∈ IsLocalRing.maximalIdeal loc ^ 2 := by
      have h1 := Ideal.map_mono (f := algebraMap (𝓞 K) loc) hIle hsub
      rwa [Ideal.map_pow, hmax] at h1
    have hϖw_mem : ϖw ∈ IsLocalRing.maximalIdeal loc := by
      rw [hϖw.maximalIdeal_eq]; exact Ideal.subset_span (Set.mem_singleton _)
    have hϖw_not_sq : ϖw ∉ IsLocalRing.maximalIdeal loc ^ 2 := by
      rw [hϖw.maximalIdeal_eq, Ideal.span_singleton_pow, Ideal.mem_span_singleton]
      rintro ⟨u, hu⟩
      have h1 : ϖw * (1 - ϖw * u) = 0 := by
        rw [mul_sub, mul_one, ← mul_assoc, ← sq, ← hu, sub_self]
      have h2 : 1 - ϖw * u = 0 := (mul_eq_zero.mp h1).resolve_left hϖw.ne_zero
      exact hϖw.not_isUnit (IsUnit.of_mul_eq_one u (by linear_combination -h2))
    have hπ_mem_loc : algebraMap (𝓞 K) loc π ∈ IsLocalRing.maximalIdeal loc := by
      have := Ideal.add_mem _ (Ideal.pow_le_self two_ne_zero hsub_sq) hϖw_mem
      simpa using this
    have hπ_not_sq_loc : algebraMap (𝓞 K) loc π ∉ IsLocalRing.maximalIdeal loc ^ 2 := by
      intro hmem
      have := Ideal.sub_mem _ hmem hsub_sq
      exact hϖw_not_sq (by simpa using this)
    have hπ_mem : π ∈ w.asIdeal := by
      by_contra hnot
      have hu : IsUnit (algebraMap (𝓞 K) loc π) :=
        IsLocalization.map_units loc (⟨π, hnot⟩ : w.asIdeal.primeCompl)
      exact IsLocalRing.notMem_maximalIdeal.mpr hu hπ_mem_loc
    have hπ_not_sq : π ∉ w.asIdeal ^ 2 := by
      intro hmem
      apply hπ_not_sq_loc
      rw [← hmax, ← Ideal.map_pow]
      exact Ideal.mem_map_of_mem _ hmem
    rw [w.valuation_of_algebraMap]
    exact w.intValuation_eq_exp_neg_one_of_mem_of_notMem_sq hπ_mem hπ_not_sq
  refine ⟨π, ?_, ?_⟩
  · exact hval_at v ϖ hϖ (by simpa [x] using hπ v) Ideal.mul_le_left
  · exact hval_at v' ϖ' hϖ' (by simpa [x, hvv'.symm] using hπ v') Ideal.mul_le_right

lemma local_square_integrator {K : Type*} [Field K] [NumberField K]
    (v : HeightOneSpectrum (𝓞 K)) {π : 𝓞 K}
    (hπ : v.valuation K (algebraMap (𝓞 K) K π) = WithZero.exp (-1 : ℤ))
    {k : ℕ}
    (hk :
      let _ : Finite (𝓞 K ⧸ v.asIdeal) := Ring.HasFiniteQuotients.finiteQuotient v.ne_bot
      TauCeti.natCastValuation (v.adicCompletion K) 2 two_ne_zero + 1 ≤ k)
    (x : K) :
    let c : K := (algebraMap (𝓞 K) K π) ^ (2 * k - 1) + (algebraMap (𝓞 K) K π * x) ^ (2 * k)
    c ≠ 0 ∧ (¬ IsSquare (algebraMap K (v.adicCompletion K) c) ↔ v.valuation K x ≤ 1) := by
  let _ : Finite (𝓞 K ⧸ v.asIdeal) := Ring.HasFiniteQuotients.finiteQuotient v.ne_bot
  dsimp only at hk
  set πK : K := algebraMap (𝓞 K) K π
  set c : K := πK ^ (2 * k - 1) + (πK * x) ^ (2 * k)
  have hk_pos : 1 ≤ k := Nat.le_trans (Nat.le_add_left 1 _) hk
  have hπ_val : v.valuation K πK = WithZero.exp (-1 : ℤ) := hπ
  have h1_val : v.valuation K (πK ^ (2 * k - 1)) = WithZero.exp (-(2 * k - 1 : ℤ)) := by
    rw [map_pow, hπ_val, ← WithZero.exp_nsmul, nsmul_eq_mul]
    congr 1; omega
  by_cases hx : v.valuation K x ≤ 1
  · have h2_val : v.valuation K ((πK * x) ^ (2 * k)) < v.valuation K (πK ^ (2 * k - 1)) := by
      rw [map_pow, map_mul, hπ_val, h1_val]
      calc (WithZero.exp (-1 : ℤ) * v.valuation K x) ^ (2 * k)
          ≤ (WithZero.exp (-1 : ℤ) * 1) ^ (2 * k) := by gcongr
        _ = WithZero.exp (-(2 * k : ℤ)) := by
            rw [mul_one, ← WithZero.exp_nsmul, nsmul_eq_mul]; congr 1; omega
        _ < WithZero.exp (-(2 * k - 1 : ℤ)) := by
            rw [WithZero.exp_lt_exp]; omega
    have hc_val : v.valuation K c = WithZero.exp (-(2 * k - 1 : ℤ)) := by
      rw [show c = πK ^ (2 * k - 1) + (πK * x) ^ (2 * k) from rfl,
        Valuation.map_add_eq_of_lt_left _ h2_val, h1_val]
    have hc_ne : c ≠ 0 := by
      intro h0
      rw [h0, map_zero] at hc_val
      exact WithZero.exp_ne_zero hc_val.symm
    have hodd : ¬ Even (-(2 * k - 1 : ℤ)) := by
      rw [even_neg, Int.not_even_iff_odd]
      refine ⟨(k : ℤ) - 1, ?_⟩
      omega
    have hnsq : ¬ IsSquare (algebraMap K (v.adicCompletion K) c) :=
      v.not_isSquare_adicCompletion_of_valuation_eq_exp_of_not_even c _ hodd hc_val
    exact ⟨hc_ne, by simp [hnsq, hx]⟩
  · push Not at hx
    have hx_ne : v.valuation K x ≠ 0 := ne_of_gt (lt_trans zero_lt_one hx)
    obtain ⟨m, hm⟩ := WithZero.ne_zero_iff_exists.mp hx_ne
    have hm_exp : (m : WithZero (Multiplicative ℤ)) = WithZero.exp (Multiplicative.toAdd m) := rfl
    have hm_pos : (1 : ℤ) ≤ Multiplicative.toAdd m := by
      have h1 : (WithZero.exp (0 : ℤ) : WithZero (Multiplicative ℤ)) <
          WithZero.exp (Multiplicative.toAdd m) := by
        rw [WithZero.exp_zero, ← hm_exp, hm]
        exact hx
      have h2 : (0 : ℤ) < Multiplicative.toAdd m := WithZero.exp_lt_exp.mp h1
      omega
    have hπx_ge : (1 : WithZero (Multiplicative ℤ)) ≤ v.valuation K (πK * x) := by
      rw [map_mul, hπ_val, ← hm, hm_exp, ← WithZero.exp_zero, ← WithZero.exp_add,
        WithZero.exp_le_exp]
      omega
    have h2_ge : (1 : WithZero (Multiplicative ℤ)) ≤ v.valuation K ((πK * x) ^ (2 * k)) := by
      rw [map_pow]; exact one_le_pow₀ hπx_ge
    have h1_lt : v.valuation K (πK ^ (2 * k - 1)) < 1 := by
      rw [h1_val, ← WithZero.exp_zero, WithZero.exp_lt_exp]; omega
    have h1_lt_2 : v.valuation K (πK ^ (2 * k - 1)) < v.valuation K ((πK * x) ^ (2 * k)) :=
      lt_of_lt_of_le h1_lt h2_ge
    have hc_val : v.valuation K c = v.valuation K ((πK * x) ^ (2 * k)) := by
      rw [show c = πK ^ (2 * k - 1) + (πK * x) ^ (2 * k) from rfl,
        Valuation.map_add_eq_of_lt_right _ h1_lt_2]
    have hπx_ne : πK * x ≠ 0 := by
      intro h0
      rw [h0, map_zero] at hπx_ge
      exact not_lt_of_ge hπx_ge zero_lt_one
    have hc_ne : c ≠ 0 := by
      intro h0
      rw [h0, map_zero] at hc_val
      have : (1 : WithZero (Multiplicative ℤ)) ≤ 0 := hc_val ▸ h2_ge
      exact not_lt_of_ge this zero_lt_one
    have hsq : IsSquare (algebraMap K (v.adicCompletion K) c) := by
      set uK : K := c / (πK * x) ^ (2 * k)
      have huK_ne : uK ≠ 0 := div_ne_zero hc_ne (pow_ne_zero _ hπx_ne)
      have h2_pos : 0 < v.valuation K ((πK * x) ^ (2 * k)) := lt_of_lt_of_le zero_lt_one h2_ge
      have huK_val : v.valuation K uK = 1 := by
        simp only [uK, map_div₀, hc_val]
        exact div_self (ne_of_gt h2_pos)
      have huK_sub : uK - 1 = πK ^ (2 * k - 1) / (πK * x) ^ (2 * k) := by
        simp only [uK, c]
        field_simp [pow_ne_zero (2 * k) hπx_ne]
        ring
      set d2 : ℕ := TauCeti.natCastValuation (v.adicCompletion K) 2 two_ne_zero
      have huK_sub_val : v.valuation K (uK - 1) ≤ WithZero.exp (-(2 * d2 + 1 : ℤ)) := by
        rw [huK_sub, map_div₀, h1_val]
        have hdiv : WithZero.exp (-(2 * k - 1 : ℤ)) / v.valuation K ((πK * x) ^ (2 * k)) ≤
            WithZero.exp (-(2 * k - 1 : ℤ)) := by
          rw [div_le_iff₀ h2_pos]
          exact le_mul_of_one_le_right' h2_ge
        refine hdiv.trans ?_
        rw [WithZero.exp_le_exp]
        omega
      let u : (v.adicCompletion K)ˣ :=
        Units.mk0 (algebraMap K (v.adicCompletion K) uK)
          ((map_ne_zero (algebraMap K (v.adicCompletion K))).mpr huK_ne)
      have hu_mem : u ∈ TauCeti.unitFiltration (v.adicCompletion K) (2 * d2 + 1) := by
        rw [v.mem_unitFiltration_adicCompletion_iff]
        refine ⟨?_, ?_⟩
        · change Valued.v (algebraMap K (v.adicCompletion K) uK) = 1
          rw [v.algebraMap_adicCompletion (K := K), Function.comp_apply,
            v.valuedAdicCompletion_eq_valuation', Algebra.algebraMap_self_apply]
          exact huK_val
        · have hsub_eq : (u : v.adicCompletion K) - 1 =
              algebraMap K (v.adicCompletion K) (uK - 1) := by
            simp [u, map_sub, map_one]
          rw [hsub_eq, v.algebraMap_adicCompletion (K := K), Function.comp_apply,
            v.valuedAdicCompletion_eq_valuation', Algebra.algebraMap_self_apply]
          exact huK_sub_val
      have hu_sq_unit : u ∈ (powMonoidHom 2 :
          (v.adicCompletion K)ˣ →* (v.adicCompletion K)ˣ).range :=
        TauCeti.unitFiltration_le_range_powMonoidHom_two
          (K := v.adicCompletion K) two_ne_zero hu_mem
      obtain ⟨w, hw⟩ := hu_sq_unit
      refine ⟨algebraMap K (v.adicCompletion K) ((πK * x) ^ k) * (w : v.adicCompletion K), ?_⟩
      have hw' : (w : v.adicCompletion K) * (w : v.adicCompletion K) =
          algebraMap K (v.adicCompletion K) uK := by
        have := congrArg Units.val hw
        simpa [powMonoidHom_apply, sq, u] using this
      have hc_eq : c = (πK * x) ^ (2 * k) * uK := by
        simp only [uK]; exact (mul_div_cancel₀ c (pow_ne_zero (2 * k) hπx_ne)).symm
      rw [hc_eq, map_mul, ← hw']
      have hpow : (πK * x) ^ (2 * k) = (πK * x) ^ k * (πK * x) ^ k := by
        rw [← pow_add, two_mul]
      rw [hpow, map_mul]
      ring
    exact ⟨hc_ne, by simp [hsq, not_le_of_gt hx]⟩

/-! ### Step 1: `O_v ∩ O_{v'}` is Diophantine -/

section Pair

variable {K : Type} [Field K] [NumberField K]

/-- The 2-adic depth used by the integrator. -/
noncomputable def depth2 (v : HeightOneSpectrum (𝓞 K)) : ℕ :=
  let _ : Finite (𝓞 K ⧸ v.asIdeal) := Ring.HasFiniteQuotients.finiteQuotient v.ne_bot
  TauCeti.natCastValuation (v.adicCompletion K) 2 two_ne_zero

theorem pair_diophPred {v v' : HeightOneSpectrum (𝓞 K)} (hvv' : v ≠ v') :
    DiophPred (fun x : Unit → K => v.valuation K (x ()) ≤ 1 ∧ v'.valuation K (x ()) ≤ 1) := by
  obtain ⟨π, hπ, hπ'⟩ := exists_simultaneous_uniformizer hvv'
  obtain ⟨a, b, -, -, hab⟩ := PaperLib.Shlapentokh.exists_pfister_repr_iff_not_isSquare hvv'
  set k : ℕ := max (depth2 v) (depth2 v') + 1
  have hk : depth2 v + 1 ≤ k := by simp only [k]; omega
  have hk' : depth2 v' + 1 ≤ k := by simp only [k]; omega
  set πK : K := algebraMap (𝓞 K) K π
  let p : MvPolynomial (Unit ⊕ Fin 3) K :=
    C (a : K) * X (Sum.inr 0) ^ 2 + C (b : K) * X (Sum.inr 1) ^ 2
      - C ((a : K) * (b : K)) * X (Sum.inr 2) ^ 2
      - (C (πK ^ (2 * k - 1)) + (C πK * X (Sum.inl ())) ^ (2 * k))
  refine ⟨Unit, Fin 3, inferInstance, inferInstance, fun _ => p, fun x => ?_⟩
  have L := local_square_integrator v hπ (k := k) hk (x ())
  have L' := local_square_integrator v' hπ' (k := k) hk' (x ())
  dsimp only at L L'
  beta_reduce
  rw [← L.2, ← L'.2, ← hab L.1]
  simp only [p, map_sub, map_add, map_mul, map_pow, eval_C, eval_X, Sum.elim_inl, Sum.elim_inr,
    sub_eq_zero, forall_const]
  constructor
  · rintro ⟨y₁, y₂, y₃, h⟩
    exact ⟨![y₁, y₂, y₃], by simpa using h⟩
  · rintro ⟨w, h⟩
    exact ⟨w 0, w 1, w 2, h⟩

end Pair

/-! ### Step 2: auxiliary places and the CRT unit -/

section Aux

variable {K : Type} [Field K] [NumberField K]

theorem natCast_not_isUnit {p : ℕ} (hp : p.Prime) : ¬ IsUnit (p : 𝓞 K) := by
  intro hu
  have h1 := hu.map (Algebra.norm ℤ : 𝓞 K →* ℤ)
  have h2 : (p : 𝓞 K) = algebraMap ℤ (𝓞 K) (p : ℤ) := by simp
  rw [h2, Algebra.norm_algebraMap] at h1
  have hd : Module.finrank ℤ (𝓞 K) ≠ 0 := by
    rw [RingOfIntegers.rank]; exact Module.finrank_pos.ne'
  rw [isUnit_pow_iff hd, Int.isUnit_iff] at h1
  rcases h1 with h | h
  · exact hp.one_lt.ne' (by exact_mod_cast h)
  · have : (0 : ℤ) ≤ p := Int.natCast_nonneg p
    omega

theorem exists_place_dvd {p : ℕ} (hp : p.Prime) :
    ∃ w : HeightOneSpectrum (𝓞 K), (p : 𝓞 K) ∈ w.asIdeal := by
  have hne : Ideal.span {(p : 𝓞 K)} ≠ ⊤ := by
    rw [Ne, Ideal.span_singleton_eq_top]; exact natCast_not_isUnit hp
  obtain ⟨M, hM, hle⟩ := Ideal.exists_le_maximal _ hne
  have hpM : (p : 𝓞 K) ∈ M := hle (Ideal.subset_span rfl)
  have hp0 : (p : 𝓞 K) ≠ 0 := by exact_mod_cast hp.ne_zero
  refine ⟨⟨M, hM.isPrime, fun h => hp0 (by rw [h] at hpM; exact hpM)⟩, hpM⟩

theorem not_two_primes {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (w : HeightOneSpectrum (𝓞 K)) (h1 : (p : 𝓞 K) ∈ w.asIdeal) (h2 : (q : 𝓞 K) ∈ w.asIdeal) :
    False := by
  have hcop : IsCoprime (p : ℤ) (q : ℤ) :=
    Int.isCoprime_iff_gcd_eq_one.mpr (by
      rw [Int.gcd_natCast_natCast]; exact (Nat.coprime_primes hp hq).mpr hpq)
  obtain ⟨s, t, hst⟩ := hcop
  have h : ((s : 𝓞 K) * p + (t : 𝓞 K) * q) = 1 := by exact_mod_cast congrArg (Int.cast (R := 𝓞 K)) hst
  have h1' : (1 : 𝓞 K) ∈ w.asIdeal := by
    rw [← h]; exact w.asIdeal.add_mem (w.asIdeal.mul_mem_left _ h1) (w.asIdeal.mul_mem_left _ h2)
  exact w.isPrime.ne_top ((Ideal.eq_top_iff_one _).mpr h1')

/-- Two further places, distinct from `v` and from each other. -/
theorem exists_two_other (v : HeightOneSpectrum (𝓞 K)) :
    ∃ v₁ v₂ : HeightOneSpectrum (𝓞 K), v₁ ≠ v ∧ v₂ ≠ v ∧ v₁ ≠ v₂ := by
  have key : ∀ p q : ℕ, p.Prime → q.Prime → p ≠ q → (p : 𝓞 K) ∉ v.asIdeal →
      (q : 𝓞 K) ∉ v.asIdeal → ∃ v₁ v₂ : HeightOneSpectrum (𝓞 K), v₁ ≠ v ∧ v₂ ≠ v ∧ v₁ ≠ v₂ := by
    intro p q hp hq hpq hpv hqv
    obtain ⟨w₁, h₁⟩ := exists_place_dvd (K := K) hp
    obtain ⟨w₂, h₂⟩ := exists_place_dvd (K := K) hq
    refine ⟨w₁, w₂, ?_, ?_, ?_⟩
    · rintro rfl; exact hpv h₁
    · rintro rfl; exact hqv h₂
    · rintro rfl; exact not_two_primes hp hq hpq w₁ h₁ h₂
  by_cases h2 : ((2 : ℕ) : 𝓞 K) ∈ v.asIdeal
  · have h3 : ((3 : ℕ) : 𝓞 K) ∉ v.asIdeal := fun h3 =>
      not_two_primes Nat.prime_two Nat.prime_three (by norm_num) v h2 h3
    have h5 : ((5 : ℕ) : 𝓞 K) ∉ v.asIdeal := fun h5 =>
      not_two_primes Nat.prime_two Nat.prime_five (by norm_num) v h2 h5
    exact key 3 5 Nat.prime_three Nat.prime_five (by norm_num) h3 h5
  · by_cases h3 : ((3 : ℕ) : 𝓞 K) ∈ v.asIdeal
    · have h5 : ((5 : ℕ) : 𝓞 K) ∉ v.asIdeal := fun h5 =>
        not_two_primes Nat.prime_three Nat.prime_five (by norm_num) v h3 h5
      exact key 2 5 Nat.prime_two Nat.prime_five (by norm_num) h2 h5
    · exact key 2 3 Nat.prime_two Nat.prime_three (by norm_num) h2 h3

/-- CRT: an integer that is a unit at `v` and `v₂` and lies in `v₁ ^ N`. -/
theorem exists_crt_unit {v v₁ v₂ : HeightOneSpectrum (𝓞 K)} (h1 : v₁ ≠ v) (h2 : v₂ ≠ v)
    (h12 : v₁ ≠ v₂) (N : ℕ) :
    ∃ u : 𝓞 K, u ∉ v.asIdeal ∧ u ∉ v₂.asIdeal ∧ u ∈ v₁.asIdeal ^ N := by
  classical
  let P : Fin 3 → Ideal (𝓞 K) := ![v.asIdeal, v₁.asIdeal, v₂.asIdeal]
  let e : Fin 3 → ℕ := ![1, N, 1]
  have hprime : ∀ i ∈ (Finset.univ : Finset (Fin 3)), Prime (P i) := by
    intro i _
    fin_cases i
    · exact v.prime
    · exact v₁.prime
    · exact v₂.prime
  have hne : ∀ x y : HeightOneSpectrum (𝓞 K), x ≠ y → x.asIdeal ≠ y.asIdeal :=
    fun x y hxy h => hxy (HeightOneSpectrum.ext h)
  have d01 : v.asIdeal ≠ v₁.asIdeal := hne _ _ (Ne.symm h1)
  have d02 : v.asIdeal ≠ v₂.asIdeal := hne _ _ (Ne.symm h2)
  have d12 : v₁.asIdeal ≠ v₂.asIdeal := hne _ _ h12
  have hcop : ∀ i ∈ (Finset.univ : Finset (Fin 3)), ∀ j ∈ (Finset.univ : Finset (Fin 3)),
      i ≠ j → P i ≠ P j := by
    intro i _ j _ hij
    fin_cases i <;> fin_cases j <;>
      (first | exact absurd rfl hij | exact d01 | exact d02 | exact d12 | exact d01.symm | exact d02.symm | exact d12.symm)
  obtain ⟨y, hy⟩ := IsDedekindDomain.exists_forall_sub_mem_ideal (s := Finset.univ) P e hprime hcop
    (fun i => ![1, 0, 1] i.1)
  have hy0 : y - 1 ∈ v.asIdeal := by simpa [P, e] using hy 0 (Finset.mem_univ _)
  have hy1 : y ∈ v₁.asIdeal ^ N := by simpa [P, e] using hy 1 (Finset.mem_univ _)
  have hy2 : y - 1 ∈ v₂.asIdeal := by simpa [P, e] using hy 2 (Finset.mem_univ _)
  refine ⟨y, fun h => ?_, fun h => ?_, hy1⟩
  · have := v.asIdeal.sub_mem h hy0
    simp only [sub_sub_cancel] at this
    exact v.isPrime.ne_top ((Ideal.eq_top_iff_one _).mpr this)
  · have := v₂.asIdeal.sub_mem h hy2
    simp only [sub_sub_cancel] at this
    exact v₂.isPrime.ne_top ((Ideal.eq_top_iff_one _).mpr this)

end Aux

/-! ### Step 3: one place -/

section One

variable {K : Type} [Field K] [NumberField K]

theorem valuationRing_iff {v v₁ v₂ : HeightOneSpectrum (𝓞 K)} (h1 : v₁ ≠ v) (h2 : v₂ ≠ v)
    (h12 : v₁ ≠ v₂) (x : K) :
    v.valuation K x ≤ 1 ↔ ∃ u u' : K, u * u' = 1 ∧
      (v.valuation K u ≤ 1 ∧ v₂.valuation K u ≤ 1) ∧
      (v.valuation K u' ≤ 1 ∧ v₂.valuation K u' ≤ 1) ∧
      (v.valuation K (u * x) ≤ 1 ∧ v₁.valuation K (u * x) ≤ 1) := by
  constructor
  · intro hx
    by_cases hx0 : x = 0
    · exact ⟨1, 1, one_mul 1, by simp, by simp, by simp [hx0]⟩
    obtain ⟨m, hm⟩ := WithZero.ne_zero_iff_exists.mp
      ((Valuation.ne_zero_iff (v₁.valuation K)).mpr hx0)
    obtain ⟨u, hu, hu2, hu1⟩ := exists_crt_unit h1 h2 h12 (Multiplicative.toAdd m).toNat
    have hv : v.valuation K (algebraMap (𝓞 K) K u) = 1 := (valuation_eq_one_iff_notMem v).mpr hu
    have hv2 : v₂.valuation K (algebraMap (𝓞 K) K u) = 1 :=
      (valuation_eq_one_iff_notMem v₂).mpr hu2
    have hv1 : v₁.valuation K (algebraMap (𝓞 K) K u) ≤
        WithZero.exp (-((Multiplicative.toAdd m).toNat : ℤ)) := by
      rw [valuation_of_algebraMap]; exact (intValuation_le_pow_iff_mem _ _ _).mpr hu1
    have hu0 : (algebraMap (𝓞 K) K u) ≠ 0 := by
      intro h0; rw [h0, map_zero] at hv; exact zero_ne_one hv
    refine ⟨algebraMap (𝓞 K) K u, (algebraMap (𝓞 K) K u)⁻¹, mul_inv_cancel₀ hu0,
      ⟨hv.le, hv2.le⟩, ⟨by rw [map_inv₀, hv, inv_one], by rw [map_inv₀, hv2, inv_one]⟩,
      ⟨by rw [map_mul, hv, one_mul]; exact hx, ?_⟩⟩
    rw [map_mul, ← hm]
    have hm_exp : (m : WithZero (Multiplicative ℤ)) = WithZero.exp (Multiplicative.toAdd m) := rfl
    rw [hm_exp]
    calc v₁.valuation K (algebraMap (𝓞 K) K u) * WithZero.exp (Multiplicative.toAdd m)
        ≤ WithZero.exp (-((Multiplicative.toAdd m).toNat : ℤ)) *
            WithZero.exp (Multiplicative.toAdd m) := by gcongr
      _ = WithZero.exp (-((Multiplicative.toAdd m).toNat : ℤ) + Multiplicative.toAdd m) := by
          rw [WithZero.exp_add]
      _ ≤ 1 := by
          rw [← WithZero.exp_zero, WithZero.exp_le_exp]; omega
  · rintro ⟨u, u', huu, ⟨hu, -⟩, ⟨hu', -⟩, ⟨hux, -⟩⟩
    have h1' : v.valuation K u * v.valuation K u' = 1 := by rw [← map_mul, huu, map_one]
    have hvu : v.valuation K u = 1 :=
      le_antisymm hu (by rw [← h1']; exact mul_le_of_le_one_right' hu')
    rw [map_mul, hvu, one_mul] at hux
    exact hux

theorem valuationRing_diophPred (v : HeightOneSpectrum (𝓞 K)) :
    DiophPred (fun x : Unit → K => v.valuation K (x ()) ≤ 1) := by
  obtain ⟨v₁, v₂, h1, h2, h12⟩ := exists_two_other v
  have A : DiophPred (fun x : Unit → K => v.valuation K (x ()) ≤ 1 ∧ v₂.valuation K (x ()) ≤ 1) :=
    pair_diophPred h2.symm
  have B : DiophPred (fun x : Unit → K => v.valuation K (x ()) ≤ 1 ∧ v₁.valuation K (x ()) ≤ 1) :=
    pair_diophPred h1.symm
  -- variables: `x` and `(u, u', ux)` with `ux = u * x`
  have hU := L4.diophPred_comap (fun _ : Unit => (Sum.inr 0 : Unit ⊕ Fin 3)) A
  have hU' := L4.diophPred_comap (fun _ : Unit => (Sum.inr 1 : Unit ⊕ Fin 3)) A
  have hW := L4.diophPred_comap (fun _ : Unit => (Sum.inr 2 : Unit ⊕ Fin 3)) B
  have hE1 : DiophPred (fun w : Unit ⊕ Fin 3 → K => w (Sum.inr 0) * w (Sum.inr 1) = 1) :=
    DiophPred.eq ((IsPolyFun.var _).mul (IsPolyFun.var _)) (IsPolyFun.const 1)
  have hE2 : DiophPred (fun w : Unit ⊕ Fin 3 → K => w (Sum.inr 2) = w (Sum.inr 0) * w (Sum.inl ())) :=
    DiophPred.eq (IsPolyFun.var _) ((IsPolyFun.var _).mul (IsPolyFun.var _))
  have hall := DiophPred.exists_ (β := Fin 3)
    (hE1.and (hE2.and (hU.and (hU'.and hW))))
  refine DiophPred.congr (fun x => ?_) hall
  simp only [Function.comp_apply, Sum.elim_inl, Sum.elim_inr]
  rw [valuationRing_iff h1 h2 h12 (x ())]
  constructor
  · rintro ⟨w, he1, he2, hu, hu', hw⟩
    refine ⟨w 0, w 1, he1, hu, hu', ?_⟩
    rw [← he2]; exact hw
  · rintro ⟨u, u', he1, hu, hu', hw⟩
    refine ⟨![u, u', u * x ()], he1, rfl, hu, hu', hw⟩

end One

/-- **`R2D.Gap_Rumely` is proved.** -/
theorem gap_rumely_proved : R2D.Gap_Rumely := by
  intro k _ _ v
  have h := L4.isDiophantine_of_diophPred (K := k)
    (L4.diophPred_comap (fun _ : Unit => (0 : Fin 1)) (valuationRing_diophPred v))
  convert h using 1
  ext x
  show 0 ≤ ord k v (x 0) ↔ v.valuation k (x 0) ≤ 1
  unfold ord
  by_cases hx : v.valuation k (x 0) = 0
  · rw [hx, WithZero.log_zero]; simp
  · rw [neg_nonneg, ← WithZero.log_le_log hx one_ne_zero, WithZero.log_one]

end R3C
end H10NumberFields

#print axioms H10NumberFields.R3C.pair_diophPred
#print axioms H10NumberFields.R3C.gap_rumely_proved
