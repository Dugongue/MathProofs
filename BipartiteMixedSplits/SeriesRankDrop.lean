import ExteriorAvoidance

/-!
# Rank loss at a series class

On a full proportionality class of nonzero kernel coordinates, the coordinate
image is one-dimensional. Deleting the columns loses precisely the class
size minus one. When exterior column and principal ranks agree, the same
formula applies to the exterior principal block.
-/

open Finset Matrix

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

/-- Deleting a nonempty class of proportional nonzero kernel coordinates
lowers column rank by precisely the size of that class minus one. -/
theorem rank_eq_exterior_add_series_card_sub_one
    (A : Matrix n n F) (x : n) (hx : kernelCoordinate A x ≠ 0) (X : Finset n)
    (hX : ∀ a, a ∈ X ↔ Quotient.mk (kernelSeriesSetoid A) a =
      Quotient.mk (kernelSeriesSetoid A) x)
    (hr : (A.submatrix id (Subtype.val : ↥Xᶜ → n)).rank = (principal A Xᶜ).rank) :
    A.rank = (principal A Xᶜ).rank + (X.card - 1) := by
  classical
  let P := (projectCoordinates F X).domRestrict (LinearMap.ker A.mulVecLin)
  let W := LinearMap.range P
  have hcoef (a : ↥X) : ∃ c : F, c ≠ 0 ∧
      kernelCoordinate A a.val = c • kernelCoordinate A x :=
    Quotient.exact ((hX a.val).mp a.property).symm
  choose c hc hcEq using hcoef
  let a₀ : ↥X := ⟨x,(hX x).mpr rfl⟩
  have hc0 : c ≠ 0 := fun hz => hc a₀ (congrFun hz a₀)
  have hW : W ≤ Submodule.span F {c} := by
    rintro _ ⟨v,rfl⟩
    refine Submodule.mem_span_singleton.mpr ⟨kernelCoordinate A x v,?_⟩
    funext a
    change kernelCoordinate A x v * c a = kernelCoordinate A a.val v
    rw [hcEq a,LinearMap.smul_apply,smul_eq_mul,mul_comm]
  have hd := Submodule.finrank_mono hW
  rw [finrank_span_singleton hc0] at hd
  obtain ⟨v,hv⟩ := DFunLike.ne_iff.mp hx
  have hPv : P v ≠ 0 := fun hz => hv (congrFun hz a₀)
  have hspan : Submodule.span F {P v} ≤ W := by
    apply Submodule.span_le.mpr
    intro y hy
    rw [Set.mem_singleton_iff.mp hy]
    exact LinearMap.mem_range_self P v
  have hd' := Submodule.finrank_mono hspan
  rw [finrank_span_singleton hPv] at hd'
  have hdim : Module.finrank F W = 1 := le_antisymm hd hd'
  let e : {i // i ∉ X} ≃ ↥Xᶜ := Equiv.subtypeEquivRight (fun _ => Finset.mem_compl.symm)
  have hEq : (A.submatrix id (Subtype.val : {i // i ∉ X} → n)).rank =
      (A.submatrix id (Subtype.val : ↥Xᶜ → n)).rank :=
    Matrix.rank_submatrix (A.submatrix id Subtype.val) (Equiv.refl n) e
  have h := rank_omit_columns_add_card A X
  change _ + X.card = A.rank + Module.finrank F W at h
  rw [hEq,hr,hdim] at h
  have hpos : 0 < X.card := Finset.card_pos.mpr ⟨x,a₀.property⟩
  omega

end MatchingRank
