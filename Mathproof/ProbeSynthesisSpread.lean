import Mathproof.ProbeSynthesisRigidity
import Mathlib.Algebra.QuadraticDiscriminant

/-!
# Growth of the placement spread of near-optimal catalysts

The transformed difference of two ordered one-copy responses satisfies
a midpoint log-convexity inequality. Under tensoring with a catalyst
that difference acquires exactly the catalyst's placement price as
a factor. Thus, as the comparison approaches equality at one interior
placement while the midpoint remains strictly separated, the product
of the two outer catalyst prices divided by the square of the middle
price tends to infinity.
-/

namespace CatalystSpread

open Real Finset Filter Topology PathTilt JointCapacity PathUniform MeasureTheory

variable {I J K : Type} [Fintype I] [Fintype J] [Fintype K]

noncomputable def slack (a b : I → ℕ) (c d : J → ℕ) (r t : ℝ) :=
  (1 / (1-t) + 1 / t) * (r * price c d t - price a b t)

private lemma midpoint {t u : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) (hu : u ∈ Set.Ioo (0:ℝ) 1) :
    (t+u)/2 ∈ Set.Ioo (0:ℝ) 1 :=
  ⟨by linarith [ht.1,hu.1], by linarith [ht.2,hu.2]⟩

private lemma positive [Nonempty I] (a b : I → ℕ) (t : ℝ) :
    0 < price a b t := sum_pos (fun _ _ => exp_pos _) univ_nonempty

/-- The transform of a nonnegative difference of responses is log-convex
at every midpoint. -/
theorem log_convex (a b : I → ℕ) (c d : J → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j) (r : ℝ)
    (H : ∀ p q : ℝ, 0 < p → 0 < q → test a b 1 p q ≤ r * test c d 1 p q)
    (t u : ℝ) (ht : t ∈ Set.Ioo (0:ℝ) 1) (hu : u ∈ Set.Ioo (0:ℝ) 1) :
    slack a b c d r ((t+u)/2) ^ 2 ≤ slack a b c d r t * slack a b c d r u := by
  let D (z : ℝ) := r * test c d 1 (exp z) 1 - test a b 1 (exp z) 1
  let F (s z : ℝ) := exp (-s*z) * D z
  have tr (s : ℝ) (hs : s ∈ Set.Ioo (0:ℝ) 1) :
      Integrable (F s) ∧ (∫ z, F s z) = slack a b c d r s := by
    obtain ⟨ia,ea⟩ := CatalystRigidity.transform a b ha hb s hs
    obtain ⟨ic,ec⟩ := CatalystRigidity.transform c d hc hd s hs
    have he : F s = fun z => r * (exp (-s*z) * test c d 1 (exp z) 1) -
        exp (-s*z) * test a b 1 (exp z) 1 := by
      funext z
      unfold F D
      ring
    rw [he]
    refine ⟨(ic.const_mul r).sub ia, ?_⟩
    rw [integral_sub (ic.const_mul r) ia, integral_const_mul, ea, ec, slack]
    ring
  let s := (t+u)/2
  obtain ⟨it,et⟩ := tr t ht
  obtain ⟨is',es⟩ := tr s (midpoint ht hu)
  obtain ⟨iu,eu⟩ := tr u hu
  have quad (v : ℝ) :
      0 ≤ slack a b c d r t * (v*v) + 2 * slack a b c d r s * v +
        slack a b c d r u := by
    have h (z : ℝ) : 0 ≤ (v*v) * F t z + (2*v) * F s z + F u z := by
      have base : 0 ≤ D z := sub_nonneg.mpr (H _ _ (exp_pos _) one_pos)
      have sqexp (w : ℝ) : exp (-w*z/2)^2 = exp (-w*z) := by
        rw [sq, ← exp_add]
        congr 1
        ring
      have cross : exp (-t*z/2) * exp (-u*z/2) = exp (-s*z) := by
        rw [← exp_add]
        congr 1
        unfold s
        ring
      rw [show (v*v) * F t z + (2*v) * F s z + F u z =
          (v * exp (-t*z/2) + exp (-u*z/2))^2 * D z by
        unfold F
        rw [← sqexp t, ← sqexp u, ← cross]
        ring]
      exact mul_nonneg (sq_nonneg _) base
    have hi : 0 ≤ ∫ z, (v*v) * F t z + (2*v) * F s z + F u z :=
      integral_nonneg h
    have sumint : Integrable (fun z => (v*v) * F t z + (2*v) * F s z) :=
      (it.const_mul (v*v)).add (is'.const_mul (2*v))
    rw [integral_add sumint iu,
      integral_add (it.const_mul (v*v)) (is'.const_mul (2*v)), integral_const_mul, integral_const_mul,
      et, es, eu] at hi
    linarith only [hi]
  have h := discrim_le_zero quad
  unfold discrim at h
  change slack a b c d r s ^ 2 ≤ _
  linarith only [h]

private lemma scale_slack (a b : I → ℕ) (c d : J → ℕ) (x y : K → ℕ)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j)
    (hx : ∀ k, 0 < x k) (hy : ∀ k, 0 < y k) (r t : ℝ) :
    slack (wires a x) (wires b y) (wires c x) (wires d y) r t =
      slack a b c d r t * price x y t := by
  rw [slack, slack, product_price a b x y ha hb hx hy, product_price c d x y hc hd hx hy]
  ring

/-- Every approximating family must have unbounded relative spread,
regardless of how its dimensions and number of summands vary. -/
theorem divergence {I J : Type} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
    (a b : I → ℕ) (c d : J → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j)
    (t u : ℝ) (ht : t ∈ Set.Ioo (0:ℝ) 1) (hu : u ∈ Set.Ioo (0:ℝ) 1)
    (gap : price a b ((t+u)/2) / price c d ((t+u)/2) < price a b t / price c d t)
    (K : ℕ → Type) [∀ n, Fintype (K n)] [∀ n, Nonempty (K n)]
    (x y : ∀ n, K n → ℕ) (hx : ∀ n i, 0 < x n i) (hy : ∀ n i, 0 < y n i)
    (r : ℕ → ℝ) (hr : Tendsto r atTop (𝓝 (price a b t / price c d t)))
    (H : ∀ n, ∀ p q : ℝ, 0 < p → 0 < q →
      test (wires a (x n)) (wires b (y n)) 1 p q ≤
        r n * test (wires c (x n)) (wires d (y n)) 1 p q) :
    Tendsto (fun n => price (x n) (y n) t * price (x n) (y n) u /
      price (x n) (y n) ((t+u)/2) ^ 2) atTop atTop := by
  let s := (t+u)/2
  let R := price a b t / price c d t
  let P (n : ℕ) := price (x n) (y n)
  let D (n : ℕ) := P n t * P n u / P n s ^ 2
  have dp (n : ℕ) : 0 < D n :=
    div_pos (mul_pos (positive _ _ _) (positive _ _ _)) (sq_pos_of_pos (positive _ _ _))
  have bound (n : ℕ) :
      slack a b c d (r n) s ^ 2 ≤
        slack a b c d (r n) t * slack a b c d (r n) u * D n := by
    have h := log_convex (wires a (x n)) (wires b (y n)) (wires c (x n)) (wires d (y n))
      (fun _ => Nat.mul_pos (ha _) (hx n _)) (fun _ => Nat.mul_pos (hb _) (hy n _))
      (fun _ => Nat.mul_pos (hc _) (hx n _)) (fun _ => Nat.mul_pos (hd _) (hy n _))
      (r n) (H n) t u ht hu
    simp only [scale_slack a b c d (x n) (y n) ha hb hc hd (hx n) (hy n)] at h
    unfold D P
    rw [← mul_div_assoc, le_div_iff₀ (sq_pos_of_pos (positive _ _ _))]
    unfold s
    linarith only [h]
  have lim (w : ℝ) :
      Tendsto (fun n => slack a b c d (r n) w) atTop (𝓝 (slack a b c d R w)) := by
    exact ((hr.mul_const _).sub_const _).const_mul _
  have zero : slack a b c d R t = 0 := by
    rw [slack, show R * price c d t = price a b t from
      div_mul_cancel₀ _ (positive c d t).ne', sub_self, mul_zero]
  have pos : 0 < slack a b c d R s := by
    have hs := midpoint ht hu
    apply mul_pos (add_pos (one_div_pos.mpr (sub_pos.mpr hs.2)) (one_div_pos.mpr hs.1))
    exact sub_pos.mpr ((div_lt_iff₀ (positive c d s)).mp gap)
  refine tendsto_atTop.2 fun M => ?_
  have left := ((lim t).mul (lim u)).mul_const M
  rw [zero, zero_mul, zero_mul] at left
  filter_upwards [left.eventually_lt ((lim s).pow 2) (sq_pos_of_pos pos)] with n hn
  have h := hn.trans_le (bound n)
  have nn : 0 ≤ slack a b c d (r n) t * slack a b c d (r n) u :=
    nonneg_of_mul_nonneg_left ((sq_nonneg _).trans (bound n)) (dp n)
  exact (lt_of_mul_lt_mul_left h nn).le

end CatalystSpread
