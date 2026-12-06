import Mathlib.Algebra.Field.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Weierstrass
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Four bilinear equations on a Tate cubic

Put `b = t(t+1)`. The four lines have equations `X`, `X-bZ`,
`Y-tX` and `Y+X-bZ`. The right factors lie in the hyperplane with
normal vector `(1,-1,t,-t)`. The polynomial identities below hold over
any field. The pointwise equivalence requires `b ≠ 0`.
-/

namespace Dec06TateFourRows

variable {K : Type*} [Field K]

def b (t : K) : K := t * (t + 1)

def cubic (t x y z : K) : K :=
  x ^ 3 - b t * x ^ 2 * z - y ^ 2 * z - (1-t) * x * y * z + b t * y * z ^ 2

def l₂ (t x z : K) := x - b t * z
def l₃ (t x y : K) := y - t * x
def l₄ (t x y z : K) := y + x - b t * z

theorem tateIdentity (t x y z : K) :
    b t * cubic t x y z =
      (l₂ t x z - x) * l₃ t x y * l₄ t x y z +
      t * (l₄ t x y z - l₃ t x y) * x * l₂ t x z := by
  unfold b cubic l₂ l₃ l₄ b
  ring

def rows (t x y z u v w : K) : Prop :=
  x * u = 1 ∧ l₂ t x z * v = 1 ∧ l₃ t x y * w = 1 ∧
    l₄ t x y z * ((u-v+t*w)/t) = 1

def onComplement (t x y z : K) : Prop :=
  cubic t x y z = 0 ∧ x ≠ 0 ∧ l₂ t x z ≠ 0 ∧ l₃ t x y ≠ 0 ∧ l₄ t x y z ≠ 0

private theorem reciprocal (t p q r s : K) (ht : t ≠ 0) (hp : p ≠ 0) (hq : q ≠ 0)
    (hr : r ≠ 0) :
    s * ((p⁻¹ - q⁻¹ + t*r⁻¹)/t) = 1 ↔
    (q-p)*r*s + t*(s-r)*p*q = 0 := by
  field_simp [ht, hp, hq, hr]
  constructor <;> intro H <;> linear_combination H

theorem rows_iff (t x y z : K) (hb : b t ≠ 0) :
    (∃ u v w, rows t x y z u v w) ↔ onComplement t x y z := by
  have ht : t ≠ 0 := fun h => hb (by simp [b, h])
  constructor
  · rintro ⟨u, v, w, hu, hv, hw, hlast⟩
    have hx : x ≠ 0 := left_ne_zero_of_mul_eq_one hu
    have hq : l₂ t x z ≠ 0 := left_ne_zero_of_mul_eq_one hv
    have hr : l₃ t x y ≠ 0 := left_ne_zero_of_mul_eq_one hw
    have hs : l₄ t x y z ≠ 0 := left_ne_zero_of_mul_eq_one hlast
    have U : u = x⁻¹ := by rw [← mul_right_inj' hx]; simpa [hx] using hu
    have V : v = (l₂ t x z)⁻¹ := by rw [← mul_right_inj' hq]; simpa [hq] using hv
    have W : w = (l₃ t x y)⁻¹ := by rw [← mul_right_inj' hr]; simpa [hr] using hw
    rw [U, V, W] at hlast
    have h := (reciprocal _ _ _ _ _ ht hx hq hr).mp hlast
    rw [← tateIdentity] at h
    exact ⟨(mul_eq_zero.mp h).resolve_left hb, hx, hq, hr, hs⟩
  · rintro ⟨hF, hx, hq, hr, hs⟩
    refine ⟨_, _, _, mul_inv_cancel₀ hx, mul_inv_cancel₀ hq, mul_inv_cancel₀ hr, ?_⟩
    apply (reciprocal _ _ _ _ _ ht hx hq hr).mpr
    rw [← tateIdentity, hF, mul_zero]

/-- The open locus contains no point at infinity. -/
theorem affineChart {t x y z : K} (h : onComplement t x y z) : z ≠ 0 := by
  rintro rfl
  have hF := h.1
  simp [cubic] at hF
  exact h.2.1 hF

/-- The five affine points on the four deleted lines. -/
def marked (t x y : K) : Prop :=
  (x = 0 ∧ (y = 0 ∨ y = b t)) ∨
  (x = b t ∧ (y = 0 ∨ y = b t * t)) ∨
  (x = t ∧ y = t^2)

theorem affineComplement_iff (t x y : K) :
    onComplement t x y 1 ↔ cubic t x y 1 = 0 ∧ ¬ marked t x y := by
  constructor
  · rintro ⟨hf, hx, hq, hr, _⟩
    refine ⟨hf, ?_⟩
    rintro (⟨h, _⟩ | ⟨h, _⟩ | ⟨h, h'⟩)
    · exact hx h
    · exact hq (by simp [l₂, h])
    · exact hr (by simp [l₃, h, h', pow_two])
  · rintro ⟨hf, hm⟩
    have atZero (h : x = 0) : False := by
      have h' : y * (y-b t) = 0 := by rw [h] at hf; unfold cubic at hf; linear_combination -hf
      rcases mul_eq_zero.mp h' with hy | hy
      · exact hm (Or.inl ⟨h, Or.inl hy⟩)
      · exact hm (Or.inl ⟨h, Or.inr (sub_eq_zero.mp hy)⟩)
    have atB (h : x = b t) : False := by
      have h' : y * (y-b t*t) = 0 := by rw [h] at hf; unfold cubic at hf; linear_combination -hf
      rcases mul_eq_zero.mp h' with hy | hy
      · exact hm (Or.inr (Or.inl ⟨h, Or.inl hy⟩))
      · exact hm (Or.inr (Or.inl ⟨h, Or.inr (sub_eq_zero.mp hy)⟩))
    have atT (h : x*(x-b t)*(x-t) = 0) : x = t := by
      rcases mul_eq_zero.mp h with hp | hp
      · rcases mul_eq_zero.mp hp with hz | hz
        · exact (atZero hz).elim
        · exact (atB (sub_eq_zero.mp hz)).elim
      · exact sub_eq_zero.mp hp
    refine ⟨hf, atZero, fun hz => atB (sub_eq_zero.mp (by simpa [l₂] using hz)), ?_, ?_⟩
    · intro hz
      have hy : y = t*x := sub_eq_zero.mp hz
      have hp : x*(x-b t)*(x-t) = 0 := by
        rw [hy] at hf
        unfold cubic b at hf
        unfold b
        linear_combination hf
      have hx := atT hp
      exact hm (Or.inr (Or.inr ⟨hx, by rw [hy, hx, pow_two]⟩))
    · intro hz
      have hy : y = b t - x := by unfold l₄ at hz; linear_combination hz
      have hp : x*(x-b t)*(x-t) = 0 := by
        rw [hy] at hf
        unfold cubic b at hf
        unfold b
        linear_combination hf
      have hx := atT hp
      exact hm (Or.inr (Or.inr ⟨hx, by rw [hy, hx]; unfold b; ring⟩))

theorem feasibility_iff_unmarked (t : K) (hb : b t ≠ 0) :
    (∃ x y z u v w, rows t x y z u v w) ↔
      ∃ x y, cubic t x y 1 = 0 ∧ ¬ marked t x y := by
  constructor
  · rintro ⟨x, y, z, u, v, w, h⟩
    have hopen := (rows_iff t x y z hb).mp ⟨u, v, w, h⟩
    have hz := affineChart hopen
    obtain ⟨hf, hx, hq, hr, hs⟩ := hopen
    have hF : cubic t (x/z) (y/z) 1 = cubic t x y z / z^3 := by
      unfold cubic
      field_simp
    have hQ : l₂ t (x/z) 1 = l₂ t x z / z := by unfold l₂; field_simp
    have hR : l₃ t (x/z) (y/z) = l₃ t x y / z := by unfold l₃; field_simp
    have hS : l₄ t (x/z) (y/z) 1 = l₄ t x y z / z := by unfold l₄; field_simp
    refine ⟨x/z, y/z, (affineComplement_iff t _ _).mp ?_⟩
    exact ⟨by rw [hF, hf, zero_div], div_ne_zero hx hz, hQ.symm ▸ div_ne_zero hq hz,
      hR.symm ▸ div_ne_zero hr hz, hS.symm ▸ div_ne_zero hs hz⟩
  · rintro ⟨x, y, h⟩
    exact ⟨x, y, 1, (rows_iff t x y 1 hb).mpr ((affineComplement_iff t x y).mpr h)⟩

theorem positiveExample :
    rows (-5 : ℚ) (-4) 32 1 (-1/4) (-1/24) (1/12) := by
  norm_num [rows, b, l₂, l₃, l₄]

/-- Reciprocal sum with one exceptional weight in the second coordinate. -/
def weightValue (a d p q r s : K) : K := a/p + d/q + a/r + a/s

def weightedTorus (a d : K) : Prop :=
  ∃ p q r s : K, p ≠ 0 ∧ q ≠ 0 ∧ r ≠ 0 ∧ s ≠ 0 ∧
    p+q+r+s = 0 ∧ weightValue a d p q r s = 0

private theorem weightedCubic (t x y z : K) (hb : b t ≠ 0) (hx : x ≠ 0)
    (hq : l₂ t x z ≠ 0) (hr : l₃ t x y ≠ 0) (hs : l₄ t x y z ≠ 0) :
    weightValue t (-1) (t*x) (l₂ t x z) (l₃ t x y) (-(l₄ t x y z)) = 0 ↔
      cubic t x y z = 0 := by
  have ht : t ≠ 0 := fun h => hb (by simp [b, h])
  have clear : weightValue t (-1) (t*x) (l₂ t x z) (l₃ t x y) (-(l₄ t x y z)) *
      (x * l₂ t x z * l₃ t x y * l₄ t x y z) = b t * cubic t x y z := by
    rw [tateIdentity]
    unfold weightValue
    field_simp [ht, hx, hq, hr, hs]
    ring
  simpa [mul_eq_zero, hx, hq, hr, hs, hb] using (congrArg (fun a : K => a = 0) clear).to_iff

theorem normalizedTorus_iff_rows (t : K) (hb : b t ≠ 0) :
    weightedTorus t (-1) ↔ ∃ x y z u v w, rows t x y z u v w := by
  have ht : t ≠ 0 := fun h => hb (by simp [b, h])
  constructor
  · rintro ⟨p, q, r, s, hp, hq, hr, hs, hsum, hw⟩
    let x := p/t
    let y := r+p
    let z := (x-q)/b t
    have htx : t*x = p := by dsimp [x]; field_simp
    have h₂ : l₂ t x z = q := by dsimp [l₂, z]; field_simp; ring
    have h₃ : l₃ t x y = r := by simp [l₃, y, htx]
    have h₄ : l₄ t x y z = -s := by
      change y + x - b t * z = -s
      change x - b t * z = q at h₂
      dsimp [y]
      linear_combination hsum + h₂
    have hx : x ≠ 0 := div_ne_zero hp ht
    have H := weightedCubic t x y z hb hx (h₂ ▸ hq) (h₃ ▸ hr) (h₄ ▸ neg_ne_zero.mpr hs)
    have hf : cubic t x y z = 0 := H.mp (by simpa [htx, h₂, h₃, h₄] using hw)
    exact ⟨x, y, z, (rows_iff t x y z hb).mpr
      ⟨hf, hx, h₂ ▸ hq, h₃ ▸ hr, h₄ ▸ neg_ne_zero.mpr hs⟩⟩
  · rintro ⟨x, y, z, u, v, w, h⟩
    obtain ⟨hf, hx, hq, hr, hs⟩ := (rows_iff t x y z hb).mp ⟨u, v, w, h⟩
    refine ⟨t*x, l₂ t x z, l₃ t x y, -(l₄ t x y z), mul_ne_zero ht hx,
      hq, hr, neg_ne_zero.mpr hs, ?_, (weightedCubic _ _ _ _ hb hx hq hr hs).mpr hf⟩
    unfold l₂ l₃ l₄
    ring

private theorem weightScale (a d p q r s : K) (hd : d ≠ 0) :
    (-d) * weightValue (-a/d) (-1) p q r s = weightValue a d p q r s := by
  have h : (-d)*(-a/d) = a := by field_simp
  simp only [weightValue, div_eq_mul_inv] at h ⊢
  linear_combination (p⁻¹ + r⁻¹ + s⁻¹) * h

private theorem parameterNonzero (a d : K) (ha : a ≠ 0) (hd : d ≠ 0) (had : a ≠ d) :
    b (-a/d) ≠ 0 := by
  refine mul_ne_zero (div_ne_zero (neg_ne_zero.mpr ha) hd) ?_
  intro h
  apply had
  field_simp [hd] at h
  linear_combination -h

theorem exceptionalWeights_iff_rows (a d : K) (ha : a ≠ 0) (hd : d ≠ 0) (had : a ≠ d) :
    weightedTorus a d ↔ ∃ x y z u v w, rows (-a/d) x y z u v w := by
  have hb := parameterNonzero a d ha hd had
  rw [← normalizedTorus_iff_rows _ hb]
  have eqv (p q r s : K) : weightValue a d p q r s = 0 ↔
      weightValue (-a/d) (-1) p q r s = 0 := by
    rw [← weightScale a d p q r s hd, mul_eq_zero]
    simp [hd]
  unfold weightedTorus
  simp only [eqv]

theorem exceptionalWeights_iff_unmarked (a d : K) (ha : a ≠ 0) (hd : d ≠ 0) (had : a ≠ d) :
    weightedTorus a d ↔ ∃ x y, cubic (-a/d) x y 1 = 0 ∧ ¬ marked (-a/d) x y := by
  have hb := parameterNonzero a d ha hd had
  exact (exceptionalWeights_iff_rows a d ha hd had).trans (feasibility_iff_unmarked _ hb)

def tateCurve (t : K) : WeierstrassCurve K := ⟨1-t, -b t, -b t, 0, 0⟩

theorem tateDiscriminant (t : K) :
    (tateCurve t).Δ = t^6 * (t+1)^3 * (9*t+1) := by
  simp only [tateCurve, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
    WeierstrassCurve.b₆, WeierstrassCurve.b₈, b]
  ring

theorem singularFiberExample :
    (tateCurve (-1/9 : ℚ)).Δ = 0 ∧ weightedTorus (-1/9 : ℚ) (-1) := by
  constructor
  · rw [tateDiscriminant]
    norm_num
  · refine ⟨1, -3, 1, 1, ?_⟩
    norm_num [weightValue]

end Dec06TateFourRows
