import Mathproof.TensorGeometry.PathUniform

/-!
# Strict placement order and finite catalysts

A single finite sum of paths can turn strict placement order into
one-copy comparison with a uniform margin for every appended path.
The same auxiliary system is used on both sides.

The construction factors the difference of two large powers. Its
auxiliary summands are the mixed products of total degree one less
than the exponent. The factorization also proves the converse by
propagating one-copy comparisons to every power.
-/

namespace PathCatalysis

open Real Finset Filter PathTilt JointCapacity PathProbes PathUniform

variable {I J K : Type} [Fintype I] [Fintype J] [Fintype K]

private lemma step (a b : I → ℕ) (n : ℕ) (p q : ℝ) :
    test a b (n+1) p q = ∑ i, test a b n (p * a i) (q * b i) := by
  unfold test dims
  rw [← Equiv.sum_comp (Fin.consEquiv (fun (_ : Fin (n+1)) => I)), Fintype.sum_prod_type]
  simp only [Fin.consEquiv, Equiv.coe_fn_mk, Fin.prod_univ_succ,
    Fin.cons_zero, Fin.cons_succ, Nat.cast_mul, mul_assoc]

private lemma once (a b : I → ℕ) (p q : ℝ) :
    test a b 1 p q = ∑ i, min (p * a i) (q * b i) := by
  rw [step]
  simp [test, dims]

private lemma product (a b : I → ℕ) (x y : K → ℕ) (p q : ℝ) :
    test (wires a x) (wires b y) 1 p q =
      ∑ k, test a b 1 (p * x k) (q * y k) := by
  rw [once, Fintype.sum_prod_type, sum_comm]
  simp only [once, wires, Nat.cast_mul, ← mul_assoc]
  refine sum_congr rfl fun k _ => sum_congr rfl fun i _ => ?_
  rw [mul_right_comm p, mul_right_comm q]

private lemma mixed (a b : I → ℕ) (c d : J → ℕ) (n : ℕ) (p q : ℝ) :
    (∑ u : Fin n → J, test a b 1 (p * dims c n u) (q * dims d n u)) =
      ∑ i, test c d n (p * a i) (q * b i) := by
  simp only [once]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => sum_congr rfl fun u _ => ?_
  rw [mul_right_comm p, mul_right_comm q]

variable [Nonempty I] [Nonempty J]

omit [Nonempty I] in
/-- A single finite auxiliary system factors a difference of powers
simultaneously for all real probe parameters. -/
theorem factor (a b : I → ℕ) (c d : J → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j) (n : ℕ) :
    ∃ (U : Type) (_ : Fintype U) (_ : Nonempty U) (x y : U → ℕ),
      (∀ u, 0 < x u) ∧ (∀ u, 0 < y u) ∧ ∀ p q : ℝ,
      test (wires a x) (wires b y) 1 p q - test (wires c x) (wires d y) 1 p q =
        test a b (n+1) p q - test c d (n+1) p q := by
  induction n with
  | zero =>
    refine ⟨Unit, inferInstance, inferInstance, fun _ => 1, fun _ => 1,
      fun _ => one_pos, fun _ => one_pos, fun p q => ?_⟩
    rw [product, product]
    simp
  | succ n ih =>
    obtain ⟨U, ufin, une, x, y, hx, hy, h⟩ := ih
    let V := (I × U) ⊕ (Fin (n+1) → J)
    let X : V → ℕ := Sum.elim (wires a x) (dims c (n+1))
    let Y : V → ℕ := Sum.elim (wires b y) (dims d (n+1))
    refine ⟨V, inferInstance, inferInstance, X, Y, ?_, ?_, fun p q => ?_⟩
    · rintro (u|u)
      · exact Nat.mul_pos (ha _) (hx _)
      · exact Finset.prod_pos (s := univ) fun i _ => hc (u i)
    · rintro (u|u)
      · exact Nat.mul_pos (hb _) (hy _)
      · exact Finset.prod_pos (s := univ) fun i _ => hd (u i)
    have hh (i : I) := h (p * a i) (q * b i)
    simp only [product, ← sum_sub_distrib] at hh
    rw [product, product, Fintype.sum_sum_type, Fintype.sum_sum_type,
      Fintype.sum_prod_type, Fintype.sum_prod_type]
    simp only [X, Y, Sum.elim_inl, Sum.elim_inr, wires, Nat.cast_mul, ← mul_assoc]
    rw [mixed, mixed, add_sub_add_comm, ← sum_sub_distrib]
    simp_rw [← sum_sub_distrib, hh]
    rw [sum_sub_distrib, step a b (n+1), step c d (n+1)]
    ring

private lemma price_of_one (a b : I → ℕ) (c d : J → ℕ)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j)
    (h : ∀ p q : ℝ, 0 < p → 0 < q → test a b 1 p q ≤ test c d 1 p q) :
    ∀ t ∈ Set.Icc (0 : ℝ) 1, price a b t ≤ price c d t := by
  apply (uniform a b c d ha hb hc hd).mpr
  intro E hE
  filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
  intro p q hp hq
  obtain _ | n := n
  · omega
  obtain ⟨U, ufin, une, x, y, hx, hy, f⟩ := factor a b c d ha hb hc hd n
  have H := f p q
  rw [product, product] at H
  apply le_trans _ (le_mul_of_one_le_left (show 0 ≤ test c d (n+1) p q from
    sum_nonneg fun _ _ => le_min (by positivity) (by positivity)) (one_le_pow₀ hE.le))
  rw [← sub_nonpos, ← H, sub_nonpos]
  exact sum_le_sum fun u _ => h _ _ (mul_pos hp (Nat.cast_pos.mpr (hx u)))
    (mul_pos hq (Nat.cast_pos.mpr (hy u)))

omit [Nonempty I] in
private lemma rescale (a b : I → ℕ) (r n : ℕ) (p q : ℝ) :
    test (scale r a) (scale r b) n p q = (r : ℝ)^n * test a b n p q := by
  unfold test
  rw [mul_sum]
  refine sum_congr rfl fun u _ => ?_
  rw [mul_min_of_nonneg _ _ (by positivity)]
  simp only [dims, scale, prod_mul_distrib, prod_const, card_univ, Fintype.card_fin,
    Nat.cast_mul, Nat.cast_pow]
  rw [mul_left_comm p, mul_left_comm q]

omit [Nonempty I] in
private lemma scaled (a b : I → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    {r : ℕ} (hr : 0 < r) (t : ℝ) :
    price (scale r a) (scale r b) t = r * price a b t := by
  rw [scaled_price a b ha hb hr hr, sub_self, zero_mul, Real.exp_zero, one_mul]

private lemma positive (a b : I → ℕ) (t : ℝ) : 0 < price a b t :=
  sum_pos (fun _ _ => Real.exp_pos _) univ_nonempty

omit [Nonempty J] in
private lemma slack (a b : I → ℕ) (c d : J → ℕ)
    (h : ∀ t ∈ Set.Icc (0 : ℝ) 1, price a b t < price c d t) :
    ∃ m : ℕ, 0 < m ∧ ∀ t ∈ Set.Icc (0 : ℝ) 1,
      (m + 2 : ℝ) * price a b t ≤ m * price c d t := by
  let f (t : ℝ) := 2 * price a b t / (price c d t - price a b t)
  have cont : ContinuousOn f (Set.Icc 0 1) := by
    apply ContinuousOn.div
    · unfold price weight
      fun_prop
    · unfold price weight
      fun_prop
    · exact fun t ht => (sub_pos.mpr (h t ht)).ne'
  obtain ⟨s, hs, hmax⟩ := isCompact_Icc.exists_isMaxOn (Set.nonempty_Icc.mpr zero_le_one) cont
  obtain ⟨m, hm⟩ := exists_nat_gt (f s)
  have hm' := (div_pos (mul_pos zero_lt_two (positive a b s))
    (sub_pos.mpr (h s hs))).trans hm
  refine ⟨m, Nat.cast_pos.mp hm', fun t ht => ?_⟩
  have le := (div_le_iff₀ (sub_pos.mpr (h t ht))).mp ((hmax ht).trans hm.le)
  linarith

omit [Nonempty I] [Fintype I] [Fintype K] in
private lemma scaled_wires (a : I → ℕ) (x : K → ℕ) (r : ℕ) :
    wires (scale r a) x = scale r (wires a x) := by
  funext u
  exact mul_assoc _ _ _

/-- Strict price order is equivalent to a finite one-copy certificate.
The catalyst and the integer controlling the margin do not depend on
the appended path. -/
theorem strict_iff_catalyst {I J : Type} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
    (a b : I → ℕ) (c d : J → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j) :
    (∀ t ∈ Set.Icc (0 : ℝ) 1, price a b t < price c d t) ↔
    ∃ (K : Type) (_ : Fintype K) (_ : Nonempty K) (x y : K → ℕ) (m : ℕ),
      (∀ k, 0 < x k) ∧ (∀ k, 0 < y k) ∧ 0 < m ∧
      ∀ p q : ℝ, 0 < p → 0 < q →
        (m + 1 : ℝ) * test (wires a x) (wires b y) 1 p q ≤
          m * test (wires c x) (wires d y) 1 p q := by
  constructor
  · intro h
    obtain ⟨m, hm, H⟩ := slack a b c d h
    have hm1 : 0 < m+1 := Nat.succ_pos _
    have hm2 : 0 < m+2 := Nat.succ_pos _
    have hprice (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) :
        price (scale (m+2) a) (scale (m+2) b) t ≤ price (scale m c) (scale m d) t := by
      rw [scaled a b ha hb hm2, scaled c d hc hd hm]
      push_cast
      exact H t ht
    let E := (m + 2 : ℝ) / (m + 1 : ℝ)
    have hE : 1 < E := (one_lt_div (by positivity : 0 < (m:ℝ)+1)).mpr (by linarith)
    have eventual := (uniform (scale (m+2) a) (scale (m+2) b) (scale m c) (scale m d)
      (fun i => Nat.mul_pos hm2 (ha i)) (fun i => Nat.mul_pos hm2 (hb i))
      (fun j => Nat.mul_pos hm (hc j)) (fun j => Nat.mul_pos hm (hd j))).mp hprice E hE
    obtain ⟨n, hn, hall⟩ := ((eventually_gt_atTop (0 : ℕ)).and eventual).exists
    obtain _ | n := n
    · omega
    obtain ⟨U, ufin, une, x, y, hx, hy, f⟩ := factor
      (scale (m+1) a) (scale (m+1) b) (scale m c) (scale m d)
      (fun i => Nat.mul_pos hm1 (ha i)) (fun i => Nat.mul_pos hm1 (hb i))
      (fun j => Nat.mul_pos hm (hc j)) (fun j => Nat.mul_pos hm (hd j)) n
    refine ⟨U, ufin, une, x, y, m, hx, hy, hm, fun p q hp hq => ?_⟩
    have he := f p q
    simp only [scaled_wires, rescale, pow_one, Nat.cast_add, Nat.cast_one] at he
    rw [← sub_nonpos, he, sub_nonpos]
    apply le_of_mul_le_mul_left _ (pow_pos (zero_lt_one.trans hE) (n+1))
    rw [← mul_assoc, ← mul_pow, show E * (m + 1 : ℝ) = m + 2 from
      div_mul_cancel₀ _ (by positivity)]
    have hbound := hall p q hp hq
    rw [rescale, rescale] at hbound
    push_cast at hbound
    exact hbound
  · rintro ⟨U, ufin, une, x, y, m, hx, hy, hm, H⟩ t ht
    have hm1 : 0 < m+1 := Nat.succ_pos _
    have ha' (u : I × U) := Nat.mul_pos (ha u.1) (hx u.2)
    have hb' (u : I × U) := Nat.mul_pos (hb u.1) (hy u.2)
    have hc' (u : J × U) := Nat.mul_pos (hc u.1) (hx u.2)
    have hd' (u : J × U) := Nat.mul_pos (hd u.1) (hy u.2)
    have hle := price_of_one
      (scale (m+1) (wires a x)) (scale (m+1) (wires b y))
      (scale m (wires c x)) (scale m (wires d y))
      (fun u => Nat.mul_pos hm1 (ha' u)) (fun u => Nat.mul_pos hm1 (hb' u))
      (fun u => Nat.mul_pos hm (hc' u)) (fun u => Nat.mul_pos hm (hd' u))
      (fun p q hp hq => by
        rw [rescale, rescale, pow_one, pow_one, Nat.cast_add, Nat.cast_one]
        exact H p q hp hq) t ht
    rw [scaled (wires a x) (wires b y) ha' hb' hm1,
      scaled (wires c x) (wires d y) hc' hd' hm, product_price a b x y ha hb hx hy,
      product_price c d x y hc hd hx hy, ← mul_assoc, ← mul_assoc] at hle
    have h' := le_of_mul_le_mul_right hle (positive x y t)
    push_cast at h'
    apply lt_of_mul_lt_mul_left _ (Nat.cast_nonneg m : 0 ≤ (m:ℝ))
    linarith [positive a b t]

end PathCatalysis
