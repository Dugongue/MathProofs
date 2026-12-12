import Mathproof.TensorGeometry.JointCapacity

/-!
# Unbounded amplification with equal endpoint dimensions

In addition to having identical standalone rates, a path sum and its
reflection can agree in all three site dimensions and still exhibit
arbitrarily large amplification when paired. No wire has dimension zero.

For a parameter k, take k^5 blocks of dimensions (k^10,1), and one
block of dimensions (1,k^15-k^5+1). The last block balances the endpoints.
At t = 2/5 the standalone price is at most 2 k^9. Every placement for
the product with its reflection costs at least k^20 in spectral value.
-/

namespace BalancedActivation

open PathTilt PathCapacity JointCapacity Real

variable {I : Type} [Fintype I] [Nonempty I]

omit [Nonempty I] in
private theorem reflect (a b : I → ℕ) (s : ℝ) :
    price b a s = price a b (1-s) := by
  unfold price weight
  refine Finset.sum_congr rfl fun i _ => ?_
  congr 1
  ring

private theorem joint (a b : I → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (A B : ℝ) (hA : price a b (2/5) ≤ A)
    (hB : ∀ t, B ≤ price a b t * price a b (1-t)) :
    ∃ r u, Rate a b r ∧ Rate b a r ∧ Rate (wires a b) (wires b a) u ∧
      0 < r ∧ r ≤ A ∧ B ≤ u := by
  obtain ⟨x, hx, best, rx⟩ := placement_formula a b ha hb
  obtain ⟨y, hy, best', ry⟩ := placement_formula b a hb ha
  obtain ⟨z, _, _, rz⟩ := placement_formula (wires a b) (wires b a)
    (fun p => Nat.mul_pos (ha _) (hb _)) (fun p => Nat.mul_pos (hb _) (ha _))
  have eq : price b a y = price a b x := by
    refine le_antisymm ?_ ?_
    · have h := best' (1-x) ⟨sub_nonneg.mpr hx.2, sub_le_self _ hx.1⟩
      rwa [reflect a b (1-x), sub_sub_cancel] at h
    · rw [reflect a b y]
      exact best _ ⟨sub_nonneg.mpr hy.2, sub_le_self _ hy.1⟩
  rw [eq] at ry
  rw [product_price a b b a ha hb hb ha, reflect a b z] at rz
  exact ⟨_, _, rx, ry, rz, Finset.sum_pos (fun _ _ => exp_pos _) Finset.univ_nonempty,
    (best (2/5) (by constructor <;> norm_num)).trans hA, hB z⟩

set_option maxHeartbeats 900000 in
theorem unbounded_gain (M : ℕ) :
    ∃ (I : Type) (_ : Fintype I) (_ : Nonempty I) (a b : I → ℕ) (r u : ℝ),
      (∀ i, 0 < a i) ∧ (∀ i, 0 < b i) ∧ (∑ i, a i) = (∑ i, b i) ∧
      (∑ i, a i * b i) = (∑ i, b i * a i) ∧
      Rate a b r ∧ Rate b a r ∧ Rate (wires a b) (wires b a) u ∧
      0 < r ∧ (M : ℝ) * r^2 < u := by
  let k := 4*M+2
  have hk : 1 ≤ k := by unfold k; omega
  have hk' : (0 : ℝ) < k := Nat.cast_pos.mpr hk
  have h5 : k^5 ≤ k^15 := Nat.pow_le_pow_right hk (by decide)
  have hm : 1 ≤ k^5 := one_le_pow₀ hk
  let l := k^15-k^5+1
  have hl : 0 < l := by unfold l; omega
  have hl' : (0 : ℝ) < l := Nat.cast_pos.mpr hl
  let T := Option (Fin (k^5))
  let a : T → ℕ := fun i => Option.elim i 1 (fun _ => k^10)
  let b : T → ℕ := fun i => Option.elim i l (fun _ => 1)
  have ha (i : T) : 0 < a i := by
    cases i
    · exact Nat.one_pos
    · exact pow_pos hk _
  have hb (i : T) : 0 < b i := by
    cases i
    · exact hl
    · exact Nat.one_pos
  have hs : (∑ i, a i) = (∑ i, b i) := by
    rw [Fintype.sum_option, Fintype.sum_option]
    change 1 + (∑ _i : Fin (k^5), k^10) = l + ∑ _i : Fin (k^5), (1 : ℕ)
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul, mul_one]
    rw [← pow_add]
    change 1 + k^15 = l + k^5
    unfold l
    omega
  have formula (t : ℝ) : price a b t =
      exp ((1-t) * log l) + (k : ℝ)^5 * exp (t * log ((k : ℝ)^10)) := by
    unfold price
    rw [Fintype.sum_option]
    simp [weight, a, b, Option.elim]
  have up : price a b (2/5) ≤ 2 * (k : ℝ)^9 := by
    rw [formula]
    have bound : (l : ℝ) ≤ (k : ℝ)^15 := by
      exact_mod_cast (show l ≤ k^15 by unfold l; omega)
    have left : exp ((1-2/5)*log l) ≤ (k : ℝ)^9 := by
      rw [← exp_log (pow_pos hk' 9), exp_le_exp, log_pow]
      have g := log_le_log hl' bound
      rw [log_pow] at g
      norm_num at g ⊢
      linarith
    have right : exp (2/5 * log ((k : ℝ)^10)) = (k : ℝ)^4 := by
      rw [← exp_log (pow_pos hk' 4), log_pow, log_pow]
      congr 1
      norm_num
      ring
    rw [right, ← pow_add]
    linarith
  have lower (t : ℝ) : (k : ℝ)^20 ≤ price a b t * price a b (1-t) := by
    have h (s : ℝ) : (k : ℝ)^5 * exp (s * log ((k : ℝ)^10)) ≤ price a b s := by
      rw [formula]
      exact le_add_of_nonneg_left (exp_pos _).le
    refine le_trans ?_ (mul_le_mul (h t) (h (1-t)) (by positivity)
      ((show 0 ≤ (k : ℝ)^5 * exp (t * log ((k : ℝ)^10)) by positivity).trans (h t)))
    rw [mul_mul_mul_comm, ← exp_add, ← add_mul, show t+(1-t)=1 by ring, one_mul,
      exp_log (pow_pos hk' 10)]
    exact le_of_eq (by ring)
  obtain ⟨r,u,hr,hr',hu,hpos,hra,hub⟩ := joint a b ha hb _ _ up lower
  refine ⟨T, inferInstance, inferInstance, a, b, r, u, ha, hb, hs,
    Finset.sum_congr rfl (fun _ _ => mul_comm _ _), hr, hr', hu, hpos, ?_⟩
  have hkM : 4*(M : ℝ) < (k : ℝ) := by exact_mod_cast (show 4*M < k by unfold k; omega)
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hk
  calc
    _ ≤ (M : ℝ) * (2*(k : ℝ)^9)^2 :=
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hpos.le hra _) (Nat.cast_nonneg _)
    _ = (4*(M : ℝ)) * (k : ℝ)^18 := by ring
    _ < (k : ℝ)^2 * (k : ℝ)^18 :=
      mul_lt_mul_of_pos_right (by nlinarith) (by positivity)
    _ = (k : ℝ)^20 := by ring
    _ ≤ _ := hub

end BalancedActivation
