import Mathlib.Analysis.CStarAlgebra.Matrix
import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.Tactic

/-!
# Simons Workshop Problem 2.13

This file verifies the finite-grid matrix model, its spectral clusters,
the GMRES residual minimization, and the sharp worst-case half-residual
threshold. Source: https://arxiv.org/html/2602.05394v3#S2.Thmproblem13.

The continuous PDE consistency estimate and the precise Jordan-block and
forward-error estimates in the informal write-up are separate assertions.
-/

set_option autoImplicit false

open scoped Matrix.Norms.L2Operator Kronecker Polynomial RealInnerProductSpace

noncomputable section

namespace SimonsGMRES

section Products

variable {ι R : Type*} [NormedRing R] [NormOneClass R]

private theorem norm_mapped_prod_le (l : List ι) (f : ι → R) (K : ℝ)
    (hK : 0 ≤ K) (hf : ∀ a ∈ l, ‖f a‖ ≤ K) :
    ‖(l.map f).prod‖ ≤ K ^ l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
      simp only [List.map_cons, List.prod_cons, List.length_cons, pow_succ']
      exact (norm_mul_le _ _).trans
        (mul_le_mul (hf a (by simp)) (ih fun b hb => hf b (by simp [hb]))
          (norm_nonneg _) hK)

private theorem norm_mapped_prod_sub_le (l : List ι) (f g : ι → R) (K ε : ℝ)
    (hK : 1 ≤ K) (hε : 0 ≤ ε) (hf : ∀ a ∈ l, ‖f a‖ ≤ K)
    (hg : ∀ a ∈ l, ‖g a‖ ≤ K) (hd : ∀ a ∈ l, ‖f a - g a‖ ≤ ε) :
    ‖(l.map f).prod - (l.map g).prod‖ ≤ (l.length : ℝ) * ε * K ^ l.length := by
  have hK₀ : 0 ≤ K := by linarith
  induction l with
  | nil => simp
  | cons a l ih =>
      let F := (l.map f).prod
      let G := (l.map g).prod
      have hF : ‖F - G‖ ≤ (l.length : ℝ) * ε * K ^ l.length :=
        ih (fun b hb => hf b (by simp [hb])) (fun b hb => hg b (by simp [hb]))
          (fun b hb => hd b (by simp [hb]))
      have hG : ‖G‖ ≤ K ^ l.length :=
        norm_mapped_prod_le l g K hK₀ fun b hb => hg b (by simp [hb])
      have hsplit : f a * F - g a * G = f a * (F - G) + (f a - g a) * G := by
        noncomm_ring
      simp only [List.map_cons, List.prod_cons, List.length_cons, Nat.cast_succ]
      change ‖f a * F - g a * G‖ ≤ _
      rw [hsplit]
      calc
        ‖f a * (F - G) + (f a - g a) * G‖ ≤
            ‖f a‖ * ‖F - G‖ + ‖f a - g a‖ * ‖G‖ :=
          (norm_add_le _ _).trans (add_le_add (norm_mul_le _ _) (norm_mul_le _ _))
        _ ≤ K * ((l.length : ℝ) * ε * K ^ l.length) + ε * K ^ l.length :=
          add_le_add (mul_le_mul (hf a (by simp)) hF (norm_nonneg _) hK₀)
            (mul_le_mul (hd a (by simp)) hG (norm_nonneg _) hε)
        _ ≤ ((l.length : ℝ) + 1) * ε * K ^ (l.length + 1) := by
          rw [pow_succ]
          have h : ε * K ^ l.length ≤ (ε * K ^ l.length) * K := by
            simpa using mul_le_mul_of_nonneg_left hK (mul_nonneg hε (pow_nonneg hK₀ l.length))
          calc
            _ ≤ K * ((l.length : ℝ) * ε * K ^ l.length) + (ε * K ^ l.length) * K :=
              add_le_add_right h _
            _ = _ := by ring

end Products

section Residuals

variable {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]

open Polynomial

/-- The residual polynomial with one factor for each specified center. -/
def clusterPolynomial (centers : List ℝ) : Polynomial ℝ :=
  (centers.map fun t => 1 - C t⁻¹ * X).prod

theorem clusterPolynomial_eval_zero (centers : List ℝ) :
    (clusterPolynomial centers).eval 0 = 1 := by
  induction centers with
  | nil => simp [clusterPolynomial]
  | cons a l ih => simpa [clusterPolynomial, eval_mul, eval_sub] using ih

theorem clusterPolynomial_natDegree_le (centers : List ℝ) :
    (clusterPolynomial centers).natDegree ≤ centers.length := by
  induction centers with
  | nil => simp [clusterPolynomial]
  | cons a l ih =>
      have hdeg : (1 - C a⁻¹ * X : Polynomial ℝ).natDegree ≤ 1 := by
        apply (natDegree_sub_le _ _).trans
        simp only [natDegree_one, zero_le, max_eq_right]
        exact (natDegree_mul_le).trans (by simp)
      change ((1 - C a⁻¹ * X) * clusterPolynomial l).natDegree ≤ l.length + 1
      exact natDegree_mul_le.trans <| by omega

omit [Nonempty ι] in
private theorem aeval_cluster (A : Matrix ι ι ℝ) (centers : List ℝ) :
    aeval A (clusterPolynomial centers) = (centers.map fun t => 1 - t⁻¹ • A).prod := by
  induction centers with
  | nil => simp [clusterPolynomial]
  | cons a l ih =>
      change aeval A ((1 - C a⁻¹ * X) * clusterPolynomial l) =
        (1 - a⁻¹ • A) * (l.map fun t => 1 - t⁻¹ • A).prod
      rw [map_mul, ih, map_sub, map_one, map_mul, aeval_C, aeval_X, Algebra.algebraMap_eq_smul_one,
        smul_mul_assoc, one_mul]

/-- A finite-grid GMRES residual is a minimizer over the standard residual
polynomials with constant coefficient one and degree bounded by the iteration. -/
def IsGMRESResidual (A : Matrix ι ι ℝ) (k : ℕ)
    (r₀ r : EuclideanSpace ℝ ι) : Prop :=
  (∃ p : Polynomial ℝ, p.natDegree ≤ k ∧ p.eval 0 = 1 ∧
    r = WithLp.toLp 2 ((aeval A p).mulVec r₀.ofLp)) ∧
  ∀ p : Polynomial ℝ, p.natDegree ≤ k → p.eval 0 = 1 →
    ‖r‖ ≤ ‖WithLp.toLp 2 ((aeval A p).mulVec r₀.ofLp)‖

private def residualAction (A : Matrix ι ι ℝ) (r₀ : EuclideanSpace ℝ ι) :
    Polynomial ℝ →ₗ[ℝ] EuclideanSpace ℝ ι where
  toFun p := Matrix.toEuclideanLin (aeval A p) r₀
  map_add' p q := by simp
  map_smul' c p := by simp

omit [Nonempty ι] in
private theorem residualAction_one (A : Matrix ι ι ℝ) (r₀ : EuclideanSpace ℝ ι) :
    residualAction A r₀ 1 = r₀ := by
  change WithLp.toLp 2 ((aeval A (1 : Polynomial ℝ)).mulVec r₀.ofLp) = _
  simp

omit [Nonempty ι] in
private theorem residualAction_apply (A : Matrix ι ι ℝ) (r₀ : EuclideanSpace ℝ ι)
    (p : Polynomial ℝ) : residualAction A r₀ p =
      WithLp.toLp 2 ((aeval A p).mulVec r₀.ofLp) := by
  rfl

omit [Nonempty ι] in
/-- The minimization defining exact-arithmetic GMRES always has a residual. -/
theorem exists_gmres_residual (A : Matrix ι ι ℝ) (k : ℕ) (r₀ : EuclideanSpace ℝ ι) :
    ∃ r, IsGMRESResidual A k r₀ r := by
  let P : Submodule ℝ (Polynomial ℝ) := degreeLE ℝ k ⊓ (leval (0 : ℝ)).ker
  let Q := P.map (residualAction A r₀)
  have hp (p : Polynomial ℝ) (hdeg : p.natDegree ≤ k) (hzero : p.eval 0 = 1) : 1 - p ∈ P := by
    refine ⟨mem_degreeLE.mpr (natDegree_le_iff_degree_le.mp ?_), LinearMap.mem_ker.mpr ?_⟩
    · apply (natDegree_sub_le _ _).trans
      simpa using hdeg
    · change (1 - p).eval 0 = 0
      simp [hzero]
  have hproj : Q.starProjection r₀ ∈ Q := by
    rw [Submodule.starProjection_apply]
    exact (Q.orthogonalProjectionOnto r₀).property
  obtain ⟨q, hq, hqproj⟩ := Submodule.mem_map.mp hproj
  have hqdeg : q.natDegree ≤ k := natDegree_le_iff_degree_le.mpr (mem_degreeLE.mp hq.1)
  have hqzero : q.eval 0 = 0 := LinearMap.mem_ker.mp hq.2
  let r := r₀ - Q.starProjection r₀
  refine ⟨r, ⟨1 - q, ?_, ?_, ?_⟩, ?_⟩
  · apply (natDegree_sub_le _ _).trans
    simpa using hqdeg
  · simp [hqzero]
  · rw [← residualAction_apply, map_sub, residualAction_one, hqproj]
  · intro p hdeg hzero
    have hq' : residualAction A r₀ (1 - p) ∈ Q :=
      Submodule.mem_map.mpr ⟨_, hp p hdeg hzero, rfl⟩
    have hb : BddBelow (Set.range fun x : Q => ‖r₀ - (x : EuclideanSpace ℝ ι)‖) :=
      ⟨0, fun _ ⟨_, hx⟩ => hx ▸ norm_nonneg _⟩
    change ‖r₀ - Q.starProjection r₀‖ ≤ _
    rw [Submodule.starProjection_minimal, ← residualAction_apply]
    refine (ciInf_le hb (⟨_, hq'⟩ : Q)).trans_eq ?_
    change ‖r₀ - residualAction A r₀ (1 - p)‖ = _
    rw [map_sub, residualAction_one, sub_sub_cancel]

/-- The constant-coefficient condition is exactly the usual Krylov correction
constraint `p = 1 - X q`, including the zero-step case. -/
theorem normalized_iff_krylov (p : Polynomial ℝ) (k : ℕ) :
    p.natDegree ≤ k ∧ p.eval 0 = 1 ↔
      ∃ q : Polynomial ℝ, q.degree < (k : WithBot ℕ) ∧ p = 1 - X * q := by
  constructor
  · rintro ⟨hp, hp₀⟩
    let t := 1 - p
    have ht₀ : t.coeff 0 = 0 := by
      change (1 - p).coeff 0 = 0
      simpa [← coeff_zero_eq_eval_zero] using (show (1 - p).eval 0 = 0 by simp [hp₀])
    have ht : t.natDegree ≤ k := (natDegree_sub_le _ _).trans (by simpa using hp)
    refine ⟨t.divX, ?_, ?_⟩
    · by_cases h : t = 0
      · simp [h]
      · exact (degree_divX_lt h).trans_le (degree_le_of_natDegree_le ht)
    · have ht' : X * t.divX = t := by simpa [ht₀] using X_mul_divX_add t
      rw [ht']
      exact (sub_sub_cancel 1 p).symm
  · rintro ⟨q, hq, rfl⟩
    refine ⟨?_, by simp⟩
    by_cases h : q = 0
    · simp [h]
    · have hd := (natDegree_lt_iff_degree_lt h).mpr hq
      apply (natDegree_sub_le _ _).trans
      simp only [natDegree_one, zero_le, max_eq_right]
      apply natDegree_mul_le.trans
      simpa [Nat.add_comm] using (Nat.succ_le_of_lt hd)

omit [Nonempty ι] in
/-- A dual vector orthogonal to all the admitted residual corrections
gives a rigorous lower bound for the residual norm. -/
theorem residual_dual_lower (A : Matrix ι ι ℝ) (k : ℕ)
    (r₀ r w : EuclideanSpace ℝ ι) (hr : IsGMRESResidual A k r₀ r)
    (hw : ∀ j : ℕ, 0 < j → j ≤ k →
      inner ℝ w (WithLp.toLp 2 ((A ^ j).mulVec r₀.ofLp)) = 0) :
    inner ℝ w r₀ ≤ ‖w‖ * ‖r‖ := by
  obtain ⟨p, hpd, hp₀, hpr⟩ := hr.1
  let L : Polynomial ℝ →ₗ[ℝ] ℝ := (innerSL ℝ w).toLinearMap.comp (residualAction A r₀)
  have happly (q : Polynomial ℝ) : L q =
      inner ℝ w (WithLp.toLp 2 ((aeval A q).mulVec r₀.ofLp)) := rfl
  have h₀ : L (1 : Polynomial ℝ) = inner ℝ w r₀ := by
    rw [happly, map_one, Matrix.one_mulVec, WithLp.toLp_ofLp]
  have hx (j : ℕ) (hj : 0 < j) (hjk : j ≤ k) : L (X ^ j) = 0 := by
    rw [happly, map_pow, aeval_X]
    exact hw j hj hjk
  have hpcoeff : p.coeff 0 = 1 := by rwa [coeff_zero_eq_eval_zero]
  have hsum : L p = ∑ j ∈ Finset.range (k + 1), p.coeff j * L (X ^ j) := by
    calc
      L p = L (∑ j ∈ Finset.range (k + 1), C (p.coeff j) * X ^ j) := by
        exact congrArg L (p.as_sum_range_C_mul_X_pow' (Nat.lt_succ_of_le hpd))
      _ = _ := by simp only [map_sum, ← smul_eq_C_mul, LinearMap.map_smul, smul_eq_mul]
  rw [Finset.sum_eq_single 0] at hsum
  · rw [hpcoeff, pow_zero, one_mul, h₀, happly, ← hpr] at hsum
    exact hsum ▸ real_inner_le_norm w r
  · intro j hj hj₀
    rw [hx j (Nat.pos_of_ne_zero hj₀) (Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)), mul_zero]
  · simp

/-- The quantitative perturbation argument. The bound is uniform over matrix
sizes satisfying the stated operator-norm bounds. -/
theorem gmres_cluster_perturbation (A A₀ : Matrix ι ι ℝ)
    (centers : List ℝ) (ε : ℝ) (hε : 0 ≤ ε)
    (hcenters : ∀ t ∈ centers, 1 ≤ t) (hA : ‖A‖ ≤ 7) (hA₀ : ‖A₀‖ ≤ 7)
    (hΔ : ‖A - A₀‖ ≤ ε) (hroot : aeval A₀ (clusterPolynomial centers) = 0)
    (r₀ r : EuclideanSpace ℝ ι) (hr : IsGMRESResidual A centers.length r₀ r) :
    ‖r‖ ≤ ((centers.length : ℝ) * ε * 8 ^ centers.length) * ‖r₀‖ := by
  have hcoeff : ∀ t ∈ centers, ‖t⁻¹‖ ≤ (1 : ℝ) := by
    intro t ht
    have hp : 0 < t := lt_of_lt_of_le zero_lt_one (hcenters t ht)
    rw [Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hp)]
    exact inv_le_one_of_one_le₀ (hcenters t ht)
  have hfac (M : Matrix ι ι ℝ) (hM : ‖M‖ ≤ 7) (t : ℝ) (ht : t ∈ centers) :
      ‖1 - t⁻¹ • M‖ ≤ 8 := by
    calc
      ‖1 - t⁻¹ • M‖ ≤ ‖(1 : Matrix ι ι ℝ)‖ + ‖t⁻¹ • M‖ := norm_sub_le _ _
      _ = 1 + ‖t⁻¹‖ * ‖M‖ := by rw [norm_one, norm_smul]
      _ ≤ 8 := by
        have h := mul_le_mul (hcoeff t ht) hM (norm_nonneg _) (by norm_num : (0 : ℝ) ≤ 1)
        linarith
  have hfacΔ : ∀ t ∈ centers, ‖(1 - t⁻¹ • A) - (1 - t⁻¹ • A₀)‖ ≤ ε := by
    intro t ht
    have heq : (1 - t⁻¹ • A) - (1 - t⁻¹ • A₀) = -(t⁻¹ • (A - A₀)) := by
      rw [smul_sub]
      abel
    rw [heq, norm_neg, norm_smul]
    simpa using (mul_le_mul (hcoeff t ht) hΔ (norm_nonneg _) (by norm_num : (0 : ℝ) ≤ 1))
  have hpoly : ‖aeval A (clusterPolynomial centers)‖ ≤
      (centers.length : ℝ) * ε * 8 ^ centers.length := by
    have hprod := norm_mapped_prod_sub_le centers (fun t => 1 - t⁻¹ • A)
      (fun t => 1 - t⁻¹ • A₀) 8 ε (by norm_num) hε (hfac A hA) (hfac A₀ hA₀) hfacΔ
    rwa [← aeval_cluster A, ← aeval_cluster A₀, hroot, sub_zero] at hprod
  refine (hr.2 _ (clusterPolynomial_natDegree_le _) (clusterPolynomial_eval_zero _)).trans ?_
  exact (Matrix.l2_opNorm_mulVec _ _).trans (mul_le_mul_of_nonneg_right hpoly (norm_nonneg _))

end Residuals

section Model

open Matrix Polynomial

private theorem norm_diagonal_le {ι : Type*} [Fintype ι] [DecidableEq ι] (v : ι → ℝ)
    (K : ℝ) (hK : 0 ≤ K) (hv : ∀ i, ‖v i‖ ≤ K) :
    ‖diagonal v‖ ≤ K := by
  rw [l2_opNorm_diagonal]
  exact (pi_norm_le_iff_of_nonneg hK).mpr hv

private def incidence {ι : Type*} (q : ι → ι → Prop) [DecidableRel q] : Matrix ι ι ℝ :=
  Matrix.of fun i j => if q i j then 1 else 0

private theorem norm_incidence_le_one {ι : Type*} [Fintype ι] [DecidableEq ι]
    (q : ι → ι → Prop) [DecidableRel q]
    (hrow : ∀ i j k, q i j → q i k → j = k)
    (hcol : ∀ j i k, q i j → q k j → i = k) : ‖incidence q‖ ≤ 1 := by
  classical
  let S := incidence q
  let f : ι → ℝ := fun j => if ∃ i, q i j then 1 else 0
  have hgram : Sᴴ * S = diagonal f := by
    ext j k
    simp only [mul_apply, conjTranspose_apply, RCLike.star_def, RCLike.conj_to_real,
      S, incidence, of_apply]
    by_cases h : j = k
    · subst k
      rw [diagonal_apply_eq]
      by_cases hex : ∃ i, q i j
      · obtain ⟨i, hi⟩ := hex
        rw [Finset.sum_eq_single i]
        · simp [hi, f, show ∃ i, q i j from ⟨i, hi⟩]
        · intro x _ hx
          have hn : ¬q x j := fun h => hx (hcol j x i h hi)
          simp [hn]
        · simp
      · simp [f, show ∀ i, ¬q i j from fun i hi => hex ⟨i, hi⟩]
    · rw [diagonal_apply_ne f h]
      apply Finset.sum_eq_zero
      intro i _
      by_cases hj : q i j
      · have hk : ¬q i k := fun hk => h (hrow i j k hj hk)
        simp [hj, hk]
      · simp [hj]
  have hb : ‖Sᴴ * S‖ ≤ 1 := by
    rw [hgram]
    apply norm_diagonal_le f 1 zero_le_one
    intro i
    by_cases h : ∃ j, q j i <;> simp [f, h]
  rw [l2_opNorm_conjTranspose_mul_self] at hb
  change ‖S‖ ≤ 1
  nlinarith [norm_nonneg S]

/-- The real center of channel `i`, with zero-based indices. -/
def center {m : ℕ} (i : Fin m) : ℝ := 1 + ((i.val : ℝ) + 1) / ((m : ℝ) + 1)

theorem center_range {m : ℕ} (i : Fin m) : 1 < center i ∧ center i < 2 := by
  have hi : (i.val : ℝ) < m := by exact_mod_cast i.isLt
  have hden : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  constructor
  · have h : 0 < ((i.val : ℝ) + 1) / ((m : ℝ) + 1) := div_pos (by positivity) hden
    dsimp [center]; linarith
  · have h : ((i.val : ℝ) + 1) / ((m : ℝ) + 1) < 1 :=
      (div_lt_iff₀ hden).2 (by linarith)
    dsimp [center]; linarith

/-- The grid runs from `1/N` to `1`. -/
def grid {N : ℕ} (j : Fin N) : ℝ := ((j.val : ℝ) + 1) / (N : ℝ)

theorem grid_range {N : ℕ} (j : Fin N) : 0 < grid j ∧ grid j ≤ 1 := by
  have hN : (0 : ℝ) < (N : ℝ) := by exact_mod_cast (Nat.zero_lt_of_lt j.isLt)
  have hj : (j.val : ℝ) + 1 ≤ (N : ℝ) := by exact_mod_cast j.isLt
  exact ⟨div_pos (by positivity) hN, (div_le_iff₀ hN).2 (by simpa using hj)⟩

def profile {N : ℕ} (j : Fin N) : ℝ := max 0 (1 / 2 - grid j) ^ 2

theorem profile_range {N : ℕ} (j : Fin N) : 0 ≤ profile j ∧ profile j ≤ 1 / 4 := by
  have h0 : 0 ≤ max (0 : ℝ) (1 / 2 - grid j) := le_max_left _ _
  have h1 : max (0 : ℝ) (1 / 2 - grid j) ≤ 1 / 2 :=
    max_le (by norm_num) (by linarith [(grid_range j).1])
  exact ⟨sq_nonneg _, by dsimp [profile]; nlinarith⟩

abbrev Index (m N : ℕ) := Fin m × Fin N

def channelShift (m N : ℕ) : Matrix (Index m N) (Index m N) ℝ :=
  incidence (fun i j : Index m N => j.1.val = i.1.val + 1 ∧ j.2 = i.2)

def spatialShift (m N : ℕ) : Matrix (Index m N) (Index m N) ℝ :=
  incidence (fun i j : Index m N => i.1 = j.1 ∧ i.2.val = j.2.val + 1)

theorem norm_channelShift (m N : ℕ) : ‖channelShift m N‖ ≤ 1 := by
  apply norm_incidence_le_one
  · intro i j k hj hk
    exact Prod.ext (Fin.ext (hj.1.trans hk.1.symm)) (hj.2.trans hk.2.symm)
  · intro j i k hi hk
    exact Prod.ext (Fin.ext (by have h₁ := hi.1; have h₂ := hk.1; omega)) (hi.2.symm.trans hk.2)

theorem norm_spatialShift (m N : ℕ) : ‖spatialShift m N‖ ≤ 1 := by
  apply norm_incidence_le_one
  · intro i j k hj hk
    exact Prod.ext (hj.1.symm.trans hk.1) (Fin.ext (by have h₁ := hj.2; have h₂ := hk.2; omega))
  · intro j i k hi hk
    exact Prod.ext (hi.1.trans hk.1.symm) (Fin.ext (hi.2.trans hk.2.symm))

/-- The zero-width reference matrix with one-way coupling of strength four. -/
def reference (m N : ℕ) : Matrix (Index m N) (Index m N) ℝ :=
  diagonal (fun i : Index m N => center i.1) - (4 : ℝ) • channelShift m N

/-- The output of the common upwind sweep, including the discretized flux correction. -/
def preconditioned (m N : ℕ) (δ : ℝ) : Matrix (Index m N) (Index m N) ℝ :=
  reference m N + δ • (diagonal (fun i : Index m N => profile i.2) +
    diagonal (fun i : Index m N => grid i.2) * spatialShift m N)

theorem norm_reference (m N : ℕ) : ‖reference m N‖ ≤ 6 := by
  have hdiag : ‖diagonal (fun i : Index m N => center i.1)‖ ≤ (2 : ℝ) :=
    norm_diagonal_le _ _ (by norm_num) fun i => by
      rw [Real.norm_eq_abs, abs_of_pos (lt_trans zero_lt_one (center_range i.1).1)]
      exact (center_range i.1).2.le
  have hS := norm_channelShift m N
  calc
    ‖reference m N‖ ≤ ‖diagonal (fun i : Index m N => center i.1)‖ +
        ‖(4 : ℝ) • channelShift m N‖ := norm_sub_le _ _
    _ ≤ 6 := by rw [norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 4)]; linarith

theorem norm_preconditioned_sub (m N : ℕ) (δ : ℝ) (hδ : 0 ≤ δ) :
    ‖preconditioned m N δ - reference m N‖ ≤ 2 * δ := by
  have hd : ‖diagonal (fun i : Index m N => profile i.2)‖ ≤ (1 : ℝ) / 4 :=
    norm_diagonal_le _ _ (by norm_num) fun i => by
      rw [Real.norm_of_nonneg (profile_range i.2).1]
      exact (profile_range i.2).2
  have hg : ‖diagonal (fun i : Index m N => grid i.2)‖ ≤ (1 : ℝ) :=
    norm_diagonal_le _ _ zero_le_one fun i => by
      rw [Real.norm_of_nonneg (grid_range i.2).1.le]
      exact (grid_range i.2).2
  have hS := norm_spatialShift m N
  rw [preconditioned, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hδ]
  have hr : ‖diagonal (fun i : Index m N => profile i.2) +
      diagonal (fun i : Index m N => grid i.2) * spatialShift m N‖ ≤ 2 := by
    have hmul := (norm_mul_le (diagonal (fun i : Index m N => grid i.2)) (spatialShift m N)).trans
      (mul_le_mul hg hS (norm_nonneg _) zero_le_one)
    have h := norm_add_le (diagonal (fun i : Index m N => profile i.2))
      (diagonal (fun i : Index m N => grid i.2) * spatialShift m N)
    linarith
  simpa [mul_comm] using mul_le_mul_of_nonneg_left hr hδ

private def channelCore (m : ℕ) : Matrix (Fin m) (Fin m) ℝ :=
  diagonal center - (4 : ℝ) • incidence (fun i j : Fin m => j.val = i.val + 1)

private theorem channelCore_diagonal (m : ℕ) (i : Fin m) : channelCore m i i = center i := by
  simp [channelCore, incidence]

private theorem channelCore_upper (m : ℕ) : (channelCore m).IsUpperTriangular := by
  intro i j h
  have hne : i ≠ j := ne_of_gt h
  have hn : j.val ≠ i.val + 1 := by have h' : j.val < i.val := h; omega
  simp [channelCore, incidence, diagonal_apply_ne _ hne, hn]

private def channelLift (m N : ℕ) : Matrix (Fin m) (Fin m) ℝ →ₐ[ℝ]
    Matrix (Index m N) (Index m N) ℝ where
  toFun H := H ⊗ₖ (1 : Matrix (Fin N) (Fin N) ℝ)
  map_one' := one_kronecker_one
  map_mul' H J := by
    simpa using (mul_kronecker_mul H J (1 : Matrix (Fin N) (Fin N) ℝ) 1)
  map_zero' := by ext i j; simp
  map_add' H J := add_kronecker _ _ _
  commutes' r := by
    rw [Algebra.algebraMap_eq_smul_one, smul_kronecker, one_kronecker_one,
      ← Algebra.algebraMap_eq_smul_one]

private theorem channelLift_core (m N : ℕ) : channelLift m N (channelCore m) = reference m N := by
  ext ⟨i, s⟩ ⟨j, t⟩
  by_cases e : s = t
  · subst t
    by_cases h : i = j
    · subst j; simp [channelLift, channelCore, reference, channelShift, incidence]
    · simp [channelLift, channelCore, reference, channelShift, incidence, h, diagonal_apply_ne]
  · simp [channelLift, reference, channelShift, incidence, e, Ne.symm e, diagonal_apply_ne]

private theorem normalized_factor {m : ℕ} (i : Fin m) :
    (1 - C (center i)⁻¹ * X : Polynomial ℝ) = C (-(center i)⁻¹) * (X - C (center i)) := by
  have hn : center i ≠ 0 := ne_of_gt (lt_trans zero_lt_one (center_range i).1)
  rw [map_neg, neg_mul, mul_sub, ← map_mul, inv_mul_cancel₀ hn, map_one]
  ring

theorem reference_annihilated (m N : ℕ) :
    aeval (reference m N) (clusterPolynomial (List.ofFn (@center m))) = 0 := by
  have hprod : clusterPolynomial (List.ofFn (@center m)) =
      (∏ i : Fin m, C (-(center i)⁻¹)) * (channelCore m).charpoly := by
    rw [clusterPolynomial, List.map_ofFn, List.prod_ofFn,
      charpoly_of_isUpperTriangular _ (channelCore_upper m), ← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl (fun i _ => by
      rw [channelCore_diagonal]
      exact normalized_factor i)
  have hc : aeval (channelCore m) (clusterPolynomial (List.ofFn (@center m))) = 0 := by
    rw [hprod, map_mul, aeval_self_charpoly, mul_zero]
  rw [← channelLift_core, aeval_algHom_apply, hc, map_zero]

private def channelSpatialOrder (m N : ℕ) (i : Index m N) : Fin m ×ₗ (Fin N)ᵒᵈ :=
  toLex (i.1, OrderDual.toDual i.2)

private theorem channelSpatialOrder_injective (m N : ℕ) :
    Function.Injective (channelSpatialOrder m N) := by
  intro i j h
  exact Prod.ext (congrArg (fun p => (ofLex p).1) h)
    (congrArg (fun p : Fin m ×ₗ (Fin N)ᵒᵈ => @OrderDual.ofDual (Fin N) (ofLex p).2) h)

/-- The exact characteristic polynomial, with algebraic multiplicities. -/
theorem charpoly_preconditioned (m N : ℕ) (δ : ℝ) :
    (preconditioned m N δ).charpoly =
      ∏ i : Index m N, (X - C (center i.1 + δ * profile i.2)) := by
  let ord : LinearOrder (Index m N) :=
    LinearOrder.lift' (channelSpatialOrder m N) (channelSpatialOrder_injective m N)
  have hupper : @Matrix.IsUpperTriangular (Index m N) ℝ _ ord.toLT (preconditioned m N δ) := by
    intro i j h
    change channelSpatialOrder m N j < channelSpatialOrder m N i at h
    have hj : j.1 < i.1 ∨ j.1 = i.1 ∧ i.2 < j.2 := Prod.Lex.toLex_lt_toLex.mp h
    have hne : i ≠ j := by rintro rfl; simp at hj
    have hnchan : ¬(j.1.val = i.1.val + 1 ∧ j.2 = i.2) := by
      intro hc
      rcases hj with hj | hj
      · have ht : j.1.val < i.1.val := hj
        omega
      · have ht : j.1.val = i.1.val := congrArg Fin.val hj.1
        omega
    have hnspace : ¬(i.1 = j.1 ∧ i.2.val = j.2.val + 1) := by
      intro hs
      rcases hj with hj | hj
      · exact (ne_of_lt hj) hs.1.symm
      · have ht : i.2.val < j.2.val := hj.2
        omega
    simp [preconditioned, reference, diagonal_mul, diagonal_apply_ne _ hne,
      channelShift, spatialShift, incidence, hnchan, hnspace]
  rw [@Matrix.charpoly_of_isUpperTriangular ℝ _ (Index m N) _ _ ord _ hupper]
  exact Finset.prod_congr rfl fun i _ => by
    simp [preconditioned, reference, diagonal_mul, channelShift, spatialShift, incidence, smul_eq_mul]

theorem spectral_intervals_disjoint {m : ℕ} {i j : Fin m} (hij : i < j) (δ : ℝ)
    (hδ : δ ≤ 1 / (4 * ((m : ℝ) + 1))) : center i + δ / 4 < center j := by
  have hden : 0 < (m : ℝ) + 1 := by positivity
  have hgap : 1 ≤ (j.val : ℝ) - (i.val : ℝ) := by
    have hx : i.val + 1 ≤ j.val := hij
    have hx' : (i.val : ℝ) + 1 ≤ (j.val : ℝ) := by exact_mod_cast hx
    linarith
  have hδ' : δ * ((m : ℝ) + 1) ≤ 1 / 4 := by
    have h4 : 0 < 4 * ((m : ℝ) + 1) := by positivity
    have hh := (le_div_iff₀ h4).mp hδ
    linarith only [show δ * (4 * ((m : ℝ) + 1)) = 4 * (δ * ((m : ℝ) + 1)) by ring, hh]
  have h : δ / 4 < ((j.val : ℝ) - (i.val : ℝ)) / ((m : ℝ) + 1) := by
    apply (lt_div_iff₀ hden).2
    linarith only [hδ', hgap, show δ / 4 * ((m : ℝ) + 1) = (δ * ((m : ℝ) + 1)) / 4 by ring]
  dsimp [center]
  rw [sub_div] at h
  simp only [add_div]
  linarith

theorem grid_eigenvalue_in_interval {m N : ℕ} (i : Index m N) (δ : ℝ) (hδ : 0 ≤ δ) :
    center i.1 ≤ center i.1 + δ * profile i.2 ∧
    center i.1 + δ * profile i.2 ≤ center i.1 + δ / 4 := by
  have h₁ := mul_nonneg hδ (profile_range i.2).1
  have h₂ := mul_le_mul_of_nonneg_left (profile_range i.2).2 hδ
  constructor <;> linarith

/-- The first and last grid points show that every spectral interval contains
at least two distinct listed eigenvalues when the grid has at least three vertices. -/
theorem cluster_positive_width {m N : ℕ} (hN : 3 ≤ N) (i : Fin m) (δ : ℝ) (hδ : 0 < δ) :
    ∃ j k : Fin N, center i + δ * profile j < center i + δ * profile k := by
  let first : Fin N := ⟨0, by omega⟩
  let last : Fin N := ⟨N - 1, by omega⟩
  have hreal : (3 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hN
  have hn : (0 : ℝ) < N := by linarith
  have hfirst : grid first < 1 / 2 := by
    simp only [grid, first, Nat.cast_zero]
    exact (div_lt_iff₀ hn).mpr (by linarith)
  have hlast : grid last = 1 := by
    change (((N - 1 : ℕ) : ℝ) + 1) / N = 1
    apply (div_eq_iff (ne_of_gt hn)).mpr
    have h : (((N - 1 : ℕ) : ℝ) + 1) = N := by exact_mod_cast (show N - 1 + 1 = N by omega)
    linarith
  have hlast' : profile last = 0 := by norm_num [profile, hlast]
  have hfirst' : 0 < profile first := by
    unfold profile
    have h : 0 < 1 / 2 - grid first := sub_pos.mpr hfirst
    rw [max_eq_right h.le]
    positivity
  refine ⟨last, first, ?_⟩
  rw [hlast', mul_zero, add_zero]
  exact lt_add_of_pos_right _ (mul_pos hδ hfirst')

theorem preconditioned_nonsymmetric (m N : ℕ) (hm : 0 < m) (hN : 2 ≤ N)
    (δ : ℝ) (hδ : 0 < δ) : (preconditioned m N δ)ᵀ ≠ preconditioned m N δ := by
  let c : Fin m := ⟨0, hm⟩
  let i : Index m N := (c, ⟨0, by omega⟩)
  let j : Index m N := (c, ⟨1, by omega⟩)
  have hji : preconditioned m N δ j i = δ * grid j.2 := by
    simp [preconditioned, reference, diagonal_mul, channelShift, spatialShift,
      incidence, i, j, smul_eq_mul]
  have hij : preconditioned m N δ i j = 0 := by
    simp [preconditioned, reference, diagonal_mul, channelShift, spatialShift,
      incidence, i, j]
  intro he
  have h := congrArg (fun M : Matrix (Index m N) (Index m N) ℝ => M i j) he
  change preconditioned m N δ j i = preconditioned m N δ i j at h
  rw [hji, hij] at h
  exact (mul_pos hδ (grid_range j.2).1).ne' h

/-- A separate difference sweep in every channel. Its inverse is the cumulative
sum in the spatial direction. `N` is the reciprocal grid spacing. -/
def sweepMatrix (m N : ℕ) : Matrix (Index m N) (Index m N) ℝ :=
  (N : ℝ) • (1 - spatialShift m N)

/-- The discrete flux balance, obtained by applying the spatial differences
to the coupled nodal flux matrix `preconditioned`. -/
def fluxBalance (m N : ℕ) (δ : ℝ) : Matrix (Index m N) (Index m N) ℝ :=
  sweepMatrix m N * preconditioned m N δ

theorem unit_sweep (m N : ℕ) (hN : 0 < N) : IsUnit (sweepMatrix m N) := by
  let ord : LinearOrder (Index m N) :=
    LinearOrder.lift' (channelSpatialOrder m N) (channelSpatialOrder_injective m N)
  have hupper : @Matrix.IsUpperTriangular (Index m N) ℝ _ ord.toLT (sweepMatrix m N) := by
    intro i j h
    change channelSpatialOrder m N j < channelSpatialOrder m N i at h
    have hj : j.1 < i.1 ∨ j.1 = i.1 ∧ i.2 < j.2 := Prod.Lex.toLex_lt_toLex.mp h
    have hne : i ≠ j := by rintro rfl; simp at hj
    have hnspace : ¬(i.1 = j.1 ∧ i.2.val = j.2.val + 1) := by
      intro hs
      rcases hj with hj | hj
      · exact (ne_of_lt hj) hs.1.symm
      · have ht : i.2.val < j.2.val := hj.2
        omega
    simp [sweepMatrix, spatialShift, incidence, Matrix.one_apply_ne hne, hnspace]
  rw [Matrix.isUnit_iff_isUnit_det, isUnit_iff_ne_zero]
  have hdet : (sweepMatrix m N).det = ∏ i : Index m N, sweepMatrix m N i i :=
    @Matrix.det_of_isUpperTriangular (Index m N) ℝ (sweepMatrix m N) _ _ _ ord hupper
  rw [hdet]
  apply Finset.prod_ne_zero_iff.mpr
  intro i _
  have hn : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  simpa [sweepMatrix, spatialShift, incidence, smul_eq_mul] using hn

theorem left_sweep_preconditions (m N : ℕ) (hN : 0 < N) (δ : ℝ) :
    (sweepMatrix m N)⁻¹ * fluxBalance m N δ = preconditioned m N δ := by
  exact Matrix.nonsing_inv_mul_cancel_left _ _ ((Matrix.isUnit_iff_isUnit_det _).mp (unit_sweep m N hN))

/-- Delete the off-diagonal channel coupling while keeping both nodal
profiles and the spatial shift. -/
def uncoupled (m N : ℕ) (δ : ℝ) : Matrix (Index m N) (Index m N) ℝ :=
  diagonal (fun i : Index m N => center i.1) +
    (preconditioned m N δ - reference m N)

theorem charpoly_uncoupled (m N : ℕ) (δ : ℝ) :
    (uncoupled m N δ).charpoly = (preconditioned m N δ).charpoly := by
  let ord : LinearOrder (Index m N) :=
    LinearOrder.lift' (channelSpatialOrder m N) (channelSpatialOrder_injective m N)
  have hupper : @Matrix.IsUpperTriangular (Index m N) ℝ _ ord.toLT (uncoupled m N δ) := by
    intro i j h
    change channelSpatialOrder m N j < channelSpatialOrder m N i at h
    have hj : j.1 < i.1 ∨ j.1 = i.1 ∧ i.2 < j.2 := Prod.Lex.toLex_lt_toLex.mp h
    have hne : i ≠ j := by rintro rfl; simp at hj
    have hnspace : ¬(i.1 = j.1 ∧ i.2.val = j.2.val + 1) := by
      intro hs
      rcases hj with hj | hj
      · exact (ne_of_lt hj) hs.1.symm
      · have ht : i.2.val < j.2.val := hj.2
        omega
    simp [uncoupled, preconditioned, diagonal_mul, diagonal_apply_ne _ hne,
      spatialShift, incidence, hnspace]
  rw [@Matrix.charpoly_of_isUpperTriangular ℝ _ (Index m N) _ _ ord _ hupper, charpoly_preconditioned]
  exact Finset.prod_congr rfl fun i _ => by
    simp [uncoupled, preconditioned, diagonal_mul, spatialShift, incidence, smul_eq_mul]

/-- For the same spectrum, the uncoupled family admits a factor-one-half
residual reduction in one step. -/
theorem gmres_uncoupled_one_step (m N : ℕ) (hm : 0 < m) (hN : 0 < N) (δ : ℝ)
    (hδ : 0 ≤ δ) (hsmall : δ ≤ 1 / 8) (r₀ r : EuclideanSpace ℝ (Index m N))
    (hr : IsGMRESResidual (uncoupled m N δ) 1 r₀ r) : ‖r‖ ≤ (1 / 2 : ℝ) * ‖r₀‖ := by
  let _ : Nonempty (Fin m) := ⟨⟨0, hm⟩⟩
  let _ : Nonempty (Fin N) := ⟨⟨0, hN⟩⟩
  let E := preconditioned m N δ - reference m N
  let d : Index m N → ℝ := fun i => center i.1
  have hE : ‖E‖ ≤ 2 * δ := norm_preconditioned_sub m N δ hδ
  have hdiag : ‖diagonal (fun i => 1 - (2 / 3 : ℝ) * d i)‖ ≤ 1 / 3 := by
    apply norm_diagonal_le _ _ (by norm_num)
    intro i
    rw [Real.norm_eq_abs, abs_le]
    dsimp [d]
    constructor <;> linarith [(center_range i.1).1, (center_range i.1).2]
  have hId : (1 : Matrix (Index m N) (Index m N) ℝ) - (2 / 3 : ℝ) • diagonal d =
      diagonal (fun i => 1 - (2 / 3 : ℝ) * d i) := by
    ext i j
    by_cases h : i = j
    · subst j; simp [smul_eq_mul]
    · simp [Matrix.one_apply_ne h, diagonal_apply_ne _ h]
  have heq : (1 : Matrix (Index m N) (Index m N) ℝ) - (2 / 3 : ℝ) • uncoupled m N δ =
      diagonal (fun i => 1 - (2 / 3 : ℝ) * d i) - (2 / 3 : ℝ) • E := by
    change (1 : Matrix (Index m N) (Index m N) ℝ) - (2 / 3 : ℝ) • (diagonal d + E) = _
    rw [smul_add, ← hId, sub_sub]
  have hnorm : ‖(1 : Matrix (Index m N) (Index m N) ℝ) - (2 / 3 : ℝ) • uncoupled m N δ‖ ≤ 1 / 2 := by
    rw [heq]
    have h := norm_sub_le (diagonal (fun i => 1 - (2 / 3 : ℝ) * d i)) ((2 / 3 : ℝ) • E)
    rw [norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 2 / 3)] at h
    linarith
  let p : Polynomial ℝ := 1 - C (2 / 3) * X
  have hp : p.natDegree ≤ 1 := by
    apply (natDegree_sub_le _ _).trans
    simp only [natDegree_one, zero_le, max_eq_right]
    exact natDegree_mul_le.trans (by simp)
  have hp₀ : p.eval 0 = 1 := by simp [p]
  have hpa : aeval (uncoupled m N δ) p = 1 - (2 / 3 : ℝ) • uncoupled m N δ := by
    rw [show p = 1 - C (2 / 3) * X by rfl, map_sub, map_one, map_mul, aeval_C, aeval_X,
      Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  exact (hr.2 p hp hp₀).trans <| (Matrix.l2_opNorm_mulVec _ _).trans <|
    mul_le_mul_of_nonneg_right (hpa ▸ hnorm) (norm_nonneg _)

private def naturalCenter (m j : ℕ) : ℝ := 1 + ((j : ℝ) + 1) / ((m : ℝ) + 1)

private def dualWeight {m : ℕ} (i : Fin m) : ℝ :=
  ∏ t ∈ Finset.range (m - 1 - i.val), naturalCenter m (m - 1 - t) / 4

private theorem dualWeight_recurrence {m : ℕ} {i j : Fin m} (h : j.val = i.val + 1) :
    dualWeight i = dualWeight j * (center j / 4) := by
  unfold dualWeight
  have hl : m - 1 - i.val = (m - 1 - j.val) + 1 := by have := j.isLt; omega
  have hr : m - 1 - (m - 1 - j.val) = j.val := by have := j.isLt; omega
  rw [hl, Finset.prod_range_succ, hr]
  rfl

private theorem dualWeight_bounds {m : ℕ} (i : Fin m) :
    0 ≤ dualWeight i ∧ dualWeight i ≤ (1 / 2 : ℝ) ^ (m - 1 - i.val) := by
  have h (t : ℕ) : t ∈ Finset.range (m - 1 - i.val) →
      0 ≤ naturalCenter m (m - 1 - t) / 4 ∧ naturalCenter m (m - 1 - t) / 4 ≤ 1 / 2 := by
    intro ht
    have hi := i.isLt
    let j : Fin m := ⟨m - 1 - t, by omega⟩
    change 0 ≤ center j / 4 ∧ center j / 4 ≤ _
    constructor <;> linarith [(center_range j).1, (center_range j).2]
  refine ⟨Finset.prod_nonneg (fun t ht => (h t ht).1), ?_⟩
  have hprod := Finset.prod_le_prod (fun t ht => (h t ht).1) (fun t ht => (h t ht).2)
  simpa [dualWeight] using hprod

private theorem channelCore_vecMul_dual {m : ℕ} (j : Fin m) (hj : 0 < j.val) :
    (dualWeight ᵥ* channelCore m) j = 0 := by
  let i : Fin m := ⟨j.val - 1, by have := j.isLt; omega⟩
  have hji : j.val = i.val + 1 := by dsimp [i]; omega
  have hshift : (dualWeight ᵥ* incidence (fun i j : Fin m => j.val = i.val + 1)) j = dualWeight i := by
    unfold vecMul dotProduct
    rw [Finset.sum_eq_single i]
    · simp [incidence, hji]
    · intro k _ hk
      have hn : ¬j.val = k.val + 1 := by
        intro h
        apply hk
        exact Fin.ext (by omega)
      simp [incidence, hn]
    · simp
  rw [channelCore, Matrix.vecMul_sub, Matrix.vecMul_smul, Pi.sub_apply, Pi.smul_apply, hshift,
    Matrix.vecMul_diagonal, dualWeight_recurrence hji]
  simp only [smul_eq_mul]
  ring

private def lastEmbed {m N : ℕ} (s : Fin N) (v : Fin m → ℝ) : Index m N → ℝ :=
  fun p => if p.2 = s then v p.1 else 0

private theorem inner_lastEmbed {m N : ℕ} (s : Fin N) (u v : Fin m → ℝ) :
    inner ℝ (WithLp.toLp 2 (lastEmbed s u)) (WithLp.toLp 2 (lastEmbed s v)) = u ⬝ᵥ v := by
  rw [EuclideanSpace.inner_eq_star_dotProduct, dotProduct_comm u v]
  simp only [dotProduct, Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro i _
  simp only [Pi.star_apply, star_trivial, lastEmbed]
  simp only [ite_mul, zero_mul]
  simp

private theorem halfGeom_sum_le (m : ℕ) : ∑ j ∈ Finset.range m, (1 / 2 : ℝ) ^ j ≤ 2 := by
  have h : ∑ j ∈ Finset.range m, (1 / 2 : ℝ) ^ j = 2 - 2 * (1 / 2 : ℝ) ^ m := by
    induction m with
    | zero => norm_num
    | succ m ih => rw [Finset.sum_range_succ, ih, pow_succ]; ring
  rw [h]
  have hp : 0 ≤ (1 / 2 : ℝ) ^ m := by positivity
  linarith

private theorem norm_dualWeight_lt_two {m N : ℕ} (s : Fin N) :
    ‖WithLp.toLp 2 (lastEmbed s (@dualWeight m))‖ < (2 : ℝ) := by
  let w : EuclideanSpace ℝ (Index m N) := WithLp.toLp 2 (lastEmbed s (@dualWeight m))
  have hsq : ‖w‖ ^ 2 = ∑ i : Fin m, dualWeight i ^ 2 := by
    rw [EuclideanSpace.real_norm_sq_eq]
    simp only [w, Fintype.sum_prod_type]
    apply Finset.sum_congr rfl
    intro i _
    change (∑ j : Fin N, (if j = s then dualWeight i else 0) ^ 2) = _
    simp [ite_pow]
  have hle : ∑ i : Fin m, dualWeight i ^ 2 ≤ ∑ i : Fin m, (1 / 2 : ℝ) ^ (m - 1 - i.val) := by
    apply Finset.sum_le_sum
    intro i _
    have hi := dualWeight_bounds i
    have hpow : (1 / 2 : ℝ) ^ (m - 1 - i.val) ≤ 1 := by
      exact pow_le_one₀ (by norm_num) (by norm_num)
    have hterm : dualWeight i ^ 2 ≤ dualWeight i := by
      nlinarith [mul_nonneg hi.1 (sub_nonneg.mpr (hi.2.trans hpow))]
    exact hterm.trans hi.2
  have hrev : (∑ i : Fin m, (1 / 2 : ℝ) ^ (m - 1 - i.val)) =
      ∑ i ∈ Finset.range m, (1 / 2 : ℝ) ^ i := by
    calc
      _ = ∑ i : Fin m, (1 / 2 : ℝ) ^ (Fin.rev i).val := by
        apply Finset.sum_congr rfl
        intro i _
        congr 1
        simp [Fin.val_rev]
        omega
      _ = ∑ i : Fin m, (1 / 2 : ℝ) ^ i.val :=
        (Equiv.sum_comp (Fin.revPerm (n := m)) (fun i => (1 / 2 : ℝ) ^ i.val))
      _ = _ := Fin.sum_univ_eq_sum_range _ _
  rw [hrev] at hle
  have hnorm : ‖w‖ ^ 2 ≤ 2 := hsq.trans_le (hle.trans (halfGeom_sum_le m))
  change ‖w‖ < 2
  nlinarith [norm_nonneg w]

private theorem channelCore_apply_zero_of_outside {m : ℕ} (i j : Fin m)
    (hne : i ≠ j) (hsucc : j.val ≠ i.val + 1) : channelCore m i j = 0 := by
  simp [channelCore, incidence, diagonal_apply_ne _ hne, hsucc]

private theorem channelCore_pow_last_support {m : ℕ} (last : Fin m) (n : ℕ)
    (i : Fin m) (h : i.val + n < last.val) :
    ((channelCore m ^ n).mulVec (Pi.single last (1 : ℝ))) i = 0 := by
  induction n generalizing i with
  | zero =>
      simp only [pow_zero, Matrix.one_mulVec]
      rw [Pi.single_apply]
      have hne : i ≠ last := by
        intro heq
        rw [heq] at h
        omega
      simp [hne]
  | succ n ih =>
      rw [pow_succ', ← Matrix.mulVec_mulVec, Matrix.mulVec, dotProduct]
      apply Finset.sum_eq_zero
      intro j hj
      by_cases hij : i = j
      · subst j
        rw [ih i (by omega), mul_zero]
      · by_cases hsucc : j.val = i.val + 1
        · rw [ih j (by omega), mul_zero]
        · rw [channelCore_apply_zero_of_outside i j hij hsucc, zero_mul]

private theorem channelCore_pow_dot_dual {m : ℕ} (last : Fin m) (n : ℕ)
    (h : n < last.val) (w : Fin m → ℝ)
    (hw : ∀ j : Fin m, 0 < j.val → (w ᵥ* channelCore m) j = 0) :
    w ⬝ᵥ ((channelCore m ^ (n+1)).mulVec (Pi.single last (1 : ℝ))) = 0 := by
  rw [pow_succ', ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, dotProduct]
  apply Finset.sum_eq_zero
  intro j hj
  by_cases hj0 : j.val = 0
  · rw [channelCore_pow_last_support last n j (by omega), mul_zero]
  · rw [hw j (by omega), zero_mul]

private theorem preconditioned_mulVec_lastEmbed {m N : ℕ} (last : Fin N)
    (hlast : last.val = N - 1) (δ : ℝ) (v : Fin m → ℝ) :
    (preconditioned m N δ) *ᵥ lastEmbed last v =
      lastEmbed last ((channelCore m) *ᵥ v) := by
  classical
  have hN : 0 < N := Nat.zero_lt_of_lt last.isLt
  have hn : (0 : ℝ) < N := by exact_mod_cast hN
  have hgrid : grid last = 1 := by
    change ((last.val : ℝ) + 1) / N = 1
    apply (div_eq_iff (ne_of_gt hn)).mpr
    have h : (last.val : ℝ) + 1 = N := by exact_mod_cast (show last.val + 1 = N by omega)
    linarith
  have hprofile : profile last = 0 := by norm_num [profile, hgrid]
  have hS : spatialShift m N *ᵥ lastEmbed last v = 0 := by
    funext i
    change ∑ j : Index m N, spatialShift m N i j * lastEmbed last v j = 0
    apply Finset.sum_eq_zero
    intro j _
    by_cases hj : j.2 = last
    · have hp : i.2.val ≠ last.val + 1 := by rw [hlast]; have := i.2.isLt; omega
      simp [spatialShift, incidence, lastEmbed, hp, hj]
    · simp [lastEmbed, hj]
  have hD : (diagonal (fun i : Index m N => profile i.2)) *ᵥ lastEmbed last v = 0 := by
    funext i
    rw [Matrix.mulVec_diagonal]
    by_cases hi : i.2 = last <;> simp [lastEmbed, hi, hprofile]
  have hCore : reference m N *ᵥ lastEmbed last v =
      lastEmbed last ((channelCore m) *ᵥ v) := by
    rw [← channelLift_core]
    funext i
    have hInner (j : Fin m) :
        (∑ s : Fin N, channelCore m i.1 j * (1 : Matrix (Fin N) (Fin N) ℝ) i.2 s *
            lastEmbed last v (j, s)) =
        if i.2 = last then channelCore m i.1 j * v j else 0 := by
      rw [Finset.sum_eq_single i.2]
      · by_cases hi : i.2 = last <;> simp [lastEmbed, hi]
      · intro s _ hs
        simp [Matrix.one_apply_ne hs.symm]
      · simp
    change (∑ j : Index m N,
        ((channelCore m ⊗ₖ (1 : Matrix (Fin N) (Fin N) ℝ)) :
          Matrix (Index m N) (Index m N) ℝ) i j * lastEmbed last v j) = _
    rw [Fintype.sum_prod_type]
    change (∑ j : Fin m, ∑ s : Fin N,
      channelCore m i.1 j * (1 : Matrix (Fin N) (Fin N) ℝ) i.2 s *
        lastEmbed last v (j, s)) = _
    simp_rw [hInner]
    by_cases hi : i.2 = last <;> simp [lastEmbed, hi, Matrix.mulVec, dotProduct]
  rw [preconditioned, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.add_mulVec,
    ← Matrix.mulVec_mulVec, hS, hD, Matrix.mulVec_zero, hCore]
  simp

/-- An initial unit residual suffering more than a factor one-half at
every step before `m`. The spatial slice is the final grid point. -/
theorem sharp_half_threshold (m N : ℕ) (hm : 0 < m) (hN : 0 < N) (δ : ℝ) :
    ∃ r₀ : EuclideanSpace ℝ (Index m N), ‖r₀‖ = 1 ∧
      ∀ k < m, ∀ r, IsGMRESResidual (preconditioned m N δ) k r₀ r →
        (1 / 2 : ℝ) < ‖r‖ := by
  let s : Fin N := ⟨N - 1, by omega⟩
  let j₀ : Fin m := ⟨m - 1, by omega⟩
  let v : Fin m → ℝ := Pi.single j₀ 1
  let r₀ : EuclideanSpace ℝ (Index m N) := WithLp.toLp 2 (lastEmbed s v)
  let w : EuclideanSpace ℝ (Index m N) := WithLp.toLp 2 (lastEmbed s (@dualWeight m))
  have hrunit : r₀ = EuclideanSpace.single (j₀, s) 1 := by
    ext ⟨i, j⟩
    change (if j = s then (Pi.single j₀ (1 : ℝ) : Fin m → ℝ) i else 0) = _
    by_cases h₁ : j = s <;> by_cases h₂ : i = j₀ <;>
      simp [EuclideanSpace.single_apply, Pi.single_apply, h₁, h₂]
  refine ⟨r₀, ?_, ?_⟩
  · rw [hrunit]
    simp
  intro k hk r hr
  have hpow (j : ℕ) : (preconditioned m N δ ^ j).mulVec (lastEmbed s v) =
      lastEmbed s ((channelCore m ^ j).mulVec v) := by
    induction j with
    | zero => simp
    | succ j ih =>
        rw [pow_succ', pow_succ', ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, ih]
        exact preconditioned_mulVec_lastEmbed s rfl δ _
  have horth (j : ℕ) (hj : 0 < j) (hjk : j ≤ k) :
      inner ℝ w (WithLp.toLp 2 ((preconditioned m N δ ^ j).mulVec r₀.ofLp)) = 0 := by
    have hlast : j₀.val = m - 1 := rfl
    have h := channelCore_pow_dot_dual j₀ (j - 1) (by omega) dualWeight
      (fun i hi => channelCore_vecMul_dual i hi)
    have hsucc : j - 1 + 1 = j := by omega
    rw [hsucc] at h
    change inner ℝ (WithLp.toLp 2 (lastEmbed s (@dualWeight m)))
      (WithLp.toLp 2 ((preconditioned m N δ ^ j).mulVec (lastEmbed s v))) = 0
    rw [hpow, inner_lastEmbed]
    exact h
  have h₁ : inner ℝ w r₀ = 1 := by
    change inner ℝ (WithLp.toLp 2 (lastEmbed s (@dualWeight m))) (WithLp.toLp 2 (lastEmbed s v)) = 1
    rw [inner_lastEmbed, show v = Pi.single j₀ (1 : ℝ) by rfl, dotProduct_single_one]
    simp [dualWeight, j₀]
  have hnorm : ‖w‖ < 2 := norm_dualWeight_lt_two s
  have hl := residual_dual_lower _ _ r₀ r w hr horth
  rw [h₁] at hl
  by_contra! hb
  have hmul := mul_le_mul_of_nonneg_left hb (norm_nonneg w)
  linarith

theorem uniform_grid_contraction (m : ℕ) (hm : 0 < m) (θ : ℝ) (hθ : 0 < θ) :
    ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1 / (4 * ((m : ℝ) + 1)) ∧
      ∀ N : ℕ, 0 < N → ∀ r₀ r : EuclideanSpace ℝ (Index m N),
        IsGMRESResidual (preconditioned m N δ) m r₀ r → ‖r‖ ≤ θ * ‖r₀‖ := by
  have hm' : 0 < (m : ℝ) := by exact_mod_cast hm
  let δ := min (1 / (4 * ((m : ℝ) + 1))) (θ / (2 * (m : ℝ) * 8 ^ m))
  have hδ : 0 < δ := lt_min (by positivity) (by positivity)
  have h₁ : δ ≤ 1 / (4 * ((m : ℝ) + 1)) := min_le_left _ _
  refine ⟨δ, hδ, h₁, ?_⟩
  intro N hN r₀ r hres
  let _ : Nonempty (Fin m) := ⟨⟨0, hm⟩⟩
  let _ : Nonempty (Fin N) := ⟨⟨0, hN⟩⟩
  let centers := List.ofFn (@center m)
  have hlen : centers.length = m := List.length_ofFn
  have hl : ∀ t ∈ centers, 1 ≤ t := by
    intro t ht
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp ht
    exact (center_range i).1.le
  have hd : ‖preconditioned m N δ - reference m N‖ ≤ 2 * δ := norm_preconditioned_sub m N δ hδ.le
  have href := norm_reference m N
  have δsmall : δ ≤ 1 / 4 := h₁.trans <| by
    have h4 : (0 : ℝ) < 4 * ((m : ℝ) + 1) := by positivity
    apply (div_le_iff₀ h4).2
    linarith
  have hB : ‖preconditioned m N δ‖ ≤ 7 := by
    have h := norm_add_le (preconditioned m N δ - reference m N) (reference m N)
    rw [sub_add_cancel] at h
    linarith
  have hgood := gmres_cluster_perturbation _ _ centers (2 * δ) (by positivity) hl hB
    (href.trans (by norm_num)) hd (reference_annihilated m N) r₀ r (by simpa [hlen] using hres)
  rw [hlen] at hgood
  have hden : 0 < 2 * (m : ℝ) * 8 ^ m := by positivity
  have h₂ : δ ≤ θ / (2 * (m : ℝ) * 8 ^ m) := min_le_right _ _
  have hbound : (m : ℝ) * (2 * δ) * 8 ^ m ≤ θ := by
    calc
      _ = δ * (2 * (m : ℝ) * 8 ^ m) := by ring
      _ ≤ θ := (le_div_iff₀ hden).1 h₂
  exact hgood.trans (mul_le_mul_of_nonneg_right hbound (norm_nonneg _))

/-- The clustered nonsymmetric finite-grid model has the same positive
perturbation parameter on every grid and admits a GMRES residual for every
starting residual. The spectral product and interval bounds give the positions
and multiplicities of all clusters. -/
theorem simons_2_13_uniform_residual (m : ℕ) (hm : 0 < m) (θ : ℝ) (hθ : 0 < θ) :
    ∃ δ : ℝ, 0 < δ ∧
      (∀ i j : Fin m, i < j → center i + δ / 4 < center j) ∧
      ∀ N : ℕ, 3 ≤ N →
        (preconditioned m N δ)ᵀ ≠ preconditioned m N δ ∧
        IsUnit (sweepMatrix m N) ∧
        (sweepMatrix m N)⁻¹ * fluxBalance m N δ = preconditioned m N δ ∧
        (preconditioned m N δ).charpoly =
          (∏ i : Index m N, (X - C (center i.1 + δ * profile i.2))) ∧
        (∀ i : Index m N,
          center i.1 ≤ center i.1 + δ * profile i.2 ∧
          center i.1 + δ * profile i.2 ≤ center i.1 + δ / 4) ∧
        (∀ i : Fin m, ∃ j k : Fin N, center i + δ * profile j < center i + δ * profile k) ∧
        (∀ r₀ : EuclideanSpace ℝ (Index m N), ∃ r,
          IsGMRESResidual (preconditioned m N δ) m r₀ r ∧ ‖r‖ ≤ θ * ‖r₀‖) := by
  obtain ⟨δ, hpos, hsmall, hr⟩ := uniform_grid_contraction m hm θ hθ
  refine ⟨δ, hpos, fun _ _ h => spectral_intervals_disjoint h δ hsmall, ?_⟩
  intro N hN
  have hN' : 0 < N := by omega
  refine ⟨preconditioned_nonsymmetric m N hm (by omega) δ hpos,
    unit_sweep m N hN', left_sweep_preconditions m N hN' δ,
    charpoly_preconditioned m N δ, fun i => grid_eigenvalue_in_interval i δ hpos.le,
    fun i => cluster_positive_width hN i δ hpos, ?_⟩
  intro r₀
  obtain ⟨r, h⟩ := exists_gmres_residual (preconditioned m N δ) m r₀
  exact ⟨r, h, hr N hN' r₀ r h⟩

/-- In the constructed nonsymmetric model, the worst-case iteration count
to halve the preconditioned residual equals the number of clusters. -/
theorem simons_2_13_sharp_half (m : ℕ) (hm : 0 < m) :
    ∃ δ : ℝ, 0 < δ ∧
      (∀ i j : Fin m, i < j → center i + δ / 4 < center j) ∧
      ∀ N : ℕ, 3 ≤ N →
        (preconditioned m N δ)ᵀ ≠ preconditioned m N δ ∧
        (sweepMatrix m N)⁻¹ * fluxBalance m N δ = preconditioned m N δ ∧
        (preconditioned m N δ).charpoly =
          (∏ i : Index m N, (X - C (center i.1 + δ * profile i.2))) ∧
        (∀ i : Index m N,
          center i.1 ≤ center i.1 + δ * profile i.2 ∧
          center i.1 + δ * profile i.2 ≤ center i.1 + δ / 4) ∧
        (∀ i : Fin m, ∃ j k : Fin N, center i + δ * profile j < center i + δ * profile k) ∧
        (∀ r₀ : EuclideanSpace ℝ (Index m N), ∃ r,
          IsGMRESResidual (preconditioned m N δ) m r₀ r ∧ ‖r‖ ≤ (1 / 2 : ℝ) * ‖r₀‖) ∧
        (∃ r₀ : EuclideanSpace ℝ (Index m N), ‖r₀‖ = 1 ∧
          ∀ k < m, ∀ r, IsGMRESResidual (preconditioned m N δ) k r₀ r →
            (1 / 2 : ℝ) < ‖r‖) := by
  obtain ⟨δ, hpos, hs, hall⟩ := simons_2_13_uniform_residual m hm (1 / 2) (by norm_num)
  refine ⟨δ, hpos, hs, ?_⟩
  intro N hN
  obtain ⟨hnonsym, _, hpre, hspec, hbounds, hwidth, hupper⟩ := hall N hN
  exact ⟨hnonsym, hpre, hspec, hbounds, hwidth, hupper, sharp_half_threshold m N hm (by omega) δ⟩

end Model

end SimonsGMRES
