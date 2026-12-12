import Mathproof.MatchingSynthesisMatrix

/-!
# A uniform gap for simultaneous matrix multiplication degenerations

Let G be an extension of A by an elementary abelian group of rank r.
If its multiplication tensor degenerates over a field of the same
characteristic to b copies of square matrix multiplication of side q,
then (b q²)³ ≤ |G|³ (27/32)ʳ. The proof uses Behrend's lower bound
on every sufficiently large tensor power, removing the finite losses.
-/

namespace PrimeMatching.Border

open Finset Polynomial

section
open Filter Real Topology

private theorem remove_loss {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 ≤ c)
    (h : ∀ k : ℕ, 2 ≤ k → a ^ k * exp (-4 * √((k : ℝ) * c)) ^ 3 ≤ 16 ^ 3 * b ^ k) :
    a ≤ b := by
  have small : Tendsto (fun k : ℕ => √((k : ℝ) * c) / k) atTop (𝓝 0) := by
    have hs := (tendsto_const_div_atTop_nhds_zero_nat c).sqrt
    rw [sqrt_zero] at hs
    refine hs.congr' ?_
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with k hk
    have hk' : 0 < (k : ℝ) := by exact_mod_cast hk
    rw [show c / (k : ℝ) = ((k : ℝ) * c) / (k : ℝ)^2 by field_simp,
      sqrt_div (by positivity), sqrt_sq hk'.le]
  have van := (tendsto_const_div_atTop_nhds_zero_nat (log ((16 : ℝ)^3))).add
    (small.const_mul 12)
  rw [mul_zero, add_zero] at van
  have bound : log a - log b ≤ 0 := by
    refine ge_of_tendsto van ?_
    filter_upwards [eventually_ge_atTop (2 : ℕ)] with k hk
    have hk' : 0 < (k : ℝ) := by exact_mod_cast (show 0 < k by omega)
    have ht := log_le_log (by positivity) (h k hk)
    rw [log_mul (by positivity) (by positivity), log_pow, log_pow, log_exp,
      log_mul (by norm_num) (by positivity), log_pow b k] at ht
    simp only [Nat.cast_ofNat] at ht
    rw [← mul_div_assoc, ← add_div, le_div_iff₀ hk']
    linarith only [ht]
  exact (Real.log_le_log_iff ha hb).mp (sub_nonpos.mp bound)

private theorem amplify {q b d w : ℕ} (hq : 1 < q) (hd : 0 < d) (hw : 0 < w)
    (h : ∀ k n : ℕ, 2 * n + 1 ≤ q ^ k →
      (b ^ k * ((2 * n + 1) * rothNumberNat n)) ^ 3 * d ^ k ≤ w ^ k) :
    (b * q ^ 2) ^ 3 * d ≤ w := by
  by_cases hb : b = 0
  · simp [hb]
  have hb' := Nat.pos_of_ne_zero hb
  have hq' : 1 < (q : ℝ) := by exact_mod_cast hq
  suffices ((b : ℝ) * (q : ℝ)^2)^3 * (d : ℝ) ≤ (w : ℝ) by exact_mod_cast this
  apply remove_loss (by positivity) (by positivity) (Real.log_pos hq').le
  intro k hk
  have h4 : 4 ≤ q^k := by
    calc
      4 = 2^2 := by norm_num
      _ ≤ q^2 := Nat.pow_le_pow_left hq 2
      _ ≤ q^k := Nat.pow_le_pow_right (by omega) hk
  let n := (q^k-1)/2
  have hn : 2*n+1 ≤ q^k := by unfold n; omega
  have hn' : q^k ≤ 4*n := by unfold n; omega
  have hn0 : 0 < n := by omega
  have hcast : (q : ℝ)^k ≤ 4*n := by exact_mod_cast hn'
  have hr : ((q : ℝ)^k)^2 ≤ 16 * (2*(n : ℝ)+1) * n := by
    nlinarith [pow_le_pow_left₀ (by positivity) hcast 2]
  have hlog : log n ≤ (k : ℝ)*log q := by
    rw [← log_pow]
    exact log_le_log (by positivity) (by exact_mod_cast (show n ≤ q^k by omega))
  have hs : (n : ℝ) * exp (-4 * √((k : ℝ)*log q)) ≤ rothNumberNat n := by
    apply le_trans _ Behrend.roth_lower_bound
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    exact Real.exp_le_exp.mpr (by linarith [Real.sqrt_le_sqrt hlog])
  have upper : ((b : ℝ)^k * ((2*(n : ℝ)+1) * rothNumberNat n))^3 * (d : ℝ)^k ≤ (w : ℝ)^k :=
    by exact_mod_cast h k n hn
  have lower : ((b : ℝ) * (q : ℝ)^2)^k * exp (-4 * √((k : ℝ)*log q)) ≤
      16 * ((b : ℝ)^k * ((2*(n : ℝ)+1) * rothNumberNat n)) := by
    rw [mul_pow, pow_right_comm (q : ℝ) 2 k]
    calc
      _ ≤ (b : ℝ)^k * (16 * (2*(n : ℝ)+1) * n) * exp (-4 * √((k : ℝ)*log q)) :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hr (by positivity)) (by positivity)
      _ = (16 * ((b : ℝ)^k * (2*(n : ℝ)+1))) * (n * exp (-4 * √((k : ℝ)*log q))) := by ring
      _ ≤ (16 * ((b : ℝ)^k * (2*(n : ℝ)+1))) * rothNumberNat n :=
        mul_le_mul_of_nonneg_left hs (by positivity)
      _ = _ := by ring
  rw [mul_pow _ (d : ℝ), pow_right_comm _ 3 k, mul_right_comm _ ((d : ℝ)^k), ← mul_pow]
  refine (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) lower 3)
    (by positivity : (0 : ℝ) ≤ (d : ℝ)^k)).trans ?_
  rw [mul_pow 16, mul_assoc]
  exact mul_le_mul_of_nonneg_left upper (by positivity)

end

/-- A simultaneous square matrix multiplication bound with an absolute
discount for each rank of the elementary abelian kernel. -/
theorem matrix_gap {p : ℕ} [Fact p.Prime] {A I B Q G K : Type}
    [Field K] [Fintype G] [DecidableEq B] [DecidableEq Q]
    [Fintype A] [Fintype I] [Fintype B] [Fintype Q] [Group G] [Group A] (π : G →* A)
    (onto : Function.Surjective π) (ι : Word p I → G)
    (inj : Function.Injective ι) (add : ∀ v w, ι (v + w) = ι v * ι w)
    (kernel : ∀ g, π g = 1 ↔ ∃ v, ι v = g)
    (φ : ZMod p →+* K)
    (L M N : G → Site B Q → Polynomial K)
    (H : Site B Q → Site B Q → Site B Q → Polynomial K) (h : ℕ)
    (factor : ∀ i j k, (∑ u, ∑ v, L u i * (M v j * N (u * v) k)) =
      Polynomial.X ^ h * H i j k)
    (limit : ∀ i j k, (H i j k).eval 0 = if cycle i j k then 1 else 0) :
    (Fintype.card B * Fintype.card Q ^ 2) ^ 3 * 32 ^ Fintype.card I ≤
      Fintype.card A ^ 3 * (27 * p ^ 3) ^ Fintype.card I := by
  by_cases hq : 1 < Fintype.card Q
  · have hp := (Fact.out : p.Prime).pos
    exact amplify hq (by positivity) (by positivity)
      (matrix_powers π onto ι inj add kernel φ L M N H h factor limit)
  by_cases he : Fintype.card Q = 0
  · simp [he]
  have h1 : Fintype.card Q = 1 := by omega
  obtain ⟨q⟩ := Fintype.card_pos_iff.mp (Nat.pos_of_ne_zero he)
  let a (i : B) : Site B Q := (i,q,q)
  have lim (i j k : B) :
      (H (a i) (a j) (a k)).eval 0 = if i = j ∧ j = k then 1 else 0 := by
    simp [limit, cycle, a]
  rw [h1, one_pow, mul_one]
  exact group_gap π onto ι inj add kernel φ
    (fun u i => L u (a i)) (fun u i => M u (a i)) (fun u i => N u (a i))
    (fun i j k => H (a i) (a j) (a k)) h (fun i j k => factor (a i) (a j) (a k)) lim

end PrimeMatching.Border

#print axioms PrimeMatching.Border.matrix_gap
