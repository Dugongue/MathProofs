import Mathproof.TensorGeometry.ExtremalAmplification
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset

/-!
# A geometric mean bound for three-site tensor restrictions

Put integer weights of total at most W on each of three vertex sets.
If the product on every supported triple is at least d, a local linear
restriction to an N-label diagonal must satisfy d N³ ≤ W³. We prove
this finite support-functional inequality by the elementary slice
rank cover argument on tensor powers. This is a bound on restrictions,
without an assertion of multiplicativity for slice rank.
-/

namespace SupportPrices

open Finset

variable {X Y Z T U K : Type} [Fintype X] [Fintype Y] [Fintype Z]
  [Fintype T] [Fintype U] [DecidableEq U] [Field K]

private def heavy (w : X → ℕ) (d : ℕ) := univ.filter fun x => d ≤ w x ^ 3

private theorem heavy_cost (w : X → ℕ) {d W : ℕ} (budget : ∑ x, w x ≤ W) :
    (heavy w d).card ^ 3 * d ≤ W ^ 3 := by
  by_cases h : (heavy w d).Nonempty
  · obtain ⟨x, hx, hmin⟩ := (heavy w d).exists_min_image w h
    have hw : (heavy w d).card * w x ≤ W := by
      calc
        _ = ∑ _y ∈ heavy w d, w x := by simp
        _ ≤ ∑ y ∈ heavy w d, w y := Finset.sum_le_sum hmin
        _ ≤ ∑ y, w y := Finset.sum_le_sum_of_subset (subset_univ _)
        _ ≤ W := budget
    refine (Nat.mul_le_mul_left _ (show d ≤ w x ^ 3 from (mem_filter.mp hx).2)).trans ?_
    rw [← mul_pow]
    exact Nat.pow_le_pow_left hw 3
  · simp [Finset.not_nonempty_iff_eq_empty.mp h]

private theorem triple_cover {x y z d : ℕ} (h : d ≤ x * (y * z)) :
    d ≤ x ^ 3 ∨ d ≤ y ^ 3 ∨ d ≤ z ^ 3 := by
  let m := max x (max y z)
  have hm : d ≤ m ^ 3 := by
    rw [pow_succ, pow_two, mul_comm (m * m) m]
    exact h.trans (Nat.mul_le_mul (le_max_left _ _)
      (Nat.mul_le_mul ((le_max_left _ _).trans (le_max_right _ _))
        ((le_max_right _ _).trans (le_max_right _ _))))
  rcases le_total (max y z) x with hx | hx
  · exact Or.inl (by simpa [m, max_eq_left hx] using hm)
  rw [show m = max y z from max_eq_right hx] at hm
  rcases le_total z y with hy | hy
  · exact Or.inr (Or.inl (by rwa [max_eq_left hy] at hm))
  · exact Or.inr (Or.inr (by rwa [max_eq_right hy] at hm))

private theorem cover_price (p : T → X) (q : T → Y) (r : T → Z)
    (f : X → U → K) (g : Y → U → K) (h : Z → U → K)
    (diag : ∀ i j k, (if i = j ∧ j = k then (1 : K) else 0) =
      ∑ l, f (p l) i * (g (q l) j * h (r l) k))
    (a : X → ℕ) (b : Y → ℕ) (c : Z → ℕ) {d W : ℕ}
    (ha : ∑ x, a x ≤ W) (hb : ∑ y, b y ≤ W) (hc : ∑ z, c z ≤ W)
    (cost : ∀ l, d ≤ a (p l) * (b (q l) * c (r l))) :
    Fintype.card U ^ 3 * d ≤ 27 * W ^ 3 := by
  have cover (l : T) : p l ∈ heavy a d ∨ q l ∈ heavy b d ∨ r l ∈ heavy c d := by
    simpa only [heavy, mem_filter, mem_univ, true_and] using triple_cover (cost l)
  have hU := TripartiteFilter.support_cover p q r _ _ _ cover f g h diag
  let m := max (heavy a d).card (max (heavy b d).card (heavy c d).card)
  have hm : m ^ 3 * d ≤ W ^ 3 := by
    have ha' := heavy_cost a (d := d) ha
    have hb' := heavy_cost b (d := d) hb
    have hc' := heavy_cost c (d := d) hc
    dsimp [m]
    rcases le_total (heavy c d).card (heavy b d).card with h | h
    · rw [max_eq_left h]
      rcases le_total (heavy b d).card (heavy a d).card with e | e
      · rwa [max_eq_left e]
      · rwa [max_eq_right e]
    · rw [max_eq_right h]
      rcases le_total (heavy c d).card (heavy a d).card with e | e
      · rwa [max_eq_left e]
      · rwa [max_eq_right e]
  have hn : Fintype.card U ≤ 3 * m := by dsimp [m]; omega
  refine (Nat.mul_le_mul_right d (Nat.pow_le_pow_left hn 3)).trans ?_
  rw [mul_pow, mul_assoc]
  exact Nat.mul_le_mul_left _ hm

omit [Fintype X] [Fintype Y] [Fintype Z] [Fintype U] in
private theorem tensor_diag (p : T → X) (q : T → Y) (r : T → Z)
    (f : X → U → K) (g : Y → U → K) (h : Z → U → K)
    (diag : ∀ i j k, (if i = j ∧ j = k then (1 : K) else 0) =
      ∑ l, f (p l) i * (g (q l) j * h (r l) k))
    {m : ℕ} (x y z : Fin m → U) :
    (if x = y ∧ y = z then (1 : K) else 0) =
      ∑ t : Fin m → T, (∏ i, f (p (t i)) (x i)) *
        ((∏ i, g (q (t i)) (y i)) * ∏ i, h (r (t i)) (z i)) := by
  simp only [← Finset.prod_mul_distrib]
  rw [← Fintype.prod_sum (fun i l => f (p l) (x i) * (g (q l) (y i) * h (r l) (z i)))]
  simp only [← diag]
  by_cases he : x = y ∧ y = z
  · obtain ⟨rfl, rfl⟩ := he
    simp
  · have hn : ¬ ∀ i, x i = y i ∧ y i = z i :=
      fun hh => he ⟨funext fun i => (hh i).1, funext fun i => (hh i).2⟩
    obtain ⟨i, hi⟩ := not_forall.mp hn
    rw [if_neg he]
    exact (Finset.prod_eq_zero (mem_univ i) (if_neg hi)).symm

/-- A geometric bound on the number of labels extracted by arbitrary
linear maps at the three sites, valid over every field. -/
theorem weight_bound (p : T → X) (q : T → Y) (r : T → Z)
    (f : X → U → K) (g : Y → U → K) (h : Z → U → K)
    (diag : ∀ i j k, (if i = j ∧ j = k then (1 : K) else 0) =
      ∑ l, f (p l) i * (g (q l) j * h (r l) k))
    (a : X → ℕ) (b : Y → ℕ) (c : Z → ℕ) {d W : ℕ}
    (ha : ∑ x, a x ≤ W) (hb : ∑ y, b y ≤ W) (hc : ∑ z, c z ≤ W)
    (cost : ∀ l, d ≤ a (p l) * (b (q l) * c (r l))) :
    Fintype.card U ^ 3 * d ≤ W ^ 3 := by
  by_cases hw : W = 0
  · have hh := cover_price p q r f g h diag a b c ha hb hc cost
    simpa [hw] using hh
  refine ThreeTests.remove_constant (c := 27) (pow_pos (Nat.pos_of_ne_zero hw) _) fun m => ?_
  have step := cover_price (U := Fin m → U)
    (fun t : Fin m → T => p ∘ t) (fun t => q ∘ t) (fun t => r ∘ t)
    (fun s x => ∏ i, f (s i) (x i)) (fun s y => ∏ i, g (s i) (y i))
    (fun s z => ∏ i, h (s i) (z i)) (tensor_diag p q r f g h diag (m := m))
    (fun s => ∏ i, a (s i)) (fun s => ∏ i, b (s i)) (fun s => ∏ i, c (s i))
    (W := W ^ m) (d := d ^ m)
    (by rw [← Fintype.sum_pow]; exact Nat.pow_le_pow_left ha _)
    (by rw [← Fintype.sum_pow]; exact Nat.pow_le_pow_left hb _)
    (by rw [← Fintype.sum_pow]; exact Nat.pow_le_pow_left hc _)
    (by
      intro t
      simp only [Function.comp_apply, ← Finset.prod_mul_distrib]
      simpa using Finset.prod_le_prod (s := univ) (fun _ _ => Nat.zero_le d)
        (fun i _ => cost (t i)))
  rw [Fintype.card_fun, Fintype.card_fin, ← pow_mul, ← pow_mul, mul_comm m 3] at step
  rwa [mul_pow, ← pow_mul, ← pow_mul]

end SupportPrices

#print axioms SupportPrices.weight_bound
