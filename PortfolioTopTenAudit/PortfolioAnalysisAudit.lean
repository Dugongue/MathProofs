import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

open MeasureTheory Set
open scoped BigOperators

namespace PortfolioAnalysisAudit

/-- Exact periodic integration of the angular derivative of
    the regularized weighted imaginary component. -/
theorem angular_balance
    (p a left right : ℝ) (T v u D : ℝ → ℝ)
    (hT : ∀ x, HasDerivAt T (-2 * a * v x) x)
    (hu : ∀ x, HasDerivAt u (D x) x)
    (hpos : ∀ x, 0 < T x)
    (hTv : T right = T left) (huv : u right = u left)
    (hv : Continuous v) (hD : Continuous D) :
    (∫ x in left..right, T x ^ ((p - 2) / 2) * D x -
      (p - 2) * a * T x ^ ((p - 4) / 2) * (v x * u x)) = 0 := by
  let F := fun x => T x ^ ((p - 2) / 2) * u x
  let g := fun x => T x ^ ((p - 2) / 2) * D x -
    (p - 2) * a * T x ^ ((p - 4) / 2) * (v x * u x)
  have htcont : Continuous T := continuous_iff_continuousAt.mpr (fun x => (hT x).continuousAt)
  have hucont : Continuous u := continuous_iff_continuousAt.mpr (fun x => (hu x).continuousAt)
  have hpcont (q : ℝ) : Continuous (fun x => T x ^ q) :=
    htcont.rpow_const (fun x => Or.inl (hpos x).ne')
  have hgcont : Continuous g := (hpcont _ |>.mul hD).sub
    ((continuous_const.mul (hpcont _)).mul (hv.mul hucont))
  have hderiv (x : ℝ) : HasDerivAt F (g x) x := by
    have hpow := (hT x).rpow_const (p := (p - 2) / 2) (Or.inl (hpos x).ne')
    have hrate : (-2 * a * v x * ((p - 2) / 2) *
        T x ^ ((p - 2) / 2 - 1)) * u x + T x ^ ((p - 2) / 2) * D x = g x := by
      simp only [g]
      rw [show (p - 2) / 2 - 1 = (p - 4) / 2 by ring]
      ring
    rw [← hrate]
    exact hpow.mul (hu x)
  change (∫ x in left..right, g x) = 0
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun x _ => hderiv x) (hgcont.intervalIntegrable _ _)]
  simp [F, hTv, huv]

/-- The off-diagonal identity from angular integration, before torus averaging. -/
theorem angular_balance_off_diagonal
    (p a left right : ℝ) (T v u C : ℝ → ℝ)
    (ha : a ≠ 0)
    (hT : ∀ x, HasDerivAt T (-2 * a * v x) x)
    (hu : ∀ x, HasDerivAt u (-a * C x) x)
    (hpos : ∀ x, 0 < T x)
    (hTv : T right = T left) (huv : u right = u left)
    (hv : Continuous v) (hC : Continuous C) :
    (∫ x in left..right, T x ^ ((p - 4) / 2) *
      (T x * C x + (p - 2) * (v x * u x))) = 0 := by
  have h := angular_balance p a left right T v u (fun x => -a * C x)
    hT hu hpos hTv huv hv (continuous_const.mul hC)
  have hterm : EqOn
      (fun x => T x ^ ((p - 2) / 2) * (-a * C x) -
        (p - 2) * a * T x ^ ((p - 4) / 2) * (v x * u x))
      (fun x => -a * (T x ^ ((p - 4) / 2) *
        (T x * C x + (p - 2) * (v x * u x)))) (uIcc left right) := by
    intro x _
    dsimp only
    have hpow : T x ^ ((p - 2) / 2) = T x ^ ((p - 4) / 2) * T x := by
      calc
        _ = T x ^ ((p - 4) / 2 + 1) := by
          congr 1
          ring
        _ = _ := by rw [Real.rpow_add (hpos x), Real.rpow_one]
    rw [hpow]
    ring
  rw [intervalIntegral.integral_congr hterm, intervalIntegral.integral_const_mul] at h
  exact (mul_eq_zero.mp h).resolve_left (neg_ne_zero.mpr ha)

/-- Combining the off-diagonal angular identity with the differentiated Hessian entry. -/
theorem off_diagonal_entry
    (p U V E K : ℝ) (hp : p ≠ 0)
    (hAngular : U + (p - 1) * V + E = 0)
    (hHessian : p * K = (p - 1) * U + V + E) :
    K = (2 - p) * (V + E / p) := by
  field_simp
  linear_combination hHessian + (p - 1) * hAngular

/-- Combining the diagonal angular identity with the differentiated Hessian entry. -/
theorem diagonal_entry
    (p T U V E K M : ℝ) (hp : p ≠ 0)
    (hSplit : T = U + V + E)
    (hAngular : M = T + (p - 2) * V)
    (hHessian : p * K = T + (p - 2) * U + (1 - p) * M) :
    K = (2 - p) * (V + E / p) := by
  field_simp
  linear_combination hHessian + (1 - p) * hAngular + (2 - p) * hSplit

/-- Polynomial bound entering the reciprocal test that dominates the negative
    edge of a Rademacher triangle. -/
theorem reciprocal_triangle_bound (b c d : ℝ)
    (hd : 0 < d) (hb : d ≤ b) (hc : d ≤ c) :
    2 * b * (2 * c - d) * (b + c) >
      (c - d) * (2 * (b + c) - d) * (2 * b - d) + c * (2 * c - d) * d := by
  have bnonneg := hd.le.trans hb
  have cnonneg := hd.le.trans hc
  have hsum : 0 < 2 * b ^ 2 + 4 * b * (c - d) + 2 * c * (b - d) + d ^ 2 := by
    exact add_pos_of_nonneg_of_pos
      (add_nonneg
        (add_nonneg (mul_nonneg (by norm_num) (sq_nonneg _))
          (mul_nonneg (mul_nonneg (by norm_num) bnonneg) (sub_nonneg.mpr hc)))
        (mul_nonneg (mul_nonneg (by norm_num) cnonneg) (sub_nonneg.mpr hb)))
      (pow_pos hd 2)
  have hprod := mul_pos hd hsum
  nlinarith only [hprod]

/-- Effective conductance of the two positive edges. -/
theorem two_edges_dominate (P Q R s t : ℝ) (hP : 0 < P) (hQ : 0 < Q)
    (hR : R ≤ P * Q / (P + Q)) :
    R * (s - t) ^ 2 ≤ P * s ^ 2 + Q * t ^ 2 := by
  have hPQ : 0 < P + Q := add_pos hP hQ
  calc
    R * (s - t) ^ 2 ≤ (P * Q / (P + Q)) * (s - t) ^ 2 :=
      mul_le_mul_of_nonneg_right hR (sq_nonneg _)
    _ ≤ P * s ^ 2 + Q * t ^ 2 := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hPQ]
      nlinarith only [sq_nonneg (P*s+Q*t)]

/-- Both framed wire copies preserve arbitrary finite off-diagonal bilinear
    rows, in either direction. -/
theorem bilinear_row_compilation
    {ι κ : Type*} [Fintype ι] (C : κ → ι → ι → ℤ) (B : κ → ℤ) :
    (∃ x : ι → ℤ, ∀ r, ∑ i, ∑ j, C r i j * (x i * x j) = B r) ↔
    (∃ (u₀ v₀ : ℤ) (u v : ι → ℤ), u₀ * v₀ = 1 ∧
      (∀ i, u i * v₀ = u₀ * v i) ∧
      (∀ r, ∑ i, ∑ j, C r i j * (u i * v j) = B r)) := by
  constructor
  · rintro ⟨x, hx⟩
    exact ⟨1, 1, x, x, by norm_num, fun i => by simp, hx⟩
  · rintro ⟨u₀, v₀, u, v, hframe, hsame, hrows⟩
    refine ⟨fun i => u i * v₀, fun r => ?_⟩
    rw [← hrows r]
    refine Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => ?_))
    congr 1
    change (u i * v₀) * (u j * v₀) = u i * v j
    rw [hsame j]
    calc
      u i * v₀ * (u₀ * v j) = (u i * v j) * (u₀ * v₀) := by ring
      _ = u i * v j := by rw [hframe, mul_one]

/-- If a complexity decreases under pushforward, a degree-multiple image
    transfers a linear lower bound to the source. -/
theorem linear_complexity_from_degree_image
    {A B : Type*} [AddCommMonoid A] [AddCommMonoid B]
    (f : A →+ B) (x : A) (y : B) (e : ℕ)
    (costA : A → ℝ) (costB : B → ℝ) (s : ℝ)
    (hdegree : f x = e • y)
    (hcost : ∀ z, costB (f z) ≤ costA z)
    (hlower : ∀ n : ℕ, s * (n : ℝ) ≤ costB (n • y))
    (n : ℕ) : (s * (e : ℝ)) * (n : ℝ) ≤ costA (n • x) := by
  calc
    (s * (e : ℝ)) * (n : ℝ) = s * (((n * e : ℕ)) : ℝ) := by
      push_cast
      ring
    _ ≤ costB ((n * e) • y) := hlower _
    _ = costB (f (n • x)) := by
      rw [map_nsmul, hdegree]
      congr 1
      simpa [mul_comm] using (mul_nsmul y e n)
    _ ≤ costA (n • x) := hcost _


/-- The stable correction cannot leave an integral torsion discrepancy. -/
theorem exact_stable_correction
    {G Q : Type*} [AddCommGroup G] [AddCommGroup Q]
    (rationalize : G →+ Q) (N : ℕ) (hN : N ≠ 0)
    (hker : ∀ x, rationalize x = 0 → ∃ k : ℕ, k ≠ 0 ∧ k • x = 0)
    (hkill : ∀ x : G, (∃ k : ℕ, k ≠ 0 ∧ k • x = 0) → N • x = 0)
    (s z η : G) (hstable : s + N • z = η)
    (hrational : rationalize s = rationalize η) :
    s = η := by
  have hzero : rationalize (N • z) = 0 := by
    have hsum := congrArg rationalize hstable
    rw [map_add, ← hrational] at hsum
    exact add_left_cancel (hsum.trans (add_zero _).symm)
  obtain ⟨k, hk, hmul⟩ := hker (N • z) hzero
  have htor : ∃ m : ℕ, m ≠ 0 ∧ m • z = 0 :=
    ⟨N * k, Nat.mul_ne_zero hN hk, by simpa [mul_nsmul, mul_comm] using hmul⟩
  simpa [hkill z htor] using hstable

end PortfolioAnalysisAudit

