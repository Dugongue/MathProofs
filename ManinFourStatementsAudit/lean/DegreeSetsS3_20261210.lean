import Mathlib.NumberTheory.SumFourSquares
import Mathlib.Computability.RE
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Algebra.Group.Pointwise.Set.Basic
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# Audit 2026-12-10, lane L3: arithmetic and set-algebraic core of the mapping-degree-set results

Statement S3: every symmetric c.e. set containing 0, and every one-signed c.e. set containing 0,
is a mapping degree set `D(M, N)` of closed oriented connected 8-manifolds.

Manifolds and degree theory are not in Mathlib.  This file formalises the parts of the argument
that are pure algebra or number theory, and takes the topological inputs as named hypotheses.

1. `frame_forces_unit`: the frame lemma (Lemma 2.1 of SymmetricComputablyEnumerableDegreeSets).
2. `Sset_eq_Pure`: the cross-talk removal (Lemmas 1.1, 2.1, 2.2 and Proposition 2.3 of that
   package): for the alternating trilinear form `mu = mu_1 + mu_2` on `A ⊕ B ⊕ C ⊕ D`, with the
   frame, the set `S(mu; alpha, gamma)` equals the set of values `aᵀ z_A` of the pure bilinear
   systems `M(y_C) z_A = g`, `M(y_C)ᵀ x_B = a` with `(y_C)_0 = ±1`.
3. `symmetric_normal_form`: DPRM (named hypothesis) + Lagrange turn a symmetric c.e. `A ∋ 0`
   into `{0} ∪ ±{t : t = 1 + Σu², P(t, Σ W²) = 0}`.
4. `intersection_principle`, `one_signed_degree_set`: the set algebra of
   OneSignedComputablyEnumerableDegreeSets, Prop. 1 and Thm. 3, from the cited connected-sum laws
   (Costoya–Muñoz–Viruel Lemmas 3.1, 3.2; Sun–Wang–Wu–Zheng Lemma 3.8) and Waring for fourth powers.
5. `sign_selector_minus`, `sign_selection_identity`, `symmetric_intersection_obstruction`:
   number theory and set algebra of SignSelectingDegreeSets (Cor. 2(a), Thm. 5, Prop. 8).
-/

namespace Audit20261210.S3

open Finset

/-! ## 1. The frame lemma -/

/-- Lemma 2.1 of SymmetricComputablyEnumerableDegreeSets: the three frame equations
`y0 a - x0 b = 1`, `y0 c - z0 d = 1`, `z0 b = y0 e` force `y0 = ±1`. -/
theorem frame_forces_unit (y0 x0 z0 a b c d e : ℤ) (h1 : y0 * a - x0 * b = 1)
    (h2 : y0 * c - z0 * d = 1) (h3 : z0 * b = y0 * e) : y0 = 1 ∨ y0 = -1 := by
  have hb : b = y0 * (b * c - d * e) := by linear_combination (-b) * h2 + (-d) * h3
  have hu : y0 * (a - x0 * (b * c - d * e)) = 1 := by linear_combination h1 + x0 * hb
  exact Int.eq_one_or_neg_one_of_mul_eq_one hu

/-! ## 2. The tripartite form and the cross-talk removal -/

section Form

variable {ιA ιB ιC : Type} [Fintype ιA] [Fintype ιB] [Fintype ιC]
  [DecidableEq ιA] [DecidableEq ιB] [DecidableEq ιC]

/-- `T(a, b, c) = bᵀ M(c) a` with `M(c) = Σ_k c_k A_k`; `Ak k` is the `N_B × N_A` matrix `A_k`. -/
def T (Ak : ιC → ιB → ιA → ℤ) (a : ιA → ℤ) (b : ιB → ℤ) (c : ιC → ℤ) : ℤ :=
  ∑ k, ∑ i, ∑ j, c k * (b i * (Ak k i j * a j))

/-- The lattice `U = A ⊕ B ⊕ C ⊕ D`, with `D` indexed by the coordinates `d ≠ c0` of `C`. -/
abbrev U (ιA ιB ιC : Type) (c0 : ιC) :=
  (ιA → ℤ) × (ιB → ℤ) × (ιC → ℤ) × ({k : ιC // k ≠ c0} → ℤ)

/-- `ω_d = c_0^* ∧ c_d^*`. -/
def om (c0 : ιC) (d : {k : ιC // k ≠ c0}) (u v : ιC → ℤ) : ℤ := u c0 * v d.1 - u d.1 * v c0

/-- `mu = mu_1 + mu_2`: `mu_1` is the alternation of `T` over `S_3`, `mu_2 = Σ_d e_d^* ∧ ω_d`. -/
def mu (Ak : ιC → ιB → ιA → ℤ) (c0 : ιC) (x y w : U ιA ιB ιC c0) : ℤ :=
  T Ak x.1 y.2.1 w.2.2.1 - T Ak x.1 w.2.1 y.2.2.1 - T Ak y.1 x.2.1 w.2.2.1
    + T Ak y.1 w.2.1 x.2.2.1 + T Ak w.1 x.2.1 y.2.2.1 - T Ak w.1 y.2.1 x.2.2.1
    + ∑ d, (x.2.2.2 d * om c0 d y.2.2.1 w.2.2.1 - y.2.2.2 d * om c0 d x.2.2.1 w.2.2.1
      + w.2.2.2 d * om c0 d x.2.2.1 y.2.2.1)

/-- `alpha(u) = aᵀ u_A`. -/
def alpha {c0 : ιC} (a : ιA → ℤ) (w : U ιA ιB ιC c0) : ℤ := ∑ j, a j * w.1 j

/-- `gamma(u) = gᵀ u_B`. -/
def gamma {c0 : ιC} (g : ιB → ℤ) (w : U ιA ιB ιC c0) : ℤ := ∑ i, g i * w.2.1 i

/-- `S(mu; alpha, gamma) = {mu(x,y,z) : mu(x,y,·) = alpha, mu(y,z,·) = gamma}`. -/
def Sset (Ak : ιC → ιB → ιA → ℤ) (c0 : ιC) (a : ιA → ℤ) (g : ιB → ℤ) : Set ℤ :=
  {v | ∃ x y z : U ιA ιB ιC c0, (∀ w, mu Ak c0 x y w = alpha a w) ∧
    (∀ w, mu Ak c0 y z w = gamma g w) ∧ v = mu Ak c0 x y z}

/-- The pure set: `(y_C)_0 = ±1`, `M(y_C) z_A = g` (tested against every `w_B`),
`M(y_C)ᵀ x_B = a` (tested against every `w_A`), value `aᵀ z_A`. -/
def Pure (Ak : ιC → ιB → ιA → ℤ) (c0 : ιC) (a : ιA → ℤ) (g : ιB → ℤ) : Set ℤ :=
  {v | ∃ yC : ιC → ℤ, (yC c0 = 1 ∨ yC c0 = -1) ∧
    ∃ zA : ιA → ℤ, (∀ wB, T Ak zA wB yC = ∑ i, g i * wB i) ∧
    ∃ xB : ιB → ℤ, (∀ wA, T Ak wA xB yC = ∑ j, a j * wA j) ∧ v = ∑ j, a j * zA j}

variable (Ak : ιC → ιB → ιA → ℤ)

theorem T_zero_a (b : ιB → ℤ) (c : ιC → ℤ) : T Ak 0 b c = 0 := by simp [T]
theorem T_zero_b (a : ιA → ℤ) (c : ιC → ℤ) : T Ak a 0 c = 0 := by simp [T]
theorem T_zero_c (a : ιA → ℤ) (b : ιB → ℤ) : T Ak a b 0 = 0 := by simp [T]

theorem T_sub_a (a a' : ιA → ℤ) (b : ιB → ℤ) (c : ιC → ℤ) :
    T Ak (a - a') b c = T Ak a b c - T Ak a' b c := by
  simp only [T, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun i _ =>
    Finset.sum_congr rfl fun j _ => ?_
  simp only [Pi.sub_apply]; ring

theorem T_sub_b (a : ιA → ℤ) (b b' : ιB → ℤ) (c : ιC → ℤ) :
    T Ak a (b - b') c = T Ak a b c - T Ak a b' c := by
  simp only [T, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun i _ =>
    Finset.sum_congr rfl fun j _ => ?_
  simp only [Pi.sub_apply]; ring

theorem T_smul_a (s : ℤ) (a : ιA → ℤ) (b : ιB → ℤ) (c : ιC → ℤ) :
    T Ak (s • a) b c = s * T Ak a b c := by
  simp only [T, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun i _ =>
    Finset.sum_congr rfl fun j _ => ?_
  simp only [Pi.smul_apply, smul_eq_mul]; ring

theorem T_smul_b (s : ℤ) (a : ιA → ℤ) (b : ιB → ℤ) (c : ιC → ℤ) :
    T Ak a (s • b) c = s * T Ak a b c := by
  simp only [T, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun i _ =>
    Finset.sum_congr rfl fun j _ => ?_
  simp only [Pi.smul_apply, smul_eq_mul]; ring

theorem T_smul_c (s : ℤ) (a : ιA → ℤ) (b : ιB → ℤ) (c : ιC → ℤ) :
    T Ak a b (s • c) = s * T Ak a b c := by
  simp only [T, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun i _ =>
    Finset.sum_congr rfl fun j _ => ?_
  simp only [Pi.smul_apply, smul_eq_mul]; ring

theorem om_zero_left (c0 : ιC) (d : {k : ιC // k ≠ c0}) (v : ιC → ℤ) : om c0 d 0 v = 0 := by
  simp [om]

theorem om_zero_right (c0 : ιC) (d : {k : ιC // k ≠ c0}) (u : ιC → ℤ) : om c0 d u 0 = 0 := by
  simp [om]

theorem sum_single_mul {ι : Type} [Fintype ι] [DecidableEq ι] (d : ι) (F : ι → ℤ) :
    ∑ e, (Pi.single d (1 : ℤ) : ι → ℤ) e * F e = F d := by
  rw [Finset.sum_eq_single d]
  · simp
  · intro e _ he; simp [Pi.single_eq_of_ne he]
  · intro h; exact absurd (Finset.mem_univ d) h

theorem sum_mul_single {ι : Type} [Fintype ι] [DecidableEq ι] (d : ι) (F : ι → ℤ) :
    ∑ e, F e * (Pi.single d (1 : ℤ) : ι → ℤ) e = F d := by
  rw [Finset.sum_eq_single d]
  · simp
  · intro e _ he; simp [Pi.single_eq_of_ne he]
  · intro h; exact absurd (Finset.mem_univ d) h

/-- `mu` is alternating in its first two slots. -/
theorem mu_alt12 (c0 : ιC) (x w : U ιA ιB ιC c0) : mu Ak c0 x x w = 0 := by
  have hs : ∑ d, (x.2.2.2 d * om c0 d x.2.2.1 w.2.2.1 - x.2.2.2 d * om c0 d x.2.2.1 w.2.2.1
      + w.2.2.2 d * om c0 d x.2.2.1 x.2.2.1) = 0 := by
    apply Finset.sum_eq_zero; intro d _; simp only [om]; ring
  unfold mu; rw [hs]; ring

/-- `mu` is alternating in its last two slots. -/
theorem mu_alt23 (c0 : ιC) (x y : U ιA ιB ιC c0) : mu Ak c0 x y y = 0 := by
  have hs : ∑ d, (x.2.2.2 d * om c0 d y.2.2.1 y.2.2.1 - y.2.2.2 d * om c0 d x.2.2.1 y.2.2.1
      + y.2.2.2 d * om c0 d x.2.2.1 y.2.2.1) = 0 := by
    apply Finset.sum_eq_zero; intro d _; simp only [om]; ring
  unfold mu; rw [hs]; ring

/-- Lemma 1.1, A-slot. -/
theorem mu_A (c0 : ιC) (x y : U ιA ιB ιC c0) (wA : ιA → ℤ) :
    mu Ak c0 x y (wA, 0, 0, 0) = T Ak wA x.2.1 y.2.2.1 - T Ak wA y.2.1 x.2.2.1 := by
  simp [mu, T_zero_a, T_zero_b, T_zero_c, om_zero_left, om_zero_right]

/-- Lemma 1.1, B-slot. -/
theorem mu_B (c0 : ιC) (x y : U ιA ιB ιC c0) (wB : ιB → ℤ) :
    mu Ak c0 x y (0, wB, 0, 0) = T Ak y.1 wB x.2.2.1 - T Ak x.1 wB y.2.2.1 := by
  simp [mu, T_zero_a, T_zero_b, T_zero_c, om_zero_left, om_zero_right] <;> ring

/-- Lemma 1.1, D-slot: `mu(x, y, e_d) = ω_d(x_C, y_C)`. -/
theorem mu_D (c0 : ιC) (x y : U ιA ιB ιC c0) (d : {k : ιC // k ≠ c0}) :
    mu Ak c0 x y (0, 0, 0, Pi.single d 1) = om c0 d x.2.2.1 y.2.2.1 := by
  simp [mu, T_zero_a, T_zero_b, T_zero_c, om_zero_left, om_zero_right, sum_single_mul]

/-- Frame column: if column `fA` of every `A_k` is zero except `(A_{c0})_{fB, fA} = 1`,
then `T(e_{fA}, b, c) = c_{c0} b_{fB}`. -/
theorem T_frame_col (c0 : ιC) (fA : ιA) (fB : ιB)
    (hcol : ∀ k i, Ak k i fA = if k = c0 ∧ i = fB then 1 else 0) (b : ιB → ℤ) (c : ιC → ℤ) :
    T Ak (Pi.single fA 1) b c = c c0 * b fB := by
  unfold T
  have inner : ∀ k i, ∑ j, c k * (b i * (Ak k i j * (Pi.single fA (1 : ℤ) : ιA → ℤ) j))
      = c k * (b i * Ak k i fA) := by
    intro k i
    rw [Finset.sum_eq_single fA]
    · simp
    · intro j _ hj; simp [Pi.single_eq_of_ne hj]
    · intro h; exact absurd (Finset.mem_univ fA) h
  simp only [inner, hcol]
  rw [Finset.sum_eq_single c0]
  · rw [Finset.sum_eq_single fB]
    · simp
    · intro i _ hi; simp [hi]
    · intro h; exact absurd (Finset.mem_univ _) h
  · intro k _ hk; apply Finset.sum_eq_zero; intro i _; simp [hk]
  · intro h; exact absurd (Finset.mem_univ _) h

/-- Frame row: if row `hB` of every `A_k` is zero except `(A_{c0})_{hB, hA} = 1`,
then `T(a, e_{hB}, c) = c_{c0} a_{hA}`. -/
theorem T_frame_row (c0 : ιC) (hA : ιA) (hB : ιB)
    (hrow : ∀ k j, Ak k hB j = if k = c0 ∧ j = hA then 1 else 0) (a : ιA → ℤ) (c : ιC → ℤ) :
    T Ak a (Pi.single hB 1) c = c c0 * a hA := by
  unfold T
  have inner : ∀ k, ∑ i, ∑ j, c k * ((Pi.single hB (1 : ℤ) : ιB → ℤ) i * (Ak k i j * a j))
      = ∑ j, c k * (Ak k hB j * a j) := by
    intro k
    rw [Finset.sum_eq_single hB]
    · simp
    · intro i _ hi; simp [Pi.single_eq_of_ne hi]
    · intro h; exact absurd (Finset.mem_univ hB) h
  simp only [inner, hrow]
  rw [Finset.sum_eq_single c0]
  · rw [Finset.sum_eq_single hA]
    · simp
    · intro j _ hj; simp [hj]
    · intro h; exact absurd (Finset.mem_univ _) h
  · intro k _ hk; apply Finset.sum_eq_zero; intro j _; simp [hk]
  · intro h; exact absurd (Finset.mem_univ _) h

/-- **Cross-talk removal (Proposition 2.3 of SymmetricComputablyEnumerableDegreeSets).**
With the frame (column `fA` and row `hB` of the `A_k` as in `T_frame_col`, `T_frame_row`,
`a_{fA} = 1`, `g_{hB} = 1`), `S(mu; alpha, gamma)` is exactly the pure set. -/
theorem Sset_eq_Pure (c0 : ιC) (a : ιA → ℤ) (g : ιB → ℤ) (fA hA : ιA) (fB hB : ιB)
    (hcol : ∀ k i, Ak k i fA = if k = c0 ∧ i = fB then 1 else 0)
    (hrow : ∀ k j, Ak k hB j = if k = c0 ∧ j = hA then 1 else 0)
    (ha : a fA = 1) (hg : g hB = 1) :
    Sset Ak c0 a g = Pure Ak c0 a g := by
  ext v
  constructor
  · rintro ⟨x, y, z, hx, hz, rfl⟩
    -- the constraint families used
    have xA : ∀ wA, T Ak wA x.2.1 y.2.2.1 - T Ak wA y.2.1 x.2.2.1 = ∑ j, a j * wA j := by
      intro wA; have := hx (wA, 0, 0, 0); rw [mu_A] at this; exact this
    have zB : ∀ wB, T Ak z.1 wB y.2.2.1 - T Ak y.1 wB z.2.2.1 = ∑ i, g i * wB i := by
      intro wB; have := hz (0, wB, 0, 0); rw [mu_B] at this; exact this
    have zA : ∀ wA, T Ak wA y.2.1 z.2.2.1 = T Ak wA z.2.1 y.2.2.1 := by
      intro wA; have := hz (wA, 0, 0, 0); rw [mu_A] at this
      have h0 : gamma g ((wA, 0, 0, 0) : U ιA ιB ιC c0) = 0 := by simp [gamma]
      rw [h0] at this; linarith
    have xD : ∀ d, om c0 d x.2.2.1 y.2.2.1 = 0 := by
      intro d; have := hx (0, 0, 0, Pi.single d 1); rw [mu_D] at this
      have h0 : alpha a ((0, 0, 0, Pi.single d 1) : U ιA ιB ιC c0) = 0 := by simp [alpha]
      rw [h0] at this; exact this
    have zD : ∀ d, om c0 d y.2.2.1 z.2.2.1 = 0 := by
      intro d; have := hz (0, 0, 0, Pi.single d 1); rw [mu_D] at this
      have h0 : gamma g ((0, 0, 0, Pi.single d 1) : U ιA ιB ιC c0) = 0 := by simp [gamma]
      rw [h0] at this; exact this
    -- the frame forces y0 = ±1
    have e1 := xA (Pi.single fA 1)
    rw [T_frame_col Ak c0 fA fB hcol, T_frame_col Ak c0 fA fB hcol, sum_mul_single, ha] at e1
    have e2 := zB (Pi.single hB 1)
    rw [T_frame_row Ak c0 hA hB hrow, T_frame_row Ak c0 hA hB hrow, sum_mul_single, hg] at e2
    have e3 := zA (Pi.single fA 1)
    rw [T_frame_col Ak c0 fA fB hcol, T_frame_col Ak c0 fA fB hcol] at e3
    have hy0 : y.2.2.1 c0 = 1 ∨ y.2.2.1 c0 = -1 :=
      frame_forces_unit (y.2.2.1 c0) (x.2.2.1 c0) (z.2.2.1 c0) (x.2.1 fB) (y.2.1 fB) (z.1 hA)
        (y.1 hA) (z.2.1 fB) e1 e2 e3
    have hsq : y.2.2.1 c0 * y.2.2.1 c0 = 1 := by rcases hy0 with h | h <;> rw [h] <;> norm_num
    -- the D-gadget: x_C and z_C are multiples of y_C
    have hxC : x.2.2.1 = (y.2.2.1 c0 * x.2.2.1 c0) • y.2.2.1 := by
      funext k
      by_cases hk : k = c0
      · rw [hk]; simp only [Pi.smul_apply, smul_eq_mul]
        linear_combination (-(x.2.2.1 c0)) * hsq
      · have h : x.2.2.1 c0 * y.2.2.1 k - x.2.2.1 k * y.2.2.1 c0 = 0 := xD ⟨k, hk⟩
        simp only [Pi.smul_apply, smul_eq_mul]
        linear_combination (-(x.2.2.1 k)) * hsq - (y.2.2.1 c0) * h
    have hzC : z.2.2.1 = (y.2.2.1 c0 * z.2.2.1 c0) • y.2.2.1 := by
      funext k
      by_cases hk : k = c0
      · rw [hk]; simp only [Pi.smul_apply, smul_eq_mul]
        linear_combination (-(z.2.2.1 c0)) * hsq
      · have h : y.2.2.1 c0 * z.2.2.1 k - y.2.2.1 k * z.2.2.1 c0 = 0 := zD ⟨k, hk⟩
        simp only [Pi.smul_apply, smul_eq_mul]
        linear_combination (-(z.2.2.1 k)) * hsq + (y.2.2.1 c0) * h
    -- normalised solutions
    set s := y.2.2.1 c0 * x.2.2.1 c0 with hs
    set t := y.2.2.1 c0 * z.2.2.1 c0 with ht
    have hxi : ∀ wA, T Ak wA (x.2.1 - s • y.2.1) y.2.2.1 = ∑ j, a j * wA j := by
      intro wA
      rw [T_sub_b, T_smul_b]
      have := xA wA
      rw [hxC, T_smul_c] at this
      linarith
    have hzeta : ∀ wB, T Ak (z.1 - t • y.1) wB y.2.2.1 = ∑ i, g i * wB i := by
      intro wB
      rw [T_sub_a, T_smul_a]
      have := zB wB
      rw [hzC, T_smul_c] at this
      linarith
    have hay : ∑ j, a j * y.1 j = 0 := by
      have := hx y; rw [mu_alt23] at this; exact this.symm
    have hsplit : ∑ j, a j * (z.1 - t • y.1) j
        = ∑ j, a j * z.1 j - t * ∑ j, a j * y.1 j := by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
    refine ⟨y.2.2.1, hy0, z.1 - t • y.1, hzeta, x.2.1 - s • y.2.1, hxi, ?_⟩
    rw [hsplit, hay, mul_zero, sub_zero]
    exact hx z
  · rintro ⟨yC, -, zA, hz, xB, hxB, rfl⟩
    refine ⟨((0 : ιA → ℤ), xB, (0 : ιC → ℤ), 0), ((0 : ιA → ℤ), (0 : ιB → ℤ), yC, 0),
      (zA, (0 : ιB → ℤ), (0 : ιC → ℤ), 0), ?_, ?_, ?_⟩
    · intro w
      simpa [mu, alpha, T_zero_a, T_zero_b, T_zero_c, om_zero_left, om_zero_right] using hxB w.1
    · intro w
      simpa [mu, gamma, T_zero_a, T_zero_b, T_zero_c, om_zero_left, om_zero_right] using hz w.2.1
    · simpa [mu, T_zero_a, T_zero_b, T_zero_c, om_zero_left, om_zero_right] using (hxB zA).symm

end Form

/-! ## 3. The normal form of a symmetric c.e. set (DPRM + Lagrange) -/

/-- Verbatim copy of `MvPolynomial.IsNatDiophantine` from PaperLib
(google-deepmind/formal-papers @73c76b4, `PaperLib/NumberTheory/Diophantine/ExistentialSet.lean`). -/
def IsNatDiophantine {n : ℕ} (S : Set (Fin n → ℕ)) : Prop :=
  ∃ (m : ℕ) (P : MvPolynomial (Fin n ⊕ Fin m) ℤ), ∀ v : Fin n → ℕ,
    v ∈ S ↔ ∃ w : Fin m → ℕ,
      MvPolynomial.eval (Sum.elim (fun i ↦ (v i : ℤ)) (fun j ↦ (w j : ℤ))) P = 0

/-- CLASSICAL (Davis–Putnam–Robinson–Matiyasevich; M. Davis, "Hilbert's tenth problem is
unsolvable", Amer. Math. Monthly 80 (1973), main theorem).  This is exactly the statement of
`MvPolynomial.isNatDiophantine_of_rePred` in PaperLib (formal-papers @73c76b4,
`PaperLib/NumberTheory/Diophantine/DPRM.lean`), proved there under the standard axioms; it is not
imported because PaperLib is a v4.36 library and this file lives in the v4.33 tree. -/
def DPRM : Prop :=
  ∀ (n : ℕ) (S : Set (Fin n → ℕ)), REPred (fun v => v ∈ S) → IsNatDiophantine S

theorem four_squares_int (n : ℕ) : ∃ u : Fin 4 → ℤ, ∑ i, u i ^ 2 = (n : ℤ) := by
  obtain ⟨a, b, c, d, h⟩ := Nat.sum_four_squares n
  refine ⟨![a, b, c, d], ?_⟩
  have h' : ((a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 : ℕ) : ℤ) = n := by exact_mod_cast h
  simpa [Fin.sum_univ_four] using h'

/-- Normal form (UnconditionalAndChiralDegreeSets §6): a symmetric `A ∋ 0` whose positive part
is r.e. equals `{0} ∪ ±{t : ∃ W u, P(t, (Σ_i W_{j,i}²)_j) = 0 ∧ t = 1 + Σ u_i²}`: a coordinate
of the integer zero set of the single polynomial `P(t, ΣW²)² + (t - 1 - Σu²)²`. -/
theorem symmetric_normal_form (hD : DPRM) (A : Set ℤ) (hsym : ∀ a ∈ A, -a ∈ A)
    (h0 : (0 : ℤ) ∈ A)
    (hre : REPred (fun v : Fin 1 → ℕ => v ∈ {v : Fin 1 → ℕ | 0 < v 0 ∧ ((v 0 : ℕ) : ℤ) ∈ A})) :
    ∃ (k : ℕ) (P : MvPolynomial (Fin 1 ⊕ Fin k) ℤ),
      A = {v | v = 0 ∨ ∃ t : ℤ, (v = t ∨ v = -t) ∧ ∃ (W : Fin k → Fin 4 → ℤ) (u : Fin 4 → ℤ),
        MvPolynomial.eval (Sum.elim (fun _ : Fin 1 => t) (fun j => ∑ i, W j i ^ 2)) P = 0
          ∧ t = 1 + ∑ i, u i ^ 2} := by
  obtain ⟨k, P, hP⟩ := hD 1 _ hre
  refine ⟨k, P, ?_⟩
  have pos_mem : ∀ t : ℤ, 0 < t → t ∈ A → ∃ (W : Fin k → Fin 4 → ℤ) (u : Fin 4 → ℤ),
      MvPolynomial.eval (Sum.elim (fun _ : Fin 1 => t) (fun j => ∑ i, W j i ^ 2)) P = 0
        ∧ t = 1 + ∑ i, u i ^ 2 := by
    intro t ht htA
    have hT : (fun _ : Fin 1 => t.toNat) ∈
        {v : Fin 1 → ℕ | 0 < v 0 ∧ ((v 0 : ℕ) : ℤ) ∈ A} := by
      simp only [Set.mem_setOf_eq]
      exact ⟨by omega, by rw [Int.toNat_of_nonneg ht.le]; exact htA⟩
    obtain ⟨w, hw⟩ := (hP _).1 hT
    choose W hW using fun j => four_squares_int (w j)
    obtain ⟨u, hu⟩ := four_squares_int (t - 1).toNat
    refine ⟨W, u, ?_, ?_⟩
    · refine (congrArg (fun f => MvPolynomial.eval f P) ?_).trans hw
      funext o
      cases o with
      | inl i => simp only [Sum.elim_inl]; exact (Int.toNat_of_nonneg ht.le).symm
      | inr j => simp only [Sum.elim_inr]; exact hW j
    · rw [hu, Int.toNat_of_nonneg (by omega)]; ring
  ext v
  constructor
  · intro hv
    rcases lt_trichotomy v 0 with hlt | heq | hgt
    · exact Or.inr ⟨-v, Or.inr (by ring), pos_mem (-v) (by omega) (hsym v hv)⟩
    · exact Or.inl heq
    · exact Or.inr ⟨v, Or.inl rfl, pos_mem v hgt hv⟩
  · rintro (rfl | ⟨t, hvt, W, u, hev, ht⟩)
    · exact h0
    · have htpos : 0 < t := by rw [ht]; positivity
      have hT : (fun _ : Fin 1 => t.toNat) ∈
          {v : Fin 1 → ℕ | 0 < v 0 ∧ ((v 0 : ℕ) : ℤ) ∈ A} := by
        apply (hP _).2
        refine ⟨fun j => (∑ i, W j i ^ 2).toNat, ?_⟩
        refine (congrArg (fun f => MvPolynomial.eval f P) ?_).trans hev
        funext o
        cases o with
        | inl i => simp only [Sum.elim_inl]; exact Int.toNat_of_nonneg htpos.le
        | inr j =>
          simp only [Sum.elim_inr]
          exact Int.toNat_of_nonneg (Finset.sum_nonneg fun i _ => sq_nonneg (W j i))
      have htA : t ∈ A := by
        have h2 : ((t.toNat : ℕ) : ℤ) ∈ A := by
          simp only [Set.mem_setOf_eq] at hT; exact hT.2
        rwa [Int.toNat_of_nonneg htpos.le] at h2
      rcases hvt with rfl | rfl
      · exact htA
      · exact hsym t htA

/-! ## 4. Connected sums: the intersection principle and the one-signed theorem -/

open Pointwise

/-- Abstract data of degree theory in a fixed dimension `n` (here `n = 8`): closed oriented
connected `n`-manifolds `Mfd`, the degree set `D M N`, the set `Dsurj M N` of degrees of
`π₁`-surjective maps, the connected sum `cs`, and the predicate `P7 N : π_{n-1}(N) = 0`. -/
structure DegreeModel where
  Mfd : Type
  D : Mfd → Mfd → Set ℤ
  Dsurj : Mfd → Mfd → Set ℤ
  cs : Mfd → Mfd → Mfd
  P7 : Mfd → Prop

/-- Elementary facts: constant maps have degree 0; a `π₁`-surjective map is a map. -/
def ZeroAndSurj (X : DegreeModel) : Prop :=
  (∀ M N, (0 : ℤ) ∈ X.D M N) ∧ ∀ M N, X.Dsurj M N ⊆ X.D M N

/-- CLASSICAL (Costoya–Muñoz–Viruel, arXiv 2301.13719, Lemma 3.1; Neofytidis–Wang–Wang,
arXiv 2109.13790, Lemma 3.5): if `π_{n-1}(N) = 0` then `D(M₁ # M₂, N) = D(M₁,N) + D(M₂,N)`. -/
def CMVSumLaw (X : DegreeModel) : Prop :=
  ∀ M1 M2 N, X.P7 N → X.D (X.cs M1 M2) N = X.D M1 N + X.D M2 N

/-- CLASSICAL (Costoya–Muñoz–Viruel, arXiv 2301.13719, Lemma 3.2):
`D(M, N₁ # N₂) ⊆ D(M, N₁) ∩ D(M, N₂)`. -/
def CMVInterLaw (X : DegreeModel) : Prop :=
  ∀ M N1 N2, X.D M (X.cs N1 N2) ⊆ X.D M N1 ∩ X.D M N2

/-- CLASSICAL (Sun–Wang–Wu–Zheng, Osaka J. Math. 49 (2012), arXiv 0810.1801, Lemma 3.8, after
Rong–Wang 1992; `n ≥ 3`): `π₁`-surjective maps `M_i → N_i` of the same degree `d` glue to a
`π₁`-surjective map `M₁ # M₂ → N₁ # N₂` of degree `d`. -/
def SWWZGlue (X : DegreeModel) : Prop :=
  ∀ M1 M2 N1 N2 d, d ∈ X.Dsurj M1 N1 → d ∈ X.Dsurj M2 N2 →
    d ∈ X.Dsurj (X.cs M1 M2) (X.cs N1 N2)

/-- CLASSICAL (Hilbert–Waring for fourth powers; `s = 19` by Balasubramanian–Deshouillers–Dress
1986): every natural number is a sum of `s` fourth powers.  For some `s` this is exactly
PaperLib's `hilbert_waring (k := 4)` (formal-papers @73c76b4,
`PaperLib/NumberTheory/Analytic/WeylSum/HilbertWaring.lean`), proved there unconditionally; any
`s` suffices for `one_signed_degree_set`. -/
def WaringFourth (s : ℕ) : Prop := ∀ n : ℕ, ∃ k : Fin s → ℕ, ∑ i, k i ^ 4 = n

/-- The laws are jointly consistent (a trivial model satisfies all of them). -/
def trivialModel : DegreeModel :=
  { Mfd := Unit, D := fun _ _ => Set.univ, Dsurj := fun _ _ => Set.univ, cs := fun _ _ => (),
    P7 := fun _ => True }

theorem trivialModel_laws : ZeroAndSurj trivialModel ∧ CMVSumLaw trivialModel ∧
    CMVInterLaw trivialModel ∧ SWWZGlue trivialModel := by
  refine ⟨⟨fun _ _ => Set.mem_univ _, fun _ _ => Set.subset_univ _⟩, ?_, ?_, ?_⟩
  · intro _ _ _ _
    ext d
    simp only [trivialModel, Set.mem_univ, true_iff]
    exact Set.mem_add.mpr ⟨d, Set.mem_univ _, 0, Set.mem_univ _, add_zero d⟩
  · intro _ _ _ d _; exact ⟨Set.mem_univ d, Set.mem_univ d⟩
  · intro _ _ _ _ d _ _; exact Set.mem_univ d

/-- **Intersection principle** (OneSignedComputablyEnumerableDegreeSets, Prop. 1, `k = 2`). -/
theorem intersection_principle (X : DegreeModel) (hZ : ZeroAndSurj X) (hSum : CMVSumLaw X)
    (hInt : CMVInterLaw X) (hGlue : SWWZGlue X) (M1 M2 N1 N2 : X.Mfd)
    (h1 : X.P7 N1) (h2 : X.P7 N2) (c12 : X.D M1 N2 = {0}) (c21 : X.D M2 N1 = {0})
    (hs : ∀ d, d ∈ X.D M1 N1 → d ∈ X.D M2 N2 → d ≠ 0 →
      d ∈ X.Dsurj M1 N1 ∧ d ∈ X.Dsurj M2 N2) :
    X.D (X.cs M1 M2) (X.cs N1 N2) = X.D M1 N1 ∩ X.D M2 N2 := by
  ext d
  constructor
  · intro hd
    obtain ⟨ha, hb⟩ := hInt _ _ _ hd
    rw [hSum _ _ _ h1, c21] at ha
    rw [hSum _ _ _ h2, c12] at hb
    obtain ⟨p, hp, q, hq, hpq⟩ := Set.mem_add.mp ha
    obtain ⟨p', hp', q', hq', hpq'⟩ := Set.mem_add.mp hb
    have hq0 : q = 0 := Set.mem_singleton_iff.mp hq
    have hp0 : p' = 0 := Set.mem_singleton_iff.mp hp'
    have hd1 : d ∈ X.D M1 N1 := by rw [← hpq, hq0, add_zero]; exact hp
    have hd2 : d ∈ X.D M2 N2 := by rw [← hpq', hp0, zero_add]; exact hq'
    exact ⟨hd1, hd2⟩
  · rintro ⟨ha, hb⟩
    by_cases h0 : d = 0
    · subst h0; exact hZ.1 _ _
    · obtain ⟨s1, s2⟩ := hs d ha hb h0
      exact hZ.2 _ _ (hGlue _ _ _ _ _ s1 s2)

theorem quartic_values (s : ℕ) (hW : WaringFourth s) :
    {d : ℤ | ∃ k : Fin s → ℤ, d = ∑ i, k i ^ 4} = {d : ℤ | 0 ≤ d} := by
  ext d
  constructor
  · rintro ⟨k, rfl⟩
    show (0 : ℤ) ≤ _
    exact Finset.sum_nonneg fun i _ => by positivity
  · intro hd
    obtain ⟨k, hk⟩ := hW d.toNat
    refine ⟨fun i => (k i : ℤ), ?_⟩
    have : ((∑ i, k i ^ 4 : ℕ) : ℤ) = ∑ i, ((k i : ℤ)) ^ 4 := by simp
    show d = ∑ i, ((k i : ℤ)) ^ 4
    rw [← this, hk, Int.toNat_of_nonneg hd]

/-- **One-signed theorem, set algebra** (OneSignedComputablyEnumerableDegreeSets, Thm. 3).
`M1, N1` realise the symmetric set `{0} ∪ T ∪ -T` with nonzero degrees realised `π₁`-surjectively;
`M2 = #_s CP⁴`, `N2 = CP⁴` with `D = {Σ k_i⁴}` and every map `π₁`-surjective; cross terms `{0}`. -/
theorem one_signed_degree_set (X : DegreeModel) (hZ : ZeroAndSurj X) (hSum : CMVSumLaw X)
    (hInt : CMVInterLaw X) (hGlue : SWWZGlue X) (s : ℕ) (hW : WaringFourth s)
    (T : Set ℤ) (hTpos : ∀ t ∈ T, 0 < t) (M1 M2 N1 N2 : X.Mfd)
    (h1 : X.P7 N1) (h2 : X.P7 N2) (c12 : X.D M1 N2 = {0}) (c21 : X.D M2 N1 = {0})
    (hS : X.D M1 N1 = {d | d = 0 ∨ d ∈ T ∨ -d ∈ T})
    (hS1 : ∀ d ∈ X.D M1 N1, d ≠ 0 → d ∈ X.Dsurj M1 N1)
    (hQ : X.D M2 N2 = {d : ℤ | ∃ k : Fin s → ℤ, d = ∑ i, k i ^ 4})
    (hS2 : ∀ d ∈ X.D M2 N2, d ∈ X.Dsurj M2 N2) :
    X.D (X.cs M1 M2) (X.cs N1 N2) = {d | d = 0 ∨ d ∈ T} := by
  rw [intersection_principle X hZ hSum hInt hGlue M1 M2 N1 N2 h1 h2 c12 c21
    (fun d ha hb hd0 => ⟨hS1 d ha hd0, hS2 d hb⟩), hS, hQ, quartic_values s hW]
  ext d
  simp only [Set.mem_inter_iff, Set.mem_setOf_eq]
  constructor
  · rintro ⟨h | h | h, hd⟩
    · exact Or.inl h
    · exact Or.inr h
    · have := hTpos _ h; omega
  · rintro (h | h)
    · exact ⟨Or.inl h, by omega⟩
    · exact ⟨Or.inr (Or.inl h), (hTpos d h).le⟩

/-! ## 5. Sign selection (SignSelectingDegreeSets) -/

/-- Cor. 2(a), number theory: for `m ≥ 1`, `r > 0`,
`{ε r x² - m(y₁² + … + y₄²) : ε ∈ {0,1}, x ≡ 1 (mod m)} = (r + mZ) ∪ (-m Z_{≥0})`. -/
theorem sign_selector_minus (m r : ℤ) (hm : 1 ≤ m) (hr : 0 < r) :
    {n : ℤ | ∃ ε : ℤ, (ε = 0 ∨ ε = 1) ∧ ∃ x : ℤ, x ≡ 1 [ZMOD m] ∧ ∃ y : Fin 4 → ℤ,
        n = ε * r * x ^ 2 - m * ∑ i, y i ^ 2}
      = {n | n ≡ r [ZMOD m]} ∪ {n | ∃ j : ℤ, 0 ≤ j ∧ n = -(m * j)} := by
  ext n
  constructor
  · rintro ⟨ε, hε, x, hx, y, rfl⟩
    rcases hε with rfl | rfl
    · refine Or.inr ?_
      exact ⟨∑ i, y i ^ 2, Finset.sum_nonneg fun i _ => sq_nonneg _, by ring⟩
    · refine Or.inl ?_
      obtain ⟨c, hc⟩ := (Int.modEq_iff_dvd.mp hx)
      show _ ≡ r [ZMOD m]
      apply Int.modEq_iff_dvd.mpr
      exact ⟨r * c * (1 + x) + ∑ i, y i ^ 2, by linear_combination (r * (1 + x)) * hc⟩
  · rintro (hn | ⟨j, hj, rfl⟩)
    · obtain ⟨c, hc⟩ := (Int.modEq_iff_dvd.mp hn)
      set N : ℤ := (n.natAbs : ℤ) with hN
      have hN0 : 0 ≤ N := by rw [hN]; positivity
      have hnN : n ≤ N := by rw [hN]; omega
      set x : ℤ := 1 + m * N with hxdef
      have hxN : N + 1 ≤ x := by rw [hxdef]; nlinarith [mul_nonneg (sub_nonneg.mpr hm) hN0]
      have hx1 : 1 ≤ x := by linarith
      have hj0 : r * x ^ 2 - n = m * (c + r * N * (x + 1)) := by
        rw [hxdef]; linear_combination hc
      have hr1 : 1 ≤ r := by omega
      have hx2 : x ≤ x ^ 2 := by nlinarith
      have hrx : x ^ 2 ≤ r * x ^ 2 := by nlinarith [sq_nonneg x]
      have hpos : 0 ≤ r * x ^ 2 - n := by linarith
      have hjnn : 0 ≤ c + r * N * (x + 1) := by
        by_contra hneg
        push_neg at hneg
        nlinarith [mul_pos (by linarith : (0 : ℤ) < m) (by linarith : (0 : ℤ) < -(c + r * N * (x + 1)))]
      obtain ⟨y, hy⟩ := four_squares_int (c + r * N * (x + 1)).toNat
      refine ⟨1, Or.inr rfl, x, ?_, y, ?_⟩
      · apply Int.modEq_iff_dvd.mpr
        exact ⟨-N, by rw [hxdef]; ring⟩
      · rw [hy, Int.toNat_of_nonneg hjnn]
        linear_combination (-1 : ℤ) * hj0
    · obtain ⟨y, hy⟩ := four_squares_int j.toNat
      refine ⟨0, Or.inl rfl, 1, Int.ModEq.refl 1, y, ?_⟩
      rw [hy, Int.toNat_of_nonneg hj]; ring

/-- Thm. 5, set identity: if `A ⊆ E` and `E ∩ (-A) ⊆ A` then `(A ∪ -A) ∩ E = A`. -/
theorem sign_selection_identity (A E : Set ℤ) (hAE : A ⊆ E) (hneg : ∀ a ∈ A, -a ∈ E → -a ∈ A) :
    {v | v ∈ A ∨ -v ∈ A} ∩ E = A := by
  ext v
  constructor
  · rintro ⟨hv | hv, hvE⟩
    · exact hv
    · have := hneg (-v) hv (by rwa [neg_neg]); rwa [neg_neg] at this
  · intro hv; exact ⟨Or.inl hv, hAE hv⟩

/-- Prop. 8: if `A = S ∩ E` with `S` symmetric and `A ∪ -A = Z`, then `E = A`; so intersecting
with a symmetric degree set cannot produce a half-cofinite set such as `Z_{≤1}`. -/
theorem symmetric_intersection_obstruction (A S E : Set ℤ) (hS : ∀ v ∈ S, -v ∈ S)
    (hA : A = S ∩ E) (hcov : ∀ v, v ∈ A ∨ -v ∈ A) : E = A := by
  ext v
  constructor
  · intro hvE
    rcases hcov v with h | h
    · exact h
    · rw [hA] at h ⊢
      exact ⟨by have := hS _ h.1; rwa [neg_neg] at this, hvE⟩
  · intro hv; rw [hA] at hv; exact hv.2

theorem Zle1_cover : ∀ v : ℤ, v ∈ {w : ℤ | w ≤ 1} ∨ -v ∈ {w : ℤ | w ≤ 1} := by
  intro v; simp only [Set.mem_setOf_eq]; omega

end Audit20261210.S3
