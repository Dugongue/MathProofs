# Lean companions

13 component theorems passed independent Lean checks. The topological and counting arguments are in the written manuscripts.

## Surgery and slice rank

```lean
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Pi

namespace SliceSurgery

/-- Equations on a primary cohomology group cut out the kernel of their joint evaluation. -/
theorem slice_probe_kernel {K V : Type*} [Field K] [AddCommGroup V] [Module K V]
    {n : ℕ} (probe : Fin n → V →ₗ[K] K) (x : V) :
    x ∈ LinearMap.ker (LinearMap.pi probe) ↔ ∀ i, probe i x = 0 := by
  rw [LinearMap.mem_ker]
  exact ⟨fun h i => congrFun h i, fun h => funext h⟩

/-- A collection of scalar probes can remove at most one dimension per probe. -/
theorem slice_probe_budget {K V : Type*} [Field K] [AddCommGroup V] [Module K V]
    [FiniteDimensional K V] {n : ℕ} (probe : Fin n → V →ₗ[K] K) :
    Module.finrank K V ≤ n + Module.finrank K (LinearMap.ker (LinearMap.pi probe)) := by
  calc
    Module.finrank K V =
        Module.finrank K (LinearMap.range (LinearMap.pi probe)) +
          Module.finrank K (LinearMap.ker (LinearMap.pi probe)) :=
      (LinearMap.finrank_range_add_finrank_ker _).symm
    _ ≤ n + Module.finrank K (LinearMap.ker (LinearMap.pi probe)) := by
      exact Nat.add_le_add_right
        (by simpa only [Module.finrank_fintype_fun_eq_card, Fintype.card_fin] using
          (Submodule.finrank_le (LinearMap.range (LinearMap.pi probe)))) _

end SliceSurgery
```

## Matrix completion and Whitehead arithmetic

```lean
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Prod

namespace WhiteheadPointCounts

abbrev Vec2 (R : Type*) := R × R
abbrev TwoBlocks (R : Type*) := Vec2 R × Vec2 R

def dot {R : Type*} [CommSemiring R] (x y : Vec2 R) : R :=
  x.1 * y.1 + x.2 * y.2

def mixed {R : Type*} [CommSemiring R] (sign : R) (x y : TwoBlocks R) : R :=
  dot x.1 y.2 + sign * dot y.1 x.2

def leftFirst {R : Type*} [CommSemiring R] : TwoBlocks R := ((1, 0), (0, 0))
def leftSecond {R : Type*} [CommSemiring R] : TwoBlocks R := ((0, 1), (0, 0))
def rightFirst {R : Type*} [CommSemiring R] : TwoBlocks R := ((0, 0), (1, 0))
def rightSecond {R : Type*} [CommSemiring R] : TwoBlocks R := ((0, 0), (0, 1))

/-- Four pure-slot constraints identify a Whitehead observation with a matrix entry. -/
theorem constrained_bracket_pair
    {R : Type*} [CommSemiring R] (sign observed : R) (x y : TwoBlocks R) :
    (mixed sign leftFirst x = 0 ∧ mixed sign leftSecond x = 0 ∧
      mixed sign y rightFirst = 0 ∧ mixed sign y rightSecond = 0 ∧
      mixed sign x y = observed) ↔
      (x.2 = (0, 0) ∧ y.1 = (0, 0) ∧ dot x.1 y.2 = observed) := by
  constructor
  · rintro ⟨hx1, hx2, hy1, hy2, hxy⟩
    have hx : x.2 = (0, 0) := Prod.ext
      (by simpa [mixed, leftFirst, dot] using hx1)
      (by simpa [mixed, leftSecond, dot] using hx2)
    have hy : y.1 = (0, 0) := Prod.ext
      (by simpa [mixed, rightFirst, dot] using hy1)
      (by simpa [mixed, rightSecond, dot] using hy2)
    exact ⟨hx, hy, by simpa [mixed, hx, hy, dot] using hxy⟩
  · rintro ⟨hx, hy, hxy⟩
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · simp [mixed, leftFirst, dot, hx]
    · simp [mixed, leftSecond, dot, hx]
    · simp [mixed, rightFirst, dot, hy]
    · simp [mixed, rightSecond, dot, hy]
    · simpa [mixed, hx, hy, dot] using hxy

def leftScalar {R : Type*} [CommSemiring R] (x : R) : TwoBlocks R :=
  ((x, 0), (0, 0))

def rightScalar {R : Type*} [CommSemiring R] (x : R) : TwoBlocks R :=
  ((0, 0), (x, 0))

/-- The scalar multiplication gate has exactly the usual algebraic relation. -/
theorem scalar_multiply_constraint
    {R : Type*} [CommRing R] (sign x y z : R) :
    mixed sign (leftScalar x) (rightScalar y) - mixed sign (leftScalar z) rightFirst = 0 ↔
      x * y = z := by
  simp [mixed, leftScalar, rightScalar, rightFirst, dot, sub_eq_zero]

/-- The scalar addition gate has exactly the usual algebraic relation. -/
theorem scalar_add_constraint
    {R : Type*} [CommRing R] (sign x y z : R) :
    mixed sign (leftScalar x) rightFirst + mixed sign (leftScalar y) rightFirst -
      mixed sign (leftScalar z) rightFirst = 0 ↔ x + y = z := by
  simp [mixed, leftScalar, rightFirst, dot, sub_eq_zero]

theorem binary_guard
    {R : Type*} [CommRing R] [IsDomain R] (x : R) :
    x * (x - 1) = 0 ↔ x = 0 ∨ x = 1 := by
  rw [mul_eq_zero, sub_eq_zero]

end WhiteheadPointCounts
```

## Marked motif counts

```lean
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.GroupWithZero.Basic

open scoped BigOperators

namespace MarkedMotifCounts

variable {I V K : Type*} [Fintype I] [DecidableEq I] [Field K]

/-- The vector encoding a single vertex of the target graph. -/
def basisLabel (i : I) : I → K :=
  fun j => if j = i then 1 else 0

omit [Fintype I] in
theorem basisLabel_injective : Function.Injective (basisLabel (I := I) (K := K)) := by
  intro i j h
  by_contra hne
  have hv := congrFun h i
  simp [basisLabel, hne] at hv

/-- The vertex equations select exactly a single coordinate vector. -/
def VertexEquations (x : I → K) : Prop :=
  (∀ i, x i * x i = x i) ∧
  (∀ i j, i ≠ j → x i * x j = 0) ∧
  (∑ i, x i) = 1

theorem vertexEquations_iff (x : I → K) :
    VertexEquations x ↔ ∃ i, x = basisLabel i := by
  classical
  constructor
  · rintro ⟨hid, hpair, hsum⟩
    have hex : ∃ i, x i ≠ 0 := by
      by_contra hn
      simp only [not_exists, not_not] at hn
      have hz : (∑ i, x i) = 0 := Finset.sum_eq_zero (fun i _ => hn i)
      exact zero_ne_one (hz.symm.trans hsum)
    obtain ⟨i, hi⟩ := hex
    have hmul : x i * (x i - 1) = 0 := by
      rw [mul_sub, mul_one, hid i, sub_self]
    have hone : x i = 1 := sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left hi)
    refine ⟨i, funext fun j => ?_⟩
    by_cases hji : j = i
    · subst j
      simpa [basisLabel] using hone
    · have hz : x j = 0 := (mul_eq_zero.mp (hpair j i hji)).resolve_right hi
      simp [basisLabel, hji, hz]
  · rintro ⟨i, rfl⟩
    refine ⟨?_, ?_, ?_⟩
    · intro j
      by_cases h : j = i <;> simp [basisLabel, h]
    · intro j k hjk
      by_cases h : j = i
      · have hk : k ≠ i := fun hk => hjk (h.trans hk.symm)
        simp [basisLabel, hk]
      · simp [basisLabel, h]
    · simp [basisLabel]

/-- Evaluate the adjacency component of the Whitehead pairing. -/
def readout (M : I → I → K) (x y : I → K) : K :=
  ∑ i, ∑ j, x i * M i j * y j

theorem readout_basis (M : I → I → K) (i j : I) :
    readout M (basisLabel i) (basisLabel j) = M i j := by
  classical
  unfold readout
  rw [Finset.sum_eq_single i]
  · rw [Finset.sum_eq_single j]
    · simp [basisLabel]
    · intro k _ hk
      simp [basisLabel, hk]
    · simp
  · intro k _ hk
    simp [basisLabel, hk]
  · simp

def nonedgeEntry (B : I → I → Prop) [DecidableRel B] (i j : I) : K :=
  if B i j then 0 else 1

def EncodedAssignments (K : Type*) [Field K] (E : V → V → Prop)
    (B : I → I → Prop) [DecidableRel B] :=
  { x : V → I → K // (∀ a, VertexEquations (x a)) ∧
      ∀ a b, E a b → readout (nonedgeEntry B) (x a) (x b) = 0 }

def GraphAssignments (E : V → V → Prop) (B : I → I → Prop) :=
  { f : V → I // ∀ a b, E a b → B (f a) (f b) }

noncomputable def labelOf {x : I → K} (h : VertexEquations x) : I :=
  Classical.choose ((vertexEquations_iff x).mp h)

theorem labelOf_spec {x : I → K} (h : VertexEquations x) :
    x = basisLabel (labelOf h) :=
  Classical.choose_spec ((vertexEquations_iff x).mp h)

/-- The finite equations have precisely the graph homomorphisms as solutions. -/
noncomputable def assignmentEquiv (E : V → V → Prop) (B : I → I → Prop)
    [DecidableRel B] : EncodedAssignments K E B ≃ GraphAssignments E B where
  toFun x := ⟨fun a => labelOf (x.property.1 a), fun a b h => by
    have hw := x.property.2 a b h
    rw [labelOf_spec (x.property.1 a), labelOf_spec (x.property.1 b), readout_basis] at hw
    by_contra! hn
    simp [nonedgeEntry, hn] at hw⟩
  invFun f := ⟨fun a => basisLabel (f.val a), ⟨fun a =>
    (vertexEquations_iff _).mpr ⟨f.val a, rfl⟩, fun a b h => by
      rw [readout_basis]
      simp [nonedgeEntry, f.property a b h]⟩⟩
  left_inv x := Subtype.ext (funext fun a => (labelOf_spec (x.property.1 a)).symm)
  right_inv f := Subtype.ext (funext fun a =>
    basisLabel_injective ((labelOf_spec
      ((vertexEquations_iff (basisLabel (K := K) (f.val a))).mpr ⟨f.val a, rfl⟩)).symm))

/-- Equality of cardinalities follows from the explicit assignment equivalence. -/
theorem assignmentCard [Fintype V]
    (E : V → V → Prop) (B : I → I → Prop) [DecidableRel B]
    [Fintype (EncodedAssignments K E B)] [Fintype (GraphAssignments E B)] :
    Fintype.card (EncodedAssignments K E B) = Fintype.card (GraphAssignments E B) :=
  Fintype.card_congr (assignmentEquiv E B)

end MarkedMotifCounts
```

## Quantitative Lens stability

```lean
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace QuantitativeLensFace

open scoped BigOperators

/-- Each marked rectangle contributes the three gluing monomials of the Lens. -/
theorem deficiency_expansion (x y z w : ℚ) :
    x*z*w*(x*y-z*w)^2 =
      x^3*y^2*z*w-2*x^2*y*z^2*w^2+x*z^3*w^3 := by
  ring

/-- A rank-one replacement at a positive pivot is controlled by the
same Lens deficiency with five positive factors. -/
theorem weighted_pivot_bound (l x y z w : ℚ)
    (hl : 0 < l) (hx : l ≤ x) (hz : l ≤ z) (hw : l ≤ w) :
    l^5*(y-z*w/x)^2 ≤ x*z*w*(x*y-z*w)^2 := by
  have hp : 0 < x := lt_of_lt_of_le hl hx
  have hr : x^3*z*w*(y-z*w/x)^2 = x*z*w*(x*y-z*w)^2 := by
    field_simp [ne_of_gt hp]
    <;> ring
  rw [← hr]
  apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
  calc
    l^5 = l^3*l*l := by ring
    _ ≤ x^3*z*w := by
      apply mul_le_mul
      · exact mul_le_mul (pow_le_pow_left₀ hl.le hx 3) hz hl.le (by positivity)
      · exact hw
      · exact hl.le
      · exact mul_nonneg (pow_nonneg hp.le _) (hl.le.trans hz)

/-- If the fourth corner vanishes, the three support entries give a
seventh-power gap in the defect even for non-unit weights. -/
theorem missing_corner_gap (l x z w : ℚ)
    (hl : 0 < l) (hx : l ≤ x) (hz : l ≤ z) (hw : l ≤ w) :
    l^7 ≤ x*z*w*(x*0-z*w)^2 := by
  rw [deficiency_expansion]
  simp only [zero_pow (by decide : 2 ≠ 0), mul_zero, zero_mul, sub_zero, zero_add]
  have hx0 : 0 ≤ x := hl.le.trans hx
  have hz0 : 0 ≤ z := hl.le.trans hz
  calc
    l^7 = l*l^3*l^3 := by ring
    _ ≤ x*z^3*w^3 :=
      mul_le_mul (mul_le_mul hx (pow_le_pow_left₀ hl.le hz 3) (by positivity) hx0)
        (pow_le_pow_left₀ hl.le hw 3) (by positivity) (by positivity)

/-- On binary matrices the Lens deficiency is the difference between
the three-edge rectangle count and the four-edge rectangle count. -/
theorem binary_count_difference {R C : Type*} [Fintype R] [Fintype C]
    (M : R → C → ℚ) (hM : ∀ a b, M a b = 0 ∨ M a b = 1) :
    (∑ a, ∑ u, ∑ b, ∑ v, M a b * M a v * M u b *
      (M a b * M u v - M a v * M u b)^2) =
      (∑ a, ∑ u, ∑ b, ∑ v, M a b * M a v * M u b) -
      (∑ a, ∑ u, ∑ b, ∑ v, M a b * M a v * M u b * M u v) := by
  classical
  simp only [← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro u _
  apply Finset.sum_congr rfl
  intro b _
  apply Finset.sum_congr rfl
  intro v _
  rcases hM a b with hx | hx <;> rcases hM a v with hz | hz <;>
    rcases hM u b with hw | hw <;> rcases hM u v with hy | hy <;>
    norm_num [hx, hz, hw, hy]

end QuantitativeLensFace
```

