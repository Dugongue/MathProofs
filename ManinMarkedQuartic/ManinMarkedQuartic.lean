import Mathproof.ManinFixedMarks
import Mathproof.ManinUniversalLine
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.LinearAlgebra.Dimension.Free

/-!
# A single homogeneous quartic for all marked degree spectra

Expand a bilinear map in integral bases and sum the squares of the diagonal
coordinates. Apply this to the fixed Manin cone with the universal enumerable
predicate. The coefficients of the quartic and the whole family of primitive
linear markings are fixed. A progression in the parameter selects a predicate.

This is an arithmetic statement about integral points. It uses the selector
from section 2 of SharpSixRetractions in the Manin extension program.
-/

namespace ManinBilinear.MarkedQuartic
open MvPolynomial FixedMarks FixedMachine

noncomputable section
section Coordinates

variable {M N : Type} [AddCommGroup M] [AddCommGroup N]
    {m k : ℕ} (e : Module.Basis (Fin m) ℤ M) (f : Module.Basis (Fin k) ℤ N)
    (B : M →ₗ[ℤ] M →ₗ[ℤ] N)

def component (t : Fin k) : MvPolynomial (Fin m) ℤ :=
  ∑ i, ∑ j, C (f.equivFun (B (e i) (e j)) t) * (X i * X j)

def quartic : MvPolynomial (Fin m) ℤ := ∑ t, component e f B t ^ 2

theorem homogeneous : (quartic e f B).IsHomogeneous 4 := by
  refine IsHomogeneous.sum _ _ _ fun t _ => ?_
  have h : (component e f B t).IsHomogeneous 2 := by
    refine IsHomogeneous.sum _ _ _ fun i _ => IsHomogeneous.sum _ _ _ fun j _ => ?_
    exact ((isHomogeneous_X ℤ i).mul (isHomogeneous_X ℤ j)).C_mul _
  exact h.pow 2

theorem nonnegative (x : Fin m → ℤ) : 0 ≤ eval x (quartic e f B) := by
  unfold quartic
  rw [map_sum]
  exact Finset.sum_nonneg fun t _ => by rw [map_pow]; exact sq_nonneg _

theorem coordinate (x : Fin m → ℤ) (t : Fin k) :
    eval x (component e f B t) =
      f.equivFun (B (e.equivFun.symm x) (e.equivFun.symm x)) t := by
  rw [Module.Basis.equivFun_symm_apply]
  simp only [component, map_sum, map_mul, eval_C, eval_X, map_smul, LinearMap.sum_apply,
    LinearMap.smul_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  ac_rfl

theorem zero_iff (x : Fin m → ℤ) :
    eval x (quartic e f B) = 0 ↔ B (e.equivFun.symm x) (e.equivFun.symm x) = 0 := by
  unfold quartic
  rw [map_sum, Finset.sum_eq_zero_iff_of_nonneg (fun t _ => by rw [map_pow]; exact sq_nonneg _)]
  simp only [map_pow, sq_eq_zero_iff, coordinate, Finset.mem_univ, forall_true_left]
  constructor
  · intro h
    apply f.equivFun.injective
    rw [map_zero]
    exact funext h
  · intro h t
    rw [h, map_zero]
    rfl
end Coordinates

def spectrum {m : ℕ} (F : MvPolynomial (Fin m) ℤ) (L : (Fin m → ℤ) →ₗ[ℤ] ℤ) (d : ℤ) :=
  ∃ x, eval x F = 0 ∧ L x = d

theorem universal_quartic :
    ∃ (m : ℕ) (F : MvPolynomial (Fin m) ℤ) (L : ℕ → (Fin m → ℤ) →ₗ[ℤ] ℤ),
      F.IsHomogeneous 4 ∧ (∀ x, 0 ≤ eval x F) ∧
      (∀ n, Function.Surjective (L n)) ∧
      (∀ n d, spectrum F (L n) d ↔ (d ≠ 1 ∧ d ≠ -1) ∨ U n) ∧
      ∀ R : ℕ → Prop, REPred R → ∃ a : ℕ, ∀ n d,
        spectrum F (L (2^a * (2*n+1))) d ↔ (d ≠ 1 ∧ d ≠ -1) ∨ R n := by
  obtain ⟨G,hp,hr⟩ := realization U_re
  let e := Module.finBasis ℤ (Ambient G)
  let f := Module.finBasis ℤ (Out G)
  let L := fun n : ℕ => (mark G n).comp e.equivFun.symm.toLinearMap
  have he (n : ℕ) (d : ℤ) : spectrum (quartic e f (system G)) (L n) d ↔
      (d ≠ 1 ∧ d ≠ -1) ∨ U n := by
    rw [← hr]
    unfold spectrum realizes
    simp only [zero_iff, L, LinearMap.comp_apply, LinearEquiv.coe_coe]
    symm
    exact e.equivFun.symm.surjective.exists
  refine ⟨_,quartic e f (system G),L,homogeneous _ _ _,nonnegative _ _ _,
    fun n => (hp n).comp e.equivFun.symm.surjective,he,fun R h => ?_⟩
  obtain ⟨a,ha⟩ := universal h
  refine ⟨a,fun n d => ?_⟩
  rw [he, ha n]
  rfl

end
end ManinBilinear.MarkedQuartic
