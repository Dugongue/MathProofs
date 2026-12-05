# Linear transformations at a fixed register width

The allowed steps scale registers by separate constants or add one register to another. Every square linear transformation, singular or invertible, is a finite composition of these steps on the original register file.

```lean
import Mathlib.LinearAlgebra.Matrix.Transvection

namespace RegisterBlocks

abbrev Op (s : ℕ) (K : Type*) := (Fin s → K) ⊕ (Fin s × Fin s)
abbrev State (s : ℕ) (K : Type*) := Matrix (Fin s) Unit K

def step {s : ℕ} {K : Type*} [Field K] (x : State s K) (op : Op s K) : State s K :=
  match op with
  | .inl d => fun i j => d i * x i j
  | .inr (a, b) => fun i j => if i = a then x a j + x b j else x i j

def run {s : ℕ} {K : Type*} [Field K] (ops : List (Op s K)) (x : State s K) :=
  ops.foldl step x

theorem same_width {s : ℕ} {K : Type*} [Field K] (A : Matrix (Fin s) (Fin s) K) :
    ∃ ops : List (Op s K), ∀ x : State s K, run ops x = A * x := by
  apply Matrix.diagonal_transvection_induction
    (fun M => ∃ ops : List (Op s K), ∀ x : State s K, run ops x = M * x) A
  · intro d _
    refine ⟨[.inl d], ?_⟩
    intro x
    ext i j
    simp [run, List.foldl, step, Matrix.diagonal_mul]
  · intro t
    by_cases hz : t.c = 0
    · refine ⟨[], ?_⟩
      intro x
      simp [run, Matrix.TransvectionStruct.toMatrix, hz, Matrix.transvection]
    · let d (c : K) := fun i : Fin s => if i = t.i then c else 1
      refine ⟨[.inl (d t.c⁻¹), .inr (t.i, t.j), .inl (d t.c)], ?_⟩
      intro x
      ext i j
      by_cases hi : i = t.i
      · subst i
        simp [run, List.foldl, step, d, Matrix.TransvectionStruct.toMatrix, t.hij.symm,
          mul_add, ← mul_assoc, hz]
      · simp [run, List.foldl, step, d, hi, Matrix.TransvectionStruct.toMatrix]
  · rintro A B ⟨a, ha⟩ ⟨b, hb⟩
    refine ⟨b ++ a, ?_⟩
    intro x
    change (b ++ a).foldl step x = _
    rw [List.foldl_append]
    change run a (run b x) = _
    rw [hb, ha, Matrix.mul_assoc]

end RegisterBlocks
```
