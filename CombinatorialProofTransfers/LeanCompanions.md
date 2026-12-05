# Lean companions

These four Mathlib sources certify thirteen component statements. The graph, geometric and asymptotic arguments are given in the written proofs.

## Regular graph count isolation

```lean
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Pi

open scoped BigOperators

namespace RegularGraphCountIsolation

def incidenceVector {Q : Type*} [DecidableEq Q] (z i s : Q) : ℤ :=
  (if s = z then 1 else 0) - (if s = i then 1 else 0)

/-- The full switch coefficient is one if every vertex has at least two
incidences, all incidences at a vertex share the positive label, and the
negative labels at that vertex are distinct. -/
theorem uniqueLabelContribution
    {V Q : Type*} [Fintype V] [DecidableEq V] [Fintype Q] [DecidableEq Q]
    (I : V → Type*) [∀ v, Fintype (I v)]
    (z : Q) (label : ∀ v, I v → Q)
    (unused : ∀ v e, label v e ≠ z)
    (distinct : ∀ v, Function.Injective (label v))
    (two : ∀ v, ∃ i j : I v, i ≠ j) :
    (∑ s : V → Q, ∏ v, ∏ e : I v, incidenceVector z (label v e) (s v)) = 1 := by
  classical
  let allZero : V → Q := fun _ => z
  rw [Finset.sum_eq_single allZero]
  · simp [allZero, incidenceVector, fun v e => Ne.symm (unused v e)]
  · intro s _ hs
    obtain ⟨v, hv⟩ : ∃ v, s v ≠ z := by
      by_contra! h
      exact hs (funext h)
    obtain ⟨i, j, hij⟩ := two v
    obtain ⟨e, he⟩ : ∃ e, s v ≠ label v e := by
      by_cases hi : s v = label v i
      · refine ⟨j, ?_⟩
        intro hj
        exact hij (distinct v (hi.symm.trans hj))
      · exact ⟨i, hi⟩
    refine Finset.prod_eq_zero (Finset.mem_univ v) ?_
    refine Finset.prod_eq_zero (Finset.mem_univ e) ?_
    simp [incidenceVector, hv, he]
  · simp

#print axioms uniqueLabelContribution

def sign (b : Bool) : ℤ := if b then 1 else -1

/-- The signed sum over switch patterns replaces each edge factor with its
difference when each switch occurs exactly once. -/
theorem switchExpansion {E : Type*} [Fintype E] [DecidableEq E]
    (A : E → Bool → ℤ) :
    (∑ x : E → Bool, (∏ e, sign (x e)) * (∏ e, A e (x e))) =
    ∏ e, (A e true - A e false) := by
  have huniv : (Finset.univ : Finset Bool) = {false, true} := by decide
  simp_rw [← Finset.prod_mul_distrib]
  rw [← Fintype.prod_sum (fun e b => sign b * A e b)]
  apply Finset.prod_congr rfl
  intro e _
  rw [huniv]
  simp [sign, sub_eq_add_neg, add_comm]

def flip {E : Type*} [DecidableEq E] (c : E) (x : E → Bool) (e : E) : Bool :=
  if e = c then !(x e) else x e

private theorem flip_involutive {E : Type*} [DecidableEq E] (c : E) :
    Function.Involutive (flip c) := by
  intro x
  funext e
  by_cases he : e = c <;> simp [flip, he]

/-- The full switch coefficient vanishes as soon as any one switch is invisible
to the counted object. -/
theorem invisibleSwitch {E : Type*} [Fintype E] [DecidableEq E]
    (c : E) (L : (E → Bool) → ℤ) (h : ∀ x, L (flip c x) = L x) :
    (∑ x : E → Bool, (∏ e, sign (x e)) * L x) = 0 := by
  have hsign (x : E → Bool) :
      (∏ e, sign (flip c x e)) = -(∏ e, sign (x e)) := by
    have herase : (∏ e ∈ (Finset.univ : Finset E).erase c, sign (flip c x e)) =
        ∏ e ∈ (Finset.univ : Finset E).erase c, sign (x e) := by
      apply Finset.prod_congr rfl
      intro e he
      rw [flip, if_neg (Finset.ne_of_mem_erase he)]
    rw [← Finset.prod_erase_mul _ _ (Finset.mem_univ c),
      ← Finset.prod_erase_mul _ _ (Finset.mem_univ c), herase]
    have hc : sign (flip c x c) = -sign (x c) := by
      simp only [flip]
      cases x c <;> decide
    rw [hc, mul_neg]
  have hsum :
      (∑ x : E → Bool, (∏ e, sign (x e)) * L x) =
        ∑ x : E → Bool, (∏ e, sign (flip c x e)) * L (flip c x) := by
    exact Fintype.sum_equiv (flip_involutive c).toPerm _ _ (fun _ => rfl) |>.symm
  simp_rw [hsign, h, neg_mul, Finset.sum_neg_distrib] at hsum
  omega

#print axioms switchExpansion
#print axioms invisibleSwitch


end RegularGraphCountIsolation

```

## Affine lines and fixed-union sunflowers

```lean
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Abel

open scoped BigOperators

namespace AffineLineSliceRank

abbrev Points (n : ℕ) := Fin n → ZMod 3

/-- The coefficient of the ordered affine line with the chosen additive realization. -/
noncomputable def orientedLine {n : ℕ} {K : Type*} [Field K]
    (realize : Points n →+ K) (x y z : Points n) : K := by
  classical
  exact if x + y + z = 0 then realize (y - x) else 0

/-- An injective realization gives exactly the nonconstant affine-line support. -/
theorem orientedLine_ne_zero_iff {n : ℕ} {K : Type*} [Field K]
    (realize : Points n →+ K) (inj : Function.Injective realize) (x y z : Points n) :
    orientedLine realize x y z ≠ 0 ↔ x + y + z = 0 ∧ x ≠ y := by
  classical
  by_cases h : x + y + z = 0
  · have hn : realize (y - x) = 0 ↔ y = x := by
      rw [← realize.map_zero, inj.eq_iff, sub_eq_zero]
    rw [orientedLine, if_pos h]
    constructor
    · intro hne
      exact ⟨h, fun he => hne (hn.mpr he.symm)⟩
    · rintro ⟨_, hne⟩ hzero
      exact hne (hn.mp hzero).symm
  · simp [orientedLine, h]

/-- Exchanging the first two entries changes the sign of the coefficient. -/
theorem orientedLine_swap {n : ℕ} {K : Type*} [Field K]
    (realize : Points n →+ K) (x y z : Points n) :
    orientedLine realize y x z = -orientedLine realize x y z := by
  classical
  rw [orientedLine, orientedLine, add_comm y x]
  split
  · rw [← map_neg, neg_sub]
  · simp

/-- Cycling the three entries preserves the coefficient. -/
theorem orientedLine_rotate {n : ℕ} {K : Type*} [Field K]
    (realize : Points n →+ K) (x y z : Points n) :
    orientedLine realize y z x = orientedLine realize x y z := by
  classical
  have hsum : y + z + x = x + y + z := by abel
  simp only [orientedLine, hsum]
  split
  next h =>
    apply congrArg realize
    have hthree : y + y + y = 0 := by
      ext i
      change y i + y i + y i = 0
      have hc : (3 : ZMod 3) = 0 := by decide
      calc
        y i + y i + y i = (3 : ZMod 3) * y i := by
          rw [show (3 : ZMod 3) = 1 + 1 + 1 by decide]
          simp only [add_mul, one_mul]
        _ = 0 := by rw [hc, zero_mul]
    rw [← sub_eq_zero]
    calc
      z - y - (y - x) = (x + y + z) - (y + y + y) := by abel
      _ = 0 := by rw [h, hthree, sub_zero]
  next _ => rfl

/-- Strictly positive edge sums are incompatible with a uniform marginal in every slot.
    The finite witness is a list of edges with equal vertex multiplicities in each slot. -/
theorem no_positive_weight_with_uniform_marginals
    {V D I : Type*} [Fintype V] [Fintype D] [Fintype I] [Nonempty D]
    (edge : D → I → V) (weight : V → ℤ) (multiplicity : I → ℤ)
    (balanced : ∀ i, (∑ d, weight (edge d i)) = multiplicity i * ∑ v, weight v)
    (centered : (∑ v, weight v) = 0) :
    ∃ d, (∑ i, weight (edge d i)) ≤ 0 := by
  classical
  have hsum : (∑ d, ∑ i, weight (edge d i)) = 0 := by
    rw [Finset.sum_comm]
    simp [balanced, centered]
  by_contra h
  simp only [not_exists, not_le] at h
  have hpos : 0 < (∑ d, ∑ i, weight (edge d i)) :=
    Finset.sum_pos (fun d _ => h d) Finset.univ_nonempty
  rw [hsum] at hpos
  exact (lt_irrefl 0) hpos

/-- The local fixed-union sunflower condition is odd membership. -/
theorem odd_membership_iff_sunflower_column (a b c : Bool) :
    ((if a then 1 else 0 : ZMod 2) +
      (if b then 1 else 0) + (if c then 1 else 0) = 1) ↔
      (a = true ∨ b = true ∨ c = true) ∧
      (a && b) = (a && c) ∧ (a && b) = (b && c) := by
  cases a <;> cases b <;> cases c <;> decide

end AffineLineSliceRank
```

## Turán moment stability

```lean
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Int.Order.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace TuranMomentStability

open scoped BigOperators

private theorem consecutive_gap_nonneg (x h : ℤ) :
    0 ≤ (x-h)*(x-h-1) := by
  by_cases hx : x ≤ h
  · exact mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  · exact mul_nonneg (by omega) (by omega)

/-- An integral vector has its third moment fixed by its first two moments
when they agree with a vector supported on consecutive integers. -/
theorem consecutive_degree_moments {V : Type*} [Fintype V]
    (d target : V → ℤ) (h : ℤ)
    (htarget : ∀ v, target v = h ∨ target v = h+1)
    (hfirst : ∑ v, d v = ∑ v, target v)
    (hsecond : ∑ v, d v ^ 2 = ∑ v, target v ^ 2) :
    (∀ v, d v = h ∨ d v = h+1) ∧ ∑ v, d v ^ 3 = ∑ v, target v ^ 3 := by
  classical
  have hgap (f : V → ℤ) :
      (∑ v, (f v-h)*(f v-h-1)) =
        (∑ v, f v ^ 2) - (2*h+1)*(∑ v, f v) + (∑ _ : V, h*(h+1)) := by
    calc
      _ = ∑ v, (f v ^ 2 - (2*h+1)*f v + h*(h+1)) := by
        apply Finset.sum_congr rfl
        intro v _
        ring
      _ = _ := by
        rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.mul_sum]
  have htargetZero : (∑ v, (target v-h)*(target v-h-1)) = 0 := by
    apply Finset.sum_eq_zero
    intro v _
    rcases htarget v with ht | ht <;> simp [ht]
  have hzero : (∑ v, (d v-h)*(d v-h-1)) = 0 := by
    rw [hgap, hfirst, hsecond, ← hgap]
    exact htargetZero
  have hd : ∀ v, d v = h ∨ d v = h+1 := by
    intro v
    have hv := (Finset.sum_eq_zero_iff_of_nonneg
      (fun u _ => consecutive_gap_nonneg (d u) h)).mp hzero v (Finset.mem_univ _)
    rcases mul_eq_zero.mp hv with hv | hv
    · exact Or.inl (by omega)
    · exact Or.inr (by omega)
  have hcubic (f : V → ℤ) (hf : ∀ v, f v = h ∨ f v = h+1) :
      (∑ v, f v ^ 3) = (3*h^2+3*h+1)*(∑ v, f v) -
        (∑ _ : V, h*(h+1)*(2*h+1)) := by
    calc
      _ = ∑ v, ((3*h^2+3*h+1)*f v - h*(h+1)*(2*h+1)) := by
        apply Finset.sum_congr rfl
        intro v _
        rcases hf v with hv | hv <;> rw [hv] <;> ring
      _ = _ := by rw [Finset.sum_sub_distrib, Finset.mul_sum]
  exact ⟨hd, by rw [hcubic d hd, hfirst, hcubic target htarget]⟩

/-- The constants in the degree-aware clustering and balancing estimates combine. -/
theorem edit_bound_from_clustering (L p E B C : ℚ)
    (hcluster : E ≤ L + 6*p)
    (hdegrees : B ≤ L + 2*E)
    (hrounding : C ≤ 39*B) :
    E+C ≤ 118*L+474*p := by
  linarith only [hcluster, hdegrees, hrounding]

end TuranMomentStability
```

## Binary matrix completion

```lean
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Data.ZMod.Basic

namespace RankTwoCompletionCounts

structure UnitChart (R : Type*) [CommRing R] where
  value : R
  inverse : R
  firstCopy : R
  secondCopy : R
  secondInverse : R
  tag : R
  crossInverse : R
  firstCopyColumn : R
  secondCopyColumn : R
  firstInverseRow : R
  mul_inverse : value * inverse = 1
  row_equal : firstCopy - secondCopy = 0
  first_copy : firstCopy * inverse = 1
  second_copy : secondCopy * secondInverse = 1
  tag_value : -value + tag = 0
  cross_inverse : crossInverse * tag = 1
  column_equal : firstCopyColumn - secondCopyColumn = 0
  cross_copy : crossInverse * secondCopyColumn = 1
  final_inverse : firstInverseRow * firstCopyColumn = 1

theorem eq_of_mul_eq_one {R : Type*} [CommRing R] {a b c : R}
    (hab : a * b = 1) (hcb : c * b = 1) : a = c := by
  calc
    a = a * (c * b) := by rw [hcb, mul_one]
    _ = c * (a * b) := by ring
    _ = c := by rw [hab, mul_one]

theorem unitChart_unique {R : Type*} [CommRing R] (w : UnitChart R) :
    w.firstCopy = w.value ∧ w.secondCopy = w.value ∧
    w.secondInverse = w.inverse ∧ w.tag = w.value ∧
    w.crossInverse = w.inverse ∧ w.firstCopyColumn = w.value ∧
    w.secondCopyColumn = w.value ∧ w.firstInverseRow = w.inverse := by
  have h₁ : w.firstCopy = w.value := eq_of_mul_eq_one w.first_copy w.mul_inverse
  have h₂ : w.secondCopy = w.value := (sub_eq_zero.mp w.row_equal).symm.trans h₁
  have h₃ : w.secondInverse = w.inverse := by
    apply eq_of_mul_eq_one (b := w.value)
    · simpa [mul_comm, h₂] using w.second_copy
    · simpa [mul_comm] using w.mul_inverse
  have h₄ : w.tag = w.value := by linear_combination w.tag_value
  have h₅ : w.crossInverse = w.inverse := by
    apply eq_of_mul_eq_one (b := w.value)
    · simpa [h₄] using w.cross_inverse
    · simpa [mul_comm] using w.mul_inverse
  have h₆ : w.secondCopyColumn = w.value := by
    apply eq_of_mul_eq_one (b := w.inverse)
    · simpa [mul_comm, h₅] using w.cross_copy
    · exact w.mul_inverse
  have h₇ : w.firstCopyColumn = w.value := (sub_eq_zero.mp w.column_equal).trans h₆
  have h₈ : w.firstInverseRow = w.inverse := by
    apply eq_of_mul_eq_one (b := w.value)
    · simpa [h₇] using w.final_inverse
    · simpa [mul_comm] using w.mul_inverse
  exact ⟨h₁,h₂,h₃,h₄,h₅,h₇,h₆,h₈⟩

theorem shiftedAnd {R : Type*} [CommRing R] (x y z : R)
    (h4 : (4 : R) ≠ 0) (hx : x = 1 ∨ x = -1)
    (hy : y = 1 ∨ y = -1) (hz : z = 1 ∨ z = -1) :
    ((3 : R) + x + y + x * y = 4 + z + z) ↔
      ((z = 1 ∧ x = 1 ∧ y = 1) ∨ (z = -1 ∧ (x = -1 ∨ y = -1))) := by
  have hsign : (1 : R) ≠ -1 := by
    intro h
    apply h4
    linear_combination 2 * h
  have hsign' : (-1 : R) ≠ 1 := Ne.symm hsign
  have h26 : (2 : R) ≠ 6 := by
    intro h
    apply h4
    linear_combination -h
  have h62 : (6 : R) ≠ 2 := Ne.symm h26
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;>
    rcases hz with rfl | rfl <;> norm_num [hsign, hsign', h26, h62]

theorem elliptic_five (x y : ZMod 5) :
    y ^ 2 = x ^ 3 + x ↔ (x = 0 ∨ x = 2 ∨ x = 3) ∧ y = 0 := by
  have h : ∀ a b : Fin 5,
      b ^ 2 = a ^ 3 + a ↔ (a = 0 ∨ a = 2 ∨ a = 3) ∧ b = 0 := by decide
  exact h x y

end RankTwoCompletionCounts

```

