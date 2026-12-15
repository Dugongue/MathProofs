# Supporting lemmas in Lean

The five lemmas below were checked in Lean 4.33.0 with Mathlib. They verify particular steps in the written proofs.

* **tableForcing** proves the default-winner rule when each valid opposing witness must belong to a specified set of indices.
* **symmetricContest** establishes one forcing direction of the competing-certificate protocol from the witness and table conditions. The second direction exchanges the roles and complements the outputs.
* **eraseMass** checks the contradiction from simultaneous closeness to two acceptance probabilities separated by a margin.
* **oddDeficit** checks the integer rounding for an odd deficit in the finite minimax lower bound.
* **codeWeight** gives the half-unit loss at a distinguished tuple supporting a mixed word.

The constructions, analytic estimates and full results in the notes are informal mathematical proofs.

~~~lean
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Data.Finset.Card

theorem codeWeight (a b c p : ℝ) (h : 0 ≤ a) (g : a ≤ 1/2)
    (d : b ≤ c-1) (l : p ≤ a*(c-b)) : b+p ≤ c-1/2 := by
  nlinarith [mul_nonneg (show 0 ≤ 1/2-a by linarith) (show 0 ≤ c-b by linarith)]

theorem oddDeficit (d t : ℕ) (hd : d ≤ 2*t) (hodd : d % 2 = 1) :
    d+1 ≤ 2*t := by omega

theorem eraseMass (p u v g : ℝ) (h : 2*g ≤ u-v)
    (hu : u-p < g) (hv : p-v < g) : False := by linarith

theorem tableForcing {I : Type} (c : I → I → Bool)
    (bad : I → Prop) (i : I) (wins : ∀ j, bad j → c i j = true)
    (valid : I → Bool) (hit : ∀ j, valid j = true → bad j) :
    ∀ j, (if c i j then true else !(valid j)) = true := by
  intro j
  cases hc : c i j with
  | true => rfl
  | false =>
    cases hv : valid j with
    | false => rfl
    | true => exact absurd (wins j (hit j hv)) (by simp [hc])

theorem symmetricContest {I W : Type} (c : I → I → Bool)
    (v₁ v₀ : I → W → Bool)
    (ok₁ : (∀ i, ∃ w, v₁ i w = true) ∧
      (∃ i, ∀ j w, v₀ j w = true → c i j = true))
    (T : I → W → I → W → Bool)
    (rule : ∀ i u j w, T i u j w = if c i j then v₁ i u else !(v₀ j w)) :
    ∃ i u, ∀ j w, T i u j w = true := by
  obtain ⟨i, hi⟩ := ok₁.2
  obtain ⟨u, hu⟩ := ok₁.1 i
  refine ⟨i, u, ?_⟩
  intro j w
  rw [rule, hu]
  exact tableForcing c (fun k => v₀ k w = true) i (fun k => hi k w)
    (fun k => v₀ k w) (fun _ h => h) j
~~~
