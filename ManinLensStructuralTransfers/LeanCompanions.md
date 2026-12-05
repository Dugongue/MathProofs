# Lean companions

Independent Lean and axiom checks cover 14 component statements. The complete topological and optimization proofs are given in the manuscripts.

## Finite diagrams into the two-sphere

```lean
import Mathlib.CategoryTheory.Types.Basic

open CategoryTheory

universe u v w

namespace SphereDiagram

variable {C : Type u} [Category.{v} C]

/-- A wire for each outgoing arrow, with the circuit equations for composition. -/
def OutgoingWires (F : C ⥤ Type w) (i : C) :=
  { z : ∀ j, (i ⟶ j) → F.obj j //
    ∀ (j k : C) (f : i ⟶ j) (g : j ⟶ k),
      z k (f ≫ g) = F.map g (z j f) }

/-- The wire on the identity forces every other outgoing wire. -/
theorem wire_forced (F : C ⥤ Type w) {i j : C} (z : OutgoingWires F i) (f : i ⟶ j) :
    z.1 j f = F.map f (z.1 i (𝟙 i)) := by
  simpa only [Category.id_comp] using z.2 i j (𝟙 i) f

/-- A compatible assignment is exactly one point of the source object. -/
def identityWireEquiv (F : C ⥤ Type w) (i : C) : OutgoingWires F i ≃ F.obj i where
  toFun z := z.1 i (𝟙 i)
  invFun x := ⟨fun _ f => F.map f x, by
    intro j k f g
    change F.map (f ≫ g) x = F.map g (F.map f x)
    rw [F.map_comp]
    rfl⟩
  left_inv z := by
    apply Subtype.ext
    funext j f
    exact (wire_forced F z f).symm
  right_inv x := by
    change F.map (𝟙 i) x = x
    rw [F.map_id]
    rfl

/-- Cellular precomposition acts on wire indices by actual composition. -/
def pullWires (F : C ⥤ Type w) {i j : C} (f : i ⟶ j)
    (z : OutgoingWires F i) : OutgoingWires F j :=
  ⟨fun _ g => z.1 _ (f ≫ g), by
    intro k l g h
    change z.1 l (f ≫ g ≫ h) = F.map h (z.1 k (f ≫ g))
    rw [← Category.assoc]
    exact z.2 k l (f ≫ g) h⟩

theorem identityWire_natural (F : C ⥤ Type w) {i j : C} (f : i ⟶ j)
    (z : OutgoingWires F i) :
    identityWireEquiv F j (pullWires F f z) = F.map f (identityWireEquiv F i z) := by
  change z.1 j (f ≫ 𝟙 j) = F.map f (z.1 i (𝟙 i))
  rw [Category.comp_id]
  exact wire_forced F z f

theorem pullWires_comp (F : C ⥤ Type w) {i j k : C} (f : i ⟶ j) (g : j ⟶ k)
    (z : OutgoingWires F i) :
    pullWires F (f ≫ g) z = pullWires F g (pullWires F f z) := by
  apply Subtype.ext
  funext l h
  change z.1 l ((f ≫ g) ≫ h) = z.1 l (f ≫ g ≫ h)
  rw [Category.assoc]

/-- In a thin diagram the index substitution is injective, hence the cell maps are inclusions. -/
theorem thin_index_injective {i j k : C} [Subsingleton (j ⟶ k)] (f : i ⟶ j) :
    Function.Injective (fun g : j ⟶ k => f ≫ g) :=
  fun _ _ _ => Subsingleton.elim _ _

end SphereDiagram
```

## Fixed-manifold decoding and readout

```lean
import Mathlib.Data.Fintype.Pi
import Mathlib.Order.Interval.Finset.Fin
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic.FinCases

namespace FixedManifoldMarking

/-- A coefficient in the cyclic group of order four records two Boolean wires. -/
def pack : Bool × Bool → Fin 4
  | (false, false) => 0
  | (true, false) => 1
  | (false, true) => 2
  | (true, true) => 3

def unpack (c : Fin 4) : Bool × Bool :=
  if c = 0 then (false, false) else
  if c = 1 then (true, false) else
  if c = 2 then (false, true) else (true, true)

theorem two_bit_decoder : Function.Bijective pack := by
  have hl : Function.LeftInverse unpack pack := by
    rintro ⟨a, b⟩
    cases a <;> cases b <;> decide
  have hr : Function.RightInverse unpack pack := by
    intro c
    fin_cases c <;> decide
  exact ⟨hl.injective, hr.surjective⟩

/-- A comparator's accepting counter values have cardinality equal to the input. -/
theorem comparator_count {n : ℕ} (code : Fin n) :
    (Finset.univ.filter (fun counter : Fin n => counter < code)).card = (code : ℕ) := by
  have hf : Finset.univ.filter (fun counter : Fin n => counter < code) = Finset.Iio code := by
    ext counter
    simp
  rw [hf]
  exact Fin.card_Iio code

/-- Injective recording of bits by labels of size four needs two positions per label. -/
theorem marking_capacity {bits marks : ℕ}
    (record : (Fin bits → Bool) → (Fin marks → Fin 4)) (inj : Function.Injective record) :
    bits ≤ 2 * marks := by
  have h := Nat.card_le_card_of_injective record inj
  rw [Nat.card_fun, Nat.card_fun] at h
  simp only [Nat.card_eq_fintype_card, Fintype.card_bool, Fintype.card_fin] at h
  rw [show 4 = 2 ^ 2 by decide, ← pow_mul] at h
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp h

end FixedManifoldMarking
```

## Marked surgery and bilinear extraction

```lean
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

open scoped BigOperators

namespace MarkedSurgeryUniversality

/-- The two anchored copies give the same scalar wire. -/
theorem anchored_copy {R : Type*} [Ring R]
    (a b x y : R) (ha : a = 1) (hb : b = 1) :
    x * b - a * y = 0 ↔ x = y := by
  simp [ha, hb, sub_eq_zero]

/-- A coordinate surgery with a marked anchor cuts down to the chosen value. -/
theorem marked_coordinate_cut {R : Type*} [Ring R] {I : Type*}
    (x chosen : I → R) (a : R) (ha : a = 1) :
    (∀ i, x i - chosen i * a = 0) ↔ x = chosen := by
  simp only [ha, mul_one, sub_eq_zero, funext_iff]

/-- Universal testing in an uncut slot retrieves the individual rows. -/
theorem free_slot_extracts_rows {R J : Type*} [Semiring R] [Fintype J]
    (row : J → R) :
    (∀ c : J → R, (∑ j, c j * row j) = 0) ↔ ∀ j, row j = 0 := by
  classical
  constructor
  · intro h j
    let indicator : J → R := fun i => if i = j then 1 else 0
    simpa [indicator, ite_mul] using h indicator
  · intro h c
    simp [h]

end MarkedSurgeryUniversality
```

## Deterministic Lens repair

```lean
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace DeterministicLensRepair

/-- The weighted first-hit probability is unchanged after mixing with first draws outside the union. -/
theorem first_hit_mix (outside union inter : ℝ) (hu : 0 < union)
    (ho : 0 ≤ outside) :
    inter / (outside + union) + (outside / (outside + union)) * (inter / union)
      = inter / union := by
  have htotal : outside + union ≠ 0 := by linarith
  field_simp
  <;> ring

/-- The minimum branch cost is no greater than its weighted mean. -/
theorem some_branch_le_average {ι : Type*} (s : Finset ι) (hne : s.Nonempty)
    (w f : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) :
    ∃ i ∈ s, f i * (∑ j ∈ s, w j) ≤ ∑ j ∈ s, w j * f j := by
  obtain ⟨i, hi, hmin⟩ := s.exists_min_image f hne
  refine ⟨i, hi, ?_⟩
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro j hj
  rw [mul_comm (f i)]
  exact mul_le_mul_of_nonneg_left (hmin j hj) (hw j hj)

/-- Squared weighted Jaccard controls both grouping errors used in the rectangle estimate. -/
theorem two_label_jaccard (h o : ℝ) (hh : 0 ≤ h) (hho : h ≤ o) (ho : o ≤ 1) :
    (h / (2 - h)) ^ 2 ≤ o ^ 2 ∧
      1 - (h / (2 - h)) ^ 2 ≤ 4 * (1 - h) := by
  have hh1 : h ≤ 1 := le_trans hho ho
  have hden : 0 < 2 - h := by linarith
  let j := h / (2 - h)
  change j ^ 2 ≤ o ^ 2 ∧ 1 - j ^ 2 ≤ 4 * (1 - h)
  have hj0 : 0 ≤ j := div_nonneg hh hden.le
  have hjh : j ≤ h := by
    dsimp [j]
    exact (div_le_iff₀ hden).2 (by nlinarith [mul_nonneg hh (sub_nonneg.mpr hh1)])
  have hj1 : j ≤ 1 := le_trans hjh hh1
  refine ⟨(sq_le_sq₀ hj0 (hh.trans hho)).2 (hjh.trans hho), ?_⟩
  have hidentity : (1 - j) * (2 - h) = 2 * (1 - h) := by
    dsimp [j]
    rw [sub_mul, one_mul, div_mul_cancel₀ _ hden.ne']
    ring
  have hsmall : 1 - j ≤ 2 * (1 - h) := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hj1) (sub_nonneg.mpr hh1)]
  calc
    1 - j ^ 2 = (1 - j) * (1 + j) := by ring
    _ ≤ (1 - j) * 2 := mul_le_mul_of_nonneg_left (by linarith) (sub_nonneg.mpr hj1)
    _ ≤ 4 * (1 - h) := by linarith

private theorem interval_abs_cost (a b m s : ℝ) (hal : a ≤ s) (hbr : s ≤ b) :
    |s - m| ≤ |a - m| + |b - m| := by
  have hleft : m - a ≤ |a - m| := by
    rw [abs_sub_comm]
    exact le_abs_self _
  have hright := le_abs_self (b - m)
  have hpa := abs_nonneg (a - m)
  have hpb := abs_nonneg (b - m)
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- The geometric mean symmetrization has at most the sum of the two entry errors. -/
theorem geometric_mean_entry_error (a b m s : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hs : 0 ≤ s) (hprod : s ^ 2 = a * b) :
    |s - m| ≤ |a - m| + |b - m| := by
  rcases le_total a b with hab | hba
  · apply interval_abs_cost
    · apply (sq_le_sq₀ ha hs).1
      rw [hprod]
      nlinarith [mul_nonneg ha (sub_nonneg.mpr hab)]
    · apply (sq_le_sq₀ hs hb).1
      rw [hprod]
      nlinarith [mul_nonneg hb (sub_nonneg.mpr hab)]
  · rw [add_comm]
    apply interval_abs_cost
    · apply (sq_le_sq₀ hb hs).1
      rw [hprod]
      nlinarith [mul_nonneg hb (sub_nonneg.mpr hba)]
    · apply (sq_le_sq₀ hs ha).1
      rw [hprod]
      nlinarith [mul_nonneg ha (sub_nonneg.mpr hba)]

end DeterministicLensRepair
```

