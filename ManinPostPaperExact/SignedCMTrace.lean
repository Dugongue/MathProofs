import EisensteinJacobi
import OrdinaryTrace
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point

/-!
# Ordinary-prime CM trace and point count for y² = x³ ± 2

A primary pair is the coordinate representation of a primary Eisenstein
integer of norm p. Its rational trace is 2a-b. Consequently both coordinate
choices above p give the same integer trace. The point counts include the
one point at infinity.
-/

namespace ManinCM

open ManinFormalNext.TwistTrace
open ManinBigProofs.OrdinaryTrace

private theorem trace_to_count {p : ℕ} [Fact p.Prime] {D : ZMod p} (hD : D ≠ 0)
    {a b : ℤ} (h : IsPrimaryPair p a b)
    (ht : pointTrace (0 : ZMod p) D = -(quadraticChar (ZMod p) D) * (2*a-b)) :
    projectiveCount (0 : ZMod p) D =
      eisensteinNorm (1 + quadraticChar (ZMod p) D*a) (quadraticChar (ZMod p) D*b) := by
  let e := quadraticChar (ZMod p) D
  have he : e^2 = 1 := quadraticChar_sq_one hD
  have hp := h.2.2
  change (Fintype.card (ZMod p) : ℤ) + 1 - projectiveCount (0 : ZMod p) D =
    -e*(2*a-b) at ht
  rw [ZMod.card] at ht
  calc
    projectiveCount (0 : ZMod p) D = p+1+e*(2*a-b) := by linarith
    _ = 1 + e*(2*a-b) + e^2*eisensteinNorm a b := by rw [he, one_mul, hp]; ring
    _ = eisensteinNorm (1+e*a) (e*b) := by unfold eisensteinNorm; ring

/-- For both signed cubics, every primary pair of norm p gives the same
ordinary-prime Frobenius trace and the corresponding norm formula for the
projective point count. -/
theorem signed_ordinary_CM {p : ℕ} [Fact p.Prime] (hp : 5 ≤ p) (hp3 : p % 3 = 1) :
    (∃ a b : ℤ, IsPrimaryPair p a b) ∧
    ∀ a b : ℤ, IsPrimaryPair p a b →
      (∀ D : ZMod p, D = -2 ∨ D = 2 →
        pointTrace (0 : ZMod p) D = -(quadraticChar (ZMod p) D) * (2*a-b) ∧
        projectiveCount (0 : ZMod p) D =
          eisensteinNorm (1 + quadraticChar (ZMod p) D*a) (quadraticChar (ZMod p) D*b)) := by
  obtain ⟨χ, hχ⟩ := exists_cubic_character hp3
  have hcard : 3 ∣ Fintype.card (ZMod p) - 1 := by rw [ZMod.card]; omega
  obtain ⟨u, v, hu, hv, hn, _, hj⟩ :=
    primary_cubic_jacobi χ hχ hcard (Complex.isPrimitiveRoot_exp 3 (by decide))
  rw [ZMod.card] at hn
  have huv : IsPrimaryPair p u v := ⟨hu, hv, hn⟩
  have hneg := trace_neg_two_of_order_three hp χ hχ
  have hpos := trace_pos_two_of_order_three hp χ hχ
  rw [hj] at hneg hpos
  have htneg : pointTrace (0 : ZMod p) (-2) = -(quadraticChar (ZMod p) (-2)) * (2*u-v) := by
    exact_mod_cast hneg
  have htpos : pointTrace (0 : ZMod p) 2 = -(quadraticChar (ZMod p) 2) * (2*u-v) := by
    exact_mod_cast hpos
  refine ⟨⟨u,v,huv⟩, ?_⟩
  intro a b hab D hD
  have he := primary_trace_unique (Fact.out : p.Prime) hp3 huv hab
  have ht : pointTrace (0 : ZMod p) D = -(quadraticChar (ZMod p) D) * (2*a-b) := by
    rcases hD with rfl | rfl
    · simpa only [he] using htneg
    · simpa only [he] using htpos
  have h2 : (2 : ZMod p) ≠ 0 := by
    have hd : ¬ p ∣ 2 :=
      fun h => (Nat.not_le_of_lt (by omega : 2 < p)) (Nat.le_of_dvd (by decide) h)
    exact fun h => hd ((ZMod.natCast_eq_zero_iff 2 p).mp h)
  have hd0 : D ≠ 0 := by
    rcases hD with rfl | rfl
    · exact neg_ne_zero.mpr h2
    · exact h2
  exact ⟨ht, trace_to_count hd0 hab ht⟩


def shortModel {F : Type*} [Zero F] (a b : F) : WeierstrassCurve F :=
  ⟨0,0,0,a,b⟩

theorem short_model_card_matches_mathlib {p : ℕ} [Fact p.Prime] (a b : ZMod p)
    [(shortModel a b).IsElliptic] :
    (Nat.card (shortModel a b).toAffine.Point : ℤ) = projectiveCount a b := by
  classical
  let W := (shortModel a b).toAffine
  have eqn (u : ZMod p × ZMod p) :
      W.Equation u.1 u.2 ↔ u.2^2 = u.1^3+a*u.1+b := by
    rw [WeierstrassCurve.Affine.equation_iff]
    simp [W, shortModel]
  let e := W.pointEquiv.trans (Equiv.subtypeEquivProp (funext fun u => propext (eqn u))).optionCongr
  rw [Nat.card_congr e, Nat.card_eq_fintype_card, Fintype.card_option]
  simp [projectiveCount]

theorem signed_short_smooth {p : ℕ} [Fact p.Prime] (hp : 5 ≤ p)
    {D : ZMod p} (hD : D ≠ 0) : (shortModel 0 D).IsElliptic := by
  have hsmall (n : ℕ) (hn : 0 < n) (hnp : n < p) : (n : ZMod p) ≠ 0 := by
    intro hz
    exact (Nat.not_le_of_lt hnp) (Nat.le_of_dvd hn ((ZMod.natCast_eq_zero_iff n p).mp hz))
  have h2 : (2 : ZMod p) ≠ 0 := hsmall 2 (by decide) (by omega)
  have h3 : (3 : ZMod p) ≠ 0 := hsmall 3 (by decide) (by omega)
  refine ⟨isUnit_iff_ne_zero.mpr ?_⟩
  rw [show (shortModel 0 D).Δ = -(2 : ZMod p)^4 * 3^3 * D^2 by
    simp [shortModel, WeierstrassCurve.Δ, WeierstrassCurve.b₂,
      WeierstrassCurve.b₄, WeierstrassCurve.b₆, WeierstrassCurve.b₈]
    ring]
  exact mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr (pow_ne_zero _ h2)) (pow_ne_zero _ h3))
    (pow_ne_zero _ hD)

/-- The ordinary-prime norm formula for the actual Mathlib elliptic-curve
point type, for both signs of the constant term. -/
theorem signed_CM_card_mathlib {p : ℕ} [Fact p.Prime] (hp : 5 ≤ p)
    (hp3 : p % 3 = 1) {a b : ℤ} (hab : IsPrimaryPair p a b) (D : ZMod p)
    (hD : D = -2 ∨ D = 2) :
    (Nat.card (shortModel 0 D).toAffine.Point : ℤ) =
      eisensteinNorm (1 + quadraticChar (ZMod p) D*a) (quadraticChar (ZMod p) D*b) := by
  have h2 : (2 : ZMod p) ≠ 0 := by
    intro hz
    have hle := Nat.le_of_dvd (by decide : 0 < 2) ((ZMod.natCast_eq_zero_iff 2 p).mp hz)
    omega
  have hd0 : D ≠ 0 := by rcases hD with rfl | rfl <;> simp [h2]
  have : (shortModel 0 D).IsElliptic := signed_short_smooth hp hd0
  rw [short_model_card_matches_mathlib]
  exact ((signed_ordinary_CM hp hp3).2 a b hab D hD).2

end ManinCM
