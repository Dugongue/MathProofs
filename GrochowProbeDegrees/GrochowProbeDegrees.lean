import Mathlib.FieldTheory.Minpoly.Field
import Mathlib.Algebra.Module.Submodule.EqLocus
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Logic.Function.Iterate

open Polynomial

namespace GrochowProbeDegrees

/-- A nonzero polynomial of smaller degree than a minimal polynomial cannot
vanish at its root. -/
theorem specialization_eq_zero_iff {F K : Type*} [Field F] [Field K]
    [Algebra F K] (x : K) (f : F[X])
    (h : f.natDegree < (minpoly F x).natDegree) :
    aeval x f = 0 ↔ f = 0 := by
  constructor
  · intro he
    by_contra hf
    exact (not_le_of_gt h) (natDegree_le_of_dvd (minpoly.dvd F x he) hf)
  · rintro rfl
    exact map_zero (aeval x)

/-- Two high-degree parameters have the same vanishing tests on lower-degree
polynomials, including the Pfaffians used to test alternating pencil rank. -/
theorem specialization_agrees {F K L : Type*} [Field F] [Field K] [Field L]
    [Algebra F K] [Algebra F L] (x : K) (y : L) (f : F[X])
    (hx : f.natDegree < (minpoly F x).natDegree)
    (hy : f.natDegree < (minpoly F y).natDegree) :
    aeval x f = 0 ↔ aeval y f = 0 := by
  rw [specialization_eq_zero_iff x f hx, specialization_eq_zero_iff y f hy]

/-- A linear map commuting with an operator and fixing a cyclic vector is the identity. -/
theorem fixed_cyclic_vector {F V : Type*} [Field F] [AddCommGroup V] [Module F V]
    (f s : V →ₗ[F] V) (v : V) (comm : Function.Commute f s)
    (fixed : f v = v)
    (spans : Submodule.span F (Set.range fun n : Nat => (Nat.iterate s n) v) = ⊤) :
    f = LinearMap.id := by
  have h : Submodule.span F (Set.range fun n : Nat => (Nat.iterate s n) v) ≤
      f.eqLocus LinearMap.id := by
    apply Submodule.span_le.mpr
    rintro _ ⟨n, rfl⟩
    apply LinearMap.mem_eqLocus.mpr
    change f ((Nat.iterate s n) v) = (Nat.iterate s n) v
    rw [comm.iterate_right n v, fixed]
  rw [spans] at h
  ext x
  exact LinearMap.mem_eqLocus.mp (h (Submodule.mem_top : x ∈ (⊤ : Submodule F V)))

end GrochowProbeDegrees
