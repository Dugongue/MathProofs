import Mathproof.TensorGeometry.JointCapacity

/-!
# Comparing placement curves by adjoining a single path

A probe is one path with two positive integer wire dimensions. Multiplying
a block sum by a probe scales all its left and right dimensions. We ask
whether the asymptotic rate comparison for every probe detects the entire
line placement curve.
-/

namespace PathProbes

open Real PathTilt JointCapacity

def scale {I : Type} (p : ℕ) (a : I → ℕ) (i : I) := p * a i

private lemma approximate {x y : ℝ} (h : x < y) :
    ∃ p q : ℕ, 0 < p ∧ 0 < q ∧ x < log p - log q ∧ log p - log q < y := by
  have hxy : 0 < exp y - exp x := sub_pos.mpr (exp_lt_exp.mpr h)
  obtain ⟨q, hq⟩ := exists_nat_gt (1 / (exp y - exp x))
  have hq' : 0 < (q : ℝ) := (one_div_pos.mpr hxy).trans hq
  let p := ⌊exp x * q⌋₊ + 1
  have hp : 0 < (p : ℝ) := by exact_mod_cast Nat.succ_pos _
  have hx : exp x * q < p := by simpa [p] using Nat.lt_floor_add_one (exp x * q)
  have hy : (p : ℝ) < exp y * q := by
    have h1 := (div_lt_iff₀ hxy).mp hq
    unfold p
    rw [Nat.cast_add, Nat.cast_one]
    linarith [Nat.floor_le (mul_nonneg (exp_pos x).le hq'.le)]
  refine ⟨p, q, Nat.cast_pos.mp hp, Nat.cast_pos.mp hq', ?_, ?_⟩
  · have g := log_lt_log (mul_pos (exp_pos x) hq') hx
    rw [log_mul (exp_pos _).ne' hq'.ne', log_exp] at g
    linarith
  · have g := log_lt_log hp hy
    rw [log_mul (exp_pos _).ne' hq'.ne', log_exp] at g
    linarith

variable {I : Type} [Fintype I]

private lemma pos [Nonempty I] (a b : I → ℕ) (s : ℝ) : 0 < price a b s :=
  Finset.sum_pos (fun _ _ => exp_pos _) Finset.univ_nonempty

theorem scaled_price (a b : I → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    {p q : ℕ} (hp : 0 < p) (hq : 0 < q) (s : ℝ) :
    price (scale p a) (scale q b) s =
      q * (exp ((log p - log q)*s) * price a b s) := by
  unfold price
  rw [Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [weight, scale, Nat.cast_mul]
  rw [log_mul (Nat.cast_ne_zero.mpr hp.ne') (Nat.cast_ne_zero.mpr (ha i).ne'),
      log_mul (Nat.cast_ne_zero.mpr hq.ne') (Nat.cast_ne_zero.mpr (hb i).ne')]
  conv_rhs => lhs; rw [← exp_log (Nat.cast_pos.mpr hq)]
  rw [← exp_add, ← exp_add]
  congr 1
  ring

/-- Every point is a global minimum after a suitable real exponential tilt. -/
theorem expose [Nonempty I] (a b : I → ℕ) (t : ℝ) :
    ∃ L : ℝ, ∀ s : ℝ, exp (L*t) * price a b t ≤ exp (L*s) * price a b s := by
  let f := weight a b t
  let d (i : I) := log (a i) - log (b i)
  let L := -(∑ i, f i * d i) / price a b t
  have hz : ∑ i, f i * (d i + L) = 0 := by
    simp only [mul_add, Finset.sum_add_distrib, ← Finset.sum_mul]
    change (∑ i, f i * d i) + price a b t * L = 0
    unfold L
    rw [mul_div_cancel₀ _ (pos a b t).ne', add_neg_cancel]
  refine ⟨L, fun s => ?_⟩
  have h (i : I) :
      exp (L*t) * (f i + f i * (d i + L) * (s-t)) ≤ exp (L*s) * weight a b s i := by
    have H := mul_le_mul_of_nonneg_left (add_one_le_exp ((d i+L)*(s-t)))
      (show 0 ≤ exp (L*t) * f i from (mul_pos (exp_pos _) (exp_pos _)).le)
    calc
      _ = exp (L*t) * f i * ((d i+L)*(s-t)+1) := by ring
      _ ≤ exp (L*t) * f i * exp ((d i+L)*(s-t)) := H
      _ = exp (L*s) * weight a b s i := by
        simp only [f, d, weight, ← exp_add]
        congr 1
        ring
  have H := Finset.sum_le_sum (s := Finset.univ) (fun i _ => h i)
  rw [← Finset.mul_sum, ← Finset.mul_sum, Finset.sum_add_distrib, ← Finset.sum_mul,
    hz, zero_mul, add_zero] at H
  exact H


/-- One pair of integer multipliers turns a local violation into a
strict separation from every placement of the larger curve. -/
theorem separate {J : Type} [Fintype J] [Nonempty I] [Nonempty J]
    (a b : I → ℕ) (c d : J → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j)
    (t : ℝ) (ht : t ≤ 1) (h : price c d t < price a b t) :
    ∃ p q : ℕ, 0 < p ∧ 0 < q ∧ ∀ s : ℝ, 0 ≤ s →
      price (scale p c) (scale q d) t < price (scale p a) (scale q b) s := by
  obtain ⟨L, hL⟩ := expose a b t
  have gap := log_lt_log (pos c d t) h
  obtain ⟨p,q,hp,hq,lo,hi⟩ := approximate
    (show L < L + (log (price a b t) - log (price c d t)) by linarith)
  refine ⟨p, q, hp, hq, fun s hs => ?_⟩
  rw [scaled_price c d hc hd hp hq, scaled_price a b ha hb hp hq]
  apply mul_lt_mul_of_pos_left _ (Nat.cast_pos.mpr hq)
  refine lt_of_lt_of_le ?_ ((hL s).trans
    (mul_le_mul_of_nonneg_right (exp_le_exp.mpr (mul_le_mul_of_nonneg_right lo.le hs))
      (pos a b s).le))
  rw [← log_lt_log_iff (mul_pos (exp_pos _) (pos c d t)) (mul_pos (exp_pos _) (pos a b t)),
    log_mul (exp_pos _).ne' (pos c d t).ne', log_mul (exp_pos _).ne' (pos a b t).ne',
    log_exp, log_exp]
  nlinarith [mul_nonneg (sub_nonneg.mpr lo.le) (sub_nonneg.mpr ht)]

theorem comparison {I J : Type} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
    (a b : I → ℕ) (c d : J → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j) :
    (∀ t ∈ Set.Icc (0 : ℝ) 1, price a b t ≤ price c d t) ↔
    ∀ p q : ℕ, 0 < p → 0 < q → ∃ r s,
      Rate (scale p a) (scale q b) r ∧ Rate (scale p c) (scale q d) s ∧ r ≤ s := by
  have left (p q : ℕ) (hp : 0 < p) (hq : 0 < q) :=
    PathCapacity.placement_formula (scale p a) (scale q b)
      (fun i => Nat.mul_pos hp (ha i)) (fun i => Nat.mul_pos hq (hb i))
  have right (p q : ℕ) (hp : 0 < p) (hq : 0 < q) :=
    PathCapacity.placement_formula (scale p c) (scale q d)
      (fun j => Nat.mul_pos hp (hc j)) (fun j => Nat.mul_pos hq (hd j))
  constructor
  · intro h p q hp hq
    obtain ⟨s, _, mins, rs⟩ := left p q hp hq
    obtain ⟨t, ht, _, rt⟩ := right p q hp hq
    refine ⟨_, _, rs, rt, (mins t ht).trans ?_⟩
    rw [scaled_price a b ha hb hp hq, scaled_price c d hc hd hp hq]
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (h t ht)
      (exp_pos _).le) (Nat.cast_nonneg _)
  · intro h t ht
    by_contra! he
    obtain ⟨p,q,hp,hq,hsep⟩ := separate a b c d ha hb hc hd t ht.2 he
    obtain ⟨s, hs, _, rs⟩ := left p q hp hq
    obtain ⟨v, _, minv, rv⟩ := right p q hp hq
    obtain ⟨r, u, hr, hu, hru⟩ := h p q hp hq
    rw [tendsto_nhds_unique hr rs, tendsto_nhds_unique hu rv] at hru
    exact (hsep s hs.1).not_ge (hru.trans (minv t ht))

end PathProbes
