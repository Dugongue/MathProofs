import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.CStarAlgebra.Projection
import Mathproof.Quantum.FourOutcomeCertificate
import Mathproof.Quantum.FourOutcomeGramKernelVerified
import Mathproof.Quantum.FourOutcomeNormalizationKernel
import Mathproof.Quantum.FourOutcomeMarginalCheck
import Mathproof.Quantum.FourOutcomeSharpness
import Mathproof.Quantum.FourOutcomeSOSDegree
import Mathproof.Quantum.FourOutcomeOperator

open scoped BigOperators Matrix ComplexOrder MatrixOrder Matrix.Norms.L2Operator
namespace FourOutcomeTriple.Sharpness

theorem A_projection (x : Fin 3) (a : Fin 4) : IsStarProjection (A x a) :=
  ⟨A_mul_self x a, A_star x a⟩

theorem A_orthogonal (x : Fin 3) {a b : Fin 4} (hab : a ≠ b) : A x a * A x b = 0 := by
  have hs : ∑ j ∈ Finset.univ.erase b, A x j = 1 - A x b := by
    apply eq_sub_of_add_eq
    rw [Finset.sum_erase_add _ _ (Finset.mem_univ b), A_sum]
  have hle : A x a ≤ 1 - A x b := by
    rw [← hs]
    exact Finset.single_le_sum (fun j _ => (A_psd x j).nonneg) (by simp [hab])
  have he := ((A_projection x b).one_sub.mul_right_and_mul_left_of_nonneg_of_le
    (A_psd x a).nonneg hle).1
  rwa [mul_sub, mul_one, sub_eq_self] at he

end FourOutcomeTriple.Sharpness

namespace FourOutcomeTriple

abbrev Measurement (d : Type*) := Fin 3 → Fin 4 → Matrix d d ℂ

def IsPOVM {d : Type*} [Fintype d] [DecidableEq d] (P : Measurement d) : Prop :=
  (∀ x a, (P x a).PosSemidef) ∧ ∀ x, ∑ a, P x a = 1

def IsPVM {d : Type*} [Fintype d] [DecidableEq d] (P : Measurement d) : Prop :=
  IsPOVM P ∧ (∀ x a, IsStarProjection (P x a)) ∧
    ∀ x a b, a ≠ b → P x a * P x b = 0

def HasParent {d : Type*} [Fintype d] [DecidableEq d] (η : ℝ) (P : Measurement d) : Prop :=
  ∃ G : Outcome → Matrix d d ℂ,
    (∀ a, (G a).PosSemidef) ∧ (∑ a, G a = 1) ∧
    ∀ x i, ((∑ a ∈ Finset.univ.filter (fun a : Outcome => outcomeAt a x = i), G a) -
      η • P x i).PosSemidef

noncomputable def threshold : ℝ := (1 + Real.cos (Real.pi / 9)) / 3

section Assembly

open Reflection

variable {d : Type*} [Fintype d] [DecidableEq d]

private theorem algebraMap_real_mul_eq_smul (r : ℝ) (P : Matrix d d ℂ) :
    algebraMap ℝ (Matrix d d ℂ) r * P = (r : ℂ) • P := by
  rw [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  rfl

private theorem gramReal_pos {n : Type*} [Fintype n] [DecidableEq n]
    (g : Matrix n n ℝ) (hg : g.PosSemidef) (p : n → Matrix d d ℂ) :
    (∑ i, ∑ j, (g i j : ℂ) • ((p i)ᴴ * p j)).PosSemidef := by
  have h := gram_cast_posSemidef g hg
  exact gram_posSemidef (g.map Complex.ofRealHom) h p

private theorem projective_parent_from_certificate
    (r : ℝ) (hr : 8*r^3 - 6*r - 1 = 0)
    (hz : (Matrix.of (fun i j => (zCoeff i j).val r) : Matrix (Fin 9) (Fin 9) ℝ).PosSemidef)
    (hw : (Matrix.of (fun i j => (wCoeff i j).val r) : Matrix (Fin 106) (Fin 106) ℝ).PosSemidef)
    (hmarg : marginalChecks = true)
    (P : Measurement d) (hProj : ∀ x i, IsStarProjection (P x i))
    (hOrth : ∀ x i j, i ≠ j → P x i * P x j = 0)
    (hSum : ∀ x, ∑ i, P x i = 1) :
    HasParent ((1+r)/3) P := by
  let X : Letter → Matrix d d ℂ := fun a => P a.1 a.2
  have hp (s : Fin 3) (i j : Fin 4) :
      X (s,i) * X (s,j) = if i = j then X (s,i) else 0 := by
    by_cases h : i = j
    · subst j
      simpa [X] using (isStarProjection_iff'.mp (hProj s i)).1
    · simpa [X, h] using hOrth s i j h
  have hc (s : Fin 3) : X (s,0) + X (s,1) + X (s,2) + X (s,3) = 1 := by
    simpa [X, Fin.sum_univ_succ, add_assoc] using hSum s
  have hs (a : Letter) : star (X a) = X a := (isStarProjection_iff'.mp (hProj a.1 a.2)).2
  let G (a : Outcome) := eval r X (parentExpr a)
  refine ⟨G, ?_, SingletonNormalization.exact_normalization_compressed r hr X hp hSum hs, ?_⟩
  · intro a
    change (eval r X (gramExpr 9 zCoeff (parentAmplitude a))).PosSemidef
    rw [eval_gramExpr r hr X hs]
    simp only [algebraMap_real_mul_eq_smul, Matrix.star_eq_conjTranspose]
    exact gramReal_pos _ hz _
  · intro x i
    have h := exact_marginal hmarg r hr X hp hc x i
    change ((∑ a ∈ Finset.univ.filter (fun a : Outcome => outcomeAt a x = i),
      eval r X (parentExpr a)) - ((1+r)/3) • P x i).PosSemidef
    rw [h, algebraMap_real_mul_eq_smul]
    change (((((1+r)/3 : ℝ) : ℂ) • P x i +
      eval r (X ∘ shiftLetter x i) residualExpr) -
      ((((1+r)/3 : ℝ) : ℂ) • P x i)).PosSemidef
    rw [add_sub_cancel_left, residualExpr,
      eval_gramExpr r hr (X ∘ shiftLetter x i) (fun a => hs (shiftLetter x i a))]
    simp only [algebraMap_real_mul_eq_smul, Matrix.star_eq_conjTranspose]
    exact gramReal_pos _ hw _

end Assembly

end FourOutcomeTriple

namespace FourOutcomeTriple
open Reflection
variable {d : Type*} [Fintype d] [DecidableEq d]

private theorem zCoeff_eq (r : ℝ) :
    (Matrix.of (fun i j => (zCoeff i j).val r) : Matrix (Fin 9) (Fin 9) ℝ) =
      realGram 9 zDen zData r := by
  ext i j
  cases h : (zData[i.val]!)[j.val]! with
  | mk a t =>
    rcases t with ⟨b,c⟩
    simp [zCoeff, realGram, gramValue, Coeff.val, h, Rat.cast_div]

private theorem wCoeff_eq (r : ℝ) :
    (Matrix.of (fun i j => (wCoeff i j).val r) : Matrix (Fin 106) (Fin 106) ℝ) =
      realGram 106 wDen wData r := by
  ext i j
  cases h : (wData[i.val]!)[j.val]! with
  | mk a t =>
    rcases t with ⟨b,c⟩
    simp [wCoeff, realGram, gramValue, Coeff.val, h, Rat.cast_div]

/-- Every triple of four-outcome POVMs admits a joint parent with the claimed visibility. -/
theorem universal_visibility (P : Measurement d) (hP : IsPOVM P) : HasParent threshold P := by
  have hz : (Matrix.of (fun i j => (zCoeff i j).val (Real.cos (Real.pi / 9))) :
      Matrix (Fin 9) (Fin 9) ℝ).PosSemidef := by rw [zCoeff_eq]; exact parentGram_posSemidef_kernel
  have hw : (Matrix.of (fun i j => (wCoeff i j).val (Real.cos (Real.pi / 9))) :
      Matrix (Fin 106) (Fin 106) ℝ).PosSemidef := by rw [wCoeff_eq]; exact marginalPrincipal_posSemidef_kernel
  exact parent_of_projective (0 : Fin 4) outcomeAt (threshold : ℂ) P hP.1 hP.2
    (fun Q hQ ho hs => projective_parent_from_certificate
      (Real.cos (Real.pi / 9)) gramCos_cubic hz hw marginalChecks_true Q hQ ho hs)

private theorem outcomeAt_eq_pick (a : Outcome) (x : Fin 3) :
    outcomeAt a x = Sharpness.pick x a := by
  fin_cases x <;> rfl

/-- The previously published dimension-eight triple witnesses sharpness. -/
theorem sharp_visibility :
    ∃ P : Measurement (Fin 8), IsPVM P ∧ ∀ η, HasParent η P → η ≤ threshold := by
  refine ⟨Sharpness.A, ⟨⟨Sharpness.A_psd, Sharpness.A_sum⟩, Sharpness.A_projection,
    fun x _ _ h => Sharpness.A_orthogonal x h⟩, ?_⟩
  intro η h
  obtain ⟨G, hG, hGsum, hm⟩ := h
  apply Sharpness.upper_bound Sharpness.cos_gt_half gramCos_cubic G hG hGsum
  simpa only [Finset.sum_filter, outcomeAt_eq_pick] using hm

/-- Sharp unrestricted visibility for three four-outcome measurements. -/
theorem conjecture10_three_four :
    (∀ (d : Type) [Fintype d] [DecidableEq d] (P : Measurement d),
      IsPOVM P → HasParent threshold P) ∧
    (∃ P : Measurement (Fin 8), IsPVM P ∧ ∀ η, HasParent η P → η ≤ threshold) :=
  ⟨fun _ _ _ => universal_visibility, sharp_visibility⟩

/-- The concrete SOS witness uses degree at most three and satisfies the exact
normalization and marginal checks, with positive scalar Grams. -/
theorem level_three_certificate :
    (∀ a i, ∀ t ∈ parentAmplitude a i, t.1.length ≤ 3) ∧
    (∀ i, ∀ t ∈ contactAmplitude i, t.1.length ≤ 3) ∧
    (realGram 9 zDen zData (Real.cos (Real.pi / 9))).PosSemidef ∧
    (realGram 106 wDen wData (Real.cos (Real.pi / 9))).PosSemidef ∧
    (∀ (d : Type) [Fintype d] [DecidableEq d] (X : Letter → Matrix d d ℂ),
      (∀ s i j, X (s,i) * X (s,j) = if i = j then X (s,i) else 0) →
      (∀ s, ∑ i, X (s,i) = 1) → (∀ a, star (X a) = X a) →
      ∑ a : Outcome, eval (Real.cos (Real.pi / 9)) X (parentExpr a) = 1) ∧
    marginalChecks = true :=
  ⟨parentAmplitude_degree, contactAmplitude_degree, parentGram_posSemidef_kernel,
    marginalPrincipal_posSemidef_kernel,
    (fun _ _ _ => SingletonNormalization.exact_normalization_compressed _ gramCos_cubic),
    marginalChecks_true⟩

#print axioms level_three_certificate
#print axioms universal_visibility
#print axioms sharp_visibility
#print axioms conjecture10_three_four
end FourOutcomeTriple

