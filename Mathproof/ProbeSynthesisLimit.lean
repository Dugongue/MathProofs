import Mathproof.ProbeSynthesisSequence

/-!
# Universal quantitative recovery of the placement ratio

One sequence of finite auxiliary path sums works for all pairs.
After tensoring both systems with the nth auxiliary sum, take the
worst ratio in a one-copy comparison over all positive probes.
Its limit is the maximum ratio of the placement curves.

Integer rescaling turns the strict comparison theorem into tests
at all positive rational thresholds. The small multiplicative
margin in those tests disappears in the limit.
-/

namespace CatalystLimit

open Real Finset Filter Topology PathTilt PathProbes JointCapacity PathUniform

private lemma between {x y : ℝ} (h : x < y) (hy : 0 < y) :
    ∃ p q : ℕ, 0 < p ∧ 0 < q ∧ x < (p:ℝ) / q ∧ (p:ℝ) / q < y := by
  let z := max x 0
  have hz : z < y := max_lt h hy
  obtain ⟨q, hq⟩ := exists_nat_gt (1 / (y-z))
  have hq' := (one_div_pos.mpr (sub_pos.mpr hz)).trans hq
  refine ⟨⌊z * q⌋₊ + 1, q, Nat.succ_pos _, Nat.cast_pos.mp hq', ?_, ?_⟩
  · rw [lt_div_iff₀ hq', Nat.cast_add, Nat.cast_one]
    exact (mul_le_mul_of_nonneg_right (le_max_left _ _) hq'.le).trans_lt
      (Nat.lt_floor_add_one _)
  · rw [div_lt_iff₀ hq', Nat.cast_add, Nat.cast_one]
    linarith [Nat.floor_le (mul_nonneg (le_max_right x 0) hq'.le),
      (div_lt_iff₀ (sub_pos.mpr hz)).mp hq]

private noncomputable def margin (n : ℕ) : ℝ := ((n:ℝ)+2) / (n+1)

private lemma margin_pos (n : ℕ) : 0 < margin n := by unfold margin; positivity

private lemma squeeze (S : ℕ → Set ℝ) (ne : ∀ n, (S n).Nonempty)
    (R : ℝ) (hR : 0 < R)
    (cut : ∀ p q : ℕ, 0 < p → 0 < q → ∀ᶠ n : ℕ in atTop,
      R < (p:ℝ) / q ↔ ∀ x ∈ S n, margin n * x ≤ (p:ℝ) / q) :
    Tendsto (fun n => sSup (S n)) atTop (𝓝 R) := by
  have above (β : ℝ) (hb : R < β) :
      ∀ᶠ n : ℕ in atTop, BddAbove (S n) ∧ margin n * sSup (S n) < β := by
    obtain ⟨p, q, hp, hq, lo, hi⟩ := between hb (hR.trans hb)
    filter_upwards [cut p q hp hq] with n hn
    have up (x : ℝ) (hx : x ∈ S n) : x ≤ ((p:ℝ) / q) / margin n := by
      rw [le_div_iff₀ (margin_pos n), mul_comm]
      exact hn.mp lo x hx
    refine ⟨⟨_, fun x hx => up x hx⟩, lt_of_le_of_lt ?_ hi⟩
    rw [mul_comm, ← le_div_iff₀ (margin_pos n)]
    exact csSup_le (ne n) up
  have limit : Tendsto (fun n => margin n * sSup (S n)) atTop (𝓝 R) := by
    refine tendsto_order.mpr ⟨?_, fun β hb => (above β hb).mono (fun _ h => h.2)⟩
    intro α ha
    obtain ⟨p, q, hp, hq, lo, hi⟩ := between ha hR
    filter_upwards [above (R+1) (by linarith), cut p q hp hq] with n hb hn
    by_contra! h
    apply hi.not_ge
    exact (hn.mpr fun x hx => (mul_le_mul_of_nonneg_left (le_csSup hb.1 hx)
      (margin_pos n).le).trans (h.trans lo.le)).le
  have hm : Tendsto margin atTop (𝓝 1) := by
    have h := (tendsto_const_div_atTop_nhds_zero_nat (1:ℝ)).comp
      (tendsto_add_atTop_nat 1)
    have hh := h.const_add 1
    rw [add_zero] at hh
    refine hh.congr fun n => ?_
    simp only [Function.comp_apply, Nat.cast_add, Nat.cast_one, margin]
    field_simp
    ring
  have h := limit.div hm one_ne_zero
  rw [div_one] at h
  exact h.congr fun n => mul_div_cancel_left₀ _ (margin_pos n).ne'

variable {I J K : Type} [Fintype I] [Fintype J] [Fintype K]

private lemma one (a b : I → ℕ) (p q : ℝ) :
    test a b 1 p q = ∑ i, min (p * a i) (q * b i) := by
  unfold test dims
  rw [← Equiv.sum_comp (Fin.consEquiv (fun (_ : Fin (0+1)) => I)), Fintype.sum_prod_type]
  simp [Fin.consEquiv]

private lemma scaled_test (a b : I → ℕ) (x y : K → ℕ) (l : ℕ) (p q : ℝ) :
    test (wires (scale l a) x) (wires (scale l b) y) 1 p q =
      l * test (wires a x) (wires b y) 1 p q := by
  rw [one, one, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_min_of_nonneg _ _ (Nat.cast_nonneg _)]
  simp only [wires, scale, Nat.cast_mul, mul_assoc]
  rw [mul_left_comm p, mul_left_comm q]

private lemma scaled_price_eq (a b : I → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    {l : ℕ} (hl : 0 < l) (t : ℝ) :
    price (scale l a) (scale l b) t = l * price a b t := by
  rw [scaled_price a b ha hb hl hl, sub_self, zero_mul, Real.exp_zero, one_mul]

private lemma positive [Nonempty I] (a b : I → ℕ) (t : ℝ) : 0 < price a b t :=
  sum_pos (fun _ _ => Real.exp_pos _) univ_nonempty

private lemma ratio {A B : ℝ} (hB : 0 < B) {p q : ℕ} (hq : 0 < q) (n : ℕ) :
    margin n * (A / B) ≤ (p : ℝ) / q ↔
      (((n+1)+1 : ℕ) : ℝ) * (q * A) ≤ ((n+1 : ℕ) : ℝ) * (p * B) := by
  rw [margin, div_mul_div_comm, div_le_div_iff₀ (mul_pos (by positivity) hB)
    (Nat.cast_pos.mpr hq)]
  push_cast
  constructor <;> intro h <;> linarith

/-- The maximum price ratio can be recovered as a limit of single-copy
costs with a universal sequence of finite catalysts. -/
theorem universal_limit :
    ∃ (U : ℕ → Type) (f : ∀ n, Fintype (U n)) (x y : ∀ n, U n → ℕ),
      (∀ n, Nonempty (U n)) ∧ (∀ n k, 0 < x n k) ∧ (∀ n k, 0 < y n k) ∧
      ∀ {I J : Type} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
        (a b : I → ℕ) (c d : J → ℕ), (∀ i, 0 < a i) → (∀ i, 0 < b i) →
        (∀ j, 0 < c j) → (∀ j, 0 < d j) →
      ∃ t ∈ Set.Icc (0 : ℝ) 1,
        (∀ s ∈ Set.Icc (0 : ℝ) 1, price a b s / price c d s ≤ price a b t / price c d t) ∧
        Tendsto (fun n => letI := f n;
          sSup {r : ℝ | ∃ p q : ℝ, 0 < p ∧ 0 < q ∧
            r = test (wires a (x n)) (wires b (y n)) 1 p q /
              test (wires c (x n)) (wires d (y n)) 1 p q})
          atTop (𝓝 (price a b t / price c d t)) := by
  obtain ⟨U, f, x, y, ne, hx, hy, H⟩ := UniversalCatalyst.universal_sequence
  refine ⟨U, f, x, y, ne, hx, hy, ?_⟩
  intro I J fi fj ni nj a b c d ha hb hc hd
  have cont : ContinuousOn (fun s => price a b s / price c d s) (Set.Icc (0:ℝ) 1) := by
    apply ContinuousOn.div
    · unfold price weight
      fun_prop
    · unfold price weight
      fun_prop
    · exact fun s _ => (positive c d s).ne'
  obtain ⟨t, ht, hm⟩ := isCompact_Icc.exists_isMaxOn (Set.nonempty_Icc.mpr zero_le_one) cont
  refine ⟨t, ht, fun _ hs => hm hs, ?_⟩
  let S (n : ℕ) := letI := f n;
    {r : ℝ | ∃ p q : ℝ, 0 < p ∧ 0 < q ∧
      r = test (wires a (x n)) (wires b (y n)) 1 p q /
        test (wires c (x n)) (wires d (y n)) 1 p q}
  refine squeeze S (fun n => ⟨_, 1, 1, one_pos, one_pos, rfl⟩) _
    (div_pos (positive a b t) (positive c d t)) ?_
  intro p q hp hq
  have eq : price a b t / price c d t < (p:ℝ) / q ↔
      ∀ s ∈ Set.Icc (0:ℝ) 1, price (scale q a) (scale q b) s <
        price (scale p c) (scale p d) s := by
    simp only [scaled_price_eq a b ha hb hq, scaled_price_eq c d hc hd hp]
    constructor
    · intro h s hs
      rw [mul_comm (q:ℝ)]
      exact (div_lt_div_iff₀ (positive c d s) (Nat.cast_pos.mpr hq)).mp
        ((hm hs).trans_lt h)
    · intro h
      rw [div_lt_div_iff₀ (positive c d t) (Nat.cast_pos.mpr hq), mul_comm _ (q:ℝ)]
      exact h t ht
  filter_upwards [H (scale q a) (scale q b) (scale p c) (scale p d)
    (fun _ => Nat.mul_pos hq (ha _)) (fun _ => Nat.mul_pos hq (hb _))
    (fun _ => Nat.mul_pos hp (hc _)) (fun _ => Nat.mul_pos hp (hd _))] with n hn
  let inst := f n
  let inh := ne n
  have fp := PathCertificates.finite_probes
    (wires (scale q a) (x n)) (wires (scale q b) (y n))
    (wires (scale p c) (x n)) (wires (scale p d) (y n))
    (fun _ => Nat.mul_pos (Nat.mul_pos hq (ha _)) (hx n _))
    (fun _ => Nat.mul_pos (Nat.mul_pos hq (hb _)) (hy n _)) ((n+1)+1) (n+1)
  have HH := eq.trans (hn.trans fp.symm)
  simp only [scaled_test] at HH
  have pos (r s : ℝ) (hr : 0 < r) (hs : 0 < s) :
      0 < test (wires c (x n)) (wires d (y n)) 1 r s := by
    rw [one]
    exact sum_pos (fun i _ => lt_min
      (mul_pos hr (Nat.cast_pos.mpr (Nat.mul_pos (hc i.1) (hx n i.2))))
      (mul_pos hs (Nat.cast_pos.mpr (Nat.mul_pos (hd i.1) (hy n i.2))))) univ_nonempty
  refine HH.trans ⟨?_, ?_⟩
  · rintro h _ ⟨r, s, hr, hs, rfl⟩
    exact (ratio (pos r s hr hs) hq n).mpr (h r s hr hs)
  · intro h r s hr hs
    exact (ratio (pos r s hr hs) hq n).mp (h _ ⟨r, s, hr, hs, rfl⟩)

end CatalystLimit
