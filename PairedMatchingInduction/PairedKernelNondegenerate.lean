import PairedKernelEquation
import RankSplitKernel

/-!
# Nondegenerate kernel row coordinates

If no base-field row functional vanishes on every generic kernel vector,
then a paired graph with nonzero base columns has no coordinate coloops.
The same hypothesis forces a constant column of a rank-split summand to
vanish whenever that summand has no mark touching the column vertex.
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {F K r c l : Type*} [Field F] [Field K]
  [Fintype r] [DecidableEq r] [Fintype c] [Fintype l] [DecidableEq l]

/-- No nonzero base-field linear row functional vanishes on the projection
of the right kernel to the row vertices. -/
def kernelRowNondegenerate (G : Matrix (r ⊕ c) (r ⊕ c) K) (f : F →+* K) : Prop :=
  ∀ u : r → F, u ≠ 0 →
    ∃ v : LinearMap.ker G.mulVecLin, (∑ a : r, f (u a) * v.val (Sum.inl a)) ≠ 0

/-- No coordinate of a paired mixed matrix is a coloop under kernel row
nondegeneracy and nonzero constant columns. -/
theorem paired_no_coloop_of_kernelRowNondegenerate
    (A : Matrix r (l ⊕ l) F) (es : List (PairVertex r l × PairVertex r l))
    (hmarks : ∀ p ∈ es, p.1 ≠ p.2 → ∃ a : l, p = pairEdge r a)
    (hcol : ∀ j : l ⊕ l, A.col j ≠ 0)
    (hrow : kernelRowNondegenerate (mixedFractionMatrix (pairedConstant A) es)
      ((algebraMap (MvPolynomial (EdgeVariables es) F)
        (FractionRing (MvPolynomial (EdgeVariables es) F))).comp C)) :
    ∀ a : PairVertex r l, kernelCoordinate (mixedFractionMatrix (pairedConstant A) es) a ≠ 0 := by
  classical
  let G := mixedFractionMatrix (pairedConstant A) es
  let φ : F →+* FractionRing (MvPolynomial (EdgeVariables es) F) :=
    (algebraMap (MvPolynomial (EdgeVariables es) F)
      (FractionRing (MvPolynomial (EdgeVariables es) F))).comp C
  rintro (a | j) hz
  · let u : r → F := Pi.single a 1
    have hu : u ≠ 0 := by
      intro h
      have he : u a = 0 := congrFun h a
      rw [show u a = 1 from Pi.single_eq_same _ _] at he
      exact one_ne_zero he
    obtain ⟨v,hv⟩ := hrow u hu
    apply hv
    change (∑ b : r, φ (u b) * v.val (Sum.inl b)) = 0
    rw [Finset.sum_eq_single a]
    · have he : v.val (Sum.inl a) = 0 := DFunLike.congr_fun hz v
      rw [he,mul_zero]
    · intro b _ hb
      rw [show u b = 0 from Pi.single_eq_of_ne hb _,map_zero,zero_mul]
    · simp
  · let k := pairMate j
    obtain ⟨v,hv⟩ := hrow (A.col k) (hcol k)
    apply hv
    have hzero : v.val (Sum.inr j) = 0 := DFunLike.congr_fun hz v
    apply paired_column_functional_eq_zero_of_mate_coordinate_zero A es hmarks k v
    simpa only [k,pairMate_pairMate] using hzero

omit [DecidableEq r] in
/-- Absence of a summand's column-vertex marks implies its constant
column is zero in any rank-additive split of a matrix with nondegenerate
kernel row coordinates. The two row identities express absence of marks
and identify the coefficients of the constant column. -/
theorem constant_column_eq_zero_of_rank_split
    (G G₁ G₂ : Matrix (r ⊕ c) (r ⊕ c) K) (f : F →+* K)
    (hs : G = G₁ + G₂) (hr : G.rank = G₁.rank + G₂.rank)
    (h : kernelRowNondegenerate G f)
    (i : c) (u : r → F)
    (hrow : ∀ a, G₁ (Sum.inr i) (Sum.inl a) = f (u a))
    (hcol : ∀ j : c, G₁ (Sum.inr i) (Sum.inr j) = 0) :
    u = 0 := by
  classical
  by_contra hu
  obtain ⟨v,hv⟩ := h u hu
  apply hv
  have hG : G.mulVecLin = G₁.mulVecLin + G₂.mulVecLin := by
    rw [hs]
    exact Matrix.mulVecLin_add _ _
  have hGker := ker_add_eq_inf_of_rank_split G₁.mulVecLin G₂.mulVecLin
    (by rw [← hG]; exact hr)
  have hker : v.val ∈ LinearMap.ker G₁.mulVecLin := by
    let w : r ⊕ c → K := v.val
    have hv' : w ∈ LinearMap.ker G.mulVecLin := v.property
    rw [hG,hGker] at hv'
    exact hv'.1
  have he := congrFun (LinearMap.mem_ker.mp hker) (Sum.inr i)
  change (∑ j : r ⊕ c, G₁ (Sum.inr i) j * v.val j) = 0 at he
  rw [Fintype.sum_sum_type] at he
  simpa only [hrow,hcol,zero_mul,Finset.sum_const_zero,add_zero] using he

end MatchingRank
