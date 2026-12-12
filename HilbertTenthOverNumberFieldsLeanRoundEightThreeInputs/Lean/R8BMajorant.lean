import Mathproof.H10NumberFields.R8BLift
import Mathproof.H10NumberFields.Vendor.Atlas.SmoothCutoffFourier

/-!
# `Gap_KMM_MajorantOK` from the pseudorandomness of an explicit majorant

[KMMSY] = Kai–Mimura–Munemasa–Seki–Yoshino, arXiv 2012.15669v2; [GT08] = Green–Tao, Ann. Math.
2008; [CFZ14] = Conlon–Fox–Zhao, "The Green–Tao theorem: an exposition", EMS Surv. 2014.

`R8B.Gap_KMM_MajorantOK` (R8BLift) asks for a weight `ν` on a finite ring `R ≅ 𝓞_K / N` that is
pseudorandom, dominates the `W`-tricked primes of `A` with positive mean, and is small. Here the
weight is made explicit:

* `okMajorant K π N W b κ T` — the [GT08, §9] / [CFZ14, Prop 8.4] majorant transported to `𝓞_K`
  ([KMMSY] Def 7.3 with the normalisation of their Thm 7.4): on the residues with a lift in the box
  `O_K(β, ⌊N/4⌋)` it is `κ φ_K(W) / (W^n c_χ log T) · Λ_{T,χ}(W x + b)²` (with `χ` the fixed atlas
  cutoff `chi` and `Λ_{T,χ}` = `R7B.vonMangoldtR`), and `1` elsewhere;
* `Gap_KMM_MajorantPR` — its linear forms condition (the only analytic input left);

and **proved** (standard axioms):

* `gap_KMM_MajorantOK_of_PR : Gap_KMM_MajorantPR → Gap_KMM_MajorantOK` — the `W`-trick, the
  exceptional set of small norm ([KMMSY] Lemma 7.9, through NL-compatibility), the pigeonhole on
  unit classes mod `W` ([KMMSY] Prop 7.10), the choice of the prime `N ∈ (C' L, 2 C' L]`
  (Bertrand), the majorisation `Λ_{T,χ}(p) = log T` for primes of norm `≥ T`, the mean bound
  `δ' = δ c₁ κ e / (4 c_χ (4 C')^n)` (with `c₁` from the proved prime count
  `R7B.gap_KMM_PrimeCount_proved`) and the smallness bound.
-/

set_option autoImplicit false

noncomputable section

open NumberField Finset Filter Topology
open scoped BigOperators

namespace H10NumberFields
namespace R8B

open MathlibExt.NumberTheory.GreenTao (chi cChi chi_zero chi_eq_zero_of_one_le_abs cChi_pos)

/-! ## The majorant and the remaining input -/

section defs

variable (K : Type) [Field K] [NumberField K]

open scoped Classical in
/-- **The `W`-tricked majorant on `R ≅ 𝓞_K / N`** ([GT08] §9, [CFZ14] Prop 8.4 eq. (26), [KMMSY]
Def 7.3 / Thm 7.4): `κ φ_K(W) / (W^n c_χ log T) · Λ_{T,χ}(W x + b)²` at the residue of `x` when it
has a lift `x` in the box `O_K(β, ⌊N/4⌋)`, and `1` at the other residues. -/
def okMajorant {R : Type} [CommRing R] (π : 𝓞 K →+* R) (N W : ℕ) (b : 𝓞 K) (κ T : ℝ) (r : R) :
    ℝ :=
  if h : ∃ x ∈ R7B.boxSet K (N / 4), π x = r then
    κ * (R7B.totientK K W : ℝ) / ((W : ℝ) ^ Module.finrank ℚ K * cChi * Real.log T) *
      R7B.vonMangoldtR K chi T ((W : 𝓞 K) * h.choose + b) ^ 2
  else 1

end defs

/-- **Pseudorandomness of the `𝓞_K` majorant** ([KMMSY] Thm 7.4 (= Thm 6.2, the Goldston–Yıldırım
asymptotic for `𝓞_K`, with `κ = κ_K` of Thm 3.19) and Thm 7.5, in the finite-ring formulation of
[GT08] Prop 9.8 / [CFZ14] Prop 8.4; the `ℤ` instance is atlas
`MathlibExt.NumberTheory.GreenTao.primeMajorant_linear_forms`, vendored in `Vendor/Atlas/PrimeMajorant`).
For each number field there is `κ > 0`, and for each injective shape `s` of `m + 2` points an
exponent `e ∈ (0, 1)`, such that for every `η > 0` there is `w₀` such that for `w ≥ w₀` there is
`N₀` such that for every prime `N ≥ N₀`, every `b` coprime to `W = primorial w` and every
presentation `π : 𝓞_K ↠ R` of `𝓞_K / N`, the majorant `okMajorant` with truncation `T = N^e`
satisfies the CFZ linear forms condition for the shape hypergraph of `π ∘ s` with error `η`. -/
def Gap_KMM_MajorantPR : Prop :=
  ∀ (K : Type) [Field K] [NumberField K], ∃ κ : ℝ, 0 < κ ∧
    ∀ (m : ℕ) (s : Fin (m + 2) → 𝓞 K), Function.Injective s →
    ∃ e : ℝ, 0 < e ∧ e < 1 ∧ ∀ η : ℝ, 0 < η → ∃ w₀ : ℕ, ∀ w : ℕ, w₀ ≤ w → ∃ N₀ : ℕ,
      ∀ N : ℕ, N₀ ≤ N → N.Prime → ∀ b : 𝓞 K, IsCoprime b (primorial w : 𝓞 K) →
      ∀ (R : Type) [CommRing R] [Fintype R] [DecidableEq R] (π : 𝓞 K →+* R),
        Function.Surjective π → (∀ x : 𝓞 K, π x = 0 ↔ (N : 𝓞 K) ∣ x) →
        IsShapePseudorandom (fun j => π (s j))
          (okMajorant K π N (primorial w) b κ ((N : ℝ) ^ e)) η

/-! ## Lemmas -/

section Lemmas

variable (K : Type) [Field K] [NumberField K]

theorem coord_symm (v : Module.Free.ChooseBasisIndex ℤ (𝓞 K) → ℤ) (i) :
    R7B.coord K ((RingOfIntegers.basis K).equivFun.symm v) i = v i := by
  show (RingOfIntegers.basis K).repr _ i = v i
  rw [← Module.Basis.equivFun_apply, LinearEquiv.apply_symm_apply]

theorem eq_of_coord_eq {x y : 𝓞 K} (h : ∀ i, R7B.coord K x i = R7B.coord K y i) : x = y := by
  apply (RingOfIntegers.basis K).repr.injective
  exact Finsupp.ext h

theorem mem_boxFin_of_coord {L : ℕ} {x : 𝓞 K} (h : ∀ i, |R7B.coord K x i| ≤ L) :
    x ∈ R7B.boxFin K L := by
  classical
  unfold R7B.boxFin
  refine Finset.mem_image.mpr ⟨fun i => R7B.coord K x i, ?_, ?_⟩
  · rw [Fintype.mem_piFinset]
    intro i
    exact Finset.mem_Icc.mpr (abs_le.mp (h i))
  · apply eq_of_coord_eq
    intro i
    exact coord_symm K _ i

theorem card_index : Fintype.card (Module.Free.ChooseBasisIndex ℤ (𝓞 K)) =
    Module.finrank ℚ K := by
  rw [← Module.finrank_eq_card_chooseBasisIndex, RingOfIntegers.rank]

theorem card_boxFin_le (L : ℕ) : (R7B.boxFin K L).card ≤ (2 * L + 1) ^ Module.finrank ℚ K := by
  classical
  unfold R7B.boxFin
  refine Finset.card_image_le.trans ?_
  rw [Fintype.card_piFinset, Finset.prod_const, Finset.card_univ, card_index, Int.card_Icc]
  apply le_of_eq
  congr 1
  omega

theorem ncard_boxSet_le (L : ℕ) :
    (R7B.boxSet K L).ncard ≤ (2 * L + 1) ^ Module.finrank ℚ K := by
  have hsub : R7B.boxSet K L ⊆ ↑(R7B.boxFin K L) := fun x hx => mem_boxFin_of_coord K hx
  calc (R7B.boxSet K L).ncard ≤ (↑(R7B.boxFin K L) : Set (𝓞 K)).ncard :=
        Set.ncard_le_ncard hsub (Finset.finite_toSet _)
    _ = (R7B.boxFin K L).card := Set.ncard_coe_finset _
    _ ≤ _ := card_boxFin_le K L

theorem natCast_eq_algebraMap (W : ℕ) : ((W : ℕ) : 𝓞 K) = algebraMap ℤ (𝓞 K) (W : ℤ) := by
  simp

theorem natAbs_norm_natCast (W : ℕ) :
    (Algebra.norm ℤ ((W : ℕ) : 𝓞 K)).natAbs = W ^ Module.finrank ℚ K := by
  rw [natCast_eq_algebraMap, Algebra.norm_algebraMap, RingOfIntegers.rank, Int.natAbs_pow,
    Int.natAbs_natCast]

theorem natCard_quot (N : ℕ) :
    Nat.card (𝓞 K ⧸ Ideal.span {((N : ℕ) : 𝓞 K)}) = N ^ Module.finrank ℚ K := by
  rw [← Submodule.cardQuot_apply, ← Ideal.absNorm_apply, Ideal.absNorm_span_singleton,
    natAbs_norm_natCast]

theorem span_natCast_ne_bot {N : ℕ} (hN : 0 < N) : Ideal.span {((N : ℕ) : 𝓞 K)} ≠ ⊥ := by
  rw [Ne, Ideal.span_singleton_eq_bot]
  exact_mod_cast hN.ne'

theorem totientK_le {W : ℕ} (hW : 0 < W) : R7B.totientK K W ≤ W ^ Module.finrank ℚ K := by
  haveI := Ideal.finiteQuotientOfFreeOfNeBot _ (span_natCast_ne_bot K hW)
  rw [← natCard_quot K W]
  unfold R7B.totientK
  exact Nat.card_le_card_of_injective _ Units.val_injective

theorem totientK_pos {W : ℕ} (hW : 0 < W) : 0 < R7B.totientK K W := by
  haveI := Ideal.finiteQuotientOfFreeOfNeBot _ (span_natCast_ne_bot K hW)
  unfold R7B.totientK
  exact Nat.card_pos

theorem isCoprime_of_norm_gt {a : 𝓞 K} (ha : Prime a) {W : ℕ} (hW : 0 < W)
    (h : W ^ Module.finrank ℚ K < (Algebra.norm ℤ a).natAbs) : IsCoprime a (W : 𝓞 K) := by
  have hP : (Ideal.span {a}).IsPrime := (Ideal.span_singleton_prime ha.ne_zero).mpr ha
  have hne : Ideal.span {a} ≠ ⊥ := by
    rw [Ne, Ideal.span_singleton_eq_bot]; exact ha.ne_zero
  have hmax : (Ideal.span {a}).IsMaximal := hP.isMaximal hne
  have hW' : (W : 𝓞 K) ∉ Ideal.span {a} := by
    intro hmem
    rw [Ideal.mem_span_singleton] at hmem
    have h1 := map_dvd (Algebra.norm ℤ) hmem
    have h2 : (Algebra.norm ℤ a).natAbs ∣ (Algebra.norm ℤ ((W : ℕ) : 𝓞 K)).natAbs :=
      Int.natAbs_dvd_natAbs.mpr h1
    rw [natAbs_norm_natCast] at h2
    have := Nat.le_of_dvd (pow_pos hW _) h2
    omega
  rw [← Ideal.isCoprime_span_singleton_iff, Ideal.isCoprime_iff_sup_eq]
  refine hmax.out.2 _ (lt_of_le_of_ne le_sup_left fun heq => hW' ?_)
  rw [heq]
  exact Ideal.mem_sup_right (Ideal.mem_span_singleton_self _)

theorem muK_top : R7B.muK K ⊤ = 1 := by
  unfold R7B.muK
  rw [if_neg top_ne_bot, ← Ideal.one_eq_top, UniqueFactorizationMonoid.normalizedFactors_one]
  simp

theorem muK_prime {a : 𝓞 K} (ha : Prime a) : R7B.muK K (Ideal.span {a}) = -1 := by
  have hne : Ideal.span {a} ≠ ⊥ := by
    rw [Ne, Ideal.span_singleton_eq_bot]; exact ha.ne_zero
  have hP : (Ideal.span {a}).IsPrime := (Ideal.span_singleton_prime ha.ne_zero).mpr ha
  have hpr : Prime (Ideal.span {a}) := Ideal.prime_of_isPrime hne hP
  unfold R7B.muK
  rw [if_neg hne, UniqueFactorizationMonoid.normalizedFactors_irreducible hpr.irreducible,
    normalize_eq]
  simp

/-- `Λ_{T,χ}(α) = log T` for a prime element `α` of norm `≥ T > 1`. -/
theorem vonMangoldtR_prime {a : 𝓞 K} (ha : Prime a) {T : ℝ} (hT : 1 < T)
    (hN : T ≤ ((Algebra.norm ℤ a).natAbs : ℝ)) : R7B.vonMangoldtR K chi T a = Real.log T := by
  classical
  have hne : Ideal.span {a} ≠ ⊥ := by
    rw [Ne, Ideal.span_singleton_eq_bot]; exact ha.ne_zero
  have hP : (Ideal.span {a}).IsPrime := (Ideal.span_singleton_prime ha.ne_zero).mpr ha
  have hmax : (Ideal.span {a}).IsMaximal := hP.isMaximal hne
  have htop : (⊤ : Ideal (𝓞 K)) ≠ Ideal.span {a} := fun h => hmax.ne_top h.symm
  unfold R7B.vonMangoldtR
  set f : Ideal (𝓞 K) → ℝ := fun b => if b ∣ Ideal.span {a} then
    (R7B.muK K b : ℝ) * chi (Real.log (Ideal.absNorm b) / Real.log T) else 0 with hf
  have hsupp : Function.support f ⊆ (({⊤, Ideal.span {a}} : Finset (Ideal (𝓞 K))) : Set _) := by
    intro b hb
    rw [Function.mem_support] at hb
    simp only [hf] at hb
    split_ifs at hb with hdvd
    · rw [Ideal.dvd_iff_le] at hdvd
      simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff,
        Set.mem_singleton_iff]
      by_cases hbt : b = ⊤
      · exact Or.inl hbt
      · exact Or.inr (hmax.eq_of_le hbt hdvd).symm
    · exact absurd rfl hb
  rw [finsum_eq_sum_of_support_subset f hsupp, Finset.sum_pair htop]
  have hlogT : 0 < Real.log T := Real.log_pos hT
  have h1 : f ⊤ = 1 := by
    simp only [hf]
    rw [if_pos (Ideal.dvd_iff_le.mpr le_top), muK_top, Ideal.absNorm_top]
    simp [chi_zero]
  have h2 : f (Ideal.span {a}) = 0 := by
    simp only [hf]
    rw [if_pos dvd_rfl]
    have : chi (Real.log (Ideal.absNorm (Ideal.span {a}) : ℝ) / Real.log T) = 0 := by
      apply chi_eq_zero_of_one_le_abs
      rw [Ideal.absNorm_span_singleton]
      have hle : Real.log T ≤ Real.log ((Algebra.norm ℤ a).natAbs : ℝ) :=
        Real.log_le_log (by linarith) hN
      rw [abs_of_nonneg (div_nonneg (hlogT.le.trans hle) hlogT.le)]
      exact (one_le_div hlogT).mpr hle
    rw [this, mul_zero]
  rw [h1, h2]
  ring

/-- Elements of an NL-compatible domain of norm `≤ X` lie in a box of side `(X/C)^{1/n}`. -/
theorem mem_boxSet_of_norm_le {C : ℝ} (hC : 0 < C) {a : 𝓞 K}
    (hNL : C * (R7B.lengthB K a : ℝ) ^ Module.finrank ℚ K ≤ ((Algebra.norm ℤ a).natAbs : ℝ))
    {X : ℝ} (hX : ((Algebra.norm ℤ a).natAbs : ℝ) ≤ X) :
    a ∈ R7B.boxSet K ⌊(X / C) ^ ((Module.finrank ℚ K : ℝ)⁻¹)⌋₊ := by
  set n := Module.finrank ℚ K with hn
  have hn0 : n ≠ 0 := Module.finrank_pos.ne'
  apply R7B.mem_boxSet_of_lengthB
  apply Nat.le_floor
  have h1 : ((R7B.lengthB K a : ℝ) ^ n) ≤ X / C := by
    rw [le_div_iff₀ hC]; linarith
  have h2 := Real.rpow_le_rpow (by positivity) h1 (inv_nonneg.mpr (Nat.cast_nonneg n))
  rwa [Real.pow_rpow_inv_natCast (Nat.cast_nonneg _) hn0] at h2

/-- Counting bound for the small-norm part of an NL-compatible domain. -/
theorem ncard_small_le {C : ℝ} (hC : 0 < C) (D : Set (𝓞 K))
    (hNL : ∀ α ∈ D, C * (R7B.lengthB K α : ℝ) ^ Module.finrank ℚ K ≤
      ((Algebra.norm ℤ α).natAbs : ℝ)) {X : ℝ} (hX : 0 ≤ X) (E : Set (𝓞 K))
    (hE : ∀ a ∈ E, a ∈ D ∧ ((Algebra.norm ℤ a).natAbs : ℝ) ≤ X) :
    (E.ncard : ℝ) ≤ 3 ^ Module.finrank ℚ K * (X / C + 1) := by
  set n := Module.finrank ℚ K with hn
  have hn0 : n ≠ 0 := Module.finrank_pos.ne'
  set y : ℝ := (X / C) ^ ((n : ℝ)⁻¹) with hy
  have hy0 : 0 ≤ y := by positivity
  have hsub : E ⊆ R7B.boxSet K ⌊y⌋₊ := fun a ha =>
    mem_boxSet_of_norm_le K hC (hNL a (hE a ha).1) (hE a ha).2
  have h1 : (E.ncard : ℝ) ≤ ((2 * ⌊y⌋₊ + 1) ^ n : ℕ) := by
    have hfin : (R7B.boxSet K ⌊y⌋₊).Finite :=
      (Finset.finite_toSet (R7B.boxFin K ⌊y⌋₊)).subset fun x hx => mem_boxFin_of_coord K hx
    have := (Set.ncard_le_ncard hsub hfin).trans (ncard_boxSet_le K ⌊y⌋₊)
    exact_mod_cast this
  have h2 : (((2 * ⌊y⌋₊ + 1) ^ n : ℕ) : ℝ) ≤ (2 * y + 1) ^ n := by
    push_cast
    exact pow_le_pow_left₀ (by positivity) (by linarith [Nat.floor_le hy0]) n
  have hyn : y ^ n = X / C := Real.rpow_inv_natCast_pow (by positivity) hn0
  have h3 : (2 * y + 1) ^ n ≤ 3 ^ n * (X / C + 1) := by
    rcases le_or_gt y 1 with hy1 | hy1
    · calc (2 * y + 1) ^ n ≤ 3 ^ n := pow_le_pow_left₀ (by positivity) (by linarith) n
        _ ≤ 3 ^ n * (X / C + 1) := by
          have : 0 ≤ X / C := by positivity
          nlinarith [pow_pos (by norm_num : (0 : ℝ) < 3) n]
    · calc (2 * y + 1) ^ n ≤ (3 * y) ^ n := pow_le_pow_left₀ (by positivity) (by linarith) n
        _ = 3 ^ n * (X / C) := by rw [mul_pow, hyn]
        _ ≤ 3 ^ n * (X / C + 1) := by nlinarith [pow_pos (by norm_num : (0 : ℝ) < 3) n]
  linarith

end Lemmas

/-! ## Asymptotic inputs -/

theorem eventually_log_le_rpow {e : ℝ} (he1 : e < 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M → Real.log M ≤ ε * (M : ℝ) ^ (1 - e) := by
  have h := (isLittleO_log_rpow_atTop (by linarith : (0 : ℝ) < 1 - e)).bound hε
  have h' := (tendsto_natCast_atTop_atTop (R := ℝ)).eventually
    (h.and (eventually_ge_atTop (1 : ℝ)))
  obtain ⟨M₀, hM₀⟩ := eventually_atTop.1 h'
  refine ⟨M₀, fun M hM => ?_⟩
  obtain ⟨h1, h2⟩ := hM₀ M hM
  have hlog : 0 ≤ Real.log M := Real.log_nonneg h2
  rw [Real.norm_of_nonneg hlog, Real.norm_of_nonneg (by positivity)] at h1
  exact h1

theorem eventually_logpow_le {a : ℝ} (ha : 0 ≤ a) (k : ℕ) {γ : ℝ} (hγ : 0 < γ) :
    ∃ N₁ : ℕ, ∀ N : ℕ, N₁ ≤ N → (a * Real.log N) ^ k ≤ γ * N := by
  have hε : 0 < γ / (a ^ k + 1) := by positivity
  have h := (Real.isLittleO_pow_log_id_atTop (n := k)).bound hε
  have h' := (tendsto_natCast_atTop_atTop (R := ℝ)).eventually
    (h.and (eventually_ge_atTop (1 : ℝ)))
  obtain ⟨N₁, hN₁⟩ := eventually_atTop.1 h'
  refine ⟨N₁, fun N hN => ?_⟩
  obtain ⟨h1, h2⟩ := hN₁ N hN
  have hlog : 0 ≤ Real.log N := Real.log_nonneg h2
  have hN0 : (0 : ℝ) ≤ N := by positivity
  rw [Real.norm_of_nonneg (pow_nonneg hlog k), id, Real.norm_of_nonneg hN0] at h1
  rw [mul_pow]
  have hak : a ^ k ≤ a ^ k + 1 := by linarith
  have hak0 : 0 ≤ a ^ k := pow_nonneg ha k
  calc a ^ k * Real.log N ^ k ≤ (a ^ k + 1) * (γ / (a ^ k + 1) * N) :=
        mul_le_mul hak h1 (pow_nonneg hlog k) (by positivity)
    _ = γ * N := by field_simp

/-! ## The reduction -/

set_option maxHeartbeats 4000000 in
theorem gap_KMM_MajorantOK_of_PR (gPR : Gap_KMM_MajorantPR) : Gap_KMM_MajorantOK := by
  intro K _ _ D hD hNL m s hinj δ hδ C
  classical
  obtain ⟨κ, hκ, hPR⟩ := gPR K
  obtain ⟨e, he0, he1, hPRs⟩ := hPR m s hinj
  obtain ⟨c₁, hc₁, M₁, hPC⟩ := R7B.gap_KMM_PrimeCount_proved K D hD hNL
  obtain ⟨Cn, hCn, hNLb⟩ := hNL
  set n := Module.finrank ℚ K with hndef
  have hn1 : 1 ≤ n := Module.finrank_pos
  set C' : ℕ := C + 4 with hC'
  have hcχ := cChi_pos
  refine ⟨δ * c₁ * κ * e / (4 * cChi * (4 * (C' : ℝ)) ^ n), by positivity, ?_⟩
  intro η hη γ hγ Q hQ
  obtain ⟨w₀, hw₀⟩ := hPRs η hη
  obtain ⟨N₀, hN₀⟩ := hw₀ w₀ le_rfl
  set W : ℕ := primorial w₀ with hWdef
  have hW : 0 < W := primorial_pos w₀
  have hW1 : (1 : ℝ) ≤ W := by exact_mod_cast hW
  -- smallness threshold
  obtain ⟨N₁, hN₁⟩ := eventually_logpow_le (a := κ / cChi) (by positivity) (m + 2) hγ
  -- exceptional-set threshold
  set K₂ : ℝ := 3 ^ n * ((4 * (C' : ℝ)) ^ e / Cn + (W : ℝ) ^ n / Cn + 1) with hK₂
  have hK₂0 : 0 < K₂ := by positivity
  obtain ⟨M₂, hM₂⟩ := eventually_log_le_rpow he1 (ε := δ * c₁ / (2 * K₂)) (by positivity)
  refine ⟨M₁ + M₂ + W * W + W * (N₀ + Q + N₁ + 2) + 3, fun M hM A hA hdens => ?_⟩
  have hMM₁ : M₁ ≤ M := by omega
  have hMM₂ : M₂ ≤ M := by omega
  have hMWW : W * W ≤ M := by omega
  have hMW : W ≤ M := le_trans (Nat.le_mul_of_pos_left W hW) hMWW
  have hMWN : W * (N₀ + Q + N₁ + 2) ≤ M := by omega
  have hM3 : 3 ≤ M := by omega
  have hMr : (3 : ℝ) ≤ M := by exact_mod_cast hM3
  have hM0 : (0 : ℝ) < M := by linarith
  have hlogM : 0 < Real.log M := Real.log_pos (by linarith)
  -- box side, prime modulus
  set L : ℕ := M / W + 1 with hL
  have hLW : N₀ + Q + N₁ + 2 ≤ M / W := (Nat.le_div_iff_mul_le hW).mpr (by linarith [hMWN])
  have hC'pos : 0 < C' := by omega
  obtain ⟨N, hNp, hNlt, hNle⟩ := Nat.exists_prime_lt_and_le_two_mul (C' * L)
    (by positivity)
  have hLN : L ≤ C' * L := Nat.le_mul_of_pos_left L hC'pos
  have hNN₀ : N₀ ≤ N := by omega
  have hNQ : Q < N := by omega
  have hNN₁ : N₁ ≤ N := by omega
  have hN2 : 2 ≤ N := hNp.two_le
  have hCL : C * L < N := lt_of_le_of_lt (Nat.mul_le_mul_right L (by omega)) hNlt
  have h4L : 4 * L < N := lt_of_le_of_lt (Nat.mul_le_mul_right L (by omega)) hNlt
  have hLN4 : L ≤ N / 4 := (Nat.le_div_iff_mul_le (by norm_num)).mpr (by linarith)
  have hNr : (2 : ℝ) ≤ N := by exact_mod_cast hN2
  -- the truncation level
  set T : ℝ := (N : ℝ) ^ e with hT
  have hT1 : 1 < T := Real.one_lt_rpow (by linarith) he0
  have hlogT : 0 < Real.log T := Real.log_pos hT1
  have hlogTe : Real.log T = e * Real.log N := Real.log_rpow (by linarith) e
  -- `W L ≤ 2 M` and `M < W N`
  have hWL : (W : ℝ) * L ≤ 2 * M := by
    have : W * L ≤ 2 * M := by
      rw [hL, Nat.mul_add, Nat.mul_one]
      have h1 := Nat.mul_div_le M W
      have h2 := Nat.div_mul_le_self M W
      have h3 : W * (M / W) = M / W * W := Nat.mul_comm _ _
      omega
    exact_mod_cast this
  have hMWNlt : (M : ℝ) < W * N := by
    have h1 : M < W * (M / W + 1) := Nat.lt_mul_div_succ M hW
    have h2 : W * L ≤ W * N := Nat.mul_le_mul_left W (by omega)
    exact_mod_cast lt_of_lt_of_le h1 h2
  have hNle' : (N : ℝ) ≤ 4 * C' * M := by
    have h1 : (N : ℝ) ≤ 2 * (C' * L) := by exact_mod_cast hNle
    have h2 : (L : ℝ) ≤ 2 * M := by
      have : L ≤ 2 * M := by
        have := Nat.div_le_self M W
        omega
      exact_mod_cast this
    have : (0 : ℝ) ≤ C' := by positivity
    nlinarith
  -- the exceptional set
  have hAfin : A.Finite := (R7B.finite_primeSet_inter K D M).subset hA
  set X : ℝ := max T ((W : ℝ) ^ n) with hX
  set A' : Set (𝓞 K) := {a ∈ A | X < ((Algebra.norm ℤ a).natAbs : ℝ)} with hA'
  set E : Set (𝓞 K) := {a ∈ A | ((Algebra.norm ℤ a).natAbs : ℝ) ≤ X} with hE
  have hA'fin : A'.Finite := hAfin.subset fun a ha => ha.1
  have hEfin : E.Finite := hAfin.subset fun a ha => ha.1
  have hAsplit : (A.ncard : ℝ) ≤ A'.ncard + E.ncard := by
    have : A ⊆ A' ∪ E := by
      intro a ha
      rcases lt_or_ge X ((Algebra.norm ℤ a).natAbs : ℝ) with h | h
      · exact Or.inl ⟨ha, h⟩
      · exact Or.inr ⟨ha, h⟩
    have h1 := (Set.ncard_le_ncard this (hA'fin.union hEfin)).trans
      (Set.ncard_union_le A' E)
    exact_mod_cast h1
  have hX0 : 0 ≤ X := le_trans (by positivity) (le_max_right _ _)
  have hEcard : (E.ncard : ℝ) ≤ 3 ^ n * (X / Cn + 1) :=
    ncard_small_le K hCn D hNLb hX0 E fun a ha => ⟨(hA ha.1).1.2, ha.2⟩
  have hTle : T ≤ (4 * (C' : ℝ)) ^ e * (M : ℝ) ^ e := by
    rw [← Real.mul_rpow (by positivity) (by positivity), hT]
    exact Real.rpow_le_rpow (by positivity) (by linarith) he0.le
  have hMe : (1 : ℝ) ≤ (M : ℝ) ^ e := Real.one_le_rpow (by linarith) he0.le
  have hEcard' : (E.ncard : ℝ) ≤ K₂ * (M : ℝ) ^ e := by
    have hXle : X ≤ T + (W : ℝ) ^ n := max_le (by linarith [pow_nonneg (Nat.cast_nonneg (α := ℝ) W) n])
      (by linarith [hT1])
    have hCe : 0 ≤ (4 * (C' : ℝ)) ^ e := by positivity
    have hWn : 0 ≤ (W : ℝ) ^ n / Cn := by positivity
    calc (E.ncard : ℝ) ≤ 3 ^ n * (X / Cn + 1) := hEcard
      _ ≤ 3 ^ n * (((4 * (C' : ℝ)) ^ e * (M : ℝ) ^ e + (W : ℝ) ^ n) / Cn + 1) := by
          gcongr; linarith
      _ = 3 ^ n * ((4 * (C' : ℝ)) ^ e / Cn * (M : ℝ) ^ e + (W : ℝ) ^ n / Cn + 1) := by
          ring
      _ ≤ 3 ^ n * ((4 * (C' : ℝ)) ^ e / Cn * (M : ℝ) ^ e + (W : ℝ) ^ n / Cn * (M : ℝ) ^ e +
            1 * (M : ℝ) ^ e) := by
          gcongr
          · nlinarith
          · linarith
      _ = K₂ * (M : ℝ) ^ e := by rw [hK₂]; ring
  -- lower bound for `#A`
  have hP := hPC M hMM₁
  have hlogM2 := hM₂ M hMM₂
  have hMn : (M : ℝ) ≤ (M : ℝ) ^ n := by
    calc (M : ℝ) = (M : ℝ) ^ 1 := (pow_one _).symm
      _ ≤ (M : ℝ) ^ n := pow_le_pow_right₀ (by linarith) hn1
  have hMe1 : (M : ℝ) ^ e * (M : ℝ) ^ (1 - e) = M := by
    rw [← Real.rpow_add hM0]; simp
  have hEsmall : (E.ncard : ℝ) * (2 * Real.log M) ≤ δ * c₁ * (M : ℝ) ^ n := by
    calc (E.ncard : ℝ) * (2 * Real.log M) ≤ K₂ * (M : ℝ) ^ e *
          (2 * (δ * c₁ / (2 * K₂) * (M : ℝ) ^ (1 - e))) := by
          gcongr
      _ = δ * c₁ * ((M : ℝ) ^ e * (M : ℝ) ^ (1 - e)) := by field_simp
      _ = δ * c₁ * M := by rw [hMe1]
      _ ≤ δ * c₁ * (M : ℝ) ^ n := by gcongr
  set Z : ℝ := δ * c₁ * (M : ℝ) ^ n / (2 * Real.log M) with hZ
  have hZ0 : 0 < Z := by positivity
  have hA'card : Z ≤ A'.ncard := by
    have h1 : δ * (c₁ * (M : ℝ) ^ n / Real.log M) ≤ A.ncard :=
      le_trans (mul_le_mul_of_nonneg_left hP hδ.le) hdens
    have h2 : (E.ncard : ℝ) ≤ Z := by
      rw [hZ, le_div_iff₀ (by positivity)]; linarith
    have h3 : δ * (c₁ * (M : ℝ) ^ n / Real.log M) = 2 * Z := by
      rw [hZ]; field_simp
    linarith
  -- pigeonhole on unit classes mod `W`
  haveI := Ideal.finiteQuotientOfFreeOfNeBot _ (span_natCast_ne_bot K hW)
  letI : Fintype (𝓞 K ⧸ Ideal.span {((W : ℕ) : 𝓞 K)}) := Fintype.ofFinite _
  set ρ : 𝓞 K →+* 𝓞 K ⧸ Ideal.span {((W : ℕ) : 𝓞 K)} := Ideal.Quotient.mk _ with hρ
  set tU : Finset (𝓞 K ⧸ Ideal.span {((W : ℕ) : 𝓞 K)}) :=
    (Finset.univ : Finset (𝓞 K ⧸ Ideal.span {((W : ℕ) : 𝓞 K)})ˣ).image Units.val with htU
  have htU_le : (tU.card : ℝ) ≤ R7B.totientK K W := by
    have : tU.card ≤ R7B.totientK K W := by
      unfold R7B.totientK
      rw [Nat.card_eq_fintype_card]
      exact Finset.card_image_le.trans (by rw [Finset.card_univ])
    exact_mod_cast this
  have htU_ne : tU.Nonempty := ⟨1, Finset.mem_image.mpr ⟨1, Finset.mem_univ _, rfl⟩⟩
  have htU_pos : (0 : ℝ) < tU.card := by exact_mod_cast htU_ne.card_pos
  have hcopA' : ∀ a ∈ A', IsCoprime a (W : 𝓞 K) := by
    intro a ha
    apply isCoprime_of_norm_gt K (hA ha.1).1.1 hW
    have h1 : ((W ^ n : ℕ) : ℝ) < ((Algebra.norm ℤ a).natAbs : ℝ) := by
      push_cast; exact lt_of_le_of_lt (le_max_right _ _) ha.2
    exact_mod_cast h1
  have hmaps : ∀ a ∈ hA'fin.toFinset, ρ a ∈ tU := by
    intro a ha
    rw [Set.Finite.mem_toFinset] at ha
    obtain ⟨u, v, huv⟩ := hcopA' a ha
    have hu : ρ u * ρ a = 1 := by
      have : ρ (u * a + v * (W : 𝓞 K)) = 1 := by rw [huv, map_one]
      rwa [map_add, map_mul, map_mul, show ρ (W : 𝓞 K) = 0 from
        Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton_self _), mul_zero,
        add_zero] at this
    exact Finset.mem_image.mpr ⟨(IsUnit.of_mul_eq_one (ρ u) (by rwa [mul_comm])).unit,
      Finset.mem_univ _, rfl⟩
  have hb : tU.card • ((A'.ncard : ℝ) / tU.card) ≤ (hA'fin.toFinset.card : ℝ) := by
    rw [nsmul_eq_mul, mul_div_cancel₀ _ htU_pos.ne', ← Set.ncard_eq_toFinset_card A' hA'fin]
  obtain ⟨y, -, hy⟩ := Finset.exists_le_card_fiber_of_nsmul_le_card_of_maps_to hmaps htU_ne hb
  set F := {x ∈ hA'fin.toFinset | ρ x = y} with hF
  have hFpos : (0 : ℝ) < F.card := by
    have : (0 : ℝ) < (A'.ncard : ℝ) / tU.card := div_pos (lt_of_lt_of_le hZ0 hA'card) htU_pos
    linarith
  obtain ⟨a₀, ha₀⟩ : F.Nonempty := Finset.card_pos.mp (by exact_mod_cast hFpos)
  have ha₀' := Finset.mem_filter.mp ha₀
  have ha₀A' : a₀ ∈ A' := (Set.Finite.mem_toFinset _).mp ha₀'.1
  -- the representative `b` with coordinates in `[0, W)`
  set b : 𝓞 K := (RingOfIntegers.basis K).equivFun.symm
    (fun i => R7B.coord K a₀ i % (W : ℤ)) with hbdef
  set q : 𝓞 K := (RingOfIntegers.basis K).equivFun.symm
    (fun i => R7B.coord K a₀ i / (W : ℤ)) with hqdef
  have hWz : (0 : ℤ) < W := by exact_mod_cast hW
  have ha₀bq : a₀ = (W : 𝓞 K) * q + b := by
    apply eq_of_coord_eq
    intro i
    rw [coord_add, coord_natCast_mul, coord_symm, coord_symm]
    linarith [Int.mul_ediv_add_emod (R7B.coord K a₀ i) (W : ℤ)]
  have hbcoord : ∀ i, 0 ≤ R7B.coord K b i ∧ R7B.coord K b i < W := fun i => by
    rw [coord_symm]
    exact ⟨Int.emod_nonneg _ hWz.ne', Int.emod_lt_of_pos _ hWz⟩
  have hbcop : IsCoprime b (W : 𝓞 K) := by
    have h := (hcopA' a₀ ha₀A').add_mul_left_left (-q)
    have : a₀ + (W : 𝓞 K) * -q = b := by rw [ha₀bq]; ring
    rwa [this] at h
  -- the set `B`
  set B : Finset (𝓞 K) := (R7B.boxFin K L).filter (fun x => (W : 𝓞 K) * x + b ∈ A') with hB
  have hBsub : B ⊆ R7B.boxFin K L := Finset.filter_subset _ _
  have hBA : ∀ x ∈ B, (W : 𝓞 K) * x + b ∈ A := fun x hx => (Finset.mem_filter.mp hx).2.1
  have hFB : F ⊆ B.image (fun x => (W : 𝓞 K) * x + b) := by
    intro a ha
    have ha' := Finset.mem_filter.mp ha
    have haA' : a ∈ A' := (Set.Finite.mem_toFinset _).mp ha'.1
    have hdvd : (W : 𝓞 K) ∣ a - a₀ := by
      rw [← Ideal.mem_span_singleton, ← Ideal.Quotient.eq]
      exact ha'.2.trans ha₀'.2.symm
    obtain ⟨z, hz⟩ := hdvd
    have hab : a = (W : 𝓞 K) * (z + q) + b := by
      rw [mul_add, ← hz, add_assoc, ← ha₀bq]; ring
    refine Finset.mem_image.mpr ⟨z + q, Finset.mem_filter.mpr ⟨?_, by rw [← hab]; exact haA'⟩,
      hab.symm⟩
    apply mem_boxFin_of_coord
    intro i
    have hc : R7B.coord K a i = W * R7B.coord K (z + q) i + R7B.coord K b i := by
      conv_lhs => rw [hab]
      rw [coord_add, coord_natCast_mul]
    have hbox : |R7B.coord K a i| ≤ M := (hA haA'.1).2 i
    obtain ⟨hb0, hbW⟩ := hbcoord i
    have hdiv1 : (W : ℤ) * ((M / W : ℕ) : ℤ) ≤ M := by exact_mod_cast Nat.mul_div_le M W
    have hdiv2 : (M : ℤ) < W * ((M / W : ℕ) + 1 : ℤ) := by exact_mod_cast Nat.lt_mul_div_succ M hW
    rw [abs_le] at hbox ⊢
    set cz := R7B.coord K (z + q) i
    have hLz : ((L : ℕ) : ℤ) = ((M / W : ℕ) : ℤ) + 1 := by rw [hL]; push_cast; ring
    rw [hLz]
    constructor
    · by_contra hcon
      push Not at hcon
      have : cz ≤ -((M / W : ℕ) : ℤ) - 2 := by linarith
      nlinarith
    · by_contra hcon
      push Not at hcon
      have : (M / W : ℕ) + 2 ≤ cz := by linarith
      nlinarith
  have hFcard : (F.card : ℝ) ≤ B.card := by
    exact_mod_cast (Finset.card_le_card hFB).trans Finset.card_image_le
  -- the ring `R = 𝓞_K / N`
  haveI := Ideal.finiteQuotientOfFreeOfNeBot _ (span_natCast_ne_bot K hNp.pos)
  set R := 𝓞 K ⧸ Ideal.span {((N : ℕ) : 𝓞 K)} with hRdef
  letI : Fintype R := Fintype.ofFinite R
  set π : 𝓞 K →+* R := Ideal.Quotient.mk _ with hπ
  have hker : ∀ x : 𝓞 K, π x = 0 ↔ (N : 𝓞 K) ∣ x := fun x => by
    rw [hπ, Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton]
  have hcardR : (Fintype.card R : ℝ) = (N : ℝ) ^ n := by
    rw [← Nat.card_eq_fintype_card, hRdef, natCard_quot]
    push_cast; rfl
  -- injectivity of `π` on boxes of total side `< N`
  have hπinj : ∀ {L₁ L₂ : ℕ}, L₁ + L₂ < N → ∀ x y : 𝓞 K, (∀ i, |R7B.coord K x i| ≤ L₁) →
      (∀ i, |R7B.coord K y i| ≤ L₂) → π x = π y → x = y := by
    intro L₁ L₂ hL12 x y hx hy hxy
    have h0 : π (x - y) = 0 := by rw [map_sub, hxy, sub_self]
    have := eq_zero_of_dvd_of_coord_lt K ((hker _).mp h0) fun i => by
      rw [coord_sub]
      have := abs_sub (R7B.coord K x i) (R7B.coord K y i)
      have h1 := hx i
      have h2 := hy i
      have : ((L₁ : ℤ) + L₂ : ℤ) < N := by exact_mod_cast hL12
      linarith
    exact sub_eq_zero.mp this
  -- values of `ν` on `π(B)`
  set ν : R → ℝ := okMajorant K π N W b κ T with hν
  set V : ℝ := κ * (R7B.totientK K W : ℝ) * Real.log T / ((W : ℝ) ^ n * cChi) with hV
  have hΦpos : (0 : ℝ) < R7B.totientK K W := by exact_mod_cast totientK_pos K hW
  have hΦle : (R7B.totientK K W : ℝ) ≤ (W : ℝ) ^ n := by exact_mod_cast totientK_le K hW
  have hV0 : 0 ≤ V := by positivity
  have hcoordL : ∀ x ∈ B, ∀ i, |R7B.coord K x i| ≤ L := fun x hx i =>
    abs_coord_le_of_mem_boxFin K (hBsub hx) i
  have hνB : ∀ x ∈ B, ν (π x) = V := by
    intro x hx
    have hex : ∃ x' ∈ R7B.boxSet K (N / 4), π x' = π x :=
      ⟨x, fun i => le_trans (hcoordL x hx i) (by exact_mod_cast hLN4), rfl⟩
    have hch : hex.choose = x := by
      obtain ⟨hmem, hπx⟩ := hex.choose_spec
      exact hπinj (L₁ := N / 4) (L₂ := L) (by omega) _ _ hmem (hcoordL x hx) hπx
    have hval : R7B.vonMangoldtR K chi T ((W : 𝓞 K) * x + b) = Real.log T := by
      have hmemA' := (Finset.mem_filter.mp hx).2
      apply vonMangoldtR_prime K (hA hmemA'.1).1.1 hT1
      exact le_trans (le_max_left _ _) hmemA'.2.le
    simp only [hν, okMajorant]
    rw [dif_pos hex, hch, hval, hV]
    try rw [← hndef]
    field_simp
  have hπinjB : Set.InjOn π (B : Set (𝓞 K)) := fun x hx y hy hxy =>
    hπinj (L₁ := L) (L₂ := L) (by omega) x y (hcoordL x hx) (hcoordL y hy) hxy
  have hν0 : ∀ r, 0 ≤ ν r := by
    intro r
    simp only [hν, okMajorant]
    split_ifs
    · have : (0 : ℝ) ≤ κ * (R7B.totientK K W : ℝ) /
          ((W : ℝ) ^ Module.finrank ℚ K * cChi * Real.log T) := by positivity
      positivity
    · norm_num
  have hcardR0 : (0 : ℝ) < Fintype.card R := by
    rw [hcardR]; positivity
  have hsumB : ∀ g : ℝ → ℝ, ∑ r, (if r ∈ B.image π then g (ν r) else 0) = B.card * g V := by
    intro g
    rw [Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_image hπinjB]
    rw [Finset.sum_congr rfl fun x hx => by rw [hνB x hx], Finset.sum_const, nsmul_eq_mul]
  refine ⟨W, N, L, b, R, inferInstance, inferInstance, Classical.decEq R, π, ν, B, hW,
    (((Nat.Prime.coprime_iff_not_dvd hNp).mpr
      fun h => absurd (Nat.le_of_dvd hQ h) (by omega))), hCL, hker, hν0, ?_, hBsub, hBA, ?_, ?_⟩
  · -- pseudorandomness
    exact hN₀ N hNN₀ hNp b hbcop R π Ideal.Quotient.mk_surjective hker
  · -- the mean
    rw [Finset.expect_eq_sum_div_card, Finset.card_univ]
    have := hsumB id
    simp only [id] at this
    rw [this, le_div_iff₀ hcardR0, hcardR]
    -- `B.card * V ≥ (Z / Φ) * V`
    have hBΦ : Z / R7B.totientK K W ≤ B.card := by
      calc Z / R7B.totientK K W ≤ (A'.ncard : ℝ) / tU.card :=
            div_le_div₀ (by positivity) hA'card htU_pos htU_le
        _ ≤ F.card := by
            have := hy
            simp only [hF] at this ⊢
            exact_mod_cast this
        _ ≤ B.card := hFcard
    have hlogN : Real.log M / 2 ≤ Real.log N := by
      have h1 : Real.log M < Real.log W + Real.log N := by
        rw [← Real.log_mul (by positivity) (by positivity)]
        exact Real.log_lt_log hM0 hMWNlt
      have h2 : 2 * Real.log W ≤ Real.log M := by
        have h3 : ((W : ℝ) * W) ≤ M := by exact_mod_cast hMWW
        have h4 := Real.log_le_log (by positivity) h3
        rw [Real.log_mul (by positivity) (by positivity)] at h4
        linarith
      linarith
    have hWN : ((W : ℝ) * N) ^ n ≤ (4 * C' * M) ^ n := by
      apply pow_le_pow_left₀ (by positivity)
      have h1 : (N : ℝ) ≤ 2 * (C' * L) := by exact_mod_cast hNle
      have : (0 : ℝ) ≤ C' := by positivity
      calc (W : ℝ) * N ≤ W * (2 * (C' * L)) := by gcongr
        _ = 2 * C' * (W * L) := by ring
        _ ≤ 2 * C' * (2 * M) := by gcongr
        _ = 4 * C' * M := by ring
    -- assemble
    have hgoal : δ * c₁ * κ * e / (4 * cChi * (4 * (C' : ℝ)) ^ n) * (N : ℝ) ^ n ≤
        Z / R7B.totientK K W * V := by
      rw [hZ, hV, hlogTe]
      have hNn : (N : ℝ) ^ n * (W : ℝ) ^ n ≤ (4 * C') ^ n * (M : ℝ) ^ n := by
        rw [← mul_pow, ← mul_pow, mul_comm (N : ℝ)]; exact hWN
      have hcχ0 := hcχ
      have hNpos : (0 : ℝ) < (N : ℝ) ^ n := by positivity
      have hWpos : (0 : ℝ) < (W : ℝ) ^ n := by positivity
      have h4C : (0 : ℝ) < (4 * (C' : ℝ)) ^ n := by positivity
      rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
      field_simp
      have key : (N : ℝ) ^ n * (W : ℝ) ^ n * Real.log M ≤
          (4 * C') ^ n * (M : ℝ) ^ n * (2 * Real.log N) := by
        calc (N : ℝ) ^ n * (W : ℝ) ^ n * Real.log M ≤ (4 * C') ^ n * (M : ℝ) ^ n * Real.log M :=
              by gcongr
          _ ≤ (4 * C') ^ n * (M : ℝ) ^ n * (2 * Real.log N) := by gcongr; linarith
      have hpos : 0 ≤ δ * c₁ * κ * e := by positivity
      nlinarith [mul_le_mul_of_nonneg_left key hpos]
    calc δ * c₁ * κ * e / (4 * cChi * (4 * (C' : ℝ)) ^ n) * (N : ℝ) ^ n ≤
          Z / R7B.totientK K W * V := hgoal
      _ ≤ B.card * V := mul_le_mul_of_nonneg_right hBΦ hV0
  · -- smallness
    rw [Finset.expect_eq_sum_div_card, Finset.card_univ, hsumB (fun t => t ^ (m + 2)),
      div_le_iff₀ hcardR0]
    have hBR : (B.card : ℝ) ≤ Fintype.card R := by
      have : (B.image π).card ≤ Fintype.card R := Finset.card_le_univ _
      rw [Finset.card_image_of_injOn hπinjB] at this
      exact_mod_cast this
    have hVle : V ≤ κ / cChi * Real.log N := by
      rw [hV, hlogTe]
      have hlogN0 : 0 ≤ Real.log N := Real.log_nonneg (by linarith)
      rw [div_le_iff₀ (by positivity)]
      have : κ * R7B.totientK K W * (e * Real.log N) ≤ κ * (W : ℝ) ^ n * Real.log N := by
        have h1 : e * Real.log N ≤ Real.log N := by nlinarith
        calc κ * R7B.totientK K W * (e * Real.log N) ≤ κ * (W : ℝ) ^ n * (e * Real.log N) := by
              gcongr
          _ ≤ κ * (W : ℝ) ^ n * Real.log N := by gcongr
      calc κ * R7B.totientK K W * (e * Real.log N) ≤ κ * (W : ℝ) ^ n * Real.log N := this
        _ = κ / cChi * Real.log N * ((W : ℝ) ^ n * cChi) := by field_simp
    have hVm : V ^ (m + 2) ≤ γ * N := le_trans (pow_le_pow_left₀ hV0 hVle _) (hN₁ N hNN₁)
    have hNn : (N : ℝ) ≤ Fintype.card R := by
      rw [hcardR]
      calc (N : ℝ) = (N : ℝ) ^ 1 := (pow_one _).symm
        _ ≤ (N : ℝ) ^ n := pow_le_pow_right₀ (by linarith) hn1
    calc (B.card : ℝ) * V ^ (m + 2) ≤ Fintype.card R * (γ * N) :=
          mul_le_mul hBR hVm (by positivity) (by positivity)
      _ ≤ Fintype.card R * (γ * Fintype.card R) := by gcongr
      _ = γ * Fintype.card R * Fintype.card R := by ring

end R8B
end H10NumberFields
