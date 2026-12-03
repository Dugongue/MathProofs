import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.Module.Submodule.Ker
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

namespace QuadraticConeRecognition

/-- In a hyperbolic splitting, vanishing on a cone with a spanning residual cone
forces a quadratic expression to be proportional to the original one. -/
theorem cone_determines_quadratic
    {K W : Type*} [Field K] [AddCommGroup W] [Module K W]
    (Q R : W → K) (L M : W →ₗ[K] K) (a b c : K)
    (hQ : Q 0 = 0) (hR : R 0 = 0)
    (hspan : Submodule.span K {w : W | Q w = 0} = ⊤)
    (hvan : ∀ (x y : K) (w : W), x * y + Q w = 0 →
      a * x ^ 2 + b * y ^ 2 + c * (x * y) + x * L w + y * M w + R w = 0) :
    ∀ (x y : K) (w : W),
      a * x ^ 2 + b * y ^ 2 + c * (x * y) + x * L w + y * M w + R w =
        c * (x * y + Q w) := by
  have ha : a = 0 := by
    simpa [hR] using hvan 1 0 0 (by simp [hQ])
  have hb : b = 0 := by
    simpa [hR] using hvan 0 1 0 (by simp [hQ])
  have vanishR (w : W) (hw : Q w = 0) : R w = 0 := by
    simpa using hvan 0 0 w (by simp [hw])
  have vanishL : Submodule.span K {w : W | Q w = 0} ≤ LinearMap.ker L := by
    refine Submodule.span_le.mpr ?_
    intro w hw
    change Q w = 0 at hw
    change L w = 0
    simpa [ha, vanishR w hw] using hvan 1 0 w (by simp [hw])
  have vanishM : Submodule.span K {w : W | Q w = 0} ≤ LinearMap.ker M := by
    refine Submodule.span_le.mpr ?_
    intro w hw
    change Q w = 0 at hw
    change M w = 0
    simpa [hb, vanishR w hw] using hvan 0 1 w (by simp [hw])
  rw [hspan] at vanishL vanishM
  intro x y w
  have hL : L w = 0 := LinearMap.mem_ker.mp (vanishL Submodule.mem_top)
  have hM : M w = 0 := LinearMap.mem_ker.mp (vanishM Submodule.mem_top)
  have hr : R w = c * Q w := by
    have h := hvan 1 (-Q w) w (by simp)
    simp [ha, hb, hL, hM] at h
    calc
      R w = -(-(c * Q w)) := by
        apply eq_neg_of_add_eq_zero_left
        simpa [add_comm] using h
      _ = c * Q w := neg_neg _
  rw [ha, hb, hL, hM, hr]
  ring


/-- Three distinct nonzero scalars suffice for rigidity when the residual
quadratic form is anisotropic. -/
theorem anisotropic_cone_determines_quadratic
    {K W : Type*} [Field K] [AddCommGroup W] [Module K W]
    (Q R : W → K) (L M : W →ₗ[K] K) (a b c : K)
    (S : Finset K) (hsize : 2 < S.card) (hS : ∀ x ∈ S, x ≠ 0)
    (hQ : Q 0 = 0) (hR : R 0 = 0) (hanis : ∀ w, Q w = 0 → w = 0)
    (hvan : ∀ (x y : K) (w : W), x * y + Q w = 0 →
      a * x ^ 2 + b * y ^ 2 + c * (x * y) + x * L w + y * M w + R w = 0) :
    ∀ (x y : K) (w : W),
      a * x ^ 2 + b * y ^ 2 + c * (x * y) + x * L w + y * M w + R w =
        c * (x * y + Q w) := by
  have ha : a = 0 := by
    simpa [hR] using hvan 1 0 0 (by simp [hQ])
  have hb : b = 0 := by
    simpa [hR] using hvan 0 1 0 (by simp [hQ])
  intro x y w
  by_cases hw : w = 0
  · simp [hw, ha, hb, hQ, hR]
  have hQw : Q w ≠ 0 := fun h => hw (hanis w h)
  let P : Polynomial K :=
    Polynomial.monomial 2 (L w) + Polynomial.monomial 1 (R w - c * Q w) +
      Polynomial.monomial 0 (-(Q w * M w))
  have hpdeg : P.natDegree ≤ 2 := by
    unfold P
    refine Polynomial.natDegree_add_le_of_degree_le
      (Polynomial.natDegree_add_le_of_degree_le (Polynomial.natDegree_monomial_le _) ?_) ?_
    · exact (Polynomial.natDegree_monomial_le _).trans (by decide)
    · exact (Polynomial.natDegree_monomial_le _).trans (by decide)
  have hpzero : P = 0 := by
    apply Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero' P S _ (hpdeg.trans_lt hsize)
    intro t ht
    have ht0 := hS t ht
    have hty : t * (-(Q w) / t) = -(Q w) := by field_simp
    have h := hvan t (-(Q w) / t) w (by rw [hty, neg_add_cancel])
    simp only [ha, hb, zero_mul, zero_add, hty] at h
    simp only [P, Polynomial.eval_add, Polynomial.eval_monomial, pow_zero, mul_one, pow_one]
    calc
      L w * t ^ 2 + (R w - c * Q w) * t + -(Q w * M w) =
          t * (c * -(Q w) + t * L w + (-(Q w) / t) * M w + R w) := by
            field_simp
            ring
      _ = 0 := by rw [h, mul_zero]
  have hL : L w = 0 := by
    simpa [P, Polynomial.coeff_monomial] using
      congrArg (fun p : Polynomial K => p.coeff 2) hpzero
  have hR' : R w = c * Q w := by
    apply sub_eq_zero.mp
    simpa [P, Polynomial.coeff_monomial] using
      congrArg (fun p : Polynomial K => p.coeff 1) hpzero
  have hM : M w = 0 := by
    have hn : -(Q w * M w) = 0 := by
      simpa [P, Polynomial.coeff_monomial] using
        congrArg (fun p : Polynomial K => p.coeff 0) hpzero
    exact (mul_eq_zero.mp (neg_eq_zero.mp hn)).resolve_left hQw
  rw [ha, hb, hL, hM, hR']
  ring

end QuadraticConeRecognition
