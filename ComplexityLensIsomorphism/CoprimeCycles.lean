import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Basic

namespace ComplexityLensCoprimeDescent

def cycleA : Fin 12 → Fin 12 := ![1, 2, 3, 4, 5, 0, 6, 7, 8, 9, 10, 11]
def cycleB : Fin 12 → Fin 12 := ![1, 2, 0, 4, 5, 3, 7, 6, 9, 8, 11, 10]
def squareIntertwiner : Fin 12 → Fin 12 := ![0, 3, 2, 5, 1, 4, 6, 7, 8, 9, 10, 11]
def cubeIntertwiner : Fin 12 → Fin 12 := ![6, 8, 10, 7, 9, 11, 0, 1, 2, 3, 4, 5]

theorem cycleExample
    : (∃ g : Equiv.Perm (Fin 12), ∀ x,
        g (cycleA (cycleA x)) = cycleB (cycleB (g x))) ∧
      (∃ g : Equiv.Perm (Fin 12), ∀ x,
        g (cycleA (cycleA (cycleA x))) = cycleB (cycleB (cycleB (g x)))) ∧
      ¬ (∃ g : Equiv.Perm (Fin 12), ∀ x, g (cycleA x) = cycleB (g x)) := by
  have hs : Function.Bijective squareIntertwiner := by decide
  have hc : Function.Bijective cubeIntertwiner := by decide
  refine ⟨⟨Equiv.ofBijective squareIntertwiner hs, ?_⟩,
    ⟨Equiv.ofBijective cubeIntertwiner hc, ?_⟩, ?_⟩
  · change ∀ x, squareIntertwiner (cycleA (cycleA x)) =
      cycleB (cycleB (squareIntertwiner x))
    decide
  · change ∀ x, cubeIntertwiner (cycleA (cycleA (cycleA x))) =
      cycleB (cycleB (cycleB (cubeIntertwiner x)))
    decide
  · rintro ⟨g, hg⟩
    have hA : cycleA 6 = 6 := by decide
    have hB : ∀ x : Fin 12, cycleB x ≠ x := by decide
    exact hB (g 6) (by simpa only [hA] using (hg 6).symm)

end ComplexityLensCoprimeDescent
