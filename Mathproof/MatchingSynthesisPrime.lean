import Mathproof.TensorGeometry.ExtremalPrices
import Mathlib.FieldTheory.Finite.Basic

/-!
# Weighted polynomial tests for tricolored matchings over prime fields

All three tags may jointly select the equations and their degrees. Each
coordinate carries its own nonnegative integer weight. Fermat's identity
turns each equation into a test, and reducing exponents never increases
the weighted degree. The resulting bound has no dimension-dependent
prefactor beyond the size of the tag alphabet.
-/

namespace PrimeMatching

open Finset

variable {p : ℕ} [Fact p.Prime] {I : Type} [Fintype I]

abbrev Word (p : ℕ) (I : Type) := I → ZMod p

def degree (d m : I → ℕ) := ∑ i, d i * m i

def mon (m : I → ℕ) (x : Word p I) := ∏ i, x i ^ m i

/-- A sum of three-site monomials of weighted degree at most D.
Repeated terms realize all coefficients in the prime field. -/
def Low (d : I → ℕ) (D : ℕ) (f : Word p I → Word p I → Word p I → ZMod p) : Prop :=
  ∃ (T : Type) (_ : Fintype T) (P Q R : T → I → ℕ),
    (∀ t, degree d (P t) + (degree d (Q t) + degree d (R t)) ≤ D) ∧
    ∀ x y z, f x y z = ∑ t, mon (P t) x * (mon (Q t) y * mon (R t) z)

variable {d : I → ℕ} {D E : ℕ} {f g : Word p I → Word p I → Word p I → ZMod p}

theorem Low.mono (hf : Low d D f) (h : D ≤ E) : Low d E f := by
  obtain ⟨T, iT, P, Q, R, h₁, h₂⟩ := hf
  exact ⟨T, iT, P, Q, R, fun t => (h₁ t).trans h, h₂⟩

theorem Low.const (d : I → ℕ) (c : ZMod p) : Low d 0 (fun _ _ _ => c) := by
  refine ⟨Fin c.val, inferInstance, fun _ => 0, fun _ => 0, fun _ => 0, ?_, ?_⟩
  · simp [degree]
  · simp [mon]

theorem Low.add (hf : Low d D f) (hg : Low d D g) :
    Low d D (fun x y z => f x y z + g x y z) := by
  obtain ⟨T, iT, P, Q, R, h₁, h₂⟩ := hf
  obtain ⟨S, iS, L, M, N, h₃, h₄⟩ := hg
  refine ⟨T ⊕ S, inferInstance, Sum.elim P L, Sum.elim Q M, Sum.elim R N, ?_, ?_⟩
  · rintro (t | s)
    · exact h₁ t
    · exact h₃ s
  · intro x y z
    dsimp only
    rw [h₂, h₄, Fintype.sum_sum_type]
    rfl

theorem Low.mul (hf : Low d D f) (hg : Low d E g) :
    Low d (D + E) (fun x y z => f x y z * g x y z) := by
  obtain ⟨T, iT, P, Q, R, h₁, h₂⟩ := hf
  obtain ⟨S, iS, L, M, N, h₃, h₄⟩ := hg
  refine ⟨T × S, inferInstance, fun a => P a.1 + L a.2, fun a => Q a.1 + M a.2,
    fun a => R a.1 + N a.2, ?_, ?_⟩
  · rintro ⟨t, s⟩
    have plus (u v : I → ℕ) : degree d (u + v) = degree d u + degree d v := by
      simp [degree, mul_add, sum_add_distrib]
    simp only [plus]
    have := h₁ t
    have := h₃ s
    omega
  · intro x y z
    dsimp only
    rw [h₂, h₄, Fintype.sum_prod_type, sum_mul]
    refine sum_congr rfl fun t _ => ?_
    rw [mul_sum]
    refine sum_congr rfl fun s _ => ?_
    simp only [mon, Pi.add_apply, pow_add, prod_mul_distrib]
    ac_rfl

theorem Low.pow (hf : Low d D f) (n : ℕ) :
    Low d (n * D) (fun x y z => f x y z ^ n) := by
  induction n with
  | zero => simpa using Low.const d (1 : ZMod p)
  | succ n ih => simpa only [pow_succ, Nat.succ_mul] using ih.mul hf

theorem Low.prod {J : Type} (s : Finset J) (b : J → ℕ)
    (F : J → Word p I → Word p I → Word p I → ZMod p) (h : ∀ j, Low d (b j) (F j)) :
    Low d (∑ j ∈ s, b j) (fun x y z => ∏ j ∈ s, F j x y z) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using Low.const d (1 : ZMod p)
  | @insert j s hj ih => simpa only [prod_insert hj, sum_insert hj] using (h j).mul ih

private theorem reduce_exp (n : ℕ) : ∃ j : Fin p, j.val ≤ n ∧ ∀ x : ZMod p, x ^ j.val = x ^ n := by
  have hp : 1 < p := (Fact.out : p.Prime).one_lt
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n < p
    · exact ⟨⟨n, hn⟩, le_rfl, fun _ => rfl⟩
    obtain ⟨j, hj, h⟩ := ih (n - p + 1) (by omega)
    refine ⟨j, by omega, fun x => ?_⟩
    rw [h, pow_succ]
    calc
      _ = x ^ (n - p) * x ^ p := by rw [ZMod.pow_card]
      _ = x ^ n := by rw [← pow_add, Nat.sub_add_cancel (by omega)]

private noncomputable def red (p : ℕ) [Fact p.Prime] (n : ℕ) : Fin p :=
  Classical.choose (reduce_exp (p := p) n)

private noncomputable def cut (p : ℕ) [Fact p.Prime] (m : I → ℕ) (i : I) := red p (m i)

private theorem cut_mon (m : I → ℕ) (x : Word p I) :
    mon (fun i => (cut p m i).val) x = mon m x := by
  exact prod_congr rfl fun i _ => (Classical.choose_spec (reduce_exp (p := p) (m i))).2 (x i)

private theorem cut_deg (p : ℕ) [Fact p.Prime] (d m : I → ℕ) :
    degree d (fun i => (cut p m i).val) ≤ degree d m :=
  sum_le_sum fun i _ => Nat.mul_le_mul_left _ (Classical.choose_spec (reduce_exp (p := p) (m i))).1

private def price (d : I → ℕ) (s t : ℕ) (m : I → Fin p) :=
  ∏ i, s ^ (d i * (m i).val) * t ^ (d i * (p - 1 - (m i).val))

omit [Fact p.Prime] in
private theorem price_eq (d : I → ℕ) (s t : ℕ) (m : I → Fin p) :
    price d s t m = s ^ degree d (fun i => (m i).val) *
      t ^ ((p - 1) * (∑ i, d i) - degree d (fun i => (m i).val)) := by
  have sum : (∑ i, d i * (p - 1 - (m i).val)) + degree d (fun i => (m i).val) =
      (p - 1) * (∑ i, d i) := by
    rw [degree, ← sum_add_distrib, mul_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [← mul_add, Nat.sub_add_cancel (by have := (m i).isLt; omega), mul_comm]
  rw [price, prod_mul_distrib, prod_pow_eq_pow_sum, prod_pow_eq_pow_sum, ← sum,
    Nat.add_sub_cancel]
  rfl

omit [Fact p.Prime] in
private theorem price_bound (d : I → ℕ) {s t : ℕ} (hst : s ≤ t)
    (l m n : I → Fin p)
    (h : degree d (fun i => (l i).val) +
      (degree d (fun i => (m i).val) + degree d (fun i => (n i).val)) ≤ (p - 1) * ∑ i, d i) :
    (s * t ^ 2) ^ ((p - 1) * ∑ i, d i) ≤
      price d s t l * (price d s t m * price d s t n) := by
  let D := (p - 1) * ∑ i, d i
  let e (m : I → Fin p) := degree d fun i => (m i).val
  let k := e l + (e m + e n)
  have hk : k ≤ D := h
  have rest : D - e l + (D - e m + (D - e n)) = D - k + 2 * D := by
    dsimp [k] at *
    omega
  calc
    _ = s ^ k * (s ^ (D - k) * t ^ (2 * D)) := by
      rw [← mul_assoc, ← pow_add, Nat.add_sub_of_le hk, mul_pow, pow_mul t 2 D]
    _ ≤ s ^ k * (t ^ (D - k) * t ^ (2 * D)) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hst _))
    _ = _ := by
      rw [← pow_add, ← rest]
      simp only [price_eq, k, D, e, pow_add]
      ac_rfl

/-- All tags may jointly select a polynomial system. Only its total
weighted degree is constrained, and the three input lists can differ. -/
theorem tagged_bound {p : ℕ} [Fact p.Prime] {I J A U : Type}
    [Fintype I] [Fintype J] [Fintype A] [Fintype U] (d : I → ℕ)
    (a b c : U → A) (x y z : U → Word p I)
    (f : A × A × A → J → Word p I → Word p I → Word p I → ZMod p)
    (budget : A × A × A → J → ℕ)
    (low : ∀ e j, Low d (budget e j) (f e j))
    (spent : ∀ e, (∑ j, budget e j) ≤ ∑ i, d i)
    (diag : ∀ u v w, (∀ j, f (a u, b v, c w) j (x u) (y v) (z w) = 0) ↔ u = v ∧ v = w)
    (s t : ℕ) (hst : s ≤ t) :
    Fintype.card U ^ 3 * (s * t ^ 2) ^ ((p - 1) * ∑ i, d i) ≤
      (Fintype.card A * ∏ i, ∑ j : Fin p, s ^ (d i * j.val) * t ^ (d i * (p - 1 - j.val))) ^ 3 := by
  classical
  let D := (p - 1) * ∑ i, d i
  let test (e : A × A × A) (j : J) (x y z : Word p I) :=
    1 + (-1 : ZMod p) * (f e j x y z) ^ (p - 1)
  have whole (e : A × A × A) :
      Low d D (fun x y z => ∏ j, test e j x y z) := by
    refine (Low.prod univ (fun j => (p - 1) * budget e j) (test e) ?_).mono ?_
    · intro j
      refine ((Low.const d 1).mono (Nat.zero_le _)).add ?_
      simpa only [zero_add] using (Low.const d (-1 : ZMod p)).mul ((low e j).pow (p - 1))
    · rw [← mul_sum]
      exact Nat.mul_le_mul_left _ (spent e)
  unfold Low at whole
  choose T iT P Q R deg val using whole
  let F (a : U → A) (x : U → Word p I) (r : A × (I → Fin p)) (u : U) :=
    if a u = r.1 then mon (fun i => (r.2 i).val) (x u) else 0
  let W (r : A × (I → Fin p)) := price d s t r.2
  have total : (∑ r, W r) ≤ Fintype.card A *
      ∏ i, ∑ j : Fin p, s ^ (d i * j.val) * t ^ (d i * (p - 1 - j.val)) := by
    rw [Fintype.sum_prod_type, Fintype.prod_sum]
    simp only [W, price, sum_const, card_univ, smul_eq_mul, le_refl]
  refine SupportPrices.weight_bound
    (fun r : Σ e, T e => (r.1.1, cut p (P r.1 r.2)))
    (fun r => (r.1.2.1, cut p (Q r.1 r.2))) (fun r => (r.1.2.2, cut p (R r.1 r.2)))
    (F a x) (F b y) (F c z) ?_ W W W total total total ?_
  · intro u v w
    rw [Fintype.sum_sigma, Fintype.sum_eq_single (a u, b v, c w)]
    · simp only [F, if_true, cut_mon, ← val]
      by_cases he : u = v ∧ v = w
      · rw [if_pos he]
        simp [test, (diag u v w).mpr he, ZMod.pow_card_sub_one]
      · obtain ⟨j, hj⟩ := not_forall.mp (fun h => he ((diag u v w).mp h))
        rw [if_neg he]
        exact (prod_eq_zero (mem_univ j) (by simp [test, ZMod.pow_card_sub_one_eq_one hj])).symm
    · rintro ⟨l, m, n⟩ hn
      refine sum_eq_zero fun r _ => ?_
      by_cases hl : a u = l
      · by_cases hm : b v = m
        · have hne : c w ≠ n := fun he => hn (Prod.ext hl.symm (Prod.ext hm.symm he.symm))
          simp [F, hne]
        · simp [F, hm]
      · simp [F, hl]
  · rintro ⟨e, r⟩
    exact price_bound d hst _ _ _
      ((Nat.add_le_add (cut_deg p d _) (Nat.add_le_add (cut_deg p d _) (cut_deg p d _))).trans
        (deg e r))

end PrimeMatching

#print axioms PrimeMatching.tagged_bound
