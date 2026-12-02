import Mathlib.Analysis.Matrix.Order
import Mathlib.Data.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

open scoped BigOperators Matrix Kronecker MatrixOrder ComplexOrder Matrix.Norms.L2Operator

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

namespace FourOutcomeTriple

variable {d m : Type*} [Fintype d] [Fintype m]

/-- A scalar positive semidefinite Gram matrix gives a positive operator sum. -/
theorem gram_posSemidef [DecidableEq d] (Z : Matrix m m ℂ) (hZ : Z.PosSemidef)
    (p : m → Matrix d d ℂ) :
    (∑ i, ∑ j, Z i j • ((p i)ᴴ * p j)).PosSemidef := by
  classical
  let W : Matrix (m × d) d ℂ := fun u v => p u.1 u.2 v
  let M : Matrix (m × d) (m × d) ℂ := Z ⊗ₖ (1 : Matrix d d ℂ)
  have hp := (hZ.kronecker (Matrix.PosSemidef.one (n := d))).conjTranspose_mul_mul_same W
  have hprod (q : m × d) (b : d) : (M * W) q b = ∑ j, Z q.1 j * p j q.2 b := by
    rw [Matrix.mul_apply]
    simp [M, W, Matrix.kronecker_apply, Matrix.one_apply,
      Fintype.sum_prod_type, mul_ite, ite_mul, Finset.sum_ite_eq']
  have hEq : Wᴴ * M * W = ∑ i, ∑ j, Z i j • ((p i)ᴴ * p j) := by
    rw [Matrix.mul_assoc]
    ext a b
    rw [Matrix.mul_apply]
    simp only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
      Matrix.conjTranspose_apply, hprod, W, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [Matrix.mul_apply, Matrix.conjTranspose_apply, Finset.mul_sum]
    refine Finset.sum_congr rfl fun t _ => ?_
    change star (p i t a) * (Z i j * p j t b) = Z i j * (star (p i t a) * p j t b)
    ring
  exact hEq ▸ hp

/-- Real scalar Gram certificates act positively on complex operators. -/
theorem gram_cast_posSemidef (Z : Matrix m m ℝ) (hZ : Z.PosSemidef) :
    (Z.map Complex.ofRealHom).PosSemidef := by
  classical
  obtain ⟨B, rfl⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hZ.nonneg
  rw [Matrix.star_eq_conjTranspose, Matrix.map_mul]
  have hcast : (Bᴴ).map Complex.ofRealHom = (B.map Complex.ofRealHom)ᴴ := by
    ext i j
    simp [Matrix.conjTranspose_apply, Complex.star_def]
  rw [hcast]
  exact Matrix.posSemidef_conjTranspose_mul_self _

section Dilation

variable {k : Type*} [Fintype k] [DecidableEq k] [DecidableEq d]

private abbrev DilationIndex (d k : Type*) := d ⊕ (k × d)

private def stack (S : k → Matrix d d ℂ) : Matrix (k × d) d ℂ :=
  fun p j => S p.1 p.2 j

private theorem stack_isometry {S : k → Matrix d d ℂ} (hS : ∑ a, (S a)ᴴ * S a = 1) :
    (stack S)ᴴ * stack S = 1 := by
  rw [← hS]
  ext i j
  simp [stack, Matrix.mul_apply, Matrix.conjTranspose_apply, Fintype.sum_prod_type,
    Matrix.sum_apply]

private def cornerProjection (a : k) : Matrix (k × d) (k × d) ℂ :=
  Matrix.diagonal fun p => if p.1 = a then 1 else 0

private theorem stack_corner (S : k → Matrix d d ℂ) (a : k) :
    (stack S)ᴴ * (cornerProjection (d := d) a * stack S) = (S a)ᴴ * S a := by
  ext i j
  have hdiag (q : k × d) : (cornerProjection (d := d) a * stack S) q j =
      (if q.1 = a then (1 : ℂ) else 0) * S q.1 q.2 j := by
    simp [cornerProjection, stack]
  rw [Matrix.mul_apply]
  simp only [Matrix.conjTranspose_apply, hdiag,
    Fintype.sum_prod_type, stack]
  have hsum (b : k) :
      (∑ t, star (S b t i) * ((if b = a then (1 : ℂ) else 0) * S b t j)) =
        if b = a then ∑ t, star (S b t i) * S b t j else 0 := by
    by_cases h : b = a <;> simp [h]
  simp [hsum, Matrix.mul_apply, Matrix.conjTranspose_apply, Finset.sum_ite_eq']

private def dilateUnitary (W : Matrix (k × d) d ℂ) :
    Matrix (DilationIndex d k) (DilationIndex d k) ℂ :=
  Matrix.fromBlocks 0 Wᴴ W (1 - W * Wᴴ)

private theorem dilateUnitary_selfAdjoint (W : Matrix (k × d) d ℂ) :
    (dilateUnitary W)ᴴ = dilateUnitary W := by
  simp [dilateUnitary, Matrix.fromBlocks_conjTranspose, Matrix.conjTranspose_mul]

private theorem dilateUnitary_mul (W : Matrix (k × d) d ℂ) (hW : Wᴴ * W = 1) :
    dilateUnitary W * dilateUnitary W = 1 := by
  let B := W * Wᴴ
  have hB : B * B = B := by
    dsimp [B]
    rw [Matrix.mul_assoc, ← Matrix.mul_assoc Wᴴ W Wᴴ, hW, Matrix.one_mul]
  have hR : Wᴴ * B = Wᴴ := by
    dsimp [B]
    rw [← Matrix.mul_assoc, hW, Matrix.one_mul]
  have hL : B * W = W := by
    dsimp [B]
    rw [Matrix.mul_assoc, hW, Matrix.mul_one]
  have hB' : B + (1 - B) * (1 - B) = 1 := by
    simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.one_mul, Matrix.mul_one, hB, sub_self, sub_zero]
    abel
  rw [dilateUnitary, Matrix.fromBlocks_multiply, ← Matrix.fromBlocks_one]
  change Matrix.fromBlocks (0 * 0 + Wᴴ * W) (0 * Wᴴ + Wᴴ * (1 - B))
    (W * 0 + (1 - B) * W) (B + (1 - B) * (1 - B)) = _
  have hL0 : (1 - B) * W = 0 := by simp [Matrix.sub_mul, hL]
  have hR0 : Wᴴ * (1 - B) = 0 := by simp [Matrix.mul_sub, hR]
  simp only [Matrix.zero_mul, Matrix.mul_zero, zero_add, add_zero, hW, hL0, hR0, hB',
    Matrix.fromBlocks_one]

private def fullProjection (a₀ a : k) :
    Matrix (DilationIndex d k) (DilationIndex d k) ℂ :=
  Matrix.diagonal fun i => if Sum.elim (fun _ => a₀) Prod.fst i = a then 1 else 0

private theorem fullProjection_block (a₀ a : k) :
    fullProjection (d := d) a₀ a =
      Matrix.fromBlocks (if a₀ = a then 1 else 0) 0 0 (cornerProjection (d := d) a) := by
  by_cases ha : a₀ = a <;> ext i j <;>
    rcases i with i | i <;> rcases j with j | j <;>
    simp [ha, fullProjection, cornerProjection, Matrix.diagonal_apply, Matrix.one_apply] <;>
    (by_cases hij : i = j <;> simp [hij])

private theorem fullProjection_mul (a₀ a b : k) :
    fullProjection (d := d) a₀ a * fullProjection a₀ b =
      if a = b then fullProjection a₀ a else 0 := by
  rw [fullProjection, fullProjection, Matrix.diagonal_mul_diagonal]
  ext i j
  by_cases hij : i = j
  · subst j
    by_cases hab : a = b <;> by_cases hia : Sum.elim (fun _ : d => a₀) Prod.fst i = a <;>
      by_cases hib : Sum.elim (fun _ : d => a₀) Prod.fst i = b <;>
      simp_all [fullProjection, Matrix.diagonal_apply]
  · by_cases hab : a = b <;> simp [hab, hij, fullProjection, Matrix.diagonal_apply]

private theorem fullProjection_adj (a₀ a : k) :
    (fullProjection (d := d) a₀ a)ᴴ = fullProjection a₀ a := by
  ext i j
  by_cases h : i = j
  · subst j
    simp [fullProjection, Matrix.conjTranspose_apply, Matrix.diagonal_apply, apply_ite]
  · have hr := Ne.symm h
    simp [fullProjection, Matrix.conjTranspose_apply, Matrix.diagonal_apply, h, hr]

private theorem fullProjection_sum (a₀ : k) :
    ∑ a, fullProjection (d := d) a₀ a = 1 := by
  ext i j
  simp [Matrix.sum_apply, fullProjection, Matrix.diagonal_apply, Matrix.one_apply,
    Finset.sum_ite_eq, apply_ite]

/-- Simultaneous finite-dimensional Naimark dilation with the same corner
compression for every measurement. The extra copy of the original space lets
the proof extend each isometry by an explicit self-adjoint unitary. -/
theorem exists_common_dilation {x : Type*} (a₀ : k) (A : x → k → Matrix d d ℂ)
    (hA : ∀ i a, (A i a).PosSemidef) (hn : ∀ i, ∑ a, A i a = 1) :
    ∃ P : x → k → Matrix (d ⊕ (k × d)) (d ⊕ (k × d)) ℂ,
      (∀ i a, IsStarProjection (P i a)) ∧
      (∀ i a b, a ≠ b → P i a * P i b = 0) ∧
      (∀ i, ∑ a, P i a = 1) ∧
      ∀ i a, (P i a).submatrix Sum.inl Sum.inl = A i a := by
  classical
  have hfactor : ∀ i a, ∃ S : Matrix d d ℂ, A i a = Sᴴ * S := by
    intro i a
    simpa only [Matrix.star_eq_conjTranspose] using
      CStarAlgebra.nonneg_iff_eq_star_mul_self.mp (hA i a).nonneg
  choose S hS using hfactor
  let U (i : x) := dilateUnitary (stack (S i))
  have hUU (i : x) : U i * U i = 1 := by
    apply dilateUnitary_mul
    apply stack_isometry
    simp_rw [← hS]
    exact hn i
  have hUadj (i : x) : (U i)ᴴ = U i := dilateUnitary_selfAdjoint _
  let E := fullProjection (d := d) a₀
  let P (i : x) (a : k) := U i * E a * U i
  have hmult (i : x) (a b : k) : P i a * P i b = U i * (E a * E b) * U i := by
    dsimp only [P]
    calc
      (U i * E a * U i) * (U i * E b * U i) =
          U i * (E a * ((U i * U i) * E b)) * U i := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [hUU, Matrix.one_mul]
  refine ⟨P, ?_, ?_, ?_, ?_⟩
  · intro i a
    rw [isStarProjection_iff']
    refine ⟨?_, ?_⟩
    · rw [hmult, fullProjection_mul, if_pos rfl]
    · simp [P, E, Matrix.star_eq_conjTranspose, Matrix.conjTranspose_mul, hUadj,
        fullProjection_adj, Matrix.mul_assoc]
  · intro i a b hab
    rw [hmult, fullProjection_mul, if_neg hab, Matrix.mul_zero, Matrix.zero_mul]
  · intro i
    simp only [P, ← Finset.sum_mul, ← Finset.mul_sum]
    rw [fullProjection_sum, Matrix.mul_one, hUU]
  · intro i a
    change (dilateUnitary (stack (S i)) * fullProjection a₀ a *
      dilateUnitary (stack (S i))).toBlocks₁₁ = A i a
    rw [dilateUnitary, fullProjection_block, Matrix.fromBlocks_multiply, Matrix.fromBlocks_multiply,
      Matrix.toBlocks_fromBlocks₁₁]
    simp only [Matrix.zero_mul, Matrix.mul_zero, zero_add, add_zero]
    rw [Matrix.mul_assoc, stack_corner, hS]


private theorem corner_sum {o : Type*} (s : Finset o)
    (M : o → Matrix (DilationIndex d k) (DilationIndex d k) ℂ) :
    (∑ i ∈ s, M i).submatrix (Sum.inl : d → DilationIndex d k) Sum.inl =
      ∑ i ∈ s, (M i).submatrix Sum.inl Sum.inl := by
  ext i j
  simp [Matrix.sum_apply]

/-- Compression along the common corner carries a projective parent guarantee
to the corresponding guarantee for arbitrary finite-dimensional POVMs. -/
theorem parent_of_projective {x o : Type*} [Fintype o] (a₀ : k) (select : o → x → k)
    (η : ℂ) (A : x → k → Matrix d d ℂ)
    (hA : ∀ i a, (A i a).PosSemidef) (hn : ∀ i, ∑ a, A i a = 1)
    (hprojective : ∀ P : x → k → Matrix (d ⊕ (k × d)) (d ⊕ (k × d)) ℂ,
      (∀ i a, IsStarProjection (P i a)) →
      (∀ i a b, a ≠ b → P i a * P i b = 0) →
      (∀ i, ∑ a, P i a = 1) →
      ∃ G : o → Matrix (d ⊕ (k × d)) (d ⊕ (k × d)) ℂ,
        (∀ b, (G b).PosSemidef) ∧ (∑ b, G b = 1) ∧
        ∀ i a, ((∑ b ∈ Finset.univ.filter (fun b => select b i = a), G b) -
          η • P i a).PosSemidef) :
    ∃ G : o → Matrix d d ℂ,
      (∀ b, (G b).PosSemidef) ∧ (∑ b, G b = 1) ∧
      ∀ i a, ((∑ b ∈ Finset.univ.filter (fun b => select b i = a), G b) -
        η • A i a).PosSemidef := by
  obtain ⟨P, hproj, horth, hcomplete, hc⟩ := exists_common_dilation a₀ A hA hn
  obtain ⟨G, hG, hnorm, hmarg⟩ := hprojective P hproj horth hcomplete
  refine ⟨fun b => (G b).submatrix Sum.inl Sum.inl, fun b => (hG b).submatrix _, ?_, ?_⟩
  · have h := congrArg (fun M : Matrix (d ⊕ (k × d)) (d ⊕ (k × d)) ℂ =>
      M.submatrix (Sum.inl : d → d ⊕ (k × d)) Sum.inl) hnorm
    rwa [Matrix.submatrix_one _ Sum.inl_injective, corner_sum] at h
  · intro i a
    have h := (hmarg i a).submatrix (Sum.inl : d → d ⊕ (k × d))
    change (((∑ b ∈ Finset.univ.filter (fun b => select b i = a), G b).submatrix
      (Sum.inl : d → d ⊕ (k × d)) Sum.inl) -
      η • (P i a).submatrix Sum.inl Sum.inl).PosSemidef at h
    rwa [corner_sum, hc] at h

end Dilation

end FourOutcomeTriple










