import Mathlib.Analysis.Matrix.Order
import Mathlib.Algebra.BigOperators.Module
import Mathlib.Tactic.Linarith

open scoped BigOperators MatrixOrder ComplexOrder
set_option linter.unusedSectionVars false

namespace DesignolleParent

noncomputable section

variable {I O X D : Type*} [Fintype I] [Fintype O] [Fintype X]
  [Fintype D] [DecidableEq O] [DecidableEq D]

abbrev Mat (D : Type*) := Matrix D D ℂ

def marginal (label : X → I → O) (G : X → Mat D) (i : I) (a : O) : Mat D :=
  ∑ x, if label x i = a then G x else 0

def IsJoint (G : X → Mat D) : Prop :=
  (∀ x, 0 ≤ G x) ∧ ∑ x, G x = 1

def selectedSum (label : X → I → O) (P : I → O → Mat D) (w : I → ℝ) (x : X) :
    Mat D := ∑ i, w i • P i (label x i)

def pair (A B : Mat D) : ℝ := (Matrix.trace (A * B)).re

def weightedScore (label : X → I → O) (P : I → O → Mat D) (w : I → ℝ)
    (G : X → Mat D) : ℝ :=
  ∑ i, w i * ∑ a, pair (P i a) (marginal label G i a)

private theorem paired_sum_left {J : Type*} (s : Finset J) (f : J → Mat D) (B : Mat D) :
    pair (∑ i ∈ s, f i) B = ∑ i ∈ s, pair (f i) B := by
  simp [pair, Finset.sum_mul, Matrix.trace_sum, Complex.re_sum]

private theorem paired_sum_right {J : Type*} (s : Finset J) (f : J → Mat D) (A : Mat D) :
    pair A (∑ i ∈ s, f i) = ∑ i ∈ s, pair A (f i) := by
  simp [pair, Finset.mul_sum, Matrix.trace_sum, Complex.re_sum]

private theorem paired_smul_left (w : ℝ) (A B : Mat D) :
    pair (w • A) B = w * pair A B := by
  simp [pair, Matrix.trace_smul]

private theorem paired_smul_right (w : ℝ) (A B : Mat D) :
    pair A (w • B) = w * pair A B := by
  simp [pair, Matrix.trace_smul]

private theorem paired_nonneg {A B : Mat D} (hA : 0 ≤ A) (hB : 0 ≤ B) :
    0 ≤ pair A B := by
  obtain ⟨K, rfl⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hA
  have hp : (K * B * star K).PosSemidef := by
    simpa only [Matrix.star_eq_conjTranspose] using
      (Matrix.nonneg_iff_posSemidef.mp hB).mul_mul_conjTranspose_same K
  have ht := (Complex.nonneg_iff.mp hp.trace_nonneg).1
  rw [Matrix.trace_mul_cycle] at ht
  exact ht

private theorem paired_mono_left {A B C : Mat D} (h : A ≤ B) (hC : 0 ≤ C) :
    pair A C ≤ pair B C := by
  have hpos : 0 ≤ B - A := sub_nonneg.mpr h
  have hp := paired_nonneg hpos hC
  simpa [pair, sub_mul, Matrix.trace_sub, Complex.sub_re] using hp

private theorem paired_mono_right {A B C : Mat D} (hA : 0 ≤ A) (h : B ≤ C) :
    pair A B ≤ pair A C := by
  have hpos : 0 ≤ C - B := sub_nonneg.mpr h
  have hp := paired_nonneg hA hpos
  simpa [pair, mul_sub, Matrix.trace_sub, Complex.sub_re] using hp

theorem sum_marginal (label : X → I → O) (G : X → Mat D) (i : I) :
    (∑ a, marginal label G i a) = ∑ x, G x := by
  unfold marginal
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro x _
  simp [eq_comm]

theorem weightedScore_eq_trace_sum (label : X → I → O) (P : I → O → Mat D)
    (w : I → ℝ) (G : X → Mat D) :
    weightedScore label P w G = ∑ x, pair (selectedSum label P w x) (G x) := by
  unfold weightedScore selectedSum
  simp only [marginal, paired_sum_right, Finset.mul_sum, paired_sum_left, paired_smul_left]
  calc
    (∑ i, ∑ a, ∑ x, w i * pair (P i a) (if label x i = a then G x else 0)) =
        ∑ i, ∑ x, ∑ a, w i * pair (P i a) (if label x i = a then G x else 0) := by
      exact Finset.sum_congr rfl fun _ _ => Finset.sum_comm
    _ = ∑ x, ∑ i, ∑ a, w i * pair (P i a) (if label x i = a then G x else 0) :=
      Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro x _
      apply Finset.sum_congr rfl
      intro i _
      rw [← Finset.mul_sum]
      congr 1
      trans ∑ a, if a = label x i then pair (P i a) (G x) else 0
      · apply Finset.sum_congr rfl
        intro a _
        by_cases ha : a = label x i
        · simp [ha]
        · simp [ha, Ne.symm ha, pair]
      · simp

/-- The selected-sum upper bound controls the weighted score of any joint POVM. -/
theorem weightedScore_le (label : X → I → O) (P : I → O → Mat D)
    (w : I → ℝ) (G : X → Mat D) (lam : ℝ) (hG : IsJoint G)
    (hlam : ∀ x, selectedSum label P w x ≤ lam • (1 : Mat D)) :
    weightedScore label P w G ≤ lam * Fintype.card D := by
  calc
    weightedScore label P w G = ∑ x, pair (selectedSum label P w x) (G x) :=
      weightedScore_eq_trace_sum label P w G
    _ ≤ ∑ x, pair (lam • (1 : Mat D)) (G x) :=
      Finset.sum_le_sum fun x _ => paired_mono_left (hlam x) (hG.1 x)
    _ = lam * Fintype.card D := by
      rw [← paired_sum_right, hG.2, paired_smul_left]
      simp [pair]

/-- A positive spectral family with scalar marginal identities gives both a joint POVM
and an exact supporting score after multiplying by the common normalization factor. -/
theorem spectral_parent_attains
    (label : X → I → O) (P : I → O → Mat D) (w : I → ℝ)
    (proj : X → Mat D) (c lam : ℝ) (α β : I → ℝ)
    (hc : 0 ≤ c) (hproj : ∀ x, 0 ≤ proj x)
    (hnormalized : c • (∑ x, proj x) = 1)
    (hmarginal : ∀ i a, c • marginal label proj i a =
      α i • P i a + β i • ((1 : Mat D) - P i a))
    (heigen : ∀ x, selectedSum label P w x * proj x = lam • proj x) :
    IsJoint (fun x => c • proj x) ∧
    (∀ i a, marginal label (fun x => c • proj x) i a =
      α i • P i a + β i • ((1 : Mat D) - P i a)) ∧
    weightedScore label P w (fun x => c • proj x) = lam * Fintype.card D := by
  have hG : IsJoint (fun x => c • proj x) := by
    refine ⟨fun x => ?_, ?_⟩
    · exact smul_nonneg hc (hproj x)
    · rw [← Finset.smul_sum, hnormalized]
  refine ⟨hG, fun i a => ?_, ?_⟩
  · convert hmarginal i a using 1
    unfold marginal
    rw [Finset.smul_sum]
    apply Finset.sum_congr rfl
    intro x _
    split <;> simp
  · rw [weightedScore_eq_trace_sum]
    calc
      _ = ∑ x, pair (lam • (1 : Mat D)) (c • proj x) := by
        apply Finset.sum_congr rfl
        intro x _
        simp only [paired_smul_right, paired_smul_left]
        simp [pair, heigen x]
      _ = lam * Fintype.card D := by
        rw [← paired_sum_right, hG.2, paired_smul_left]
        simp [pair]

/-- Any joint measurement whose marginals dominate the scaled input projections
obeys the selected-sum dual bound on generalized visibilities. -/
theorem generalized_visibility_bound
    (label : X → I → O) (P : I → O → Mat D) (w eta : I → ℝ)
    (hP : ∀ i a, 0 ≤ P i a) (hidem : ∀ i a, P i a * P i a = P i a)
    (hcomplete : ∀ i, ∑ a, P i a = 1) (hw : ∀ i, 0 ≤ w i)
    (G : X → Mat D) (hG : IsJoint G)
    (hmargin : ∀ i a, eta i • P i a ≤ marginal label G i a)
    (lam : ℝ) (hbound : ∀ x, selectedSum label P w x ≤ lam • (1 : Mat D)) :
    (∑ i, w i * eta i) * Fintype.card D ≤ lam * Fintype.card D := by
  have hpTrace (i : I) : (∑ a, pair (P i a) (P i a)) = (Fintype.card D : ℝ) := by
    calc
      _ = ∑ a, pair (P i a) (1 : Mat D) := by
        apply Finset.sum_congr rfl
        intro a _
        simp [pair, hidem]
      _ = _ := by
        rw [← paired_sum_left, hcomplete]
        simp [pair]
  calc
    _ = ∑ i, w i * ∑ a, pair (P i a) (eta i • P i a) := by
      rw [Finset.sum_mul]
      simp only [paired_smul_right, ← Finset.mul_sum, hpTrace, mul_assoc]
    _ ≤ weightedScore label P w G := by
      apply Finset.sum_le_sum
      intro i _
      apply mul_le_mul_of_nonneg_left (Finset.sum_le_sum _) (hw i)
      intro a _
      exact paired_mono_right (hP i a) (hmargin i a)
    _ ≤ _ := weightedScore_le label P w G lam hG hbound

/-- A normalized positive spectral family with the isotropic marginal formula
attains the support value, and its diagonal marginal weights maximize the
corresponding generalized-visibility objective. -/
theorem spectral_parent_is_optimal
    (label : X → I → O) (P : I → O → Mat D) (w : I → ℝ)
    (proj : X → Mat D) (c lam : ℝ) (α β : I → ℝ)
    (hc : 0 ≤ c) (hproj : ∀ x, 0 ≤ proj x)
    (hnormalized : c • (∑ x, proj x) = 1)
    (hmarginal : ∀ i a, c • marginal label proj i a =
      α i • P i a + β i • ((1 : Mat D) - P i a))
    (heigen : ∀ x, selectedSum label P w x * proj x = lam • proj x)
    (hcomp : ∀ i a, 0 ≤ (1 : Mat D) - P i a)
    (hidem : ∀ i a, P i a * P i a = P i a)
    (hcomplete : ∀ i, ∑ a, P i a = 1)
    (hβ : ∀ i, 0 ≤ β i) :
    IsJoint (fun x => c • proj x) ∧
    (∀ i a, α i • P i a ≤ marginal label (fun x => c • proj x) i a) ∧
    (∑ i, w i * α i) * Fintype.card D = lam * Fintype.card D := by
  obtain ⟨hG, hMarginal, hScore⟩ :=
    spectral_parent_attains label P w proj c lam α β hc hproj hnormalized hmarginal heigen
  refine ⟨hG, fun i a => ?_, ?_⟩
  · rw [hMarginal]
    exact le_add_of_nonneg_right (smul_nonneg (hβ i) (hcomp i a))
  · have hpTrace (i : I) : (∑ a, pair (P i a) (1 : Mat D)) = (Fintype.card D : ℝ) := by
      rw [← paired_sum_left, hcomplete]
      simp [pair]
    have hpair (i : I) (a : O) : pair (P i a)
        (marginal label (fun x => c • proj x) i a) = α i * pair (P i a) 1 := by
      rw [hMarginal]
      simp [pair, mul_add, mul_sub, hidem]
    rw [← hScore, weightedScore, Finset.sum_mul]
    simp only [hpair, ← Finset.mul_sum, hpTrace, mul_assoc]

#print axioms DesignolleParent.sum_marginal
#print axioms DesignolleParent.weightedScore_eq_trace_sum
#print axioms DesignolleParent.weightedScore_le
#print axioms DesignolleParent.spectral_parent_attains
#print axioms DesignolleParent.generalized_visibility_bound
#print axioms DesignolleParent.spectral_parent_is_optimal

end

end DesignolleParent