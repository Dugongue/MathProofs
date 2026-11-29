import MixedCorrectionMasks

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

private theorem fraction_rank_rename_of_skew {s t : Type*} (e : s ≃ t)
    (A : Matrix n n (MvPolynomial s F)) (h : ∀ i j, A i j = -A j i) :
    ((A.map (rename e)).map (algebraMap _ (FractionRing (MvPolynomial t F)))).rank =
      (A.map (algebraMap _ (FractionRing (MvPolynomial s F)))).rank := by
  let f := rename e (R := F)
  let g := rename e.symm (R := F)
  have hgf : g.comp f = AlgHom.id F _ := by
    ext v
    simp [f,g]
  have hA : (A.map f).map g = A := by
    apply Matrix.ext
    intro i j
    exact AlgHom.congr_fun hgf (A i j)
  have hB (i j : n) : (A.map f) i j = -(A.map f) j i := by
    change f (A i j) = -f (A j i)
    rw [h i j,map_neg]
  have hle := fraction_rank_map_le_of_skew A h f.toRingHom
  have hge := fraction_rank_map_le_of_skew (A.map f) hB g.toRingHom
  change (((A.map f).map g).map (algebraMap _ (FractionRing (MvPolynomial s F)))).rank ≤
    ((A.map f).map (algebraMap _ (FractionRing (MvPolynomial t F)))).rank at hge
  rw [hA] at hge
  exact le_antisymm hle hge

/-- The two generic ranks are computed by the independently marked lists
with the opposite side's marks replaced by loops. -/
theorem mixedCorrectionFraction_rank_masks
    (A K : Matrix n n F) (X : Finset n) (es : List (n × n))
    (he : ∀ a b : n, (a,b) ∈ es → (a ∈ X ↔ b ∈ X))
    (hK : ∀ i j : n, ¬(i ∈ X ∧ j ∈ X) → K i j = A i j)
    (hsA : ∀ i j, A i j = -A j i) (hsK : ∀ i j, K i j = -K j i) :
    (mixedCorrectionFraction A K X es).rank =
      (mixedFractionMatrix K (es.map (maskInternalMark X))).rank ∧
    (mixedFractionMatrix A es - mixedCorrectionFraction A K X es).rank =
      (mixedFractionMatrix (A-K) (es.map (maskInternalMark Xᶜ))).rank := by
  obtain ⟨hmQ,hmP⟩ := mixedCorrectionPolynomial_eq_of_mask A K X es he hK
  have hsD (i j : n) : (A-K) i j = -(A-K) j i := by
    simp only [Matrix.sub_apply, hsA i j, hsK i j]
    abel
  constructor
  · unfold mixedCorrectionFraction
    rw [hmQ]
    exact fraction_rank_rename_of_skew _ _ (mixedEdgeMatrix_skew K hsK _)
  · let u := algebraMap (MvPolynomial (EdgeVariables es) F) (FractionRing (MvPolynomial (EdgeVariables es) F))
    have hmap : (mixedEdgeMatrix A es - mixedCorrectionPolynomial A K X es).map u =
        mixedFractionMatrix A es - mixedCorrectionFraction A K X es := by
      apply Matrix.ext
      intro i j
      exact map_sub u _ _
    rw [← hmap,hmP]
    exact fraction_rank_rename_of_skew _ _ (mixedEdgeMatrix_skew (A-K) hsD _)

end MatchingRank

