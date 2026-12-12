import Mathproof.MatchingSynthesisProfiles
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-!
# A volume inequality for arbitrary simultaneous matrix products

Suppose the group multiplication tensor degenerates to a direct sum
of matrix multiplication tensors in the kernel characteristic. The sum
of the two-thirds powers of the block volumes is at most the order of
the group times (27/32)^(r/3), where r is the elementary abelian kernel
rank. No common shape or common volume is required.

In every tensor power, partition the words of block indices by their
multiplicities. The side products are constant in each class, and the
number of classes grows only polynomially. Taking exponential rates
therefore retains every summand.
-/

namespace PrimeMatching.Border

open Finset Polynomial

section
open Real Filter Topology

private theorem remove_poly {x y : ℝ} (hy : 0 < y) (d : ℕ)
    (h : ∀ m : ℕ, x ^ m ≤ ((m : ℝ) + 1) ^ d * y ^ m) : x ≤ y := by
  by_contra! hn
  have hx := hy.trans hn
  have hl : Tendsto (fun m : ℕ => log ((m : ℝ)+1) / m) atTop (𝓝 0) := by
    have hm : Tendsto (fun m : ℕ => (m : ℝ)+1) atTop atTop :=
      tendsto_atTop_mono (fun _ => le_add_of_nonneg_right zero_le_one) tendsto_natCast_atTop_atTop
    simpa [Function.comp_def] using
      (tendsto_pow_log_div_mul_add_atTop 1 (-1) 1 one_ne_zero).comp hm
  have ht := hl.const_mul (d : ℝ)
  rw [mul_zero] at ht
  have hh : log x - log y ≤ 0 := by
    refine ge_of_tendsto ht ?_
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with m hm
    have hm' : 0 < (m : ℝ) := by exact_mod_cast hm
    have hg := log_le_log (pow_pos hx m) (h m)
    rw [log_mul (by positivity) (by positivity), log_pow, log_pow, log_pow] at hg
    rw [← mul_div_assoc, le_div_iff₀ hm']
    linarith only [hg]
  exact hn.not_ge ((log_le_log_iff hx hy).mp (sub_nonpos.mp hh))

variable {B : Type} [Fintype B] [DecidableEq B] {m : ℕ}

private def tally (u : Fin m → B) (i : B) : Fin (m + 1) :=
  ⟨(univ.filter fun r => u r = i).card,
    Nat.lt_succ_of_le ((card_filter_le _ _).trans (by simp))⟩

private def value {R : Type} [CommMonoid R] (a : B → R) (d : B → Fin (m + 1)) :=
  ∏ i, a i ^ (d i).val

private theorem eval_word {R : Type} [CommMonoid R] (a : B → R) (u : Fin m → B) :
    (∏ r, a (u r)) = value a (tally u) := by
  rw [← Finset.prod_fiberwise' univ u a]
  simp only [prod_const, value, tally]

private theorem combine (a b c : B → ℕ) {D W : ℕ} (hw : 0 < W)
    (h : ∀ m (S : Finset (Fin m → B)) e f j,
      (∀ u ∈ S, (∏ r, a (u r)) = e) →
      (∀ u ∈ S, (∏ r, b (u r)) = f) →
      (∀ u ∈ S, (∏ r, c (u r)) = j) →
      S.card ^ 3 * (e*f*j) ^ 2 * D ^ m ≤ W ^ m) :
    (∑ i, ((a i : ℝ) * b i * c i) ^ ((2 : ℝ) / 3)) ^ 3 * (D : ℝ) ≤ (W : ℝ) := by
  let w (i : B) := ((a i : ℝ) * b i * c i) ^ ((2 : ℝ) / 3)
  have nonneg (i : B) : 0 ≤ w i := by unfold w; positivity
  have cube (i : B) : w i ^ 3 = ((a i : ℝ) * b i * c i) ^ 2 := by
    unfold w
    rw [← Real.rpow_mul_natCast (by positivity)]
    norm_num
  refine remove_poly (by exact_mod_cast hw) (Fintype.card B * 3) ?_
  intro m
  let C := B → Fin (m + 1)
  let S (d : C) := univ.filter fun u : Fin m → B => tally u = d
  let mass (d : C) := (S d).card * value w d
  have one (d : C) : mass d ^ 3 * (D : ℝ)^m ≤ (W : ℝ)^m := by
    have eq (a : B → ℕ) (u : Fin m → B) (hu : u ∈ S d) :
        (∏ r, a (u r)) = value a d := by
      rw [eval_word, (mem_filter.mp hu).2]
    have step := h m (S d) _ _ _ (eq a) (eq b) (eq c)
    have cubed : value w d ^ 3 =
        (((value a d : ℕ) : ℝ) * ((value b d : ℕ) : ℝ) * ((value c d : ℕ) : ℝ)) ^ 2 := by
      unfold value
      simp only [Nat.cast_prod, Nat.cast_pow, ← prod_mul_distrib, ← prod_pow]
      refine prod_congr rfl fun i _ => ?_
      rw [pow_right_comm _ _ 3, cube, ← mul_pow, ← mul_pow, pow_right_comm _ 2]
    rw [show mass d = (S d).card * value w d from rfl, mul_pow, cubed]
    exact_mod_cast step
  obtain ⟨d, _, best⟩ := (univ : Finset C).exists_max_image mass univ_nonempty
  have total : (∑ i, w i) ^ m ≤ ((m : ℝ) + 1) ^ Fintype.card B * mass d := by
    rw [Fintype.sum_pow, ← Finset.sum_fiberwise univ (tally (m := m))]
    have hsum (t : C) : (∑ u ∈ S t, ∏ r, w (u r)) = mass t := by
      rw [sum_congr rfl (show ∀ u ∈ S t, (∏ r, w (u r)) = value w t from
        fun u hu => by rw [eval_word, (mem_filter.mp hu).2]), sum_const, nsmul_eq_mul]
    change (∑ t : C, ∑ u ∈ S t, ∏ r, w (u r)) ≤ _
    simp only [hsum]
    have hh := sum_le_sum best
    simpa [C, Fintype.card_fun, nsmul_eq_mul] using hh
  change ((∑ i, w i) ^ 3 * (D : ℝ)) ^ m ≤ _
  rw [mul_pow, pow_right_comm _ 3 m]
  refine (mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (pow_nonneg (sum_nonneg fun i _ => nonneg i) m) total 3)
    (by positivity : (0 : ℝ) ≤ (D : ℝ) ^ m)).trans ?_
  rw [mul_pow, mul_assoc, pow_mul]
  exact mul_le_mul_of_nonneg_left (one d) (by positivity)

end

/-- The sum of two-thirds powers of the volumes of the matrix products
obeys the same fixed discount, even when every shape differs. -/
theorem volume_gap {p : ℕ} [Fact p.Prime] {A I B G K : Type}
    [Field K] [Fintype G] [DecidableEq B]
    [Fintype A] [Fintype I] [Fintype B] [Group G] [Group A] (π : G →* A)
    (onto : Function.Surjective π) (ι : Word p I → G)
    (inj : Function.Injective ι) (add : ∀ v w, ι (v + w) = ι v * ι w)
    (kernel : ∀ g, π g = 1 ↔ ∃ v, ι v = g)
    (φ : ZMod p →+* K)
    (a b c : B → ℕ)
    (L : G → Port a b → Polynomial K) (M : G → Port b c → Polynomial K)
    (N : G → Port c a → Polynomial K)
    (H : Port a b → Port b c → Port c a → Polynomial K) (h : ℕ)
    (factor : ∀ i j k, (∑ u, ∑ v, L u i * (M v j * N (u * v) k)) =
      Polynomial.X ^ h * H i j k)
    (limit : ∀ i j k, (H i j k).eval 0 = if matched i j k then 1 else 0) :
    (∑ i, ((a i : ℝ) * b i * c i) ^ ((2 : ℝ) / 3)) ^ 3 * (32 : ℝ) ^ Fintype.card I ≤
      (Fintype.card A : ℝ) ^ 3 * (27 * (p : ℝ) ^ 3) ^ Fintype.card I := by
  have hp := (Fact.out : p.Prime).pos
  have hw : 0 < Fintype.card A ^ 3 * (27 * p ^ 3) ^ Fintype.card I := by positivity
  simpa only [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] using
    combine a b c hw (profile_bound π onto ι inj add kernel φ a b c L M N H h factor limit)

end PrimeMatching.Border

#print axioms PrimeMatching.Border.volume_gap
