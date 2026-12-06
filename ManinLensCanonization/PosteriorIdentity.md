# Posterior mass identity in Lean

This theorem checks the summation identity used to prevent auxiliary posterior states from entering an exact prior fibre. The complete channel construction and its computational properties have separate written proofs. The theorem below was checked with Lean 4.33.0 and Mathlib, with only the standard axiom dependencies of classical choice, quotient soundness and propositional extensionality.

~~~lean
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Tactic

theorem posterior_mass_probe
    (a b q : ℕ → ℝ) (t w : ℝ)
    (ht : 0 < t) (hb : ∀ j, 0 < b j) (hq : ∀ j, 0 < q j)
    (ha : HasSum a (1 - w)) (hsb : HasSum b 1) (hsq : HasSum q 1) :
    HasSum (fun j : ℕ =>
      ((t * b j / (q j + t * b j)) * a j + b j * w) /
        (t * b j / (q j + t * b j))) 1 ↔ w = 0 := by
  have hm : HasSum (fun j : ℕ => a j + w * (b j + q j / t))
      ((1 - w) + w * (1 + 1 / t)) :=
    ha.add ((hsb.add (hsq.div_const t)).mul_left w)
  have hv : (1 - w) + w * (1 + 1 / t) = 1 + w / t := by ring
  rw [hv] at hm
  have hs : HasSum (fun j : ℕ =>
      ((t * b j / (q j + t * b j)) * a j + b j * w) /
        (t * b j / (q j + t * b j))) (1 + w / t) := by
    convert hm using 1
    funext j
    have hbt : 0 < t * b j := mul_pos ht (hb j)
    have hp : 0 < q j + t * b j := add_pos (hq j) hbt
    field_simp [ne_of_gt ht, ne_of_gt (hb j), ne_of_gt hbt, ne_of_gt hp]
    <;> ring
  constructor
  · intro h
    have hval := h.unique hs
    have hdiv : w / t = 0 := by linarith only [hval]
    exact (div_eq_zero_iff.mp hdiv).resolve_right (ne_of_gt ht)
  · rintro rfl
    simpa using hs
~~~
