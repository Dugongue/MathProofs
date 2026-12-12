import Mathproof.ProbeSynthesisDuality

/-!
# The sharp catalytic constant for mixed paths is never attained

Compare a unit path with any direct sum containing both a left-heavy
and a right-heavy path. The feasible comparison factors form an open
ray. This holds even when the minimum placement price is rational.

Tilt the probe response of a finite catalyst by the placement. On
the logarithmic axis a target block translates this response and
multiplies it by its placement weight. At a suitable extreme maximizer
one translation strictly decreases the response and none increases
it. This works also at endpoint placements.
-/

namespace CatalystAttainment

open Real Finset PathTilt JointCapacity PathUniform

variable {J K : Type} [Fintype J] [Fintype K]

private lemma one (a b : K → ℕ) (p q : ℝ) :
    test a b 1 p q = ∑ i, min (p * a i) (q * b i) := by
  unfold test dims
  rw [← Equiv.sum_comp (Fin.consEquiv (fun (_ : Fin (0+1)) => K)), Fintype.sum_prod_type]
  simp [Fin.consEquiv]

private noncomputable def response (x y : K → ℕ) (t z : ℝ) :=
  test x y 1 (exp ((1-t)*z)) (exp (-t*z))

private noncomputable def shift (a b : ℕ) := log (a:ℝ) - log (b:ℝ)

private lemma translate (c d : J → ℕ) (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j)
    (x y : K → ℕ) (t z : ℝ) :
    response (wires c x) (wires d y) t z =
      ∑ j, weight c d t j * response x y t (z + shift (c j) (d j)) := by
  unfold response
  rw [one, Fintype.sum_prod_type]
  refine sum_congr rfl fun j _ => ?_
  rw [one, mul_sum]
  have A : weight c d t j * exp ((1-t)*(z + shift (c j) (d j))) =
      exp ((1-t)*z) * c j := by
    unfold weight shift
    conv_rhs => rhs; rw [← exp_log (Nat.cast_pos.mpr (hc j))]
    rw [← exp_add, ← exp_add]
    congr 1
    ring
  have B : weight c d t j * exp (-t*(z + shift (c j) (d j))) =
      exp (-t*z) * d j := by
    unfold weight shift
    conv_rhs => rhs; rw [← exp_log (Nat.cast_pos.mpr (hd j))]
    rw [← exp_add, ← exp_add]
    congr 1
    ring
  refine sum_congr rfl fun k _ => ?_
  rw [mul_min_of_nonneg _ _ (show 0 ≤ weight c d t j from (exp_pos _).le),
    ← mul_assoc, ← mul_assoc, A, B]
  simp only [wires, Nat.cast_mul, mul_assoc]

private lemma lower_tail (x y : K → ℕ) (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i)
    (t z : ℝ) (h : ∀ i, z ≤ shift (y i) (x i)) :
    response x y t z = ∑ i, exp ((1-t)*z) * x i := by
  rw [response, one]
  refine sum_congr rfl fun i _ => min_eq_left ?_
  rw [← log_le_log_iff (mul_pos (exp_pos _) (Nat.cast_pos.mpr (hx i)))
    (mul_pos (exp_pos _) (Nat.cast_pos.mpr (hy i))),
    log_mul (exp_pos _).ne' (Nat.cast_ne_zero.mpr (hx i).ne'),
    log_mul (exp_pos _).ne' (Nat.cast_ne_zero.mpr (hy i).ne'), log_exp, log_exp]
  have h' := h i
  unfold shift at h'
  linarith

private lemma upper_tail (x y : K → ℕ) (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i)
    (t z : ℝ) (h : ∀ i, shift (y i) (x i) ≤ z) :
    response x y t z = ∑ i, exp (-t*z) * y i := by
  rw [response, one]
  refine sum_congr rfl fun i _ => min_eq_right ?_
  rw [← log_le_log_iff (mul_pos (exp_pos _) (Nat.cast_pos.mpr (hy i)))
    (mul_pos (exp_pos _) (Nat.cast_pos.mpr (hx i))),
    log_mul (exp_pos _).ne' (Nat.cast_ne_zero.mpr (hy i).ne'),
    log_mul (exp_pos _).ne' (Nat.cast_ne_zero.mpr (hx i).ne'), log_exp, log_exp]
  have h' := h i
  unfold shift at h'
  linarith

private lemma peak [Nonempty K] (x y : K → ℕ) (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i)
    (t : ℝ) (ht : t ∈ Set.Icc (0:ℝ) 1) (s : ℝ) (hs : 0 < s ∧ 0 < t ∨ s < 0 ∧ t < 1) :
    ∃ z : ℝ, (∀ w, response x y t w ≤ response x y t z) ∧
      response x y t (z+s) < response x y t z := by
  let M := ∑ i, |shift (y i) (x i)|
  have hm : 0 ≤ M := sum_nonneg fun _ _ => abs_nonneg _
  have H (i : K) : -M ≤ shift (y i) (x i) ∧ shift (y i) (x i) ≤ M :=
    abs_le.mp (single_le_sum (f := fun k => |shift (y k) (x k)|)
      (fun _ _ => abs_nonneg _) (mem_univ i))
  let F := response x y t
  have cf : Continuous F := by
    change Continuous (fun w => response x y t w)
    simp only [response, one]
    fun_prop
  obtain ⟨u, hu, maxu⟩ := isCompact_Icc.exists_isMaxOn
    (Set.nonempty_Icc.mpr (neg_le_self hm)) cf.continuousOn
  let S := Set.Icc (-M) M ∩ {v : ℝ | F v = F u}
  have cs : IsCompact S := isCompact_Icc.inter_right (isClosed_eq cf continuous_const)
  obtain ⟨z, hz, maxz⟩ := cs.exists_isMaxOn (show S.Nonempty from ⟨u, hu, rfl⟩)
    (show ContinuousOn (fun v => s * v) S by fun_prop)
  have bot : F (-M) ≤ F z := (maxu (show -M ∈ Set.Icc (-M) M from
    ⟨le_rfl, neg_le_self hm⟩)).trans_eq hz.2.symm
  have top : F M ≤ F z := (maxu (show M ∈ Set.Icc (-M) M from
    ⟨neg_le_self hm, le_rfl⟩)).trans_eq hz.2.symm
  have low (w : ℝ) (hw : w ≤ -M) :
      F w = exp ((1-t)*w) * ∑ i, (x i : ℝ) := by
    rw [mul_sum]
    exact lower_tail x y hx hy t w (fun i => hw.trans (H i).1)
  have high (w : ℝ) (hw : M ≤ w) : F w = exp (-t*w) * ∑ i, (y i : ℝ) := by
    rw [mul_sum]
    exact upper_tail x y hx hy t w (fun i => (H i).2.trans hw)
  have global (w : ℝ) : F w ≤ F z := by
    rcases le_total w (-M) with h | h
    · apply le_trans _ bot
      rw [low w h, low _ le_rfl]
      exact mul_le_mul_of_nonneg_right (exp_le_exp.mpr
        (mul_le_mul_of_nonneg_left h (sub_nonneg.mpr ht.2))) (by positivity)
    rcases le_total M w with k | k
    · apply le_trans _ top
      rw [high w k, high _ le_rfl]
      exact mul_le_mul_of_nonneg_right (exp_le_exp.mpr
        (mul_le_mul_of_nonpos_left k (neg_nonpos.mpr ht.1))) (by positivity)
    exact (maxu (show w ∈ Set.Icc (-M) M from ⟨h,k⟩)).trans_eq hz.2.symm
  refine ⟨z, global, ?_⟩
  by_cases h : z+s ∈ Set.Icc (-M) M
  · apply lt_of_le_of_ne (global _)
    intro e
    have le : s * (z+s) ≤ s * z := maxz (show z+s ∈ S from ⟨h, e.trans hz.2⟩)
    have sn : s ≠ 0 := by rcases hs with h|h <;> linarith [h.1]
    nlinarith [sq_pos_of_ne_zero sn]
  · rcases hs with ⟨hs, ht⟩ | ⟨hs, ht⟩
    · have k : M < z+s := lt_of_not_ge fun he => h ⟨by linarith [hz.1.1], he⟩
      change F (z+s) < F z
      apply lt_of_lt_of_le _ top
      rw [high _ k.le, high _ le_rfl]
      exact mul_lt_mul_of_pos_right (exp_lt_exp.mpr
        (mul_lt_mul_of_neg_left k (neg_neg_of_pos ht)))
        (sum_pos (fun i _ => Nat.cast_pos.mpr (hy i)) univ_nonempty)
    · have k : z+s < -M := lt_of_not_ge fun he => h ⟨he, by linarith [hz.1.2]⟩
      change F (z+s) < F z
      apply lt_of_lt_of_le _ bot
      rw [low _ k.le, low _ le_rfl]
      exact mul_lt_mul_of_pos_right (exp_lt_exp.mpr
        (mul_lt_mul_of_pos_left k (sub_pos.mpr ht)))
        (sum_pos (fun i _ => Nat.cast_pos.mpr (hx i)) univ_nonempty)

private lemma strict [Nonempty K] (c d : J → ℕ) (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j)
    (hleft : ∃ j, d j < c j) (hright : ∃ j, c j < d j)
    (x y : K → ℕ) (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i)
    (t : ℝ) (ht : t ∈ Set.Icc (0:ℝ) 1) :
    ∃ p q : ℝ, 0 < p ∧ 0 < q ∧
      test (wires c x) (wires d y) 1 p q < price c d t * test x y 1 p q := by
  have h : ∃ j, (0 < shift (c j) (d j) ∧ 0 < t) ∨ (shift (c j) (d j) < 0 ∧ t < 1) := by
    by_cases h : 0 < t
    · obtain ⟨j,hj⟩ := hleft
      exact ⟨j, Or.inl ⟨sub_pos.mpr (log_lt_log (Nat.cast_pos.mpr (hd j))
        (Nat.cast_lt.mpr hj)), h⟩⟩
    · obtain ⟨j,hj⟩ := hright
      exact ⟨j, Or.inr ⟨sub_neg.mpr (log_lt_log (Nat.cast_pos.mpr (hc j))
        (Nat.cast_lt.mpr hj)), by linarith⟩⟩
  obtain ⟨j, hj⟩ := h
  obtain ⟨z,hz,gap⟩ := peak x y hx hy t ht _ hj
  refine ⟨_, _, exp_pos ((1-t)*z), exp_pos (-t*z), ?_⟩
  change response (wires c x) (wires d y) t z < price c d t * response x y t z
  rw [translate c d hc hd, price, sum_mul]
  exact sum_lt_sum (fun i _ => mul_le_mul_of_nonneg_left (hz _) (exp_pos _).le)
    ⟨j, mem_univ _, mul_lt_mul_of_pos_left gap (exp_pos _)⟩

private lemma unit_wire (x y : K → ℕ) (p q : ℝ) :
    test (wires (fun _ : Unit => 1) x) (wires (fun _ : Unit => 1) y) 1 p q =
      test x y 1 p q := by
  rw [one, one, Fintype.sum_prod_type]
  simp [wires]

/-- Exact characterization of the feasible factors for a mixed sum,
including the case of an endpoint optimum. -/
theorem mixed_cost {J : Type} [Fintype J] [Nonempty J] (c d : J → ℕ)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j)
    (hleft : ∃ j, d j < c j) (hright : ∃ j, c j < d j) :
    ∃ t ∈ Set.Icc (0 : ℝ) 1,
      (∀ s ∈ Set.Icc (0 : ℝ) 1, price c d t ≤ price c d s) ∧
      ∀ r : ℝ, 1 / price c d t < r ↔
        ∃ (K : Type) (_ : Fintype K) (_ : Nonempty K) (x y : K → ℕ),
          (∀ k, 0 < x k) ∧ (∀ k, 0 < y k) ∧
          ∀ p q : ℝ, 0 < p → 0 < q →
            test x y 1 p q ≤ r * test (wires c x) (wires d y) 1 p q := by
  obtain ⟨t, ht, hm, glb⟩ := CatalystDuality.minimax
    (fun _ : Unit => 1) (fun _ : Unit => 1) c d (fun _ => one_pos) (fun _ => one_pos) hc hd
  have unit (s : ℝ) : price (fun _ : Unit => 1) (fun _ : Unit => 1) s = 1 := by
    simp [price, weight]
  have pos (s : ℝ) : 0 < price c d s := sum_pos (fun _ _ => exp_pos _) univ_nonempty
  simp only [unit] at hm glb
  refine ⟨t, ht, fun s hs => ?_, fun r => ⟨?_, ?_⟩⟩
  · have h := (div_le_div_iff₀ (pos s) (pos t)).mp (hm s hs)
    simpa using h
  · intro hr
    by_contra! he
    apply hr.not_ge
    apply glb.2
    rintro l ⟨K,fk,nk,x,y,hx,hy,H⟩
    by_contra! hl
    obtain ⟨p,q,hp,hq,gt⟩ := he K fk nk x y hx hy
    have low := H p q hp hq
    rw [unit_wire] at low
    have nn : 0 ≤ test (wires c x) (wires d y) 1 p q := by
      rw [one]
      exact sum_nonneg fun _ _ => le_min (by positivity) (by positivity)
    exact gt.not_ge (low.trans (mul_le_mul_of_nonneg_right hl.le nn))
  · rintro ⟨K,fk,nk,x,y,hx,hy,H⟩
    obtain ⟨p,q,hp,hq,gap⟩ := strict c d hc hd hleft hright x y hx hy t ht
    have good : 0 < test (wires c x) (wires d y) 1 p q := by
      rw [one]
      exact sum_pos (fun i _ => lt_min
        (mul_pos hp (Nat.cast_pos.mpr (Nat.mul_pos (hc i.1) (hx i.2))))
        (mul_pos hq (Nat.cast_pos.mpr (Nat.mul_pos (hd i.1) (hy i.2))))) univ_nonempty
    rw [div_lt_iff₀ (pos t)]
    apply lt_of_mul_lt_mul_right _ good.le
    have g := gap.trans_le (mul_le_mul_of_nonneg_left (H p q hp hq) (pos t).le)
    linarith only [g]

end CatalystAttainment
