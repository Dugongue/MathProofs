# Lean companions

Independent Lean and axiom checks cover 10 component statements. The complete topological and optimization proofs are given in the manuscripts.

## Integral sphere-extension controls

```lean
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

namespace SphereExtensionControl

/-- The integral guard forces both Hopf degrees to vanish. -/
theorem positive_guard {a b : ℤ} (h : a ^ 2 + b ^ 2 = 0) : a = 0 ∧ b = 0 := by
  constructor <;> nlinarith only [h, sq_nonneg a, sq_nonneg b]

/-- Each retained equation gives exactly its original integral residual. -/
theorem guarded_gate {a b f : ℤ} :
    (a ^ 2 + b ^ 2 = 0 ∧ 2 * f + a ^ 2 = 0) ↔ (a = 0 ∧ b = 0 ∧ f = 0) := by
  constructor
  · rintro ⟨hg, hf⟩
    obtain ⟨rfl, rfl⟩ := positive_guard hg
    refine ⟨rfl, rfl, ?_⟩
    simpa using hf
  · rintro ⟨rfl, rfl, rfl⟩
    simp

/-- Dummy loops generate every filler coordinate after any set of optional rows is deleted. -/
theorem masked_monodromy_surjective {ι G : Type*} [AddCommGroup G] (retained : ι → Prop) :
    Function.Surjective (fun v : (ι → G) × (ι → G) =>
      ((fun i : Subtype retained => v.1 i.1), fun i => v.1 i + v.2 i)) := by
  classical
  intro z
  let a (i : ι) : G := if h : retained i then z.1 ⟨i, h⟩ else 0
  refine ⟨(a, fun i => z.2 i - a i), ?_⟩
  apply Prod.ext
  · funext i
    simp [a, i.property]
  · funext i
    change a i + (z.2 i - a i) = z.2 i
    abel

end SphereExtensionControl
```

## Quadratic quotients of closed motif targets

```lean
import Mathlib.LinearAlgebra.Prod

namespace ClosedMotifTargets

variable {R A B C : Type*} [Ring R] [AddCommGroup A] [AddCommGroup B]
  [AddCommGroup C] [Module R A] [Module R B] [Module R C]

/-- A chosen pivot block produces every prescribed quotient output. -/
theorem split_output_surjective (pivot : A ≃ₗ[R] C) (rest : B →ₗ[R] C) :
    Function.Surjective (pivot.toLinearMap.coprod rest) := by
  intro output
  exact ⟨(pivot.symm output, 0), by simp [LinearMap.coprod_apply]⟩

/-- Projection to the other coordinates has one inverse on the kernel of the quotient. -/
theorem unique_pivot_correction (pivot : A ≃ₗ[R] C) (rest : B →ₗ[R] C) (b : B) :
    ∃! a, (a, b) ∈ LinearMap.ker (pivot.toLinearMap.coprod rest) := by
  refine ⟨-pivot.symm (rest b), ?_, ?_⟩
  · simp [LinearMap.mem_ker, LinearMap.coprod_apply]
  · intro a h
    have hsum : pivot a + rest b = 0 := by
      simpa [LinearMap.mem_ker, LinearMap.coprod_apply] using h
    apply pivot.injective
    calc
      pivot a = (pivot a + rest b) + -rest b := by simp [add_assoc]
      _ = -rest b := by rw [hsum, zero_add]
      _ = pivot (-pivot.symm (rest b)) := by simp

end ClosedMotifTargets
```

## Independent product factors and hitting-set budget

```lean
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Card

open scoped BigOperators

namespace SimultaneousSurgery

/-- A product of independent linear factors kills a nonzero complementary block
only if at least one of those factors vanishes identically on its own domain. -/
theorem independent_factor_cuts
    {I K B : Type*} [Fintype I] [CommMonoidWithZero K] [Nontrivial K] [NoZeroDivisors K] {A : I → Type*}
    (l : ∀ i, A i → K) (block : B → K) :
    (∀ (x : ∀ i, A i) y, (∏ i, l i (x i)) * block y = 0) ↔
      (∃ i, ∀ x, l i x = 0) ∨ (∀ y, block y = 0) := by
  classical
  constructor
  · intro cut
    by_cases hh : ∃ i, ∀ x, l i x = 0
    · exact Or.inl hh
    · right
      have nonzero : ∀ i, ∃ x, l i x ≠ 0 := by
        intro i
        by_contra h
        apply hh
        refine ⟨i, ?_⟩
        intro x
        by_contra hx
        exact h ⟨x, hx⟩
      choose x hx using nonzero
      have hprod : (∏ i, l i (x i)) ≠ 0 :=
        Finset.prod_ne_zero_iff.mpr fun i _ => hx i
      intro y
      exact (mul_eq_zero.mp (cut x y)).resolve_left hprod
  · rintro (⟨i, hi⟩ | hb) x y
    · rw [Finset.prod_eq_zero (Finset.mem_univ i) (hi (x i)), zero_mul]
    · rw [hb y, mul_zero]

/-- Under the complementary diagonal budget, the degrees used by any
successful schedule select a hitting set no larger than its total cost. -/
theorem budget_forces_hitting_set
    {I : Type*} [Fintype I] [DecidableEq I]
    (edges : Finset (Finset I)) (used : I → ℕ) (cost width : ℕ)
    (counts : (∑ i, used i) ≤ cost) (budget : cost < width)
    (test : ∀ edge ∈ edges, (∃ i ∈ edge, 0 < used i) ∨ width ≤ cost) :
    ∃ hit : Finset I, hit.card ≤ cost ∧ ∀ edge ∈ edges, ∃ i ∈ edge, i ∈ hit := by
  let hit := Finset.univ.filter fun i => 0 < used i
  refine ⟨hit, ?_, ?_⟩
  · calc
      hit.card = ∑ _i ∈ hit, 1 := by simp
      _ ≤ ∑ i ∈ hit, used i := by
        apply Finset.sum_le_sum
        intro i hi
        exact (Finset.mem_filter.mp hi).2
      _ ≤ ∑ i, used i :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun _ _ _ => Nat.zero_le _
      _ ≤ cost := counts
  · intro edge hedge
    have someHit := (test edge hedge).resolve_right (Nat.not_le.mpr budget)
    obtain ⟨i, hi, hui⟩ := someHit
    exact ⟨i, hi, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hui⟩⟩

end SimultaneousSurgery
```

## Weighted rectangle inequalities

```lean
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
namespace SharpWeightedLensRepair

theorem unit_profile_second_moment (p q overlap : ℝ) (hO : 0 ≤ overlap) :
    (p ^ 2 + q ^ 2) * (1 - overlap) ≤ p ^ 2 + q ^ 2 - 2 * p * q * overlap := by
  nlinarith [mul_nonneg hO (sq_nonneg (p - q))]

theorem symmetrized_rectangle_expansion (b v p q f g : ℝ) :
    (b*p)*(v*q)*(b*f) * (((b*p)*(v*g)) - ((v*q)*(b*f)))^2
      + (v*q)*(b*p)*(v*g) * (((v*q)*(b*f)) - ((b*p)*(v*g)))^2
      = b^3*v^3*p*q*(b*f+v*g)*(p*g-q*f)^2 := by
  ring

theorem overlap_cubic (overlap dist energy : ℝ)
    (hO1 : overlap ≤ 1) (hd : 0 ≤ dist)
    (hE : overlap^2 * dist^3 ≤ 2 * energy) :
    (overlap * dist)^3 ≤ 2 * energy := by
  have hpow : overlap^3 ≤ overlap^2 := by
    simpa [pow_succ] using
      (mul_le_mul_of_nonneg_left hO1 (sq_nonneg overlap))
  calc
    (overlap * dist)^3 = overlap^3 * dist^3 := by ring
    _ ≤ overlap^2 * dist^3 := mul_le_mul_of_nonneg_right hpow (pow_nonneg hd 3)
    _ ≤ 2 * energy := hE

end SharpWeightedLensRepair
```

