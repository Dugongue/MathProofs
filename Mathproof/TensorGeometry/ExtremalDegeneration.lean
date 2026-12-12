import Mathproof.TensorGeometry.ExtremalPrices
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Polynomial.Eval.Coeff

/-!
# Support prices under polynomial degeneration

A polynomial local map may extract an equality tensor only at its first
nonzero order. Taking the coefficient of degree D naively costs D + 1
copies of every vertex. In tensor powers the degree only grows linearly.
An integer growth argument removes this overhead over any field.
-/

namespace SupportPrices

open Finset Polynomial

private theorem remove_cubic {a b D : ℕ}
    (h : ∀ m, a ^ m ≤ (D * m + 1) ^ 3 * b ^ m) : a ≤ b := by
  by_cases hb : b = 0
  · simpa [hb] using h 1
  by_contra! ha
  have grow (m : ℕ) : (m + 1) * b ^ m ≤ a ^ (m + 1) := by
    induction m with
    | zero => simpa using (show 1 ≤ a by omega)
    | succ m ih =>
      calc
        _ = (m + 1) * b ^ m * b + b ^ (m + 1) := by
          rw [add_mul, one_mul, pow_succ b m, mul_assoc]
        _ ≤ a ^ (m + 1) * b + a ^ (m + 1) :=
          Nat.add_le_add (Nat.mul_le_mul_right b ih) (Nat.pow_le_pow_left ha.le _)
        _ = a ^ (m + 1) * (b + 1) := by rw [mul_add, mul_one]
        _ ≤ a ^ (m + 1) * a := Nat.mul_le_mul_left _ ha
        _ = _ := (pow_succ _ _).symm
  let k := (D * 4 + 1) ^ 3 * b ^ 4
  have lower := Nat.pow_le_pow_left (grow k) 4
  rw [mul_pow, ← pow_mul a] at lower
  have small : D * ((k + 1) * 4) + 1 ≤ (D * 4 + 1) * (k + 1) := by
    rw [add_mul (D * 4) 1, one_mul, mul_comm (k + 1) 4, ← mul_assoc]
    omega
  have upper := (h ((k + 1) * 4)).trans (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left small 3))
  have bound : (k + 1) ^ 4 * (b ^ k) ^ 4 ≤ k * ((k + 1) ^ 3 * (b ^ k) ^ 4) := by
    refine (lower.trans upper).trans_eq ?_
    rw [pow_mul b, pow_succ b k, mul_pow, mul_pow]
    change _ = ((D * 4 + 1) ^ 3 * b ^ 4) * _
    ac_rfl
  rw [pow_succ (k + 1) 3, mul_comm ((k + 1) ^ 3), mul_assoc] at bound
  have pos : 0 < (k + 1) ^ 3 * (b ^ k) ^ 4 :=
    Nat.mul_pos (pow_pos (Nat.succ_pos _) _) (pow_pos (pow_pos (Nat.pos_of_ne_zero hb) _) _)
  exact Nat.not_succ_le_self _ (Nat.le_of_mul_le_mul_right bound pos)

private abbrev Split (D : ℕ) := Σ a : ↥(antidiagonal D), ↥(antidiagonal a.val.2)

variable {D : ℕ}

private theorem deg_sum (t : Split D) : t.1.val.1 + (t.2.val.1 + t.2.val.2) = D := by
  rw [mem_antidiagonal.mp t.2.property]
  exact mem_antidiagonal.mp t.1.property

private def ix (t : Split D) : Fin (D + 1) := ⟨t.1.val.1, by have h := deg_sum t; omega⟩
private def iy (t : Split D) : Fin (D + 1) := ⟨t.2.val.1, by have h := deg_sum t; omega⟩
private def iz (t : Split D) : Fin (D + 1) := ⟨t.2.val.2, by have h := deg_sum t; omega⟩

variable {K : Type} [Field K]

private theorem extract (f g h : Polynomial K) (D : ℕ) :
    (f * (g * h)).coeff D = ∑ t : Split D,
      f.coeff (ix t).val * (g.coeff (iy t).val * h.coeff (iz t).val) := by
  rw [coeff_mul, Fintype.sum_sigma, Finset.sum_subtype (antidiagonal D) (fun _ => Iff.rfl)]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [coeff_mul, Finset.sum_subtype (antidiagonal a.val.2) (fun _ => Iff.rfl), Finset.mul_sum]
  rfl

variable {X Y Z T U : Type} [Fintype X] [Fintype Y] [Fintype Z]
  [Fintype T] [Fintype U] [DecidableEq U]

private theorem coeff_bound (p : T → X) (q : T → Y) (r : T → Z)
    (f : X → U → Polynomial K) (g : Y → U → Polynomial K) (h : Z → U → Polynomial K)
    (diag : ∀ i j k, (if i = j ∧ j = k then (1 : K) else 0) =
      (∑ l, f (p l) i * (g (q l) j * h (r l) k)).coeff D)
    (a : X → ℕ) (b : Y → ℕ) (c : Z → ℕ) {d W : ℕ}
    (ha : ∑ x, a x ≤ W) (hb : ∑ y, b y ≤ W) (hc : ∑ z, c z ≤ W)
    (cost : ∀ l, d ≤ a (p l) * (b (q l) * c (r l))) :
    Fintype.card U ^ 3 * d ≤ ((D + 1) * W) ^ 3 := by
  refine weight_bound
    (fun t : T × Split D => (ix t.2, p t.1))
    (fun t => (iy t.2, q t.1)) (fun t => (iz t.2, r t.1))
    (fun s i => (f s.2 i).coeff s.1.val)
    (fun s j => (g s.2 j).coeff s.1.val)
    (fun s k => (h s.2 k).coeff s.1.val) ?_
    (fun s => a s.2) (fun s => b s.2) (fun s => c s.2) ?_ ?_ ?_ (fun t => cost t.1)
  · intro i j k
    rw [diag, finsetSum_coeff, Fintype.sum_prod_type]
    exact Finset.sum_congr rfl fun _ _ => extract _ _ _ _
  · simpa [Fintype.sum_prod_type] using Nat.mul_le_mul_left (D + 1) ha
  · simpa [Fintype.sum_prod_type] using Nat.mul_le_mul_left (D + 1) hb
  · simpa [Fintype.sum_prod_type] using Nat.mul_le_mul_left (D + 1) hc

omit [Fintype X] [Fintype Y] [Fintype Z] [Fintype U] in
private theorem powered_coeff (p : T → X) (q : T → Y) (r : T → Z)
    (f : X → U → Polynomial K) (g : Y → U → Polynomial K) (h : Z → U → Polynomial K)
    (P : U → U → U → Polynomial K)
    (factor : ∀ i j k, (∑ l, f (p l) i * (g (q l) j * h (r l) k)) =
      Polynomial.X ^ D * P i j k)
    (limit : ∀ i j k, (P i j k).eval 0 = if i = j ∧ j = k then 1 else 0)
    {m : ℕ} (x y z : Fin m → U) :
    (if x = y ∧ y = z then (1 : K) else 0) =
      (∑ t : Fin m → T, (∏ i, f (p (t i)) (x i)) *
        ((∏ i, g (q (t i)) (y i)) * ∏ i, h (r (t i)) (z i))).coeff (D * m) := by
  simp only [← Finset.prod_mul_distrib]
  rw [← Fintype.prod_sum (fun i l => f (p l) (x i) * (g (q l) (y i) * h (r l) (z i)))]
  simp only [factor, Finset.prod_mul_distrib, prod_const, card_univ, Fintype.card_fin,
    ← pow_mul, coeff_X_pow_mul', le_refl, if_true, Nat.sub_self, coeff_zero_eq_eval_zero,
    eval_prod, limit]
  by_cases he : x = y ∧ y = z
  · obtain ⟨rfl, rfl⟩ := he
    simp
  · have hn : ¬ ∀ i, x i = y i ∧ y i = z i :=
      fun hh => he ⟨funext fun i => (hh i).1, funext fun i => (hh i).2⟩
    obtain ⟨i, hi⟩ := not_forall.mp hn
    rw [if_neg he]
    exact (Finset.prod_eq_zero (mem_univ i) (if_neg hi)).symm

/-- The same geometric mean price as for exact extraction holds at every
order of polynomial degeneration. The three vertex alphabets can differ.
All linear maps are encoded by their polynomial matrix entries. -/
theorem degeneration_bound (p : T → X) (q : T → Y) (r : T → Z)
    (f : X → U → Polynomial K) (g : Y → U → Polynomial K) (h : Z → U → Polynomial K)
    (P : U → U → U → Polynomial K)
    (factor : ∀ i j k, (∑ l, f (p l) i * (g (q l) j * h (r l) k)) =
      Polynomial.X ^ D * P i j k)
    (limit : ∀ i j k, (P i j k).eval 0 = if i = j ∧ j = k then 1 else 0)
    (a : X → ℕ) (b : Y → ℕ) (c : Z → ℕ) {d W : ℕ}
    (ha : ∑ x, a x ≤ W) (hb : ∑ y, b y ≤ W) (hc : ∑ z, c z ≤ W)
    (cost : ∀ l, d ≤ a (p l) * (b (q l) * c (r l))) :
    Fintype.card U ^ 3 * d ≤ W ^ 3 := by
  refine remove_cubic (D := D) fun m => ?_
  have step := coeff_bound (U := Fin m → U) (D := D * m)
    (fun t : Fin m → T => p ∘ t) (fun t => q ∘ t) (fun t => r ∘ t)
    (fun s x => ∏ i, f (s i) (x i)) (fun s y => ∏ i, g (s i) (y i))
    (fun s z => ∏ i, h (s i) (z i)) (powered_coeff p q r f g h P factor limit (m := m))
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
  rw [Fintype.card_fun, Fintype.card_fin, mul_pow (D * m + 1), ← pow_mul, ← pow_mul,
    mul_comm m 3] at step
  rwa [mul_pow, ← pow_mul, ← pow_mul]

end SupportPrices

#print axioms SupportPrices.degeneration_bound
