import Mathproof.H10NumberFields.R8CKerTors
import TauCeti.AlgebraicGeometry.EllipticCurve.GaloisCohomology.Isogeny.Cardinality

/-!
# `deg π = 3` and `Gap_GoodLocal` proved

* `degree_one_sub_eq_three`: in `End(E)`, `ρ³ = 1`, `ρ ≠ 1`, `deg ρ = 1` give `deg(1 − ρ) = 3`
  (`(1 − ρ)(1 + ρ)(1 − ρ) = 3`, `1 + ρ = −ρ²`, degree multiplicative, `deg 3 = 9`).
  Hence `#E_a[π] = 3` over every extension of `M` (TauCeti `natCard_kerCoeff_eq_degree`).
* `card_ker_explicitRes1_le`: for a topological group `G`, a subgroup `S` and `σ` such that
  `S ∪ {σ}` generates a dense subgroup, the classes in `H¹(G, A)` restricting to zero on `S`
  number at most `#A` (`A` finite, `T1`). Proof: normalise a representative to vanish on `S`; it
  is then determined by its value at `σ` (TauCeti
  `eq_of_mem_Z1_of_eqOn_of_topologicalClosure_closure_eq_top`).
* With `S` = inertia and `σ` an arithmetic Frobenius lift (TauCeti
  `topologicalClosure_zpowers_sup_inertiaSubgroup`), every `unrQ q` has at most `3` elements, so
  `#UT ≤ 27`: **`gap_GoodLocal_proved`**.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8C

open TauCeti TauCeti.Isogeny TauCeti.ContCohomology NumberField IsDedekindDomain WeierstrassCurve
open scoped Classical

noncomputable section

/-! ### The degree of `1 − ρ` -/

theorem one_add_add_sq_eq_zero {R : Type*} [Ring R] [IsDomain R] (ρ : R) (h3 : ρ ^ 3 = 1)
    (h1 : ρ ≠ 1) : 1 + ρ + ρ ^ 2 = 0 := by
  have e : (ρ - 1) * (1 + ρ + ρ ^ 2) = ρ ^ 3 - 1 := by noncomm_ring
  rw [h3, sub_self] at e
  rcases mul_eq_zero.mp e with h | h
  · exact absurd (sub_eq_zero.mp h) h1
  · exact h

theorem degree_one_sub_eq_three {K : Type*} [Field K] {W : WeierstrassCurve K} [W.IsElliptic]
    (ρ : Hom W.toAffine W.toAffine) (h3 : ρ ^ 3 = 1) (h1 : ρ ≠ 1) (hρ : ρ.degree = 1) :
    (1 - ρ).degree = 3 := by
  have hs := one_add_add_sq_eq_zero ρ h3 h1
  have hmul : ∀ f g : Hom W.toAffine W.toAffine, (f * g).degree = f.degree * g.degree :=
    fun f g => by rw [Hom.mul_def, Hom.degree_comp]
  have hneg : (1 + ρ).degree = 1 := by
    have e : 1 + ρ = (-1 : ℤ) • (ρ * ρ) := by
      rw [neg_one_zsmul]
      have : 1 + ρ = (1 + ρ + ρ ^ 2) - ρ * ρ := by noncomm_ring
      rw [this, hs, zero_sub]
    rw [e, Hom.degree_zsmul, hmul, hρ]
    rfl
  have e9 : ((1 - ρ) * (1 + ρ) * (1 - ρ)).degree = 9 := by
    have e : (1 - ρ) * (1 + ρ) * (1 - ρ) = (3 : ℕ) • (1 : Hom W.toAffine W.toAffine) +
        (ρ ^ 3 - 1) - (1 + ρ + ρ ^ 2) := by noncomm_ring
    rw [e, h3, hs, sub_self, add_zero, sub_zero, Hom.degree_nsmul, Hom.one_def, Hom.degree_id]
    norm_num
  rw [hmul, hmul, hneg, mul_one] at e9
  have hd : (1 - ρ).degree * (1 - ρ).degree = 3 * 3 := e9
  exact Nat.mul_self_inj.mp hd

section Curve

variable {M : Type} [Field M] [NumberField M] [DecidableEq M] {ω : M} {a : M}

theorem degree_rhoH (hω : ω ^ 2 + ω + 1 = 0) (ha : a ≠ 0) : (rhoH hω ha).degree = 1 := by
  haveI := R2A.isElliptic_Wa ha
  rw [rhoH, Hom.degree_ofIsogeny, rhoW, degree_variableChangeIsogeny]

theorem degree_psiW (hω : ω ^ 2 + ω + 1 = 0) (ha : a ≠ 0) : (psiW hω ha).degree = 3 := by
  haveI := R2A.isElliptic_Wa ha
  rw [← Hom.degree_ofIsogeny, ofIsogeny_psiW, piW_eq]
  exact degree_one_sub_eq_three _ (rhoH_cube hω ha) (rhoH_ne_one hω ha) (degree_rhoH hω ha)

/-- **`#E_a[π](Lˢ) = 3`** over every extension `L/M`. -/
theorem natCard_kerCoeff_local (hω : ω ^ 2 + ω + 1 = 0) (ha : a ≠ 0) (L : Type) [Field L]
    [Algebra M L] [((R2A.Wa a)⁄L).IsElliptic] :
    Nat.card (haveI := R2A.isElliptic_Wa ha;
      Hom.ofIsogeny ((psiW hω ha).baseChange L)).KerCoeff = 3 := by
  haveI := R2A.isElliptic_Wa ha
  haveI := isSeparable_of_charZero (psiW hω ha)
  haveI := Isogeny.isSeparable_map (psiW hω ha) (algebraMap M L)
  rw [Isogeny.natCard_kerCoeff_eq_degree]
  exact (Isogeny.degree_map (psiW hω ha) (algebraMap M L)).trans (degree_psiW hω ha)

end Curve

/-! ### Unramified classes are determined by their value at Frobenius -/

theorem card_ker_explicitRes1_le {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] {A : Type*} [AddCommGroup A] [TopologicalSpace A]
    [IsTopologicalAddGroup A] [T1Space A] [DistribMulAction G A] [ContinuousSMul G A] [Finite A]
    (S : Subgroup G) (σ : G)
    (hσ : (Subgroup.closure (insert σ (S : Set G))).topologicalClosure = ⊤) :
    Finite (explicitRes1 G A S).ker ∧ Nat.card (explicitRes1 G A S).ker ≤ Nat.card A := by
  have key : ∀ c : (explicitRes1 G A S).ker, ∃ f : Z1 G A,
      (f : H1 G A) = c ∧ ∀ s ∈ S, (f : G → A) s = 0 := by
    rintro ⟨c, hc⟩
    obtain ⟨f, rfl⟩ := QuotientAddGroup.mk_surjective c
    rw [AddMonoidHom.mem_ker, explicitRes1_mk, H1pi_eq_zero_iff] at hc
    obtain ⟨m, hm⟩ := hc
    refine ⟨f - ⟨d0 G A m, B1_le_Z1 G A (d0_mem_B1 m)⟩, ?_, fun s hs => ?_⟩
    · show ((f - ⟨d0 G A m, B1_le_Z1 G A (d0_mem_B1 m)⟩ : Z1 G A) : H1 G A) = (f : H1 G A)
      rw [H1pi_eq_iff]
      have : ((f - ⟨d0 G A m, B1_le_Z1 G A (d0_mem_B1 m)⟩ : Z1 G A) : G → A) - (f : G → A) =
          d0 G A (-m) := by
        ext g
        simp only [AddSubgroup.coe_sub, Pi.sub_apply, d0_apply, smul_neg]
        abel
      rw [this]
      exact d0_mem_B1 _
    · have h := congrFun hm ⟨s, hs⟩
      have h' : (f : G → A) s = d0 G A m s := h.symm
      show (f : G → A) s - d0 G A m s = 0
      rw [h', sub_self]
  choose rep hrep using key
  let φ : (explicitRes1 G A S).ker → A := fun c => (rep c : G → A) σ
  have hinj : Function.Injective φ := by
    intro c₁ c₂ h
    have he : (rep c₁ : G → A) = rep c₂ :=
      eq_of_mem_Z1_of_eqOn_of_topologicalClosure_closure_eq_top (rep c₁).2 (rep c₂).2 hσ
        (by
          intro g hg
          rcases hg with rfl | hg
          · exact h
          · rw [(hrep c₁).2 g hg, (hrep c₂).2 g hg])
    have hc : (rep c₁) = rep c₂ := Subtype.ext he
    apply Subtype.ext
    rw [← (hrep c₁).1, ← (hrep c₂).1, hc]
  exact ⟨Finite.of_injective φ hinj, Nat.card_le_card_of_injective φ hinj⟩

/-- The Frobenius-and-inertia density, transported to TauCeti's `AbsoluteGaloisGroup`. -/
theorem dense_frob_inertia (L : Type*) [Field L] [ValuativeRel L] [TopologicalSpace L]
    [IsNonarchimedeanLocalField L] :
    ∃ σ : AbsoluteGaloisGroup L,
      (Subgroup.closure (insert σ ((inertiaSubgroup L).map
        (absoluteGaloisGroupRestrictEquiv L).toMonoidHom : Set (AbsoluteGaloisGroup L)))).topologicalClosure
        = ⊤ := by
  obtain ⟨σ, hσ⟩ := exists_isArithFrobeniusLift L
  have hd := hσ.topologicalClosure_zpowers_sup_inertiaSubgroup
  set e := absoluteGaloisGroupRestrictEquiv L
  refine ⟨e σ, ?_⟩
  have hcl : Subgroup.closure (insert (e σ) ((inertiaSubgroup L).map e.toMonoidHom :
      Set (AbsoluteGaloisGroup L))) =
      (Subgroup.zpowers σ ⊔ inertiaSubgroup L).map e.toMonoidHom := by
    rw [Set.insert_eq, Subgroup.closure_union, Subgroup.closure_eq, Subgroup.map_sup,
      MonoidHom.map_zpowers, ← Subgroup.zpowers_eq_closure]
    rfl
  rw [hcl, eq_top_iff]
  intro g _
  rw [← SetLike.mem_coe, Subgroup.topologicalClosure_coe, Subgroup.coe_map]
  have hg : e.symm g ∈ closure ((Subgroup.zpowers σ ⊔ inertiaSubgroup L :
      Subgroup (Field.absoluteGaloisGroup L)) : Set (Field.absoluteGaloisGroup L)) := by
    rw [← Subgroup.topologicalClosure_coe, hd]
    exact Subgroup.mem_top _
  have := mem_closure_image (e.continuous.continuousAt) hg
  have hge : e.toHomeomorph (e.symm g) = g := e.apply_symm_apply g
  rw [hge] at this
  exact this

/-! ### `Gap_GoodLocal` -/

section Curve2

variable {M : Type} [Field M] [NumberField M] [DecidableEq M] {ω : M} {a : M}

theorem card_unrQ_le (hω : ω ^ 2 + ω + 1 = 0) (ha : a ≠ 0) (q : HeightOneSpectrum (𝓞 M)) :
    Finite (unrQ hω ha q) ∧ Nat.card (unrQ hω ha q) ≤ 3 := by
  haveI := R2A.isElliptic_Wa ha
  haveI : Finite (𝓞 M ⧸ q.asIdeal) := Ring.HasFiniteQuotients.finiteQuotient q.ne_bot
  obtain ⟨σ, hσ⟩ := dense_frob_inertia (q.adicCompletion M)
  have h3 := natCard_kerCoeff_local hω ha (q.adicCompletion M)
  have hne : (3 : ℕ) ≠ 0 := by norm_num
  rw [← h3] at hne
  haveI := Nat.finite_of_card_ne_zero hne
  obtain ⟨hf, hc⟩ := card_ker_explicitRes1_le
    (A := (Hom.ofIsogeny ((psiW hω ha).baseChange (q.adicCompletion M))).KerCoeff) _ σ hσ
  exact ⟨hf, hc.trans h3.le⟩

theorem finite_card_UT (hω : ω ^ 2 + ω + 1 = 0) (ha : a ≠ 0) (q : Fin 3 → HeightOneSpectrum (𝓞 M)) :
    Finite (UT hω ha q) ∧ Nat.card (UT hω ha q) ≤ 27 := by
  let e : UT hω ha q ≃ ((i : Fin 3) → unrQ hω ha (q i)) :=
    { toFun := fun x i => ⟨x.1 i, x.2 i (Set.mem_univ i)⟩
      invFun := fun y => ⟨fun i => (y i).1, fun i _ => (y i).2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  haveI : ∀ i, Finite (unrQ hω ha (q i)) := fun i => (card_unrQ_le hω ha (q i)).1
  refine ⟨Finite.of_equiv _ e.symm, ?_⟩
  rw [Nat.card_congr e, Nat.card_pi, Fin.prod_univ_three]
  have h := fun i => (card_unrQ_le hω ha (q i)).2
  calc Nat.card (unrQ hω ha (q 0)) * Nat.card (unrQ hω ha (q 1)) * Nat.card (unrQ hω ha (q 2))
      ≤ 3 * 3 * 3 := Nat.mul_le_mul (Nat.mul_le_mul (h 0) (h 1)) (h 2)
    _ = 27 := by norm_num

/-- **`Gap_GoodLocal` proved.** -/
theorem gap_GoodLocal_proved : Gap_GoodLocal := fun D _ _ h ha => finite_card_UT D.hω ha (D.qs h)

end Curve2

end

end R8C
end H10NumberFields

#print axioms H10NumberFields.R8C.degree_psiW
#print axioms H10NumberFields.R8C.card_ker_explicitRes1_le
#print axioms H10NumberFields.R8C.gap_GoodLocal_proved
