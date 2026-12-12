import Mathproof.ProbeSynthesisDuality
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# Interior rigidity of finite catalytic comparison

Integrating the one-copy response over logarithmic probes with
density exp(-t z) recovers the placement price up to a fixed factor.
For 0 < t < 1 the density is everywhere positive. A pointwise
comparison attaining equality in one such integral must therefore
give equality in every interior placement.

Consequently, if a nonconstant placement ratio has an interior
global maximizer, exactly the factors strictly above its maximum
are feasible with finite catalysts.
-/

namespace CatalystRigidity

open Real Finset PathTilt JointCapacity PathUniform MeasureTheory

variable {I J : Type} [Fintype I] [Fintype J]

private noncomputable def kernel (a b : ℕ) (t z : ℝ) :=
  exp (-t*z) * min (exp z * a) (b:ℝ)

private noncomputable def factor (t : ℝ) := 1 / (1-t) + 1 / t

private lemma atom {a b : ℕ} (ha : 0 < a) (hb : 0 < b) (t : ℝ)
    (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    Integrable (kernel a b t) ∧
    (∫ z, kernel a b t z) = factor t * exp (t * log a + (1-t) * log b) := by
  let u := log (b:ℝ) - log (a:ℝ)
  have ap : 0 < (a:ℝ) := Nat.cast_pos.mpr ha
  have bp : 0 < (b:ℝ) := Nat.cast_pos.mpr hb
  have L : Set.EqOn (kernel a b t) (fun z => exp ((1-t)*z) * a) (Set.Iic u) := by
    intro z hz
    have h : exp z * a ≤ (b:ℝ) := by
      rw [← log_le_log_iff (mul_pos (exp_pos _) ap) bp, log_mul (exp_pos _).ne' ap.ne', log_exp]
      exact le_sub_iff_add_le.mp hz
    rw [kernel, min_eq_left h, ← mul_assoc, ← exp_add, show -t*z+z = (1-t)*z by ring]
  have R : Set.EqOn (kernel a b t) (fun z => exp (-t*z) * b) (Set.Ioi u) := by
    intro z hz
    have h : (b:ℝ) ≤ exp z * a := by
      rw [← log_le_log_iff bp (mul_pos (exp_pos _) ap), log_mul (exp_pos _).ne' ap.ne', log_exp]
      exact sub_le_iff_le_add.mp (le_of_lt hz)
    rw [kernel, min_eq_right h]
  have h₁ := sub_pos.mpr ht.2
  have h₂ := neg_neg_of_pos ht.1
  have il := IntegrableOn.congr_fun ((integrableOn_exp_mul_Iic h₁ u).mul_const (a:ℝ)) L.symm measurableSet_Iic
  have ir := IntegrableOn.congr_fun ((integrableOn_exp_mul_Ioi h₂ u).mul_const (b:ℝ)) R.symm measurableSet_Ioi
  have un : Set.Iic u ∪ Set.Ioi u = Set.univ := Set.Iic_union_Ioi
  constructor
  · have integr := il.union ir
    rwa [un, integrableOn_univ] at integr
  · rw [← setIntegral_univ, ← un, setIntegral_union (Set.Iic_disjoint_Ioi le_rfl) measurableSet_Ioi il ir,
      setIntegral_congr_fun measurableSet_Iic L, setIntegral_congr_fun measurableSet_Ioi R,
      integral_mul_const, integral_mul_const, integral_exp_mul_Iic h₁, integral_exp_mul_Ioi h₂]
    have e₁ : exp ((1-t)*u) * a = exp (t * log a + (1-t) * log b) := by
      conv_lhs => rhs; rw [← exp_log ap]
      rw [← exp_add]
      congr 1
      unfold u
      ring
    have e₂ : exp (-t*u) * b = exp (t * log a + (1-t) * log b) := by
      conv_lhs => rhs; rw [← exp_log bp]
      rw [← exp_add]
      congr 1
      unfold u
      ring
    rw [neg_div_neg_eq, div_mul_eq_mul_div, div_mul_eq_mul_div, e₁, e₂, factor]
    ring

private noncomputable def response (a b : I → ℕ) (t z : ℝ) :=
  exp (-t*z) * test a b 1 (exp z) 1

private lemma expansion (a b : I → ℕ) (t z : ℝ) :
    response a b t z = ∑ i, kernel (a i) (b i) t z := by
  unfold response test dims
  rw [← Equiv.sum_comp (Fin.consEquiv (fun (_ : Fin (0+1)) => I)), Fintype.sum_prod_type,
    mul_sum]
  simp [Fin.consEquiv, kernel]

private lemma cont (a b : I → ℕ) (t : ℝ) : Continuous (response a b t) := by
  change Continuous fun z => response a b t z
  simp only [expansion, kernel]
  fun_prop

/-- A positive integral transform takes the one-copy tests to the
interior placement curve. -/
theorem transform (a b : I → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (t : ℝ) (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    Integrable (fun z => exp (-t*z) * test a b 1 (exp z) 1) ∧
    (∫ z, exp (-t*z) * test a b 1 (exp z) 1) =
      (1 / (1-t) + 1 / t) * price a b t := by
  change Integrable (fun z => response a b t z) ∧ (∫ z, response a b t z) = factor t * price a b t
  simp only [expansion]
  have h (i : I) (_ : i ∈ univ) := (atom (ha i) (hb i) t ht).1
  refine ⟨integrable_finsetSum _ h, ?_⟩
  rw [integral_finsetSum _ h, price, mul_sum]
  exact sum_congr rfl fun i _ => (atom (ha i) (hb i) t ht).2

/-- Touching the bound at one interior placement forces equality
throughout the interior. -/
theorem rigidity (a b : I → ℕ) (c d : J → ℕ)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j) (r : ℝ)
    (H : ∀ p q : ℝ, 0 < p → 0 < q → test a b 1 p q ≤ r * test c d 1 p q)
    (t : ℝ) (ht : t ∈ Set.Ioo (0:ℝ) 1) (he : price a b t = r * price c d t) :
    ∀ s ∈ Set.Ioo (0:ℝ) 1, price a b s = r * price c d s := by
  let G (z : ℝ) := r * response c d t z - response a b t z
  have nn : 0 ≤ G := by
    intro z
    change 0 ≤ r * response c d t z - response a b t z
    rw [sub_nonneg, response, response, mul_left_comm r]
    exact mul_le_mul_of_nonneg_left (H _ _ (exp_pos _) one_pos) (exp_pos _).le
  have gc : Continuous G := (continuous_const.mul (cont c d t)).sub (cont a b t)
  obtain ⟨ia, ea⟩ := transform a b ha hb t ht
  obtain ⟨ic, ec⟩ := transform c d hc hd t ht
  have gi : Integrable G := (ic.const_mul r).sub ia
  have gz : (∫ z, G z) = 0 := by
    unfold G response
    rw [integral_sub (ic.const_mul r) ia, integral_const_mul, ea, ec, he]
    ring
  have eq (z : ℝ) : test a b 1 (exp z) 1 = r * test c d 1 (exp z) 1 := by
    have h : G z = 0 := by
      by_contra k
      exact (integral_pos_of_integrable_nonneg_nonzero gc gi nn k).ne' gz
    unfold G response at h
    rw [sub_eq_zero, mul_left_comm r] at h
    exact (mul_left_cancel₀ (exp_pos _).ne' h).symm
  intro s hs
  have hpos : 0 < 1 / (1-s) + 1 / s :=
    add_pos (one_div_pos.mpr (sub_pos.mpr hs.2)) (one_div_pos.mpr hs.1)
  apply mul_left_cancel₀ hpos.ne'
  rw [← (transform a b ha hb s hs).2, mul_left_comm _ r, ← (transform c d hc hd s hs).2,
    ← integral_const_mul]
  exact integral_congr_ae (Filter.Eventually.of_forall fun z => by
    dsimp only
    rw [eq, mul_left_comm])

/-- For a nonconstant interior ratio with an interior maximum, the
minimax infimum cannot be attained by any finite catalyst. -/
theorem interior_optimum {I J : Type} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
    (a b : I → ℕ) (c d : J → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j)
    (t : ℝ) (ht : t ∈ Set.Ioo (0:ℝ) 1)
    (hmax : ∀ s ∈ Set.Icc (0:ℝ) 1, price a b s / price c d s ≤ price a b t / price c d t)
    (hvar : ∃ s ∈ Set.Ioo (0:ℝ) 1, price a b s / price c d s < price a b t / price c d t)
    (r : ℝ) :
    price a b t / price c d t < r ↔
      ∃ (K : Type) (_ : Fintype K) (_ : Nonempty K) (x y : K → ℕ),
        (∀ k, 0 < x k) ∧ (∀ k, 0 < y k) ∧
        ∀ p q : ℝ, 0 < p → 0 < q →
          test (wires a x) (wires b y) 1 p q ≤ r * test (wires c x) (wires d y) 1 p q := by
  obtain ⟨u,hu,hm,glb⟩ := CatalystDuality.minimax a b c d ha hb hc hd
  have eq := le_antisymm (hm t ⟨ht.1.le,ht.2.le⟩) (hmax u hu)
  rw [← eq] at glb
  constructor
  · intro hr
    by_contra! he
    apply hr.not_ge
    apply glb.2
    rintro l ⟨K,fk,nk,x,y,hx,hy,H⟩
    by_contra! hl
    obtain ⟨p,q,hp,hq,gt⟩ := he K fk nk x y hx hy
    have nn : 0 ≤ test (wires c x) (wires d y) 1 p q :=
      sum_nonneg fun _ _ => le_min (by positivity) (by positivity)
    exact gt.not_ge ((H p q hp hq).trans (mul_le_mul_of_nonneg_right hl.le nn))
  · rintro ⟨K,fk,nk,x,y,hx,hy,H⟩
    have le : price a b t / price c d t ≤ r := glb.1 ⟨K,fk,nk,x,y,hx,hy,H⟩
    refine le.lt_of_ne fun he => ?_
    have pc (s : ℝ) : 0 < price c d s := sum_pos (fun _ _ => exp_pos _) univ_nonempty
    have px (s : ℝ) : 0 < price x y s := sum_pos (fun _ _ => exp_pos _) univ_nonempty
    have h (s : ℝ) : price (wires a x) (wires b y) s =
        r * price (wires c x) (wires d y) s ↔ price a b s / price c d s = r := by
      rw [product_price a b x y ha hb hx hy, product_price c d x y hc hd hx hy,
        ← mul_assoc, mul_left_inj' (px s).ne', div_eq_iff (pc s).ne']
    have hh := rigidity (wires a x) (wires b y) (wires c x) (wires d y)
      (fun _ => Nat.mul_pos (ha _) (hx _)) (fun _ => Nat.mul_pos (hb _) (hy _))
      (fun _ => Nat.mul_pos (hc _) (hx _)) (fun _ => Nat.mul_pos (hd _) (hy _))
      r H t ht ((h t).mpr he)
    obtain ⟨s,hs,gap⟩ := hvar
    exact gap.ne (((h s).mp (hh s hs)).trans he.symm)

end CatalystRigidity
