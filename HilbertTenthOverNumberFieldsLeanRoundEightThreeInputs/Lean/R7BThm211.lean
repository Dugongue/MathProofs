import Mathproof.H10NumberFields.R7BKMM
import Mathproof.H10NumberFields.R7AKMM817
import PaperLib.NumberTheory.ClassFieldHecke.RayClassDensity
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.NormLeOne

/-!
# [KMMSY] Prop 7.8 and Thm 2.11 (= Cor 8.29) proved

[KMMSY] = Kai–Mimura–Munemasa–Seki–Yoshino, arXiv 2012.15669v2.

* **NL-compatible fundamental domain** (the role of [KMMSY, Prop 4.11]). We take
  `D₀ = {one representative per associate class whose mixed embedding lies in Mathlib's
  fundamentalCone}`. Mathlib's `fundamentalCone.isBounded_normLeOne` plus the cone property give
  `|σ d| ≤ C_b N(d)^{1/n}` on `D₀`, and the coordinates in the integral basis are bounded by a
  constant times the sup of the conjugates (`latticeBasis`). So `D₀` is an NL-compatible
  `O_K^×`-fundamental domain, and so is every unit translate `ε D₀`.
* **Prop 7.8** (`gap_KMM_PrimeCount_proved`): for any NL-compatible fundamental domain `D`, the
  generators in `D` of the principal prime ideals of norm `≤ C M^n` lie in the box `O_K(β, M)`;
  the prime ideal theorem in the trivial ideal class (PaperLib
  `primeCount_classGroupPrimeSet_isEquivalent_logIntegral`, Chebotarev in the Hilbert class field
  via TauCeti) gives `≫ M^n / log M` of them.
* **Thm 2.11** is proved in the second half of this file (see `gap_KMM_Thm211_proved`).
-/

set_option autoImplicit false

noncomputable section

namespace H10NumberFields
namespace R7B

open NumberField NumberField.mixedEmbedding NumberField.InfinitePlace Filter Asymptotics
  IsDedekindDomain
open scoped Classical

variable (K : Type) [Field K] [NumberField K]

/-- `N(α) = #(O_K / α O_K)` as a real number. -/
def nrm (α : 𝓞 K) : ℝ := (Ideal.absNorm (Ideal.span {α}) : ℝ)

/-! ### Conjugates versus the mixed embedding -/

theorem norm_sigma_le (x : K) (σ : K →+* ℂ) : ‖σ x‖ ≤ ‖mixedEmbedding K x‖ := by
  rw [norm_eq_sup'_normAtPlace]
  have : ‖σ x‖ = normAtPlace (InfinitePlace.mk σ) (mixedEmbedding K x) := by
    rw [normAtPlace_apply, InfinitePlace.apply]
  rw [this]
  exact Finset.le_sup' (fun w => normAtPlace w (mixedEmbedding K x)) (Finset.mem_univ _)

theorem norm_mE_le (x : K) {r : ℝ} (h : ∀ σ : K →+* ℂ, ‖σ x‖ ≤ r) :
    ‖mixedEmbedding K x‖ ≤ r := by
  rw [norm_eq_sup'_normAtPlace]
  refine Finset.sup'_le _ _ fun w _ => ?_
  rw [normAtPlace_apply, ← InfinitePlace.norm_embedding_eq]
  exact h _

/-- Coordinates in the integral basis are `≤ K_c · max_σ |σ x|`. -/
theorem exists_coord_bound : ∃ Kc : ℝ, 0 < Kc ∧ ∀ (x : 𝓞 K) (r : ℝ),
    (∀ σ : K →+* ℂ, ‖σ (x : K)‖ ≤ r) → ∀ i, |(coord K x i : ℝ)| ≤ Kc * r := by
  let f : Module.Free.ChooseBasisIndex ℤ (𝓞 K) → (mixedSpace K →L[ℝ] ℝ) := fun i =>
    LinearMap.toContinuousLinearMap ((latticeBasis K).coord i)
  refine ⟨∑ i, ‖f i‖ + 1, by positivity, fun x r hr i => ?_⟩
  have h1 : (coord K x i : ℝ) = f i (mixedEmbedding K (x : K)) := by
    simp only [f, LinearMap.coe_toContinuousLinearMap', Module.Basis.coord_apply,
      latticeBasis_repr_apply, integralBasis_repr_apply, coord]
    simp
  rw [h1]
  have hsingle := Finset.single_le_sum (f := fun j => ‖f j‖) (fun j _ => norm_nonneg _)
    (Finset.mem_univ i)
  calc |f i (mixedEmbedding K (x : K))| = ‖f i (mixedEmbedding K (x : K))‖ :=
        (Real.norm_eq_abs _).symm
    _ ≤ ‖f i‖ * ‖mixedEmbedding K (x : K)‖ := (f i).le_opNorm _
    _ ≤ (∑ j, ‖f j‖ + 1) * r := by
        apply mul_le_mul _ (norm_mE_le K _ hr) (norm_nonneg _) (by positivity)
        linarith

/-! ### The fundamental domain `D₀` -/

/-- Nonzero, with mixed embedding in Mathlib's fundamental cone. -/
def InCone (x : 𝓞 K) : Prop := x ≠ 0 ∧ mixedEmbedding K (x : K) ∈ fundamentalCone K

theorem exists_inCone (x : 𝓞 K) (hx : x ≠ 0) : ∃ y : 𝓞 K, Associated y x ∧ InCone K y := by
  have hxK : (x : K) ≠ 0 := RingOfIntegers.coe_ne_zero_iff.2 hx
  have hn : mixedEmbedding.norm (mixedEmbedding K (x : K)) ≠ 0 := by
    rw [norm_eq_norm]; simpa [Algebra.norm_eq_zero_iff] using hxK
  obtain ⟨u, hu⟩ := fundamentalCone.exists_unit_smul_mem hn
  refine ⟨(u : 𝓞 K) * x, ⟨u⁻¹, by rw [mul_comm (u : 𝓞 K) x, Units.mul_inv_cancel_right]⟩,
    mul_ne_zero u.ne_zero hx, ?_⟩
  have e : mixedEmbedding K (((u : 𝓞 K) * x : 𝓞 K) : K) = u • mixedEmbedding K (x : K) := by
    rw [unitSMul_smul]; push_cast; rw [map_mul]
  rw [e]; exact hu

/-- The chosen cone representative of an associate class. -/
def rep (a : Associates (𝓞 K)) : 𝓞 K :=
  if h : ∃ y : 𝓞 K, Associates.mk y = a ∧ InCone K y then h.choose else 0

theorem rep_spec (x : 𝓞 K) (hx : x ≠ 0) :
    Associates.mk (rep K (Associates.mk x)) = Associates.mk x ∧ InCone K (rep K (Associates.mk x)) := by
  have h : ∃ y : 𝓞 K, Associates.mk y = Associates.mk x ∧ InCone K y := by
    obtain ⟨y, hy, hc⟩ := exists_inCone K x hx
    exact ⟨y, Associates.mk_eq_mk_iff_associated.2 hy, hc⟩
  unfold rep
  rw [dif_pos h]
  exact h.choose_spec

/-- `D₀`: the cone representatives. -/
def D0 : Set (𝓞 K) := {x | x ≠ 0 ∧ x = rep K (Associates.mk x)}

theorem isUnitFundDomain_D0 : IsUnitFundDomain K (D0 K) := by
  refine ⟨fun h => h.1 rfl, fun x hx => ?_⟩
  obtain ⟨h1, h2⟩ := rep_spec K x hx
  refine ⟨rep K (Associates.mk x), ⟨⟨h2.1, by rw [h1]⟩,
    Associates.mk_eq_mk_iff_associated.1 h1⟩, ?_⟩
  rintro d ⟨⟨_, hd⟩, hda⟩
  rw [hd, Associates.mk_eq_mk_iff_associated.2 hda]

theorem inCone_of_mem_D0 {d : 𝓞 K} (hd : d ∈ D0 K) : InCone K d := by
  have := (rep_spec K d hd.1).2
  rwa [← hd.2] at this

/-- The cone bound: `|σ d|^n ≤ C_b^n N(d)` for `d` in the cone. -/
theorem exists_cone_bound : ∃ Cb : ℝ, 1 ≤ Cb ∧ ∀ d : 𝓞 K, InCone K d → ∀ σ : K →+* ℂ,
    ‖σ (d : K)‖ ^ Module.finrank ℚ K ≤ Cb ^ Module.finrank ℚ K * nrm K d := by
  obtain ⟨C, hC⟩ := isBounded_iff_forall_norm_le.mp (fundamentalCone.isBounded_normLeOne K)
  refine ⟨max C 1, le_max_right _ _, fun d hdc σ => ?_⟩
  obtain ⟨_, hcone⟩ := hdc
  set x := mixedEmbedding K (d : K) with hxdef
  set n := Module.finrank ℚ K with hndef
  have hn0 : 0 < n := Module.finrank_pos
  have hν : mixedEmbedding.norm x = nrm K d := by
    rw [hxdef, norm_eq_norm, nrm, R7A.absNorm_eq_prod, R7A.prod_norm_eq]
    first | exact Rat.cast_abs _ | exact (Rat.cast_abs _).symm | simp
  have hνpos : 0 < nrm K d := hν ▸ fundamentalCone.norm_pos_of_mem hcone
  set s := (nrm K d) ^ ((n : ℝ)⁻¹) with hs
  have hs0 : 0 < s := Real.rpow_pos_of_pos hνpos _
  have hsn : s ^ n = nrm K d := by
    rw [hs, ← Real.rpow_natCast, ← Real.rpow_mul hνpos.le,
      inv_mul_cancel₀ (by exact_mod_cast hn0.ne'), Real.rpow_one]
  have hmem : s⁻¹ • x ∈ fundamentalCone.normLeOne K := by
    refine ⟨fundamentalCone.smul_mem_of_mem hcone (inv_ne_zero hs0.ne'), ?_⟩
    show mixedEmbedding.norm (s⁻¹ • x) ≤ 1
    rw [mixedEmbedding.norm_smul, hν, abs_of_pos (inv_pos.2 hs0), inv_pow, hsn,
      inv_mul_cancel₀ hνpos.ne']
  have hb := hC _ hmem
  rw [_root_.norm_smul, Real.norm_of_nonneg (inv_pos.2 hs0).le] at hb
  have hx : ‖x‖ ≤ C * s := by rw [mul_comm]; exact (inv_mul_le_iff₀ hs0).1 hb
  have hσ : ‖σ (d : K)‖ ≤ max C 1 * s :=
    (norm_sigma_le K _ σ).trans (hx.trans (mul_le_mul_of_nonneg_right (le_max_left _ _) hs0.le))
  calc ‖σ (d : K)‖ ^ n ≤ (max C 1 * s) ^ n := pow_le_pow_left₀ (norm_nonneg _) hσ n
    _ = max C 1 ^ n * nrm K d := by rw [mul_pow, hsn]

/-- A pointwise conjugate bound `|σ d|^n ≤ B^n N(d)` on `D` gives NL-compatibility. -/
theorem isNLCompatible_of_bound (D : Set (𝓞 K)) (B : ℝ) (hB : 1 ≤ B)
    (h : ∀ d ∈ D, ∀ σ : K →+* ℂ,
      ‖σ (d : K)‖ ^ Module.finrank ℚ K ≤ B ^ Module.finrank ℚ K * nrm K d) :
    IsNLCompatible K D := by
  obtain ⟨Kc, hKc, hcoord⟩ := exists_coord_bound K
  haveI := (RingOfIntegers.basis K).index_nonempty
  set n := Module.finrank ℚ K with hndef
  have hB0 : 0 < B := by linarith
  refine ⟨1 / (Kc * B) ^ n, by positivity, fun d hd => ?_⟩
  obtain ⟨σ0, -, hσ0⟩ := Finset.exists_max_image Finset.univ
    (fun σ : K →+* ℂ => ‖σ (d : K)‖) Finset.univ_nonempty
  have hr : ∀ σ : K →+* ℂ, ‖σ (d : K)‖ ≤ ‖σ0 (d : K)‖ := fun σ => hσ0 σ (Finset.mem_univ _)
  obtain ⟨i0, -, hi0⟩ := Finset.exists_mem_eq_sup Finset.univ Finset.univ_nonempty
    (fun i => (coord K d i).natAbs)
  have hlen : (lengthB K d : ℝ) ≤ Kc * ‖σ0 (d : K)‖ := by
    unfold lengthB
    rw [hi0, Nat.cast_natAbs, Int.cast_abs]
    exact hcoord d _ hr i0
  have hnorm : ((Algebra.norm ℤ d).natAbs : ℝ) = nrm K d := by
    rw [nrm, Ideal.absNorm_span_singleton]
  rw [hnorm, one_div, inv_mul_le_iff₀ (by positivity)]
  calc (lengthB K d : ℝ) ^ n ≤ (Kc * ‖σ0 (d : K)‖) ^ n :=
        pow_le_pow_left₀ (Nat.cast_nonneg _) hlen n
    _ = Kc ^ n * ‖σ0 (d : K)‖ ^ n := mul_pow _ _ _
    _ ≤ Kc ^ n * (B ^ n * nrm K d) := mul_le_mul_of_nonneg_left (h d hd σ0) (by positivity)
    _ = (Kc * B) ^ n * nrm K d := by ring

theorem isNLCompatible_D0 : IsNLCompatible K (D0 K) := by
  obtain ⟨Cb, hCb, hb⟩ := exists_cone_bound K
  exact isNLCompatible_of_bound K _ Cb hCb fun d hd => hb d (inCone_of_mem_D0 K hd)

/-! ### Unit translates -/

/-- `ε D`. -/
def transl (ε : (𝓞 K)ˣ) (D : Set (𝓞 K)) : Set (𝓞 K) := {x | ∃ d ∈ D, x = (ε : 𝓞 K) * d}

theorem isUnitFundDomain_transl (ε : (𝓞 K)ˣ) {D : Set (𝓞 K)} (hD : IsUnitFundDomain K D) :
    IsUnitFundDomain K (transl K ε D) := by
  obtain ⟨h0, h1⟩ := hD
  refine ⟨?_, fun x hx => ?_⟩
  · rintro ⟨d, hd, hdx⟩
    have : d = 0 := by
      rcases mul_eq_zero.mp hdx.symm with h | h
      · exact absurd h ε.ne_zero
      · exact h
    exact h0 (this ▸ hd)
  · obtain ⟨d, ⟨hd, hda⟩, huniq⟩ := h1 x hx
    refine ⟨(ε : 𝓞 K) * d, ⟨⟨d, hd, rfl⟩,
      (associated_unit_mul_left d (ε : 𝓞 K) ε.isUnit).trans hda⟩, ?_⟩
    rintro y ⟨⟨d', hd', rfl⟩, hya⟩
    have : d' = d := huniq d' ⟨hd', (associated_unit_mul_left d' (ε : 𝓞 K) ε.isUnit).symm.trans hya⟩
    rw [this]

theorem nrm_unit_mul (ε : (𝓞 K)ˣ) (d : 𝓞 K) : nrm K ((ε : 𝓞 K) * d) = nrm K d := by
  unfold nrm
  rw [Ideal.span_singleton_mul_left_unit ε.isUnit]

theorem bound_transl (ε : (𝓞 K)ˣ) {D : Set (𝓞 K)} {B : ℝ} (hB : 0 ≤ B)
    (h : ∀ d ∈ D, ∀ σ : K →+* ℂ,
      ‖σ (d : K)‖ ^ Module.finrank ℚ K ≤ B ^ Module.finrank ℚ K * nrm K d) :
    ∀ y ∈ transl K ε D, ∀ σ : K →+* ℂ, ‖σ (y : K)‖ ^ Module.finrank ℚ K ≤
      ((∑ τ : K →+* ℂ, ‖τ ((ε : 𝓞 K) : K)‖ + 1) * B) ^ Module.finrank ℚ K * nrm K y := by
  rintro _ ⟨d, hd, rfl⟩ σ
  set E := ∑ τ : K →+* ℂ, ‖τ ((ε : 𝓞 K) : K)‖ + 1 with hE
  have hEσ : ‖σ ((ε : 𝓞 K) : K)‖ ≤ E := by
    have := Finset.single_le_sum (f := fun τ : K →+* ℂ => ‖τ ((ε : 𝓞 K) : K)‖)
      (fun _ _ => norm_nonneg _) (Finset.mem_univ σ)
    linarith
  have hmul : ‖σ ((((ε : 𝓞 K) * d : 𝓞 K)) : K)‖ = ‖σ ((ε : 𝓞 K) : K)‖ * ‖σ (d : K)‖ := by
    push_cast; rw [map_mul, norm_mul]
  rw [hmul, nrm_unit_mul, mul_pow, mul_pow, mul_assoc]
  exact mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) hEσ _) (h d hd σ) (by positivity)
    (by positivity)

theorem isNLCompatible_transl_D0 (ε : (𝓞 K)ˣ) : IsNLCompatible K (transl K ε (D0 K)) := by
  obtain ⟨Cb, hCb, hb⟩ := exists_cone_bound K
  have hE : 1 ≤ ∑ τ : K →+* ℂ, ‖τ ((ε : 𝓞 K) : K)‖ + 1 := by
    have : 0 ≤ ∑ τ : K →+* ℂ, ‖τ ((ε : 𝓞 K) : K)‖ := by positivity
    linarith
  exact isNLCompatible_of_bound K _ _ (one_le_mul_of_one_le_of_one_le hE hCb)
    (bound_transl K ε (by linarith) fun d hd => hb d (inCone_of_mem_D0 K hd))

/-- **Existence of an NL-compatible `O_K^×`-fundamental domain** ([KMMSY, Prop 4.11]). -/
theorem exists_NL_fundDomain : ∃ D : Set (𝓞 K), IsUnitFundDomain K D ∧ IsNLCompatible K D :=
  ⟨D0 K, isUnitFundDomain_D0 K, isNLCompatible_D0 K⟩

/-! ### Boxes -/

theorem coord_le_lengthB (x : 𝓞 K) (i) : (coord K x i).natAbs ≤ lengthB K x :=
  Finset.le_sup (f := fun i => (coord K x i).natAbs) (Finset.mem_univ i)

theorem mem_boxSet_of_lengthB {x : 𝓞 K} {M : ℕ} (h : lengthB K x ≤ M) : x ∈ boxSet K M := by
  intro i
  rw [Int.abs_eq_natAbs]
  exact_mod_cast (coord_le_lengthB K x i).trans h

theorem primeSet_inter_boxSet_subset (D : Set (𝓞 K)) (M : ℕ) :
    primeSet K ∩ D ∩ boxSet K M ⊆ R2D.primeBox K M := fun _ hx => ⟨hx.1.1, hx.2⟩

theorem finite_primeSet_inter (D : Set (𝓞 K)) (M : ℕ) :
    (primeSet K ∩ D ∩ boxSet K M).Finite :=
  (R4D.primeBox_finite (K := K) M).subset (primeSet_inter_boxSet_subset K D M)

/-! ### Prop 7.8 -/

/-- Principal prime ideals of norm `≤ C M^n` have their `D`-generator in the box. -/
theorem primeCount_le_ncard (D : Set (𝓞 K)) (hD : IsUnitFundDomain K D) (C : ℝ) (hC : 0 < C)
    (hNL : ∀ α ∈ D, C * (lengthB K α : ℝ) ^ Module.finrank ℚ K ≤
      ((Algebra.norm ℤ α).natAbs : ℝ)) (M : ℕ) :
    TauCeti.primeCount K (TauCeti.ClassFieldTheory.classGroupPrimeSet K 1)
        (C * (M : ℝ) ^ Module.finrank ℚ K) ≤
      ((primeSet K ∩ D ∩ boxSet K M).ncard : ℝ) := by
  set n := Module.finrank ℚ K with hndef
  set x := C * (M : ℝ) ^ n with hx
  set S := (TauCeti.primesLE K x).filter (· ∈ TauCeti.ClassFieldTheory.classGroupPrimeSet K 1)
    with hS
  have hfin := finite_primeSet_inter K D M
  set T := hfin.toFinset with hT
  rw [TauCeti.primeCount_eq_card, Set.ncard_eq_toFinset_card _ hfin]
  have key : ∀ v ∈ S, ∃ d ∈ T, Ideal.span {d} = v.asIdeal := by
    intro v hv
    rw [hS, Finset.mem_filter] at hv
    obtain ⟨hvle, hvc⟩ := hv
    rw [TauCeti.ClassFieldTheory.mem_classGroupPrimeSet_iff, ClassGroup.mk0_eq_one_iff] at hvc
    obtain ⟨π, hπ⟩ := hvc.principal
    have hπv : v.asIdeal = Ideal.span {π} := hπ
    have hπ0 : π ≠ 0 := by
      rintro rfl
      exact v.ne_bot (by rw [hπv, Ideal.span_singleton_eq_bot])
    have hπp : Prime π := (Ideal.span_singleton_prime hπ0).1 (hπv ▸ v.isPrime)
    obtain ⟨d, ⟨hdD, hda⟩, -⟩ := hD.2 π hπ0
    have hdp : Prime d := hda.symm.prime hπp
    have hspan : Ideal.span {d} = v.asIdeal := by
      rw [hπv]; exact Ideal.span_singleton_eq_span_singleton.2 hda
    refine ⟨d, ?_, hspan⟩
    rw [hT, Set.Finite.mem_toFinset]
    refine ⟨⟨hdp, hdD⟩, mem_boxSet_of_lengthB K ?_⟩
    have hN : (Ideal.absNorm v.asIdeal : ℝ) ≤ x :=
      (TauCeti.mem_normLE (fun v : HeightOneSpectrum (𝓞 K) => Ideal.absNorm v.asIdeal)).1 hvle
    have hnd : ((Algebra.norm ℤ d).natAbs : ℝ) = (Ideal.absNorm v.asIdeal : ℝ) := by
      rw [← hspan, Ideal.absNorm_span_singleton]
    have h1 := hNL d hdD
    rw [hnd] at h1
    have h2 : C * (lengthB K d : ℝ) ^ n ≤ C * (M : ℝ) ^ n := h1.trans hN
    have h3 : (lengthB K d : ℝ) ^ n ≤ (M : ℝ) ^ n := le_of_mul_le_mul_left h2 hC
    have h4 : (lengthB K d : ℝ) ≤ M :=
      (pow_le_pow_iff_left₀ (Nat.cast_nonneg _) (Nat.cast_nonneg _) Module.finrank_pos.ne').1 h3
    exact_mod_cast h4
  have hsub : S.image (fun v => v.asIdeal) ⊆ T.image (fun d => Ideal.span {d}) := by
    intro I hI
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.1 hI
    obtain ⟨d, hd, hdv⟩ := key v hv
    exact Finset.mem_image.2 ⟨d, hd, hdv⟩
  have hinj : Function.Injective (fun v : HeightOneSpectrum (𝓞 K) => v.asIdeal) :=
    fun v w h => HeightOneSpectrum.ext h
  have hc : S.card ≤ T.card := by
    calc S.card = (S.image (fun v => v.asIdeal)).card := (Finset.card_image_of_injective _ hinj).symm
      _ ≤ (T.image (fun d => Ideal.span {d})).card := Finset.card_le_card hsub
      _ ≤ T.card := Finset.card_image_le
  exact_mod_cast hc

/-- Principal prime ideals: `π_{[1]}(x) ≥ x / (2 h log x)` for large `x`. -/
theorem principal_primeCount_eventually :
    ∀ᶠ x : ℝ in atTop, (1 / (2 * (classNumber K : ℝ))) * (x / Real.log x) ≤
      TauCeti.primeCount K (TauCeti.ClassFieldTheory.classGroupPrimeSet K 1) x := by
  have hh : (0 : ℝ) < classNumber K := by exact_mod_cast NumberField.classNumber_pos K
  set c : ℝ := 1 / (classNumber K : ℝ) with hc
  have hc0 : 0 < c := by positivity
  have h1 := TauCeti.ClassFieldTheory.primeCount_classGroupPrimeSet_isEquivalent_logIntegral
    (K := K) 1
  have h2 : (fun x : ℝ => c * TauCeti.Real.logIntegral x) ~[atTop]
      (fun x : ℝ => c * (x / Real.log x)) :=
    (IsEquivalent.refl (u := fun _ : ℝ => c)).mul TauCeti.Real.logIntegral_isEquivalent_div_log
  have h3 := h1.trans h2
  have h4 := h3.isLittleO.bound (c := 1 / 2) (by norm_num)
  filter_upwards [h4, eventually_gt_atTop (1 : ℝ)] with x hx hx1
  have hpos : 0 ≤ c * (x / Real.log x) :=
    mul_nonneg hc0.le (div_nonneg (by linarith) (Real.log_pos hx1).le)
  simp only [Pi.sub_apply, Real.norm_eq_abs, abs_of_nonneg hpos] at hx
  have := (abs_le.1 hx).1
  have e : 1 / (2 * (classNumber K : ℝ)) * (x / Real.log x) = 1 / 2 * (c * (x / Real.log x)) := by
    rw [hc]; field_simp
  rw [e]
  linarith

/-- **[KMMSY, Prop 7.8] proved** (`Gap_KMM_PrimeCount`). -/
theorem gap_KMM_PrimeCount_proved : Gap_KMM_PrimeCount := by
  intro K _ _ D hD hNL
  obtain ⟨C, hC, hNLb⟩ := hNL
  set n := Module.finrank ℚ K with hndef
  have hn : 1 ≤ n := Module.finrank_pos
  have hh : (0 : ℝ) < classNumber K := by exact_mod_cast NumberField.classNumber_pos K
  obtain ⟨X₀, hX₀⟩ := eventually_atTop.1 (principal_primeCount_eventually K)
  refine ⟨C / (2 * (classNumber K : ℝ) * (n + 1)), by positivity,
    ⌈X₀ / C⌉₊ + ⌈C⌉₊ + ⌈2 / C⌉₊ + 3, fun M hM => ?_⟩
  have hM3 : (3 : ℝ) ≤ M := by
    have : 3 ≤ M := le_trans (Nat.le_add_left _ _) hM
    exact_mod_cast this
  have hMC : C ≤ M := by
    have h1 : C ≤ ⌈C⌉₊ := Nat.le_ceil C
    have h2 : (⌈C⌉₊ : ℝ) ≤ M := by
      have : ⌈C⌉₊ ≤ M := le_trans (by omega) hM
      exact_mod_cast this
    linarith
  have hMX : X₀ / C ≤ M := by
    have h1 : X₀ / C ≤ ⌈X₀ / C⌉₊ := Nat.le_ceil _
    have h2 : (⌈X₀ / C⌉₊ : ℝ) ≤ M := by
      have : ⌈X₀ / C⌉₊ ≤ M := le_trans (by omega) hM
      exact_mod_cast this
    linarith
  have hM1 : (1 : ℝ) ≤ M := by linarith
  have hCM : 2 ≤ C * M := by
    have h1 : 2 / C ≤ ⌈2 / C⌉₊ := Nat.le_ceil _
    have h2 : (⌈2 / C⌉₊ : ℝ) ≤ M := by
      have : ⌈2 / C⌉₊ ≤ M := le_trans (by omega) hM
      exact_mod_cast this
    have h3 : 2 / C ≤ M := by linarith
    rw [div_le_iff₀ hC] at h3; linarith
  have hMn : (M : ℝ) ≤ (M : ℝ) ^ n := le_self_pow₀ hM1 (by omega)
  have hx : X₀ ≤ C * (M : ℝ) ^ n := by
    have : X₀ ≤ C * M := by rw [div_le_iff₀ hC] at hMX; linarith
    nlinarith
  have hcount := (hX₀ _ hx).trans (primeCount_le_ncard K D hD C hC hNLb M)
  -- `log (C M^n) ≤ (n+1) log M`
  have hlogM : 0 < Real.log M := Real.log_pos (by linarith)
  have hxpos : 0 < C * (M : ℝ) ^ n := by positivity
  have hlogx : Real.log (C * (M : ℝ) ^ n) ≤ (n + 1) * Real.log M := by
    rw [Real.log_mul hC.ne' (by positivity), Real.log_pow]
    have : Real.log C ≤ Real.log M := Real.log_le_log hC hMC
    linarith
  have hlogx0 : 0 < Real.log (C * (M : ℝ) ^ n) :=
    Real.log_pos (by nlinarith [mul_le_mul_of_nonneg_left hMn hC.le])
  have hfin : C / (2 * (classNumber K : ℝ) * (n + 1)) * (M : ℝ) ^ n / Real.log M ≤
      1 / (2 * (classNumber K : ℝ)) * (C * (M : ℝ) ^ n / Real.log (C * (M : ℝ) ^ n)) := by
    rw [div_le_iff₀ hlogM]
    have e1 : 1 / (2 * (classNumber K : ℝ)) * (C * (M : ℝ) ^ n / Real.log (C * (M : ℝ) ^ n)) *
        Real.log M = (C * (M : ℝ) ^ n) / (2 * (classNumber K : ℝ)) *
          (Real.log M / Real.log (C * (M : ℝ) ^ n)) := by ring
    rw [e1]
    have h5 : 1 / ((n : ℝ) + 1) ≤ Real.log M / Real.log (C * (M : ℝ) ^ n) := by
      rw [div_le_div_iff₀ (by positivity) hlogx0]; linarith
    have e2 : C / (2 * (classNumber K : ℝ) * (n + 1)) * (M : ℝ) ^ n =
        (C * (M : ℝ) ^ n) / (2 * (classNumber K : ℝ)) * (1 / ((n : ℝ) + 1)) := by
      field_simp
    rw [e2]
    exact mul_le_mul_of_nonneg_left h5 (by positivity)
  exact hfin.trans hcount

end R7B
end H10NumberFields

#print axioms H10NumberFields.R7B.exists_NL_fundDomain
#print axioms H10NumberFields.R7B.isNLCompatible_transl_D0
#print axioms H10NumberFields.R7B.gap_KMM_PrimeCount_proved
