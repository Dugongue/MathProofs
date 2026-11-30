import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Finset.Card

namespace RamanujanLensPhase

def affineStep (k : Fin 4) (x : Nat) : Nat :=
  if k.val = 0 then x % 8
  else if k.val = 1 then (7 * x + 2) % 8
  else if k.val = 2 then (5 * x) % 8
  else (3 * x + 2) % 8

theorem local_witnesses_without_common_witness :
    (∀ k : Fin 4, ∃ x : Fin 8, affineStep k x.val = x.val) ∧
    (¬ ∃ x : Fin 8, ∀ k : Fin 4, affineStep k x.val = x.val) ∧
    ((Finset.univ.filter (fun x : Fin 8 => affineStep 0 x.val = x.val)).card = 8) ∧
    ((Finset.univ.filter (fun x : Fin 8 => affineStep 1 x.val = x.val)).card = 2) ∧
    ((Finset.univ.filter (fun x : Fin 8 => affineStep 2 x.val = x.val)).card = 4) ∧
    ((Finset.univ.filter (fun x : Fin 8 => affineStep 3 x.val = x.val)).card = 2) := by
  decide

end RamanujanLensPhase
