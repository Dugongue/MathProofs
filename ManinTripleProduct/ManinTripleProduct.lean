import Mathproof.ManinFixedMarks
import Mathproof.ManinUniversalLine
import Mathlib.LinearAlgebra.Dimension.Free

/-!
# Symmetric triple products for the marked Manin cone

This implements the integral cubic construction in section 1 of the
Manin extension program's SharpSixRetractions. The second summand is
the dual of the output lattice. Evaluation on that summand recovers
twelve times the original quadratic map. No realization theorem for
manifolds is needed for the algebraic statement.
-/

namespace ManinBilinear.TripleProduct
open FixedMarks FixedMachine

variable {M N : Type} [AddCommGroup M] [AddCommGroup N]
    (B : M →ₗ[ℤ] M →ₗ[ℤ] N)

abbrev Lattice (M N : Type) [AddCommGroup N] := M × (N →ₗ[ℤ] ℤ)

def triple (x y z : Lattice M N) : ℤ := 6 * (
  x.2 (B y.1 z.1) + x.2 (B z.1 y.1) +
  y.2 (B x.1 z.1) + y.2 (B z.1 x.1) +
  z.2 (B x.1 y.1) + z.2 (B y.1 x.1))

theorem swap_left (x y z : Lattice M N) : triple B x y z = triple B y x z := by
  unfold triple
  ring

theorem swap_right (x y z : Lattice M N) : triple B x y z = triple B x z y := by
  unfold triple
  ring

def form : Lattice M N →ₗ[ℤ] Lattice M N →ₗ[ℤ] Lattice M N →ₗ[ℤ] ℤ :=
  (AddMonoidHom.mk' (fun x => (AddMonoidHom.mk' (fun y =>
    (AddMonoidHom.mk' (triple B x y) (by
      intro z w
      simp only [triple, Prod.fst_add, Prod.snd_add, map_add, LinearMap.add_apply]
      ring)).toIntLinearMap) (by
        intro y w
        apply LinearMap.ext
        intro z
        change triple B x (y+w) z = triple B x y z + triple B x w z
        simp only [triple, Prod.fst_add, Prod.snd_add, map_add, LinearMap.add_apply]
        ring)).toIntLinearMap) (by
          intro x w
          apply LinearMap.ext
          intro y
          apply LinearMap.ext
          intro z
          change triple B (x+w) y z = triple B x y z + triple B w y z
          simp only [triple, Prod.fst_add, Prod.snd_add, map_add, LinearMap.add_apply]
          ring)).toIntLinearMap

theorem congruences (x y z : Lattice M N) :
    6 ∣ form B x y z ∧ 2 ∣ form B x x y - form B x y y ∧ 24 ∣ 4 * form B x x x := by
  have h (u v w : Lattice M N) : 6 ∣ form B u v w := ⟨_,rfl⟩
  refine ⟨h _ _ _, dvd_trans (by decide : (2 : ℤ) ∣ 6) (dvd_sub (h _ _ _) (h _ _ _)), ?_⟩
  exact mul_dvd_mul (dvd_refl (4 : ℤ)) (h _ _ _)

def squareZero (x : Lattice M N) := ∀ y, form B x x y = 0

theorem test (x : Lattice M N) (d : N →ₗ[ℤ] ℤ) :
    form B x x (0,d) = 12 * d (B x.1 x.1) := by
  change triple B x x (0,d) = _
  simp [triple]
  ring

theorem lift_zero (x : M) (hx : B x x = 0) : squareZero B (x,0) := by
  intro y
  change triple B (x,0) (x,0) y = 0
  simp [triple,hx]

variable [Module.Free ℤ N] [Module.Finite ℤ N]

theorem project_zero (x : Lattice M N) (h : squareZero B x) : B x.1 x.1 = 0 := by
  let e := (Module.finBasis ℤ N).equivFun
  apply e.injective
  rw [map_zero]
  funext i
  let d := (LinearMap.proj i).comp e.toLinearMap
  have he := h (0,d)
  rw [test] at he
  exact (mul_eq_zero.mp he).resolve_left (by decide)

theorem projection (x : M) : (∃ d, squareZero B (x,d)) ↔ B x x = 0 :=
  ⟨fun ⟨d,h⟩ => project_zero B (x,d) h,fun h => ⟨0,lift_zero B x h⟩⟩

theorem marked_cubic :
    ∃ G : FixedImage.Program,
      ∀ n : ℕ, ∀ d : ℤ,
        (∃ x : Lattice (Ambient G) (Out G),
          squareZero (system G) x ∧ mark G n x.1 = d) ↔
            (d ≠ 1 ∧ d ≠ -1) ∨ U n := by
  obtain ⟨G,_,hr⟩ := realization U_re
  refine ⟨G,fun n d => ?_⟩
  rw [← hr]
  constructor
  · rintro ⟨x,hx,he⟩
    exact ⟨x.1,project_zero (system G) x hx,he⟩
  · rintro ⟨x,hx,he⟩
    exact ⟨(x,0),lift_zero (system G) x hx,he⟩

end ManinBilinear.TripleProduct
