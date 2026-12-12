import Mathproof.TensorGeometry.PathProbes

/-!
# An unbounded reversal between single-copy and asymptotic comparisons

The two systems have equal endpoint dimensions and equal asymptotic rates.
Every appended path weakly favors the second system asymptotically, yet
the first can extract arbitrarily many times as many labels in one copy.
The single-copy optimum is the sum of the block minima.
-/

namespace PathReversal

open Real PathTilt JointCapacity PathProbes

def single {I : Type} [Fintype I] (a b : I → ℕ) := ∑ i, min (a i) (b i)


private noncomputable def arm (m t : ℝ) := exp (2*t*log m)
private noncomputable def span (m t : ℝ) := arm m t + arm m (1-t)

private lemma prod (m t : ℝ) (hm : 0 < m) : arm m t * arm m (1-t) = m^2 := by
  unfold arm
  rw [← exp_add, show 2*t*log m + 2*(1-t)*log m = log m + log m by ring,
    exp_add, exp_log hm, sq]

private lemma bounds (m t : ℝ) (hm : 1 ≤ m) (ht : t ∈ Set.Icc (0 : ℝ) 1) :
    2*m ≤ span m t ∧ span m t ≤ m^2+1 := by
  have h := prod m t (by linarith)
  have lo (s : ℝ) (hs : 0 ≤ s) : 1 ≤ arm m s :=
    Real.one_le_exp_iff.mpr (mul_nonneg (by linarith) (log_nonneg hm))
  have h₁ := lo t ht.1
  have h₂ := lo (1-t) (sub_nonneg.mpr ht.2)
  unfold span
  constructor
  · nlinarith [sq_nonneg (arm m t - arm m (1-t))]
  · nlinarith [mul_nonneg (sub_nonneg.mpr h₁) (sub_nonneg.mpr h₂)]

private lemma midpoint (m : ℝ) (hm : 0 < m) : span m (1/2) = 2*m := by
  unfold span arm
  norm_num [exp_log hm]
  ring


private lemma F (k l : ℕ) (hk : 0 < k) (hl : 0 < l) (t : ℝ) :
    price ![k^4,1,l] ![1,k^4,l] t = span k t ^ 2 - 2*(k:ℝ)^2 + l := by
  have hp : 0 < (k : ℝ) := Nat.cast_pos.mpr hk
  have limb (s : ℝ) : exp (s * log ((k:ℝ)^4)) = arm k s ^ 2 := by
    unfold arm
    rw [log_pow, sq, ← exp_add]
    congr 1
    push_cast
    ring
  simp [-Real.log_pow, price, weight, Fin.sum_univ_succ, limb, show
    t * log l + (1-t) * log l = log l by ring, exp_log (Nat.cast_pos.mpr hl)]
  unfold span
  nlinarith [prod k t hp]

private lemma G (k b : ℕ) (hk : 0 < k) (hb : 0 < b) (t : ℝ) :
    price ![b*k^2,b] ![b,b*k^2] t = b * span k t := by
  have hp : 0 < (k : ℝ) := Nat.cast_pos.mpr hk
  have bp : 0 < (b : ℝ) := Nat.cast_pos.mpr hb
  simp [price, weight, Fin.sum_univ_succ, log_mul bp.ne' (pow_pos hp 2).ne', log_pow]
  unfold span arm
  conv_rhs => rw [mul_add]
  conv_rhs => lhs; lhs; rw [← exp_log bp]
  conv_rhs => rhs; lhs; rw [← exp_log bp]
  rw [← exp_add, ← exp_add]
  congr 2 <;> ring

set_option maxHeartbeats 1100000 in
theorem reversal (M : ℕ) :
    ∃ (a b : Fin 3 → ℕ) (c d : Fin 2 → ℕ) (r : ℝ),
      (∀ i, 0 < a i) ∧ (∀ i, 0 < b i) ∧ (∀ j, 0 < c j) ∧ (∀ j, 0 < d j) ∧
      (∑ i, a i) = (∑ j, c j) ∧ (∑ i, b i) = (∑ j, d j) ∧
      Rate a b r ∧ Rate c d r ∧ M * single c d < single a b ∧
      ∀ p q : ℕ, 0 < p → 0 < q → ∃ s t,
        Rate (scale p a) (scale q b) s ∧ Rate (scale p c) (scale q d) t ∧ s ≤ t := by
  let k := 2*M+2
  let l := 2*k*(k^2+k+1)
  let B := (k+1)^2
  let a : Fin 3 → ℕ := ![k^4,1,l]
  let b : Fin 3 → ℕ := ![1,k^4,l]
  let c : Fin 2 → ℕ := ![B*k^2,B]
  let d : Fin 2 → ℕ := ![B,B*k^2]
  have hk : 0 < k := by unfold k; omega
  have hl : 0 < l := by unfold l; positivity
  have hB : 0 < B := by unfold B; positivity
  have ha : ∀ i, 0 < a i := by simp [a, Fin.forall_fin_succ, hl, pow_pos hk]
  have hb : ∀ i, 0 < b i := by simp [b, Fin.forall_fin_succ, hl, pow_pos hk]
  have hc : ∀ i, 0 < c i := by simp [c, Fin.forall_fin_succ, hB, Nat.mul_pos hB (pow_pos hk 2)]
  have hd : ∀ i, 0 < d i := by simp [d, Fin.forall_fin_succ, hB, Nat.mul_pos hB (pow_pos hk 2)]
  have hk' : 1 ≤ (k : ℝ) := by exact_mod_cast hk
  have f (t : ℝ) : price a b t = span k t ^ 2 + 2*k*((k:ℝ)^2+1) := by
    rw [show price a b t = _ from F k l hk hl t]
    unfold l
    push_cast
    ring
  have g (t : ℝ) : price c d t = ((k:ℝ)+1)^2 * span k t := by
    rw [show price c d t = _ from G k B hk hB t]
    unfold B
    push_cast
    rfl
  have order (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) : price a b t ≤ price c d t := by
    obtain ⟨h₁,h₂⟩ := bounds k t hk' ht
    rw [f,g]
    nlinarith only [mul_nonneg (sub_nonneg.mpr h₁) (sub_nonneg.mpr h₂)]
  have mid := midpoint k (Nat.cast_pos.mpr hk)
  have eq : price a b (1/2) = price c d (1/2) := by rw [f,g,mid]; ring
  have opt (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) : price a b (1/2) ≤ price a b t := by
    rw [f, f, mid]
    nlinarith [(bounds k t hk' ht).1]
  obtain ⟨s,hs,ms,rs⟩ := PathCapacity.placement_formula a b ha hb
  obtain ⟨t,ht,mt,rt⟩ := PathCapacity.placement_formula c d hc hd
  have hh : (1/2 : ℝ) ∈ Set.Icc (0:ℝ) 1 := by constructor <;> norm_num
  rw [le_antisymm (ms _ hh) (opt s hs)] at rs
  rw [le_antisymm ((mt _ hh).trans_eq eq.symm) ((opt t ht).trans (order t ht))] at rt
  refine ⟨a,b,c,d,_,ha,hb,hc,hd,?_,?_,rs,rt,?_,(comparison a b c d ha hb hc hd).mp order⟩
  · simp [a,c,Fin.sum_univ_succ,l,B]
    ring
  · simp [b,d,Fin.sum_univ_succ,l,B]
    ring
  · have gap : M * (B + B) < l := by
      unfold l B k
      nlinarith [Nat.zero_le (M^3), Nat.zero_le (M^2)]
    have up : single c d ≤ B+B := by
      simp only [single, Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty, add_zero]
      exact Nat.add_le_add (min_le_right _ _) (min_le_left _ _)
    refine lt_of_le_of_lt (Nat.mul_le_mul_left M up) (gap.trans_le ?_)
    simp [single, a,b,Fin.sum_univ_succ]
    omega

end PathReversal
