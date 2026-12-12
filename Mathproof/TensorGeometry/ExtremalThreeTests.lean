import Mathproof.TensorGeometry.ExtremalTripartite
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin

/-!
# Three-party additive tests over an arbitrary field

At each coordinate an additive test rejects when three scores sum to
zero. Suppose every diagonal triple survives all tests and every other
triple is rejected. Following the column-filter approach of OpenAI's
*An exponential bound for sunflowers* (2026), expand the product as a
three-site tensor whose labels are ordered partitions. A tripartite
cover bounds the size of the shared label by Tao's slice rank argument.

The cover need not use identical thresholds. Assigning ties to one site
saves two full boundary layers when the length is a multiple of three.
-/

namespace ThreeTests

open Finset

variable {I U K : Type} [Fintype I] [Fintype U] [Field K]

/-- A term in the tensor expansion assigns each test to one site. -/
def part (c : Fin 3) (t : I → Fin 3) : Finset I :=
  univ.filter fun i => t i = c

lemma parts_sum (t : I → Fin 3) :
    (part 0 t).card + (part 1 t).card + (part 2 t).card = Fintype.card I := by
  have h := Finset.sum_fiberwise univ t (fun _ => (1 : ℕ))
  simpa [Fin.sum_univ_three, part] using h

private lemma expansion [DecidableEq I] (a b c : I → K) :
    (∏ i, (a i + b i + c i)) =
      ∑ t : I → Fin 3, (∏ i ∈ part 0 t, a i) *
        ((∏ i ∈ part 1 t, b i) * ∏ i ∈ part 2 t, c i) := by
  classical
  let f (i : I) (j : Fin 3) := if j = 0 then a i else if j = 1 then b i else c i
  have e (i : I) : a i + b i + c i = ∑ j, f i j := by
    simp [f, Fin.sum_univ_three]
  simp_rw [e]
  rw [Fintype.prod_sum f]
  refine Finset.sum_congr rfl fun t _ => ?_
  simp only [part, Finset.prod_filter, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun i _ => ?_
  have hi : t i = 0 ∨ t i = 1 ∨ t i = 2 := by omega
  rcases hi with h | h | h <;> simp [f, h]

/-- Any cover of the ordered partitions gives a bound on all such tests.
Scores can vary arbitrarily with both the site and the label. -/
theorem cover_bound (a b c : U → I → K)
    (live : ∀ u i, a u i + b u i + c u i ≠ 0)
    (kill : ∀ u v w, ¬ (u = v ∧ v = w) → ∃ i, a u i + b v i + c w i = 0)
    (P Q R : Finset (Finset I))
    (cover : ∀ t, part 0 t ∈ P ∨ part 1 t ∈ Q ∨ part 2 t ∈ R) :
    Fintype.card U ≤ P.card + (Q.card + R.card) := by
  classical
  let d (u : U) := ∏ i, (a u i + b u i + c u i)
  refine TripartiteFilter.support_cover (part 0) (part 1) (part 2) P Q R cover
    (fun s u => (d u)⁻¹ * ∏ i ∈ s, a u i)
    (fun s v => ∏ i ∈ s, b v i) (fun s w => ∏ i ∈ s, c w i) ?_
  intro u v w
  simp only [mul_assoc, ← Finset.mul_sum]
  rw [← expansion]
  by_cases h : u = v ∧ v = w
  · obtain ⟨rfl, rfl⟩ := h
    have hd : d u ≠ 0 := Finset.prod_ne_zero_iff.mpr fun i _ => live u i
    rw [if_pos ⟨rfl, rfl⟩]
    exact (inv_mul_cancel₀ hd).symm
  · obtain ⟨i, hi⟩ := kill u v w h
    rw [if_neg h, Finset.prod_eq_zero (mem_univ i) hi, mul_zero]

/-- The three sites are charged for subsets of successively shifted sizes. -/
def layer (I : Type) [Fintype I] [DecidableEq I] (shift : ℕ) : Finset (Finset I) :=
  univ.filter fun s => 3 * s.card + shift ≤ Fintype.card I

theorem shifted_bound [DecidableEq I] (a b c : U → I → K)
    (live : ∀ u i, a u i + b u i + c u i ≠ 0)
    (kill : ∀ u v w, ¬ (u = v ∧ v = w) → ∃ i, a u i + b v i + c w i = 0) :
    Fintype.card U ≤ (layer I 0).card + ((layer I 1).card + (layer I 2).card) := by
  refine cover_bound a b c live kill _ _ _ fun t => ?_
  simp only [layer, mem_filter, mem_univ, true_and]
  have h := parts_sum t
  omega

end ThreeTests

#print axioms ThreeTests.cover_bound
#print axioms ThreeTests.shifted_bound
