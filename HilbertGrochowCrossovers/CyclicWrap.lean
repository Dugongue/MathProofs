import Mathlib.LinearAlgebra.Prod

namespace NilpotentPowerCompletion

variable {R V : Type*} [Semiring R] [AddCommMonoid V] [Module R V]

/-- On two internal coordinates, follow the second-coordinate edge by the slot map. -/
def wrap (B : Module.End R V) : Module.End R (V × V) :=
  (B.comp (LinearMap.snd R V V)).prod (LinearMap.fst R V V)

theorem wrap_apply (B : Module.End R V) (v : V × V) :
    wrap B v = (B v.2, v.1) := rfl

/-- One complete internal cycle applies the slot map on each coordinate. -/
theorem wrap_square (B : Module.End R V) : wrap B ^ 2 = B.prodMap B := by
  apply LinearMap.ext
  intro v
  simp [pow_two, Module.End.mul_apply, wrap_apply, LinearMap.prodMap_apply]

/-- All even powers of the cyclic wrap repeat the corresponding slot power. -/
theorem wrap_even_power (B : Module.End R V) (n : ℕ) :
    wrap B ^ (2 * n) = (B ^ n).prodMap (B ^ n) := by
  induction n with
  | zero =>
    apply LinearMap.ext
    intro v
    simp
  | succ n ih =>
    rw [Nat.mul_succ, pow_add, ih, wrap_square, pow_succ]
    apply LinearMap.ext
    intro v
    simp [Module.End.mul_apply, LinearMap.prodMap_apply]

/-- The nilpotence bound follows directly from the slot bound. -/
theorem wrap_nilpotent (B : Module.End R V) (n : ℕ) (h : B ^ n = 0) :
    wrap B ^ (2 * n) = 0 := by
  rw [wrap_even_power, h]
  apply LinearMap.ext
  intro v
  simp

end NilpotentPowerCompletion

#print axioms NilpotentPowerCompletion.wrap_square
#print axioms NilpotentPowerCompletion.wrap_even_power
#print axioms NilpotentPowerCompletion.wrap_nilpotent

