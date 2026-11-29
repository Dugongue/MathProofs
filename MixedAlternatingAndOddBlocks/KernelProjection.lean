import SkewPrincipal

/-!
# Rank lost under coordinated column deletion

The formula expresses the rank lost by deleting a set of columns in terms of the
projection of the original kernel to the deleted coordinates.
-/

open Finset Function Matrix Module

namespace MatchingRank

variable {F : Type*} [Field F]

/-- Restriction of either of two maps to the kernel of the other yields the same
rank difference. -/
theorem finrank_range_restrict_ker_add
    {V W U : Type*} [AddCommGroup V] [AddCommGroup W] [AddCommGroup U]
    [Module F V] [Module F W] [Module F U] [FiniteDimensional F V]
    (A : V →ₗ[F] W) (P : V →ₗ[F] U) :
    finrank F (LinearMap.range (A.domRestrict (LinearMap.ker P))) +
      finrank F (LinearMap.range P) =
    finrank F (LinearMap.range A) +
      finrank F (LinearMap.range (P.domRestrict (LinearMap.ker A))) := by
  let a := A.domRestrict (LinearMap.ker P)
  let p := P.domRestrict (LinearMap.ker A)
  let e : LinearMap.ker a ≃ₗ[F] LinearMap.ker p :=
    { toFun := fun x => ⟨⟨x.val.val, x.property⟩, x.val.property⟩
      invFun := fun x => ⟨⟨x.val.val, x.property⟩, x.val.property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have he := e.finrank_eq
  have ha := LinearMap.finrank_range_add_finrank_ker A
  have hp := LinearMap.finrank_range_add_finrank_ker P
  have hka := LinearMap.finrank_range_add_finrank_ker a
  have hkp := LinearMap.finrank_range_add_finrank_ker p
  change finrank F (LinearMap.range a) + finrank F (LinearMap.range P) =
    finrank F (LinearMap.range A) + finrank F (LinearMap.range p)
  omega

variable {m n : Type*} [Fintype n] [DecidableEq n]

/-- Restrict a coordinate function to a finite set of coordinate indices. -/
def projectCoordinates (F : Type*) [Field F] (s : Finset n) :
    (n → F) →ₗ[F] ({i // i ∈ s} → F) where
  toFun := fun v i => v i.val
  map_add' := fun _ _ => rfl
  map_smul' := fun _ _ => rfl

omit [Fintype n] in
private theorem projectCoordinates_surjective (s : Finset n) :
    Surjective (projectCoordinates F s) := by
  intro v
  refine ⟨fun i => if hi : i ∈ s then v ⟨i, hi⟩ else 0, ?_⟩
  funext i
  change (if hi : i.val ∈ s then v ⟨i.val, hi⟩ else 0) = v i
  rw [dif_pos i.property]

private def insertOutside (F : Type*) [Field F] (s : Finset n) :
    ({i // i ∉ s} → F) →ₗ[F] (n → F) where
  toFun := fun v i => if hi : i ∈ s then 0 else v ⟨i, hi⟩
  map_add' := by
    intro a b
    funext i
    by_cases hi : i ∈ s <;> simp [hi]
  map_smul' := by
    intro a b
    funext i
    by_cases hi : i ∈ s <;> simp [hi]

private noncomputable def outsideEquivKer (F : Type*) [Field F] (s : Finset n) :
    ({i // i ∉ s} → F) ≃ₗ[F] LinearMap.ker (projectCoordinates F s) :=
  LinearEquiv.ofBijective
    ((insertOutside F s).codRestrict _ fun v => by
      rw [LinearMap.mem_ker]
      funext i
      change (if hi : i.val ∈ s then 0 else v ⟨i.val, hi⟩) = 0
      rw [dif_pos i.property])
    ⟨fun a b hab => by
      funext i
      have h := congrArg (fun x : LinearMap.ker (projectCoordinates F s) => x.val i.val) hab
      change (if hi : i.val ∈ s then 0 else a ⟨i.val, hi⟩) =
        (if hi : i.val ∈ s then 0 else b ⟨i.val, hi⟩) at h
      rwa [dif_neg i.property, dif_neg i.property] at h,
      fun v => by
        refine ⟨fun i => v.val i.val, ?_⟩
        apply Subtype.ext
        funext i
        change (if hi : i ∈ s then 0 else v.val i) = v.val i
        split
        · rename_i hi
          exact (congrFun v.property ⟨i, hi⟩).symm
        · rfl⟩

/-- Deleting columns indexed by s loses their cardinality minus the dimension of the
kernel's coordinate image on s. -/
theorem rank_omit_columns_add_card (A : Matrix m n F) (s : Finset n) :
    (A.submatrix id (Subtype.val : {i // i ∉ s} → n)).rank + s.card =
      A.rank + finrank F (LinearMap.range
        ((projectCoordinates F s).domRestrict (LinearMap.ker A.mulVecLin))) := by
  let P := projectCoordinates F s
  let E := outsideEquivKer F s
  let B := A.submatrix id (Subtype.val : {i // i ∉ s} → n)
  have hB : B.mulVecLin = (A.mulVecLin.domRestrict (LinearMap.ker P)).comp E.toLinearMap := by
    apply LinearMap.ext
    intro v
    funext j
    change (∑ i : {i // i ∉ s}, A j i.val * v i) =
      ∑ i : n, A j i * ((insertOutside F s) v) i
    have hval (i : {i // i ∉ s}) : (insertOutside F s) v i.val = v i := by
      change (if hi : i.val ∈ s then 0 else v ⟨i.val, hi⟩) = v i
      rw [dif_neg i.property]
    calc
      (∑ i : {i // i ∉ s}, A j i.val * v i) =
          ∑ i : {i // i ∉ s}, A j i.val * (insertOutside F s) v i.val := by
        simp only [hval]
      _ = ∑ i ∈ sᶜ, A j i * (insertOutside F s) v i :=
        (Finset.sum_subtype (p := fun i : n => i ∉ s) (F := inferInstance) sᶜ
          (fun _ => Finset.mem_compl) (fun i => A j i * (insertOutside F s) v i)).symm
      _ = ∑ i : n, A j i * (insertOutside F s) v i := by
        apply Finset.sum_subset (Finset.subset_univ _)
        intro i _ hi
        have hs : i ∈ s := by simpa only [Finset.mem_compl, not_not] using hi
        simp [insertOutside, hs]
  have hBr : B.rank = finrank F (LinearMap.range (A.mulVecLin.domRestrict (LinearMap.ker P))) := by
    rw [Matrix.rank, hB, LinearMap.range_comp, LinearEquiv.range, Submodule.map_top]
  have hPr : finrank F (LinearMap.range P) = s.card := by
    rw [LinearMap.range_eq_top.mpr (projectCoordinates_surjective s),
      finrank_top, Module.finrank_pi, Fintype.card_coe]
  have h := finrank_range_restrict_ker_add A.mulVecLin P
  change B.rank + s.card = A.rank + finrank F
    (LinearMap.range (P.domRestrict (LinearMap.ker A.mulVecLin)))
  rw [hBr, ← hPr]
  exact h

end MatchingRank
