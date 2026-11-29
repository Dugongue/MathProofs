import GenericEdgeRank

/-!
# Rank under specialization of an alternating polynomial matrix
-/

open Finset Matrix

namespace MatchingRank

variable {n P Q : Type*} [Fintype n] [DecidableEq n]
  [CommRing P] [IsDomain P] [CommRing Q] [IsDomain Q]

/-- A specialization into any domain cannot increase generic rank. -/
theorem fraction_rank_map_le_of_skew (A : Matrix n n P)
    (hskew : ∀ i j, A i j = -A j i) (φ : P →+* Q) :
    ((A.map φ).map (algebraMap Q (FractionRing Q))).rank ≤
      (A.map (algebraMap P (FractionRing P))).rank := by
  let u : P →+* FractionRing P := algebraMap P (FractionRing P)
  let v : P →+* FractionRing Q := (algebraMap Q (FractionRing Q)).comp φ
  let H := A.map v
  have hH (i j : n) : H i j = -H j i := by
    change v (A i j) = -v (A j i)
    rw [hskew i j, map_neg]
  have hnil : (principal H ∅).det ≠ 0 := by
    rw [Matrix.det_isEmpty]
    exact one_ne_zero
  obtain ⟨s, _, hc, hs⟩ := exists_full_rank_principal_superset H hH ∅ hnil
  have hvs : (principal H s).det = v (principal A s).det := by
    change (v.mapMatrix (principal A s)).det = _
    exact (RingHom.map_det v _).symm
  have hus : (principal (A.map u) s).det = u (principal A s).det := by
    change (u.mapMatrix (principal A s)).det = _
    exact (RingHom.map_det u _).symm
  have hsA : (principal A s).det ≠ 0 := by
    intro h
    rw [hvs, h, map_zero] at hs
    exact hs rfl
  have hsU : (principal (A.map u) s).det ≠ 0 := by
    rw [hus]
    exact map_ne_zero_iff u (IsFractionRing.injective P (FractionRing P)) |>.mpr hsA
  have hr := Matrix.rank_submatrix_le (A.map u) (Subtype.val : s → n) (Subtype.val : s → n)
  rw [Matrix.rank_of_det_ne_zero hsU, Fintype.card_coe, hc] at hr
  exact hr

/-- If specialization preserves the rank of a rank-additive alternating sum, it
preserves both summand ranks and their additivity. -/
theorem fraction_rank_pair_eq_of_sum_specialization
    (A B : Matrix n n P)
    (hsA : ∀ i j, A i j = -A j i) (hsB : ∀ i j, B i j = -B j i)
    (φ : P →+* Q) :
    let u := algebraMap P (FractionRing P)
    let v := (algebraMap Q (FractionRing Q)).comp φ
    (A.map u + B.map u).rank = (A.map u).rank + (B.map u).rank →
    (A.map v + B.map v).rank = (A.map u + B.map u).rank →
    (A.map v).rank = (A.map u).rank ∧ (B.map v).rank = (B.map u).rank ∧
      (A.map v + B.map v).rank = (A.map v).rank + (B.map v).rank := by
  intro u v hsum hspec
  have ha : (A.map v).rank ≤ (A.map u).rank := fraction_rank_map_le_of_skew A hsA φ
  have hb : (B.map v).rank ≤ (B.map u).rank := fraction_rank_map_le_of_skew B hsB φ
  let U := LinearMap.range (A.map v).mulVecLin
  let W := LinearMap.range (B.map v).mulVecLin
  have hsub : LinearMap.range (A.map v + B.map v).mulVecLin ≤ U ⊔ W := by
    rintro y ⟨x,hx⟩
    rw [← hx]
    change (A.map v + B.map v) *ᵥ x ∈ U ⊔ W
    rw [Matrix.add_mulVec]
    exact Submodule.add_mem_sup ⟨x,rfl⟩ ⟨x,rfl⟩
  have hr : (A.map v + B.map v).rank ≤ (A.map v).rank + (B.map v).rank :=
    (Submodule.finrank_mono hsub).trans (Submodule.finrank_add_le_finrank_add_finrank U W)
  omega

end MatchingRank
