import SaturatedMarks
import SeriesPrincipal

/-!
# Series classes of a rank-saturated mixed graph

For a mixed graph with no coordinate coloops, rank-preserving saturation gives
exactly the complete graphs on classes of proportional kernel coordinates.
-/

open Finset Matrix

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

/-- Proportional kernel coordinates, using a nonzero scalar. -/
def kernelSeriesSetoid (A : Matrix n n F) : Setoid n where
  r a b := ∃ c : F, c ≠ 0 ∧ kernelCoordinate A b = c • kernelCoordinate A a
  iseqv :=
    ⟨fun a => ⟨1,one_ne_zero,by simp⟩,
      fun ⟨c,hc,he⟩ => ⟨c⁻¹,inv_ne_zero hc,by rw [he,smul_smul,inv_mul_cancel₀ hc,one_smul]⟩,
      fun ⟨c,hc,he⟩ ⟨d,hd,hf⟩ =>
        ⟨d*c,mul_ne_zero hd hc,by rw [hf,he,mul_smul]⟩⟩

private theorem kernelCoordinate_ne_zero_of_avoiding_principal
    (A : Matrix n n F) (i : n) (s : Finset n) (hi : i ∉ s)
    (hc : s.card = A.rank) (hd : (principal A s).det ≠ 0) :
    kernelCoordinate A i ≠ 0 := by
  intro h
  have hdrop := (kernelCoordinate_eq_zero_iff_column_deletion_rank_lt A i).mp h
  let j : ↥s → {x // x ∉ ({i} : Finset n)} := fun a =>
    ⟨a.val,fun ha => hi ((Finset.mem_singleton.mp ha) ▸ a.property)⟩
  let B := A.submatrix id (Subtype.val : {x // x ∉ ({i} : Finset n)} → n)
  have hle := Matrix.rank_submatrix_le B (Subtype.val : ↥s → n) j
  change (principal A s).rank ≤ B.rank at hle
  rw [Matrix.rank_of_det_ne_zero hd,Fintype.card_coe,hc] at hle
  exact (not_lt_of_ge hle) hdrop

private theorem complement_pair_eq (a b : n) :
    ((Finset.univ : Finset n).erase a).erase b = ({a,b} : Finset n)ᶜ := by
  ext x
  simp only [Finset.mem_erase,Finset.mem_univ,and_true,Finset.mem_compl,
    Finset.mem_insert,Finset.mem_singleton]
  tauto

/-- Rank-preserving saturation completes the series classes of a mixed graph
with no coloops. The no-coloop hypothesis is stated by its principal-minor witnesses. -/
theorem exists_complete_series_mark_extension
    (A : Matrix n n F) (hd : ∀ a, A a a = 0) (hs : ∀ a b, A a b = -A b a)
    (E : Finset (n × n))
    (havoid : ∀ a : n, ∃ s : Finset n, a ∉ s ∧
      s.card = (mixedFractionMatrix A E.toList).rank ∧
      (principal (mixedFractionMatrix A E.toList) s).det ≠ 0) :
    ∃ S : Finset (n × n), E ⊆ S ∧
      (mixedFractionMatrix A S.toList).rank = (mixedFractionMatrix A E.toList).rank ∧
      (∀ a, kernelCoordinate (mixedFractionMatrix A S.toList) a ≠ 0) ∧
      ∀ a b : n, a ≠ b →
        ((a,b) ∈ S ↔
          Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A S.toList)) a =
          Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A S.toList)) b) := by
  obtain ⟨S,hsub,hr,hsat⟩ := exists_rank_saturated_edges A hd hs E
  let G := mixedFractionMatrix A S.toList
  have hmem (e : n × n) : e ∈ E.toList → e ∈ S.toList :=
    fun h => Finset.mem_toList.mpr (hsub (Finset.mem_toList.mp h))
  have hav := preserves_principal_avoidance_of_rank_preserving_mark_extension A hd hs hmem
    hr.symm havoid
  have hn (a : n) : kernelCoordinate G a ≠ 0 := by
    obtain ⟨s,ha,hc,hdet⟩ := hav a
    exact kernelCoordinate_ne_zero_of_avoiding_principal G a s ha hc hdet
  have hGdiag (a : n) : G a a = 0 := by
    change algebraMap _ _ (mixedEdgeMatrix A S.toList a a) = 0
    rw [mixedEdgeMatrix_diag A hd S.toList a,map_zero]
  refine ⟨S,hsub,hr,hn,fun a b hab => ?_⟩
  rw [hsat a b hab, complement_pair_eq,
    ← kernel_coordinates_proportional_iff_principal_drop G hGdiag
      (mixed_fraction_matrix_skew A hs S.toList) hab (hn a)]
  constructor
  · rintro ⟨c,hc⟩
    apply Quotient.sound
    refine ⟨c,?_,hc⟩
    intro hz
    rw [hz,zero_smul] at hc
    exact hn b hc
  · intro h
    obtain ⟨c,_,hc⟩ := Quotient.exact h
    exact ⟨c,hc⟩

end MatchingRank
