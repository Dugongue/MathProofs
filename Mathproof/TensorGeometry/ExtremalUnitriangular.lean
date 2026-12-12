import Mathproof.TensorGeometry.ExtremalQuadratic

/-!
# Multiplicative matchings in binary upper unitriangular matrices

A nondecreasing potential on the ordered indices assigns each strict
upper slot the difference of its endpoint potentials. The weights along
every two-edge path then add to the weight of its output. This supplies
the Boolean tensor bound with a family of test prices on actual matrix
products.
-/

namespace UpperMatching

open Finset

variable {I U : Type} [LinearOrder I] [Fintype I] [Fintype U]

/-- Diagonal entries are one and all lower entries are zero. -/
def UnitUpper (x : Matrix I I (ZMod 2)) : Prop :=
  ∀ i j, j ≤ i → x i j = if i = j then 1 else 0

/-- Strict upper entries, indexed by their two endpoints. -/
abbrev Slot (I : Type) [LinearOrder I] := {e : I × I // e.1 < e.2}

private def paths (e : Slot I) : Finset (Slot I × Slot I) :=
  univ.filter fun a => a.1.val.1 = e.val.1 ∧ a.2.val.2 = e.val.2 ∧ a.1.val.2 = a.2.val.1

private def readSlot (x : Matrix I I (ZMod 2)) (e : Slot I) : ZMod 2 := x e.val.1 e.val.2

omit [Fintype I] in
private lemma lower {x : Matrix I I (ZMod 2)} (hx : UnitUpper x)
    {i j : I} (h : j < i) : x i j = 0 := by
  rw [hx i j h.le, if_neg h.ne']

private lemma product_lower {x y : Matrix I I (ZMod 2)} (hx : UnitUpper x) (hy : UnitUpper y) :
    UnitUpper (x * y) := by
  intro i j h
  rw [Matrix.mul_apply, Finset.sum_eq_single i]
  · simp [hx i i le_rfl, hy i j h]
  · intro k _ hk
    rcases lt_or_gt_of_ne hk with hl | hr
    · rw [lower hx hl, zero_mul]
    · rw [lower hy (lt_of_le_of_lt h hr), mul_zero]
  · simp

private lemma path_sum (x y : Matrix I I (ZMod 2)) (e : Slot I) :
    (∑ a ∈ paths e, readSlot x a.1 * readSlot y a.2) =
      ∑ k ∈ univ.filter (fun k => e.val.1 < k ∧ k < e.val.2),
        x e.val.1 k * y k e.val.2 := by
  refine Finset.sum_bij (fun a _ => a.1.val.2) ?_ ?_ ?_ ?_
  · intro a ha
    obtain ⟨h1, h2, h3⟩ := (mem_filter.mp ha).2
    refine mem_filter.mpr ⟨mem_univ _, ?_, ?_⟩
    · rw [← h1]; exact a.1.property
    · rw [h3, ← h2]; exact a.2.property
  · intro a ha b hb he
    obtain ⟨a1, a2, a3⟩ := (mem_filter.mp ha).2
    obtain ⟨b1, b2, b3⟩ := (mem_filter.mp hb).2
    exact Prod.ext (Subtype.ext (Prod.ext (a1.trans b1.symm) he))
      (Subtype.ext (Prod.ext (a3.symm.trans (he.trans b3)) (a2.trans b2.symm)))
  · intro k hk
    obtain ⟨h1, h2⟩ := (mem_filter.mp hk).2
    exact ⟨(⟨(e.val.1, k), h1⟩, ⟨(k, e.val.2), h2⟩),
      mem_filter.mpr ⟨mem_univ _, rfl, rfl, rfl⟩, rfl⟩
  · intro a ha
    obtain ⟨h1, h2, h3⟩ := (mem_filter.mp ha).2
    simp only [readSlot, h1, h2, h3]

private lemma product_upper {x y : Matrix I I (ZMod 2)} (hx : UnitUpper x) (hy : UnitUpper y) :
    readSlot (x * y) = BinaryProduct.law paths (readSlot x) (readSlot y) := by
  funext e
  unfold BinaryProduct.law
  rw [path_sum, Finset.sum_filter]
  rcases e with ⟨⟨i, j⟩, hij⟩
  change i < j at hij
  change (x * y) i j = x i j + y i j + ∑ k, if i < k ∧ k < j then x i k * y k j else 0
  rw [Matrix.mul_apply]
  have atom (k : I) : x i k * y k j =
      (if k = j then x i j else 0) + (if k = i then y i j else 0) +
        (if i < k ∧ k < j then x i k * y k j else 0) := by
    rcases lt_trichotomy k i with h | h | h
    · simp [lower hx h, h.ne, (h.trans hij).ne]
    · subst k; simp [hx i i le_rfl, hij.ne]
    · rcases lt_trichotomy k j with h' | h' | h'
      · simp [h, h', h.ne', h'.ne]
      · subst k; simp [hy j j le_rfl, hij.ne']
      · simp [lower hy h', h.ne', h'.ne']
  rw [Finset.sum_congr rfl (fun k _ => atom k)]
  simp only [Finset.sum_add_distrib, Finset.sum_ite_eq', mem_univ, if_true]

/-- The cost of sending a bit between the endpoints of a strict upper slot. -/
def distance (t : I → ℕ) (e : Slot I) := t e.val.2 - t e.val.1

/-- All monotone placements of the indices on the integer line give
simultaneous bounds on an induced multiplicative matching. -/
theorem potential_bound (t : I → ℕ) (ht : Monotone t)
    (x y z : U → Matrix I I (ZMod 2))
    (hx : ∀ u, UnitUpper (x u)) (hy : ∀ u, UnitUpper (y u)) (hz : ∀ u, UnitUpper (z u))
    (matching : ∀ u v w, x u * y v = z w ↔ u = v ∧ v = w)
    (a b : ℕ) (hab : a ≤ b) :
    Fintype.card U ^ 3 * (a * b ^ 2) ^ (∑ e, distance t e) ≤
      (∏ e, (a ^ distance t e + b ^ distance t e)) ^ 3 := by
  refine BinaryProduct.matching_bound paths (distance t) ?_
    (fun u => readSlot (x u)) (fun v => readSlot (y v)) (fun w => readSlot (z w)) ?_ a b hab
  · intro e l hl
    obtain ⟨h1, h2, h3⟩ := (mem_filter.mp hl).2
    have h4 := ht l.1.property.le
    have h5 := ht l.2.property.le
    unfold distance
    rw [h1, h2, h3]
    rw [h1, h3] at h4
    rw [h2] at h5
    omega
  · intro u v w
    rw [← product_upper (hx u) (hy v), ← matching]
    constructor
    · intro h
      ext i j
      rcases lt_or_ge i j with hlt | hge
      · exact congrFun h ⟨(i, j), hlt⟩
      · rw [product_lower (hx u) (hy v) i j hge, hz w i j hge]
    · intro h
      rw [h]

end UpperMatching

#print axioms UpperMatching.potential_bound
