import Mathlib.Data.Complex.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.LinearAlgebra.Transvection.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing

/-!
# Special linear groups are excluded as automorphism groups of evolution algebras

For every finite-dimensional complex evolution algebra and every integer `r ≥ 2`,
the full automorphism group is not abstractly isomorphic to `SL(r, ℂ)`. The underlying vector
space is written in a natural basis, and the family of squares of basis vectors is arbitrary.
This gives a negative answer to Question 31 of Kaygorodov, Martín González, and Viruel.
-/

noncomputable section
open scoped Matrix
open scoped commutatorElement
open Matrix

namespace EvolutionAutomorphismGroups

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The natural-basis multiplication with prescribed squares `w i`. -/
def mul (w : ι → (ι → ℂ)) (x y : ι → ℂ) : ι → ℂ :=
  ∑ i, (x i * y i) • w i

/-- The full subgroup of linear equivalences preserving the given multiplication. -/
def automorphisms (w : ι → (ι → ℂ)) : Subgroup ((ι → ℂ) ≃ₗ[ℂ] (ι → ℂ)) where
  carrier := {g | ∀ x y, g (mul w x y) = mul w (g x) (g y)}
  one_mem' := by simp
  mul_mem' := by
    intro a b ha hb x y
    simp only [LinearEquiv.mul_apply]
    rw [hb x y, ha (b x) (b y)]
  inv_mem' := by
    intro a ha x y
    change a.symm (mul w x y) = mul w (a.symm x) (a.symm y)
    apply a.injective
    simpa using (ha (a.symm x) (a.symm y)).symm

/-- The character given by the ambient complex determinant. -/
def detCharacter (w : ι → (ι → ℂ)) : automorphisms w →* ℂˣ :=
  LinearEquiv.det.comp (automorphisms w).subtype

def weightedLinear (c u : ι → ℂ) : (ι → ℂ) →ₗ[ℂ] ℂ where
  toFun x := ∑ i, c i * u i * x i
  map_add' x y := by
    change (∑ i, c i * u i * (x i + y i)) = _
    simp only [mul_add, Finset.sum_add_distrib]
  map_smul' a x := by
    change (∑ i, c i * u i * (a * x i)) = a * ∑ i, c i * u i * x i
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    ring

omit [DecidableEq ι] in
@[simp] theorem weightedLinear_apply (c u x : ι → ℂ) :
    weightedLinear c u x = ∑ i, c i * u i * x i := rfl

theorem det_reflection (u : ι → ℂ) (f : (ι → ℂ) →ₗ[ℂ] ℂ) (hf : f u = 2) :
    ((LinearEquiv.det (Module.reflection hf) : ℂˣ) : ℂ) = -1 := by
  classical
  let b := Pi.basisFun ℂ ι
  let v : ι → ℂ := fun i => f (b i)
  have hu : v ⬝ᵥ u = f u := by
    conv_rhs => rw [← b.sum_repr u]
    simp [v, b, dotProduct, map_sum, mul_comm]
  rw [LinearEquiv.coe_det, ← LinearMap.det_toMatrix b]
  have hMat : LinearMap.toMatrix b b ((Module.reflection hf).toLinearMap) =
      1 + Matrix.replicateCol Unit (-u) * Matrix.replicateRow Unit v := by
    ext i j
    simp only [LinearMap.toMatrix_apply, LinearEquiv.coe_coe, Module.reflection_apply,
      Matrix.add_apply, Matrix.mul_apply, Fintype.sum_unique, Matrix.replicateCol_apply,
      Matrix.replicateRow_apply]
    change (b (j) - f (b j) • u) i = _
    simp [b, v, Pi.basisFun_apply, Pi.single_apply, Matrix.one_apply, mul_comm, sub_eq_add_neg]
  rw [hMat, Matrix.det_one_add_replicateCol_mul_replicateRow, dotProduct_neg, hu, hf]
  norm_num

theorem reflection_of_square_block (w : ι → (ι → ℂ)) (c u a : ι → ℂ)
    (hblock : ∀ i, u i ≠ 0 → w i = c i • a)
    (horth : ∀ j, weightedLinear c u (w j) = 0)
    (hnorm : weightedLinear c u u ≠ 0) :
    ∃ g : automorphisms w, (detCharacter w g : ℂˣ) = -1 := by
  let q := weightedLinear c u
  let f : (ι → ℂ) →ₗ[ℂ] ℂ := (2 / q u) • q
  have hf : f u = 2 := by simpa [f, q] using div_mul_cancel₀ (2 : ℂ) hnorm
  let g := Module.reflection hf
  have hfix (x y : ι → ℂ) : f (mul w x y) = 0 := by
    simp [mul, map_sum, f, q, horth]
  have hleft (x y : ι → ℂ) (s t : ℂ) :
      mul w (x - s • u) (y - t • u) =
        mul w x y + (-t * q x - s * q y + s * t * q u) • a := by
    classical
    ext k
    simp only [mul, Finset.sum_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
      Pi.sub_apply, q, weightedLinear_apply, Finset.mul_sum]
    simp only [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    rw [Finset.sum_mul, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    by_cases hi : u i = 0
    · simp [hi]
    · rw [hblock i hi]
      simp only [Pi.smul_apply, smul_eq_mul]
      ring
  have hpres : g ∈ automorphisms w := by
    intro x y
    simp only [g, Module.reflection_apply]
    rw [hfix, zero_smul, sub_zero, hleft]
    have hs : - f y * q x - f x * q y + f x * f y * q u = 0 := by
      change -(2 / q u * q y) * q x - (2 / q u * q x) * q y +
        (2 / q u * q x) * (2 / q u * q y) * q u = 0
      field_simp [show q u ≠ 0 from hnorm]
      ring
    rw [hs, zero_smul, add_zero]
  refine ⟨⟨g, hpres⟩, ?_⟩
  apply Units.ext
  exact det_reflection u f hf

#print axioms reflection_of_square_block

omit [DecidableEq ι] in
theorem no_equivalence_with_perfect_group (w : ι → (ι → ℂ))
    (h : ∃ g : automorphisms w, detCharacter w g = -1)
    (G : Type*) [Group G] [Group.IsPerfect G] :
    ¬ Nonempty (automorphisms w ≃* G) := by
  rintro ⟨e⟩
  obtain ⟨g, hg⟩ := h
  let f := (detCharacter w).comp e.symm.toMonoidHom
  have he : e g ∈ commutator G := Group.IsPerfect.mem_commutator
  have h1 : f (e g) = 1 := MonoidHom.mem_ker.mp (Abelianization.commutator_subset_ker f he)
  have : (-1 : ℂˣ) = 1 := hg.symm.trans (by simpa [f] using h1)
  exact neg_ne_self.mpr one_ne_zero (congrArg (fun x : ℂˣ => (x : ℂ)) this)

private lemma diag2n_four_transvections {i j : ι} (hij : i ≠ j) (c : ℂ) (hc : c ≠ 0) :
    SpecialLinearGroup.diag2n hij c hc =
      SpecialLinearGroup.transvection hij (c - 1) *
      SpecialLinearGroup.transvection hij.symm 1 *
      SpecialLinearGroup.transvection hij (c⁻¹ - 1) *
      SpecialLinearGroup.transvection hij.symm (-c) := by
  apply Subtype.ext
  simp only [SpecialLinearGroup.coe_mul, SpecialLinearGroup.diag2n_coe,
    SpecialLinearGroup.transvection_coe, add_mul, mul_add, one_mul, mul_one,
    Matrix.single_mul_single_same]
  ext k l
  simp only [Matrix.diagonal_apply, Matrix.add_apply, Matrix.one_apply, Matrix.single_apply]
  by_cases hki : k = i <;> by_cases hkj : k = j <;>
      by_cases hli : l = i <;> by_cases hlj : l = j <;>
      simp_all [ite_and, Matrix.single_apply, Eq.comm, mul_comm] <;> field_simp <;> ring

private lemma transvection_in_commutator {i j : ι} (hij : i ≠ j) (c : ℂ) :
    SpecialLinearGroup.transvection hij c ∈ commutator (Matrix.SpecialLinearGroup ι ℂ) := by
  let d : Matrix.SpecialLinearGroup ι ℂ := SpecialLinearGroup.diag2n hij 2 (by norm_num)
  have h (b : ℂ) : d * SpecialLinearGroup.transvection hij b =
      SpecialLinearGroup.transvection hij (4 * b) * d := by
    apply Subtype.ext
    simp only [d, SpecialLinearGroup.coe_mul, SpecialLinearGroup.diag2n_coe,
      SpecialLinearGroup.transvection_coe, Matrix.mul_add, Matrix.add_mul,
      Matrix.mul_one, Matrix.one_mul]
    congr 1
    ext k l
    rw [Matrix.diagonal_mul, Matrix.mul_diagonal]
    simp only [Matrix.single_apply]
    by_cases hki : k = i <;> by_cases hlj : l = j <;> by_cases hkl : k = l <;>
      simp_all [Eq.comm] <;> (try split_ifs) <;> (try simp_all) <;> grind
  have hc : ⁅d, SpecialLinearGroup.transvection hij (c / 3)⁆ =
      SpecialLinearGroup.transvection hij c := by
    rw [commutatorElement_def, h, mul_inv_cancel_right,
      SpecialLinearGroup.transvection_inv, ← SpecialLinearGroup.transvection_add]
    congr 1
    ring
  rw [← hc]
  exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)

theorem special_linear_isPerfect [Nontrivial ι] :
    Group.IsPerfect (Matrix.SpecialLinearGroup ι ℂ) := by
  refine ⟨le_antisymm le_top ?_⟩
  intro x _
  refine SpecialLinearGroup.diagonal_transvection_induction'
    (fun g => g ∈ commutator (Matrix.SpecialLinearGroup ι ℂ)) x ?_ ?_ ?_
  · intro i j hij c hc
    rw [diag2n_four_transvections hij c hc]
    exact mul_mem (mul_mem (mul_mem (transvection_in_commutator hij _)
      (transvection_in_commutator hij.symm _)) (transvection_in_commutator hij _))
      (transvection_in_commutator hij.symm _)
  · intros
    exact transvection_in_commutator _ _
  · intro a b ha hb
    exact mul_mem ha hb

theorem no_SL_of_square_block (w : ι → (ι → ℂ)) (c u a : ι → ℂ)
    (hblock : ∀ i, u i ≠ 0 → w i = c i • a)
    (horth : ∀ j, weightedLinear c u (w j) = 0)
    (hnorm : weightedLinear c u u ≠ 0)
    (J : Type*) [Fintype J] [DecidableEq J] [Nontrivial J] :
    ¬ Nonempty (automorphisms w ≃* Matrix.SpecialLinearGroup J ℂ) := by
  have : Group.IsPerfect (Matrix.SpecialLinearGroup J ℂ) := special_linear_isPerfect
  exact no_equivalence_with_perfect_group w (reflection_of_square_block w c u a hblock horth hnorm) _

#print axioms no_SL_of_square_block

def squareSpan (w : ι → (ι → ℂ)) : Submodule ℂ (ι → ℂ) := Submodule.span ℂ (Set.range w)

omit [DecidableEq ι] in
theorem mul_mem_squareSpan (w : ι → (ι → ℂ)) (x y : ι → ℂ) :
    mul w x y ∈ squareSpan w := by
  apply Submodule.sum_mem
  intro i _
  exact (squareSpan w).smul_mem _ (Submodule.subset_span ⟨i, rfl⟩)

/-- A vector in the annihilator outside the square span gives a determinant reflection. -/
theorem reflection_of_annihilator_not_mem_square (w : ι → (ι → ℂ)) (u : ι → ℂ)
    (hann : ∀ i, u i ≠ 0 → w i = 0) (hout : u ∉ squareSpan w) :
    ∃ g : automorphisms w, detCharacter w g = -1 := by
  obtain ⟨f, hfu, hf⟩ := (squareSpan w).exists_dual_map_eq_bot_of_notMem hout inferInstance
  let F : (ι → ℂ) →ₗ[ℂ] ℂ := (2 / f u) • f
  have hF : F u = 2 := by simpa [F] using div_mul_cancel₀ (2 : ℂ) hfu
  let R := Module.reflection hF
  have hzero (x y : ι → ℂ) : F (mul w x y) = 0 := by
    have hmem : f (mul w x y) ∈ (squareSpan w).map f := ⟨_, mul_mem_squareSpan w x y, rfl⟩
    rw [hf, Submodule.mem_bot] at hmem
    simp [F, hmem]
  have heq (x y : ι → ℂ) (s t : ℂ) :
      mul w (x - s • u) (y - t • u) = mul w x y := by
    unfold mul
    apply Finset.sum_congr rfl
    intro i _
    by_cases h : u i = 0
    · simp [h]
    · simp [hann i h]
  have hR : R ∈ automorphisms w := by
    intro x y
    simp only [R, Module.reflection_apply]
    rw [hzero, zero_smul, sub_zero, heq]
  exact ⟨⟨R, hR⟩, Units.ext (det_reflection u F hF)⟩

#print axioms reflection_of_annihilator_not_mem_square

/-- Elementary additive root subgroups over `ℂ` give no nontrivial finite quotients. -/
theorem special_linear_finite_trivial [Nontrivial ι] {G : Type*} [Group G] [Fintype G]
    (f : Matrix.SpecialLinearGroup ι ℂ →* G) (g : Matrix.SpecialLinearGroup ι ℂ) : f g = 1 := by
  have htrans (i j : ι) (hij : i ≠ j) (b : ℂ) : f (SpecialLinearGroup.transvection hij b) = 1 := by
    have hpow (a : ℂ) (n : ℕ) : (SpecialLinearGroup.transvection hij a) ^ n =
        SpecialLinearGroup.transvection hij ((n : ℂ) * a) := by
      induction n with
      | zero => simp [SpecialLinearGroup.transvection_coeff_zero]
      | succ n ih =>
        rw [pow_succ, ih, ← SpecialLinearGroup.transvection_add]
        congr 1
        push_cast
        ring
    have hcard : (Fintype.card G : ℂ) ≠ 0 := by
      exact_mod_cast (Fintype.card_ne_zero : Fintype.card G ≠ 0)
    have he : SpecialLinearGroup.transvection hij b =
        (SpecialLinearGroup.transvection hij (b / Fintype.card G)) ^ Fintype.card G := by
      rw [hpow, mul_comm, div_mul_cancel₀ _ hcard]
    rw [he, map_pow, pow_card_eq_one]
  refine SpecialLinearGroup.diagonal_transvection_induction' (fun g => f g = 1) g ?_ htrans ?_
  · intro i j hij b hb
    rw [diag2n_four_transvections hij b hb]
    simp only [map_mul, htrans, mul_one]
  · intro a b ha hb
    rw [map_mul, ha, hb, mul_one]

#print axioms special_linear_finite_trivial

private def basisVector (i : ι) : ι → ℂ := Pi.single i 1

private lemma distinct_columns_disjoint {w : ι → (ι → ℂ)} (hw : LinearIndependent ℂ w)
    (g : automorphisms w) {i j : ι} (hij : i ≠ j) (k : ι) :
    (g.1 (basisVector i)) k * (g.1 (basisVector j)) k = 0 := by
  have hzero : mul w (basisVector i) (basisVector j) = 0 := by
    unfold mul
    apply Finset.sum_eq_zero
    intro l _
    by_cases hli : l = i
    · subst l
      simp [basisVector, hij.symm]
    · simp [basisVector, Pi.single_apply, hli, Eq.comm]
  have hz : mul w (g.1 (basisVector i)) (g.1 (basisVector j)) = 0 := by
    rw [← g.2 (basisVector i) (basisVector j), hzero, map_zero]
  exact (Fintype.linearIndependent_iff.mp hw) _ hz k

private lemma exists_image_coordinate {w : ι → (ι → ℂ)} (g : automorphisms w) (i : ι) :
    ∃ k, (g.1 (basisVector i)) k ≠ 0 := by
  by_contra! h
  have hzero : g.1 (basisVector i) = g.1 0 := by
    rw [map_zero]
    exact funext h
  have hi := congrFun (g.1.injective hzero) i
  simp [basisVector] at hi

private def supportIndex {w : ι → (ι → ℂ)} (g : automorphisms w) (i : ι) : ι :=
  Classical.choose (exists_image_coordinate g i)

private lemma supportIndex_nonzero {w : ι → (ι → ℂ)} (g : automorphisms w) (i : ι) :
    (g.1 (basisVector i)) (supportIndex g i) ≠ 0 :=
  Classical.choose_spec (exists_image_coordinate g i)

private lemma supportIndex_injective {w : ι → (ι → ℂ)} (hw : LinearIndependent ℂ w)
    (g : automorphisms w) : Function.Injective (supportIndex g) := by
  intro i j h
  by_contra hij
  apply mul_ne_zero (supportIndex_nonzero g i) (h ▸ supportIndex_nonzero g j)
  exact distinct_columns_disjoint hw g hij (supportIndex g i)

private lemma supportIndex_column {w : ι → (ι → ℂ)} (hw : LinearIndependent ℂ w)
    (g : automorphisms w) (i : ι) :
    g.1 (basisVector i) = (g.1 (basisVector i)) (supportIndex g i) •
      basisVector (supportIndex g i) := by
  ext k
  by_cases hk : k = supportIndex g i
  · simp [hk, basisVector]
  · obtain ⟨j, hj⟩ := Finite.surjective_of_injective (supportIndex_injective hw g) k
    have hij : i ≠ j := by
      intro h
      subst j
      exact hk hj.symm
    have hz := distinct_columns_disjoint hw g hij k
    have hnj : (g.1 (basisVector j)) k ≠ 0 := hj ▸ supportIndex_nonzero g j
    rw [(mul_eq_zero.1 hz).resolve_right hnj]
    simp [basisVector, hk]

private def supportPermutation {w : ι → (ι → ℂ)} (hw : LinearIndependent ℂ w) :
    automorphisms w →* Equiv.Perm ι where
  toFun g := Equiv.ofBijective (supportIndex g) ⟨supportIndex_injective hw g,
    Finite.surjective_of_injective (supportIndex_injective hw g)⟩
  map_one' := by
    ext i
    change supportIndex (1 : automorphisms w) i = i
    by_contra hi
    have hn := supportIndex_nonzero (1 : automorphisms w) i
    change basisVector i (supportIndex 1 i) ≠ 0 at hn
    exact hn (by simp [basisVector, hi])
  map_mul' := by
    intro g h
    ext i
    change supportIndex (g * h) i = supportIndex g (supportIndex h i)
    by_contra hi
    have hn := supportIndex_nonzero (g * h) i
    change ((g.1 * h.1) (basisVector i)) (supportIndex (g * h) i) ≠ 0 at hn
    rw [LinearEquiv.mul_apply, supportIndex_column hw h i, map_smul,
      supportIndex_column hw g (supportIndex h i), smul_smul] at hn
    exact hn (by simp [basisVector, hi])

/-- An evolution algebra whose natural squares are linearly independent cannot have the full
abstract automorphism group `SL(J, ℂ)`. The permutation action is trivial under a proposed
equivalence, leaving commuting diagonal maps. -/
theorem no_SL_of_independent_squares (w : ι → (ι → ℂ)) (hw : LinearIndependent ℂ w)
    (J : Type*) [Fintype J] [DecidableEq J] [Nontrivial J] :
    ¬ Nonempty (automorphisms w ≃* Matrix.SpecialLinearGroup J ℂ) := by
  rintro ⟨e⟩
  have hperm (g : automorphisms w) : supportPermutation hw g = 1 := by
    simpa using special_linear_finite_trivial ((supportPermutation hw).comp e.symm.toMonoidHom) (e g)
  have hdiag (g : automorphisms w) (i : ι) :
      g.1 (basisVector i) = (g.1 (basisVector i)) i • basisVector i := by
    have hi : supportIndex g i = i := congrArg (fun p : Equiv.Perm ι => p i) (hperm g)
    simpa [hi] using supportIndex_column hw g i
  have hcomm (g h : automorphisms w) : g * h = h * g := by
    apply Subtype.ext
    apply LinearEquiv.toLinearMap_injective
    apply (Pi.basisFun ℂ ι).ext
    intro i
    change (g.1 * h.1) ((Pi.basisFun ℂ ι) i) = (h.1 * g.1) ((Pi.basisFun ℂ ι) i)
    simp only [LinearEquiv.mul_apply, Pi.basisFun_apply]
    change g.1 (h.1 (basisVector i)) = h.1 (g.1 (basisVector i))
    let a := (g.1 (basisVector i)) i
    let b := (h.1 (basisVector i)) i
    calc
      g.1 (h.1 (basisVector i)) = b • (g.1 (basisVector i)) :=
        (congrArg g.1 (hdiag h i)).trans (g.1.map_smul b _)
      _ = b • (a • basisVector i) := congrArg (b • ·) (hdiag g i)
      _ = a • (b • basisVector i) := by rw [smul_smul, smul_smul, mul_comm b]
      _ = a • h.1 (basisVector i) := (congrArg (a • ·) (hdiag h i)).symm
      _ = h.1 (g.1 (basisVector i)) :=
        ((congrArg h.1 (hdiag g i)).trans (h.1.map_smul a _)).symm
  have hcomm' (a b : Matrix.SpecialLinearGroup J ℂ) : a * b = b * a := by
    apply e.symm.injective
    simpa only [map_mul] using hcomm (e.symm a) (e.symm b)
  obtain ⟨i, j, hij⟩ := exists_pair_ne J
  have hcenter : SpecialLinearGroup.transvection hij (1 : ℂ) ∈
      Subgroup.center (Matrix.SpecialLinearGroup J ℂ) := by
    rw [Subgroup.mem_center_iff]
    exact fun g => hcomm' g _
  exact one_ne_zero ((SpecialLinearGroup.transvection_mem_center_iff hij 1).mp hcenter)

#print axioms no_SL_of_independent_squares

private theorem mul_basis_right (w : ι → (ι → ℂ)) (x : ι → ℂ) (j : ι) :
    mul w x (basisVector j) = x j • w j := by
  unfold mul
  rw [Finset.sum_eq_single j]
  · simp [basisVector]
  · intro i _ hi
    simp [basisVector, hi]
  · simp

private theorem mul_basis_left (w : ι → (ι → ℂ)) (x : ι → ℂ) (i : ι) :
    mul w (basisVector i) x = x i • w i := by
  have e : mul w (basisVector i) x = mul w x (basisVector i) := by
    simp [mul, mul_comm]
  rw [e, mul_basis_right]

open scoped Pointwise

private def NatSquareLines (w : ι → (ι → ℂ)) := Set.range (fun i => ℂ ∙ w i)

private lemma square_image_eq_smul_of_coordinate {w : ι → (ι → ℂ)}
    (g : automorphisms w) (i j : ι) (hj : (g.1 (basisVector i)) j ≠ 0) :
    w j = (((g.1 (basisVector i)) j)⁻¹ * ((g.1.symm (basisVector j)) i)) •
      g.1 (w i) := by
  have h := g.2 (basisVector i) (g.1.symm (basisVector j))
  rw [mul_basis_left, g.1.map_smul, g.1.apply_symm_apply, mul_basis_right] at h
  calc
    w j = ((g.1 (basisVector i)) j)⁻¹ • (((g.1 (basisVector i)) j) • w j) := by
      rw [smul_smul, inv_mul_cancel₀ hj, one_smul]
    _ = _ := by rw [← h, smul_smul]

omit [Fintype ι] [DecidableEq ι] in
private lemma span_singleton_image_ne_zero_eq {u v : ι → ℂ} {c : ℂ}
    (hu : u ≠ 0) (h : u = c • v) : (ℂ ∙ u) = (ℂ ∙ v) := by
  have hc : c ≠ 0 := by intro hc; simp [hc] at h; exact hu h
  rw [h]
  apply le_antisymm
  · exact Submodule.span_le.2 fun x hx => by
      rw [Set.mem_singleton_iff] at hx
      rw [hx]
      exact Submodule.smul_mem _ _ (Submodule.subset_span (Set.mem_singleton v))
  · exact Submodule.span_le.2 fun x hx => by
      rw [Set.mem_singleton_iff] at hx
      rw [hx]
      let W : Submodule ℂ (ι → ℂ) := ℂ ∙ (c • v)
      have hw : c • v ∈ W := Submodule.subset_span (Set.mem_singleton (c • v))
      have hz := W.smul_mem c⁻¹ hw
      rwa [smul_smul, inv_mul_cancel₀ hc, one_smul] at hz

private lemma image_natural_square_line {w : ι → (ι → ℂ)} (hzero : ∀ i, w i ≠ 0)
    (g : automorphisms w) (i : ι) : ∃ j, (ℂ ∙ w i).map g.1.toLinearMap = ℂ ∙ w j := by
  obtain ⟨j, hj⟩ := exists_image_coordinate g i
  refine ⟨j, ?_⟩
  rw [Submodule.map_span, Set.image_singleton]
  exact (span_singleton_image_ne_zero_eq (hzero j)
    (square_image_eq_smul_of_coordinate g i j hj)).symm

private def lineAction {w : ι → (ι → ℂ)} (hzero : ∀ i, w i ≠ 0) (g : automorphisms w)
    (L : NatSquareLines w) : NatSquareLines w :=
  ⟨L.1.map g.1.toLinearMap, by
    rcases L with ⟨L, ⟨i, rfl⟩⟩
    obtain ⟨j, hj⟩ := image_natural_square_line hzero g i
    exact ⟨j, hj.symm⟩⟩

private lemma lineAction_one {w : ι → (ι → ℂ)} (hzero : ∀ i, w i ≠ 0) (L : NatSquareLines w) :
    lineAction hzero (1 : automorphisms w) L = L := by
  apply Subtype.ext
  change L.1.map LinearMap.id = L.1
  rw [Submodule.map_id]

private lemma lineAction_prod {w : ι → (ι → ℂ)} (hzero : ∀ i, w i ≠ 0)
    (g h : automorphisms w) (L : NatSquareLines w) :
    lineAction hzero (g * h) L = lineAction hzero g (lineAction hzero h L) := by
  apply Subtype.ext
  change L.1.map (g.1.toLinearMap.comp h.1.toLinearMap) = _
  exact Submodule.map_comp _ _ _

private def naturalSquarePermutation {w : ι → (ι → ℂ)} (hzero : ∀ i, w i ≠ 0) :
    automorphisms w →* Equiv.Perm (NatSquareLines w) where
  toFun g :=
    { toFun := lineAction hzero g
      invFun := lineAction hzero g⁻¹
      left_inv := fun L => by rw [← lineAction_prod, inv_mul_cancel, lineAction_one]
      right_inv := fun L => by rw [← lineAction_prod, mul_inv_cancel, lineAction_one] }
  map_one' := Equiv.ext (lineAction_one hzero)
  map_mul' _ _ := Equiv.ext (lineAction_prod hzero _ _)

private lemma fixes_natural_square_lines_of_equivalence {w : ι → (ι → ℂ)}
    (hzero : ∀ i, w i ≠ 0) {J : Type*} [Fintype J] [DecidableEq J] [Nontrivial J]
    (e : automorphisms w ≃* Matrix.SpecialLinearGroup J ℂ) (g : automorphisms w) (i : ι) :
    (ℂ ∙ w i).map g.1.toLinearMap = ℂ ∙ w i := by
  classical
  have : Finite (NatSquareLines w) := (Set.finite_range (fun i => ℂ ∙ w i)).to_subtype
  let _ : Fintype (NatSquareLines w) := Fintype.ofFinite _
  let f := (naturalSquarePermutation hzero).comp e.symm.toMonoidHom
  have h : naturalSquarePermutation hzero g = 1 := by
    simpa [f] using special_linear_finite_trivial f (e g)
  exact congrArg (fun p : Equiv.Perm (NatSquareLines w) => (p ⟨ℂ ∙ w i, i, rfl⟩).1) h

private lemma fixes_natural_squares_of_equivalence {w : ι → (ι → ℂ)}
    (hzero : ∀ i, w i ≠ 0) {J : Type*} [Fintype J] [DecidableEq J] [Nontrivial J]
    (e : automorphisms w ≃* Matrix.SpecialLinearGroup J ℂ) (g : automorphisms w) (i : ι) :
    g.1 (w i) = w i := by
  classical
  have hprop (h : automorphisms w) : ∃ a : ℂ, a • w i = h.1 (w i) := by
    apply Submodule.mem_span_singleton.1
    rw [← fixes_natural_square_lines_of_equivalence hzero e h i]
    exact ⟨w i, Submodule.subset_span (by simp), rfl⟩
  obtain ⟨j, hj⟩ : ∃ j, w i j ≠ 0 := by
    by_contra! hn
    exact hzero i (funext hn)
  have unique {a b : ℂ} (hab : a • w i = b • w i) : a = b :=
    mul_right_cancel₀ hj (congrFun hab j)
  let coef (h : automorphisms w) : ℂ := Classical.choose (hprop h)
  have hcoef (h : automorphisms w) : coef h • w i = h.1 (w i) :=
    Classical.choose_spec (hprop h)
  have hne (h : automorphisms w) : coef h ≠ 0 := by
    intro hc
    apply hzero i
    apply h.1.injective
    rw [← hcoef h, hc, zero_smul, map_zero]
  let character : automorphisms w →* ℂˣ := {
    toFun := fun h => Units.mk0 (coef h) (hne h)
    map_one' := by
      apply Units.ext
      change coef 1 = 1
      apply unique
      simpa using hcoef (1 : automorphisms w)
    map_mul' := by
      intro h k
      apply Units.ext
      change coef (h * k) = coef h * coef k
      apply unique
      calc
        coef (h * k) • w i = h.1 (k.1 (w i)) := hcoef _
        _ = coef k • h.1 (w i) :=
          (congrArg h.1 (hcoef k).symm).trans (h.1.map_smul _ _)
        _ = coef k • (coef h • w i) := congrArg (coef k • ·) (hcoef h).symm
        _ = (coef h * coef k) • w i := by rw [smul_smul, mul_comm] }
  let f := character.comp e.symm.toMonoidHom
  have : Group.IsPerfect (Matrix.SpecialLinearGroup J ℂ) := special_linear_isPerfect
  have h1 : f (e g) = 1 := MonoidHom.mem_ker.mp (Abelianization.commutator_subset_ker f
    Group.IsPerfect.mem_commutator)
  have hg : character g = 1 := by simpa [f] using h1
  have hc : coef g = 1 := congrArg (fun u : ℂˣ => (u : ℂ)) hg
  rw [← hcoef g, hc, one_smul]

#print axioms fixes_natural_squares_of_equivalence

private def SupportedOnSquare (w : ι → (ι → ℂ)) (i : ι) (x : ι → ℂ) : Prop :=
  ∀ j, x j ≠ 0 → ∃ c : ℂ, w j = c • w i

omit [Fintype ι] in
private lemma support_basis_vector (w : ι → (ι → ℂ)) (i : ι) :
    SupportedOnSquare w i (basisVector i) := by
  intro j hj
  by_cases hi : j = i
  · subst j
    exact ⟨1, by simp⟩
  · exact False.elim (hj (by simp [basisVector, hi]))

omit [Fintype ι] [DecidableEq ι] in
private lemma support_add {w : ι → (ι → ℂ)} {i : ι} {x y : ι → ℂ}
    (hx : SupportedOnSquare w i x) (hy : SupportedOnSquare w i y) :
    SupportedOnSquare w i (x + y) := by
  intro j hj
  by_cases hn : x j = 0
  · apply hy j
    simpa [Pi.add_apply, hn] using hj
  · exact hx j hn

omit [Fintype ι] [DecidableEq ι] in
private lemma support_smul {w : ι → (ι → ℂ)} {i : ι} {x : ι → ℂ}
    (hx : SupportedOnSquare w i x) (d : ℂ) : SupportedOnSquare w i (d • x) := by
  intro j hj
  apply hx j
  intro h
  apply hj
  simp [h]

omit [Fintype ι] [DecidableEq ι] in
private lemma support_sub {w : ι → (ι → ℂ)} {i : ι} {x y : ι → ℂ}
    (hx : SupportedOnSquare w i x) (hy : SupportedOnSquare w i y) :
    SupportedOnSquare w i (x - y) := by
  simpa [sub_eq_add_neg] using support_add hx (support_smul hy (-1))

private lemma support_automorphism {w : ι → (ι → ℂ)}
    (g : automorphisms w) (hfix : ∀ j, g.1 (w j) = w j)
    {i : ι} {x : ι → ℂ} (hx : SupportedOnSquare w i x) :
    SupportedOnSquare w i (g.1 x) := by
  intro k hk
  by_contra! hn
  have he : x = ∑ j, x j • basisVector j := by
    simpa [Pi.basisFun_apply, Pi.basisFun_repr, basisVector] using
      ((Pi.basisFun ℂ ι).sum_repr x).symm
  apply hk
  rw [he, map_sum, Finset.sum_apply]
  apply Finset.sum_eq_zero
  intro j _
  rw [g.1.map_smul]
  by_cases hzero : x j = 0
  · simp [hzero]
  · obtain ⟨c, hc⟩ := hx j hzero
    have hs : g.1 (basisVector j) k = 0 := by
      by_contra hnz
      let d := ((g.1 (basisVector j)) k)⁻¹ * ((g.1.symm (basisVector k)) j)
      have hd : w k = d • w j := by
        simpa only [hfix j, d] using square_image_eq_smul_of_coordinate g j k hnz
      exact hn (d * c) (by rw [hd, hc, smul_smul])
    simp [hs]

private lemma exists_involution_SL (J : Type*) [Fintype J] [DecidableEq J] [Nontrivial J] :
    ∃ g : Matrix.SpecialLinearGroup J ℂ, g * g = 1 ∧ g ≠ 1 := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne J
  let g : Matrix.SpecialLinearGroup J ℂ := SpecialLinearGroup.diag2n hij (-1) (by norm_num)
  refine ⟨g, ?_, ?_⟩
  · apply Subtype.ext
    simp only [g, SpecialLinearGroup.coe_mul, SpecialLinearGroup.diag2n_coe,
      Matrix.diagonal_mul_diagonal, SpecialLinearGroup.coe_one]
    rw [← Matrix.diagonal_one]
    congr 1
    ext k
    by_cases hi : k = i <;> by_cases hj : k = j <;> simp [hi, hj]
  · intro h
    have he := congrArg (fun T : Matrix.SpecialLinearGroup J ℂ => T.1 i i) h
    simp [g, SpecialLinearGroup.diag2n_coe] at he
    exact (neg_ne_self.mpr (one_ne_zero : (1 : ℂ) ≠ 0)) he

omit [DecidableEq ι] in
private lemma weighted_symm (c x y : ι → ℂ) :
    weightedLinear c x y = weightedLinear c y x := by
  simp only [weightedLinear_apply]
  apply Finset.sum_congr rfl
  intro k _
  ring

omit [DecidableEq ι] in
private lemma mul_eq_weighted_smul {w : ι → (ι → ℂ)} {i k : ι} (hk : w i k ≠ 0)
    {x : ι → ℂ} (hx : SupportedOnSquare w i x) (y : ι → ℂ) :
    mul w x y = weightedLinear (fun j => w j k / w i k) x y • w i := by
  simp only [mul, weightedLinear_apply, Finset.sum_smul]
  apply Finset.sum_congr rfl
  intro j _
  by_cases hz : x j = 0
  · simp [hz]
  · obtain ⟨c, hc⟩ := hx j hz
    have he : w j k / w i k = c := by
      rw [hc]
      change (c * w i k) / w i k = c
      exact mul_div_cancel_right₀ _ hk
    rw [he, hc, smul_smul]
    congr 1
    ring

private lemma weighted_apply_basis (c x : ι → ℂ) (j : ι) :
    weightedLinear c x (basisVector j) = c j * x j := by
  simp only [weightedLinear_apply]
  rw [Finset.sum_eq_single j]
  · simp [basisVector]
  · intro i _ hi
    simp [basisVector, hi]
  · simp

omit [DecidableEq ι] in
private lemma weighted_neg_left (c x y : ι → ℂ) :
    weightedLinear c (-x) y = -weightedLinear c x y := by
  rw [weighted_symm c (-x), map_neg, weighted_symm c y x]

omit [DecidableEq ι] in
private lemma weighted_add_left (c x y z : ι → ℂ) :
    weightedLinear c (x + y) z = weightedLinear c x z + weightedLinear c y z := by
  rw [weighted_symm c (x + y), map_add, weighted_symm c z x, weighted_symm c z y]

/-- Nondegenerate evolution algebras, including ones with singular square map, exclude every
abstract complex special-linear group on at least two coordinates. -/
theorem no_SL_of_nonzero_natural_squares (w : ι → (ι → ℂ)) (hzero : ∀ i, w i ≠ 0)
    (J : Type*) [Fintype J] [DecidableEq J] [Nontrivial J] :
    ¬ Nonempty (automorphisms w ≃* Matrix.SpecialLinearGroup J ℂ) := by
  rintro ⟨e⟩
  obtain ⟨h, hsq, hn⟩ := exists_involution_SL J
  let g := e.symm h
  have hg_sq : g * g = 1 := by
    change e.symm h * e.symm h = 1
    rw [← map_mul, hsq, map_one]
  have gg (x : ι → ℂ) : g.1 (g.1 x) = x := by
    exact congrArg (fun G : automorphisms w => G.1 x) hg_sq
  have hg_ne : g ≠ 1 := by intro h'; apply hn; apply e.symm.injective; simpa [g] using h'
  have hfix (j : ι) : g.1 (w j) = w j := fixes_natural_squares_of_equivalence hzero e g j
  obtain ⟨i, hi⟩ : ∃ i, g.1 (basisVector i) ≠ basisVector i := by
    by_contra! hs
    apply hg_ne
    apply Subtype.ext
    apply LinearEquiv.toLinearMap_injective
    apply (Pi.basisFun ℂ ι).ext
    intro i
    simpa [Pi.basisFun_apply, basisVector] using hs i
  obtain ⟨k, hk⟩ : ∃ k, w i k ≠ 0 := by
    by_contra! hs
    exact hzero i (funext hs)
  let c (j : ι) : ℂ := w j k / w i k
  let q := weightedLinear c
  have weight {v : ι → ℂ} (hv : SupportedOnSquare w i v) (j : ι) (hj : v j ≠ 0) :
      w j = c j • w i := by
    obtain ⟨d, hd⟩ := hv j hj
    have he : c j = d := by
      change w j k / w i k = d
      rw [hd]
      change (d * w i k) / w i k = d
      exact mul_div_cancel_right₀ _ hk
    rwa [he]
  have qinv (v : ι → ℂ) (hv : SupportedOnSquare w i v) (y : ι → ℂ) :
      q (g.1 v) (g.1 y) = q v y := by
    have hm := g.2 v y
    rw [mul_eq_weighted_smul hk hv, g.1.map_smul, hfix,
      mul_eq_weighted_smul hk (support_automorphism g hfix hv)] at hm
    exact (mul_right_cancel₀ hk (congrFun hm k)).symm
  let x := basisVector i - g.1 (basisVector i)
  have hx_ne : x ≠ 0 := sub_ne_zero.mpr (Ne.symm hi)
  have hx : SupportedOnSquare w i x := support_sub (support_basis_vector w i)
    (support_automorphism g hfix (support_basis_vector w i))
  have hxa : g.1 x = -x := by simp only [x, map_sub, gg, neg_sub]
  have hex : ∃ u : ι → ℂ, SupportedOnSquare w i u ∧ g.1 u = -u ∧ q u u ≠ 0 := by
    by_cases hxx : q x x = 0
    · obtain ⟨j, hj⟩ : ∃ j, x j ≠ 0 := by
        by_contra! hz
        exact hx_ne (funext hz)
      have hc : c j ≠ 0 := by
        intro hz
        exact hzero j (by simpa [hz] using weight hx j hj)
      have hjb : SupportedOnSquare w i (basisVector j) := by
        intro l hl
        have hlj : l = j := by
          by_contra hn
          exact hl (by simp [basisVector, hn])
        subst l
        exact ⟨c j, weight hx j hj⟩
      let y := basisVector j - g.1 (basisVector j)
      have hy : SupportedOnSquare w i y := support_sub hjb (support_automorphism g hfix hjb)
      have hya : g.1 y = -y := by simp only [y, map_sub, gg, neg_sub]
      have hxy : q x y = 2 * (c j * x j) := by
        have hg' := qinv x hx (basisVector j)
        rw [hxa, weighted_neg_left] at hg'
        have hg'' : q x (g.1 (basisVector j)) = -q x (basisVector j) := neg_eq_iff_eq_neg.mp hg'
        change q x (basisVector j - g.1 (basisVector j)) = _
        rw [map_sub, hg'', weighted_apply_basis]
        ring
      by_cases hyy : q y y = 0
      · refine ⟨x + y, support_add hx hy, by simp [hxa, hya, add_comm], ?_⟩
        have hprod : q (x + y) (x + y) = 4 * (c j * x j) := by
          calc
            q (x + y) (x + y) = q x x + q x y + (q y x + q y y) := by
              change weightedLinear c (x + y) (x + y) = _
              rw [weighted_add_left, map_add, map_add]
            _ = _ := by
              have hsym : q y x = q x y := weighted_symm c y x
              rw [hsym, hxx, hyy, hxy]
              ring
        rw [hprod]
        exact mul_ne_zero (by norm_num) (mul_ne_zero hc hj)
      · exact ⟨y, hy, hya, hyy⟩
    · exact ⟨x, hx, hxa, hxx⟩
  obtain ⟨u, hu, hua, huu⟩ := hex
  have horth (j : ι) : q u (w j) = 0 := by
    have he := qinv u hu (w j)
    rw [hua, hfix, weighted_neg_left] at he
    exact (neg_eq_self.1 he)
  exact no_SL_of_square_block w c u (w i) (weight hu) horth huu J ⟨e⟩

#print axioms no_SL_of_nonzero_natural_squares

private def annihilator (w : ι → (ι → ℂ)) : Submodule ℂ (ι → ℂ) where
  carrier := {x | ∀ i, x i • w i = 0}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy i
    change (x i + y i) • w i = 0
    rw [add_smul, hx i, hy i, add_zero]
  smul_mem' := by
    intro c x hx i
    change (c * x i) • w i = 0
    rw [← smul_smul, hx i, smul_zero]

private lemma mem_annihilator_iff (w : ι → (ι → ℂ)) (x : ι → ℂ) :
    x ∈ annihilator w ↔ ∀ y : ι → ℂ, mul w x y = 0 := by
  constructor
  · intro h y
    unfold mul
    apply Finset.sum_eq_zero
    intro i _
    rw [mul_comm (x i), ← smul_smul, h i, smul_zero]
  · intro h i
    simpa only [mul_basis_right] using h (basisVector i)

private lemma preserve_annihilator {w : ι → (ι → ℂ)} (g : automorphisms w)
    {x : ι → ℂ} (hx : x ∈ annihilator w) : g.1 x ∈ annihilator w := by
  rw [mem_annihilator_iff] at hx ⊢
  intro y
  have hg := g.2 x (g.1.symm y)
  rw [hx, map_zero, LinearEquiv.apply_symm_apply] at hg
  exact hg.symm

private lemma preserve_squareSpan {w : ι → (ι → ℂ)} (g : automorphisms w)
    {x : ι → ℂ} (hx : x ∈ squareSpan w) : g.1 x ∈ squareSpan w := by
  have hle : squareSpan w ≤ (squareSpan w).comap g.1.toLinearMap := by
    apply Submodule.span_le.2
    rintro _ ⟨i, rfl⟩
    change g.1 (w i) ∈ squareSpan w
    have h := g.2 (basisVector i) (basisVector i)
    rw [mul_basis_right, show basisVector i i = 1 by simp [basisVector], one_smul] at h
    rw [h]
    exact mul_mem_squareSpan w _ _
  exact hle hx

private def annihilatorShears (w : ι → (ι → ℂ)) : Subgroup (automorphisms w) where
  carrier := {g | (∀ x ∈ squareSpan w, g.1 x = x) ∧ (∀ x, g.1 x - x ∈ annihilator w)}
  one_mem' := by simp
  mul_mem' := by
    rintro g h ⟨hg, hg'⟩ ⟨hh, hh'⟩
    constructor
    · intro x hx
      change g.1 (h.1 x) = x
      rw [hh x hx, hg x hx]
    · intro x
      change g.1 (h.1 x) - x ∈ annihilator w
      have ht := (annihilator w).add_mem (hg' (h.1 x)) (hh' x)
      convert ht using 1
      abel
  inv_mem' := by
    rintro g ⟨hg, hg'⟩
    constructor
    · intro x hx
      change g.1.symm x = x
      exact (g.1.symm_apply_eq).2 (hg x hx).symm
    · intro x
      change g.1.symm x - x ∈ annihilator w
      simpa only [LinearEquiv.apply_symm_apply, neg_sub] using
        (annihilator w).neg_mem (hg' (g.1.symm x))

private lemma annihilatorShears_normal (w : ι → (ι → ℂ)) : (annihilatorShears w).Normal := by
  constructor
  rintro n ⟨hn, hn'⟩ g
  constructor
  · intro x hx
    change g.1 (n.1 (g.1.symm x)) = x
    have hp : g.1.symm x ∈ squareSpan w := preserve_squareSpan g⁻¹ hx
    rw [hn _ hp, LinearEquiv.apply_symm_apply]
  · intro x
    change g.1 (n.1 (g.1.symm x)) - x ∈ annihilator w
    simpa only [map_sub, LinearEquiv.apply_symm_apply] using
      preserve_annihilator g (hn' (g.1.symm x))

omit [DecidableEq ι] in
private lemma annihilatorShears_abelian (w : ι → (ι → ℂ)) (hsub : annihilator w ≤ squareSpan w)
    {g h : automorphisms w} (hg : g ∈ annihilatorShears w) (hh : h ∈ annihilatorShears w) :
    g * h = h * g := by
  obtain ⟨hg1, hg2⟩ := hg
  obtain ⟨hh1, hh2⟩ := hh
  apply Subtype.ext
  apply LinearEquiv.ext
  intro x
  change g.1 (h.1 x) = h.1 (g.1 x)
  calc
    g.1 (h.1 x) = g.1 (x + (h.1 x - x)) := by congr 1; abel
    _ = g.1 x + (h.1 x - x) := by rw [map_add, hg1 _ (hsub (hh2 x))]
    _ = h.1 x + (g.1 x - x) := by abel
    _ = h.1 (x + (g.1 x - x)) := by rw [map_add, hh1 _ (hsub (hg2 x))]
    _ = h.1 (g.1 x) := by congr 1; abel

private lemma squareSpan_ne_top_of_zero_square (w : ι → (ι → ℂ)) (i : ι) (hi : w i = 0) :
    squareSpan w ≠ ⊤ := by
  intro ht
  let f : (ι → ℂ) →ₗ[ℂ] (ι → ℂ) := Fintype.linearCombination ℂ w
  have hsurj : Function.Surjective f := by
    apply LinearMap.range_eq_top.1
    rw [Fintype.range_linearCombination]
    exact ht
  have hinj : Function.Injective f := LinearMap.injective_iff_surjective.2 hsurj
  have hzero : f (basisVector i) = f 0 := by
    change (∑ j, (basisVector i) j • w j) = f 0
    simp [basisVector, hi]
  have hcoord := congrFun (hinj hzero) i
  simp [basisVector] at hcoord

private lemma shear_of_annihilator_in_squareSpan (w : ι → (ι → ℂ))
    (hsub : annihilator w ≤ squareSpan w) (i : ι) (hi : w i = 0) (n : ℕ) (hn : n ≠ 0) :
    ∃ g : automorphisms w, g ∈ annihilatorShears w ∧ g ^ n ≠ 1 := by
  let u := basisVector i
  have hu : u ≠ 0 := by
    intro h
    have hh := congrFun h i
    simp [u, basisVector] at hh
  have hU : u ∈ annihilator w := by
    intro j
    by_cases hj : j = i
    · simp [hj, hi]
    · simp [u, basisVector, hj]
  have ht := squareSpan_ne_top_of_zero_square w i hi
  obtain ⟨v, hv⟩ : ∃ v : ι → ℂ, v ∉ squareSpan w := by
    by_contra! hn
    exact ht (eq_top_iff.mpr fun x _ => hn x)
  obtain ⟨f, hfv, hs⟩ := (squareSpan w).exists_dual_map_eq_bot_of_notMem hv inferInstance
  have hkill {x : ι → ℂ} (hx : x ∈ squareSpan w) : f x = 0 := by
    have hm : f x ∈ (squareSpan w).map f := ⟨x, hx, rfl⟩
    rwa [hs, Submodule.mem_bot] at hm
  have hfu : f u = 0 := hkill (hsub hU)
  let R := LinearEquiv.transvection hfu
  have hprod (x y : ι → ℂ) (a b : ℂ) :
      mul w (x + a • u) (y + b • u) = mul w x y := by
    unfold mul
    apply Finset.sum_congr rfl
    intro j _
    by_cases hn : u j = 0
    · simp [hn]
    · have h0 : w j = 0 := (smul_eq_zero.1 (hU j)).resolve_left hn
      simp [h0]
  have hR : R ∈ automorphisms w := by
    intro x y
    simp only [R, LinearEquiv.transvection.apply]
    rw [hkill (mul_mem_squareSpan w x y), zero_smul, add_zero, hprod]
  let g : automorphisms w := ⟨R, hR⟩
  refine ⟨g, ⟨?_, ?_⟩, ?_⟩
  · intro x hx
    change LinearEquiv.transvection hfu x = x
    rw [LinearEquiv.transvection.apply, hkill hx, zero_smul, add_zero]
  · intro x
    change LinearEquiv.transvection hfu x - x ∈ annihilator w
    rw [LinearEquiv.transvection.apply, add_sub_cancel_left]
    exact (annihilator w).smul_mem _ hU
  · intro h
    have hpower (m : ℕ) (x : ι → ℂ) : (g ^ m).1 x = x + ((m : ℂ) * f x) • u := by
      induction m with
      | zero => simp
      | succ m ih =>
        rw [pow_succ']
        change LinearEquiv.transvection hfu ((g ^ m).1 x) = _
        rw [ih, LinearEquiv.transvection.apply hfu, map_add, map_smul, hfu, smul_zero,
          add_zero, add_assoc, ← add_smul, Nat.cast_succ]
        congr 1
        simp [add_mul]
    have he := congrArg (fun G : automorphisms w => G.1 v) h
    rw [hpower n v] at he
    have hz : ((n : ℂ) * f v) • u = 0 := add_left_cancel (he.trans (add_zero v).symm)
    exact smul_ne_zero (mul_ne_zero (by exact_mod_cast hn) hfv) hu hz

private lemma single_middle_entry {J : Type*} [Fintype J] [DecidableEq J]
    (A : Matrix J J ℂ) (i j k l : J) :
    (A * (Matrix.single i j 1 : Matrix J J ℂ) * A) k l = A k i * A j l := by
  rw [Matrix.mul_apply, Finset.sum_eq_single j]
  · simp
  · intro a _ ha
    rw [Matrix.mul_single_apply_of_ne 1 i j k a ha A, zero_mul]
  · simp

private lemma double_commutator_of_abelian_normal {J : Type*} [Fintype J] [DecidableEq J]
    (N : Subgroup (Matrix.SpecialLinearGroup J ℂ)) (hN : N.Normal)
    (hAb : ∀ a ∈ N, ∀ b ∈ N, a * b = b * a)
    (A : Matrix.SpecialLinearGroup J ℂ) (hA : A ∈ N) {i j : J} (hij : i ≠ j) :
    let B : Matrix J J ℂ := A
    let E : Matrix J J ℂ := Matrix.single i j 1
    B * B * E - B * E * B - B * E * B + E * B * B = 0 := by
  let B : Matrix J J ℂ := A
  let E : Matrix J J ℂ := Matrix.single i j 1
  let C : Matrix.SpecialLinearGroup J ℂ := SpecialLinearGroup.transvection hij 1
  have hC : (C : Matrix J J ℂ) = 1 + E := SpecialLinearGroup.transvection_coe hij 1
  have hC' : ((C⁻¹ : Matrix.SpecialLinearGroup J ℂ) : Matrix J J ℂ) = 1 - E := by
    change ((SpecialLinearGroup.transvection hij (1 : ℂ))⁻¹ : Matrix.SpecialLinearGroup J ℂ).1 = _
    rw [SpecialLinearGroup.transvection_inv]
    change (↑(SpecialLinearGroup.transvection hij (-1 : ℂ)) : Matrix J J ℂ) = _
    rw [SpecialLinearGroup.transvection_coe]
    simp [E, Matrix.single_neg, sub_eq_add_neg]
  have hplus : B * ((1 + E) * B * (1 - E)) = ((1 + E) * B * (1 - E)) * B := by
    have h := congrArg (fun x : Matrix.SpecialLinearGroup J ℂ => (x : Matrix J J ℂ))
      (hAb A hA (C * A * C⁻¹) (hN.conj_mem A hA C))
    simpa only [SpecialLinearGroup.coe_mul, hC, hC', B] using h
  have hminus : B * ((1 - E) * B * (1 + E)) = ((1 - E) * B * (1 + E)) * B := by
    have h := congrArg (fun x : Matrix.SpecialLinearGroup J ℂ => (x : Matrix J J ℂ))
      (hAb A hA (C⁻¹ * A * (C⁻¹)⁻¹) (hN.conj_mem A hA C⁻¹))
    simpa only [inv_inv, SpecialLinearGroup.coe_mul, hC, hC', B] using h
  let M := B * B * E - B * E * B - B * E * B + E * B * B
  change M = 0
  have hm : M + M = 0 := by
    calc
      M + M = (B * ((1 - E) * B * (1 + E)) - ((1 - E) * B * (1 + E)) * B) -
          (B * ((1 + E) * B * (1 - E)) - ((1 + E) * B * (1 - E)) * B) := by
        dsimp only [M]
        noncomm_ring
      _ = 0 := by rw [hplus, hminus, sub_self, sub_self, sub_zero]
  ext k l
  have h := congrArg (fun X : Matrix J J ℂ => X k l) hm
  change M k l + M k l = 0 at h
  rw [← two_mul] at h
  exact (mul_eq_zero.1 h).resolve_left (by norm_num)

private lemma abelian_normal_SL_le_center {J : Type*} [Fintype J] [DecidableEq J] [Nonempty J]
    (N : Subgroup (Matrix.SpecialLinearGroup J ℂ)) (hN : N.Normal)
    (hAb : ∀ a ∈ N, ∀ b ∈ N, a * b = b * a) : N ≤ Subgroup.center _ := by
  intro A hA
  let B : Matrix J J ℂ := A
  have hOff (i j : J) (hij : i ≠ j) : B j i = 0 := by
    have h := congrArg (fun X : Matrix J J ℂ => X j i)
      (double_commutator_of_abelian_normal N hN hAb A hA hij)
    change (B * B * Matrix.single i j 1 - B * Matrix.single i j 1 * B -
      B * Matrix.single i j 1 * B + Matrix.single i j 1 * B * B : Matrix J J ℂ) j i = 0 at h
    simp only [Matrix.add_apply, Matrix.sub_apply, single_middle_entry,
      Matrix.mul_assoc (Matrix.single i j 1 : Matrix J J ℂ),
      Matrix.mul_single_apply_of_ne 1 i j j i hij (B * B),
      Matrix.single_mul_apply_of_ne 1 i j j i (Ne.symm hij) (B * B), add_zero, zero_sub] at h
    have hsq : (2 : ℂ) * (B j i * B j i) = 0 := by
      calc
        _ = - (-(B j i * B j i) - B j i * B j i) := by ring
        _ = 0 := by rw [h, neg_zero]
    exact (mul_eq_zero.1 ((mul_eq_zero.1 hsq).resolve_left (by norm_num))).elim id id
  have hdiag : B = Matrix.diagonal (fun i => B i i) := by
    ext i j
    by_cases hij : i = j
    · simp [hij]
    · simp [hij, hOff j i (Ne.symm hij)]
  let d (i : J) := B i i
  have hd (i j : J) : d i = d j := by
    by_cases hij : i = j
    · simp [hij]
    · have h := congrArg (fun X : Matrix J J ℂ => X i j)
        (double_commutator_of_abelian_normal N hN hAb A hA hij)
      change (B * B * Matrix.single i j 1 - B * Matrix.single i j 1 * B -
        B * Matrix.single i j 1 * B + Matrix.single i j 1 * B * B : Matrix J J ℂ) i j = 0 at h
      simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.mul_single_apply_same,
        single_middle_entry, Matrix.mul_assoc (Matrix.single i j 1 : Matrix J J ℂ),
        Matrix.single_mul_apply_same, mul_one, one_mul] at h
      have hB : B = Matrix.diagonal d := hdiag
      have hBi : (B * B) i i = d i ^ 2 := by
        simp [hB, pow_two]
      have hBj : (B * B) j j = d j ^ 2 := by
        simp [hB, pow_two]
      rw [hBi, hBj] at h
      change d i ^ 2 - d i * d j - d i * d j + d j ^ 2 = 0 at h
      apply sub_eq_zero.1
      have hsq : (d i - d j) * (d i - d j) = 0 := by
        calc
          _ = d i ^ 2 - d i * d j - d i * d j + d j ^ 2 := by ring
          _ = 0 := h
      exact (mul_eq_zero.1 hsq).elim id id
  obtain ⟨i₀⟩ := ‹Nonempty J›
  have hs : B = Matrix.scalar J (d i₀) := by
    rw [show B = Matrix.diagonal d from hdiag, Matrix.scalar_apply]
    exact congrArg Matrix.diagonal (funext fun i => hd i i₀)
  rw [Subgroup.mem_center_iff]
  intro C
  apply Subtype.ext
  change (C : Matrix J J ℂ) * B = B * (C : Matrix J J ℂ)
  rw [hs]
  exact ((Matrix.scalar_commute (n := J) (d i₀) (Commute.all (d i₀)) _).symm).eq

/-- No finite-dimensional complex evolution algebra has abstract automorphism group
`SL(J, ℂ)` when `J` has at least two elements. The vector `w i` records the square of the
`i`-th natural basis element and may be zero. -/
theorem no_special_linear_automorphism_group (w : ι → (ι → ℂ))
    (J : Type*) [Fintype J] [DecidableEq J] [Nontrivial J] :
    ¬ Nonempty (automorphisms w ≃* Matrix.SpecialLinearGroup J ℂ) := by
  rintro ⟨e⟩
  by_cases hzero : ∀ i, w i ≠ 0
  · exact no_SL_of_nonzero_natural_squares w hzero J ⟨e⟩
  push Not at hzero
  obtain ⟨i, hi⟩ := hzero
  by_cases hsub : annihilator w ≤ squareSpan w
  · let n := Fintype.card J
    have hn : n ≠ 0 := Fintype.card_ne_zero
    obtain ⟨g, hg, hgn⟩ := shear_of_annihilator_in_squareSpan w hsub i hi n hn
    let N := (annihilatorShears w).map e.toMonoidHom
    have hN : N.Normal := (annihilatorShears_normal w).map _ e.surjective
    have hAb : ∀ a ∈ N, ∀ b ∈ N, a * b = b * a := by
      intro a ha b hb
      obtain ⟨a', ha', rfl⟩ := ha
      obtain ⟨b', hb', rfl⟩ := hb
      simpa only [map_mul] using
        congrArg e.toMonoidHom (annihilatorShears_abelian w hsub ha' hb')
    have hcenter := abelian_normal_SL_le_center N hN hAb (show e g ∈ N from ⟨g, hg, rfl⟩)
    obtain ⟨z, hz, hmat⟩ := Matrix.SpecialLinearGroup.mem_center_iff.mp hcenter
    apply hgn
    apply e.injective
    rw [map_pow, map_one]
    apply Subtype.ext
    change (↑(e g ^ n) : Matrix J J ℂ) = (↑(1 : Matrix.SpecialLinearGroup J ℂ) : Matrix J J ℂ)
    rw [SpecialLinearGroup.coe_pow, SpecialLinearGroup.coe_one, ← hmat, ← map_pow, hz, map_one]
  · change ¬ ∀ u, u ∈ annihilator w → u ∈ squareSpan w at hsub
    push Not at hsub
    obtain ⟨u, hu, hout⟩ := hsub
    have hcoord (i : ι) (hi : u i ≠ 0) : w i = 0 := (smul_eq_zero.mp (hu i)).resolve_left hi
    have : Group.IsPerfect (Matrix.SpecialLinearGroup J ℂ) := special_linear_isPerfect
    exact no_equivalence_with_perfect_group w
      (reflection_of_annihilator_not_mem_square w u hcoord hout) _ ⟨e⟩

theorem no_special_linear_automorphism_group_fin (w : ι → (ι → ℂ)) (r : ℕ) (hr : 2 ≤ r) :
    ¬ Nonempty (automorphisms w ≃* Matrix.SpecialLinearGroup (Fin r) ℂ) := by
  have : Nontrivial (Fin r) := Fin.nontrivial_iff_two_le.mpr hr
  exact no_special_linear_automorphism_group w (Fin r)

#print axioms no_special_linear_automorphism_group
#print axioms no_special_linear_automorphism_group_fin

end EvolutionAutomorphismGroups
