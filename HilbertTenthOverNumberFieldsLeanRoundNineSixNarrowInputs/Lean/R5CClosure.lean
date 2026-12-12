import Mathproof.H10NumberFields.R5CChebClass
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.FieldTheory.Normal.Closure

/-!
# the common Galois closure of Lemma 3.8, and the split of `Gap_KummerTau`

`Gap_KummerTau` (in `R5CChebClass`) asks for a common finite Galois `L/K` containing `H`, `M`, the
narrow Hilbert class field `H⁺_K` and a cube root `β` of `a²σ(a)`, together with `τ ∈ Gal(L/K)`
fixing `H`, `M`, `H⁺_K` and moving `β`. It splits into

* the **common Galois closure** (`closure_exists`, **proved**): inside an algebraic closure `Ω` of
  `K`, embed `H`, `M`, `H⁺_K` (`IsAlgClosed.lift`), take a root `β` of `X³ − a²σ(a)`, and let `L` be
  the normal closure of the compositum of the three images and `K(β)`;
* the **Kummer step** `Gap_KummerMoves`: for *every* such `L` there is `τ` fixing `H`, `M`, `H⁺_K` and
  moving `β`, i.e. `β ∉ H·M·H⁺_K` (arXiv 2612.08971 p. 19, l.1349–1352). This is the only
  arithmetic content left of Lemma 3.8's Chebotarev placement.

`gap_kummerTau_of : Gap_KummerMoves → Gap_KummerTau`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R5C

open NumberField R3A Polynomial IntermediateField

/-- A common finite Galois extension `L/K` of `H`, `M` and `H⁺_K` (as `K`-algebras) with a cube root
`β` of `a²σ(a)`. -/
structure ClosureData (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [Algebra K H]
    (D : RankOneData K) where
  L : Type
  [instField : Field L]
  [instNF : NumberField L]
  [instAlg : Algebra K L]
  [instFD : FiniteDimensional K L]
  [instGal : IsGalois K L]
  [instH : Algebra H L]
  [towH : IsScalarTower K H L]
  [instM : Algebra D.M L]
  [towM : IsScalarTower K D.M L]
  [instN : Algebra (NH K) L]
  [towN : IsScalarTower K (NH K) L]
  β : L
  hβ : β ^ 3 = algebraMap D.M L (D.a ^ 2 * D.σ D.a)

attribute [instance] ClosureData.instField ClosureData.instNF ClosureData.instAlg
  ClosureData.instFD ClosureData.instGal ClosureData.instH ClosureData.towH ClosureData.instM
  ClosureData.towM ClosureData.instN ClosureData.towN

/-- **Gap: the Kummer step of Lemma 3.8** (arXiv 2612.08971 p. 19, proof of Lemma 3.8, l.1349–1352:
"Since `w(λ) ≡ −1 (mod 3)`, the cubic Kummer extension `M(λ^{1/3})/M` ramifies at `w` while `L/M` is
unramified there. In a common Galois closure over `K`, choose an element fixing `L` and moving
`λ^{1/3}`"). For every common Galois closure `L` of `H`, `M`, `H⁺_K` with a cube root `β` of
`a²σ(a) = a³λ`, some `τ ∈ Gal(L/K)` fixes `H`, `M`, `H⁺_K` and moves `β`; equivalently
`β ∉ H·M·H⁺_K`. Proof in the paper's terms: take `Q | w` in `L`; the inertia group `I(Q | w)` lies
in `Gal(L/M)` and restricts trivially to `H` (`H/K` unramified above `p` by `Extra`) and to `H⁺_K`
(unramified at all finite primes, TauCeti `isUnramifiedAt_narrowHilbertClassField`); so
`F = H·M·H⁺_K` has `e(Q ∩ F | w) = 1` (Mathlib `card_inertia_eq_ramificationIdxIn`, multiplicativity
of `e`), while `β ∈ F` would give `3 ∣ e·w(a²σ(a))`, contradicting `w(a²σ(a)) ≡ 2 (mod 3)`. -/
def Gap_KummerMoves : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
    [FiniteDimensional K H] [IsGalois K H] (D : RankOneData K), D.Extra H →
    ∀ C : ClosureData K H D, ∃ τ : C.L ≃ₐ[K] C.L,
      (∀ x : H, τ (algebraMap H C.L x) = algebraMap H C.L x) ∧
      (∀ x : D.M, τ (algebraMap D.M C.L x) = algebraMap D.M C.L x) ∧
      (∀ x : NH K, τ (algebraMap (NH K) C.L x) = algebraMap (NH K) C.L x) ∧ τ C.β ≠ C.β

/-- **The common Galois closure exists** (proved). -/
theorem closure_exists (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H]
    [Algebra K H] [FiniteDimensional K H] (D : RankOneData K) : Nonempty (ClosureData K H D) := by
  haveI : FiniteDimensional K D.M := Module.Finite.of_basis D.basis
  let Ω := AlgebraicClosure K
  let iH : H →ₐ[K] Ω := IsAlgClosed.lift
  let iM : D.M →ₐ[K] Ω := IsAlgClosed.lift
  let iN : NH K →ₐ[K] Ω := IsAlgClosed.lift
  set c : Ω := iM (D.a ^ 2 * D.σ D.a) with hc
  obtain ⟨β, hβ⟩ := IsAlgClosed.exists_root (X ^ 3 - C c) (by
    rw [degree_X_pow_sub_C (by norm_num : 0 < 3)]; norm_num)
  have hβ3 : β ^ 3 = c := by
    rw [IsRoot, eval_sub, eval_pow, eval_X, eval_C, sub_eq_zero] at hβ
    exact hβ
  have hβi : IsIntegral K β := Algebra.IsIntegral.isIntegral β
  haveI : FiniteDimensional K K⟮β⟯ := adjoin.finiteDimensional hβi
  haveI : FiniteDimensional K iH.fieldRange :=
    LinearEquiv.finiteDimensional (AlgEquiv.ofInjectiveField iH).toLinearEquiv
  haveI : FiniteDimensional K iM.fieldRange :=
    LinearEquiv.finiteDimensional (AlgEquiv.ofInjectiveField iM).toLinearEquiv
  haveI : FiniteDimensional K iN.fieldRange :=
    LinearEquiv.finiteDimensional (AlgEquiv.ofInjectiveField iN).toLinearEquiv
  let E : IntermediateField K Ω := iH.fieldRange ⊔ iM.fieldRange ⊔ iN.fieldRange ⊔ K⟮β⟯
  let L : IntermediateField K Ω := normalClosure K E Ω
  have hEL : E ≤ L := le_normalClosure E
  haveI : FiniteDimensional K L := normalClosure.is_finiteDimensional K E Ω
  haveI : IsGalois K L := IsGalois.normalClosure_of_isSeparable K E Ω
  haveI : FiniteDimensional ℚ L := Module.Finite.trans K L
  haveI : NumberField L := ⟨⟩
  have leH : iH.fieldRange ≤ E := le_sup_left.trans (le_sup_left.trans le_sup_left)
  have leM : iM.fieldRange ≤ E := le_sup_right.trans (le_sup_left.trans le_sup_left)
  have leN : iN.fieldRange ≤ E := le_sup_right.trans le_sup_left
  have leβ : K⟮β⟯ ≤ E := le_sup_right
  have memH : ∀ x, iH x ∈ L.toSubalgebra := fun x =>
    hEL (leH (AlgHom.mem_fieldRange.2 ⟨x, rfl⟩))
  have memM : ∀ x, iM x ∈ L.toSubalgebra := fun x =>
    hEL (leM (AlgHom.mem_fieldRange.2 ⟨x, rfl⟩))
  have memN : ∀ x, iN x ∈ L.toSubalgebra := fun x =>
    hEL (leN (AlgHom.mem_fieldRange.2 ⟨x, rfl⟩))
  have memβ : β ∈ L := hEL (leβ (mem_adjoin_simple_self K β))
  letI : Algebra H L := (iH.codRestrict L.toSubalgebra memH).toRingHom.toAlgebra
  letI : Algebra D.M L := (iM.codRestrict L.toSubalgebra memM).toRingHom.toAlgebra
  letI : Algebra (NH K) L := (iN.codRestrict L.toSubalgebra memN).toRingHom.toAlgebra
  haveI : IsScalarTower K H L :=
    IsScalarTower.of_algebraMap_eq (fun x => Subtype.ext (iH.commutes x).symm)
  haveI : IsScalarTower K D.M L :=
    IsScalarTower.of_algebraMap_eq (fun x => Subtype.ext (iM.commutes x).symm)
  haveI : IsScalarTower K (NH K) L :=
    IsScalarTower.of_algebraMap_eq (fun x => Subtype.ext (iN.commutes x).symm)
  exact ⟨⟨L, ⟨β, memβ⟩, Subtype.ext hβ3⟩⟩

/-- **`Gap_KummerTau` from the Kummer step** (the common closure is `closure_exists`). -/
theorem gap_kummerTau_of (gM : Gap_KummerMoves) : Gap_KummerTau := by
  intro K _ _ H _ _ _ _ _ D hX
  obtain ⟨C⟩ := closure_exists K H D
  obtain ⟨τ, h1, h2, h3, h4⟩ := gM K H D hX C
  exact ⟨⟨C.L, C.β, C.hβ, τ, h1, h2, h3, h4⟩⟩

/-- `Gap_Lemma38_ChebClass` from the Kummer step alone. -/
theorem gap_Lemma38_ChebClass_of_moves (gM : Gap_KummerMoves) : R4D.Gap_Lemma38_ChebClass :=
  gap_Lemma38_ChebClass_of (gap_kummerTau_of gM)

end R5C
end H10NumberFields

#print axioms H10NumberFields.R5C.closure_exists
#print axioms H10NumberFields.R5C.gap_kummerTau_of
#print axioms H10NumberFields.R5C.gap_Lemma38_ChebClass_of_moves
