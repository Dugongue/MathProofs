# Formal lemmas for the dimension reduction and the local parameter construction

The first Lean proof concerns the norm of a basis-coordinate vector. The second selects test points so that their natural-number codes are strictly increasing. The geometric construction and the algorithms over local fields are given in the separate mathematical notes.

## The norm of a coordinate vector

```lean
import Mathlib.RingTheory.Norm.Basic

open scoped BigOperators

namespace NormGuard

variable {ι K L : Type*} [Fintype ι] [Field K] [Field L] [Algebra K L]

/-- The field norm of an element written in the coordinates of a finite basis. -/
noncomputable def coordinateNorm (b : Module.Basis ι K L) (x : ι → K) : K :=
  Algebra.norm K (∑ j, x j • b j)

/-- The norm vanishes exactly at the zero coordinate tuple. -/
theorem coordinateNorm_eq_zero_iff (b : Module.Basis ι K L) (x : ι → K) :
    coordinateNorm b x = 0 ↔ x = 0 := by
  unfold coordinateNorm
  rw [Algebra.norm_eq_zero_iff_of_basis b, ← b.equivFun_symm_apply x]
  constructor
  · intro h
    apply b.equivFun.symm.injective
    simpa only [map_zero] using h
  · rintro rfl
    exact map_zero _

/-- Scaling the coordinates scales the norm by the degree of the extension. -/
theorem coordinateNorm_smul (b : Module.Basis ι K L) (c : K) (x : ι → K) :
    coordinateNorm b (c • x) = c ^ Fintype.card ι * coordinateNorm b x := by
  unfold coordinateNorm
  rw [← b.equivFun_symm_apply (c • x), map_smul, Algebra.smul_def, map_mul,
    Algebra.norm_algebraMap_of_basis b, b.equivFun_symm_apply x]

/-- The coordinate pair is nonzero, and its second coordinate selects the boundary. -/
theorem normPencil_boundary (b : Module.Basis ι K L) (x : ι → K)
    (i : ι) (hx : x ≠ 0) :
    (coordinateNorm b x, (x i) ^ Fintype.card ι) ≠ (0, 0) ∧
      ((x i) ^ Fintype.card ι = 0 ↔ x i = 0) := by
  have hNorm : coordinateNorm b x ≠ 0 :=
    fun h => hx ((coordinateNorm_eq_zero_iff b x).mp h)
  refine ⟨fun h => hNorm (congrArg Prod.fst h), pow_eq_zero_iff ?_⟩
  exact Nat.ne_of_gt (Fintype.card_pos_iff.mpr ⟨i⟩)

end NormGuard
```

## Simultaneous selection of local parameters

```lean
import Mathlib.Order.Monotone.Basic

theorem local_coding {α : Type*} (B : ℕ → α → Prop) (h : ℕ → α → ℕ)
    (hunbounded : ∀ i m : ℕ, ∃ x, B i x ∧ m < h i x) :
    ∃ x : ℕ → α, (∀ i, B i (x i)) ∧ StrictMono (fun i => h i (x i)) := by
  classical
  let choose (i m : ℕ) : α := (hunbounded i m).choose
  have spec (i m : ℕ) : B i (choose i m) ∧ m < h i (choose i m) :=
    (hunbounded i m).choose_spec
  let x : ℕ → α := Nat.rec (choose 0 0) (fun i prev => choose (i + 1) (h i prev))
  refine ⟨x, ?_, strictMono_nat_of_lt_succ ?_⟩
  · intro i
    cases i with
    | zero => exact (spec 0 0).1
    | succ i => exact (spec (i + 1) (h i (x i))).1
  · intro i
    exact (spec (i + 1) (h i (x i))).2
```
