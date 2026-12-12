import Mathproof.TensorGeometry.ExtremalBoolean

/-!
# Matchings in binary multiplication laws with quadratic corrections

The bound applies to laws with no associativity assumption. In a product
of binary Heisenberg groups it gives a base below 6.872 for a group of
order eight per coordinate. Compare Will Sawin, *Bounds for matchings
in nonabelian groups* (2018).
-/

namespace BinaryProduct

open Finset BooleanFilter

variable {V I U : Type} [Fintype V] [Fintype I] [Fintype U]

/-- Coordinatewise addition plus a bilinear correction in each output. -/
def law (C : V → Finset (V × V)) (x y : V → ZMod 2) (i : V) : ZMod 2 :=
  x i + y i + ∑ e ∈ C i, x e.1 * y e.2

private abbrev Terms (C : V → Finset (V × V)) (i : V) :=
  Option (Option (Option (Option ↥(C i))))

private def parts (C : V → Finset (V × V)) (i : V) :
    Terms C i → Finset V × Finset V × Finset V
  | none => (∅, ∅, ∅)
  | some none => ({i}, ∅, ∅)
  | some (some none) => (∅, {i}, ∅)
  | some (some (some none)) => (∅, ∅, {i})
  | some (some (some (some e))) => ({e.val.1}, {e.val.2}, ∅)

omit [Fintype V] in
private theorem local_test (C : V → Finset (V × V)) (i : V) (x y z : V → ZMod 2) :
    (∑ t : Terms C i, mono (parts C i t).1 x *
      (mono (parts C i t).2.1 y * mono (parts C i t).2.2 z)) ≠ 0 ↔ law C x y i = z i := by
  simp only [Fintype.sum_option, parts, mono, prod_empty, prod_singleton, one_mul, mul_one]
  rw [Finset.sum_coe_sort (C i) (fun e => x e.1 * y e.2)]
  exact (show ∀ a b c d : ZMod 2, 1 + (a + (b + (c + d))) ≠ 0 ↔ a + b + d = c
    by decide) _ _ _ _

/-- The multiplication law may couple any variables whose combined
weight is at most the weight of the affected output. -/
theorem matching_bound (C : V → Finset (V × V)) (d : V → ℕ)
    (filtered : ∀ i, ∀ e ∈ C i, d e.1 + d e.2 ≤ d i)
    (x y z : U → V → ZMod 2)
    (matching : ∀ u v w, law C (x u) (y v) = z w ↔ u = v ∧ v = w)
    (a b : ℕ) (hab : a ≤ b) :
    Fintype.card U ^ 3 * (a * b ^ 2) ^ (∑ i, d i) ≤
      (∏ i, (a ^ d i + b ^ d i)) ^ 3 := by
  refine diagonal_bound (T := Terms C) d d le_rfl (fun i t => (parts C i t).1)
    (fun i t => (parts C i t).2.1) (fun i t => (parts C i t).2.2) ?_ x y z ?_ a b hab
  · intro i t
    rcases t with _ | (_ | (_ | (_ | e)))
    · simp [parts, mass]
    · simp [parts, mass]
    · simp [parts, mass]
    · simp [parts, mass]
    · simpa [parts, mass] using filtered i e.val e.property
  · intro u v w
    simp only [local_test, ← funext_iff]
    exact matching u v w

/-- Three binary coordinate blocks, for the entries (1,2), (2,3), (1,3)
of upper unitriangular matrices. -/
abbrev Blocks (I : Type) := I ⊕ I ⊕ I

/-- Multiplication in a direct power of the binary Heisenberg group. -/
def heisenberg (x y : Blocks I → ZMod 2) : Blocks I → ZMod 2
  | .inl i => x (.inl i) + y (.inl i)
  | .inr (.inl i) => x (.inr (.inl i)) + y (.inr (.inl i))
  | .inr (.inr i) => x (.inr (.inr i)) + y (.inr (.inr i)) + x (.inl i) * y (.inr (.inl i))

private def corrections : Blocks I → Finset (Blocks I × Blocks I)
  | .inl _ => ∅
  | .inr (.inl _) => ∅
  | .inr (.inr i) => {(.inl i, .inr (.inl i))}

private def degree : Blocks I → ℕ
  | .inl _ => 1
  | .inr (.inl _) => 1
  | .inr (.inr _) => 2

/-- A multiplicative matching in n copies of the binary Heisenberg
group has at most (15041 / 320^(4/3))^n labels. -/
theorem heisenberg_bound (x y z : U → Blocks I → ZMod 2)
    (matching : ∀ u v w, heisenberg (x u) (y v) = z w ↔ u = v ∧ v = w) :
    Fintype.card U ^ 3 * 320 ^ (4 * Fintype.card I) ≤ (15041 ^ Fintype.card I) ^ 3 := by
  have ok : ∀ i : Blocks I, ∀ e ∈ corrections i, degree e.1 + degree e.2 ≤ degree i := by
    rintro (i | i | i) e he <;> simp [corrections] at he
    subst e
    exact le_rfl
  have eq (u v : U) : law corrections (x u) (y v) = heisenberg (x u) (y v) := by
    funext i
    rcases i with i | i | i <;> simp [law, corrections, heisenberg]
  have h := matching_bound corrections degree ok x y z
    (fun u v w => by rw [eq]; exact matching u v w) 5 8 (by decide)
  have hsum : (∑ i : Blocks I, degree i) = 4 * Fintype.card I := by
    simp [Fintype.sum_sum_type, degree]
    omega
  have hprod : (∏ i : Blocks I, (5 ^ degree i + 8 ^ degree i)) = 15041 ^ Fintype.card I := by
    simp only [Fintype.prod_sum_type, degree, prod_const, card_univ, ← mul_pow]
    rfl
  rw [hsum, hprod] at h
  exact h

end BinaryProduct

#print axioms BinaryProduct.matching_bound
#print axioms BinaryProduct.heisenberg_bound
