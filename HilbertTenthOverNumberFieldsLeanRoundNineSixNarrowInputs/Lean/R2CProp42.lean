import Mathproof.H10NumberFields.R2CPrelims
import Mathproof.H10NumberFields.L1Final

/-!
# Proposition 4.2 of arXiv 2612.08971 (§4.2, l.1526–1558)

`gap_prop42_of_subgaps : L4.Gap_Prop42` from four strictly smaller sub-gaps, each a named
classical theorem:

* `Gap_Prop42_IntDioph` : Denef [Den75] (`ℤ` is Diophantine in `ℤ[ζ₃]`) transported through the
  Diophantine ring model of `O` on `Λ` (Proposition 4.1): every `ℤ`-Diophantine set of integers is
  Diophantine on integer indices.
* `Gap_Prop42_ExpDioph` : DPRM [DPR61, Mat70] for `e = pᵐ` over `ℤ`.
* `Gap_Prop42_Rumely` : valuation rings of a number field are Diophantine [Rum80, §3].
* `Gap_Prop42_FormalGroup` : the formal group of `E_a` at a place `w ∤ 6a` (Silverman AEC IV,
  VII.2): `W = [N]P₀` reduces to the identity, `w(Z([pʲ]W)) ≥ j`,
  `Z([z]V) ≡ z Z(V) mod Z(V)²`, and `Z(V) ≠ 0` for `V ≠ 0` in the torsion-free `Λ`.

Everything else in the paper's proof is proved here: the relation `I` itself
(`(b, [n]P₀) ∈ I` iff there is an integer `m ≥ max(m₀, |n|)` with `(0_E, [m]P₀, b) ∈ T` and
`Z([n]V) ≡ b Z(V) mod Z(V)² O_{M,w}`, `V = [pᵐ]W`), its Diophantine-ness over `K`
(restriction of scalars `diophPred_weilRes`, the index calculus, Lagrange's four squares), the
witnesses from Proposition 3.1(1), and the contradiction from Proposition 3.1(2), the product
formula (`liouville`) and `h_M(b) = h_K(b)` (R2A).

K1 (provability as stated): `Gap_Prop42` is provable as stated: `P₀`, `Q₀` are genuine points of
`E_a(M)`, `pointCode` is the concrete coding, and `T_one`/`T_two` are exactly what the paper uses.
No structure change. With the `|δ|^{1/2}` form of `T_two` the prime `p` need not be large
(`h(b) ≪ √m` is sublinear).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R2C

open Manin72Full.Dioph MvPolynomial L4 NumberField IsDedekindDomain

/-! ## Coordinates of points -/

section Coords

variable {M : Type} [Field M] {a : M}

/-- The formal-group parameter `Z = -x/y` (`0` at `0_E`). -/
noncomputable def zCoord : (curveE a).Point → M
  | .zero => 0
  | .some x y _ => -x / y

/-- The `y`-coordinate (`0` at `0_E`). -/
def yCoord : (curveE a).Point → M
  | .zero => 0
  | .some _ y _ => y

/-- The flag of `pointCode` (`1` at `0_E`). -/
def flagC : (curveE a).Point → M
  | .zero => 1
  | .some _ _ _ => 0

end Coords

/-! ## Sub-gaps -/

/-- **Sub-gap: Denef + ring model** (arXiv 2612.08971 §4.2, first paragraph: "The set `ℤ` is
Diophantine in `O` by Denef [Den75], so `Λ_ℤ` is now Diophantine in `Λ`. We may therefore quantify
integer indices"; with the ring model of `O` on `Λ` from Proposition 4.1). Every Diophantine
subset of `ℤᵏ` is Diophantine on integer indices. -/
def Gap_Prop42_IntDioph : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : Sec3Handoff K),
    IdxDioph D.ptCode (Fin 2) Empty (fun n _ => n 1 = eisMul (n 0) (n 0)) →
    ∀ (k : ℕ) (S : (Fin k → ℤ) → Prop), DiophPred (R := ℤ) S →
      IdxDioph D.ptCode (Fin k) Empty (fun n _ => ∃ t, S t ∧ ∀ i, n i = (t i, 0))

/-- **Sub-gap: DPRM for `e = pᵐ`** (arXiv 2612.08971 §4.2: "The relation `e = pᵐ` for `m ≥ 0` is
recursively enumerable and hence Diophantine ... by DPRM [DPR61, Mat70]"). Over `ℤ`. -/
def Gap_Prop42_ExpDioph : Prop :=
  ∀ p : ℕ, DiophPred (R := ℤ) (fun v : Fin 2 → ℤ => 0 ≤ v 0 ∧ v 1 = (p : ℤ) ^ (v 0).toNat)

/-- **Sub-gap: Rumely** (arXiv 2612.08971 §4.2: "the fixed valuation ring is Diophantine by
Rumely [Rum80, §3, pp. 203–204]"). -/
def Gap_Prop42_Rumely : Prop :=
  ∀ (M : Type) [Field M] [NumberField M] (w : HeightOneSpectrum (𝓞 M)),
    DiophPred (R := M) (fun x : Unit → M => w.valuation M (x ()) ≤ 1)

/-- **Sub-gap: the formal group of `E_a`** (arXiv 2612.08971 §4.2, l.1540–1548; Silverman AEC
Prop. IV.2.3, VII.2.2, VII.3.1). For a point `P` of infinite order on `y² = x³ + a²` there are a
place `w ∤ 6a`, the residue characteristic `p` of `w`, and `N = #Ẽ(k_w)` such that, with
`V_j = [pʲN]P`: `w(Z(V_j)) ≥ j`; `Z([z]V_j) ≡ z Z(V_j) mod Z(V_j)²`; and non-zero multiples of `P`
have `x ≠ 0` ("the non-identity zeros of `Z` have order three") and `y ≠ 0`. -/
def Gap_Prop42_FormalGroup : Prop :=
  ∀ (M : Type) [Field M] [NumberField M] [DecidableEq M] (a : M), a ≠ 0 →
    ∀ P : (curveE a).Point, (∀ k : ℤ, k • P = 0 → k = 0) →
    ∃ (w : HeightOneSpectrum (𝓞 M)) (p N : ℕ), 0 < p ∧ 0 < N ∧
      (∀ k : ℤ, k ≠ 0 → ∃ (x y : M) (hxy : (curveE a).Nonsingular x y),
          k • P = .some x y hxy ∧ x ≠ 0 ∧ y ≠ 0) ∧
      (∀ j : ℕ, w.valuation M (zCoord (((p ^ j * N : ℕ) : ℤ) • P)) ≤ WithZero.exp (-(j : ℤ))) ∧
      (∀ (j : ℕ) (z : ℤ), w.valuation M (zCoord (z • (((p ^ j * N : ℕ) : ℤ) • P)) -
          (z : M) * zCoord (((p ^ j * N : ℕ) : ℤ) • P)) ≤
        w.valuation M (zCoord (((p ^ j * N : ℕ) : ℤ) • P)) ^ 2)

/-! ## The congruence `Z(U) ≡ b Z(V) mod Z(V)² O_w` in coordinates -/

section Congruence

variable {K M : Type} [Field K] [Field M] [Algebra K M] {m : ℕ}

theorem code_x (β : Module.Basis (Fin m) K M) {a : M} (P : (curveE a).Point) (i : Fin m) :
    pointCode β P (Fin.castSucc (Fin.castAdd m i)) = β.repr (xCoord P) i := by
  cases P with
  | zero => simp [pointCode, xCoord]
  | some x y _ => simp [pointCode, xCoord]

theorem code_y (β : Module.Basis (Fin m) K M) {a : M} (P : (curveE a).Point) (i : Fin m) :
    pointCode β P (Fin.castSucc (Fin.natAdd m i)) = β.repr (yCoord P) i := by
  cases P with
  | zero => simp [pointCode, yCoord]
  | some x y _ => simp only [pointCode, yCoord, Fin.snoc_castSucc, Fin.append_right]

theorem code_y' (β : Module.Basis (Fin m) K M) {a : M} (P : (curveE a).Point) (i : Fin m) :
    pointCode β P (Fin.castSucc (i.addNat m)) = β.repr (yCoord P) i := by
  have e : (Fin.natAdd m i : Fin (m + m)) = i.addNat m := by
    ext; simp [Nat.add_comm]
  rw [← e]
  exact code_y β P i

theorem code_flag (β : Module.Basis (Fin m) K M) {a : M} (P : (curveE a).Point) :
    algebraMap K M (pointCode β P (Fin.last _)) = flagC P := by
  cases P with
  | zero => simp [pointCode, flagC]
  | some x y _ => simp [pointCode, flagC]

theorem sum_scalar (β : Module.Basis (Fin m) K M) (f : K) :
    ∑ i, (f * β.repr 1 i) • β i = algebraMap K M f := by
  simp_rw [mul_smul, ← Finset.smul_sum, β.sum_repr, Algebra.algebraMap_eq_smul_one]

/-- The six `K`-coordinate blocks fed to the congruence: `x, y, flag` of `U`, `x, y` of `V`, and `b`. -/
noncomputable def sel (β : Module.Basis (Fin m) K M) :
    Fin 6 → Fin m → (((Fin 2 × Fin (m + m + 1)) ⊕ Fin 1) → K) → K :=
  ![fun i v => v (Sum.inl (0, Fin.castSucc (Fin.castAdd m i))),
    fun i v => v (Sum.inl (0, Fin.castSucc (Fin.natAdd m i))),
    fun i v => v (Sum.inl (0, Fin.last _)) * β.repr 1 i,
    fun i v => v (Sum.inl (1, Fin.castSucc (Fin.castAdd m i))),
    fun i v => v (Sum.inl (1, Fin.castSucc (Fin.natAdd m i))),
    fun i v => v (Sum.inr 0) * β.repr 1 i]

theorem isPolyFun_sel (β : Module.Basis (Fin m) K M) :
    ∀ si : Fin 6 × Fin m, IsPolyFun (R := K) (sel β si.1 si.2) := by
  rintro ⟨s, i⟩
  fin_cases s
  · exact IsPolyFun.var _
  · exact IsPolyFun.var _
  · exact (IsPolyFun.var _).mul (IsPolyFun.const _)
  · exact IsPolyFun.var _
  · exact IsPolyFun.var _
  · exact (IsPolyFun.var _).mul (IsPolyFun.const _)

theorem ofCoords_sel (β : Module.Basis (Fin m) K M) {a : M} (Pt : Fin 2 → (curveE a).Point)
    (b : Fin 1 → K) :
    ofCoords β (fun si : Fin 6 × Fin m => sel β si.1 si.2
      (Sum.elim (fun p : Fin 2 × Fin (m + m + 1) => pointCode β (Pt p.1) p.2) b)) =
      ![xCoord (Pt 0), yCoord (Pt 0), flagC (Pt 0), xCoord (Pt 1), yCoord (Pt 1),
        algebraMap K M (b 0)] := by
  funext s
  fin_cases s
  · simp [ofCoords, sel, code_x]
  · simp [ofCoords, sel, code_y, code_y']
  · simp [ofCoords, sel, sum_scalar, code_flag]
  · simp [ofCoords, sel, code_x]
  · simp [ofCoords, sel, code_y, code_y']
  · simp [ofCoords, sel, sum_scalar]

variable [NumberField M]

/-- The congruence as a polynomial condition on the six values, with `r ∈ O_w`. -/
def P6 (w : HeightOneSpectrum (𝓞 M)) (y : Fin 6 → M) : Prop :=
  ∃ r : M, w.valuation M r ≤ 1 ∧
    -(y 0) * y 4 ^ 2 + y 5 * y 3 * (y 1 + y 2) * y 4 = r * y 3 ^ 2 * (y 1 + y 2)

theorem diophPred_P6 (gR : Gap_Prop42_Rumely) (w : HeightOneSpectrum (𝓞 M)) :
    DiophPred (R := M) (P6 w) := by
  have h1 : DiophPred (fun v : Fin 6 ⊕ Unit → M => w.valuation M (v (Sum.inr ())) ≤ 1) :=
    DiophPred.of_unary (Ψ := fun x => w.valuation M x ≤ 1) (gR M w) (IsPolyFun.var (Sum.inr ()))
  have h2 : DiophPred (fun v : Fin 6 ⊕ Unit → M =>
      -(v (Sum.inl 0)) * v (Sum.inl 4) ^ 2 +
        v (Sum.inl 5) * v (Sum.inl 3) * (v (Sum.inl 1) + v (Sum.inl 2)) * v (Sum.inl 4) =
      v (Sum.inr ()) * v (Sum.inl 3) ^ 2 * (v (Sum.inl 1) + v (Sum.inl 2))) :=
    DiophPred.eq
      ⟨-(X (Sum.inl 0)) * X (Sum.inl 4) ^ 2 +
        X (Sum.inl 5) * X (Sum.inl 3) * (X (Sum.inl 1) + X (Sum.inl 2)) * X (Sum.inl 4),
        fun v => by simp⟩
      ⟨X (Sum.inr ()) * X (Sum.inl 3) ^ 2 * (X (Sum.inl 1) + X (Sum.inl 2)), fun v => by simp⟩
  have h3 := DiophPred.exists_ (β := Unit) (h1.and h2)
  refine DiophPred.congr (fun y => ?_) h3
  simp only [P6, Sum.elim_inl, Sum.elim_inr]
  constructor
  · rintro ⟨u, hu1, hu2⟩
    exact ⟨u (), hu1, hu2⟩
  · rintro ⟨r, hr1, hr2⟩
    exact ⟨fun _ => r, hr1, hr2⟩

/-- `Z(U) ≡ b Z(V) mod Z(V)² O_w`, cleared of denominators, on the coordinates of `U`, `V`. -/
def congPts (w : HeightOneSpectrum (𝓞 M)) {a : M} (PU PV : (curveE a).Point) (b : K) : Prop :=
  P6 w ![xCoord PU, yCoord PU, flagC PU, xCoord PV, yCoord PV, algebraMap K M b]

theorem key_iff (xU t xV yV B r : M) (ht : t ≠ 0) (hy : yV ≠ 0) :
    (-xU * yV ^ 2 + B * xV * t * yV = r * xV ^ 2 * t) ↔
      (-xU / t - B * (-xV / yV) = r * (-xV / yV) ^ 2) := by
  have hc : t * yV ^ 2 ≠ 0 := mul_ne_zero ht (pow_ne_zero 2 hy)
  have e1 : -xU / t - B * (-xV / yV) = (-xU * yV ^ 2 + B * xV * t * yV) / (t * yV ^ 2) := by
    field_simp
    ring
  have e2 : r * (-xV / yV) ^ 2 = (r * xV ^ 2 * t) / (t * yV ^ 2) := by
    field_simp
  rw [e1, e2]
  exact (div_left_inj' hc).symm

theorem zCoord_eq {a : M} {PU : (curveE a).Point}
    (hU : PU = 0 ∨ ∃ (xU yU : M) (hU' : (curveE a).Nonsingular xU yU), PU = .some xU yU hU' ∧ yU ≠ 0) :
    zCoord PU = -(xCoord PU) / (yCoord PU + flagC PU) ∧ yCoord PU + flagC PU ≠ 0 := by
  rcases hU with rfl | ⟨xU, yU, hU', rfl, hyU⟩
  · refine ⟨?_, ?_⟩
    · show (0 : M) = -0 / (0 + 1)
      simp
    · show (0 : M) + 1 ≠ 0
      simp
  · refine ⟨?_, ?_⟩
    · show -xU / yU = -xU / (yU + 0)
      simp
    · show yU + 0 ≠ 0
      simpa using hyU

theorem congPts_iff (w : HeightOneSpectrum (𝓞 M)) {a : M} {PU PV : (curveE a).Point} (b : K)
    {xV yV : M} {hV : (curveE a).Nonsingular xV yV} (hPV : PV = .some xV yV hV)
    (hyV : yV ≠ 0)
    (hU : PU = 0 ∨ ∃ (xU yU : M) (hU' : (curveE a).Nonsingular xU yU), PU = .some xU yU hU' ∧ yU ≠ 0) :
    congPts w PU PV b ↔
      ∃ r : M, w.valuation M r ≤ 1 ∧
        zCoord PU - algebraMap K M b * zCoord PV = r * zCoord PV ^ 2 := by
  obtain ⟨hz, ht⟩ := zCoord_eq hU
  subst hPV
  unfold congPts P6
  refine exists_congr fun r => and_congr_right fun _ => ?_
  rw [hz]
  have := key_iff (xCoord PU) (yCoord PU + flagC PU) xV yV (algebraMap K M b) r ht hyV
  simpa [xCoord, yCoord, zCoord] using this

end Congruence

/-- The congruence relation on indices is Diophantine over `K`. -/
theorem congDioph {K : Type} [Field K] [NumberField K] (gR : Gap_Prop42_Rumely) (D : CurveData K)
    (w : HeightOneSpectrum (𝓞 D.M)) :
    IdxDioph D.ptCode (Fin 2) (Fin 1)
      (fun n b => congPts w (eisPoint D.P₀ D.Q₀ (n 0)) (eisPoint D.P₀ D.Q₀ (n 1)) (b 0)) := by
  have hΛ : CodeDioph D.ptCode := R2A.CurveData'.codeDioph D
  have h1 := diophPred_weilRes D.basis (diophPred_P6 gR w)
  have h2 := diophPred_subst h1 (fun si v => sel D.basis si.1 si.2 v) (isPolyFun_sel D.basis)
  have hQ : DiophPred (fun v : (Fin 2 × Fin D.L) ⊕ Fin 1 → K =>
      P6 w (ofCoords D.basis (fun si : Fin 6 × Fin D.m => sel D.basis si.1 si.2 v))) := h2
  refine IdxDioph.congr (fun n b => ?_) (IdxDioph.of_diophPred (τ := Fin 1) hΛ hQ)
  have := ofCoords_sel D.basis (fun i => eisPoint D.P₀ D.Q₀ (n i)) b
  exact Iff.of_eq (congrArg (P6 w) this)

/-! ## The integer conditions -/

theorem intSet_dioph (gE : Gap_Prop42_ExpDioph) (m₀ p N : ℕ) :
    DiophPred (R := ℤ) (fun t : Fin 4 → ℤ => (m₀ : ℤ) ≤ t 1 ∧ |t 0| ≤ t 1 ∧
      t 2 = (p : ℤ) ^ (t 1).toNat * N ∧ t 3 = t 0 * t 2) := by
  have c1 : DiophPred (R := ℤ) (fun t : Fin 4 → ℤ => (m₀ : ℤ) ≤ t 1) :=
    diophPred_int_le (IsPolyFun.const _) (IsPolyFun.var 1)
  have c2a : DiophPred (R := ℤ) (fun t : Fin 4 → ℤ => t 0 ≤ t 1) :=
    diophPred_int_le (IsPolyFun.var 0) (IsPolyFun.var 1)
  have c2b : DiophPred (R := ℤ) (fun t : Fin 4 → ℤ => -t 0 ≤ t 1) :=
    diophPred_int_le (IsPolyFun.var 0).neg (IsPolyFun.var 1)
  have c3e : DiophPred (R := ℤ) (fun v : (Fin 4 ⊕ Unit) → ℤ =>
      0 ≤ v (Sum.inl 1) ∧ v (Sum.inr ()) = (p : ℤ) ^ (v (Sum.inl 1)).toNat) := by
    have := diophPred_subst (gE p)
      (![fun v : (Fin 4 ⊕ Unit) → ℤ => v (Sum.inl 1), fun v => v (Sum.inr ())])
      (by intro b; fin_cases b <;> exact IsPolyFun.var _)
    exact DiophPred.congr (fun v => by simp) this
  have c3m : DiophPred (R := ℤ) (fun v : (Fin 4 ⊕ Unit) → ℤ =>
      v (Sum.inl 2) = v (Sum.inr ()) * N) :=
    DiophPred.eq (IsPolyFun.var _) ((IsPolyFun.var _).mul (IsPolyFun.const _))
  have c3 := DiophPred.exists_ (β := Unit) (c3e.and c3m)
  have c4 : DiophPred (R := ℤ) (fun t : Fin 4 → ℤ => t 3 = t 0 * t 2) :=
    DiophPred.eq (IsPolyFun.var 3) ((IsPolyFun.var 0).mul (IsPolyFun.var 2))
  refine DiophPred.congr (fun t => ?_) (c1.and ((c2a.and c2b).and (c3.and c4)))
  simp only [Sum.elim_inl, Sum.elim_inr]
  have hm₀ : (0 : ℤ) ≤ m₀ := by positivity
  constructor
  · rintro ⟨h1, ⟨h2a, h2b⟩, ⟨u, ⟨_, hu⟩, h3⟩, h4⟩
    exact ⟨h1, abs_le.mpr ⟨by linarith, h2a⟩, by rw [h3, hu], h4⟩
  · rintro ⟨h1, h2, h3, h4⟩
    have ha := abs_le.mp h2
    exact ⟨h1, ⟨ha.2, by linarith⟩, ⟨fun _ => (p : ℤ) ^ (t 1).toNat, ⟨by linarith, rfl⟩, h3⟩, h4⟩

theorem eisPoint_int {M : Type} [Field M] [DecidableEq M] {a : M} (P Q : (curveE a).Point)
    (k : ℤ) : eisPoint P Q (k, 0) = k • P := by
  simp [eisPoint]

/-- `B ⊆ ℤᵐ⁰`-cancellation. -/
theorem vcancel {Γ : Type*} [LinearOrderedCommGroupWithZero Γ] {x y c : Γ} (hc : c ≠ 0)
    (h : x * c ≤ y * c) : x ≤ y := by
  have := mul_le_mul_left h c⁻¹
  simpa [mul_inv_cancel_right₀ hc] using this

/-! ## Proposition 4.2 -/

/-- **Proposition 4.2** (arXiv 2612.08971) from the four sub-gaps. -/
theorem gap_prop42_of_subgaps (gI : Gap_Prop42_IntDioph) (gE : Gap_Prop42_ExpDioph)
    (gR : Gap_Prop42_Rumely) (gF : Gap_Prop42_FormalGroup) : L4.Gap_Prop42 := by
  intro K _ _ D hsq
  have hinj := D.ptCode_injective
  have hΛ : CodeDioph D.ptCode := R2A.CurveData'.codeDioph D.toCurveData
  have htf : ∀ k : ℤ, k • D.P₀ = 0 → k = 0 := by
    intro k hk
    have h1 : eisPoint D.P₀ D.Q₀ (k, 0) = eisPoint D.P₀ D.Q₀ (0, 0) := by
      simp [eisPoint, hk]
    have := D.pt_injective h1
    simpa using congrArg Prod.fst this
  obtain ⟨w, p, N, hp, hN, hnz, hval, hcg⟩ := gF D.M D.a D.ha D.P₀ htf
  obtain ⟨C, hC⟩ := D.T_two 1
  have hd0 : (0 : ℝ) < Module.finrank ℚ D.M := by exact_mod_cast Module.finrank_pos
  obtain ⟨m₀, hm₀1, hm₀⟩ := exists_m0 ((Module.finrank ℚ D.M : ℝ) * (3 + max C 0))
  let vv : ℤ → ℤ := fun m => (p : ℤ) ^ m.toNat * N
  have hvv : ∀ j : ℕ, vv j = ((p ^ j * N : ℕ) : ℤ) := by
    intro j; simp [vv]
  have hVpt : ∀ j : ℕ, eisPoint D.P₀ D.Q₀ (vv j, 0) = ((p ^ j * N : ℕ) : ℤ) • D.P₀ := by
    intro j; rw [eisPoint_int, hvv]
  have hUpt : ∀ (j : ℕ) (z : ℤ), eisPoint D.P₀ D.Q₀ (z * vv j, 0) =
      z • (((p ^ j * N : ℕ) : ℤ) • D.P₀) := by
    intro j z; rw [eisPoint_int, hvv, mul_smul]
  have hkpos : ∀ j : ℕ, ((p ^ j * N : ℕ) : ℤ) ≠ 0 := by
    intro j; positivity
  have hUcase : ∀ (j : ℕ) (z : ℤ), z • (((p ^ j * N : ℕ) : ℤ) • D.P₀) = 0 ∨
      ∃ (xU yU : D.M) (hU' : (curveE D.a).Nonsingular xU yU),
        z • (((p ^ j * N : ℕ) : ℤ) • D.P₀) = .some xU yU hU' ∧ yU ≠ 0 := by
    intro j z
    by_cases hz0 : z = 0
    · left; simp [hz0]
    · right
      obtain ⟨xU, yU, hU', hUeq, -, hyU⟩ := hnz (z * ((p ^ j * N : ℕ) : ℤ))
        (mul_ne_zero hz0 (hkpos j))
      exact ⟨xU, yU, hU', by rw [← mul_smul]; exact hUeq, hyU⟩
  -- the relation `I`
  let I : K → ℤ × ℤ → Prop := fun b n => ∃ z m : ℤ, n = (z, 0) ∧ (m₀ : ℤ) ≤ m ∧ |z| ≤ m ∧
      D.T 1 (0, 0) (m, 0) (fun _ => b) ∧
      congPts w (eisPoint D.P₀ D.Q₀ (z * vv m, 0)) (eisPoint D.P₀ D.Q₀ (vv m, 0)) b
  refine ⟨I, ?_, ?_, ?_⟩
  · -- Diophantine
    let fB : Fin 4 → Fin 1 ⊕ Fin 4 := ![Sum.inl 0, Sum.inr 1, Sum.inr 2, Sum.inr 3]
    let gT : Fin 2 → Fin 1 ⊕ Fin 4 := ![Sum.inr 0, Sum.inr 1]
    let gC : Fin 2 → Fin 1 ⊕ Fin 4 := ![Sum.inr 3, Sum.inr 2]
    have hS := intSet_dioph gE m₀ p N
    have hB0 := gI K D hsq 4 _ hS
    have hB1 := IdxDioph.comap_free (Empty.elim : Empty → Fin 1) hB0
    have hB := IdxDioph.comap_idx hinj hΛ fB hB1
    have hA := IdxDioph.eq_const (τ := Fin 1) hinj hΛ (Sum.inr 0 : Fin 1 ⊕ Fin 4) (0, 0)
    have hT0 := L4.idxDioph_of_codedSet D.toCurveData (D.T 1) (D.T_dioph 1)
    have hT := IdxDioph.comap_idx hinj hΛ gT hT0
    have hC0 := congDioph gR D.toCurveData w
    have hCg := IdxDioph.comap_idx hinj hΛ gC hC0
    have hAll := hA.and hinj (hB.and hinj (hT.and hinj hCg))
    have hE := IdxDioph.exists_idx (κ := Fin 4) hAll
    refine IdxDioph.congr (fun n b => ?_) hE
    have hb : b = fun _ => b 0 := funext fun i => by fin_cases i; rfl
    simp only [Function.comp_apply, fB, gT, gC, Sum.elim_inl, Sum.elim_inr,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons]
    constructor
    · rintro ⟨k, hk0, ⟨t, ⟨h1, h2, h3, h4⟩, ht⟩, hTk, hCk⟩
      have e0 := ht 0
      have e1 := ht 1
      have e2 := ht 2
      have e3 := ht 3
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, Sum.elim_inl,
        Sum.elim_inr, Function.comp_apply] at e0 e1 e2 e3
      refine ⟨t 0, t 1, e0, h1, h2, ?_, ?_⟩
      · rw [hk0, e1, hb] at hTk; exact hTk
      · rw [e3, e2, h4, h3] at hCk; exact hCk
    · rintro ⟨z, m, hn, hm, hz, hT', hC'⟩
      refine ⟨![(0, 0), (m, 0), (vv m, 0), (z * vv m, 0)], rfl,
        ⟨![z, m, vv m, z * vv m], ⟨by simpa using hm, by simpa using hz, by simp [vv],
          by simp⟩, ?_⟩, ?_, ?_⟩
      · intro i
        fin_cases i <;> simp [hn]
      · rw [hb]; simpa using hT'
      · simpa using hC'
  · -- soundness
    rintro b n ⟨z, m, rfl, hm, hz, hT, hcg'⟩
    refine ⟨rfl, ?_⟩
    by_contra hbz
    have hm0 : (0 : ℤ) ≤ m := le_trans (by positivity) hm
    obtain ⟨j, rfl⟩ := Int.eq_ofNat_of_zero_le hm0
    rw [hVpt, hUpt] at hcg'
    obtain ⟨xV, yV, hV', hVeq, hxV, hyV⟩ := hnz _ (hkpos j)
    obtain ⟨r, hr, hreq⟩ := (congPts_iff w b hVeq hyV (hUcase j z)).mp hcg'
    have ht : zCoord (((p ^ j * N : ℕ) : ℤ) • D.P₀) ≠ 0 := by
      rw [hVeq]
      simp only [zCoord]
      exact div_ne_zero (neg_ne_zero.mpr hxV) hyV
    have hcgz := hcg j z
    set t := zCoord (((p ^ j * N : ℕ) : ℤ) • D.P₀) with ht_def
    set x : D.M := algebraMap K D.M b - (z : D.M) with hx_def
    have hx : x ≠ 0 := by
      intro h0
      apply hbz
      have : algebraMap K D.M b = algebraMap K D.M (z : K) := by
        rw [map_intCast]; exact sub_eq_zero.mp h0
      exact (algebraMap K D.M).injective this
    have hxt : x * t = (zCoord (z • (((p ^ j * N : ℕ) : ℤ) • D.P₀)) - (z : D.M) * t) - r * t ^ 2 := by
      rw [hx_def]
      linear_combination (-1 : D.M) * hreq
    have hvt : w.valuation D.M t ≠ 0 := by simpa using ht
    have hvx : w.valuation D.M x ≤ w.valuation D.M t := by
      have h1 : w.valuation D.M (x * t) ≤ w.valuation D.M t ^ 2 := by
        rw [hxt]
        apply Valuation.map_sub_le
        · exact hcgz
        · rw [map_mul]
          calc w.valuation D.M r * w.valuation D.M (t ^ 2)
              ≤ 1 * w.valuation D.M (t ^ 2) := mul_le_mul_left hr _
            _ = w.valuation D.M t ^ 2 := by rw [one_mul, map_pow]
      rw [map_mul, pow_two] at h1
      exact vcancel hvt h1
    have hvj : w.valuation D.M x ≤ WithZero.exp (-(j : ℤ)) := le_trans hvx (hval j)
    have hL := liouville w hx j hvj
    have hsub := Height.logHeight₁_sub_le (algebraMap K D.M b) (z : D.M)
    rw [NumberField.totalWeight_eq_finrank] at hsub
    have hbh : Height.logHeight₁ (algebraMap K D.M b) = Module.finrank ℚ D.M * h b := by
      have := R2A.h_algebraMap (K := K) (M := D.M) b
      rw [R2A.h_def] at this
      rw [← this]
      field_simp
    have hzb := logHeight₁_intCast_le (F := D.M) z
    have hj1 : (1 : ℝ) ≤ j := by
      have : (1 : ℤ) ≤ j := le_trans (by exact_mod_cast hm₀1) hm
      exact_mod_cast this
    have hδ : eisDelta (0, 0) ((j : ℤ), 0) ≠ 0 := by
      simp only [eisDelta, eisMul]
      intro h0
      have := congrArg Prod.fst h0
      simp at this
      omega
    have hTb := hC (0, 0) ((j : ℤ), 0) (fun _ => b) hT hδ 0
    have hnorm : Real.sqrt (Real.sqrt (eisNorm (eisDelta (0, 0) ((j : ℤ), 0)))) = Real.sqrt j := by
      have : eisNorm (eisDelta (0, 0) ((j : ℤ), 0)) = (j : ℤ) ^ 2 := by
        simp [eisNorm, eisDelta, eisMul]
      rw [this]
      push_cast
      rw [Real.sqrt_sq (by positivity)]
    rw [hnorm] at hTb
    have hlogz : Real.log |(z : ℝ)| ≤ Real.log j := by
      rcases eq_or_ne z 0 with rfl | hz0
      · simp only [Int.cast_zero, abs_zero, Real.log_zero]
        exact Real.log_nonneg hj1
      · apply Real.log_le_log (by positivity)
        have : (|z| : ℤ) ≤ (j : ℤ) := hz
        have : ((|z| : ℤ) : ℝ) ≤ ((j : ℤ) : ℝ) := by exact_mod_cast this
        simpa using this
    have hsj : 1 ≤ Real.sqrt j := Real.one_le_sqrt.mpr hj1
    have hlogj : Real.log j ≤ 2 * Real.sqrt j := log_le_two_sqrt (by linarith)
    have hlog2 : Real.log 2 ≤ Real.sqrt j := by
      have := Real.log_two_lt_d9; linarith
    have hCb : h b ≤ max C 0 * Real.sqrt j :=
      le_trans hTb (mul_le_mul_of_nonneg_right (le_max_left _ _) (Real.sqrt_nonneg _))
    have e1 : (Module.finrank ℚ D.M : ℝ) * Real.log 2 ≤
        (Module.finrank ℚ D.M : ℝ) * Real.sqrt j := mul_le_mul_of_nonneg_left hlog2 hd0.le
    have e2 : (Module.finrank ℚ D.M : ℝ) * h b ≤
        (Module.finrank ℚ D.M : ℝ) * (max C 0 * Real.sqrt j) := mul_le_mul_of_nonneg_left hCb hd0.le
    have e3 : (Module.finrank ℚ D.M : ℝ) * Real.log |(z : ℝ)| ≤
        (Module.finrank ℚ D.M : ℝ) * (2 * Real.sqrt j) :=
      mul_le_mul_of_nonneg_left (le_trans hlogz hlogj) hd0.le
    have e4 : (Module.finrank ℚ D.M : ℝ) * (3 + max C 0) * Real.sqrt j =
        (Module.finrank ℚ D.M : ℝ) * Real.sqrt j +
          (Module.finrank ℚ D.M : ℝ) * (max C 0 * Real.sqrt j) +
          (Module.finrank ℚ D.M : ℝ) * (2 * Real.sqrt j) := by ring
    have hlt := hm₀ j (by exact_mod_cast hm)
    have hxdef : Height.logHeight₁ x = Height.logHeight₁ (algebraMap K D.M b - (z : D.M)) := rfl
    linarith
  · -- completeness
    intro z
    obtain ⟨Nb, hNb, hTb⟩ := D.T_one 1 (fun _ => (z : K))
    refine ⟨z, ((Nb * (m₀ + z.natAbs) : ℕ) : ℤ), rfl, ?_, ?_, ?_, ?_⟩
    · have : m₀ ≤ Nb * (m₀ + z.natAbs) :=
        le_trans (Nat.le_add_right _ _) (Nat.le_mul_of_pos_left _ hNb)
      exact_mod_cast this
    · have : z.natAbs ≤ Nb * (m₀ + z.natAbs) :=
        le_trans (Nat.le_add_left _ _) (Nat.le_mul_of_pos_left _ hNb)
      have h2 : ((z.natAbs : ℕ) : ℤ) ≤ ((Nb * (m₀ + z.natAbs) : ℕ) : ℤ) := by exact_mod_cast this
      simpa [Int.natCast_natAbs] using h2
    · apply hTb
      refine ⟨?_, ?_⟩
      · simp only [eisDelta, eisMul]
        simp only [mul_zero, sub_zero, Prod.fst_sub, Prod.mk_sub_mk]
        exact ⟨((m₀ + z.natAbs : ℕ) : ℤ), by push_cast; ring⟩
      · simp [eisDelta, eisMul]
    · set j := Nb * (m₀ + z.natAbs)
      rw [hVpt, hUpt]
      obtain ⟨xV, yV, hV', hVeq, hxV, hyV⟩ := hnz _ (hkpos j)
      rw [congPts_iff w (z : K) hVeq hyV (hUcase j z)]
      have ht : zCoord (((p ^ j * N : ℕ) : ℤ) • D.P₀) ≠ 0 := by
        rw [hVeq]
        simp only [zCoord]
        exact div_ne_zero (neg_ne_zero.mpr hxV) hyV
      set t := zCoord (((p ^ j * N : ℕ) : ℤ) • D.P₀) with ht_def
      have ht2 : t ^ 2 ≠ 0 := pow_ne_zero 2 ht
      refine ⟨(zCoord (z • (((p ^ j * N : ℕ) : ℤ) • D.P₀)) - (z : D.M) * t) / t ^ 2, ?_, ?_⟩
      · have hvt2 : w.valuation D.M (t ^ 2) ≠ 0 := by simpa using ht2
        apply vcancel hvt2
        rw [← map_mul, div_mul_cancel₀ _ ht2, one_mul, map_pow]
        exact hcg j z
      · rw [map_intCast, div_mul_cancel₀ _ ht2]

#print axioms gap_prop42_of_subgaps

/-- The final theorem with Proposition 4.2 replaced by its four sub-gaps, and R2-A's proofs of
`Gap_MultipleCoordsDioph`, `Gap_HeightBasis` plugged in. -/
theorem undecidable_of_gaps_R2C (g313 : Gap_Prop313) (gN : L4.Gap_NeronTateLower)
    (gI : Gap_Prop42_IntDioph) (gE : Gap_Prop42_ExpDioph) (gR : Gap_Prop42_Rumely)
    (gF : Gap_Prop42_FormalGroup)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_of_gaps g313 R2A.gap_multipleCoordsDioph_proved R2A.gap_heightBasis_proved gN
    (gap_prop42_of_subgaps gI gE gR gF) hA K

#print axioms undecidable_of_gaps_R2C

end R2C
end H10NumberFields
