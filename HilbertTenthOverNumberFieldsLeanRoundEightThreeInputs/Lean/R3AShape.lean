import Mathproof.H10NumberFields.R2DProp313
import Mathproof.H10NumberFields.L4Section4
import Mathproof.H10NumberFields.R2CPrelims

/-!
# the admissible shape is Diophantine; K1 restatement of `Sec3Setup`

**Proved here (standard axioms).**
* `strongAdm_dioph gR gSi` : the strong admissibility shape of §3.3 (`T ∉ Θ`, totally positive,
  prescribed poles on `S_p` and the deeper poles on `S`) is Diophantine over `K`, from Rumely's
  valuation rings and Siegel's four squares. This is the sentence of arXiv 2612.08971 p. 20:
  "The pole conditions are Diophantine through fixed valuation rings [Rum80, §3], and total
  positivity through non-zero sums of four squares [Sie21]."
* `codedSet_and_dioph` : adding a Diophantine condition on the parameter to a coded relation.

**K1 finding (BRIEF2), restated in this file.** `R2D.Sec3Setup.C_lower` asks `C(P₁,P₂;T)` for
*every* strongly admissible `T` whose contacts are good. Definition 3.11 has a fixed number
`|Θ|` of rows, one row succeeding at the places above one contact, and the paper only proves the
witness clause for the parameters `s + u` of Lemma 3.9, which have at most `|Θ|` contacts
(p. 19–21: "each has at most `|Θ|` contact primes"; "At most `|Θ|` rows are needed for each
parameter"). The paper does not prove `R2D.Sec3Setup.C_lower` as stated. `Sec3Setup'` adds the
hypothesis `BoundedContacts M T` (at most `|Θ|` contact primes) to `C_lower`, and `witness'`
reproves Lemma 3.9 + the witness half of Prop 3.13 with the bound (`s + u` has at most `|Θ|`
contacts, since each contact is the prime of one numerator `β + kD(u - θ)`).
`gap_Sec3Setup'_of_old` shows the new gap is implied by the old one.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R3A

open NumberField IsDedekindDomain Manin72Full.Dioph MvPolynomial

/-! ## General Diophantine helpers over a field -/

section General

variable {K : Type} [Field K]

theorem diophPred_ne_zero {α : Type} {f : (α → K) → K} (hf : IsPolyFun f) :
    DiophPred (fun v => f v ≠ 0) := by
  have h1 : DiophPred (fun w : α ⊕ Unit → K => f (w ∘ Sum.inl) * w (Sum.inr ()) = 1) :=
    DiophPred.eq (hf.comp_inl.mul (IsPolyFun.var _)) (IsPolyFun.const 1)
  refine DiophPred.congr (fun v => ?_) (DiophPred.exists_ (β := Unit) h1)
  simp only [Sum.elim_comp_inl, Sum.elim_inr]
  constructor
  · rintro ⟨u, hu⟩ h0
    rw [h0, zero_mul] at hu
    exact zero_ne_one hu
  · intro h
    exact ⟨fun _ => (f v)⁻¹, mul_inv_cancel₀ h⟩

theorem diophPred_finset_forall {α ι : Type} (s : Finset ι) (P : ι → (α → K) → Prop)
    (hP : ∀ i ∈ s, DiophPred (P i)) : DiophPred (fun v => ∀ i ∈ s, P i v) := by
  classical
  induction s using Finset.induction_on with
  | empty => exact DiophPred.congr (fun v => by simp) DiophPred.true_
  | insert a s ha ih =>
    have h1 := (hP a (Finset.mem_insert_self a s)).and
      (ih fun i hi => hP i (Finset.mem_insert_of_mem hi))
    refine DiophPred.congr (fun v => ?_) h1
    simp [Finset.forall_mem_insert]

end General

/-! ## Valuations -/

section Ord

variable {K : Type} [Field K] [NumberField K]

theorem ord_one (v : HeightOneSpectrum (𝓞 K)) : ord K v (1 : K) = 0 := by
  simp [ord]

theorem ord_inv (v : HeightOneSpectrum (𝓞 K)) {y : K} (hy : y ≠ 0) :
    ord K v y⁻¹ = - ord K v y := by
  have := R2D.ord_div v one_ne_zero hy
  rw [one_div, ord_one] at this
  rw [this]; ring

theorem exists_ord_eq_one (v : HeightOneSpectrum (𝓞 K)) : ∃ π : K, π ≠ 0 ∧ ord K v π = 1 := by
  obtain ⟨π, hπ⟩ := v.valuation_exists_uniformizer K
  refine ⟨π, ?_, ?_⟩
  · rintro rfl
    rw [map_zero] at hπ
    exact WithZero.exp_ne_zero hπ.symm
  · unfold ord
    rw [hπ, WithZero.log_exp]
    norm_num

/-- An element of valuation exactly `-b`. -/
theorem exists_ord_eq_neg (v : HeightOneSpectrum (𝓞 K)) (b : ℕ) :
    ∃ c : K, c ≠ 0 ∧ ord K v c = -(b : ℤ) := by
  obtain ⟨π, hπ0, hπ⟩ := exists_ord_eq_one v
  refine ⟨π⁻¹ ^ b, pow_ne_zero _ (inv_ne_zero hπ0), ?_⟩
  rw [R2D.ord_pow v (inv_ne_zero hπ0), ord_inv v hπ0, hπ]
  ring

end Ord

/-! ## The strong admissibility shape is Diophantine -/

section Shape

variable {K : Type} [Field K] [NumberField K]

/-- A prescribed pole `v(T) ≤ -b` (with `T ≠ 0`) is Diophantine, via Rumely's valuation ring. -/
theorem diophPred_pole (gR : R2D.Gap_Rumely) (v : HeightOneSpectrum (𝓞 K)) (b : ℕ) :
    DiophPred (fun x : Fin 1 → K => x 0 ≠ 0 ∧ ord K v (x 0) ≤ -(b : ℤ)) := by
  obtain ⟨c, hc0, hc⟩ := exists_ord_eq_neg v b
  have hR := L4.diophPred_of_isDiophantine (gR K v)
  have h2 : DiophPred (fun w : Fin 1 ⊕ Unit → K =>
      (fun _ : Fin 1 => c * w (Sum.inr ())) ∈ {x : Fin 1 → K | 0 ≤ ord K v (x 0)}) :=
    R2C.diophPred_subst hR (fun _ w => c * w (Sum.inr ()))
      (fun _ => (IsPolyFun.const c).mul (IsPolyFun.var _))
  have h1 : DiophPred (fun w : Fin 1 ⊕ Unit → K => w (Sum.inl 0) * w (Sum.inr ()) = 1) :=
    DiophPred.eq ((IsPolyFun.var _).mul (IsPolyFun.var _)) (IsPolyFun.const 1)
  refine DiophPred.congr (fun x => ?_) (DiophPred.exists_ (β := Unit) (h1.and h2))
  simp only [Sum.elim_inl, Sum.elim_inr, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨u, hu, hord⟩
    have hx : x 0 ≠ 0 := by
      intro h0; rw [h0, zero_mul] at hu; exact zero_ne_one hu
    have hu' : u () = (x 0)⁻¹ := (inv_eq_of_mul_eq_one_right hu).symm
    rw [hu', R2D.ord_mul v hc0 (inv_ne_zero hx), hc, ord_inv v hx] at hord
    exact ⟨hx, by linarith⟩
  · rintro ⟨hx, hle⟩
    refine ⟨fun _ => (x 0)⁻¹, mul_inv_cancel₀ hx, ?_⟩
    rw [R2D.ord_mul v hc0 (inv_ne_zero hx), hc, ord_inv v hx]
    linarith

/-- Sums of four squares form a Diophantine set. -/
theorem diophPred_sum_four_sq :
    DiophPred (fun x : Fin 1 → K => ∃ a : Fin 4 → K, x 0 = ∑ i, a i ^ 2) := by
  have h1 : DiophPred (fun w : Fin 1 ⊕ Fin 4 → K => w (Sum.inl 0) = ∑ i, w (Sum.inr i) ^ 2) :=
    DiophPred.eq (IsPolyFun.var _)
      (R2C.isPolyFun_sum _ _ fun i => (IsPolyFun.var (Sum.inr i)).pow 2)
  refine DiophPred.congr (fun x => ?_) (DiophPred.exists_ (β := Fin 4) h1)
  simp only [Sum.elim_inl, Sum.elim_inr]

/-- For `T ≠ 0`, total positivity is being a sum of four squares (Siegel). -/
theorem totPos_iff_sum_four_sq (gSi : R2D.Gap_Siegel4) {T : K} (hT : T ≠ 0) :
    (∀ τ : K →+* ℝ, 0 < τ T) ↔ ∃ a : Fin 4 → K, T = ∑ i, a i ^ 2 := by
  constructor
  · intro h
    obtain ⟨a, b, c, d, e⟩ := gSi K T h
    exact ⟨![a, b, c, d], by rw [e, Fin.sum_univ_four]; rfl⟩
  · rintro ⟨a, rfl⟩ τ
    have hnn : 0 ≤ τ (∑ i, a i ^ 2) := by
      rw [map_sum]
      exact Finset.sum_nonneg fun i _ => by rw [map_pow]; exact sq_nonneg _
    have hne : τ (∑ i, a i ^ 2) ≠ 0 := by
      rw [Ne, map_eq_zero_iff _ τ.injective]; exact hT
    exact lt_of_le_of_ne hnn hne.symm

/-- **The strong admissibility shape is Diophantine** (arXiv 2612.08971 p. 20, Rumely + Siegel). -/
theorem strongAdm_dioph (gR : R2D.Gap_Rumely) (gSi : R2D.Gap_Siegel4) (M : Marks K)
    (B : PoleBounds K M) (S : Finset (HeightOneSpectrum (𝓞 K)))
    (b' : HeightOneSpectrum (𝓞 K) → ℕ) :
    IsDiophantine K {x : Fin 1 → K | R2D.StrongAdm M B S b' (x 0)} := by
  have hΘ : DiophPred (fun x : Fin 1 → K => ∀ θ ∈ M.Θ, x 0 - θ ≠ 0) :=
    diophPred_finset_forall _ _ fun θ _ =>
      diophPred_ne_zero ((IsPolyFun.var 0).sub (IsPolyFun.const θ))
  have hSp : DiophPred (fun x : Fin 1 → K => ∀ v ∈ B.Sp, x 0 ≠ 0 ∧ ord K v (x 0) ≤ -(B.b v : ℤ)) :=
    diophPred_finset_forall _ _ fun v _ => diophPred_pole gR v (B.b v)
  have hS : DiophPred (fun x : Fin 1 → K => ∀ v ∈ S, x 0 ≠ 0 ∧ ord K v (x 0) ≤ -(b' v : ℤ)) :=
    diophPred_finset_forall _ _ fun v _ => diophPred_pole gR v (b' v)
  refine L4.isDiophantine_of_diophPred
    (DiophPred.congr (fun x => ?_) (hΘ.and (diophPred_sum_four_sq.and (hSp.and hS))))
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    have hT0 : x 0 ≠ 0 := by simpa using h1 0 M.zero_mem
    refine ⟨fun hmem => h1 _ hmem (sub_self _), (totPos_iff_sum_four_sq gSi hT0).mpr h2,
      fun v hv => (h3 v hv).2, fun v hv => (h4 v hv).2⟩
  · rintro ⟨h1, h2, h3, h4⟩
    have hT0 : x 0 ≠ 0 := fun h0 => h1 (h0 ▸ M.zero_mem)
    refine ⟨fun θ hθ h0 => h1 ?_, (totPos_iff_sum_four_sq gSi hT0).mp h2,
      fun v hv => ⟨hT0, h3 v hv⟩, fun v hv => ⟨hT0, h4 v hv⟩⟩
    rw [sub_eq_zero] at h0; rw [h0]; exact hθ

/-- Adding a Diophantine condition on the parameter to a Diophantine coded relation. -/
theorem codedSet_and_dioph (D : CurveData K) {A : K → Prop}
    (hA : IsDiophantine K {x : Fin 1 → K | A (x 0)}) {Cc : ℤ × ℤ → ℤ × ℤ → K → Prop}
    (hC : IsDiophantine K (D.codedSet (t := 1) (fun n₁ n₂ b => Cc n₁ n₂ (b 0)))) :
    IsDiophantine K (D.codedSet (t := 1) (fun n₁ n₂ b => A (b 0) ∧ Cc n₁ n₂ (b 0))) := by
  have hP := IsDiophantine.preimage_poly hA
    (fun _ : Fin 1 => (X (Fin.natAdd (D.L + D.L) (0 : Fin 1)) : MvPolynomial _ K))
  convert IsDiophantine.inter hC hP using 1
  ext c
  simp only [CurveData.codedSet, Set.mem_ofPred_eq, Set.mem_inter_iff, eval_X]
  constructor
  · rintro ⟨n₁, n₂, b, ⟨hAb, hCb⟩, rfl⟩
    exact ⟨⟨n₁, n₂, b, hCb, rfl⟩, by simpa [CurveData.tripleCode] using hAb⟩
  · rintro ⟨⟨n₁, n₂, b, hCb, rfl⟩, hAb⟩
    exact ⟨n₁, n₂, b, ⟨by simpa [CurveData.tripleCode] using hAb, hCb⟩, rfl⟩

end Shape

/-! ## K1 restatement: `Sec3Setup'` with bounded contacts in `C_lower` -/

section Setup

variable {K : Type} [Field K] [NumberField K]

/-- `T` has at most `|Θ|` contact primes (Lemma 3.9: "each has at most `|Θ|` contact primes"). -/
def BoundedContacts (M : Marks K) (T : K) : Prop :=
  ∃ F : Finset (HeightOneSpectrum (𝓞 K)), F.card ≤ M.Θ.card ∧ ∀ v, IsContactPrime M T v → v ∈ F

/-- `R2D.Sec3Setup` with the K1 correction: `C_lower` only for parameters with at most `|Θ|`
contacts (Definition 3.11 has `|Θ|` rows; Prop. 3.13's witness clause, p. 21). -/
structure Sec3Setup' (H : Type) [Field H] [Algebra K H] (M : Marks K) (B : PoleBounds K M) where
  D : CurveData K
  S : Finset (HeightOneSpectrum (𝓞 K))
  S₀_sub : M.S₀ ⊆ S
  b' : HeightOneSpectrum (𝓞 K) → ℕ
  good : HeightOneSpectrum (𝓞 K) → Prop
  good_notMem : ∀ v, good v → v ∉ S
  C : ℤ × ℤ → ℤ × ℤ → K → Prop
  C_dioph : IsDiophantine K (D.codedSet (t := 1) (fun n₁ n₂ b => C n₁ n₂ (b 0)))
  C_adm : ∀ n₁ n₂ T, C n₁ n₂ T → Admissible H M B T
  C_contact : ∀ n₁ n₂ T, C n₁ n₂ T → eisDelta n₁ n₂ ≠ 0 → ∀ v, IsContactPrime M T v →
    ((eisNorm (eisDelta n₁ n₂) : ℤ) : 𝓞 K) ∈ v.asIdeal
  C_lower : ∀ n₁ n₂ T, R2D.StrongAdm M B S b' T → BoundedContacts M T →
    (∀ v, IsContactPrime M T v → good v) →
    ∀ N : ℕ, eisDvd N (eisDelta n₁ n₂) → (∀ v, IsContactPrime M T v → (N : 𝓞 K) ∈ v.asIdeal) →
      C n₁ n₂ T
  density : R2D.PosRelUpperDensity K
    {π : 𝓞 K | Prime π ∧ R2D.IsTotPos K π ∧ ∀ v : HeightOneSpectrum (𝓞 K), π ∈ v.asIdeal → good v}

end Setup

/-- **`Gap_Sec3Setup'`** (K1-corrected `R2D.Gap_Sec3Setup`): Lemma 3.3 (§A.1, [ABHS26, Prop. 3.1]),
the §3.1 coding, Lemma 3.6, the Chebotarev half of Lemma 3.8, Definition 3.11 and the first two
assertions of Proposition 3.13 (arXiv 2612.08971, pp. 17–21, 24–26), given Lemma 3.10, Rumely
and Siegel. Split into sub-gaps in `R3ASec3Split`. -/
def Gap_Sec3Setup' : Prop :=
  R2D.Lemma310 → R2D.Gap_Rumely → R2D.Gap_Siegel4 →
    ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
      [FiniteDimensional K H] [IsGalois K H] (M : Marks K) (B : PoleBounds K M),
      Even M.Θ.card → Nonempty (Sec3Setup' H M B)

/-- The restated gap is implied by the old one (it only weakens `C_lower`). -/
theorem gap_Sec3Setup'_of_old (g : R2D.Gap_Sec3Setup) : Gap_Sec3Setup' := by
  intro g310 gR gSi K _ _ H _ _ _ _ _ M B hev
  obtain ⟨X⟩ := g g310 gR gSi K H M B hev
  exact ⟨⟨X.D, X.S, X.S₀_sub, X.b', X.good, X.good_notMem, X.C, X.C_dioph, X.C_adm,
    X.C_contact, fun n₁ n₂ T hS _ hg N hN hNv => X.C_lower n₁ n₂ T hS hg N hN hNv,
    X.density⟩⟩

/-! ## Lemma 3.9 + the witness half of Prop. 3.13, with the contact bound -/

section Witness

variable {K : Type} [Field K] [NumberField K]

/-- The height-one prime generated by a prime element. -/
def placeOf {π : 𝓞 K} (hπ : Prime π) : HeightOneSpectrum (𝓞 K) where
  asIdeal := Ideal.span {π}
  isPrime := (Ideal.span_singleton_prime hπ.ne_zero).mpr hπ
  ne_bot := by rw [Ne, Ideal.span_singleton_eq_bot]; exact hπ.ne_zero

theorem eq_placeOf {π : 𝓞 K} (hπ : Prime π) {v : HeightOneSpectrum (𝓞 K)}
    (hv : π ∈ v.asIdeal) : v = placeOf hπ := by
  have hle : (placeOf hπ).asIdeal ≤ v.asIdeal := (Ideal.span_singleton_le_iff_mem _).mpr hv
  have heq := (placeOf hπ).isMaximal.eq_of_le v.isPrime.ne_top hle
  exact HeightOneSpectrum.ext heq.symm

theorem lemma38' (gK : R2D.Gap_KMM20) {H : Type} [Field H] [Algebra K H] {M : Marks K}
    {B : PoleBounds K M} (X : Sec3Setup' H M B) (Bs : Finset (𝓞 K)) :
    ∃ (β : 𝓞 K) (k : ℕ), 0 < k ∧ ∀ b ∈ Bs, Prime (β + (k : 𝓞 K) * b) ∧
      R2D.IsTotPos K (β + (k : 𝓞 K) * b) ∧
      ∀ v : HeightOneSpectrum (𝓞 K), β + (k : 𝓞 K) * b ∈ v.asIdeal → X.good v :=
  gK K {π : 𝓞 K | Prime π ∧ R2D.IsTotPos K π ∧
      ∀ v : HeightOneSpectrum (𝓞 K), π ∈ v.asIdeal → X.good v}
    (fun _ hπ => hπ.1) X.density Bs

/-- **Lemma 3.9 + the witness assertion of Proposition 3.13** for `Sec3Setup'` (the proof of
`R2D.witness`, plus the bound of at most `|Θ|` contacts for each `s + u`). -/
theorem witness' (gK : R2D.Gap_KMM20) {H : Type} [Field H] [Algebra K H] {M : Marks K}
    {B : PoleBounds K M} (X : Sec3Setup' H M B) (U : Finset K) :
    ∃ (s : K) (N : ℕ), 0 < N ∧ ∀ n₁ n₂, eisDvd N (eisDelta n₁ n₂) → ∀ u ∈ U,
      X.C n₁ n₂ (s + u) := by
  classical
  set Z : Finset K := (U ×ˢ M.Θ).image (fun p => p.1 - p.2) with hZ
  obtain ⟨y, hy0, hy⟩ := R2D.exists_nat_integral_multiple Z
  set E : ℕ := ∏ w ∈ X.S, (Ideal.absNorm w.asIdeal) ^ (X.b' w + B.b w) with hE
  have hNv0 : ∀ w : HeightOneSpectrum (𝓞 K), Ideal.absNorm w.asIdeal ≠ 0 := by
    intro w
    rw [Ne, Ideal.absNorm_eq_zero_iff]
    exact w.ne_bot
  have hE0 : E ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun w _ => pow_ne_zero _ (hNv0 w))
  set Dn : ℕ := y * E with hDn
  have hDn0 : Dn ≠ 0 := Nat.mul_ne_zero hy0.ne' hE0
  have hDK : (Dn : K) ≠ 0 := Nat.cast_ne_zero.mpr hDn0
  have hint : ∀ z ∈ Z, IsIntegral ℤ ((Dn : K) * z) := by
    intro z hz
    have : (Dn : K) * z = (E : K) * ((y : K) * z) := by rw [hDn]; push_cast; ring
    rw [this]
    have hEI : IsIntegral ℤ (E : K) := by
      have := isIntegral_algebraMap (R := ℤ) (A := K) (x := (E : ℤ))
      simpa using this
    exact hEI.mul (hy z hz)
  have hDord : ∀ v ∈ X.S, ((X.b' v + B.b v : ℕ) : ℤ) ≤ ord K v (Dn : K) := by
    intro v hv
    have hNvmem : ((Ideal.absNorm v.asIdeal : ℕ) : 𝓞 K) ∈ v.asIdeal := Ideal.absNorm_mem _
    have hNvK : ((Ideal.absNorm v.asIdeal : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.mpr (hNv0 v)
    have h1 : 1 ≤ ord K v ((Ideal.absNorm v.asIdeal : ℕ) : K) := by
      have := R2D.one_le_ord_alg v (r := ((Ideal.absNorm v.asIdeal : ℕ) : 𝓞 K))
        (Nat.cast_ne_zero.mpr (hNv0 v)) hNvmem
      rwa [map_natCast] at this
    set R : ℕ := ∏ w ∈ X.S.erase v, (Ideal.absNorm w.asIdeal) ^ (X.b' w + B.b w) with hR
    have hR0 : R ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun w _ => pow_ne_zero _ (hNv0 w))
    have hEsplit : E = (Ideal.absNorm v.asIdeal) ^ (X.b' v + B.b v) * R := by
      rw [hE, hR]; exact (Finset.mul_prod_erase _ _ hv).symm
    have hDsplit : (Dn : K) = ((Ideal.absNorm v.asIdeal : ℕ) : K) ^ (X.b' v + B.b v) *
        ((y * R : ℕ) : K) := by
      rw [hDn, hEsplit]; push_cast; ring
    have hyR : ((y * R : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.mul_ne_zero hy0.ne' hR0)
    rw [hDsplit, R2D.ord_mul v (pow_ne_zero _ hNvK) hyR, R2D.ord_pow v hNvK]
    have h2 := R2D.ord_natCast_nonneg (K := K) v (y * R)
    have h3 : ((X.b' v + B.b v : ℕ) : ℤ) ≤ ((X.b' v + B.b v : ℕ) : ℤ) *
        ord K v ((Ideal.absNorm v.asIdeal : ℕ) : K) :=
      le_mul_of_one_le_right (by positivity) h1
    linarith
  let g : Z → 𝓞 K := fun z => ⟨(Dn : K) * z, hint z.1 z.2⟩
  have hg : ∀ z : Z, algebraMap (𝓞 K) K (g z) = (Dn : K) * z := fun _ => rfl
  obtain ⟨β, k, hk, hβ⟩ := lemma38' gK X (Z.attach.image g)
  have hkK : (k : K) ≠ 0 := Nat.cast_ne_zero.mpr hk.ne'
  have hDk : (Dn : K) * k ≠ 0 := mul_ne_zero hDK hkK
  set s : K := algebraMap (𝓞 K) K β / ((Dn : K) * k) with hs
  have hmemZ : ∀ u ∈ U, ∀ θ ∈ M.Θ, u - θ ∈ Z := fun u hu θ hθ =>
    Finset.mem_image.mpr ⟨(u, θ), Finset.mem_product.mpr ⟨hu, hθ⟩, rfl⟩
  let π : (u : K) → (θ : K) → u - θ ∈ Z → 𝓞 K := fun u θ h => β + (k : 𝓞 K) * g ⟨u - θ, h⟩
  have hπB : ∀ u θ (h : u - θ ∈ Z), g ⟨u - θ, h⟩ ∈ Z.attach.image g :=
    fun u θ h => Finset.mem_image_of_mem g (Finset.mem_attach _ _)
  have hπ : ∀ u θ (h : u - θ ∈ Z),
      algebraMap (𝓞 K) K (π u θ h) = (s + u - θ) * ((Dn : K) * k) := by
    intro u θ h
    simp only [π, map_add, map_mul, map_natCast, hg, hs]
    field_simp
    ring
  have hπprime : ∀ u θ (h : u - θ ∈ Z), Prime (π u θ h) := fun u θ h => (hβ _ (hπB u θ h)).1
  have hπ0 : ∀ u θ (h : u - θ ∈ Z), algebraMap (𝓞 K) K (π u θ h) ≠ 0 := by
    intro u θ h
    rw [Ne, map_eq_zero_iff _ (FaithfulSMul.algebraMap_injective (𝓞 K) K)]
    exact (hπprime u θ h).ne_zero
  set Nn : ℕ := ∏ b ∈ Z.attach.image g, Ideal.absNorm (Ideal.span {β + (k : 𝓞 K) * b}) with hNn
  have hspan0 : ∀ b ∈ Z.attach.image g, Ideal.absNorm (Ideal.span {β + (k : 𝓞 K) * b}) ≠ 0 := by
    intro b hb
    rw [Ne, Ideal.absNorm_eq_zero_iff, Ideal.span_singleton_eq_bot]
    exact (hβ b hb).1.ne_zero
  have hNnpos : 0 < Nn := Nat.pos_of_ne_zero (Finset.prod_ne_zero_iff.mpr hspan0)
  have hNnmem : ∀ b ∈ Z.attach.image g, ∀ v : HeightOneSpectrum (𝓞 K),
      β + (k : 𝓞 K) * b ∈ v.asIdeal → (Nn : 𝓞 K) ∈ v.asIdeal := by
    intro b hb v hv
    have hsplit : Nn = Ideal.absNorm (Ideal.span {β + (k : 𝓞 K) * b}) *
        ∏ c ∈ (Z.attach.image g).erase b, Ideal.absNorm (Ideal.span {β + (k : 𝓞 K) * c}) := by
      rw [hNn]; exact (Finset.mul_prod_erase _ _ hb).symm
    rw [hsplit, Nat.cast_mul]
    apply Ideal.mul_mem_right
    have h1 := Ideal.absNorm_mem (Ideal.span {β + (k : 𝓞 K) * b})
    exact (Ideal.span_singleton_le_iff_mem _).mpr hv h1
  -- a contact of `s + u` through `θ` contains the numerator `π u θ`
  have hcmem : ∀ u (hu : u ∈ U) v θ (hθ : θ ∈ M.Θ), 0 < ord K v (s + u - θ) →
      π u θ (hmemZ u hu θ hθ) ∈ v.asIdeal := by
    intro u hu v θ hθ hpos
    have h := hmemZ u hu θ hθ
    have hne : s + u - θ ≠ 0 := by
      intro h0
      apply hπ0 u θ h
      rw [hπ, h0, zero_mul]
    have hord : 0 < ord K v (algebraMap (𝓞 K) K (π u θ h)) := by
      rw [hπ, R2D.ord_mul v hne hDk]
      have := R2D.ord_natCast_nonneg (K := K) v (Dn * k)
      push_cast at this
      linarith
    exact R2D.mem_of_ord_pos v hord
  have hcontact : ∀ u ∈ U, ∀ v, IsContactPrime M (s + u) v →
      X.good v ∧ (Nn : 𝓞 K) ∈ v.asIdeal := by
    intro u hu v ⟨_, θ, hθ, hpos, _⟩
    have hmem := hcmem u hu v θ hθ hpos
    exact ⟨(hβ _ (hπB u θ _)).2.2 v hmem, hNnmem _ (hπB u θ _) v hmem⟩
  -- at most `|Θ|` contacts
  have hbound : ∀ u ∈ U, BoundedContacts M (s + u) := by
    intro u hu
    refine ⟨M.Θ.attach.image (fun θ => placeOf (hπprime u θ.1 (hmemZ u hu θ.1 θ.2))), ?_, ?_⟩
    · exact (Finset.card_image_le).trans (Finset.card_attach).le
    · intro v ⟨_, θ, hθ, hpos, _⟩
      have hmem := hcmem u hu v θ hθ hpos
      exact Finset.mem_image.mpr ⟨⟨θ, hθ⟩, Finset.mem_attach _ _,
        (eq_placeOf (hπprime u θ (hmemZ u hu θ hθ)) hmem).symm⟩
  have hadm : ∀ u ∈ U, R2D.StrongAdm M B X.S X.b' (s + u) := by
    intro u hu
    have h0 := hmemZ u hu 0 M.zero_mem
    have hsu : s + u = algebraMap (𝓞 K) K (π u 0 h0) / ((Dn : K) * k) := by
      rw [hπ]; field_simp; ring
    have hS : ∀ v ∈ X.S, ord K v (s + u) ≤ -((X.b' v + B.b v : ℕ) : ℤ) := by
      intro v hv
      have hnot : π u 0 h0 ∉ v.asIdeal := fun hm =>
        X.good_notMem v ((hβ _ (hπB u 0 h0)).2.2 v hm) hv
      have hk0 := R2D.ord_natCast_nonneg (K := K) v k
      rw [hsu, R2D.ord_div v (hπ0 u 0 h0) hDk, R2D.ord_alg_eq_zero v hnot, R2D.ord_mul v hDK hkK]
      linarith [hDord v hv]
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro hmem
      have h := hmemZ u hu (s + u) hmem
      apply hπ0 u (s + u) h
      rw [hπ, sub_self, zero_mul]
    · intro τ
      rw [hsu, map_div₀, map_mul, map_natCast, map_natCast]
      have hτ := (hβ _ (hπB u 0 h0)).2.1 τ
      have hD : (0 : ℝ) < (Dn : ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hDn0
      have hkR : (0 : ℝ) < (k : ℝ) := by exact_mod_cast hk
      exact div_pos hτ (mul_pos hD hkR)
    · intro v hv
      have hvS : v ∈ X.S := X.S₀_sub (B.Sp_sub hv)
      have := hS v hvS
      push_cast at this ⊢
      linarith [Nat.zero_le (X.b' v)]
    · intro v hv
      have := hS v hv
      push_cast at this ⊢
      linarith [Nat.zero_le (B.b v)]
  refine ⟨s, Nn, hNnpos, fun n₁ n₂ hdvd u hu => ?_⟩
  exact X.C_lower n₁ n₂ (s + u) (hadm u hu) (hbound u hu) (fun v hv => (hcontact u hu v hv).1)
    Nn hdvd (fun v hv => (hcontact u hu v hv).2)

end Witness

/-! ## Assembly of `Gap_Prop313` with the restated setup gap -/

theorem gap_Prop313_of_subgaps' (gS : Gap_Sec3Setup') (g310 : R2D.Lemma310)
    (gR : R2D.Gap_Rumely) (gSi : R2D.Gap_Siegel4) (gK : R2D.Gap_KMM20) : Gap_Prop313 := by
  intro K _ _ H _ _ _ _ _ M B hev
  obtain ⟨X⟩ := gS g310 gR gSi K H M B hev
  exact ⟨X.D, X.C, X.C_dioph, X.C_adm, X.C_contact, fun U _ => witness' gK X U⟩

theorem gap_Prop313_of_sources' (gS : Gap_Sec3Setup') (gK : R2D.Gap_KMM20)
    (gBB : L4.Gap_BB26Th_ThmA) (gA3 : L4.Gap_LemmaA3_normPolynomial)
    (gp : R2D.Gap_Lemma310_proof) (gR : R2D.Gap_Rumely) (gSi : R2D.Gap_Siegel4) :
    Gap_Prop313 :=
  gap_Prop313_of_subgaps' gS (R2D.lemma310_of_BB26 gBB gA3 gp gR) gR gSi gK

/-! ## Non-vacuity -/

/-- `BoundedContacts` is not automatic: with `F = ∅` it forces "no contacts". -/
theorem boundedContacts_of_no_contacts {K : Type} [Field K] [NumberField K] (M : Marks K) (T : K)
    (h : ∀ v, ¬ IsContactPrime M T v) : BoundedContacts M T :=
  ⟨∅, by simp, fun v hv => (h v hv).elim⟩

end R3A
end H10NumberFields

#print axioms H10NumberFields.R3A.strongAdm_dioph
#print axioms H10NumberFields.R3A.codedSet_and_dioph
#print axioms H10NumberFields.R3A.witness'
#print axioms H10NumberFields.R3A.gap_Sec3Setup'_of_old
#print axioms H10NumberFields.R3A.gap_Prop313_of_sources'
