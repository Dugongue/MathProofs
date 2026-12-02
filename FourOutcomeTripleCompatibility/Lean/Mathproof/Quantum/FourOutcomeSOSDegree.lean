import Mathproof.Quantum.FourOutcomeCertificate
import Mathlib.Tactic.FinCases

namespace FourOutcomeTriple
open Reflection

/-- The parent amplitudes use at most three projectors per word. -/
theorem parentAmplitude_degree (a : Outcome) (i : Fin 9) :
    ∀ t ∈ parentAmplitude a i, t.1.length ≤ 3 := by
  fin_cases i <;> simp [parentAmplitude]

private theorem word_length : ∀ i : Fin 170, (words[i.val]!).length ≤ 3 := by
  decide +kernel

/-- The residual amplitudes use at most three projectors per word. -/
theorem contactAmplitude_degree (i : Fin 106) :
    ∀ t ∈ contactAmplitude i, t.1.length ≤ 3 := by
  intro t ht
  obtain ⟨j, _, hj⟩ := List.mem_filterMap.mp ht
  change (if bCoeff j i = Coeff.zero then none else some (words[j.val]!,bCoeff j i)) =
    some t at hj
  by_cases h : bCoeff j i = Coeff.zero
  · simp [h] at hj
  · simp only [h, if_false, Option.some.injEq] at hj
    rw [← hj]
    exact word_length j

end FourOutcomeTriple

