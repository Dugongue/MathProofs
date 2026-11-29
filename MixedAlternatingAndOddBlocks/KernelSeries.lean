import KernelProjection

/-!
# Series pairs of a matrix from its kernel

A loss of rank upon deleting two columns is equivalent to proportional coordinate
functionals on the right kernel when the first functional is nonzero.
-/

open Finset Function Matrix Module

namespace MatchingRank

variable {F : Type*} [Field F] {m n : Type*} [Fintype n] [DecidableEq n]

/-- The coordinate functional at i on the matrix's right kernel. -/
def kernelCoordinate (A : Matrix m n F) (i : n) : LinearMap.ker A.mulVecLin →ₗ[F] F :=
  (LinearMap.proj i).domRestrict (LinearMap.ker A.mulVecLin)

/-- Two columns are a series pair when neither column is a coloop and deleting both
drops the rank. For nonzero coordinate functionals the condition is proportionality. -/
theorem kernel_coordinates_proportional_iff_omit_pair_rank_lt (A : Matrix m n F)
    {i j : n} (hij : i ≠ j) (hi : kernelCoordinate A i ≠ 0) :
    (∃ c : F, kernelCoordinate A j = c • kernelCoordinate A i) ↔
      (A.submatrix id (Subtype.val : {k // k ∉ ({i,j} : Finset n)} → n)).rank < A.rank := by
  let s : Finset n := {i,j}
  let X := LinearMap.ker A.mulVecLin
  let P : X →ₗ[F] ({k // k ∈ s} → F) := (projectCoordinates F s).domRestrict X
  let ai : {k // k ∈ s} := ⟨i, by simp [s]⟩
  let aj : {k // k ∈ s} := ⟨j, by simp [s]⟩
  let W := LinearMap.range P
  let B := A.submatrix id (Subtype.val : {k // k ∉ s} → n)
  have hident := rank_omit_columns_add_card A s
  change B.rank + s.card = A.rank + finrank F W at hident
  rw [show s.card = 2 from Finset.card_pair hij] at hident
  have hpro : ∀ x : X, P x ai = kernelCoordinate A i x ∧ P x aj = kernelCoordinate A j x :=
    fun _ => ⟨rfl, rfl⟩
  change (∃ c : F, kernelCoordinate A j = c • kernelCoordinate A i) ↔ B.rank < A.rank
  constructor
  · rintro ⟨c, hc⟩
    let v : {k // k ∈ s} → F := fun k => if k.val = i then 1 else c
    have hv : v ≠ 0 := by
      intro hz
      have h := congrFun hz ai
      have he : v ai = 1 := by simp [v, ai]
      exact one_ne_zero (he.symm.trans h)
    have hW : W ≤ Submodule.span F {v} := by
      rintro _ ⟨x, rfl⟩
      refine Submodule.mem_span_singleton.mpr ⟨kernelCoordinate A i x, ?_⟩
      funext k
      have hk : k.val = i ∨ k.val = j :=
        (Finset.mem_insert.mp k.property).imp_right Finset.mem_singleton.mp
      rcases hk with (hki | hkj)
      · have hke : k = ai := Subtype.ext hki
        subst k
        have hv1 : v ai = 1 := by simp [v, ai]
        change kernelCoordinate A i x * v ai = P x ai
        rw [hv1, mul_one, (hpro x).1]
      · have hke : k = aj := Subtype.ext hkj
        subst k
        have hv2 : v aj = c := by simp [v, aj, hij.symm]
        change kernelCoordinate A i x * v aj = P x aj
        rw [hv2, (hpro x).2, hc, LinearMap.smul_apply, smul_eq_mul, mul_comm]
    have hdim := Submodule.finrank_mono hW
    rw [finrank_span_singleton hv] at hdim
    omega
  · intro hdrop
    have hr : finrank F W ≤ 1 := by omega
    obtain ⟨x, hx⟩ := DFunLike.ne_iff.mp hi
    have hx' : kernelCoordinate A i x ≠ 0 := hx
    have hPx : P x ≠ 0 := by
      intro h0
      have h := congrFun h0 ai
      rw [(hpro x).1] at h
      exact hx' h
    let C := Submodule.span F {P x}
    have hC : finrank F C = 1 := finrank_span_singleton hPx
    have hCW : C ≤ W := Submodule.span_le.mpr (by simp [W])
    have hle := Submodule.finrank_mono hCW
    have hCW' : C = W := Submodule.eq_of_le_of_finrank_eq hCW (by omega)
    refine ⟨kernelCoordinate A j x / kernelCoordinate A i x, ?_⟩
    apply LinearMap.ext
    intro y
    have hy : P y ∈ C := by rw [hCW']; exact LinearMap.mem_range_self P y
    obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp hy
    have hei := congrFun hc ai
    have hej := congrFun hc aj
    change c * P x ai = P y ai at hei
    change c * P x aj = P y aj at hej
    rw [(hpro x).1, (hpro y).1] at hei
    rw [(hpro x).2, (hpro y).2] at hej
    rw [LinearMap.smul_apply, smul_eq_mul, ← hei, ← hej]
    field_simp [hx']

omit [DecidableEq n] in
/-- The proportional-coordinate relation giving series classes is transitive. -/
theorem kernel_coordinates_proportional_trans (A : Matrix m n F) {i j k : n}
    (hij : ∃ c : F, kernelCoordinate A j = c • kernelCoordinate A i)
    (hjk : ∃ c : F, kernelCoordinate A k = c • kernelCoordinate A j) :
    ∃ c : F, kernelCoordinate A k = c • kernelCoordinate A i := by
  obtain ⟨a, ha⟩ := hij
  obtain ⟨b, hb⟩ := hjk
  exact ⟨b*a, by rw [hb, ha, mul_smul]⟩

end MatchingRank
