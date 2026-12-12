import Mathproof.H10NumberFields.R2CProp42

/-!
# the elementary part of `Gap_Prop42_FormalGroup`

On `E_a : y² = x³ + a²`, a non-zero multiple `[k]P` of a point of infinite order has `y ≠ 0`
(points with `y = 0` are `2`-torsion) and `x ≠ 0` (points with `x = 0` are `3`-torsion:
`2(0, y) = (0, -y)`). This is "the non-identity zeros of `Z` have order three" of §4.2.
So `Gap_Prop42_FormalGroup` reduces to `Gap_Prop42_FormalGroupCore`, which contains only the
formal-group statements.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R2C

open WeierstrassCurve.Affine NumberField IsDedekindDomain

theorem xy_ne_of_torsionFree {M : Type} [Field M] [CharZero M] [DecidableEq M] {a : M}
    (P : (curveE a).Point) (htf : ∀ k : ℤ, k • P = 0 → k = 0) (k : ℤ) (hk : k ≠ 0) :
    ∃ (x y : M) (h : (curveE a).Nonsingular x y), k • P = .some x y h ∧ x ≠ 0 ∧ y ≠ 0 := by
  have hQ : k • P ≠ 0 := fun h0 => hk (htf k h0)
  generalize hQdef : k • P = Q at hQ
  cases Q with
  | zero => exact absurd rfl hQ
  | some x y h =>
    have hneg : ∀ u v : M, (curveE a).negY u v = -v := by
      intro u v; simp [curveE]
    have hy : y ≠ 0 := by
      intro hy0
      have h2 : (Point.some x y h : (curveE a).Point) + Point.some x y h = 0 :=
        Point.add_self_of_Y_eq (by rw [hneg, hy0, neg_zero])
      have h3 : (2 * k) • P = 0 := by
        rw [mul_smul, hQdef, two_smul]; exact h2
      exact hk (by have := htf _ h3; omega)
    refine ⟨x, y, h, rfl, ?_, hy⟩
    intro hx0
    subst hx0
    have hyne : y ≠ (curveE a).negY 0 y := by
      rw [hneg]
      intro h'
      apply hy
      have h2 : (2 : M) * y = 0 := by linear_combination h'
      rcases mul_eq_zero.mp h2 with h2 | h2
      · exact absurd h2 two_ne_zero
      · exact h2
    have h2 := Point.add_self_of_Y_ne' (h₁ := h) hyne
    have hℓ : (curveE a).slope 0 0 y y = 0 := by
      rw [slope_of_Y_ne rfl hyne]
      simp [curveE]
    have h3 : (Point.some 0 y h : (curveE a).Point) + Point.some 0 y h = -(Point.some 0 y h) := by
      rw [h2]
      congr 2 <;> simp only [hℓ] <;> simp [curveE]
    have h4 : (3 * k) • P = 0 := by
      rw [mul_smul, hQdef, show (3 : ℤ) = 2 + 1 by norm_num, add_smul, two_smul, one_smul, h3,
        neg_add_cancel]
    exact hk (by have := htf _ h4; omega)

/-- **Sub-gap: the formal group of `E_a`, core** (arXiv 2612.08971 §4.2, l.1540–1548; Silverman
AEC Prop. IV.2.3, VII.2.2, VII.3.1). For a point `P` of infinite order on `y² = x³ + a²` there
are a place `w ∤ 6a` with residue characteristic `p` and `N = #Ẽ(k_w)` such that, with
`V_j = [pʲN]P`: `w(Z(V_j)) ≥ j` and `Z([z]V_j) ≡ z Z(V_j) mod Z(V_j)² O_w`. -/
def Gap_Prop42_FormalGroupCore : Prop :=
  ∀ (M : Type) [Field M] [NumberField M] [DecidableEq M] (a : M), a ≠ 0 →
    ∀ P : (curveE a).Point, (∀ k : ℤ, k • P = 0 → k = 0) →
    ∃ (w : HeightOneSpectrum (𝓞 M)) (p N : ℕ), 0 < p ∧ 0 < N ∧
      (∀ j : ℕ, w.valuation M (zCoord (((p ^ j * N : ℕ) : ℤ) • P)) ≤ WithZero.exp (-(j : ℤ))) ∧
      (∀ (j : ℕ) (z : ℤ), w.valuation M (zCoord (z • (((p ^ j * N : ℕ) : ℤ) • P)) -
          (z : M) * zCoord (((p ^ j * N : ℕ) : ℤ) • P)) ≤
        w.valuation M (zCoord (((p ^ j * N : ℕ) : ℤ) • P)) ^ 2)

theorem gap_prop42_formalGroup_of_core (g : Gap_Prop42_FormalGroupCore) :
    Gap_Prop42_FormalGroup := by
  intro M _ _ _ a ha P htf
  obtain ⟨w, p, N, hp, hN, h1, h2⟩ := g M a ha P htf
  exact ⟨w, p, N, hp, hN, xy_ne_of_torsionFree P htf, h1, h2⟩

#print axioms gap_prop42_formalGroup_of_core

end R2C
end H10NumberFields
