import Mathproof.ProbeSynthesisAttainment

/-!
# A dimension-independent lower bound on the number of catalyst blocks

For a unit path compared with the mirror pair (4,1) and (1,4), the
infimum is 1/4. Approaching it forces the number of catalyst blocks
to grow even if their wire dimensions are unrestricted.

On a geometric sequence of probes each block contributes a tent
whose two tails decay geometrically. The mirror comparison bounds
the second differences of the sum of these tents. This forces a
long interval of large values when the cost is near 1/4.
-/

namespace CatalystSize

open Real Finset PathTilt JointCapacity PathUniform

private noncomputable def budget (M A B : ℝ) :=
  if B ≤ A then 2*B else 6*M - A

private lemma tent (M A B : ℝ) (hm : 0 ≤ M) (ha : 0 ≤ A) (hb : 0 ≤ B)
    (h : A * B ≤ M^2) (n : ℕ) :
    (∑ k ∈ range n, min (A * 2^k) (B / 2^k)) ≤ budget M A B := by
  induction n generalizing A B with
  | zero =>
    rw [sum_range_zero, budget]
    split
    · positivity
    · nlinarith
  | succ n ih =>
    rw [sum_range_succ']
    have le := ih (2*A) (B/2) (by positivity) (by positivity) (by nlinarith)
    have eq (k : ℕ) : min (A * 2^(k+1)) (B / 2^(k+1)) =
        min (2*A * 2^k) (B/2 / 2^k) := by
      rw [pow_succ]
      congr 1 <;> ring
    simp_rw [eq, pow_zero, mul_one, div_one]
    apply (add_le_add_left le _).trans
    unfold budget
    by_cases l : B ≤ A
    · rw [if_pos l, if_pos (show B/2 ≤ 2*A by linarith), min_eq_right l]
      linarith
    rw [if_neg l, min_eq_left (le_of_not_ge l)]
    split
    · have le : A ≤ M := by nlinarith
      linarith
    · linarith

private lemma crop (M A B : ℝ) (hm : 0 ≤ M) (ha : 0 ≤ A) (hb : 0 ≤ B)
    (h : A*B ≤ M^2) (n : ℕ) :
    (∑ k ∈ range n, min (A * 2^k) (B / 2^k)) ≤ 6*M := by
  apply (tent M A B hm ha hb h n).trans
  unfold budget
  split
  · have : B ≤ M := by nlinarith
    linarith
  · linarith

private lemma diff {A B r : ℝ} (ha : 0 ≤ A) (hb : 0 ≤ B)
    (h : A ≤ 4*r*B) : A - max (4*r-1) 0 * A ≤ B := by
  rcases le_total A B with k | k
  · exact (sub_le_self _ (mul_nonneg (le_max_right _ _) ha)).trans k
  · have h' := mul_le_mul_of_nonneg_right (le_max_left (4*r-1) 0) hb
    linarith [mul_le_mul_of_nonneg_left k (le_max_right (4*r-1) 0)]

private lemma plateau (T : ℕ → ℝ) (M r : ℝ) (N : ℕ) (hm : 0 < M)
    (hN : 0 < N) (hn : ∀ k, 0 ≤ T k) (base : 2*M ≤ T 0)
    (total : ∀ n, ∑ k ∈ range n, T k ≤ 12 * (N:ℝ) * M)
    (first : T 0 ≤ 4*r*T 1)
    (step : ∀ k, 2*T (k+1) ≤ 4*r*(T (k+2) + T k)) :
    1 ≤ 288 * (N:ℝ)^2 * (4*r-1) := by
  let E := max (4*r-1) 0
  have ep : 0 ≤ E := le_max_right _ _
  have sl (n : ℕ) : T n - 2*E*(∑ k ∈ range (n+1), T k) ≤ T (n+1) := by
    induction n with
    | zero =>
      rw [sum_range_succ, sum_range_zero, zero_add]
      have a : T 0 - E*T 0 ≤ T 1 := diff (hn 0) (hn 1) first
      linarith [mul_nonneg ep (hn 0)]
    | succ n ih =>
      have a : 2*T (n+1) - E*(2*T (n+1)) ≤ T (n+2) + T n :=
        diff (by linarith [hn (n+1)]) (add_nonneg (hn _) (hn _)) (step n)
      rw [sum_range_succ]
      linarith
  have lb (n : ℕ) : 2*M - 24*E*N*M*n ≤ T n := by
    induction n with
    | zero => simpa using base
    | succ n ih =>
      rw [Nat.cast_succ]
      linarith only [ih, sl n, mul_le_mul_of_nonneg_left (total (n+1)) ep]
  by_contra! H
  have small : 288 * (N:ℝ)^2 * E < 1 := by
    unfold E
    rcases max_choice (4*r-1) 0 with e|e <;> rw [e]
    · exact H
    · simp
  have tall (k : ℕ) (hk : k ∈ range (12*N)) : M < T k := by
    have hk' : (k:ℝ) ≤ 12*N := by exact_mod_cast (mem_range.mp hk).le
    have le := mul_le_mul_of_nonneg_left hk' (show 0 ≤ 24*E*N*M by positivity)
    linarith only [le, lb k, mul_lt_mul_of_pos_right small hm]
  have gt := sum_lt_sum_of_nonempty (show (range (12*N)).Nonempty from ⟨0, mem_range.mpr (by positivity)⟩) tall
  rw [sum_const, card_range, nsmul_eq_mul, Nat.cast_mul, Nat.cast_ofNat] at gt
  exact gt.not_ge (total _)

variable {K : Type} [Fintype K]

private lemma one (a b : K → ℕ) (p q : ℝ) :
    test a b 1 p q = ∑ i, min (p * a i) (q * b i) := by
  unfold test dims
  rw [← Equiv.sum_comp (Fin.consEquiv (fun (_ : Fin (0+1)) => K)), Fintype.sum_prod_type]
  simp [Fin.consEquiv]

private lemma orbit (x y : K → ℕ) (p q M : ℝ) (hp : 0 < p) (hq : 0 < q) (hm : 0 < M)
    (h : ∀ i, p * x i * (q * y i) ≤ M^2) (n : ℕ) :
    (∑ k ∈ range n, test x y 1 (p*2^k) (q/2^k)) ≤ Fintype.card K * (6*M) := by
  simp_rw [one]
  rw [sum_comm]
  have hc := sum_le_sum (s := univ) fun i _ =>
    crop M (p*x i) (q*y i) hm.le (by positivity) (by positivity) (h i) n
  rw [sum_const, card_univ, nsmul_eq_mul] at hc
  refine le_trans (le_of_eq ?_) hc
  refine sum_congr rfl fun i _ => sum_congr rfl fun k _ => ?_
  congr 1 <;> ring

private lemma next (x y : K → ℕ) (p q : ℝ) :
    test (wires ![4,1] x) (wires ![1,4] y) 1 p q =
      2 * (test x y 1 (p*2) (q/2) + test x y 1 (p/2) (q*2)) := by
  simp only [one, Fintype.sum_prod_type, Fin.sum_univ_succ, univ_eq_empty, sum_empty,
    add_zero, Matrix.cons_val_zero, Matrix.cons_val_succ, wires, Nat.cast_mul, Nat.cast_one,
    Nat.cast_ofNat, one_mul, mul_add, mul_sum]
  congr 1 <;> refine sum_congr rfl fun i _ => ?_ <;>
    rw [mul_min_of_nonneg _ _ (by norm_num : (0:ℝ) ≤ 2)] <;> congr 1 <;> ring

/-- A multiplicative error of ε above 1/4 requires at least
1 / √(288 ε) summands, with no cap on the dimensions. -/
theorem size_bound {K : Type} [Fintype K] [Nonempty K]
    (x y : K → ℕ) (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i)
    (r : ℝ) (H : ∀ p q : ℝ, 0 < p → 0 < q →
      test x y 1 p q ≤ r * test (wires ![4,1] x) (wires ![1,4] y) 1 p q) :
    1 ≤ 288 * (Fintype.card K : ℝ)^2 * (4*r - 1) := by
  obtain ⟨i,_,hi⟩ := exists_max_image univ (fun j => (x j:ℝ) * y j) univ_nonempty
  let p : ℝ := y i
  let q : ℝ := x i
  let M := p * q
  have hp : 0 < p := Nat.cast_pos.mpr (hy i)
  have hq : 0 < q := Nat.cast_pos.mpr (hx i)
  have hm : 0 < M := mul_pos hp hq
  have bound (j : K) : p * x j * (q * y j) ≤ M^2 := by
    have h : (x j:ℝ) * y j ≤ q * p := hi j (mem_univ j)
    unfold M
    linarith only [mul_le_mul_of_nonneg_left h hm.le]
  let L (k : ℕ) := test x y 1 (p*2^k) (q/2^k)
  let R (k : ℕ) := test x y 1 (p/2^k) (q*2^k)
  let T (k : ℕ) := L k + R k
  have hn (k : ℕ) : 0 ≤ T k := by
    unfold T L R
    rw [one, one]
    exact add_nonneg (sum_nonneg fun _ _ => le_min (by positivity) (by positivity))
      (sum_nonneg fun _ _ => le_min (by positivity) (by positivity))
  have h₀ : M ≤ test x y 1 p q := by
    rw [one]
    have eq : M = min (p * x i) (q * y i) := by
      change p * q = min (p * q) (q * p)
      rw [mul_comm q, min_self]
    rw [eq]
    exact single_le_sum (f := fun j => min (p * (x j:ℝ)) (q * (y j:ℝ)))
      (fun _ _ => le_min (by positivity) (by positivity)) (mem_univ i)
  have base : 2*M ≤ T 0 := by
    simp only [T,L,R,pow_zero,mul_one,div_one]
    linarith
  have total (n : ℕ) : ∑ k ∈ range n, T k ≤ 12 * (Fintype.card K:ℝ) * M := by
    have h₁ := orbit x y p q M hp hq hm bound n
    have h₂ := orbit y x q p M hq hp hm (fun j => by rw [mul_comm]; exact bound j) n
    have flip (k : ℕ) : R k = test y x 1 (q*2^k) (p/2^k) := by
      simp only [R,one,min_comm]
    unfold T
    rw [sum_add_distrib]
    simp_rw [flip]
    unfold L
    linarith only [h₁,h₂]
  have first : T 0 ≤ 4*r*T 1 := by
    have h := H p q hp hq
    rw [next] at h
    simp only [T,L,R,pow_zero,pow_one,mul_one,div_one]
    linarith only [h]
  have step (k : ℕ) : 2*T (k+1) ≤ 4*r*(T (k+2) + T k) := by
    have l := H (p*2^(k+1)) (q/2^(k+1)) (by positivity) (by positivity)
    have v := H (p/2^(k+1)) (q*2^(k+1)) (by positivity) (by positivity)
    have more (z : ℝ) : z*2^(k+1)*2 = z*2^(k+2) := by rw [pow_succ _ (k+1), mul_assoc]
    have less (z : ℝ) : z*2^(k+1)/2 = z*2^k := by rw [pow_succ]; ring
    have more' (z : ℝ) : z/2^(k+1)/2 = z/2^(k+2) := by rw [pow_succ _ (k+1)]; ring
    have less' (z : ℝ) : z/2^(k+1)*2 = z/2^k := by rw [pow_succ]; ring
    rw [next, more, more', less, less'] at l
    rw [next, less', less, more', more] at v
    unfold T L R
    linarith only [l,v]
  exact plateau T M r _ hm Fintype.card_pos hn base total first step

end CatalystSize
