import Mathproof.H10NumberFields.R5CClosure
import TauCeti.NumberTheory.RamificationInertia.Galois
import TauCeti.NumberTheory.NumberField.Frobenius.DecompositionGroup
import TauCeti.NumberTheory.ClassFieldTheory.ClassFields.RayClassField

/-!
# `R5C.Gap_KummerMoves` (arXiv 2612.08971 p. 19, l.1349–1352)

**Proved** (`gap_KummerMoves_proved`). Inertia argument at the place `w | p` of `Extra`:

* `kummer_core`: `L/M` Galois, `Q | w`, `μ ∈ M` with `3 ∤ w(μ)`, `β ∈ L` with `β³ = μ`. Some element
  of the inertia group `I = I(Q | w) ⊆ Gal(L/M)` moves `β`. Otherwise `β` lies in the inertia
  field `T = L^I`; `Gal(L/T) = I` (`fixingSubgroup_fixedField`) is the whole inertia group of `Q`
  over `T`, so `e(Q | Q_T) = |I| = e(Q | w)` (TauCeti `card_inertia_eq_ramificationIdx`, twice) and
  `e(Q_T | w) = 1` (Mathlib `ramificationIdx_tower`). Then `w(μ) = Q_T(μ) = 3·Q_T(β)`.
* `fix_of_inertia`: an element of the inertia group of `Q` in `Gal(L/K)` acts trivially on a
  Galois subfield `F` whose inertia group at `Q ∩ 𝓞_F` is trivial (restriction to `F` lands in
  that inertia group).
* `H/K`: trivial inertia above `p` from `Extra` (`e = 1`, TauCeti `card_inertia_eq_ramificationIdx`);
  `H⁺_K/K`: TauCeti `isUnramifiedAt_narrowHilbertClassField` + `isUnramifiedAt_iff_inertia_eq_bot`.
* `w(a²σ(a)) = 2w(a) + w(σa) ≡ 2 (mod 3)`.

The simpler route suggested in BRIEF6 (`β ∉ H·M·H⁺_K` since the compositum is unramified at `w`)
needs "a compositum of extensions unramified at `w` is unramified at `w`", which is exactly the
inertia statement above; the inertia route avoids building the compositum.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R6D

open NumberField IsDedekindDomain R3A R5C

/-! ## Restriction of inertia to a Galois subfield -/

section Restrict

variable {K L F : Type} [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  [Field F] [NumberField F] [Algebra K F] [IsGalois K F] [Algebra F L] [IsScalarTower K F L]

theorem coe_algebraMap_int (z : 𝓞 F) :
    ((algebraMap (𝓞 F) (𝓞 L) z : 𝓞 L) : L) = algebraMap F L (z : F) := rfl

/-- An element of the inertia group of `Q` in `Gal(L/K)` fixes a Galois subfield `F` whose inertia
group at `Q ∩ 𝓞_F` (in `Gal(F/K)`) is trivial. -/
theorem fix_of_inertia (Q : Ideal (𝓞 L)) (g : L ≃ₐ[K] L) (hg : g ∈ Q.inertia (L ≃ₐ[K] L))
    (hF : (Q.under (𝓞 F)).inertia (F ≃ₐ[K] F) = ⊥) (x : F) :
    g (algebraMap F L x) = algebraMap F L x := by
  have hmem : g.restrictNormal F ∈ (Q.under (𝓞 F)).inertia (F ≃ₐ[K] F) := by
    intro y
    change _ ∈ Ideal.comap (algebraMap (𝓞 F) (𝓞 L)) Q
    rw [Ideal.mem_comap]
    have h1 : algebraMap (𝓞 F) (𝓞 L) (g.restrictNormal F • y - y) =
        g • (algebraMap (𝓞 F) (𝓞 L) y) - algebraMap (𝓞 F) (𝓞 L) y := by
      apply Subtype.ext
      change algebraMap F L ((g.restrictNormal F) (y : F) - (y : F)) =
        g (algebraMap F L (y : F)) - algebraMap F L (y : F)
      rw [map_sub, AlgEquiv.restrictNormal_commutes]
    rw [h1]
    exact hg _
  rw [hF, Subgroup.mem_bot] at hmem
  rw [← AlgEquiv.restrictNormal_commutes, hmem]
  rfl

end Restrict

/-! ## The Kummer step inside `L/M` -/

section Core

variable {M L : Type} [Field M] [NumberField M] [Field L] [NumberField L] [Algebra M L]
  [IsGalois M L]

/-- **Kummer step.** If `3 ∤ w(μ)` and `β³ = μ`, some element of the inertia group of `Q | w` in
`Gal(L/M)` moves `β`. -/
theorem kummer_core (w : HeightOneSpectrum (𝓞 M)) (Q : HeightOneSpectrum (𝓞 L))
    [hQw : Q.asIdeal.LiesOver w.asIdeal] {μ : M} (hμ : μ ≠ 0) (h3 : ord M w μ % 3 ≠ 0)
    {β : L} (hβ : β ^ 3 = algebraMap M L μ) :
    ∃ g ∈ Q.asIdeal.inertia (L ≃ₐ[M] L), g β ≠ β := by
  by_contra hcon
  push_neg at hcon
  set I := Q.asIdeal.inertia (L ≃ₐ[M] L) with hI
  let T : IntermediateField M L := IntermediateField.fixedField I
  haveI : NumberField T := NumberField.of_module_finite M T
  haveI : IsGalois T L := IsGalois.tower_top_of_isGalois M T L
  have hβT : β ∈ T := fun g => hcon g.1 g.2
  have hfix : T.fixingSubgroup = I := IntermediateField.fixingSubgroup_fixedField I
  -- `e(Q | w) = |I|`
  have heM : Q.asIdeal.ramificationIdx (𝓞 M) = Nat.card I :=
    (Ideal.card_inertia_eq_ramificationIdx (𝓞 M) (L ≃ₐ[M] L) Q.asIdeal).symm
  -- the inertia group of `Q` over `T` is all of `Gal(L/T)`
  have htop : Q.asIdeal.inertia (L ≃ₐ[T] L) = ⊤ := by
    rw [eq_top_iff]
    intro h _
    have hh : (T.fixingSubgroupEquiv.symm h).1 ∈ I := hfix ▸ (T.fixingSubgroupEquiv.symm h).2
    intro x
    exact hh x
  have heT : Q.asIdeal.ramificationIdx (𝓞 T) = Nat.card I := by
    rw [← Ideal.card_inertia_eq_ramificationIdx (𝓞 T) (L ≃ₐ[T] L) Q.asIdeal, htop,
      Subgroup.card_top, ← hfix]
    exact (Nat.card_congr T.fixingSubgroupEquiv.toEquiv).symm
  -- the prime of `T` below `Q`
  haveI hPT : (Q.asIdeal.under (𝓞 T)).LiesOver w.asIdeal := by
    refine ⟨?_⟩
    rw [Ideal.under_under]
    exact hQw.over
  let QT : HeightOneSpectrum (𝓞 T) :=
    ⟨Q.asIdeal.under (𝓞 T), inferInstance,
      Ideal.ne_bot_of_liesOver_of_ne_bot w.ne_bot (Q.asIdeal.under (𝓞 T))⟩
  haveI : QT.asIdeal.LiesOver w.asIdeal := hPT
  have htow := Ideal.ramificationIdx_tower (R := 𝓞 M) (q := QT.asIdeal) (r := Q.asIdeal)
  have hcard : Nat.card I ≠ 0 := Nat.card_pos.ne'
  have he1 : QT.asIdeal.ramificationIdx (𝓞 M) = 1 := by
    rw [heM, heT] at htow
    have := htow
    nlinarith [Nat.pos_of_ne_zero hcard]
  -- valuations
  have hord := R4A.ord_algebraMap w QT μ
  rw [he1] at hord
  let βT : T := ⟨β, hβT⟩
  have hβT3 : βT ^ 3 = algebraMap M T μ := by
    apply (algebraMap T L).injective
    rw [map_pow]
    exact hβ
  have hβT0 : βT ≠ 0 := by
    intro h0
    apply hμ
    have : algebraMap M T μ = 0 := by rw [← hβT3, h0]; ring
    exact (map_eq_zero_iff _ (algebraMap M T).injective).1 this
  rw [← hβT3, R2D.ord_pow QT hβT0] at hord
  apply h3
  push_cast at hord
  omega

end Core

/-! ## `Gap_KummerMoves` -/

/-- **`R5C.Gap_KummerMoves` is proved.** -/
theorem gap_KummerMoves_proved : Gap_KummerMoves := by
  intro K _ _ H _ _ _ _ _ D hX C
  obtain ⟨p, w, hp, h3p, hpw, hA1, hA0, hHun⟩ := hX
  haveI : IsGalois D.M C.L := IsGalois.tower_top_of_isGalois K D.M C.L
  obtain ⟨Q, hQ⟩ := R4A.exists_place_over (K := D.M) (M := C.L) w
  -- the valuation of `μ = a²σ(a)`
  have ha : D.a ≠ 0 := D.ha
  have hsa : D.σ D.a ≠ 0 := fun h => D.ha (by simpa using congrArg D.σ.symm h)
  have hμ : D.a ^ 2 * D.σ D.a ≠ 0 := mul_ne_zero (pow_ne_zero _ ha) hsa
  have h3 : ord D.M w (D.a ^ 2 * D.σ D.a) % 3 ≠ 0 := by
    rw [R2D.ord_mul w (pow_ne_zero _ ha) hsa, R2D.ord_pow w ha]
    push_cast
    omega
  obtain ⟨g, hg, hgβ⟩ := kummer_core w Q hμ h3 C.hβ
  let τ : C.L ≃ₐ[K] C.L := g.restrictScalars K
  have hτ : τ ∈ Q.asIdeal.inertia (C.L ≃ₐ[K] C.L) := fun x => hg x
  -- the place `v` of `K` below `w`
  let v : HeightOneSpectrum (𝓞 K) := HeightOneSpectrum.under (𝓞 K) w
  have hpv : ((p : 𝓞 K)) ∈ v.asIdeal := by
    change (p : 𝓞 K) ∈ w.asIdeal.under (𝓞 K)
    rw [Ideal.under, Ideal.mem_comap, map_natCast]
    exact hpw
  have hQv : Q.asIdeal.under (𝓞 K) = v.asIdeal := by
    change Q.asIdeal.under (𝓞 K) = w.asIdeal.under (𝓞 K)
    rw [← Ideal.under_under (B := 𝓞 D.M) Q.asIdeal, ← hQ.over]
  -- `H` is fixed: trivial inertia above `p`
  have hH : (Q.asIdeal.under (𝓞 H)).inertia (H ≃ₐ[K] H) = ⊥ := by
    haveI : (Q.asIdeal.under (𝓞 H)).LiesOver v.asIdeal := by
      refine ⟨?_⟩
      rw [Ideal.under_under, hQv]
    have he := hHun v hpv (Q.asIdeal.under (𝓞 H)) inferInstance inferInstance
    apply Subgroup.eq_bot_of_card_eq
    rw [Ideal.card_inertia_eq_ramificationIdx (𝓞 K) (H ≃ₐ[K] H), he]
  -- `H⁺_K` is fixed: unramified at every finite prime
  have hN : (Q.asIdeal.under (𝓞 (NH K))).inertia (NH K ≃ₐ[K] NH K) = ⊥ := by
    haveI : (Q.asIdeal.under (𝓞 (NH K))).LiesOver v.asIdeal := by
      refine ⟨?_⟩
      rw [Ideal.under_under, hQv]
    let QN : HeightOneSpectrum (𝓞 (NH K)) :=
      ⟨Q.asIdeal.under (𝓞 (NH K)), inferInstance,
        Ideal.ne_bot_of_liesOver_of_ne_bot v.ne_bot (Q.asIdeal.under (𝓞 (NH K)))⟩
    haveI := TauCeti.ClassFieldTheory.isUnramifiedAt_narrowHilbertClassField K QN
    exact (Ideal.isUnramifiedAt_iff_inertia_eq_bot (K := K) QN.asIdeal).1 this
  refine ⟨τ, fun x => fix_of_inertia Q.asIdeal τ hτ hH x, fun x => g.commutes x,
    fun x => fix_of_inertia Q.asIdeal τ hτ hN x, hgβ⟩

end R6D
end H10NumberFields

#print axioms H10NumberFields.R6D.kummer_core
#print axioms H10NumberFields.R6D.gap_KummerMoves_proved
