# Fixed-point sets for eighth division in Lean

The affine fixed-point table and a fresh bridge to its exact statement passed Lean with propositional extensionality and quotient soundness. The arithmetic and stable-map results have separate written proofs.

~~~lean
import Mathlib.Data.Fin.Basic

namespace EighthDivision

def act (t k : Fin 8) : Fin 8 :=
  t * k + (if t = 3 ∨ t = 5 then 4 else 0)

theorem fixedPointTable :
    (∀ k : Fin 8, act 7 k = k ↔ k = 0 ∨ k = 4) ∧
    (∀ k : Fin 8, act 3 k = k ↔ k = 2 ∨ k = 6) ∧
    (∀ k : Fin 8, act 5 k = k ↔ k = 1 ∨ k = 3 ∨ k = 5 ∨ k = 7) ∧
    (¬ ∃ k : Fin 8, act 7 k = k ∧ act 3 k = k) := by
  decide

end EighthDivision
~~~
