import Mathproof.ProbeSynthesisRigidity
import Mathproof.TensorGeometry.PathRecovery

/-!
# Cancellation at an interior placement

Suppose two placement curves agree at one interior point after
rescaling by a real factor. If the same factor gives a one-sided
comparison after adding a finite catalyst, then already without the
catalyst the entire one-copy responses agree up to that factor.

The integral transform gives proportionality of prices. Clearing
the ratio of total dimensions then permits exact recovery of the
mass of every dimension ratio.
-/

namespace CatalystCancellation

open Real Finset PathTilt JointCapacity PathUniform PathProbes PathRecovery

variable {I J : Type} [Fintype I] [Fintype J]

private lemma one (a b : I → ℕ) (p q : ℝ) :
    test a b 1 p q = ∑ i, min (p * a i) (q * b i) := by
  unfold test dims
  rw [← Equiv.sum_comp (Fin.consEquiv (fun (_ : Fin (0+1)) => I)), Fintype.sum_prod_type]
  simp [Fin.consEquiv]

private lemma grouped (a b : I → ℕ) (hb : ∀ i, 0 < b i)
    (S : Finset ℝ) (hS : ∀ i, ratio a b i ∈ S) (p q : ℝ) :
    test a b 1 p q = ∑ z ∈ S, mass a b z * min (p * z) q := by
  simp only [one, mass, Nat.cast_sum, Nat.cast_ite, Nat.cast_zero, sum_mul, ite_mul, zero_mul]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_ite_eq (s := S), if_pos (hS i), mul_min_of_nonneg _ _ (Nat.cast_nonneg _),
    ratio, mul_left_comm (b i:ℝ), mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr (hb i).ne'),
    mul_comm (b i:ℝ)]

private lemma exact_recovery [Nonempty I] [Nonempty J] (a b : I → ℕ) (c d : J → ℕ)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j)
    (h : ∀ s ∈ Set.Icc (0:ℝ) 1, price a b s = price c d s)
    (p q : ℝ) : test a b 1 p q = test c d 1 p q := by
  have hm : ∀ z, mass a b z = mass c d z := by
    apply (recovery a b c d ha hb hc hd).mp
    intro u v hu hv
    obtain ⟨x,y,hx,hy,le⟩ := (comparison a b c d ha hb hc hd).mp
      (fun s hs => (h s hs).le) u v hu hv
    obtain ⟨y',x',hy',hx',ge⟩ := (comparison c d a b hc hd ha hb).mp
      (fun s hs => (h s hs).ge) u v hu hv
    rw [tendsto_nhds_unique hy' hy, tendsto_nhds_unique hx' hx] at ge
    exact ⟨x,hx,(le_antisymm le ge).symm ▸ hy⟩
  let S := univ.image (ratio a b) ∪ univ.image (ratio c d)
  have l (i : I) : ratio a b i ∈ S := mem_union_left _ (mem_image_of_mem _ (mem_univ i))
  have r (j : J) : ratio c d j ∈ S := mem_union_right _ (mem_image_of_mem _ (mem_univ j))
  rw [grouped a b hb S l, grouped c d hd S r]
  simp only [hm]

private lemma endpoint (a b : I → ℕ) (hb : ∀ i, 0 < b i) :
    price a b 0 = ((∑ i, b i : ℕ) : ℝ) := by
  simp only [price, weight, zero_mul, sub_zero, one_mul, zero_add, Nat.cast_sum]
  exact sum_congr rfl fun i _ => exp_log (Nat.cast_pos.mpr (hb i))

private lemma scale_test (a b : I → ℕ) (m : ℕ) (p q : ℝ) :
    test (scale m a) (scale m b) 1 p q = m * test a b 1 p q := by
  rw [one, one, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_min_of_nonneg _ _ (Nat.cast_nonneg _)]
  simp only [scale, Nat.cast_mul]
  rw [mul_left_comm p, mul_left_comm q]

/-- Proportional prices throughout the interior determine all one-copy responses. -/
theorem proportional [Nonempty I] [Nonempty J] (a b : I → ℕ) (c d : J → ℕ)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j) (r : ℝ)
    (H : ∀ s ∈ Set.Ioo (0:ℝ) 1, price a b s = r * price c d s)
    (p q : ℝ) : test a b 1 p q = r * test c d 1 p q := by
  have hc₁ : Continuous (fun s => price a b s) := by unfold price weight; fun_prop
  have hc₂ : Continuous (fun s => r * price c d s) := by unfold price weight; fun_prop
  have h : ∀ s ∈ Set.Icc (0:ℝ) 1, price a b s = r * price c d s := by
    rw [← closure_Ioo zero_ne_one]
    exact fun _ hs => closure_minimal (fun s hs => H s hs) (isClosed_eq hc₁ hc₂) hs
  let m := ∑ i, b i
  let n := ∑ j, d j
  have hm : 0 < m := sum_pos (fun i _ => hb i) univ_nonempty
  have hn : 0 < n := sum_pos (fun j _ => hd j) univ_nonempty
  have eq : (m:ℝ) = r * n := by
    simpa only [endpoint a b hb, endpoint c d hd] using h 0 ⟨le_rfl,zero_le_one⟩
  have he (s : ℝ) (hs : s ∈ Set.Icc (0:ℝ) 1) :
      price (scale n a) (scale n b) s = price (scale m c) (scale m d) s := by
    rw [scaled_price a b ha hb hn hn, scaled_price c d hc hd hm hm, sub_self, sub_self,
      zero_mul, exp_zero, one_mul, one_mul, eq, h s hs]
    ring
  have e := exact_recovery (scale n a) (scale n b) (scale m c) (scale m d)
    (fun i => Nat.mul_pos hn (ha i)) (fun i => Nat.mul_pos hn (hb i))
    (fun j => Nat.mul_pos hm (hc j)) (fun j => Nat.mul_pos hm (hd j)) he p q
  rw [scale_test, scale_test, eq, mul_comm r (n:ℝ), mul_assoc] at e
  exact mul_left_cancel₀ (Nat.cast_ne_zero.mpr hn.ne') e

private lemma unit_wire (a b : I → ℕ) (p q : ℝ) :
    test (wires a (fun _ : Unit => 1)) (wires b (fun _ : Unit => 1)) 1 p q =
      test a b 1 p q := by
  rw [one, one, Fintype.sum_prod_type]
  simp [wires]

/-- At interior contact, a catalytic inequality is equivalent to
uncatalyzed equality on every probe. -/
theorem cancel_at_contact {I J : Type} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
    (a b : I → ℕ) (c d : J → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j)
    (r t : ℝ) (ht : t ∈ Set.Ioo (0:ℝ) 1) (touch : price a b t = r * price c d t) :
    (∃ (K : Type) (_ : Fintype K) (_ : Nonempty K) (x y : K → ℕ),
        (∀ k, 0 < x k) ∧ (∀ k, 0 < y k) ∧
        ∀ p q : ℝ, 0 < p → 0 < q →
          test (wires a x) (wires b y) 1 p q ≤ r * test (wires c x) (wires d y) 1 p q) ↔
      ∀ p q : ℝ, test a b 1 p q = r * test c d 1 p q := by
  constructor
  · rintro ⟨K,fk,nk,x,y,hx,hy,H⟩
    have h (s : ℝ) : price (wires a x) (wires b y) s =
        r * price (wires c x) (wires d y) s ↔ price a b s = r * price c d s := by
      have pos : 0 < price x y s := sum_pos (fun _ _ => exp_pos _) univ_nonempty
      rw [product_price a b x y ha hb hx hy, product_price c d x y hc hd hx hy,
        ← mul_assoc, mul_left_inj' pos.ne']
    have e := CatalystRigidity.rigidity (wires a x) (wires b y) (wires c x) (wires d y)
      (fun _ => Nat.mul_pos (ha _) (hx _)) (fun _ => Nat.mul_pos (hb _) (hy _))
      (fun _ => Nat.mul_pos (hc _) (hx _)) (fun _ => Nat.mul_pos (hd _) (hy _))
      r H t ht ((h t).mpr touch)
    exact proportional a b c d ha hb hc hd r (fun s hs => (h s).mp (e s hs))
  · intro H
    refine ⟨Unit, inferInstance, inferInstance, fun _ => 1, fun _ => 1, fun _ => one_pos,
      fun _ => one_pos, fun p q _ _ => ?_⟩
    rw [unit_wire, unit_wire, H]

end CatalystCancellation
