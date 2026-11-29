import MixedCorrectionBlocks
import MaskMarkedEdges
import PairedKernelEquation

/-!
# Mark descriptions of the corrected and residual polynomial matrices
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {n F : Type*} [DecidableEq n] [Field F]

private theorem mixed_sub_constant_entry (A K : Matrix n n F) (es : List (n × n)) (i j : n) :
    mixedEdgeMatrix A es i j - C (K i j) = mixedEdgeMatrix (A-K) es i j := by
  induction es with
  | nil => exact (map_sub C (A i j) (K i j)).symm
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    let f := rename (Option.some : EdgeVariables ps → Option (EdgeVariables ps)) (R := F)
    change f (mixedEdgeMatrix A ps i j) + X none * markedEdge _ a b i j - C (K i j) =
      f (mixedEdgeMatrix (A-K) ps i j) + X none * markedEdge _ a b i j
    have he : f (mixedEdgeMatrix A ps i j) - C (K i j) =
        f (mixedEdgeMatrix (A-K) ps i j) := by
      rw [← ih, map_sub, rename_C]
    rw [← he]
    abel

/-- Without crossing marks the two summands have complementary masked
lists. Each mask retains its variable indexing and makes omitted marks loops. -/
theorem mixedCorrectionPolynomial_eq_of_mask [Fintype n]
    (A K : Matrix n n F) (X : Finset n) (es : List (n × n))
    (he : ∀ a b : n, (a,b) ∈ es → (a ∈ X ↔ b ∈ X))
    (hK : ∀ i j : n, ¬(i ∈ X ∧ j ∈ X) → K i j = A i j) :
    mixedCorrectionPolynomial A K X es =
      (mixedEdgeMatrix K (es.map (maskInternalMark X))).map
        (rename (edgeVariablesMapEquiv (maskInternalMark X) es)) ∧
    mixedEdgeMatrix A es - mixedCorrectionPolynomial A K X es =
      (mixedEdgeMatrix (A-K) (es.map (maskInternalMark Xᶜ))).map
        (rename (edgeVariablesMapEquiv (maskInternalMark Xᶜ) es)) := by
  constructor
  · apply Matrix.ext
    intro i j
    exact (rename_mixedEdgeMatrix_mask_internal A K X es i j (hK i j)).symm
  · apply Matrix.ext
    intro i j
    let u := mixedEdgeMatrix A es i j
    change u - (if i ∈ X ∧ j ∈ X then C (K i j) else u) =
      rename (edgeVariablesMapEquiv (maskInternalMark Xᶜ) es)
        (mixedEdgeMatrix (A-K) (es.map (maskInternalMark Xᶜ)) i j)
    rw [rename_mixedEdgeMatrix_mask_internal (A-K) (A-K) Xᶜ es i j (fun _ => rfl)]
    by_cases h : i ∈ X ∧ j ∈ X
    · rw [if_pos h, if_neg (fun z => (Finset.mem_compl.mp z.1) h.1)]
      exact mixed_sub_constant_entry A K es i j
    · rw [if_neg h, sub_self]
      have hz : (A-K) i j = 0 := sub_eq_zero.mpr (hK i j h).symm
      by_cases hc : i ∈ Xᶜ ∧ j ∈ Xᶜ
      · rw [if_pos hc,hz,map_zero]
      · rw [if_neg hc]
        have hs : ¬(i ∈ X ↔ j ∈ X) := by
          intro hiff
          by_cases hi : i ∈ X
          · exact h ⟨hi,hiff.mp hi⟩
          · exact hc ⟨Finset.mem_compl.mpr hi,Finset.mem_compl.mpr (fun hj => hi (hiff.mpr hj))⟩
        rw [mixedEdgeMatrix_entry_eq_C_of_no_live_mark _ _ _ _ ?_,hz,map_zero]
        intro p hp _
        obtain ⟨a,b⟩ := p
        exact ⟨fun hij => hs (he i j (hij.symm ▸ hp)),
          fun hij => hs ((he j i (hij.symm ▸ hp)).symm)⟩

end MatchingRank

