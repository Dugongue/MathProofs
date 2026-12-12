import Mathproof.H10NumberFields.R5DFrobLemma36

/-!
# `Gap_CMFrobFinite` from "Frobenius lies in `ℤ[ω]`" (the cubic twist)

`R5D.Gap_CMFrobFinite` (finite-field form of formula (3.4) of arXiv 2612.08971) is reduced to

* `Gap_FrobInEis`: the `q`-power Frobenius of `E : y² = x³ + a²` over `𝔽_q ∋ ω` acts on the points
  of `E` over every extension field `L` as some fixed `[π]`, `π ∈ ℤ[ω]` (Deuring; Silverman AEC
  II.10 / III.4.2 + V.3.1: `π_q` commutes with `[ω]` because `ω ∈ 𝔽_q`, and the commutant of
  `ℤ[ω]` in `End(Ẽ)` is `ℤ[ω]` in both the ordinary and the supersingular case).

Everything else in (3.4) is proved elementarily (`gap_CMFrobFinite_of`):

* `3 ∣ q − 1` (order of `ω` in `𝔽_qˣ`), and the cube criterion: `l ≠ 0` is a cube in `𝔽_q` iff
  `l^{(q−1)/3} = 1` (`cube_of_pow_eq_one`, cyclicity of `𝔽_qˣ`); so `z = (a'/a)^{(q−1)/3}` is a
  primitive cube root of unity, `z ∈ {ω, ω²}`.
* Over `L = 𝔽̄_q` take `μ³ = a'/a`; the twist `ψ(x, y) = (μ²x, μ³y) : E_a → E_{a'}` is a group
  isomorphism (change of variables, `twist`), commutes with `[ω]`, and `μ^q = zμ` gives
  `Frob ∘ ψ = ψ ∘ [z²] ∘ Frob` (`frob_twist`); hence the Frobenius of `E_{a'}` is `[ζπ]` with
  `ζ ∈ {ω, ω²}`.
* Frobenius fixes the `𝔽_q`-points (`frobPt_embPt`), so `[1 − π]E_a(𝔽_q) = 0` and
  `[1 − ζπ]E_{a'}(𝔽_q) = 0`; with `c = (1 − ζ)(1 − π)`, `d = (1 − ζ²)(1 − ζπ)`, `c + d = 3`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R5D

open WeierstrassCurve WeierstrassCurve.Affine R3A R2A

/-! ## The `ℤ[ω]`-action -/

section Act

variable {G : Type} [AddCommGroup G]

/-- `[c₁ + c₂ω]P = c₁P + c₂ s(P)`. -/
def act (s : G →+ G) (c : ℤ × ℤ) (P : G) : G := c.1 • P + c.2 • s P

theorem act_zero_pt (s : G →+ G) (c : ℤ × ℤ) : act s c 0 = 0 := by simp [act]

theorem act_one (s : G →+ G) (P : G) : act s (1, 0) P = P := by simp [act]

theorem act_sub (s : G →+ G) (c d : ℤ × ℤ) (P : G) :
    act s (c - d) P = act s c P - act s d P := by
  simp only [act, Prod.fst_sub, Prod.snd_sub, sub_zsmul]; abel

theorem act_mul (s : G →+ G) (hs : ∀ P, s (s P) = -P - s P) (c d : ℤ × ℤ) (P : G) :
    act s (eisMul c d) P = act s c (act s d P) := by
  simp only [act, eisMul, map_add, map_zsmul, hs]
  module

theorem act_hom {G' : Type} [AddCommGroup G'] (s : G →+ G) (s' : G' →+ G') (f : G →+ G')
    (hf : ∀ P, f (s P) = s' (f P)) (c : ℤ × ℤ) (P : G) : f (act s c P) = act s' c (f P) := by
  simp [act, map_add, map_zsmul, hf]

end Act

/-! ## `[ω]` over a general field -/

section General

variable {F : Type} [Field F] [DecidableEq F]

theorem elliptic_facts {a : F} (hE : (Wa a).IsElliptic) : (6 : F) ≠ 0 ∧ a ≠ 0 := by
  have hu : (Wa a).Δ ≠ 0 := hE.isUnit.ne_zero
  have hΔ : (Wa a).Δ = -(2 * 6 ^ 3) * a ^ 4 := by
    simp only [Wa, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
      WeierstrassCurve.b₆, WeierstrassCurve.b₈]
    ring
  rw [hΔ] at hu
  refine ⟨fun h6 => hu ?_, fun ha => hu ?_⟩
  · rw [h6]; ring
  · rw [ha]; ring

theorem nonsingular_iff' {a : F} (hE : (Wa a).IsElliptic) (x y : F) :
    (curveE a).Nonsingular x y ↔ y ^ 2 = x ^ 3 + a ^ 2 := by
  haveI := hE
  rw [curveE_eq, ← equation_iff_nonsingular, equation_iff]
  simp

theorem sigmaG_sq_eq {ω₁ ω₂ : F} (h₁ : ω₁ ^ 2 + ω₁ + 1 = 0) (h₂ : ω₂ ^ 2 + ω₂ + 1 = 0)
    (h : ω₁ = ω₂ ^ 2) {a : F} (hE : (Wa a).IsElliptic) (P : (curveE a).Point) :
    sigmaG h₁ hE P = sigmaG h₂ hE (sigmaG h₂ hE P) := by
  cases P with
  | zero =>
    have : sigmaG h₁ hE 0 = sigmaG h₂ hE (sigmaG h₂ hE 0) := by simp only [map_zero]
    exact this
  | some x y hP =>
    rw [sigmaG_some, sigmaG_some, sigmaG_some]
    apply Point.some_eq_some
    · rw [h]; ring
    · rfl

theorem sigmaG_congr {ω₁ ω₂ : F} (h₁ : ω₁ ^ 2 + ω₁ + 1 = 0) (h₂ : ω₂ ^ 2 + ω₂ + 1 = 0)
    (h : ω₁ = ω₂) {a : F} (hE : (Wa a).IsElliptic) (P : (curveE a).Point) :
    sigmaG h₁ hE P = sigmaG h₂ hE P := by
  subst h; rfl

/-- `P + [ω]P = −[ω]²P` over any field where `E_a` is elliptic (as `R2A.add_sigma`). -/
theorem add_sigmaG {ω : F} (hω : ω ^ 2 + ω + 1 = 0) {a : F} (hE : (Wa a).IsElliptic)
    (P : (curveE a).Point) :
    P + sigmaG hω hE P = -sigmaG hω hE (sigmaG hω hE P) := by
  obtain ⟨h6, ha⟩ := elliptic_facts hE
  have h2 : (2 : F) ≠ 0 := by
    intro h; apply h6; rw [show (6 : F) = 2 * 3 by norm_num, h, zero_mul]
  have h3' : (3 : F) ≠ 0 := by
    intro h; apply h6; rw [show (6 : F) = 2 * 3 by norm_num, h, mul_zero]
  cases P with
  | zero =>
    show (0 : (curveE a).Point) + sigmaG hω hE 0 = -sigmaG hω hE (sigmaG hω hE 0)
    simp only [map_zero, add_zero, neg_zero]
  | some x y h =>
    rw [sigmaG_some, sigmaG_some, Point.neg_some]
    have hE' := (nonsingular_iff' hE x y).1 h
    have hy0 : x = 0 → y ≠ 0 := by
      rintro rfl rfl
      apply ha
      have : a ^ 2 = 0 := by linear_combination -hE'
      exact pow_eq_zero_iff (two_ne_zero) |>.1 this
    have hω1 : ω ≠ 1 := by
      rintro rfl
      have : (3 : F) = 0 := by linear_combination hω
      exact h3' this
    rcases eq_or_ne x 0 with hx | hx
    · subst hx
      have hy := hy0 rfl
      have hxy : ¬((0 : F) = ω * 0 ∧ y = (curveE a).negY (ω * 0) y) := by
        rintro ⟨-, h2'⟩
        apply hy
        simp only [negY, curveE_a₁, curveE_a₃, mul_zero, sub_zero] at h2'
        have : (2 : F) * y = 0 := by linear_combination h2'
        exact (mul_eq_zero.1 this).resolve_left h2
      rw [Point.add_some hxy]
      have hsl : (curveE a).slope 0 (ω * 0) y y = 0 := by
        rw [slope_of_Y_ne (by ring) (fun h2' => hxy ⟨by ring, h2'⟩)]
        simp
      have hsl' : (curveE a).slope 0 0 y y = 0 := by simpa using hsl
      apply Point.some_eq_some
      · simp [hsl']
      · simp only [addY, negAddY, addX, negY, hsl, curveE_a₁, curveE_a₂, curveE_a₃]
        ring
    · have hxx : x ≠ ω * x := by
        intro h2'
        apply hω1
        have : (ω - 1) * x = 0 := by linear_combination -h2'
        exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right hx)
      have hxy : ¬(x = ω * x ∧ y = (curveE a).negY (ω * x) y) := fun h2' => hxx h2'.1
      rw [Point.add_some hxy]
      have hsl : (curveE a).slope x (ω * x) y y = 0 := by
        rw [slope_of_X_ne hxx]; simp
      apply Point.some_eq_some
      · simp only [addX, hsl, curveE_a₁, curveE_a₂]
        linear_combination (-x) * hω
      · simp only [addY, negAddY, addX, negY, hsl, curveE_a₁, curveE_a₂, curveE_a₃]
        ring

theorem sigmaG_sq {ω : F} (hω : ω ^ 2 + ω + 1 = 0) {a : F} (hE : (Wa a).IsElliptic)
    (P : (curveE a).Point) : sigmaG hω hE (sigmaG hω hE P) = -P - sigmaG hω hE P := by
  have h := add_sigmaG hω hE P
  rw [← neg_neg (sigmaG hω hE (sigmaG hω hE P)), ← h]; abel

/-- Transport of points along an equality of affine curves. -/
def castPt {W W' : WeierstrassCurve.Affine F} (h : W = W') : W.Point ≃+ W'.Point := by
  subst h; exact AddEquiv.refl _

theorem castPt_some {W W' : WeierstrassCurve.Affine F} (h : W = W') {x y : F}
    (hp : W.Nonsingular x y) : castPt h (.some x y hp) = .some x y (h ▸ hp) := by
  subst h; rfl

/-! ### Frobenius-type maps on points -/

/-- The map `(x, y) ↦ (φx, φy)` on `E_A` for a ring endomorphism `φ` fixing `A`. -/
def frobPt (φ : F →+* F) {A : F} (hA : φ A = A) (hE : (Wa A).IsElliptic) :
    (curveE A).Point → (curveE A).Point
  | .zero => .zero
  | .some x y h => .some (φ x) (φ y) (by
      rw [nonsingular_iff' hE] at h ⊢
      have := congrArg φ h
      simp only [map_add, map_pow, hA] at this
      exact this)

theorem frobPt_zero (φ : F →+* F) {A : F} (hA : φ A = A) (hE : (Wa A).IsElliptic) :
    frobPt φ hA hE 0 = 0 := rfl

/-! ### The cubic twist `(x, y) ↦ (μ²x, μ³y)` -/

/-- The change of variables with `u = μ`, `r = s = t = 0`. -/
def twistChange {μ : F} (hμ : μ ≠ 0) : VariableChange F :=
  { u := Units.mk0 μ hμ, r := 0, s := 0, t := 0 }

theorem twistChange_smul {μ : F} (hμ : μ ≠ 0) {A A' : F} (hA' : A' = μ ^ 3 * A) :
    twistChange hμ • Wa A' = Wa A := by
  have hinv : (((Units.mk0 μ hμ)⁻¹ : Fˣ) : F) = μ⁻¹ := by simp
  ext
  · rw [variableChange_a₁]; simp [twistChange]
  · rw [variableChange_a₂]; simp [twistChange]
  · rw [variableChange_a₃]; simp [twistChange]
  · rw [variableChange_a₄]; simp [twistChange]
  · rw [variableChange_a₆]
    simp only [twistChange, hinv, Wa, hA']
    field_simp
    ring

theorem nonsingular_twist {μ : F} {A A' : F} (hA' : A' = μ ^ 3 * A) (hE : (Wa A).IsElliptic)
    (hE' : (Wa A').IsElliptic) {x y : F} (h : (curveE A).Nonsingular x y) :
    (curveE A').Nonsingular (μ ^ 2 * x) (μ ^ 3 * y) := by
  rw [nonsingular_iff' hE] at h
  rw [nonsingular_iff' hE', hA']
  linear_combination μ ^ 6 * h

/-- The twist `E_A → E_{A'}`, `A' = μ³A`, as a group homomorphism. -/
noncomputable def twist {μ : F} (hμ : μ ≠ 0) {A A' : F} (hA' : A' = μ ^ 3 * A)
    (hE' : (Wa A').IsElliptic) : (curveE A).Point →+ (curveE A').Point :=
  haveI := hE'
  (Point.mapVariableChange (Wa A') (twistChange hμ)).comp
    (Point.equivOfEq (twistChange_smul hμ hA').symm).toAddMonoidHom

theorem twist_some {μ : F} (hμ : μ ≠ 0) {A A' : F} (hA' : A' = μ ^ 3 * A)
    (hE : (Wa A).IsElliptic) (hE' : (Wa A').IsElliptic) {x y : F}
    (h : (curveE A).Nonsingular x y) :
    twist hμ hA' hE' (.some x y h) = .some (μ ^ 2 * x) (μ ^ 3 * y) (nonsingular_twist hA' hE hE' h) := by
  haveI := hE'
  show Point.mapVariableChangeFun (Wa A') (twistChange hμ)
    (Point.equivOfEq (twistChange_smul hμ hA').symm (.some x y h)) = _
  have e := Point.equivOfEq_some (twistChange_smul hμ hA').symm (x := x) (y := y) h
  rw [e]
  erw [Point.mapVariableChangeFun_some]
  apply Point.some_eq_some
  · simp [twistChange]
  · simp [twistChange]

theorem twist_sigma {μ : F} (hμ : μ ≠ 0) {A A' : F} (hA' : A' = μ ^ 3 * A)
    (hE : (Wa A).IsElliptic) (hE' : (Wa A').IsElliptic) {ω : F} (hω : ω ^ 2 + ω + 1 = 0)
    (P : (curveE A).Point) :
    twist hμ hA' hE' (sigmaG hω hE P) = sigmaG hω hE' (twist hμ hA' hE' P) := by
  cases P with
  | zero =>
    have : twist hμ hA' hE' (sigmaG hω hE 0) = sigmaG hω hE' (twist hμ hA' hE' 0) := by
      simp only [map_zero]
    exact this
  | some x y h =>
    rw [sigmaG_some, twist_some hμ hA' hE hE', twist_some hμ hA' hE hE', sigmaG_some]
    apply Point.some_eq_some
    · ring
    · rfl

theorem twist_surj {μ : F} (hμ : μ ≠ 0) {A A' : F} (hA' : A' = μ ^ 3 * A)
    (hE : (Wa A).IsElliptic) (hE' : (Wa A').IsElliptic) (Q : (curveE A').Point) :
    ∃ P, twist hμ hA' hE' P = Q := by
  cases Q with
  | zero => exact ⟨0, map_zero _⟩
  | some x y h =>
    have hP : (curveE A).Nonsingular (x / μ ^ 2) (y / μ ^ 3) := by
      rw [nonsingular_iff' hE]
      rw [nonsingular_iff' hE', hA'] at h
      field_simp
      linear_combination h
    refine ⟨.some _ _ hP, ?_⟩
    rw [twist_some hμ hA' hE hE']
    apply Point.some_eq_some
    · field_simp
    · field_simp

/-- **Frobenius and the twist**: if `φ μ = t μ` with `t³ = 1`, then
`φ(ψ P) = ψ([t²] φ(P))`. -/
theorem frob_twist (φ : F →+* F) {μ : F} (hμ : μ ≠ 0) {A A' : F} (hA' : A' = μ ^ 3 * A)
    (hE : (Wa A).IsElliptic) (hE' : (Wa A').IsElliptic) (hA : φ A = A) (hA'φ : φ A' = A')
    {t : F} (hφμ : φ μ = t * μ) (ht3 : t ^ 3 = 1) (ht2 : (t ^ 2) ^ 2 + t ^ 2 + 1 = 0)
    (P : (curveE A).Point) :
    frobPt φ hA'φ hE' (twist hμ hA' hE' P) =
      twist hμ hA' hE' (sigmaG ht2 hE (frobPt φ hA hE P)) := by
  cases P with
  | zero =>
    have : frobPt φ hA'φ hE' (twist hμ hA' hE' 0) =
        twist hμ hA' hE' (sigmaG ht2 hE (frobPt φ hA hE 0)) := by
      rw [map_zero, frobPt_zero, frobPt_zero, map_zero, map_zero]
    exact this
  | some x y h =>
    rw [twist_some hμ hA' hE hE']
    show Point.some (φ (μ ^ 2 * x)) (φ (μ ^ 3 * y)) _ = _
    rw [show frobPt φ hA hE (.some x y h) = .some (φ x) (φ y) _ from rfl, sigmaG_some,
      twist_some hμ hA' hE hE']
    apply Point.some_eq_some
    · rw [map_mul, map_pow, hφμ]; ring
    · rw [map_mul, map_pow, hφμ, mul_pow, ht3, one_mul]

end General

/-! ## Embedding `𝔽_q`-points into `L`-points -/

section Embed

variable {k : Type} [Field k] [DecidableEq k] {L : Type} [Field L] [DecidableEq L] [Algebra k L]

theorem bcE (a : k) : (curveE a)⁄L = curveE (algebraMap k L a) := by
  ext <;> simp [curveE]

theorem bcE_self (a : k) : curveE a = (curveE a)⁄k := by
  rw [bcE, Algebra.algebraMap_self, RingHom.id_apply]

variable (L) in
/-- The embedding `E_a(k) → E_a(L)`. -/
noncomputable def embPt (a : k) : (curveE a).Point →+ (curveE (algebraMap k L a)).Point :=
  (castPt (bcE (L := L) a)).toAddMonoidHom.comp
    ((Point.map (W' := curveE a) (S := k) (F := k) (K := L) (Algebra.ofId k L)).comp
      (castPt (bcE_self a)).toAddMonoidHom)

theorem embPt_some {a : k} (hE : (Wa a).IsElliptic) (hEL : (Wa (algebraMap k L a)).IsElliptic)
    {x y : k} (h : (curveE a).Nonsingular x y) :
    embPt L a (.some x y h) = .some (algebraMap k L x) (algebraMap k L y) (by
      rw [nonsingular_iff' hEL]
      rw [nonsingular_iff' hE] at h
      have := congrArg (algebraMap k L) h
      simpa using this) := by
  simp only [embPt, AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom]
  rw [castPt_some, Point.map_some, castPt_some]
  rfl

theorem embPt_injective (a : k) : Function.Injective (embPt L a) := by
  intro P Q h
  simp only [embPt, AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom] at h
  exact (castPt (bcE_self a)).injective
    (Point.map_injective (Algebra.ofId k L) ((castPt (bcE (L := L) a)).injective h))

theorem embPt_sigma {a : k} (hE : (Wa a).IsElliptic) (hEL : (Wa (algebraMap k L a)).IsElliptic)
    {ω : k} (hω : ω ^ 2 + ω + 1 = 0)
    (hωL : (algebraMap k L ω) ^ 2 + algebraMap k L ω + 1 = 0) (P : (curveE a).Point) :
    embPt L a (sigmaG hω hE P) = sigmaG hωL hEL (embPt L a P) := by
  cases P with
  | zero =>
    have : embPt L a (sigmaG hω hE 0) = sigmaG hωL hEL (embPt L a 0) := by simp only [map_zero]
    exact this
  | some x y h =>
    rw [sigmaG_some, embPt_some hE hEL, embPt_some hE hEL, sigmaG_some]
    apply Point.some_eq_some
    · rw [map_mul]
    · rfl

theorem frobPt_embPt {a : k} (hE : (Wa a).IsElliptic) (hEL : (Wa (algebraMap k L a)).IsElliptic)
    (φ : L →+* L) (hφ : ∀ x : k, φ (algebraMap k L x) = algebraMap k L x)
    (P : (curveE a).Point) : frobPt φ (hφ a) hEL (embPt L a P) = embPt L a P := by
  cases P with
  | zero =>
    have : frobPt φ (hφ a) hEL (embPt L a 0) = embPt L a 0 := by
      rw [map_zero, frobPt_zero]
    exact this
  | some x y h =>
    rw [embPt_some hE hEL]
    show Point.some (φ (algebraMap k L x)) (φ (algebraMap k L y)) _ = _
    apply Point.some_eq_some
    · exact hφ x
    · exact hφ y

end Embed

/-! ## Finite-field arithmetic -/

section FF

variable {k : Type} [Field k] [Fintype k]

/-- `3 ∣ q − 1` when `𝔽_q` contains a primitive cube root of unity. -/
theorem three_dvd_card_sub_one {ω : k} (hω : ω ^ 2 + ω + 1 = 0) (h3 : (3 : k) ≠ 0) :
    3 ∣ Nat.card k - 1 := by
  have hω0 : ω ≠ 0 := by rintro rfl; norm_num at hω
  have hω1 : ω ≠ 1 := by
    rintro rfl; apply h3; linear_combination hω
  let u : kˣ := Units.mk0 ω hω0
  have hu3 : u ^ 3 = 1 := Units.ext (by simp [u]; linear_combination (ω - 1) * hω)
  have hu1 : u ≠ 1 := fun h => hω1 (by simpa [u] using congrArg Units.val h)
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have ho : orderOf u = 3 := orderOf_eq_prime hu3 hu1
  rw [← Nat.card_units, ← ho]
  exact orderOf_dvd_natCard u

/-- **Cube criterion**: if `3m = q − 1` and `l^m = 1` then `l` is a cube. -/
theorem cube_of_pow_eq_one {m : ℕ} (hm : Nat.card k - 1 = 3 * m) {l : k} (hl : l ≠ 0)
    (h : l ^ m = 1) : ∃ t : k, t ^ 3 = l := by
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := kˣ)
  obtain ⟨n, hn⟩ : Units.mk0 l hl ∈ Submonoid.powers g := by
    rw [mem_powers_iff_mem_zpowers]; apply hg
  have hn : g ^ n = Units.mk0 l hl := hn
  have hmpos : 0 < m := by
    have : 1 < Nat.card k := Finite.one_lt_card
    omega
  have key : 3 * m ∣ n * m := by
    rw [← hm, ← Nat.card_units, ← orderOf_eq_card_of_forall_mem_zpowers hg]
    apply orderOf_dvd_of_pow_eq_one
    rw [pow_mul, hn]
    exact Units.ext (by simp [h])
  obtain ⟨j, rfl⟩ := Nat.dvd_of_mul_dvd_mul_right hmpos key
  refine ⟨((g ^ j : kˣ) : k), ?_⟩
  have : (g ^ j) ^ 3 = Units.mk0 l hl := by rw [← pow_mul, mul_comm]; exact hn
  have := congrArg Units.val this
  simpa using this

end FF

/-! ## The sub-gap and the reduction -/

/-- **Sub-gap: the Frobenius endomorphism lies in `ℤ[ω]`** (Deuring; Silverman AEC III.4.2,
V.3.1 and II.10 (CM curves over finite fields); for `y² = x³ + a²` over `𝔽_q ∋ ζ₃` the
`q`-Frobenius `(x, y) ↦ (x^q, y^q)` is the endomorphism `[π]` for some `π ∈ ℤ[ζ₃]`, explicitly
`π = −J(χ, ψ)`-type Jacobi sum, Ireland–Rosen Ch. 18 §3). Stated pointwise on `E(L)` for every
extension field `L`. -/
def Gap_FrobInEis : Prop :=
  ∀ (k : Type) [Field k] [Fintype k] [DecidableEq k] (ω a : k) (hω : ω ^ 2 + ω + 1 = 0)
    (_hE : (Wa a).IsElliptic), ∃ π : ℤ × ℤ, ∀ (L : Type) [Field L] [Algebra k L] [DecidableEq L]
      (hωL : (algebraMap k L ω) ^ 2 + algebraMap k L ω + 1 = 0)
      (hEL : (Wa (algebraMap k L a)).IsElliptic) (P : (curveE (algebraMap k L a)).Point),
      frobPt (FiniteField.frobeniusAlgHom k L).toRingHom
          ((FiniteField.frobeniusAlgHom k L).commutes a) hEL P =
        act (sigmaG hωL hEL) π P

/-- **`Gap_CMFrobFinite` from `Gap_FrobInEis`** (the cubic-twist half of formula (3.4)). -/
theorem gap_CMFrobFinite_of (gF : Gap_FrobInEis) : Gap_CMFrobFinite := by
  intro k _ _ _ ω a a' hω hE hE' hnc
  haveI := Fintype.ofFinite k
  obtain ⟨h6, ha0⟩ := elliptic_facts hE
  obtain ⟨-, ha'0⟩ := elliptic_facts hE'
  have h3 : (3 : k) ≠ 0 := by
    intro h; apply h6; rw [show (6 : k) = 2 * 3 by norm_num, h, mul_zero]
  obtain ⟨m, hm⟩ := three_dvd_card_sub_one hω h3
  set l := a' / a with hldef
  have hl0 : l ≠ 0 := div_ne_zero ha'0 ha0
  have hla : l * a = a' := div_mul_cancel₀ a' ha0
  set z := l ^ m with hzdef
  have hq1 : 1 ≤ Nat.card k := Nat.one_le_iff_ne_zero.mpr Nat.card_pos.ne'
  have hz3 : z ^ 3 = 1 := by
    rw [hzdef, ← pow_mul, mul_comm, ← hm, Nat.card_eq_fintype_card]
    exact FiniteField.pow_card_sub_one_eq_one l hl0
  have hz1 : z ≠ 1 := by
    intro h
    obtain ⟨t, ht⟩ := cube_of_pow_eq_one hm hl0 h
    exact hnc ⟨t, by rw [ht, hla]⟩
  have hz2 : z ^ 2 + z + 1 = 0 := by
    have : (z - 1) * (z ^ 2 + z + 1) = 0 := by linear_combination hz3
    exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 hz1)
  have hzω : z = ω ∨ z = ω ^ 2 := by
    have : (z - ω) * (z - ω ^ 2) = 0 := by linear_combination hz2 + (-z + ω - 1) * hω
    rcases mul_eq_zero.1 this with h | h
    · exact Or.inl (sub_eq_zero.1 h)
    · exact Or.inr (sub_eq_zero.1 h)
  have hz4 : (z ^ 2) ^ 2 + z ^ 2 + 1 = 0 := by linear_combination hz2 + z * hz3
  -- the algebraic closure
  let L := AlgebraicClosure k
  letI : DecidableEq L := Classical.decEq L
  let ι := algebraMap k L
  obtain ⟨μ, hμ⟩ := IsAlgClosed.exists_pow_nat_eq (ι l) (by norm_num : 0 < 3)
  have hμ0 : μ ≠ 0 := by
    rintro rfl; apply hl0; apply ι.injective; rw [map_zero, ← hμ]; ring
  let φ : L →+* L := (FiniteField.frobeniusAlgHom k L).toRingHom
  have hφι : ∀ x : k, φ (ι x) = ι x := fun x => (FiniteField.frobeniusAlgHom k L).commutes x
  have hφμ : φ μ = ι z * μ := by
    show μ ^ Fintype.card k = _
    rw [← Nat.card_eq_fintype_card, show Nat.card k = 3 * m + 1 by omega, pow_succ, pow_mul, hμ,
      hzdef, map_pow]
  have hι6 : (6 : L) ≠ 0 := by
    intro h; apply h6; apply ι.injective; rw [map_ofNat, map_zero]; exact h
  have hEL : (Wa (ι a)).IsElliptic :=
    isElliptic_Wa' hι6 (fun h => ha0 (ι.injective (by rw [h, map_zero])))
  have hEL' : (Wa (ι a')).IsElliptic :=
    isElliptic_Wa' hι6 (fun h => ha'0 (ι.injective (by rw [h, map_zero])))
  have hωL : (ι ω) ^ 2 + ι ω + 1 = 0 := by
    have := congrArg ι hω; simpa using this
  have hA' : ι a' = μ ^ 3 * ι a := by rw [hμ, ← map_mul, hla]
  -- Frobenius of `E_a` over `L`
  obtain ⟨π, hπ⟩ := gF k ω a hω hE
  have hFrob := hπ L hωL hEL
  set s := sigmaG hωL hEL with hsdef
  set s' := sigmaG hωL hEL' with hs'def
  have hss : ∀ P, s (s P) = -P - s P := sigmaG_sq hωL hEL
  have hss' : ∀ P, s' (s' P) = -P - s' P := sigmaG_sq hωL hEL'
  -- `t = ι z`, `[t²] = [ζ]`
  have ht3 : (ι z) ^ 3 = 1 := by rw [← map_pow, hz3, map_one]
  have ht2 : ((ι z) ^ 2) ^ 2 + (ι z) ^ 2 + 1 = 0 := by
    have := congrArg ι hz4; simpa using this
  obtain ⟨ζ, ζ', hsum, hsig⟩ : ∃ ζ ζ' : ℤ × ℤ,
      (∀ p : ℤ × ℤ, eisMul ((1, 0) - ζ) ((1, 0) - p) +
        eisMul ((1, 0) - ζ') ((1, 0) - eisMul ζ p) = (3, 0)) ∧
      ∀ P, sigmaG ht2 hEL P = act s ζ P := by
    rcases hzω with hz | hz
    · refine ⟨(-1, -1), (0, 1), fun p => ?_, fun P => ?_⟩
      · ext <;> simp [eisMul] <;> ring
      · rw [sigmaG_sq_eq ht2 hωL (by rw [hz]) hEL P, ← hsdef, hss]
        simp [act, sub_eq_add_neg]
    · refine ⟨(0, 1), (-1, -1), fun p => ?_, fun P => ?_⟩
      · ext <;> simp [eisMul] <;> ring
      · have hzz : (ι z) ^ 2 = ι ω := by
          rw [hz, ← map_pow]; congr 1; linear_combination (ω ^ 2 - ω) * hω
        rw [sigmaG_congr ht2 hωL hzz hEL P]
        simp [act, hsdef]
  -- `[1 − π]` kills `E_a(k)`
  have hk1 : ∀ P : (curveE a).Point, act (sigmaG hω hE) ((1, 0) - π) P = 0 := by
    intro P
    apply embPt_injective (L := L) a
    rw [map_zero, act_hom (sigmaG hω hE) s (embPt L a) (embPt_sigma hE hEL hω hωL), act_sub,
      act_one, ← hFrob, frobPt_embPt hE hEL φ hφι, sub_self]
  -- `[1 − ζπ]` kills `E_{a'}(k)`
  have hk2 : ∀ P : (curveE a').Point, act (sigmaG hω hE') ((1, 0) - eisMul ζ π) P = 0 := by
    intro P
    apply embPt_injective (L := L) a'
    rw [map_zero, act_hom (sigmaG hω hE') s' (embPt L a') (embPt_sigma hE' hEL' hω hωL),
      act_sub, act_one]
    obtain ⟨R, hR⟩ := twist_surj hμ0 hA' hEL hEL' (embPt L a' P)
    have hfix := frobPt_embPt hE' hEL' φ hφι P
    rw [← hR] at hfix ⊢
    rw [frob_twist φ hμ0 hA' hEL hEL' (hφι a) (hφι a') hφμ ht3 ht2, hsig, hFrob,
      ← act_mul s hss, act_hom s s' (twist hμ0 hA' hEL') (twist_sigma hμ0 hA' hEL hEL' hωL)]
      at hfix
    rw [hfix, sub_self]
  refine ⟨eisMul ((1, 0) - ζ) ((1, 0) - π), eisMul ((1, 0) - ζ') ((1, 0) - eisMul ζ π),
    hsum π, fun P => ?_, fun P => ?_⟩
  · have := act_mul (sigmaG hω hE) (sigmaG_sq hω hE) ((1, 0) - ζ) ((1, 0) - π) P
    rw [hk1, act_zero_pt] at this
    exact this
  · have := act_mul (sigmaG hω hE') (sigmaG_sq hω hE') ((1, 0) - ζ') ((1, 0) - eisMul ζ π) P
    rw [hk2, act_zero_pt] at this
    exact this

/-- Non-vacuity of the hypotheses of `Gap_CMFrobFinite` / `Gap_FrobInEis`: in `𝔽₇`, `ω = 2` is a
primitive cube root of unity and `2` is not a cube. -/
example : ((2 : ZMod 7) ^ 2 + 2 + 1 = 0) ∧ ¬ ∃ t : ZMod 7, t ^ 3 * 1 = 2 := by
  refine ⟨by decide, ?_⟩
  rintro ⟨t, ht⟩
  revert ht
  revert t
  decide

end R5D
end H10NumberFields

#print axioms H10NumberFields.R5D.gap_CMFrobFinite_of
