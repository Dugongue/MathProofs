import Mathproof.ProbeSynthesisCatalyst
import Mathproof.ProbeSynthesisLimit

/-!
# A minimax formula for one-copy comparison with finite catalysts

The infimum over all finite auxiliary sums of the worst one-copy cost
is the maximum of the placement ratio. No claim of attainment by a
finite auxiliary sum is needed. An arbitrary uniform comparison persists
under every additional tensor factor. On the placement side, every
auxiliary factor cancels.
-/

namespace CatalystDuality

open Real Finset PathTilt PathProbes JointCapacity PathUniform

open Filter

variable {I J K : Type} [Fintype I] [Fintype J] [Fintype K]

private lemma one (a b : I → ℕ) (p q : ℝ) :
    test a b 1 p q = ∑ i, min (p * a i) (q * b i) := by
  unfold test dims
  rw [← Equiv.sum_comp (Fin.consEquiv (fun (_ : Fin (0+1)) => I)), Fintype.sum_prod_type]
  simp [Fin.consEquiv]

private lemma expand (a b : I → ℕ) (x y : K → ℕ) (p q : ℝ) :
    test (wires a x) (wires b y) 1 p q =
      ∑ k, test a b 1 (p * x k) (q * y k) := by
  rw [one, Fintype.sum_prod_type, sum_comm]
  simp only [one, wires, Nat.cast_mul, ← mul_assoc]
  refine sum_congr rfl fun k _ => sum_congr rfl fun i _ => ?_
  rw [mul_right_comm p, mul_right_comm q]

private lemma lower [Nonempty I] (a b : I → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    {p q : ℝ} (hp : 0 < p) (hq : 0 < q) :
    min p q ≤ test a b 1 p q := by
  rw [one]
  obtain ⟨i⟩ := ‹Nonempty I›
  have h : min p q ≤ min (p * (a i:ℝ)) (q * (b i:ℝ)) :=
    min_le_min (le_mul_of_one_le_right hp.le (by exact_mod_cast ha i))
      (le_mul_of_one_le_right hq.le (by exact_mod_cast hb i))
  exact h.trans (single_le_sum (f := fun j => min (p * (a j:ℝ)) (q * (b j:ℝ)))
    (fun _ _ => le_min (by positivity) (by positivity)) (mem_univ i))

private lemma upper (a b : I → ℕ) {p q : ℝ} (hp : 0 < p) (hq : 0 < q) :
    test a b 1 p q ≤ (∑ i, ((a i : ℝ) + b i)) * min p q := by
  rw [one, sum_mul]
  apply sum_le_sum
  intro i _
  rcases le_total p q with h | h
  · rw [min_eq_left h, mul_comm _ p]
    exact (min_le_left _ _).trans (mul_le_mul_of_nonneg_left
      (le_add_of_nonneg_right (Nat.cast_nonneg _)) hp.le)
  · rw [min_eq_right h, mul_comm _ q]
    exact (min_le_right _ _).trans (mul_le_mul_of_nonneg_left
      (le_add_of_nonneg_left (Nat.cast_nonneg _)) hq.le)

private def ratios (a b : I → ℕ) (c d : J → ℕ) :=
  {r : ℝ | ∃ p q : ℝ, 0 < p ∧ 0 < q ∧ r = test a b 1 p q / test c d 1 p q}

private lemma worst [Nonempty J] (a b : I → ℕ) (c d : J → ℕ)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j) (r : ℝ) :
    sSup (ratios a b c d) ≤ r ↔
    ∀ p q : ℝ, 0 < p → 0 < q → test a b 1 p q ≤ r * test c d 1 p q := by
  have pos (p q : ℝ) (hp : 0 < p) (hq : 0 < q) :=
    (lt_min hp hq).trans_le (lower c d hc hd hp hq)
  have bdd : BddAbove (ratios a b c d) := by
    refine ⟨∑ i, ((a i:ℝ) + b i), ?_⟩
    rintro _ ⟨p,q,hp,hq,rfl⟩
    apply (div_le_iff₀ (pos p q hp hq)).mpr
    exact (upper a b hp hq).trans (mul_le_mul_of_nonneg_left (lower c d hc hd hp hq)
      (sum_nonneg fun _ _ => by positivity))
  constructor
  · intro h p q hp hq
    exact (div_le_iff₀ (pos p q hp hq)).mp
      ((le_csSup bdd ⟨p, q, hp, hq, rfl⟩).trans h)
  · intro h
    apply csSup_le (show (ratios a b c d).Nonempty from ⟨_, 1, 1, one_pos, one_pos, rfl⟩)
    rintro _ ⟨p,q,hp,hq,rfl⟩
    exact (div_le_iff₀ (pos p q hp hq)).mpr (h p q hp hq)

/-- Every uniform bound on all one-copy probes bounds the entire price ratio. -/
theorem comparison [Nonempty I] [Nonempty J] (a b : I → ℕ) (c d : J → ℕ)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j)
    (r : ℝ) (h : ∀ p q : ℝ, 0 < p → 0 < q → test a b 1 p q ≤ r * test c d 1 p q) :
    ∀ t ∈ Set.Icc (0 : ℝ) 1, price a b t / price c d t ≤ r := by
  obtain ⟨U,f,x,y,ne,hx,hy,H⟩ := CatalystLimit.universal_limit
  obtain ⟨s,_,hs,lim⟩ := H a b c d ha hb hc hd
  intro t ht
  apply (hs t ht).trans
  apply le_of_tendsto lim
  apply Eventually.of_forall
  intro n
  let inst := f n
  let inh := ne n
  apply (worst _ _ (wires c (x n)) (wires d (y n))
    (fun j => Nat.mul_pos (hc j.1) (hx n j.2))
    (fun j => Nat.mul_pos (hd j.1) (hy n j.2)) r).mpr
  intro p q hp hq
  rw [expand, expand, mul_sum]
  exact sum_le_sum fun k _ => h _ _
    (mul_pos hp (Nat.cast_pos.mpr (hx n k))) (mul_pos hq (Nat.cast_pos.mpr (hy n k)))

/-- The dual maximum is attained. The primal value is an infimum over
uniform one-copy comparison factors with arbitrary finite catalysts. -/
theorem minimax {I J : Type} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
    (a b : I → ℕ) (c d : J → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j) :
    ∃ t ∈ Set.Icc (0 : ℝ) 1,
      (∀ s ∈ Set.Icc (0 : ℝ) 1, price a b s / price c d s ≤ price a b t / price c d t) ∧
      IsGLB {r : ℝ | ∃ (K : Type) (_ : Fintype K) (_ : Nonempty K) (x y : K → ℕ),
        (∀ k, 0 < x k) ∧ (∀ k, 0 < y k) ∧
        ∀ p q : ℝ, 0 < p → 0 < q →
          test (wires a x) (wires b y) 1 p q ≤ r * test (wires c x) (wires d y) 1 p q}
        (price a b t / price c d t) := by
  obtain ⟨U,f,x,y,ne,hx,hy,H⟩ := CatalystLimit.universal_limit
  obtain ⟨t,ht,hm,lim⟩ := H a b c d ha hb hc hd
  refine ⟨t,ht,hm,?_,?_⟩
  · rintro r ⟨K,fk,nk,u,v,hu,hv,hr⟩
    have h := comparison (wires a u) (wires b v) (wires c u) (wires d v)
      (fun _ => Nat.mul_pos (ha _) (hu _)) (fun _ => Nat.mul_pos (hb _) (hv _))
      (fun _ => Nat.mul_pos (hc _) (hu _)) (fun _ => Nat.mul_pos (hd _) (hv _))
      r hr t ht
    have pos : 0 < price u v t := sum_pos (fun _ _ => Real.exp_pos _) univ_nonempty
    rw [product_price a b u v ha hb hu hv, product_price c d u v hc hd hu hv,
      mul_div_mul_right _ _ pos.ne'] at h
    exact h
  · intro r hr
    apply ge_of_tendsto lim
    apply Eventually.of_forall
    intro n
    let inst := f n
    let inh := ne n
    apply hr
    refine ⟨_, f n, ne n, x n, y n, hx n, hy n, ?_⟩
    exact (worst (wires a (x n)) (wires b (y n)) (wires c (x n)) (wires d (y n))
      (fun j => Nat.mul_pos (hc j.1) (hx n j.2))
      (fun j => Nat.mul_pos (hd j.1) (hy n j.2)) _).mp le_rfl

end CatalystDuality
