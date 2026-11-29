import PairedRowColoop
import Mathlib.LinearAlgebra.Dual.Lemmas

open Matrix Module

namespace MatchingRank

variable {F ι : Type*} [Field F] [Fintype ι] [DecidableEq ι]

/-- A vector paired to zero against a skew matrix's kernel belongs to its range. -/
theorem mem_range_of_annihilates_skew_kernel (G : Matrix ι ι F)
    (hskew : ∀ i j, G i j = -G j i) (b : ι → F)
    (hb : ∀ v ∈ LinearMap.ker G.mulVecLin, b ⬝ᵥ v = 0) :
    b ∈ LinearMap.range G.mulVecLin := by
  let f : (ι → F) →ₗ[F] F := ∑ i, b i • LinearMap.proj i
  have hf (v : ι → F) : f v = b ⬝ᵥ v := by simp [f,dotProduct]
  have ha : f ∈ (LinearMap.ker G.mulVecLin).dualAnnihilator := by
    rw [Submodule.mem_dualAnnihilator]
    intro v hv
    rw [hf]
    exact hb v hv
  rw [← LinearMap.range_dualMap_eq_dualAnnihilator_ker] at ha
  obtain ⟨φ,hφ⟩ := ha
  let x : ι → F := fun i => φ (Pi.single i 1)
  have hrepr (v : ι → F) : φ v = ∑ j, v j * x j := by
    have he := congrArg φ ((Pi.basisFun F ι).sum_repr v)
    simpa only [map_sum,map_smul,Pi.basisFun_repr,Pi.basisFun_apply,smul_eq_mul,x] using he.symm
  refine ⟨-x, ?_⟩
  funext i
  have h := DFunLike.congr_fun hφ (Pi.single i 1)
  change φ (G *ᵥ Pi.single i 1) = f (Pi.single i 1) at h
  rw [Matrix.mulVec_single_one, hf, dotProduct_single, mul_one] at h
  rw [hrepr] at h
  rw [← h]
  change (∑ j, G i j * (-x j)) = ∑ j, G j i * x j
  apply Finset.sum_congr rfl
  intro j _
  rw [hskew i j,neg_mul_neg]

/-- Left multiplication strictly lowers rank if it kills a nonzero vector in
the image of the right factor. -/
theorem rank_mul_strict_of_kills_nonzero_range (D G : Matrix ι ι F)
    (b : ι → F) (hb : b ≠ 0) (hbG : b ∈ LinearMap.range G.mulVecLin)
    (hbD : D *ᵥ b = 0) : (D * G).rank < G.rank := by
  let W := LinearMap.range G.mulVecLin
  let f := D.mulVecLin.domRestrict W
  let u : W := ⟨b,hbG⟩
  have hu : u ∈ LinearMap.ker f := hbD
  have hnonzero : LinearMap.ker f ≠ ⊥ := by
    intro h
    rw [h] at hu
    exact hb (congrArg (fun w : W => w.val) ((Submodule.mem_bot F).mp hu))
  have hk : 0 < finrank F (LinearMap.ker f) :=
    Nat.pos_of_ne_zero (fun h => hnonzero (Submodule.finrank_eq_zero.mp h))
  have hrange : LinearMap.range f = LinearMap.range (D*G).mulVecLin := by
    ext v
    constructor
    · rintro ⟨w,rfl⟩
      obtain ⟨x,hx⟩ := w.property
      refine ⟨x,?_⟩
      change (D*G) *ᵥ x = D *ᵥ w.val
      rw [← mulVec_mulVec,show G *ᵥ x = w.val from hx]
    · rintro ⟨x,rfl⟩
      refine ⟨⟨G *ᵥ x,LinearMap.mem_range_self G.mulVecLin x⟩,?_⟩
      change D *ᵥ (G *ᵥ x) = (D*G) *ᵥ x
      exact mulVec_mulVec _ _ _
  have h := LinearMap.finrank_range_add_finrank_ker f
  rw [hrange] at h
  change (D*G).rank + _ = G.rank at h
  omega

end MatchingRank
