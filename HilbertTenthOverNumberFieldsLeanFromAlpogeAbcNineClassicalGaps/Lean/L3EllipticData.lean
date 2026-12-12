import Mathlib

/-!
# L3: elliptic-curve data for §3 of arXiv 2612.08971 (Bhargava–Burungale)

Elementary objects shared by §3 and §4: the Eisenstein integers `O = ℤ[ζ₃]` encoded as `ℤ × ℤ`
(`(u, v) ↦ u + v ω`), the curves `E_a : y² = x³ + a²` (§3.1), and the coding of points of `E_a(M)`
by vectors over `K` in a fixed `K`-basis of `M` with a separate flag for `0_E` (§3.1, text before
Definition 3.4).
-/

set_option autoImplicit false

namespace H10NumberFields

/-! ## Eisenstein integers as pairs -/

/-- Multiplication in `ℤ[ω]`, `ω² = -1 - ω`, on coordinate pairs `(u, v) ↦ u + v ω`. -/
def eisMul (p q : ℤ × ℤ) : ℤ × ℤ :=
  (p.1 * q.1 - p.2 * q.2, p.1 * q.2 + p.2 * q.1 - p.2 * q.2)

/-- The norm `N_{ℚ(ζ₃)/ℚ}(u + v ω) = u² - u v + v² = |u + v ω|²`. -/
def eisNorm (p : ℤ × ℤ) : ℤ := p.1 ^ 2 - p.1 * p.2 + p.2 ^ 2

/-- `δ = n₂ - n₁²` (Proposition 3.1). -/
def eisDelta (n₁ n₂ : ℤ × ℤ) : ℤ × ℤ := n₂ - eisMul n₁ n₁

/-- Divisibility `p ∈ N·O` for a positive integer `N`. -/
def eisDvd (N : ℕ) (p : ℤ × ℤ) : Prop := (N : ℤ) ∣ p.1 ∧ (N : ℤ) ∣ p.2

theorem eisNorm_nonneg (p : ℤ × ℤ) : 0 ≤ eisNorm p := by
  unfold eisNorm; nlinarith [sq_nonneg (p.1 - p.2), sq_nonneg p.1, sq_nonneg p.2]

theorem eisNorm_pos {p : ℤ × ℤ} (hp : p ≠ 0) : 0 < eisNorm p := by
  rcases lt_or_eq_of_le (eisNorm_nonneg p) with h | h
  · exact h
  · exfalso; apply hp
    have h1 : p.1 = 0 := by unfold eisNorm at h; nlinarith [sq_nonneg (p.1 - p.2), sq_nonneg (2*p.1 - p.2)]
    have h2 : p.2 = 0 := by unfold eisNorm at h; nlinarith [sq_nonneg (p.1 - p.2), sq_nonneg (p.1 - 2*p.2)]
    exact Prod.ext h1 h2

theorem one_le_eisNorm {p : ℤ × ℤ} (hp : p ≠ 0) : 1 ≤ eisNorm p := eisNorm_pos hp

/-- Sanity: `ω · ω = -1 - ω`. -/
example : eisMul (0, 1) (0, 1) = (-1, -1) := by decide

/-- Sanity: `N(2 + ω) = 3`. -/
example : eisNorm (2, 1) = 3 := by decide

/-! ## The curves `E_a` and point codes -/

theorem fin_append_inj {α : Type*} {p q : ℕ} {a a' : Fin p → α} {b b' : Fin q → α}
    (h : Fin.append a b = Fin.append a' b') : a = a' ∧ b = b' :=
  ⟨funext fun i => by simpa using congrFun h (Fin.castAdd q i),
   funext fun i => by simpa using congrFun h (Fin.natAdd p i)⟩

/-- `E_a : y² = x³ + a²` (Lemma 3.3). -/
def curveE {M : Type} [Field M] (a : M) : WeierstrassCurve.Affine M :=
  (⟨0, 0, 0, 0, a ^ 2⟩ : WeierstrassCurve M).toAffine

/-- The coding of a point of `E_a(M)` as a vector over `K`: the `K`-coordinates of `x`, then of `y`,
then a flag which is `1` exactly at `0_E` (where all other entries are `0`). -/
noncomputable def pointCode {K M : Type} [Field K] [Field M] [Algebra K M] {m : ℕ}
    (b : Module.Basis (Fin m) K M) {a : M} : (curveE a).Point → Fin (m + m + 1) → K
  | .zero => Fin.snoc (0 : Fin (m + m) → K) 1
  | .some x y _ => Fin.snoc (Fin.append (b.repr x) (b.repr y)) 0

theorem pointCode_injective {K M : Type} [Field K] [Field M] [Algebra K M] {m : ℕ}
    (b : Module.Basis (Fin m) K M) {a : M} : Function.Injective (pointCode (a := a) b) := by
  intro P Q h
  cases P with
  | zero =>
    cases Q with
    | zero => rfl
    | some x y hxy =>
      have := congrFun h (Fin.last _)
      simp [pointCode] at this
  | some x y hxy =>
    cases Q with
    | zero =>
      have := congrFun h (Fin.last _)
      simp [pointCode] at this
    | some x' y' hxy' =>
      have h' : Fin.append (b.repr x) (b.repr y) = Fin.append (b.repr x') (b.repr y') := by
        funext i
        have := congrFun h (Fin.castSucc i)
        simpa [pointCode] using this
      replace h' := fin_append_inj h'
      have hx : x = x' := b.repr.injective (Finsupp.ext fun i => congrFun h'.1 i)
      have hy : y = y' := b.repr.injective (Finsupp.ext fun i => congrFun h'.2 i)
      subst hx; subst hy; rfl

/-- The index map `O → E(M)`, `(u, v) ↦ [u + vω]P₀ = u•P₀ + v•Q₀` with `Q₀ = [ω]P₀`. -/
def eisPoint {M : Type} [Field M] [DecidableEq M] {a : M} (P₀ Q₀ : (curveE a).Point)
    (n : ℤ × ℤ) : (curveE a).Point :=
  n.1 • P₀ + n.2 • Q₀

end H10NumberFields
