import Mathlib.Analysis.Complex.Exponential
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.RingTheory.AlgebraicIndependent.Defs
import Mathlib.RingTheory.Algebraic.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases

/-!
# Four exponentials from independence of logarithms

The assumption is the logarithms case of Schanuel's conjecture on families
of size at most four. This file proves the implication only.

The key step is algebraic. A singular two by two matrix with entries in
the rational span of an algebraically independent family stays singular
under every specialization of the family. Polarization with a rational
coordinate vector gives a rational ratio in one of the two directions.
-/

namespace LogarithmRank

open MvPolynomial

noncomputable section

variable {ι : Type} [Fintype ι]

def form (A : ι → ℚ) : MvPolynomial ι ℚ := ∑ i, C (A i) * X i

theorem subst_form (A : ι → ℚ) (w : ι → ℂ) :
    aeval w (form A) = ∑ i, A i • w i := by
  simp [form, Algebra.smul_def]

theorem split_form (A : ι → ℚ) (w : ι → ℂ) (i : ι) [DecidableEq ι] :
    aeval (fun j => w j + if i = j then 1 else 0) (form A) =
      aeval w (form A) + (A i : ℂ) := by
  simp [subst_form, mul_add, Finset.sum_add_distrib, Algebra.smul_def, mul_ite]

theorem minor {a b c d p q r s : ℂ}
    (m : a * d = b * c) (n : p * s = q * r)
    (t : (a + p) * (d + s) = (b + q) * (c + r)) :
    a * q = p * b ∨ a * r = p * c := by
  apply or_iff_not_imp_left.mpr
  intro h
  have eq : (a*q-p*b)*(a*r-p*c) = 0 := by
    linear_combination a*p*t - (a*p+p^2)*m - (a*p+a^2)*n
  exact sub_eq_zero.mp ((mul_eq_zero.mp eq).resolve_left (sub_ne_zero.mpr h))

theorem specialize {w : ι → ℂ} (hw : AlgebraicIndependent ℚ w)
    (A B E D : ι → ℚ) (i : ι)
    (m : aeval w (form A) * aeval w (form D) = aeval w (form B) * aeval w (form E)) :
    aeval w (form A) * (B i : ℂ) = (A i : ℂ) * aeval w (form B) ∨
    aeval w (form A) * (E i : ℂ) = (A i : ℂ) * aeval w (form E) := by
  classical
  have e : form A * form D = form B * form E := by
    apply (algebraicIndependent_iff_injective_aeval.mp hw)
    simpa only [map_mul] using m
  have spec (z : ι → ℂ) := congrArg (aeval z) e
  have shift (z : ι → ℂ) := spec (fun j => z j + if i = j then 1 else 0)
  simp only [map_mul, split_form] at shift
  apply minor (s := (D i : ℂ)) m _ (shift w)
  simpa only [subst_form, smul_zero, Finset.sum_const_zero, zero_add] using shift (fun _ => 0)

theorem four_exponentials (logs : ∀ (ι : Type) [Fintype ι], Fintype.card ι ≤ 4 → ∀ z : ι → ℂ,
      LinearIndependent ℚ z → (∀ i, IsAlgebraic ℚ (Complex.exp (z i))) →
      AlgebraicIndependent ℚ z)
    {x y u v : ℂ} (hx : x ≠ 0) (hu : u ≠ 0)
    (hy : ∀ q : ℚ, y ≠ (q : ℂ) * x) (hv : ∀ q : ℚ, v ≠ (q : ℂ) * u) :
    ¬ (IsAlgebraic ℚ (Complex.exp (x * u)) ∧ IsAlgebraic ℚ (Complex.exp (x * v)) ∧
       IsAlgebraic ℚ (Complex.exp (y * u)) ∧ IsAlgebraic ℚ (Complex.exp (y * v))) := by
  classical
  rintro ⟨h₀,h₁,h₂,h₃⟩
  let f : Fin 4 → ℂ := ![x*u,x*v,y*u,y*v]
  have alg : ∀ i, IsAlgebraic ℚ (Complex.exp (f i)) := by
    intro i
    fin_cases i
    · exact h₀
    · exact h₁
    · exact h₂
    · exact h₃
  obtain ⟨κ,g,hg,span,lin⟩ := exists_linearIndependent' ℚ f
  let _ := Fintype.ofInjective g hg
  have size : Fintype.card κ ≤ 4 := by simpa using Fintype.card_le_of_injective g hg
  have ind := logs κ size (f ∘ g) lin (fun i => alg (g i))
  have repr (j : Fin 4) : ∃ A : κ → ℚ, aeval (f ∘ g) (form A) = f j := by
    simp only [subst_form]
    apply (Submodule.mem_span_range_iff_exists_fun ℚ).mp
    rw [span]
    exact Submodule.subset_span (Set.mem_range_self j)
  obtain ⟨A,hA⟩ := repr 0
  obtain ⟨B,hB⟩ := repr 1
  obtain ⟨E,hE⟩ := repr 2
  obtain ⟨D,hD⟩ := repr 3
  change _ = x*u at hA
  change _ = x*v at hB
  change _ = y*u at hE
  change _ = y*v at hD
  obtain ⟨i,hi⟩ : ∃ i, A i ≠ 0 := by
    by_contra! eq
    rw [subst_form] at hA
    exact mul_ne_zero hx hu (by simpa [eq] using hA.symm)
  have ai : (A i : ℂ) ≠ 0 := by exact_mod_cast hi
  have h := specialize ind A B E D i (by rw [hA,hB,hE,hD]; ring)
  rw [hA,hB,hE] at h
  rcases h with h | h
  · apply hv (B i / A i)
    rw [Rat.cast_div]
    field_simp
    apply mul_left_cancel₀ hx
    linear_combination -h
  · apply hy (E i / A i)
    rw [Rat.cast_div]
    field_simp
    apply mul_left_cancel₀ hu
    linear_combination -h

end
end LogarithmRank
