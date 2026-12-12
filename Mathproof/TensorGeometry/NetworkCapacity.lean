import Mathproof.TensorGeometry.NetworkPowers

/-!
# The equilateral score is achieved asymptotically

For the symmetric direct sum of three q-dimensional wires, the
equilateral placement in OpenAI's *Euclidean geometry in the asymptotic
spectrum of tensors* predicts 3 q^(2/3). We prove this is the actual
growth factor for arbitrary local linear diagonal extraction in the
expanded block model, along powers divisible by three. This proof
uses the finite estimates and Behrend's bound. It takes no spectral
extension theorem as a hypothesis.
-/

namespace TensorGeometry.Capacity

open Filter Real Topology

def attainable (K : Type) [Field K] (q k : ℕ) : Set ℕ :=
  {m | ∃ (U : Type) (_ : Fintype U) (_ : DecidableEq U),
    TensorGeometry.Powers.Extract K q k U ∧ Fintype.card U = m}

noncomputable def size (K : Type) [Field K] (q k : ℕ) := sSup (attainable K q k)

section
variable (K : Type) [Field K] {q : ℕ}

private lemma finiteBounds (hq : 1 < q) (k : ℕ) :
    IsGreatest (attainable K q k) (size K q k) ∧ size K q k ≤ (27*q^2)^k ∧
    ∀ n : ℕ, 2*n+1 ≤ q^k →
      27^k*(2*n+1)*rothNumberNat n ≤ (k+1)^6 * size K q k := by
  have hp : 0 < q := by omega
  obtain ⟨hu,hl⟩ := Powers.optimal K q k hp
  have hupper : (27*q^2)^k ∈ upperBounds (attainable K q k) := by
    rintro _ ⟨U,_,_,he,rfl⟩
    exact hu U he
  have hb : BddAbove (attainable K q k) := ⟨_,hupper⟩
  obtain ⟨U,f,d,hex,_⟩ := hl 0 (by simpa using (Nat.succ_le_of_lt (pow_pos hp k)))
  have hne : (attainable K q k).Nonempty := ⟨_,U,f,d,hex,rfl⟩
  have hg : IsGreatest (attainable K q k) (size K q k) :=
    ⟨Nat.sSup_mem hne hb, fun _ hh => le_csSup hb hh⟩
  refine ⟨hg,hupper hg.1,?_⟩
  intro n hn
  obtain ⟨V,g,e,hv,hcount⟩ := hl n hn
  exact hcount.trans (Nat.mul_le_mul_left _ (hg.2 ⟨V,g,e,hv,rfl⟩))

lemma lower (hq : 1 < q) {k : ℕ} (hk : 2 ≤ k) :
    (27*(q : ℝ)^2)^k * exp (-4 * √((k : ℝ)*log q)) ≤
      16 * ((k : ℝ)+1)^6 * size K q k := by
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
  have hfin : (27 : ℝ)^k * (2*n+1) * rothNumberNat n ≤
      ((k : ℝ)+1)^6 * size K q k := by
    exact_mod_cast (finiteBounds K hq k).2.2 n hn
  calc
    _ = 27^k * ((q : ℝ)^k)^2 * exp (-4 * √((k : ℝ)*log q)) := by
      rw [mul_pow, pow_right_comm (q : ℝ) 2 k]
    _ ≤ 27^k * (16 * (2*(n : ℝ)+1) * n) * exp (-4 * √((k : ℝ)*log q)) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hr (by positivity)) (by positivity)
    _ = 16 * (27^k * (2*(n : ℝ)+1)) * (n * exp (-4 * √((k : ℝ)*log q))) := by ring
    _ ≤ 16 * (27^k * (2*(n : ℝ)+1)) * rothNumberNat n :=
      mul_le_mul_of_nonneg_left hs (by positivity)
    _ ≤ _ := by linarith only [hfin]

end

private lemma correction (a : ℝ) (ha : 0 ≤ a) :
    Tendsto (fun k : ℕ =>
      (log 16 + 6 * log ((k : ℝ)+1) + 4 * √((k : ℝ)*a)) / k) atTop (𝓝 0) := by
  have hl : Tendsto (fun k : ℕ => log ((k : ℝ)+1) / k) atTop (𝓝 0) := by
    have hk : Tendsto (fun k : ℕ => (k : ℝ)+1) atTop atTop :=
      tendsto_atTop_mono (fun _ => le_add_of_nonneg_right zero_le_one) tendsto_natCast_atTop_atTop
    simpa [Function.comp_def] using
      (tendsto_pow_log_div_mul_add_atTop 1 (-1) 1 one_ne_zero).comp hk
  have hs : Tendsto (fun k : ℕ => √((k : ℝ)*a) / k) atTop (𝓝 0) := by
    have h := (tendsto_const_div_atTop_nhds_zero_nat a).sqrt
    rw [sqrt_zero] at h
    refine h.congr' ?_
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with k hk
    have hk' : 0 < (k : ℝ) := by exact_mod_cast hk
    rw [show a / (k : ℝ) = ((k : ℝ)*a) / (k : ℝ)^2 by field_simp,
      sqrt_div (by positivity), sqrt_sq hk'.le]
  have hm := ((tendsto_const_div_atTop_nhds_zero_nat (log 16)).add
    (hl.const_mul 6)).add (hs.const_mul 4)
  simpa only [add_div, mul_div_assoc, mul_zero, add_zero] using hm

theorem optimal (K : Type) [Field K] (q : ℕ) (hq : 1 < q) :
    (∀ k : ℕ, IsGreatest (attainable K q k) (size K q k)) ∧
    Tendsto (fun k : ℕ => (size K q k : ℝ) ^ (1 / (3 * (k : ℝ))))
      atTop (𝓝 (3 * (q : ℝ)^((2 : ℝ)/3))) := by
  refine ⟨fun k => (finiteBounds K hq k).1, ?_⟩
  have hq' : 1 < (q : ℝ) := by exact_mod_cast hq
  let b : ℝ := 27*(q : ℝ)^2
  have hp : 0 < b := by unfold b; positivity
  have hs (k : ℕ) (hk : 2 ≤ k) : 0 < (size K q k : ℝ) := by
    by_contra! hn
    exact (show 0 < b^k * exp (-4 * √((k : ℝ)*log q)) by positivity).not_ge
      ((lower K hq hk).trans (mul_nonpos_of_nonneg_of_nonpos (by positivity) hn))
  have hlo := (tendsto_const_nhds (x := log b)).sub (correction _ (log_pos hq').le)
  rw [sub_zero] at hlo
  have hy : Tendsto (fun k : ℕ => log (size K q k) / k) atTop (𝓝 (log b)) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlo tendsto_const_nhds ?_ ?_
    · filter_upwards [eventually_ge_atTop (2 : ℕ)] with k hk
      have hk' : 0 < (k : ℝ) := by exact_mod_cast (show 0 < k by omega)
      have h := log_le_log (mul_pos (pow_pos hp k) (exp_pos _)) (lower K hq hk)
      rw [log_mul (by positivity) (by positivity), log_pow, log_exp,
        log_mul (by positivity) (hs k hk).ne', log_mul (by norm_num : (16:ℝ) ≠ 0) (by positivity),
        log_pow, Nat.cast_ofNat] at h
      rw [sub_le_iff_le_add, ← add_div, le_div_iff₀ hk']
      linarith only [h]
    · filter_upwards [eventually_ge_atTop (2 : ℕ)] with k hk
      have hu : (size K q k : ℝ) ≤ b^k := by
        unfold b
        exact_mod_cast (finiteBounds K hq k).2.1
      have h := log_le_log (hs k hk) hu
      rw [log_pow] at h
      rw [div_le_iff₀ (show 0 < (k : ℝ) by exact_mod_cast (show 0 < k by omega))]
      linarith only [h]
  have he := (hy.div_const 3).rexp
  have hb : exp (log b / 3) = 3 * (q : ℝ)^((2 : ℝ)/3) := by
    unfold b
    rw [show (27 : ℝ) = 3^3 by norm_num, log_mul (by norm_num) (by positivity),
      log_pow, log_pow, rpow_def_of_pos (by positivity)]
    norm_num
    rw [show ((3:ℝ)*log 3 + 2*log q)/3 = log 3 + log q*(2/3) by ring,
      Real.exp_add, Real.exp_log (by norm_num : (0:ℝ) < 3)]
  rw [hb] at he
  refine he.congr' ?_
  filter_upwards [eventually_ge_atTop (2 : ℕ)] with k hk
  rw [rpow_def_of_pos (hs k hk)]
  congr 1
  ring

end TensorGeometry.Capacity
