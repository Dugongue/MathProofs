import Mathproof.TensorGeometry.ExtremalPrices

/-!
# Weighted Boolean filters at three sites

Each coordinate test is a sum of products of Boolean monomials. Different
tests may reuse the same variables. On Boolean inputs every positive
power reduces to the first power, so a term in the product costs at most
the sum of the weighted degrees of the selected terms. A three-site
support price then bounds the number of diagonal labels.
-/

namespace BooleanFilter

open Finset

variable {V I U : Type} [Fintype V] [Fintype I] [Fintype U]

/-- A Boolean monomial with the indicated support. -/
def mono (s : Finset V) (x : V → ZMod 2) : ZMod 2 := ∏ j ∈ s, x j

/-- Weighted degree of a squarefree monomial. -/
def mass (d : V → ℕ) (s : Finset V) : ℕ := ∑ j ∈ s, d j

omit [Fintype V] in
private theorem mono_union [DecidableEq V] (s : I → Finset V) (x : V → ZMod 2) :
    mono (univ.biUnion s) x = ∏ i, mono (s i) x := by
  have iff : mono (univ.biUnion s) x ≠ 0 ↔ (∏ i, mono (s i) x) ≠ 0 := by
    simp only [mono, prod_ne_zero_iff, mem_biUnion, mem_univ, true_and]
    constructor
    · intro h i _ j hj
      exact h j ⟨i, hj⟩
    · rintro h j ⟨i, hj⟩
      exact h i trivial j hj
  exact (show ∀ a b : ZMod 2, (a ≠ 0 ↔ b ≠ 0) → a = b by decide) _ _ iff

omit [Fintype V] [Fintype I] in
private theorem mass_union [DecidableEq V] (d : V → ℕ) (s : I → Finset V) (t : Finset I) :
    mass d (t.biUnion s) ≤ ∑ i ∈ t, mass d (s i) := by
  classical
  induction t using Finset.induction_on with
  | empty => simp [mass]
  | @insert a t ha ih =>
    rw [biUnion_insert, sum_insert ha]
    have h : mass d (s a ∪ t.biUnion s) + mass d (s a ∩ t.biUnion s) =
        mass d (s a) + mass d (t.biUnion s) := by unfold mass; exact sum_union_inter
    omega

private def price [DecidableEq V] (d : V → ℕ) (a b : ℕ) (s : Finset V) : ℕ :=
  a ^ mass d s * b ^ mass d sᶜ

private theorem total [DecidableEq V] (d : V → ℕ) (a b : ℕ) :
    (∑ s, price d a b s) = ∏ i, (a ^ d i + b ^ d i) := by
  rw [Fintype.prod_add (fun i => a ^ d i) (fun i => b ^ d i)]
  simp only [price, mass, ← Finset.prod_pow_eq_pow_sum]

private theorem term_price [DecidableEq V] (d : V → ℕ) {a b : ℕ} (hab : a ≤ b)
    (s t r : Finset V) (h : mass d s + (mass d t + mass d r) ≤ ∑ i, d i) :
    (a * b ^ 2) ^ (∑ i, d i) ≤ price d a b s * (price d a b t * price d a b r) := by
  let D := ∑ i, d i
  let k := mass d s + (mass d t + mass d r)
  have hk : k ≤ D := h
  have comp (x : Finset V) : mass d x + mass d xᶜ = D := sum_add_sum_compl _ _
  have rest : mass d sᶜ + (mass d tᶜ + mass d rᶜ) = D - k + 2 * D := by
    have hs := comp s
    have ht := comp t
    have hr := comp r
    dsimp [k]
    omega
  calc
    _ = a ^ k * (a ^ (D - k) * b ^ (2 * D)) := by
      rw [← mul_assoc, ← pow_add, Nat.add_sub_of_le hk, mul_pow, pow_mul]
    _ ≤ a ^ k * (b ^ (D - k) * b ^ (2 * D)) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hab _))
    _ = _ := by
      rw [← pow_add, ← rest]
      simp only [price, k, pow_add]
      ac_rfl

/-- Weighted Boolean diagonal bound. The variables have costs d, and
the sum of the local degree budgets is at most the total variable cost.
The three input lists and their local monomials can all differ. -/
theorem diagonal_bound {T : I → Type} [∀ i, Fintype (T i)]
    (d : V → ℕ) (budget : I → ℕ) (spent : (∑ i, budget i) ≤ ∑ v, d v)
    (P Q R : ∀ i, T i → Finset V)
    (cost : ∀ i t, mass d (P i t) + (mass d (Q i t) + mass d (R i t)) ≤ budget i)
    (x y z : U → V → ZMod 2)
    (diag : ∀ u v w, (∀ i, (∑ t : T i, mono (P i t) (x u) *
      (mono (Q i t) (y v) * mono (R i t) (z w))) ≠ 0) ↔ u = v ∧ v = w)
    (a b : ℕ) (hab : a ≤ b) :
    Fintype.card U ^ 3 * (a * b ^ 2) ^ (∑ i, d i) ≤
      (∏ i, (a ^ d i + b ^ d i)) ^ 3 := by
  classical
  let group (P : ∀ i, T i → Finset V) (t : ∀ i, T i) := univ.biUnion fun i => P i (t i)
  have bd := (total d a b).le
  refine SupportPrices.weight_bound (group P) (group Q) (group R)
    (fun s u => mono s (x u)) (fun s v => mono s (y v)) (fun s w => mono s (z w))
    ?_ _ _ _ bd bd bd ?_
  · intro u v w
    simp only [group, mono_union, ← Finset.prod_mul_distrib]
    rw [← Fintype.prod_sum (fun i (t : T i) => mono (P i t) (x u) *
      (mono (Q i t) (y v) * mono (R i t) (z w)))]
    have nz : ∀ j : ZMod 2, j ≠ 0 → j = 1 := by decide
    by_cases e : u = v ∧ v = w
    · rw [if_pos e]
      exact (nz _ (Finset.prod_ne_zero_iff.mpr fun i _ => (diag u v w).mpr e i)).symm
    · rw [if_neg e]
      apply Eq.symm
      by_contra h
      exact e ((diag u v w).mp fun i => Finset.prod_ne_zero_iff.mp h i (mem_univ i))
  · intro t
    refine term_price d hab _ _ _ ?_
    refine (Nat.add_le_add (mass_union d (fun i => P i (t i)) univ)
      (Nat.add_le_add (mass_union d (fun i => Q i (t i)) univ)
        (mass_union d (fun i => R i (t i)) univ))).trans ?_
    rw [← sum_add_distrib, ← sum_add_distrib]
    exact (sum_le_sum fun i _ => cost i (t i)).trans spent

end BooleanFilter

#print axioms BooleanFilter.diagonal_bound
