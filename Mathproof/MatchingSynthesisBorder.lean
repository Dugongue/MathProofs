import Mathproof.MatchingSynthesisPrime
import Mathproof.TensorGeometry.ExtremalDegeneration

/-!
# Degenerations of tensors given by three-site polynomial tests

Allow each site to apply an arbitrary polynomial matrix over an extension
field and take the first nonzero coefficient of the contraction. The
same bound applies as for selecting a matching of entries. The tensor
itself may have arbitrary prime-field values of bounded weighted degree.
-/

namespace PrimeMatching.Border

open Finset Polynomial

private theorem contract {V U K T S : Type} [Fintype V] [Fintype T] [Field K]
    (P Q R : T → S) (f g h : S → V → Polynomial K)
    (L M N : V → U → Polynomial K) (i j k : U) :
    (∑ l, (∑ u, f (P l) u * L u i) *
      ((∑ v, g (Q l) v * M v j) * (∑ w, h (R l) w * N w k))) =
      ∑ u, ∑ v, ∑ w, (∑ l, f (P l) u * (g (Q l) v * h (R l) w)) *
        (L u i * (M v j * N w k)) := by
  simp only [sum_mul]
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun u _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun v _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun w _ => ?_
  refine sum_congr rfl fun l _ => ?_
  ac_rfl

variable {p : ℕ} [Fact p.Prime] {I : Type} [Fintype I]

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

/-- A diagonal extracted at any order by polynomial local maps over
any extension field satisfies the same weighted bound. -/
theorem border_bound {p : ℕ} [Fact p.Prime] {I A V U K : Type}
    [Fintype I] [Fintype A] [Fintype V] [Fintype U] [DecidableEq U] [Field K]
    (φ : ZMod p →+* K) (d : I → ℕ) (a b c : V → A) (x y z : V → Word p I)
    (g : A × A × A → Word p I → Word p I → Word p I → ZMod p)
    (low : ∀ e, Low d ((p - 1) * ∑ i, d i) (g e))
    (L M N : V → U → Polynomial K) (H : U → U → U → Polynomial K) (h : ℕ)
    (factor : ∀ i j k, (∑ u, ∑ v, ∑ w,
      C (φ (g (a u, b v, c w) (x u) (y v) (z w))) * (L u i * (M v j * N w k))) =
      Polynomial.X ^ h * H i j k)
    (limit : ∀ i j k, (H i j k).eval 0 = if i = j ∧ j = k then 1 else 0)
    (s t : ℕ) (hst : s ≤ t) :
    Fintype.card U ^ 3 * (s * t ^ 2) ^ ((p - 1) * ∑ i, d i) ≤
      (Fintype.card A * ∏ i, ∑ j : Fin p, s ^ (d i * j.val) * t ^ (d i * (p - 1 - j.val))) ^ 3 := by
  classical
  unfold Low at low
  choose T iT P Q R deg val using low
  let F (a : V → A) (x : V → Word p I) (r : A × (I → Fin p)) (u : V) :=
    if a u = r.1 then mon (fun i => (r.2 i).val) (x u) else 0
  let W (r : A × (I → Fin p)) := price d s t r.2
  have total : (∑ r, W r) ≤ Fintype.card A *
      ∏ i, ∑ j : Fin p, s ^ (d i * j.val) * t ^ (d i * (p - 1 - j.val)) := by
    rw [Fintype.sum_prod_type, Fintype.prod_sum]
    simp only [W, price, sum_const, card_univ, smul_eq_mul, le_refl]
  let p₁ (r : Σ e, T e) := (r.1.1, cut p (P r.1 r.2))
  let p₂ (r : Σ e, T e) := (r.1.2.1, cut p (Q r.1 r.2))
  let p₃ (r : Σ e, T e) := (r.1.2.2, cut p (R r.1 r.2))
  have coeff (u v w : V) :
      (∑ l, F a x (p₁ l) u * (F b y (p₂ l) v * F c z (p₃ l) w)) =
        g (a u, b v, c w) (x u) (y v) (z w) := by
    rw [Fintype.sum_sigma, Fintype.sum_eq_single (a u, b v, c w)]
    · simp only [p₁, p₂, p₃, F, if_true, cut_mon, val]
    · rintro ⟨l, m, n⟩ hn
      refine sum_eq_zero fun r _ => ?_
      by_cases hl : a u = l
      · by_cases hm : b v = m
        · have hne : c w ≠ n := fun he => hn (Prod.ext hl.symm (Prod.ext hm.symm he.symm))
          simp [F, p₃, hne]
        · simp [F, p₂, hm]
      · simp [F, p₁, hl]
  let G (a : V → A) (x : V → Word p I) (r : A × (I → Fin p)) (u : V) := C (φ (F a x r u))
  refine SupportPrices.degeneration_bound (D := h) p₁ p₂ p₃
    (fun r i => ∑ u, G a x r u * L u i) (fun r j => ∑ v, G b y r v * M v j)
    (fun r k => ∑ w, G c z r w * N w k) H ?_ limit W W W total total total ?_
  · intro i j k
    rw [contract p₁ p₂ p₃ (G a x) (G b y) (G c z) L M N, ← factor]
    simp only [← coeff, map_sum, map_mul, G]
  · rintro ⟨e, r⟩
    exact price_bound d hst _ _ _
      ((Nat.add_le_add (cut_deg p d _) (Nat.add_le_add (cut_deg p d _) (cut_deg p d _))).trans
        (deg e r))

end PrimeMatching.Border

#print axioms PrimeMatching.Border.border_bound
