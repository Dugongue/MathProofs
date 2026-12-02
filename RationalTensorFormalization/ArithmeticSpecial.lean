import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Subgroup.Ker
import Mathlib.LinearAlgebra.Matrix.Basis
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Hilbert90
import Mathlib.Tactic.Group

open scoped BigOperators

namespace RationalTensorTI.Arithmetic

section Quotient

variable {Γ G Q : Type*} [Group Γ] [Group G] [Group Q]

def IsCocycle (α : Γ →* MulAut G) (c : Γ → G) : Prop :=
  ∀ s t, c (s * t) = c s * α s (c t)

def IsNeutral (α : Γ →* MulAut G) (c : Γ → G) : Prop :=
  ∃ b : G, ∀ s, c s = b⁻¹ * α s b

theorem neutral_iff_neutral_quotient
    (α : Γ →* MulAut G) (β : Γ →* MulAut Q) (q : G →* Q)
    (surj : Function.Surjective q) (equiv : ∀ s x, q (α s x) = β s (q x))
    (kerNeutral : ∀ f : Γ → G, IsCocycle α f → (∀ s, q (f s) = 1) → IsNeutral α f)
    (c : Γ → G) (hc : IsCocycle α c) :
    IsNeutral α c ↔ IsNeutral β (q ∘ c) := by
  constructor
  · rintro ⟨b, hb⟩
    exact ⟨q b, fun s => by simp [Function.comp_apply, hb s, equiv]⟩
  · rintro ⟨d, hd⟩
    obtain ⟨b, rfl⟩ := surj d
    let f : Γ → G := fun s => b * c s * (α s b)⁻¹
    have hf : IsCocycle α f := by
      intro s t
      change b * c (s * t) * (α (s * t) b)⁻¹ =
        (b * c s * (α s b)⁻¹) * α s (b * c t * (α t b)⁻¹)
      simp only [hc s t, map_mul α, MulAut.mul_apply, map_mul, map_inv]
      group
    have hq : ∀ s, q (f s) = 1 := by
      intro s
      have hs : q (c s) = (q b)⁻¹ * β s (q b) := hd s
      simp only [f, map_mul, map_inv, hs, equiv]
      group
    obtain ⟨a, ha⟩ := kerNeutral f hf hq
    refine ⟨a * b, fun s => ?_⟩
    have hs : b * c s * (α s b)⁻¹ = a⁻¹ * α s a := ha s
    calc
      c s = b⁻¹ * (b * c s * (α s b)⁻¹) * α s b := by group
      _ = (a * b)⁻¹ * α s (a * b) := by
        rw [hs, map_mul]
        group

/-- Exhaustive decision of cohomological triviality in an explicitly finite coefficient group. -/
def finiteNeutralCheck [Fintype Γ] [Fintype Q] [DecidableEq Q]
    (β : Γ →* MulAut Q) (d : Γ → Q) : Bool :=
  decide (∃ b : Q, ∀ s, d s = b⁻¹ * β s b)

theorem finiteNeutralCheck_eq_true [Fintype Γ] [Fintype Q] [DecidableEq Q]
    (β : Γ →* MulAut Q) (d : Γ → Q) :
    finiteNeutralCheck β d = true ↔ IsNeutral β d := by
  simp [finiteNeutralCheck, IsNeutral]

theorem finiteQuotientCheck_iff [Fintype Γ] [Fintype Q] [DecidableEq Q]
    (α : Γ →* MulAut G) (β : Γ →* MulAut Q) (q : G →* Q)
    (surj : Function.Surjective q) (equiv : ∀ s x, q (α s x) = β s (q x))
    (kerNeutral : ∀ f : Γ → G, IsCocycle α f → (∀ s, q (f s) = 1) → IsNeutral α f)
    (c : Γ → G) (hc : IsCocycle α c) :
    finiteNeutralCheck β (q ∘ c) = true ↔ IsNeutral α c := by
  rw [finiteNeutralCheck_eq_true, neutral_iff_neutral_quotient α β q surj equiv kerNeutral c hc]

end Quotient

theorem additive_cocycle_trivial {Γ K : Type*} [Group Γ] [Fintype Γ]
    [Field K] [CharZero K] (α : Γ →* (K ≃+* K))
    (c : Γ → K) (hc : ∀ s t, c (s * t) = c s + α s (c t)) :
    ∃ b : K, ∀ s, c s = α s b - b := by
  let N : K := Fintype.card Γ
  let S : K := ∑ t, c t
  have hN : N ≠ 0 := by
    change (Fintype.card Γ : K) ≠ 0
    exact_mod_cast (Fintype.card_ne_zero (α := Γ))
  have hS (s : Γ) : S = N * c s + α s S := by
    calc
      S = ∑ t : Γ, c (s * t) :=
        (Fintype.sum_bijective (fun t => s * t) (Group.mulLeft_bijective s)
          (fun t => c (s * t)) c (fun _ => rfl)).symm
      _ = N * c s + α s S := by
        simp only [hc, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
        rw [map_sum]
  refine ⟨-(S / N), fun s => ?_⟩
  have hn : α s N = N := map_natCast (α s) _
  have hmul : N * c s = S - α s S := eq_sub_of_add_eq (hS s).symm
  calc
    c s = (S - α s S) / N := (eq_div_iff hN).2 (by simpa [mul_comm] using hmul)
    _ = α s (-(S / N)) - -(S / N) := by
      rw [map_neg, map_div₀, hn, sub_div, sub_neg_eq_add, neg_add_eq_sub, sub_eq_add_neg]

theorem split_torus_cocycle_trivial {K L ι : Type*}
    [Field K] [Field L] [Algebra K L] [FiniteDimensional K L]
    (c : Gal(L/K) → ι → Lˣ)
    (hc : ∀ s t i, c (s * t) i = c s i * s • c t i) :
    ∃ b : ι → Lˣ, ∀ s i, c s i = (b i)⁻¹ * (s • b i) := by
  have h (i : ι) : groupCohomology.IsMulCoboundary₁ (fun s => c s i) := by
    apply groupCohomology.isMulCoboundary₁_of_isMulCocycle₁_of_aut_to_units
    intro s t
    simpa only [mul_comm] using hc s t i
  choose b hb using h
  exact ⟨b, fun s i => by simpa [div_eq_mul_inv, mul_comm] using (hb i s).symm⟩

section MatrixHilbert90

open Matrix
open Module Submodule

variable {K L I : Type*} [Field K] [Field L] [Algebra K L] [FiniteDimensional K L]
  [Fintype I] [DecidableEq I]

local notation "GL" => Matrix.GeneralLinearGroup I L
local notation "gmap" => Matrix.GeneralLinearGroup.map (n := I)

private noncomputable def averagedColumn (z : Gal(L/K) → GL) (v : I → L) : I → L :=
  ∑ t : Gal(L/K), (z t).val *ᵥ (fun i => t (v i))

private theorem averagedColumn_fixed (z : Gal(L/K) → GL)
    (hz : ∀ s t, z (s * t) = z s * gmap s.toRingHom (z t))
    (v : I → L) (s : Gal(L/K)) :
    (z s).val *ᵥ (fun i => s (averagedColumn z v i)) = averagedColumn z v := by
  have hs : (fun i => s (averagedColumn z v i)) =
      ∑ t : Gal(L/K), fun i => s (((z t).val *ᵥ (fun j => t (v j))) i) := by
    funext i
    simp only [averagedColumn, Finset.sum_apply, map_sum]
  rw [hs, Matrix.mulVec_sum]
  trans ∑ t : Gal(L/K), (z (s * t)).val *ᵥ (fun i => (s * t) (v i))
  · apply Finset.sum_congr rfl
    intro t _
    have hs' : (fun i => s (((z t).val *ᵥ (fun j => t (v j))) i)) =
        (z t).val.map s.toRingHom *ᵥ (fun i => (s * t) (v i)) := by
      funext i
      exact RingHom.map_mulVec s.toRingHom _ _ i
    rw [hs', Matrix.mulVec_mulVec, hz s t]
    rfl
  · exact Fintype.sum_bijective (fun t => s * t) (Group.mulLeft_bijective s) _ _ (fun _ => rfl)

private theorem span_averagedColumns (z : Gal(L/K) → GL)
    (hz : ∀ s t, z (s * t) = z s * gmap s.toRingHom (z t)) :
    span L (Set.range (averagedColumn z)) = ⊤ := by
  classical
  by_contra h
  obtain ⟨f, hf, hker⟩ :=
    (span L (Set.range (averagedColumn z))).exists_le_ker_of_lt_top (lt_top_iff_ne_top.mpr h)
  have linInd : LinearIndependent L (fun s : Gal(L/K) => (s : L → L)) :=
    (linearIndependent_monoidHom L L).comp (fun s : Gal(L/K) => s)
      (fun x y h => DFunLike.ext x y (fun i => DFunLike.ext_iff.1 h i))
  have h1 : z 1 = 1 := by
    have hmap : gmap (1 : Gal(L/K)).toRingHom (z 1) = z 1 := by
      apply Units.ext
      ext i j
      rfl
    have h1' := hz 1 1
    rw [mul_one, hmap] at h1'
    exact (mul_left_cancel (show z 1 * 1 = z 1 * z 1 by simpa using h1')).symm
  apply hf
  apply LinearMap.ext
  intro v
  let coeff (s : Gal(L/K)) : L := f ((z s).val *ᵥ (fun i => s (v i)))
  have coeffSum : (∑ s : Gal(L/K), coeff s • (s : L → L)) = 0 := by
    funext a
    have hzv := hker (subset_span (Set.mem_range_self (a • v)))
    change f (averagedColumn z (a • v)) = 0 at hzv
    change (∑ s : Gal(L/K), coeff s • (s : L → L)) a = 0
    rw [averagedColumn, map_sum] at hzv
    rw [Finset.sum_apply]
    convert hzv using 1
    apply Finset.sum_congr rfl
    intro s _
    have map_smul_vec : (fun i => s ((a • v) i)) = s a • (fun i => s (v i)) := by
      funext i
      simp [Pi.smul_apply, smul_eq_mul]
    rw [map_smul_vec, Matrix.mulVec_smul, map_smul]
    exact mul_comm _ _
  have hf1 : coeff 1 = 0 := Fintype.linearIndependent_iff.mp linInd coeff coeffSum 1
  simpa [coeff, h1] using hf1

/-- Matrix Hilbert 90. Every cocycle in a split general linear group over a finite field
extension is a coboundary. -/
theorem general_linear_cocycle_trivial (z : Gal(L/K) → GL)
    (hz : ∀ s t, z (s * t) = z s * gmap s.toRingHom (z t)) :
    ∃ P : GL, ∀ s, z s = P⁻¹ * gmap s.toRingHom P := by
  classical
  let E := Pi.basisFun L I
  let S := Set.range (averagedColumn z)
  have ht : ⊤ ≤ span L S := (span_averagedColumns z hz).ge
  have he : LinearIndepOn L id (∅ : Set (I → L)) := linearIndepOn_empty L id
  let B₀ := Basis.extendLe he (Set.empty_subset S) ht
  let B := B₀.reindex (B₀.indexEquiv E)
  have hB (j : I) : B j ∈ S := by
    change B₀.reindex _ j ∈ S
    rw [Basis.reindex_apply]
    exact Basis.extendLe_subset he (Set.empty_subset S) ht (Set.mem_range_self _)
  let A : GL := ⟨E.toMatrix B, B.toMatrix E, E.toMatrix_mul_toMatrix_flip B,
    B.toMatrix_mul_toMatrix_flip E⟩
  have hA (s : Gal(L/K)) : z s * gmap s.toRingHom A = A := by
    apply Units.ext
    ext i j
    change (∑ k, (z s).val i k * s (A.val k j)) = A.val i j
    obtain ⟨v, hv⟩ := hB j
    have heval (a b : I) : A.val a b = B b a := by
      change E.toMatrix B a b = B b a
      simp [E, Basis.toMatrix_apply]
    simpa only [heval, Matrix.mulVec, dotProduct, hv]
      using congrFun (averagedColumn_fixed z hz v s) i
  refine ⟨A⁻¹, fun s => ?_⟩
  calc
    z s = (z s * gmap s.toRingHom A) * (gmap s.toRingHom A)⁻¹ := by group
    _ = (A⁻¹)⁻¹ * gmap s.toRingHom A⁻¹ := by rw [hA, map_inv, inv_inv]

end MatrixHilbert90

section SplitGeneralLinearKernel

variable {K L G Q ι : Type*} [Field K] [Field L] [Algebra K L] [FiniteDimensional K L]
  [Group G] [Group Q]

/-- A finite component test for a Galois-stable kernel isomorphic, with its action,
to a product of split general linear groups. -/
theorem finiteQuotientCheck_splitLinearKernel_iff [Fintype Q] [DecidableEq Q]
    (I : ι → Type*) [∀ i, Fintype (I i)] [∀ i, DecidableEq (I i)]
    (α : Gal(L/K) →* MulAut G) (β : Gal(L/K) →* MulAut Q) (q : G →* Q)
    (surj : Function.Surjective q) (equiv : ∀ s x, q (α s x) = β s (q x))
    (e : q.ker ≃* (∀ i, Matrix.GeneralLinearGroup (I i) L))
    (align : ∀ (s : Gal(L/K)) (x : q.ker) (hx : α s (x : G) ∈ q.ker) (i : ι),
      e ⟨α s (x : G), hx⟩ i = Matrix.GeneralLinearGroup.map s.toRingHom (e x i))
    (c : Gal(L/K) → G) (hc : IsCocycle α c) :
    finiteNeutralCheck β (q ∘ c) = true ↔ IsNeutral α c := by
  refine finiteQuotientCheck_iff α β q surj equiv ?_ c hc
  intro f hf hk
  let F : Gal(L/K) → q.ker := fun s => ⟨f s, hk s⟩
  have actionMem (s : Gal(L/K)) (x : q.ker) : α s (x : G) ∈ q.ker := by
    have hx : q (x : G) = 1 := x.property
    change q (α s (x : G)) = 1
    rw [equiv, hx, map_one]
  have hb (i : ι) : ∃ P : Matrix.GeneralLinearGroup (I i) L,
      ∀ s, e (F s) i = P⁻¹ * Matrix.GeneralLinearGroup.map s.toRingHom P := by
    refine general_linear_cocycle_trivial (fun s => e (F s) i) fun s t => ?_
    have h : F (s * t) = F s * ⟨α s (F t : G), actionMem s (F t)⟩ :=
      Subtype.ext (hf s t)
    rw [h, map_mul, Pi.mul_apply, align]
  choose P hP using hb
  let b : q.ker := e.symm P
  have hbP : e b = P := e.apply_symm_apply _
  refine ⟨(b : G), fun s => ?_⟩
  suffices h : F s = b⁻¹ * ⟨α s (b : G), actionMem s b⟩ from
    congrArg Subtype.val h
  apply e.injective
  funext i
  rw [map_mul, Pi.mul_apply, map_inv, Pi.inv_apply, align, hbP]
  exact hP i s

end SplitGeneralLinearKernel

end RationalTensorTI.Arithmetic
