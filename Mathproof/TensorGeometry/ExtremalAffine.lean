import Mathproof.TensorGeometry.ExtremalTags
import Mathlib.Algebra.Module.ZMod
import Mathlib.Tactic.Group

/-!
# Multiplicative matchings in affine binary extensions

A product determines its output tag by an arbitrary law. Conditional on
the two input tags, the word component of the product may be any affine
map of the two input words. No associativity or splitting is required.
-/

namespace AffineMatching

open Finset BooleanFilter

variable {A I U : Type} [Fintype A] [Fintype I] [Fintype U]

abbrev Bits (I : Type) := I → ZMod 2
abbrev Transform (I : Type) := Bits I →ₗ[ZMod 2] Bits I

private def mask [DecidableEq I] (f : Transform I) (i : I) :=
  univ.filter fun j => f (Pi.single j 1) i ≠ 0

private theorem mask_apply [DecidableEq I] (f : Transform I) (i : I) (x : Bits I) :
    (∑ j ∈ mask f i, x j) = f x i := by
  have reconstruct : (∑ j, x j • (Pi.single j 1 : Bits I)) = x := by
    funext k
    simp [Finset.sum_apply, Pi.single_apply, mul_ite]
  have h := congrArg (fun y => f y i) reconstruct
  simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at h
  rw [← h, mask, sum_filter]
  refine sum_congr rfl fun j _ => ?_
  have eq : ∀ a b : ZMod 2, (if b ≠ 0 then a else 0) = a * b := by decide
  exact eq _ _

private def unitSet (c : ZMod 2) : Finset Unit := if c = 0 then ∅ else univ

private abbrev Terms (c : ZMod 2) (L R S : Finset I) :=
  ↥(unitSet c) ⊕ ↥L ⊕ ↥R ⊕ ↥S

private def pieces (c : ZMod 2) (L R S : Finset I) :
    Terms c L R S → Finset I × Finset I × Finset I
  | .inl _ => (∅, ∅, ∅)
  | .inr (.inl j) => ({j.val}, ∅, ∅)
  | .inr (.inr (.inl j)) => (∅, {j.val}, ∅)
  | .inr (.inr (.inr j)) => (∅, ∅, {j.val})

omit [Fintype I] in
private theorem test (c : ZMod 2) (L R S : Finset I) (x y z : Bits I) :
    (∑ t : Terms c L R S, mono (pieces c L R S t).1 x *
      (mono (pieces c L R S t).2.1 y * mono (pieces c L R S t).2.2 z)) =
      c + ((∑ j ∈ L, x j) + ((∑ j ∈ R, y j) + ∑ j ∈ S, z j)) := by
  simp only [Fintype.sum_sum_type, pieces, mono, prod_empty, prod_singleton, one_mul, mul_one]
  rw [sum_coe_sort L x, sum_coe_sort R y, sum_coe_sort S z,
    sum_coe_sort (unitSet c) (fun _ => (1 : ZMod 2))]
  by_cases h : c = 0
  · simp [unitSet, h]
  · have hc := (show ∀ a : ZMod 2, a ≠ 0 → a = 1 by decide) c h
    simp [hc, unitSet]

/-- The tricolored matching bound for affine word products with an
arbitrary finite tag law. Each ordered tag pair chooses two independent
linear maps and a translation. -/
theorem affine_bound (op : A → A → A) (L R : A → A → Transform I) (h : A → A → Bits I)
    (a b c : U → A) (x y z : U → Bits I)
    (matching : ∀ u v w, (op (a u) (b v) = c w ∧
      L (a u) (b v) (x u) + R (a u) (b v) (y v) + h (a u) (b v) = z w) ↔
      u = v ∧ v = w) :
    Fintype.card U ^ 3 * 4 ^ Fintype.card I ≤
      (Fintype.card A * 3 ^ Fintype.card I) ^ 3 := by
  classical
  let C (e : A × A × A) : Option I → ZMod 2
    | none => if op e.1 e.2.1 = e.2.2 then 1 else 0
    | some i => 1 + h e.1 e.2.1 i
  let P (f : A → A → Transform I) (e : A × A × A) : Option I → Finset I
    | none => ∅
    | some i => mask (f e.1 e.2.1) i
  let S : Option I → Finset I
    | none => ∅
    | some i => {i}
  let T (e : A × A × A) (j : Option I) := Terms (C e j) (P L e j) (P R e j) (S j)
  let block (e : A × A × A) (j : Option I) := pieces (C e j) (P L e j) (P R e j) (S j)
  let cost : Option I → ℕ := fun j => j.elim 0 (fun _ => 1)
  refine TagFilter.tagged_bound (T := T) (fun e j t => (block e j t).1)
    (fun e j t => (block e j t).2.1) (fun e j t => (block e j t).2.2)
    (fun _ => cost) ?_ ?_ a b c x y z ?_
  · intro e
    simp [cost, Fintype.sum_option]
  · intro e j t
    cases j with
    | none =>
      rcases t with t | t | t | t
      · simp [block, pieces, cost]
      · exact False.elim (notMem_empty _ t.property)
      · exact False.elim (notMem_empty _ t.property)
      · exact False.elim (notMem_empty _ t.property)
    | some i =>
      rcases t with t | t | t | t <;> simp [block, pieces, cost]
  · intro u v w
    dsimp only [block, T]
    simp only [test]
    rw [← matching]
    have zero : ∀ j l m n : ZMod 2,
        1 + n + (j + (l + m)) ≠ 0 ↔ j + l + n = m := by decide
    have gate : ∀ p : Prop, ∀ [Decidable p], (if p then (1 : ZMod 2) else 0) ≠ 0 ↔ p := by
      intro p _
      by_cases g : p <;> simp [g]
    simp only [Option.forall, C, P, S, sum_empty, add_zero, gate, sum_singleton,
      mask_apply, zero, funext_iff, Pi.add_apply]

/-- A matching in an arbitrary group extension with binary elementary
abelian kernel. The projection is onto A and the injective additive
parametrization ι has image exactly its kernel. No section is assumed
to be a homomorphism. -/
theorem extension_bound {G : Type} [Group G] [Group A] (π : G →* A)
    (onto : Function.Surjective π) (ι : Bits I → G)
    (inj : Function.Injective ι) (add : ∀ v w, ι (v + w) = ι v * ι w)
    (kernel : ∀ g, π g = 1 ↔ ∃ v, ι v = g)
    (x y z : U → G) (matching : ∀ u v w, x u * y v = z w ↔ u = v ∧ v = w) :
    Fintype.card U ^ 3 * 4 ^ Fintype.card I ≤
      (Fintype.card A * 3 ^ Fintype.card I) ^ 3 := by
  classical
  choose s hs using onto
  let read := Function.invFun ι
  have recover (g : G) (hg : π g = 1) : ι (read g) = g := by
    obtain ⟨v, rfl⟩ := (kernel g).mp hg
    exact congrArg ι (Function.leftInverse_invFun inj v)
  have proj (v : Bits I) : π (ι v) = 1 := (kernel _).mpr ⟨v, rfl⟩
  let word (g : G) := read (g * (s (π g))⁻¹)
  have decode (g : G) : ι (word g) = g * (s (π g))⁻¹ :=
    recover _ (by rw [map_mul, map_inv, hs, mul_inv_cancel])
  let shift (a b : A) := read (s a * s b * (s (a * b))⁻¹)
  have twist (a b : A) : ι (shift a b) = s a * s b * (s (a * b))⁻¹ :=
    recover _ (by rw [map_mul, map_mul, map_inv, hs, hs, hs, mul_inv_cancel])
  let action (a : A) (v : Bits I) := read (s a * ι v * (s a)⁻¹)
  have conj (a : A) (v : Bits I) : ι (action a v) = s a * ι v * (s a)⁻¹ :=
    recover _ (by rw [map_mul, map_mul, map_inv, proj, mul_one, mul_inv_cancel])
  have zero : ι 0 = 1 := by
    have h := add 0 0
    rw [zero_add] at h
    exact mul_left_cancel (h.symm.trans (mul_one (ι 0)).symm)
  let act (a : A) : Bits I →+ Bits I :=
    { toFun := action a
      map_zero' := by apply inj; rw [conj, zero]; group
      map_add' := by
        intro v w
        apply inj
        rw [conj, add, add, conj, conj]
        group }
  have word_mul (g h : G) :
      word g + action (π g) (word h) + shift (π g) (π h) = word (g * h) := by
    apply inj
    rw [add, add, conj, twist, decode, decode, decode, map_mul]
    group
  refine affine_bound (· * ·) (fun _ _ => LinearMap.id)
    (fun a _ => (act a).toZModLinearMap 2) shift
    (π ∘ x) (π ∘ y) (π ∘ z) (word ∘ x) (word ∘ y) (word ∘ z) ?_
  intro u v w
  change (π (x u) * π (y v) = π (z w) ∧
    word (x u) + action (π (x u)) (word (y v)) + shift (π (x u)) (π (y v)) =
      word (z w)) ↔ _
  rw [← map_mul, word_mul, ← matching]
  constructor
  · rintro ⟨hp, hw⟩
    have h := congrArg ι hw
    rw [decode, decode, hp] at h
    exact mul_right_cancel h
  · intro e
    rw [e]
    exact ⟨rfl, rfl⟩

end AffineMatching

#print axioms AffineMatching.affine_bound
#print axioms AffineMatching.extension_bound
