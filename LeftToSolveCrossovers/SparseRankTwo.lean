import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace SparseRankTwo

variable {K : Type*} [Field K]

def bracket (x y : K × K) : K :=
  x.1 * y.2 - x.2 * y.1

def scale (a : K) (x : K × K) : K × K := (a * x.1, a * x.2)

def rep : Option K → K × K
  | none => (0, 1)
  | some t => (1, t)

noncomputable def color (x : K × K) : Option K := by
  classical
  exact if x.1 = 0 then none else some (x.2 / x.1)

noncomputable def amplitude (x : K × K) : K := by
  classical
  exact if x.1 = 0 then x.2 else x.1

theorem scale_rep_color (x : K × K) : scale (amplitude x) (rep (color x)) = x := by
  classical
  by_cases hx : x.1 = 0
  · apply Prod.ext <;> simp [amplitude, color, hx, rep, scale]
  · apply Prod.ext
    · simp [amplitude, color, hx, rep, scale]
    · simp [amplitude, color, hx, rep, scale, mul_div_cancel₀]

theorem amplitude_ne_zero {x : K × K} (hx : x ≠ 0) : amplitude x ≠ 0 := by
  classical
  by_cases h : x.1 = 0
  · simp only [amplitude, h, if_true]
    intro h'
    apply hx
    exact Prod.ext h h'
  · simp [amplitude, h]

theorem bracket_scale (a b : K) (x y : K × K) :
    bracket (scale a x) (scale b y) = a * b * bracket x y := by
  unfold bracket scale
  ring

theorem bracket_rep_zero (a b : Option K) : bracket (rep a) (rep b) = 0 ↔ a = b := by
  cases a <;> cases b <;> simp [bracket, rep, sub_eq_zero, eq_comm]

theorem bracket_zero_iff {x y : K × K} (hx : x ≠ 0) (hy : y ≠ 0) :
    bracket x y = 0 ↔ color x = color y := by
  conv_lhs =>
    rw [← scale_rep_color x, ← scale_rep_color y, bracket_scale]
  rw [mul_eq_zero, or_iff_right (mul_ne_zero (amplitude_ne_zero hx) (amplitude_ne_zero hy))]
  exact bracket_rep_zero _ _

variable {R C : Type*}

def ActiveRow (oneEdge : R → C → Prop) (i : R) : Prop := ∃ j, oneEdge i j

def ActiveCol (oneEdge : R → C → Prop) (j : C) : Prop := ∃ i, oneEdge i j

/-- Equivalently, the specified entries can be represented by dot products in dimension two. -/
def Factorable (K : Type*) [Field K] (zeroEdge oneEdge : R → C → Prop) : Prop :=
  ∃ (x : R → K × K) (y : C → K × K),
    (∀ i j, zeroEdge i j → bracket (x i) (y j) = 0) ∧
    (∀ i j, oneEdge i j → bracket (x i) (y j) = 1)

/-- Affine coordinates on the projective line, with `none` its point at infinity. -/
def Colorable (K : Type*) (zeroEdge oneEdge : R → C → Prop) : Prop :=
  ∃ (r : R → Option K) (c : C → Option K),
    (∀ i j, zeroEdge i j → ActiveRow oneEdge i → ActiveCol oneEdge j → r i = c j) ∧
    (∀ i j, oneEdge i j → r i ≠ c j)

/-- The quotient by zero-edge connectivity controls feasibility when each column
contains at most one specified unit. Zero edges at inactive vertices can be dropped. -/
theorem factorable_iff_colorable (zeroEdge oneEdge : R → C → Prop)
    (hUnique : ∀ i i' j, oneEdge i j → oneEdge i' j → i = i') :
    Factorable K zeroEdge oneEdge ↔ Colorable K zeroEdge oneEdge := by
  classical
  constructor
  · rintro ⟨x, y, hz, ho⟩
    have nx (i : R) (hi : ActiveRow oneEdge i) : x i ≠ 0 := by
      obtain ⟨j, hj⟩ := hi
      intro h
      simpa [h, bracket] using ho i j hj
    have ny (j : C) (hj : ActiveCol oneEdge j) : y j ≠ 0 := by
      obtain ⟨i, hi⟩ := hj
      intro h
      simpa [h, bracket] using ho i j hi
    refine ⟨fun i => color (x i), fun j => color (y j), ?_, ?_⟩
    · intro i j hij hi hj
      exact (bracket_zero_iff (nx i hi) (ny j hj)).mp (hz i j hij)
    · intro i j hij h
      have := (bracket_zero_iff (nx i ⟨j, hij⟩) (ny j ⟨i, hij⟩)).mpr h
      exact zero_ne_one (this.symm.trans (ho i j hij))
  · rintro ⟨r, c, hz, ho⟩
    let d (j : C) (h : ActiveCol oneEdge j) : K := bracket (rep (r h.choose)) (rep (c j))
    let x (i : R) : K × K := if ActiveRow oneEdge i then rep (r i) else 0
    let y (j : C) : K × K :=
      if h : ActiveCol oneEdge j then scale (d j h)⁻¹ (rep (c j)) else 0
    have hs (a : K) (u v : K × K) : bracket u (scale a v) = a * bracket u v := by
      unfold bracket scale
      ring
    refine ⟨x, y, ?_, ?_⟩
    · intro i j hij
      by_cases hi : ActiveRow oneEdge i
      · by_cases hj : ActiveCol oneEdge j
        · simp [x, y, hi, hj, hs, (bracket_rep_zero _ _).mpr (hz i j hij hi hj)]
        · simp [x, y, hj, bracket]
      · simp [x, hi, bracket]
    · intro i j hij
      have hi : ActiveRow oneEdge i := ⟨j, hij⟩
      have hj : ActiveCol oneEdge j := ⟨i, hij⟩
      have heq : hj.choose = i := hUnique _ _ _ hj.choose_spec hij
      have hn : bracket (rep (r i)) (rep (c j)) ≠ 0 :=
        fun h => ho i j hij ((bracket_rep_zero _ _).mp h)
      simp [x, y, hi, hj, hs, d, heq, hn]

end SparseRankTwo
