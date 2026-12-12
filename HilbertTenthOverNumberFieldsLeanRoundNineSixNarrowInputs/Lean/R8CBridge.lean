import Mathproof.H10NumberFields.R8SCProbe
import Mathproof.H10NumberFields.Interfaces

/-!
# the bridge `π = 1 − [ω]` (TauCeti `Hom`) ↔ `R4C.piHom (R2A.sigma …)`



* `pointMap_variableChangeIsogeny_some`: the TauCeti isogeny of a change of variables with
  `r = s = t = 0` acts on points by `(x, y) ↦ (u⁻²x, u⁻³y)`. TauCeti has the tautological point
  (`tautologicalPoint_variableChangePullback`) but not its action on points; this is that action.
* `rhoW hω a`: the isogeny of `R2A.omegaChange` at the root `ω²` (so `u = ω`, `u⁻² = ω`,
  `u⁻³ = 1`); it acts on points exactly as `R2A.sigma hω ha` (`pointMap_rhoW`).
  (The spike's `R8SC.rhoT hω a` uses the root `ω` and acts as `[ω]² = σ²`.)
* `piW hω ha := Hom.id − ofIsogeny (rhoW hω a)`; its point map is `piS hω ha`
  (`pointMapHom_piW`); `piW ≠ 0`; `psiW` is the underlying TauCeti isogeny, separable (char 0).
* `card_quot_le_selmer_psiW`: `#E_a(M)/πE_a(M) ≤ #Sel_π(E_a/M)` with TauCeti's isogeny Selmer
  group at all places (`R8SC.card_quot_le_selmer`, transported).
* `Gap_A1_SelmerT`: `R7C.Gap_A1_SelmerUpper` with the Mordell–Weil quotient replaced by TauCeti's
  `Sel_π(E_a/M)`; `gap_A1_SelmerUpper_of_T : Gap_A1_SelmerT → R7C.Gap_A1_SelmerUpper`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8C

open TauCeti TauCeti.Isogeny WeierstrassCurve WeierstrassCurve.Affine NumberField

section General

variable {F : Type*} [Field F] [DecidableEq F]

/-- **The action on points of the isogeny of a change of variables** with `r = s = t = 0`:
`(x, y) ↦ (u⁻²x, u⁻³y)`. -/
theorem pointMap_variableChangeIsogeny_some {W₁ W₂ : WeierstrassCurve.Affine F}
    [W₁.IsElliptic] [W₂.IsElliptic] (C : VariableChange F) (hr : C.r = 0) (hs : C.s = 0)
    (ht : C.t = 0) (h : C • W₁ = W₂) {x y : F} (hxy : W₁.Nonsingular x y) {x' y' : F}
    (hxy' : W₂.Nonsingular x' y') (hx' : x' = ((C.u⁻¹ : Fˣ) : F) ^ 2 * x)
    (hy' : y' = ((C.u⁻¹ : Fˣ) : F) ^ 3 * y) :
    (Hom.ofIsogeny (variableChangeIsogeny C h)).pointMap (.some x y hxy) = .some x' y' hxy' := by
  subst h
  rw [Hom.pointMap_eq_iff, Hom.tautologicalPoint_ofIsogeny, variableChangeIsogeny_pullback,
    tautologicalPoint_variableChangePullback, genericPoint_eq_some,
    pointEquivVariableChange_symm_some, Point.equivBaseChangeSelf_some,
    some_sub_baseChange_mem_polePoints_iff, coe_pointEquivDegreeOnePlace_some]
  set v := (Place.ofPrime F W₁.FunctionField (CoordinateRing.pointPlace hxy.left)).valuation
  have hX := valuation_pointPlace_genericX_sub_lt_one W₁ hxy.left
  have hY := valuation_pointPlace_genericY_sub_lt_one W₁ hxy.left
  have hc : ∀ c : F, v (algebraMap F W₁.FunctionField c) ≤ 1 := by
    intro c
    by_cases h0 : c = 0
    · rw [h0, map_zero, map_zero]; exact zero_le'
    · exact le_of_eq (Valuation.IsTrivialOn.eq_one c h0)
  have hu : (((C.baseChange W₁.FunctionField)⁻¹.u : W₁.FunctionField)) =
      algebraMap F W₁.FunctionField ((C.u⁻¹ : Fˣ) : F) := rfl
  have hr' : ((C.baseChange W₁.FunctionField)⁻¹.r : W₁.FunctionField) = 0 := by
    show -(algebraMap F W₁.FunctionField C.r) * _ = 0
    rw [hr, map_zero, neg_zero, zero_mul]
  have hs' : ((C.baseChange W₁.FunctionField)⁻¹.s : W₁.FunctionField) = 0 := by
    show -(algebraMap F W₁.FunctionField C.s) * _ = 0
    rw [hs, map_zero, neg_zero, zero_mul]
  have ht' : ((C.baseChange W₁.FunctionField)⁻¹.t : W₁.FunctionField) = 0 := by
    show (algebraMap F W₁.FunctionField C.r * algebraMap F W₁.FunctionField C.s -
      algebraMap F W₁.FunctionField C.t) * _ = 0
    rw [hr, ht, map_zero, zero_mul, sub_zero, zero_mul]
  rw [hu, hr', hs', ht', hx', hy']
  constructor
  · have e : (algebraMap F W₁.FunctionField ((C.u⁻¹ : Fˣ) : F)) ^ 2 * genericX W₁ + 0 -
        algebraMap F W₁.FunctionField (((C.u⁻¹ : Fˣ) : F) ^ 2 * x) =
        algebraMap F W₁.FunctionField (((C.u⁻¹ : Fˣ) : F) ^ 2) *
          (genericX W₁ - algebraMap F W₁.FunctionField x) := by
      rw [map_mul, map_pow]; ring
    rw [e, map_mul]
    calc v (algebraMap F W₁.FunctionField (((C.u⁻¹ : Fˣ) : F) ^ 2)) *
          v (genericX W₁ - algebraMap F W₁.FunctionField x)
        ≤ 1 * v (genericX W₁ - algebraMap F W₁.FunctionField x) :=
          mul_le_mul_of_nonneg_right (hc _) zero_le'
      _ < 1 := by rw [one_mul]; exact hX
  · have e : (algebraMap F W₁.FunctionField ((C.u⁻¹ : Fˣ) : F)) ^ 3 * genericY W₁ +
        (algebraMap F W₁.FunctionField ((C.u⁻¹ : Fˣ) : F)) ^ 2 * 0 * genericX W₁ + 0 -
        algebraMap F W₁.FunctionField (((C.u⁻¹ : Fˣ) : F) ^ 3 * y) =
        algebraMap F W₁.FunctionField (((C.u⁻¹ : Fˣ) : F) ^ 3) *
          (genericY W₁ - algebraMap F W₁.FunctionField y) := by
      rw [map_mul, map_pow]; ring
    rw [e, map_mul]
    calc v (algebraMap F W₁.FunctionField (((C.u⁻¹ : Fˣ) : F) ^ 3)) *
          v (genericY W₁ - algebraMap F W₁.FunctionField y)
        ≤ 1 * v (genericY W₁ - algebraMap F W₁.FunctionField y) :=
          mul_le_mul_of_nonneg_right (hc _) zero_le'
      _ < 1 := by rw [one_mul]; exact hY

end General

/-- The embeddings of separable closures at all places used throughout (TauCeti's own choice in
`WeierstrassCurve.sha`); Selmer groups do not depend on it. -/
noncomputable def tauAll (N : Type) [Field N] [NumberField N] :
    ∀ v : GlobalNumberFields.Place N, SeparableClosure N →ₐ[N] SeparableClosure v.Completion :=
  fun _ => IsSepClosed.lift

section Curve

variable {M : Type} [Field M] [DecidableEq M]

theorem omega_sq_root {ω : M} (hω : ω ^ 2 + ω + 1 = 0) : (ω ^ 2) ^ 2 + ω ^ 2 + 1 = 0 := by
  linear_combination (ω ^ 2 - ω + 1) * hω

/-- `[ω] : (x, y) ↦ (ωx, y)` on `E_a` as a TauCeti isogeny: the change of variables
`R2A.omegaChange` at the root `ω²` (`u = ω⁴ = ω`). -/
noncomputable def rhoW {ω : M} (hω : ω ^ 2 + ω + 1 = 0) (a : M) :
    Isogeny (R2A.Wa a).toAffine (R2A.Wa a).toAffine :=
  variableChangeIsogeny (R2A.omegaChange (omega_sq_root hω))
    (R2A.omegaChange_smul (omega_sq_root hω) a)

variable [CharZero M]

/-- `1 − σ` on `E_a(M)`; definitionally `R4C.piHom (R2A.sigma hω ha)` (restated here because
`R4CLemma33` imports `Manin72Full.GlueStollMordellWeil`, whose `GlueStollBasic` clashes with
TauCeti's Galois-cohomology closure). -/
noncomputable def piS {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0) :
    (curveE a).Point →+ (curveE a).Point :=
  AddMonoidHom.id _ - R2A.sigma hω ha

/-- **`rhoW` acts on points as `R2A.sigma`.** -/
theorem pointMap_rhoW {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0)
    (P : (curveE a).Point) :
    haveI := R2A.isElliptic_Wa ha
    (Hom.ofIsogeny (rhoW hω a)).pointMap P = R2A.sigma hω ha P := by
  haveI := R2A.isElliptic_Wa ha
  haveI : (curveE a).IsElliptic := R2A.isElliptic_Wa ha
  have h3 := R2A.omega_cube hω
  cases P with
  | zero =>
    show (Hom.ofIsogeny (rhoW hω a)).pointMap 0 = R2A.sigma hω ha 0
    rw [Hom.pointMap_zero]; exact (map_zero _).symm
  | some x y h =>
    rw [R2A.sigma_some hω ha h]
    refine pointMap_variableChangeIsogeny_some _ rfl rfl rfl _ h _ ?_ ?_
    · show ω * x = (ω ^ 2) ^ 2 * x
      linear_combination (-(ω * x)) * h3
    · show y = (ω ^ 2) ^ 3 * y
      linear_combination (-(ω ^ 3 + 1) * y) * h3

/-- `π = 1 − [ω]` as a TauCeti endomorphism of `E_a`. -/
noncomputable def piW {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0) :
    Hom (R2A.Wa a).toAffine (R2A.Wa a).toAffine :=
  haveI := R2A.isElliptic_Wa ha
  Hom.id _ - Hom.ofIsogeny (rhoW hω a)

/-- **The bridge**: the point map of `piW` is `piS hω ha = 1 − σ`. -/
theorem pointMapHom_piW {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0) :
    haveI := R2A.isElliptic_Wa ha
    (piW hω ha).pointMapHom = piS hω ha := by
  haveI := R2A.isElliptic_Wa ha
  ext P
  rw [Hom.pointMapHom_apply, piW, Hom.sub_pointMap, Hom.id_pointMap]
  exact congrArg (fun Q => P - Q) (pointMap_rhoW hω ha P)

theorem omega_ne_one {ω : M} (hω : ω ^ 2 + ω + 1 = 0) : ω ≠ 1 := by
  rintro rfl
  norm_num at hω

/-- `π ≠ 0`: `[ω] ≠ 1` since `ω ≠ 1` (a change of variables is determined by its isogeny). -/
theorem piW_ne_zero {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0) :
    piW hω ha ≠ 0 := by
  haveI := R2A.isElliptic_Wa ha
  intro h
  have h1 : Hom.ofIsogeny (rhoW hω a) = Hom.id _ := (sub_eq_zero.mp h).symm
  rw [Hom.id_def] at h1
  have h2 := Hom.ofIsogeny_injective h1
  rw [rhoW, ← variableChangeIsogeny_one (W₁ := (R2A.Wa a).toAffine) (one_smul _ _),
    variableChangeIsogeny_inj] at h2
  have hu := congrArg (fun C : VariableChange M => ((C.u : Mˣ) : M)) h2
  have hu1 : (ω ^ 2) ^ 2 = 1 := hu
  -- `(ω²)² = 1` and `ω³ = 1` give `ω = 1`
  have h3 := R2A.omega_cube hω
  apply omega_ne_one hω
  linear_combination hu1 - ω * h3

/-- The TauCeti isogeny underlying `π`. -/
noncomputable def psiW {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0) :
    Isogeny (R2A.Wa a).toAffine (R2A.Wa a).toAffine :=
  haveI := R2A.isElliptic_Wa ha
  Hom.toIsogeny (piW_ne_zero hω ha)

theorem ofIsogeny_psiW {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0) :
    haveI := R2A.isElliptic_Wa ha
    Hom.ofIsogeny (psiW hω ha) = piW hω ha := by
  haveI := R2A.isElliptic_Wa ha
  exact Hom.ofIsogeny_toIsogeny _

/-- Every isogeny over a field of characteristic zero is separable. -/
theorem isSeparable_of_charZero {W₁ W₂ : WeierstrassCurve.Affine M} (φ : Isogeny W₁ W₂) :
    Algebra.IsSeparable φ.fieldPullback.fieldRange W₁.FunctionField :=
  Algebra.IsSeparable.of_integral _ _

/-- **`#E_a(M)/πE_a(M) ≤ #Sel_π(E_a/M)`** (TauCeti isogeny Selmer group, local conditions at all
places, embeddings `IsSepClosed.lift`). -/
theorem card_quot_le_selmer_psiW {N : Type} [Field N] [NumberField N] [DecidableEq N]
    {ω : N} (hω : ω ^ 2 + ω + 1 = 0) {a : N} (ha : a ≠ 0) :
    haveI := R2A.isElliptic_Wa ha
    Nat.card ((curveE a).Point ⧸ (piS hω ha).range) ≤
      Nat.card ((psiW hω ha).selmerGroup
        (tauAll N)) := by
  haveI := R2A.isElliptic_Wa ha
  haveI := isSeparable_of_charZero (psiW hω ha)
  have h := R8SC.card_quot_le_selmer (psiW hω ha)
    (tauAll N)
  have hr : (Hom.ofIsogeny (psiW hω ha)).pointMapHom.range = (piS hω ha).range := by
    rw [ofIsogeny_psiW, pointMapHom_piW]; rfl
  rw [hr] at h
  exact h

end Curve

/-! ### The TauCeti-shaped Selmer gap

`TripleOK`, `tripleA`, `ExtraA` are verbatim copies of `R7C.TripleOK`, `R7C.tripleA`,
`R7C.ExtraA` (module `R7CSelmer`), which cannot be imported next to TauCeti's Galois cohomology
(the `GlueStollBasic` clash). They agree with the originals by `rfl` (`R8CWrapper`). -/

section Copies

open IsDedekindDomain

/-- Verbatim `R7C.ExtraA`. -/
def ExtraA (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [Algebra K H]
    (M : Type) [Field M] [NumberField M] [Algebra K M] (σ : M ≃ₐ[K] M) (a : M) : Prop :=
  ∃ (p : ℕ) (w : HeightOneSpectrum (𝓞 M)), p.Prime ∧ 3 < p ∧ ((p : 𝓞 M) ∈ w.asIdeal) ∧
    ord M w a % 3 = 1 ∧ ord M w (σ a) % 3 = 0 ∧
    ∀ v : HeightOneSpectrum (𝓞 K), ((p : 𝓞 K) ∈ v.asIdeal) →
      ∀ P : Ideal (𝓞 H), P.IsPrime → P.LiesOver v.asIdeal → P.ramificationIdx (𝓞 K) = 1

/-- Verbatim `R7C.tripleA`. -/
def tripleA {M : Type} [Field M] [NumberField M] (r π₁ π₂ : 𝓞 M) : M :=
  algebraMap (𝓞 M) M (r * π₁ * π₂ * (π₁ + 2 * r * π₂))

/-- Verbatim `R7C.TripleOK`. -/
def TripleOK {M : Type} [Field M] [NumberField M] (r C u₁ u₂ : 𝓞 M) (T : Finset (Ideal (𝓞 M)))
    (π₁ π₂ : 𝓞 M) : Prop :=
  Prime π₁ ∧ Prime π₂ ∧ Prime (π₁ + 2 * r * π₂) ∧ C ∣ π₁ - u₁ ∧ C ∣ π₂ - u₂ ∧
    Ideal.span {π₁} ∉ T ∧ Ideal.span {π₂} ∉ T ∧ Ideal.span {π₁ + 2 * r * π₂} ∉ T ∧
    Ideal.span {π₁} ≠ Ideal.span {π₂} ∧ Ideal.span {π₁} ≠ Ideal.span {π₁ + 2 * r * π₂} ∧
    Ideal.span {π₂} ≠ Ideal.span {π₁ + 2 * r * π₂}

end Copies

/-- `R7C.UpperData` with the upper bound stated for TauCeti's `π`-Selmer group
`Sel_π(E_a/M) ⊆ H¹(G_M, E_a[π])` (local conditions at all places) instead of
`E_a(M)/πE_a(M)`. -/
structure UpperDataT (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [Algebra K H] where
  M : Type
  [instField : Field M]
  [instNF : NumberField M]
  [instAlg : Algebra K M]
  [instDec : DecidableEq M]
  [instGal : IsGalois K M]
  m : ℕ
  basis : Module.Basis (Fin m) K M
  ω : M
  hω : ω ^ 2 + ω + 1 = 0
  σ : M ≃ₐ[K] M
  hσω : σ ω = ω
  r : 𝓞 M
  C : 𝓞 M
  u₁ : 𝓞 M
  u₂ : 𝓞 M
  k : ℕ
  hr : r ≠ 0
  hC : C ≠ 0
  hCr : C ∣ r
  hrC : 2 * r ∣ C ^ k
  hu₁ : IsCoprime u₁ C
  hu₂ : IsCoprime u₂ C
  T : Finset (Ideal (𝓞 M))
  upper : ∀ π₁ π₂ : 𝓞 M, TripleOK r C u₁ u₂ T π₁ π₂ →
    ∀ ha : tripleA r π₁ π₂ ≠ 0,
    ExtraA K H M σ (tripleA r π₁ π₂) ∧
      haveI := R2A.isElliptic_Wa ha
      Nat.card ((psiW hω ha).selmerGroup
        (tauAll M)) ≤ 9

attribute [instance] UpperDataT.instField UpperDataT.instNF UpperDataT.instAlg
  UpperDataT.instDec UpperDataT.instGal

/-- **Gap (TauCeti form of `R7C.Gap_A1_SelmerUpper`)**: arXiv 2612.08971 §A.1 (l.1688–1823),
`dim_{𝔽₃} Sel_π(E_a/M) ≤ 2` for the final twists (Lemma A.2 with `h = e = 1`), plus the valuation
conditions at `w`. Stated with TauCeti's `TauCeti.Isogeny.selmerGroup` of `π = 1 − [ω]`. -/
def Gap_A1_SelmerT : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
    [FiniteDimensional K H] [IsGalois K H], Nonempty (UpperDataT K H)

end R8C
end H10NumberFields

#print axioms H10NumberFields.R8C.pointMap_variableChangeIsogeny_some
#print axioms H10NumberFields.R8C.pointMap_rhoW
#print axioms H10NumberFields.R8C.pointMapHom_piW
#print axioms H10NumberFields.R8C.piW_ne_zero
#print axioms H10NumberFields.R8C.card_quot_le_selmer_psiW
