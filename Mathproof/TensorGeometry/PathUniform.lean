import Mathproof.TensorGeometry.PathProbes

/-!
# Uniform comparison under probes of arbitrary size

Compare n copies of each system with one extra path whose dimensions
can depend arbitrarily on n. A single cutoff for the comparison, up to
an arbitrarily small exponential loss, works for every such path.

The proof rounds the nth root of the dimension ratio on a finite grid.
Beyond a fixed exponential threshold the minimum in each block saturates.
-/

namespace PathUniform

open Real Finset Filter Topology PathTilt JointCapacity PathProbes

noncomputable def test {I : Type} [Fintype I] (a b : I → ℕ) (n : ℕ) (p q : ℝ) :=
  ∑ u, min (p * dims a n u) (q * dims b n u)


variable {I J : Type} [Fintype I] [Fintype J]

private lemma mono (a b : I → ℕ) (n : ℕ) {p q r s : ℝ}
    (h : p ≤ r) (k : q ≤ s) : test a b n p q ≤ test a b n r s :=
  sum_le_sum fun _ _ => min_le_min (mul_le_mul_of_nonneg_right h (Nat.cast_nonneg _))
    (mul_le_mul_of_nonneg_right k (Nat.cast_nonneg _))

private lemma hom (a b : I → ℕ) (n : ℕ) (p q : ℝ) {r : ℝ} (hr : 0 ≤ r) :
    test a b n (r*p) (r*q) = r * test a b n p q := by
  unfold test
  rw [mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_assoc, mul_assoc, mul_min_of_nonneg _ _ hr]

private lemma fixed (a b : I → ℕ) (n p q : ℕ) :
    test a b n (p^n) (q^n) = size (scale p a) (scale q b) n := by
  simp [test, size, scale, dims, prod_mul_distrib]

private lemma clip (a b : I → ℕ) (ha : ∀ i, 0 < a i) (M : ℕ) (hM : ∀ i, b i ≤ M)
    (n : ℕ) (p q : ℝ) (hq : 0 ≤ q) :
    test a b n (min p (q * M^n)) q = test a b n p q := by
  refine sum_congr rfl fun u _ => ?_
  have hb : dims b n u ≤ M^n := by
    simpa [dims] using Finset.prod_le_prod (s := univ) (fun _ _ => Nat.zero_le _) (fun j _ => hM (u j))
  have hu : 1 ≤ dims a n u := Nat.succ_le_of_lt (Finset.prod_pos fun _ _ => ha _)
  have h : q * dims b n u ≤ q * (M : ℝ)^n * dims a n u :=
    (mul_le_mul_of_nonneg_left (by exact_mod_cast hb) hq).trans
      (le_mul_of_one_le_right (by positivity) (by exact_mod_cast hu))
  rw [min_mul_of_nonneg _ _ (Nat.cast_nonneg _), min_assoc, min_eq_right h]

private lemma grid (n K M : ℕ) {p q z : ℝ} (hq : 0 < q) (hp : q ≤ p)
    (hM : p ≤ q * (M : ℝ)^n) (hz : 1 < z) (hK : 1 < (z-1)*K) :
    ∃ l ∈ range (K*M+1), p * K^n ≤ q * ((K+l:ℕ):ℝ)^n ∧
      q * ((K+l:ℕ):ℝ)^n ≤ z^n * (p*K^n) := by
  classical
  let R (l : ℕ) := p * K^n ≤ q * ((K+l:ℕ):ℝ)^n
  have H : R (K*M) := by
    refine (mul_le_mul_of_nonneg_right hM (by positivity : 0 ≤ (K:ℝ)^n)).trans ?_
    rw [mul_assoc, ← mul_pow]
    apply mul_le_mul_of_nonneg_left _ hq.le
    apply pow_le_pow_left₀ (by positivity)
    push_cast
    nlinarith
  have hex : ∃ l, R l := ⟨_,H⟩
  let l := Nat.find hex
  have hl : l ≤ K*M := Nat.find_min' hex H
  refine ⟨l, mem_range.mpr (Nat.lt_succ_of_le hl), Nat.find_spec hex, ?_⟩
  have hz' : 0 ≤ z := by linarith
  by_cases e : l = 0
  · rw [e,add_zero]
    exact (mul_le_mul_of_nonneg_right hp (by positivity : 0 ≤ (K:ℝ)^n)).trans
      (le_mul_of_one_le_left (mul_nonneg (hq.le.trans hp) (by positivity)) (one_le_pow₀ hz.le))
  have small : q * ((K+(l-1):ℕ):ℝ)^n < p*K^n :=
    lt_of_not_ge (Nat.find_min hex (show l-1 < l by omega))
  refine le_trans ?_ (mul_le_mul_of_nonneg_left small.le (pow_nonneg hz' n))
  rw [mul_left_comm (z^n), ← mul_pow]
  apply mul_le_mul_of_nonneg_left _ hq.le
  apply pow_le_pow_left₀ (by positivity)
  rw [show K+l = K+(l-1)+1 by omega]
  push_cast
  nlinarith [mul_nonneg (sub_nonneg.mpr hz.le) (Nat.cast_nonneg (α := ℝ) (l-1))]

variable [Nonempty I] [Nonempty J]

private lemma roots (a b : I → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    {p q : ℕ} (hp : 0 < p) (hq : 0 < q) :
    ∃ r : ℝ, 0 < r ∧ Rate (scale p a) (scale q b) r := by
  obtain ⟨t,_,_,hr⟩ := PathCapacity.placement_formula (scale p a) (scale q b)
    (fun i => Nat.mul_pos hp (ha i)) (fun i => Nat.mul_pos hq (hb i))
  exact ⟨_, sum_pos (fun _ _ => exp_pos _) univ_nonempty, hr⟩

omit [Nonempty I] in
private lemma atPoint (a b : I → ℕ) (c d : J → ℕ)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j)
    {p q : ℕ} (hp : 0 < p) (hq : 0 < q) {z : ℝ} (hz : 1 < z)
    (h : ∃ r s, Rate (scale p a) (scale q b) r ∧ Rate (scale p c) (scale q d) s ∧ r ≤ s) :
    ∀ᶠ n : ℕ in atTop, test a b n (p^n) (q^n) ≤ z^n * test c d n (p^n) (q^n) := by
  obtain ⟨r,s,hr,hs,le⟩ := h
  obtain ⟨v,hv,hv'⟩ := roots c d hc hd hp hq
  rw [tendsto_nhds_unique hv' hs] at hv
  have hlt := le.trans_lt (lt_mul_of_one_lt_left hv hz)
  unfold Rate at hr hs
  filter_upwards [hr.eventually_lt (hs.const_mul z) hlt, eventually_gt_atTop 0] with n h hn
  simp only [one_div] at h
  have bnd := pow_le_pow_left₀ (Real.rpow_nonneg (Nat.cast_nonneg _) _) h.le n
  rw [mul_pow, rpow_inv_natCast_pow (by positivity) hn.ne',
    rpow_inv_natCast_pow (by positivity) hn.ne'] at bnd
  rw [fixed,fixed]
  exact bnd

private lemma oneSide (a b : I → ℕ) (c d : J → ℕ)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j)
    (h : ∀ t ∈ Set.Icc (0 : ℝ) 1, price a b t ≤ price c d t)
    {z : ℝ} (hz : 1 < z) :
    ∀ᶠ n : ℕ in atTop, ∀ p q : ℝ, 0 < q → q ≤ p →
      test a b n p q ≤ (z*z)^n * test c d n p q := by
  let M := 1 + ∑ i, b i
  have hM : 1 ≤ M := Nat.le_add_right _ _
  have hMb (i : I) : b i ≤ M :=
    (single_le_sum (f := b) (fun _ _ => Nat.zero_le _) (mem_univ i)).trans (Nat.le_add_left _ _)
  have hz' : 0 < z := by linarith
  obtain ⟨K,hK⟩ := exists_nat_gt (1/(z-1))
  have hK' := (div_lt_iff₀ (sub_pos.mpr hz)).mp hK
  have kp : 0 < (K:ℝ) := (one_div_pos.mpr (sub_pos.mpr hz)).trans hK
  have kp' := Nat.cast_pos.mp kp
  have all : ∀ᶠ n : ℕ in atTop, ∀ l ∈ range (K*M+1),
      test a b n (((K+l:ℕ):ℝ)^n) (K^n) ≤ z^n * test c d n (((K+l:ℕ):ℝ)^n) (K^n) := by
    refine (Finset.eventually_all _).mpr fun l _ => ?_
    have kl : 0 < K+l := by omega
    exact atPoint a b c d hc hd kl kp' hz
      ((comparison a b c d ha hb hc hd).mp h _ _ kl kp')
  filter_upwards [all] with n hn
  intro p q hq hp
  let u := min p (q * (M:ℝ)^n)
  have hu : q ≤ u := le_min hp (le_mul_of_one_le_right hq.le
    (one_le_pow₀ (by exact_mod_cast hM)))
  obtain ⟨l,hl,lo,hi⟩ := grid n K M hq hu (min_le_right _ _) hz (by linarith)
  let x := ((K+l:ℕ):ℝ)^n
  let y := (K:ℝ)^n
  have hy : 0 < y := pow_pos kp _
  have hx : q*x ≤ (z^n*y)*p := by
    refine hi.trans ?_
    rw [mul_assoc, mul_comm y p]
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
      (min_le_left _ _) hy.le) (pow_nonneg hz'.le n)
  have hq' : q*y ≤ (z^n*y)*q := by
    rw [mul_assoc, mul_comm y q]
    exact le_mul_of_one_le_left (by positivity) (one_le_pow₀ hz.le)
  rw [← clip a b ha M hMb n p q hq.le]
  apply le_of_mul_le_mul_left _ hy
  calc
    y * test a b n u q = test a b n (u*y) (q*y) := by
      rw [← hom _ _ _ _ _ hy.le, mul_comm y u, mul_comm y q]
    _ ≤ test a b n (q*x) (q*y) := mono _ _ _ lo le_rfl
    _ = q * test a b n x y := hom _ _ _ _ _ hq.le
    _ ≤ q * (z^n * test c d n x y) := mul_le_mul_of_nonneg_left (hn l hl) hq.le
    _ = z^n * test c d n (q*x) (q*y) := by rw [hom _ _ _ _ _ hq.le, mul_left_comm]
    _ ≤ z^n * test c d n ((z^n*y)*p) ((z^n*y)*q) :=
      mul_le_mul_of_nonneg_left (mono _ _ _ hx hq') (by positivity)
    _ = y * ((z*z)^n * test c d n p q) := by
      rw [hom _ _ _ _ _ (by positivity), mul_pow]
      ring

theorem uniform {I J : Type} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
    (a b : I → ℕ) (c d : J → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j) :
    (∀ t ∈ Set.Icc (0 : ℝ) 1, price a b t ≤ price c d t) ↔
    ∀ E : ℝ, 1 < E → ∀ᶠ n : ℕ in atTop, ∀ p q : ℝ, 0 < p → 0 < q →
      test a b n p q ≤ E^n * test c d n p q := by
  constructor
  · intro h E hE
    have ep : 0 ≤ E := by linarith
    have he : 1 < √E := by nlinarith [sq_sqrt ep, Real.sqrt_nonneg E]
    have flip {U : Type} [Fintype U] (x y : U → ℕ) (t : ℝ) :
        price y x t = price x y (1-t) := by
      unfold price weight
      refine sum_congr rfl fun i _ => ?_
      congr 1
      ring
    have hr (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) : price b a t ≤ price d c t := by
      rw [flip a b, flip c d]
      exact h _ ⟨sub_nonneg.mpr ht.2, sub_le_self _ ht.1⟩
    filter_upwards [oneSide a b c d ha hb hc hd h he, oneSide b a d c hb ha hd hc hr he]
      with n hl hr'
    rw [Real.mul_self_sqrt ep] at hl hr'
    intro p q hp hq
    rcases le_total q p with l | l
    · exact hl _ _ hq l
    · simpa only [test, min_comm] using hr' q p hp l
  · intro h
    apply (comparison a b c d ha hb hc hd).mpr
    intro p q hp hq
    obtain ⟨r,_,hr⟩ := roots a b ha hb hp hq
    obtain ⟨s,hs,hs'⟩ := roots c d hc hd hp hq
    refine ⟨r,s,hr,hs',le_of_forall_gt_imp_ge_of_dense fun y hy => ?_⟩
    let E := y / s
    have he : 1 < E := (one_lt_div hs).mpr hy
    have ep : 0 ≤ E := by linarith
    rw [show y = E*s from (div_mul_cancel₀ y hs.ne').symm]
    unfold Rate at hr hs'
    apply le_of_tendsto_of_tendsto hr (hs'.const_mul E)
    filter_upwards [h E he, eventually_gt_atTop 0] with n hn hn'
    have v := hn ((p:ℝ)^n) ((q:ℝ)^n) (pow_pos (Nat.cast_pos.mpr hp) _)
      (pow_pos (Nat.cast_pos.mpr hq) _)
    rw [fixed, fixed] at v
    have w := Real.rpow_le_rpow (Nat.cast_nonneg _) v
      (inv_nonneg.mpr (Nat.cast_nonneg (α := ℝ) n))
    rw [Real.mul_rpow (pow_nonneg ep n) (Nat.cast_nonneg _),
      Real.pow_rpow_inv_natCast ep hn'.ne'] at w
    simpa only [one_div] using w

end PathUniform
