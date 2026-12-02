import Mathlib.NumberTheory.ArithmeticFunction.Moebius

/-! Finite differences recover prime-power weights from factorial determinant
profiles via Möbius inversion. -/

open scoped BigOperators ArithmeticFunction.zeta ArithmeticFunction.Moebius
open Finset

namespace ToricJetRecovery

/-- Cumulative profile with index zero included and the endpoint excluded. -/
def partialSum {R : Type*} [AddCommMonoid R] (f : ℕ → R) (n : ℕ) : R :=
  ∑ i ∈ range n, f i

/-- Forward finite difference. -/
def difference {R : Type*} [Sub R] (f : ℕ → R) (n : ℕ) : R :=
  f (n + 1) - f n

@[simp] theorem partialSum_succ {R : Type*} [AddCommMonoid R] (f : ℕ → R) (n : ℕ) :
    partialSum f (n + 1) = partialSum f n + f n :=
  sum_range_succ _ _

@[simp] theorem difference_partialSum {R : Type*} [AddCommGroup R] (f : ℕ → R) :
    difference (partialSum f) = f := by
  funext n
  simp [difference]

@[simp] theorem second_difference_cumulative {R : Type*} [AddCommGroup R]
    (f : ℕ → R) :
    difference (difference (partialSum (partialSum f))) = f := by
  rw [difference_partialSum, difference_partialSum]

section Ring

variable {R : Type*} [CommRing R]

/-- Prime-power profile with each norm contributing at its own threshold. -/
def hermiteProfile (f : ArithmeticFunction R) : ℕ → R :=
  partialSum (partialSum f)

/-- A twice-cumulative determinant profile built from prime-power weights. -/
def factorialProfile (f : ArithmeticFunction R) : ℕ → R :=
  partialSum (partialSum (⇑(f * (↑ζ : ArithmeticFunction R) : ArithmeticFunction R)))

/-- Take two finite differences, retaining the arithmetic-function zero convention. -/
def secondDifference (D : ℕ → R) : ArithmeticFunction R :=
  ⟨fun n => if n = 0 then 0 else difference (difference D) n, if_pos rfl⟩

theorem hermiteProfile_secondDifference (f : ArithmeticFunction R) :
    secondDifference (hermiteProfile f) = f := by
  ext n
  by_cases h : n = 0
  · subst n
    simp [secondDifference]
  · change (if n = 0 then 0 else difference (difference (hermiteProfile f)) n) = f n
    rw [if_neg h, hermiteProfile, second_difference_cumulative]

theorem profile_secondDifference (f : ArithmeticFunction R) :
    secondDifference (factorialProfile f) = f * (↑ζ : ArithmeticFunction R) := by
  ext n
  by_cases h : n = 0
  · subst n
    simp [secondDifference]
  · change (if n = 0 then 0 else difference (difference (factorialProfile f)) n) = (f * (↑ζ : ArithmeticFunction R)) n
    rw [if_neg h, factorialProfile, second_difference_cumulative]

/-- Möbius inversion of the measured second difference recovers the original weights. -/
theorem recover_prime_power_weights (f : ArithmeticFunction R) :
    secondDifference (factorialProfile f) * (↑μ : ArithmeticFunction R) = f := by
  rw [profile_secondDifference, mul_assoc, ArithmeticFunction.coe_zeta_mul_coe_moebius, mul_one]

theorem factorialProfile_injective :
    Function.Injective (factorialProfile (R := R)) := by
  intro f g h
  calc
    f = secondDifference (factorialProfile f) * (↑μ : ArithmeticFunction R) := (recover_prime_power_weights f).symm
    _ = secondDifference (factorialProfile g) * (↑μ : ArithmeticFunction R) := by rw [h]
    _ = g := recover_prime_power_weights g

theorem factorialProfile_secondDifference_apply (f : ArithmeticFunction R) (n : ℕ) :
    difference (difference (factorialProfile f)) n = ∑ d ∈ n.divisors, f d := by
  rw [factorialProfile, second_difference_cumulative, ArithmeticFunction.coe_mul_zeta_apply]

/-- The Hermite profile is recovered exactly from full determinant data. -/
theorem hermiteProfile_from_factorialProfile (f : ArithmeticFunction R) :
    hermiteProfile (secondDifference (factorialProfile f) * (↑μ : ArithmeticFunction R)) = hermiteProfile f := by
  rw [recover_prime_power_weights]

end Ring
end ToricJetRecovery
