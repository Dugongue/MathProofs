import Mathproof.ProbeSynthesisSize

/-!
# The inverse-square law for finite mirror catalysts

For the unit path versus (4,1) and (1,4), the optimum relative error
with N catalyst blocks has order 1/N². The upper bound uses N paths
with dimensions proportional to opposite powers of two. The common
multiplier of block i is i²(N+1-i)² for 1 ≤ i ≤ N.

The two mirror blocks shift the index in opposite directions. The
quartic multipliers vanish at the two missing boundary terms and
obey a pointwise lower bound on their second differences.
-/

namespace CatalystRate

open Real Finset PathTilt JointCapacity PathUniform

def W (N i : ℕ) := (i * (N+1-i))^2

def left (N : ℕ) (i : Fin N) := W N (i.val+1) * 2^(i.val+1)

def right (N : ℕ) (i : Fin N) := W N (i.val+1) * 2^(N-i.val)

private noncomputable def cost (N : ℕ) : ℝ := ((N:ℝ)^2+18) / (4*N^2)

private lemma curve (N k : ℕ) (hN : 3 ≤ N) (hk : k < N) :
    (W N (k+1) : ℝ) ≤ cost N * 2 * ((W N k : ℝ) + W N (k+2)) := by
  have hp : (3:ℝ) ≤ N := by exact_mod_cast hN
  have pos : 0 < (N:ℝ) := by linarith
  have nn : 0 ≤ (N:ℝ)^2 + 4*N - 14 := by nlinarith
  have hi : 0 ≤ (6*((k:ℝ)+1)*(N-k) - (N^2+18))^2 := sq_nonneg _
  have aux := mul_nonneg (show 0 ≤ (N:ℝ)^2 + 18 by positivity) nn
  unfold W cost
  rw [Nat.cast_pow, Nat.cast_mul, Nat.cast_sub (by omega : k+1 ≤ N+1),
    Nat.cast_pow, Nat.cast_mul, Nat.cast_sub (by omega : k ≤ N+1),
    Nat.cast_pow, Nat.cast_mul, Nat.cast_sub (by omega : k+2 ≤ N+1)]
  push_cast
  rw [div_mul_eq_mul_div, div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
  linarith only [hi,aux]

private lemma slide (w f : ℕ → ℝ) (N : ℕ) (h₀ : w 0 = 0) (hN : w (N+1) = 0)
    (hw : ∀ k, 0 ≤ w k) (hf : ∀ k, 0 ≤ f k) :
    (∑ k ∈ range N, (w k + w (k+2)) * f (k+1)) ≤
      ∑ k ∈ range N, w (k+1) * (f k + f (k+2)) := by
  have h₁ := sum_range_succ' (fun k => w k * f (k+1)) N
  rw [sum_range_succ, h₀, zero_mul, add_zero] at h₁
  have h₂ := sum_range_succ' (fun k => w (k+1) * f k) N
  rw [sum_range_succ, hN, zero_mul, add_zero] at h₂
  simp only [add_mul, mul_add, sum_add_distrib]
  linarith only [h₁,h₂,mul_nonneg (hw N) (hf (N+1)), mul_nonneg (hw 1) (hf 0)]

private noncomputable def probe (N : ℕ) (p q : ℝ) (k : ℕ) :=
  min (p * 2^k) (q * 2^(N+1-k))

private lemma one {K : Type} [Fintype K] (a b : K → ℕ) (p q : ℝ) :
    test a b 1 p q = ∑ i, min (p * a i) (q * b i) := by
  unfold test dims
  rw [← Equiv.sum_comp (Fin.consEquiv (fun (_ : Fin (0+1)) => K)), Fintype.sum_prod_type]
  simp [Fin.consEquiv]

private lemma plain (N : ℕ) (p q : ℝ) :
    test (left N) (right N) 1 p q =
      ∑ k ∈ range N, (W N (k+1):ℝ) * probe N p q (k+1) := by
  rw [one, ← Fin.sum_univ_eq_sum_range]
  refine sum_congr rfl fun i _ => ?_
  simp only [left, right, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, probe,
    Nat.add_sub_add_right]
  rw [mul_min_of_nonneg _ _ (Nat.cast_nonneg _), mul_left_comm p, mul_left_comm q]

private lemma mirror (N : ℕ) (p q : ℝ) :
    test (wires ![4,1] (left N)) (wires ![1,4] (right N)) 1 p q =
      2 * ∑ k ∈ range N, (W N (k+1):ℝ) * (probe N p q k + probe N p q (k+2)) := by
  rw [one, Fintype.sum_prod_type, ← Fin.sum_univ_eq_sum_range, mul_sum, sum_comm]
  refine sum_congr rfl fun i _ => ?_
  simp only [Fin.sum_univ_succ, univ_eq_empty, sum_empty, add_zero,
    Matrix.cons_val_zero, Matrix.cons_val_succ, wires, left, right, Nat.cast_mul, Nat.cast_one,
    Nat.cast_ofNat, Nat.cast_pow, one_mul, probe]
  have h₀ : N+1-i.val = (N-i.val)+1 := by omega
  have h₁ : N-i.val = (N+1-(i.val+2))+1 := by omega
  rw [h₀, pow_succ _ (N-i.val), h₁, pow_succ _ (N+1-(i.val+2)),
    pow_succ _ (i.val+1), pow_succ _ i.val, add_comm _ (min _ _)]
  conv_rhs =>
    rw [← mul_assoc, mul_add, mul_min_of_nonneg _ _ (by positivity),
      mul_min_of_nonneg _ _ (by positivity)]
  congr 2 <;> ring

/-- The two bounds have the same exponent, without a restriction
on the dimensions allowed in the lower bound. -/
theorem quadratic_rate (N : ℕ) (hN : 3 ≤ N) :
    (∃ (x y : Fin N → ℕ) (r : ℝ),
      (∀ i, 0 < x i) ∧ (∀ i, 0 < y i) ∧
      (∀ p q : ℝ, 0 < p → 0 < q →
        test x y 1 p q ≤ r * test (wires ![4,1] x) (wires ![1,4] y) 1 p q) ∧
      (4*r-1) * (N:ℝ)^2 ≤ 18) ∧
    (∀ (x y : Fin N → ℕ) (r : ℝ),
      (∀ i, 0 < x i) → (∀ i, 0 < y i) →
      (∀ p q : ℝ, 0 < p → 0 < q →
        test x y 1 p q ≤ r * test (wires ![4,1] x) (wires ![1,4] y) 1 p q) →
      1 / 288 ≤ (4*r-1) * (N:ℝ)^2) := by
  have hp : 0 < N := by omega
  let inst : NeZero N := ⟨hp.ne'⟩
  constructor
  · have wpos (i : Fin N) : 0 < W N (i.val+1) := by
      unfold W
      have h : 0 < N+1-(i.val+1) := by omega
      positivity
    refine ⟨left N, right N, cost N, fun i => Nat.mul_pos (wpos i) (by positivity),
      fun i => Nat.mul_pos (wpos i) (by positivity), ?_, ?_⟩
    · intro p q ppos qpos
      let f := probe N p q
      let w (k : ℕ) := (W N k : ℝ)
      have hf (k : ℕ) : 0 ≤ f k := le_min (by positivity) (by positivity)
      have c : 0 < cost N := by unfold cost; positivity
      rw [plain, mirror, ← mul_assoc]
      apply le_trans _ (mul_le_mul_of_nonneg_left
        (slide w f N (by simp [w,W]) (by simp [w,W]) (fun _ => Nat.cast_nonneg _) hf)
        (mul_nonneg c.le (by norm_num)))
      rw [mul_sum]
      refine sum_le_sum fun k hk => ?_
      rw [← mul_assoc]
      exact mul_le_mul_of_nonneg_right (curve N k hN (mem_range.mp hk)) (hf _)
    · unfold cost
      field_simp
      linarith
  · intro x y r hx hy H
    have h := CatalystSize.size_bound x y hx hy r H
    rw [Fintype.card_fin] at h
    linarith

end CatalystRate
