# Two-step capacity in a binary presentation

For even positive h, a divisor q of 4h greater than one cannot divide h + 1. The remainder prevents the two capacity terms from reaching the starting exponent.

~~~lean
import Lean

theorem even_profile_capacity (h q : Nat) (hh : 0 < h) (he : 2 ∣ h)
    (hq : 1 < q) (hd : q ∣ 4 * h) :
    (h + 1) / q + (3 * h - 1) / q < (4 * h) / q := by
  have hres : (h + 1) % q ≠ 0 := by
    intro hz
    have hx := Nat.dvd_of_mod_eq_zero hz
    obtain ⟨v, hv⟩ := hx
    have hy : q ∣ 4 * h + 4 := by
      refine ⟨v * 4, ?_⟩
      rw [← Nat.mul_assoc, ← hv]
      omega
    have h4 : q ∣ 4 := (Nat.dvd_add_iff_right hd).2 hy
    have hle := Nat.le_of_dvd (by decide : 0 < 4) h4
    obtain ⟨u, hu⟩ := he
    have hc : q = 2 ∨ q = 3 ∨ q = 4 := by omega
    rcases hc with hh | hh | hh
    · subst q; omega
    · subst q; exact (by decide : ¬ 3 ∣ 4) h4
    · subst q; omega
  apply (Nat.mul_lt_mul_left (by omega : 0 < q)).mp
  rw [Nat.mul_add, Nat.mul_div_cancel_left' hd]
  have h1 := Nat.mod_add_div (h + 1) q
  have h2 := Nat.mod_add_div (3 * h - 1) q
  omega

~~~

## The one-moving-generator argument

The theorem below applies over any field when the fixed-coefficient monomials with invertible \(j+1\) span the algebra. In characteristic zero a presentation with a single moving generator gives that spanning condition directly. In the large-characteristic proof a monic relation bounds the required exponents. Take \(T\) to be the highest graded piece of a level algebra. Every nonzero principal ideal meets \(T\), since a last nonvanishing multiple by a power of the maximal ideal lies in the socle. The image of a lowering derivation has zero intersection with \(T\). The checked theorem then gives \(D(x)=0\).

~~~lean
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.LinearAlgebra.Span.Defs

namespace LevelDerivation

variable {k A : Type*} [Field k] [CommRing A] [Algebra k A]

def integrableMonomials (D : Derivation k A A) (x : A) : Set A :=
  {v | ∃ (b : A) (n : ℕ), D b = 0 ∧ ((n + 1 : ℕ) : k) ≠ 0 ∧ v = b * x ^ n}

theorem multiple_in_range (D : Derivation k A A) (x a : A)
    (hs : Submodule.span k (integrableMonomials D x) = ⊤) :
    ∃ v : A, D v = a * D x := by
  have ha : a ∈ Submodule.span k (integrableMonomials D x) := by rw [hs]; trivial
  induction ha using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨b, n, hb, hc, rfl⟩ := hy
    have hder : D (b * x ^ (n + 1)) = ((n + 1 : ℕ) : k) • ((b * x ^ n) * D x) := by
      rw [D.leibniz, D.leibniz_pow, hb, Nat.cast_smul_eq_nsmul]
      simp [smul_eq_mul, nsmul_eq_mul, mul_comm, mul_left_comm, mul_assoc]
    refine ⟨(((n + 1 : ℕ) : k)⁻¹) • (b * x ^ (n + 1)), ?_⟩
    rw [D.map_smul, hder, smul_smul, inv_mul_cancel₀ hc, one_smul]
  | zero => exact ⟨0, by simp⟩
  | add a b _ _ ha hb =>
    obtain ⟨v, hv⟩ := ha
    obtain ⟨u, hu⟩ := hb
    exact ⟨v + u, by rw [D.map_add, hv, hu, add_mul]⟩
  | smul c a _ ha =>
    obtain ⟨v, hv⟩ := ha
    exact ⟨c • v, by rw [D.map_smul, hv, smul_mul_assoc]⟩

theorem one_moving_vanish (D : Derivation k A A) (x : A)
    (hs : Submodule.span k (integrableMonomials D x) = ⊤)
    (T : Submodule k A)
    (hlevel : ∀ z : A, z ≠ 0 → ∃ a : A, a * z ∈ T ∧ a * z ≠ 0)
    (hdrop : ∀ v : A, D v ∈ T → D v = 0) :
    D x = 0 := by
  by_contra hn
  obtain ⟨a, ht, hnz⟩ := hlevel (D x) hn
  obtain ⟨v, hv⟩ := multiple_in_range D x a hs
  exact hnz (hv ▸ hdrop v (hv.symm ▸ ht))

end LevelDerivation

~~~
