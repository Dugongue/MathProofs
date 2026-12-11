import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Algebra.MvPolynomial.Funext

/-!
# Desargues forcing and the concurrence wall at three

Points and lines of the projective plane over a field `K` are modelled by nonzero vectors of
`K³` (homogeneous coordinates, lines as covectors).  A point `a` lies on a line `ℓ` iff
`a ⬝ᵥ ℓ = 0`; two points (or two lines) are equal iff their cross product vanishes.

Formalised (no `sorry`, no new axioms):
* `desargues_forcing` — Lemma 1.1: the nine declared lines of the gadget force `X, Y, Z`
  collinear, over every field.
* `gadget_generic`, `withGadgets_complete` — Lemma 1.2: generic completion of any number of
  gadgets over every infinite field, in every characteristic.
* `withGadgets_sound`, `chain_collinear` — soundness and Corollary 1.3 (virtual lines).
* `virtualise_sound`, `virtualise_complete`, `degree_three_reduction` — the passage from a
  scheme with long lines to the rank-3 scheme `T(S)`; the degree-four construction enters
  only through the hypothesis `DegreeFourInput`.
* `realisable_dual_iff`, `degree_three_reduction_dual` — self-duality (Theorem B form).
-/

open Matrix

namespace DesarguesWall

/-- Expand cross and dot products of vectors in `K³` into coordinates. -/
macro "vec_simp" : tactic =>
  `(tactic| simp only [cross_apply, vec3_dotProduct, Fin.isValue, Fin.reduceFinMk, Fin.zero_eta, Fin.mk_one, cons_val, cons_val_zero,
    cons_val_one, cons_val_two, head_cons, tail_cons, Pi.sub_apply, Pi.add_apply, Pi.smul_apply,
    Pi.neg_apply, Pi.zero_apply, smul_eq_mul])

section Vectors

variable {K : Type*} [Field K]

/-- Three points are collinear: their determinant vanishes. -/
def Coll (a b c : Fin 3 → K) : Prop := a ⬝ᵥ (b ⨯₃ c) = 0

theorem eq_smul_of_cross_eq_zero {a b : Fin 3 → K} (hb : b ≠ 0) (h : a ⨯₃ b = 0) :
    ∃ c : K, a = c • b := by
  have h' : b ⨯₃ a = 0 := by rw [← cross_anticomm, h, neg_zero]
  have hli : ¬ LinearIndependent K ![b, a] :=
    fun hl => crossProduct_ne_zero_iff_linearIndependent.2 hl h'
  rw [LinearIndependent.pair_iff' hb] at hli
  push Not at hli
  obtain ⟨c, hc⟩ := hli
  exact ⟨c, hc.symm⟩

theorem cross_ne_zero_symm {a b : Fin 3 → K} (h : b ⨯₃ a ≠ 0) : a ⨯₃ b ≠ 0 :=
  fun h' => h (by rw [← cross_anticomm, h', neg_zero])

/-- A covector vanishing on two independent vectors is a multiple of their cross product. -/
theorem eq_smul_cross_of_dot {ℓ a b : Fin 3 → K} (ha : a ⬝ᵥ ℓ = 0) (hb : b ⬝ᵥ ℓ = 0)
    (hab : a ⨯₃ b ≠ 0) : ∃ c : K, ℓ = c • (a ⨯₃ b) := by
  apply eq_smul_of_cross_eq_zero hab
  rw [cross_cross_eq_smul_sub_smul', dotProduct_comm ℓ b, hb, ha, zero_smul, zero_smul,
    sub_zero]

/-- Separation: if `ℓ` passes through `a` but not through `b`, then `a ≠ b`. -/
theorem cross_ne_zero_of_sep {a b ℓ : Fin 3 → K} (ha : a ≠ 0) (h1 : a ⬝ᵥ ℓ = 0)
    (h2 : b ⬝ᵥ ℓ ≠ 0) : a ⨯₃ b ≠ 0 := by
  intro h
  have e := cross_cross_eq_smul_sub_smul' ℓ a b
  rw [h, map_zero, h1, zero_smul, sub_zero, dotProduct_comm] at e
  exact h2 ((smul_eq_zero.1 e.symm).resolve_right ha)

theorem cross_ne_of_smul {a b : Fin 3 → K} {s : K} (h : a ⨯₃ (s • b) ≠ 0) : a ⨯₃ b ≠ 0 :=
  fun h' => h (by rw [map_smul, h', smul_zero])

theorem exists_dot_ne {n : Fin 3 → K} (hn : n ≠ 0) : ∃ m : Fin 3 → K, m ⬝ᵥ n ≠ 0 := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hn
  exact ⟨Pi.single i 1, by rw [single_dotProduct, one_mul]; exact hi⟩

theorem exists_cross_ne {w : Fin 3 → K} (hw : w ≠ 0) : ∃ a : Fin 3 → K, a ⨯₃ w ≠ 0 := by
  by_cases h : w 0 = 0 ∧ w 2 = 0
  · refine ⟨![1, 0, 0], fun hc => ?_⟩
    have h1 : w 1 ≠ 0 := fun h1 => hw (by ext i; fin_cases i <;> simp [h.1, h.2, h1])
    have e := congrFun hc 2
    simp [cross_apply] at e
    exact h1 e
  · refine ⟨![0, 1, 0], fun hc => h ⟨?_, ?_⟩⟩
    · have e := congrFun hc 2
      simpa [cross_apply] using e
    · have e := congrFun hc 0
      simpa [cross_apply] using e

/-- If `c` lies on the line through the independent points `a, b`, it is in their span. -/
theorem mem_span_of_dot {a b c : Fin 3 → K} (ha : a ≠ 0) (hab : a ⨯₃ b ≠ 0)
    (h : (a ⨯₃ b) ⬝ᵥ c = 0) : ∃ α β : K, c = α • b + β • a := by
  have t : (a ⨯₃ c) ⬝ᵥ b = -((a ⨯₃ b) ⬝ᵥ c) := by vec_simp; ring
  have e1 : (a ⨯₃ c) ⨯₃ (a ⨯₃ b) = 0 := by
    rw [cross_cross_eq_smul_sub_smul', dot_self_cross, t, h, neg_zero, zero_smul, zero_smul,
      sub_zero]
  obtain ⟨α, hα⟩ := eq_smul_of_cross_eq_zero hab e1
  have e2 : (c - α • b) ⨯₃ a = 0 := by
    have : (c - α • b) ⨯₃ a = -(a ⨯₃ c - α • (a ⨯₃ b)) := by
      ext i; fin_cases i <;> vec_simp <;> ring
    rw [this, hα, sub_self, neg_zero]
  obtain ⟨β, hβ⟩ := eq_smul_of_cross_eq_zero ha e2
  exact ⟨α, β, by rw [← hβ]; abel⟩

theorem span_of_line {o p p' ℓ : Fin 3 → K} (ho : o ≠ 0) (hop : o ⨯₃ p ≠ 0) (hℓ : ℓ ≠ 0)
    (h1 : o ⬝ᵥ ℓ = 0) (h2 : p ⬝ᵥ ℓ = 0) (h3 : p' ⬝ᵥ ℓ = 0) :
    ∃ α β : K, p' = α • p + β • o := by
  obtain ⟨c, hc⟩ := eq_smul_cross_of_dot h1 h2 hop
  have hc0 : c ≠ 0 := by rintro rfl; exact hℓ (by rw [hc, zero_smul])
  apply mem_span_of_dot ho hop
  rw [hc, dotProduct_smul, smul_eq_mul] at h3
  rw [dotProduct_comm]
  exact (mul_eq_zero.1 h3).resolve_left hc0

/-- If `a, b, c` lie on a common line then they are collinear. -/
theorem coll_of_on_line {ℓ a b c : Fin 3 → K} (hℓ : ℓ ≠ 0) (ha : a ⬝ᵥ ℓ = 0)
    (hb : b ⬝ᵥ ℓ = 0) (hc : c ⬝ᵥ ℓ = 0) : Coll a b c := by
  unfold Coll
  by_cases hbc : b ⨯₃ c = 0
  · rw [hbc, dotProduct_zero]
  obtain ⟨s, hs⟩ := eq_smul_cross_of_dot hb hc hbc
  have hs0 : s ≠ 0 := by rintro rfl; exact hℓ (by rw [hs, zero_smul])
  rw [hs, dotProduct_smul, smul_eq_mul] at ha
  exact (mul_eq_zero.1 ha).resolve_left hs0

/-- If `a ≠ b` lie on `ℓ` and `a, b, c` are collinear, then `c` lies on `ℓ`. -/
theorem on_line_of_coll {ℓ a b c : Fin 3 → K} (ha : a ⬝ᵥ ℓ = 0) (hb : b ⬝ᵥ ℓ = 0)
    (hab : a ⨯₃ b ≠ 0) (hc : Coll a b c) : c ⬝ᵥ ℓ = 0 := by
  obtain ⟨s, hs⟩ := eq_smul_cross_of_dot ha hb hab
  have e : c ⬝ᵥ (a ⨯₃ b) = a ⬝ᵥ (b ⨯₃ c) := by vec_simp; ring
  rw [hs, dotProduct_smul, smul_eq_mul, e, hc, mul_zero]

theorem smul_cross_smul (a b : K) (u v : Fin 3 → K) :
    (a • u) ⨯₃ (b • v) = (a * b) • (u ⨯₃ v) := by
  ext i; fin_cases i <;> vec_simp <;> ring

theorem smul_trip (a b c : K) (u v w : Fin 3 → K) :
    (a • u) ⬝ᵥ ((b • v) ⨯₃ (c • w)) = (a * b * c) * (u ⬝ᵥ (v ⨯₃ w)) := by
  vec_simp; ring

/-- The algebraic heart of Desargues' theorem: the meet of `PQ` and `P'Q'`. -/
theorem desargues_key (p q o : Fin 3 → K) (α β α' β' : K) :
    (p ⨯₃ q) ⨯₃ ((α • p + β • o) ⨯₃ (α' • q + β' • o)) =
      (o ⬝ᵥ (p ⨯₃ q)) • ((α * β') • p - (β * α') • q) := by
  ext i; fin_cases i <;> vec_simp <;> ring

theorem desargues_det (p q r : Fin 3 → K) (α β α' β' α'' β'' : K) :
    ((α * β') • p - (β * α') • q) ⬝ᵥ
      (((α' * β'') • q - (β' * α'') • r) ⨯₃ ((α'' * β) • r - (β'' * α) • p)) = 0 := by
  vec_simp; ring

/-- **Desargues forcing (soundness of the gadget).**  Two triangles `PQR`, `P'Q'R'` in
perspective from `O`, with `X ∈ PQ ∩ P'Q'`, `Y ∈ QR ∩ Q'R'`, `Z ∈ RP ∩ R'P'`: the nine
incidences `OPP', OQQ', ORR', PQX, P'Q'X, QRY, Q'R'Y, RPZ, R'P'Z` force `X, Y, Z` to be
collinear, over every field.  Only the listed distinctness facts are used. -/
theorem desargues_forcing {o p q r p' q' r' x y z ℓ₁ ℓ₂ ℓ₃ ℓ₄ ℓ₅ ℓ₆ ℓ₇ ℓ₈ ℓ₉ : Fin 3 → K}
    (ho : o ≠ 0) (h₁ : ℓ₁ ≠ 0) (h₂ : ℓ₂ ≠ 0) (h₃ : ℓ₃ ≠ 0)
    (i1o : o ⬝ᵥ ℓ₁ = 0) (i1p : p ⬝ᵥ ℓ₁ = 0) (i1p' : p' ⬝ᵥ ℓ₁ = 0)
    (i2o : o ⬝ᵥ ℓ₂ = 0) (i2q : q ⬝ᵥ ℓ₂ = 0) (i2q' : q' ⬝ᵥ ℓ₂ = 0)
    (i3o : o ⬝ᵥ ℓ₃ = 0) (i3r : r ⬝ᵥ ℓ₃ = 0) (i3r' : r' ⬝ᵥ ℓ₃ = 0)
    (i4p : p ⬝ᵥ ℓ₄ = 0) (i4q : q ⬝ᵥ ℓ₄ = 0) (i4x : x ⬝ᵥ ℓ₄ = 0)
    (i5p : p' ⬝ᵥ ℓ₅ = 0) (i5q : q' ⬝ᵥ ℓ₅ = 0) (i5x : x ⬝ᵥ ℓ₅ = 0)
    (i6q : q ⬝ᵥ ℓ₆ = 0) (i6r : r ⬝ᵥ ℓ₆ = 0) (i6y : y ⬝ᵥ ℓ₆ = 0)
    (i7q : q' ⬝ᵥ ℓ₇ = 0) (i7r : r' ⬝ᵥ ℓ₇ = 0) (i7y : y ⬝ᵥ ℓ₇ = 0)
    (i8r : r ⬝ᵥ ℓ₈ = 0) (i8p : p ⬝ᵥ ℓ₈ = 0) (i8z : z ⬝ᵥ ℓ₈ = 0)
    (i9r : r' ⬝ᵥ ℓ₉ = 0) (i9p : p' ⬝ᵥ ℓ₉ = 0) (i9z : z ⬝ᵥ ℓ₉ = 0)
    (dop : o ⨯₃ p ≠ 0) (doq : o ⨯₃ q ≠ 0) (dor : o ⨯₃ r ≠ 0)
    (dpq : p ⨯₃ q ≠ 0) (dqr : q ⨯₃ r ≠ 0) (drp : r ⨯₃ p ≠ 0)
    (dpq' : p' ⨯₃ q' ≠ 0) (dqr' : q' ⨯₃ r' ≠ 0) (drp' : r' ⨯₃ p' ≠ 0)
    (d45 : ℓ₄ ⨯₃ ℓ₅ ≠ 0) (d67 : ℓ₆ ⨯₃ ℓ₇ ≠ 0) (d89 : ℓ₈ ⨯₃ ℓ₉ ≠ 0) :
    Coll x y z := by
  obtain ⟨α, β, hp'⟩ := span_of_line ho dop h₁ i1o i1p i1p'
  obtain ⟨α', β', hq'⟩ := span_of_line ho doq h₂ i2o i2q i2q'
  obtain ⟨α'', β'', hr'⟩ := span_of_line ho dor h₃ i3o i3r i3r'
  obtain ⟨c₄, e₄⟩ := eq_smul_cross_of_dot i4p i4q dpq
  obtain ⟨c₅, e₅⟩ := eq_smul_cross_of_dot i5p i5q dpq'
  obtain ⟨c₆, e₆⟩ := eq_smul_cross_of_dot i6q i6r dqr
  obtain ⟨c₇, e₇⟩ := eq_smul_cross_of_dot i7q i7r dqr'
  obtain ⟨c₈, e₈⟩ := eq_smul_cross_of_dot i8r i8p drp
  obtain ⟨c₉, e₉⟩ := eq_smul_cross_of_dot i9r i9p drp'
  obtain ⟨kx, ex⟩ := eq_smul_cross_of_dot (by rw [dotProduct_comm]; exact i4x)
    (by rw [dotProduct_comm]; exact i5x) d45
  obtain ⟨ky, ey⟩ := eq_smul_cross_of_dot (by rw [dotProduct_comm]; exact i6y)
    (by rw [dotProduct_comm]; exact i7y) d67
  obtain ⟨kz, ez⟩ := eq_smul_cross_of_dot (by rw [dotProduct_comm]; exact i8z)
    (by rw [dotProduct_comm]; exact i9z) d89
  have hx : x = (kx * (c₄ * c₅) * (o ⬝ᵥ (p ⨯₃ q))) • ((α * β') • p - (β * α') • q) := by
    rw [ex, e₄, e₅, smul_cross_smul, hp', hq', desargues_key, smul_smul, smul_smul]
  have hy : y = (ky * (c₆ * c₇) * (o ⬝ᵥ (q ⨯₃ r))) • ((α' * β'') • q - (β' * α'') • r) := by
    rw [ey, e₆, e₇, smul_cross_smul, hq', hr', desargues_key, smul_smul, smul_smul]
  have hz : z = (kz * (c₈ * c₉) * (o ⬝ᵥ (r ⨯₃ p))) • ((α'' * β) • r - (β'' * α) • p) := by
    rw [ez, e₈, e₉, smul_cross_smul, hr', hp', desargues_key, smul_smul, smul_smul]
  unfold Coll
  rw [hx, hy, hz, smul_trip, desargues_det, mul_zero]

end Vectors

/-! ## The gadget: combinatorics -/

/-- Gadget points: `0 = O, 1 = P, 2 = Q, 3 = R, 4 = P', 5 = Q', 6 = R'`.
Gadget lines: `0 = OPP', 1 = OQQ', 2 = ORR', 3 = PQX, 4 = P'Q'X, 5 = QRY, 6 = Q'R'Y,
7 = RPZ, 8 = R'P'Z`. -/
def gIncList : List (Fin 7 × Fin 9) :=
  [(0, 0), (1, 0), (4, 0), (0, 1), (2, 1), (5, 1), (0, 2), (3, 2), (6, 2), (1, 3), (2, 3),
    (4, 4), (5, 4), (2, 5), (3, 5), (5, 6), (6, 6), (3, 7), (1, 7), (6, 8), (4, 8)]

/-- Incidence between gadget points and gadget lines. -/
def gInc (i : Fin 7) (j : Fin 9) : Prop := (i, j) ∈ gIncList

instance : DecidableRel gInc := fun i j => inferInstanceAs (Decidable ((i, j) ∈ gIncList))

/-- The declared old point on a gadget line: `X` (slot 0) on lines 3, 4; `Y` (slot 1) on
lines 5, 6; `Z` (slot 2) on lines 7, 8; none on lines 0, 1, 2. -/
def slot (j : Fin 9) : Option (Fin 3) :=
  if j.val < 3 then none else if j.val < 5 then some 0 else if j.val < 7 then some 1 else some 2

/-- Each gadget point lies on exactly three gadget lines. -/
theorem gadget_point_degree :
    ∀ i : Fin 7, (Finset.univ.filter (fun j => gInc i j)).card = 3 := by decide

/-- Each gadget line carries exactly three points: its gadget points together with, on
lines 3–8, its declared old point. -/
theorem gadget_line_size : ∀ j : Fin 9,
    (Finset.univ.filter (fun i => gInc i j)).card + (if (slot j).isSome then 1 else 0) = 3 := by
  decide

/-- Each old point `X, Y, Z` lies on exactly two gadget lines. -/
theorem gadget_old_degree :
    ∀ k : Fin 3, (Finset.univ.filter (fun j => slot j = some k)).card = 2 := by decide

/-! ## The gadget: an explicit completion -/

section Completion

variable {K : Type*} [Field K]

/-- Gadget points as functions of the parameters `u, v` (with `Y = z - x`). -/
def gPt (x z u v : Fin 3 → K) : Fin 7 → Fin 3 → K :=
  ![v - u, u, u - x, u - z, v, v - x, v - z]

/-- Gadget lines as functions of the parameters. -/
def gLn (x z u v : Fin 3 → K) : Fin 9 → Fin 3 → K :=
  ![u ⨯₃ v, (u - x) ⨯₃ (v - x), (u - z) ⨯₃ (v - z), u ⨯₃ x, v ⨯₃ x, (u - x) ⨯₃ (u - z),
    (v - x) ⨯₃ (v - z), u ⨯₃ z, v ⨯₃ z]

/-- The three old points `X, Y, Z` in normalised coordinates. -/
def oldPt (x z : Fin 3 → K) : Fin 3 → Fin 3 → K := ![x, z - x, z]

set_option maxHeartbeats 2000000 in
theorem gadget_inc (x z u v : Fin 3 → K) (i : Fin 7) (j : Fin 9) (h : gInc i j) :
    gPt x z u v i ⬝ᵥ gLn x z u v j = 0 := by
  fin_cases i <;> fin_cases j <;>
    first
    | exact absurd h (by decide)
    | (simp only [gPt, gLn]; vec_simp <;> ring1)

set_option maxHeartbeats 2000000 in
theorem gadget_inc_old (x z u v : Fin 3 → K) (j : Fin 9) (k : Fin 3) (h : slot j = some k) :
    oldPt x z k ⬝ᵥ gLn x z u v j = 0 := by
  fin_cases j <;> fin_cases k <;>
    first
    | exact absurd h (by decide)
    | (simp only [oldPt, gLn]; vec_simp; ring)

set_option maxHeartbeats 4000000 in
/-- Every gadget non-incidence is witnessed by some choice of parameters, whenever
`x, z` are independent.  The witnesses are taken in the frame `x, z, n`. -/
theorem internal_witness {x z : Fin 3 → K} (hxz : x ⨯₃ z ≠ 0) (i : Fin 7) (j : Fin 9)
    (h : ¬ gInc i j) : ∃ u v : Fin 3 → K, gPt x z u v i ⬝ᵥ gLn x z u v j ≠ 0 := by
  obtain ⟨n, hn⟩ := exists_dot_ne hxz
  have hn' : -(n ⬝ᵥ (x ⨯₃ z)) ≠ 0 := neg_ne_zero.2 hn
  fin_cases i <;> fin_cases j <;>
    first
    | exact absurd (by decide) h
    | (refine ⟨z, n, ne_of_eq_of_ne ?_ hn⟩; simp only [gPt, gLn]; vec_simp <;> ring1)
    | (refine ⟨z, n, ne_of_eq_of_ne ?_ hn'⟩; simp only [gPt, gLn]; vec_simp <;> ring1)
    | (refine ⟨n, x, ne_of_eq_of_ne ?_ hn⟩; simp only [gPt, gLn]; vec_simp <;> ring1)
    | (refine ⟨n, x, ne_of_eq_of_ne ?_ hn'⟩; simp only [gPt, gLn]; vec_simp <;> ring1)
    | (refine ⟨n, 0, ne_of_eq_of_ne ?_ hn⟩; simp only [gPt, gLn]; vec_simp <;> ring1)
    | (refine ⟨n, 0, ne_of_eq_of_ne ?_ hn'⟩; simp only [gPt, gLn]; vec_simp <;> ring1)
    | (refine ⟨0, n, ne_of_eq_of_ne ?_ hn⟩; simp only [gPt, gLn]; vec_simp <;> ring1)
    | (refine ⟨0, n, ne_of_eq_of_ne ?_ hn'⟩; simp only [gPt, gLn]; vec_simp <;> ring1)

theorem gLn_witness {x z : Fin 3 → K} (hxz : x ⨯₃ z ≠ 0) (j : Fin 9) :
    ∃ u v : Fin 3 → K, gLn x z u v j ≠ 0 := by
  obtain ⟨i, hi⟩ : ∃ i, ¬ gInc i j := by revert j; decide
  obtain ⟨u, v, h⟩ := internal_witness hxz i j hi
  exact ⟨u, v, fun h0 => h (by rw [h0, dotProduct_zero])⟩

theorem gPt_surj (x z m : Fin 3 → K) (i : Fin 7) : ∃ u v : Fin 3 → K, gPt x z u v i = m := by
  fin_cases i
  · exact ⟨0, m, by simp [gPt]⟩
  · exact ⟨m, 0, by simp [gPt]⟩
  · exact ⟨m + x, 0, by simp [gPt]⟩
  · exact ⟨m + z, 0, by simp [gPt]⟩
  · exact ⟨0, m, by simp [gPt]⟩
  · exact ⟨0, m + x, by simp [gPt]⟩
  · exact ⟨0, m + z, by simp [gPt]⟩

/-- An old point `w` avoids a gadget line, for suitable parameters, unless it is the
declared old point of that line. -/
theorem old_witness {x z w : Fin 3 → K} (hw : w ≠ 0) (j : Fin 9)
    (hX : slot j = some 0 → w ⨯₃ x ≠ 0) (hY : slot j = some 1 → w ⨯₃ (z - x) ≠ 0)
    (hZ : slot j = some 2 → w ⨯₃ z ≠ 0) : ∃ u v : Fin 3 → K, w ⬝ᵥ gLn x z u v j ≠ 0 := by
  obtain ⟨b, hb⟩ := exists_cross_ne hw
  obtain ⟨a, ha⟩ := exists_dot_ne hb
  fin_cases j
  · exact ⟨a, b, ne_of_eq_of_ne (by simp only [gLn]; vec_simp; ring) ha⟩
  · exact ⟨a + x, b + x, ne_of_eq_of_ne (by simp only [gLn]; vec_simp; ring) ha⟩
  · exact ⟨a + z, b + z, ne_of_eq_of_ne (by simp only [gLn]; vec_simp; ring) ha⟩
  · obtain ⟨c, hc⟩ := exists_dot_ne (cross_ne_zero_symm (hX (by decide)))
    exact ⟨c, 0, ne_of_eq_of_ne (by simp only [gLn]; vec_simp; ring) hc⟩
  · obtain ⟨c, hc⟩ := exists_dot_ne (cross_ne_zero_symm (hX (by decide)))
    exact ⟨0, c, ne_of_eq_of_ne (by simp only [gLn]; vec_simp; ring) hc⟩
  · obtain ⟨c, hc⟩ := exists_dot_ne (cross_ne_zero_symm (hY (by decide)))
    exact ⟨c + x, 0, ne_of_eq_of_ne (by simp only [gLn]; vec_simp; ring) (neg_ne_zero.2 hc)⟩
  · obtain ⟨c, hc⟩ := exists_dot_ne (cross_ne_zero_symm (hY (by decide)))
    exact ⟨0, c + x, ne_of_eq_of_ne (by simp only [gLn]; vec_simp; ring) (neg_ne_zero.2 hc)⟩
  · obtain ⟨c, hc⟩ := exists_dot_ne (cross_ne_zero_symm (hZ (by decide)))
    exact ⟨c, 0, ne_of_eq_of_ne (by simp only [gLn]; vec_simp; ring) hc⟩
  · obtain ⟨c, hc⟩ := exists_dot_ne (cross_ne_zero_symm (hZ (by decide)))
    exact ⟨0, c, ne_of_eq_of_ne (by simp only [gLn]; vec_simp; ring) hc⟩

/-- Normalising three distinct collinear points `a, b, c` to the form `x, z - x, z`. -/
theorem normalise {a b c : Fin 3 → K} (ha : a ≠ 0) (hab : a ⨯₃ b ≠ 0) (hbc : b ⨯₃ c ≠ 0)
    (hac : a ⨯₃ c ≠ 0) (hcoll : Coll a b c) :
    ∃ x z : Fin 3 → K, x ⨯₃ z ≠ 0 ∧ ∀ k, ∃ s : K, ![a, b, c] k = s • oldPt x z k := by
  have h : (a ⨯₃ c) ⬝ᵥ b = 0 := by
    have : (a ⨯₃ c) ⬝ᵥ b = -(a ⬝ᵥ (b ⨯₃ c)) := by vec_simp; ring
    rw [this, hcoll, neg_zero]
  obtain ⟨α, β, hb⟩ := mem_span_of_dot ha hac h
  have hα : α ≠ 0 := by
    rintro rfl
    apply hab
    rw [hb, zero_smul, zero_add, map_smul, cross_self, smul_zero]
  have hβ : β ≠ 0 := by
    rintro rfl
    apply hbc
    rw [hb, zero_smul, add_zero, LinearMap.map_smul₂, cross_self, smul_zero]
  refine ⟨(-β) • a, α • c, ?_, ?_⟩
  · rw [smul_cross_smul]
    exact smul_ne_zero (mul_ne_zero (neg_ne_zero.2 hβ) hα) hac
  · intro k
    fin_cases k
    · refine ⟨(-β)⁻¹, ?_⟩
      simp [oldPt, smul_smul, inv_mul_cancel₀ hβ]
    · refine ⟨1, ?_⟩
      simp [oldPt, hb]
    · refine ⟨α⁻¹, ?_⟩
      simp [oldPt, smul_smul, inv_mul_cancel₀ hα]

end Completion

/-! ## Polynomial functions and a common non-root -/

section Poly

variable {K : Type*} [Field K] {σ : Type*}

/-- `f` is a polynomial function of the parameters. -/
def IsPoly (f : (σ → K) → K) : Prop := ∃ P : MvPolynomial σ K, ∀ w, f w = MvPolynomial.eval w P

namespace IsPoly

theorem const (c : K) : IsPoly (σ := σ) (fun _ => c) := ⟨MvPolynomial.C c, fun w => by simp⟩

theorem var (s : σ) : IsPoly (K := K) (fun w => w s) := ⟨MvPolynomial.X s, fun w => by simp⟩

theorem add {f g : (σ → K) → K} (hf : IsPoly f) (hg : IsPoly g) :
    IsPoly (fun w => f w + g w) := by
  obtain ⟨P, hP⟩ := hf; obtain ⟨Q, hQ⟩ := hg; exact ⟨P + Q, fun w => by simp [hP, hQ]⟩

theorem sub {f g : (σ → K) → K} (hf : IsPoly f) (hg : IsPoly g) :
    IsPoly (fun w => f w - g w) := by
  obtain ⟨P, hP⟩ := hf; obtain ⟨Q, hQ⟩ := hg; exact ⟨P - Q, fun w => by simp [hP, hQ]⟩

theorem mul {f g : (σ → K) → K} (hf : IsPoly f) (hg : IsPoly g) :
    IsPoly (fun w => f w * g w) := by
  obtain ⟨P, hP⟩ := hf; obtain ⟨Q, hQ⟩ := hg; exact ⟨P * Q, fun w => by simp [hP, hQ]⟩

end IsPoly

/-- A vector of polynomial functions. -/
def IsPolyV (F : (σ → K) → Fin 3 → K) : Prop := ∀ k, IsPoly (fun w => F w k)

namespace IsPolyV

theorem mk' {F : (σ → K) → Fin 3 → K} (h0 : IsPoly fun w => F w 0)
    (h1 : IsPoly fun w => F w 1) (h2 : IsPoly fun w => F w 2) : IsPolyV F := by
  intro k; fin_cases k
  exacts [h0, h1, h2]

theorem const (c : Fin 3 → K) : IsPolyV (σ := σ) (fun _ => c) := fun k => IsPoly.const (c k)

theorem sub {F G : (σ → K) → Fin 3 → K} (hF : IsPolyV F) (hG : IsPolyV G) :
    IsPolyV (fun w => F w - G w) := fun k => (hF k).sub (hG k)

theorem cross {F G : (σ → K) → Fin 3 → K} (hF : IsPolyV F) (hG : IsPolyV G) :
    IsPolyV (fun w => F w ⨯₃ G w) :=
  mk' (((hF 1).mul (hG 2)).sub ((hF 2).mul (hG 1)))
    (((hF 2).mul (hG 0)).sub ((hF 0).mul (hG 2)))
    (((hF 0).mul (hG 1)).sub ((hF 1).mul (hG 0)))

end IsPolyV

theorem IsPoly.dot {F G : (σ → K) → Fin 3 → K} (hF : IsPolyV F) (hG : IsPolyV G) :
    IsPoly (fun w => F w ⬝ᵥ G w) := by
  simp only [vec3_dotProduct]
  exact (((hF 0).mul (hG 0)).add ((hF 1).mul (hG 1))).add ((hF 2).mul (hG 2))

/-- Over an infinite field, finitely many polynomial functions, each nonzero somewhere,
are simultaneously nonzero somewhere. -/
theorem exists_common_ne_zero [Infinite K] {ι : Type*} [Finite ι] (f : ι → (σ → K) → K)
    (hpoly : ∀ i, IsPoly (f i)) (hne : ∀ i, ∃ w, f i w ≠ 0) : ∃ w, ∀ i, f i w ≠ 0 := by
  classical
  have := Fintype.ofFinite ι
  choose P hP using hpoly
  have hP0 : ∀ i, P i ≠ 0 := by
    intro i h
    obtain ⟨w, hw⟩ := hne i
    exact hw (by rw [hP, h, map_zero])
  have hprod : ∏ i, P i ≠ 0 := Finset.prod_ne_zero_iff.2 fun i _ => hP0 i
  by_contra hall
  push Not at hall
  apply hprod
  apply MvPolynomial.funext
  intro w
  obtain ⟨i, hi⟩ := hall w
  rw [map_prod, map_zero]
  exact Finset.prod_eq_zero (Finset.mem_univ i) (by rw [← hP]; exact hi)

end Poly

/-! ## Line-schemes and faithful realisations -/

/-- A line-scheme: abstract points, abstract lines and a declared incidence relation. -/
structure Scheme where
  /-- points -/
  P : Type
  /-- lines -/
  L : Type
  /-- declared incidence -/
  inc : P → L → Prop

section Schemes

variable {K : Type*} [Field K]

/-- A faithful realisation in the projective plane over `K`: a point lies on a declared line
exactly when the incidence is declared, points are pairwise distinct, lines are pairwise
distinct. -/
structure Faithful (S : Scheme) (pt : S.P → Fin 3 → K) (ln : S.L → Fin 3 → K) : Prop where
  pt_ne : ∀ p, pt p ≠ 0
  ln_ne : ∀ l, ln l ≠ 0
  inc_iff : ∀ p l, pt p ⬝ᵥ ln l = 0 ↔ S.inc p l
  pt_inj : ∀ p q, p ≠ q → pt p ⨯₃ pt q ≠ 0
  ln_inj : ∀ l m, l ≠ m → ln l ⨯₃ ln m ≠ 0

/-- `S` has a faithful realisation over `K`. -/
def Realisable (S : Scheme) (K : Type*) [Field K] : Prop :=
  ∃ (pt : S.P → Fin 3 → K) (ln : S.L → Fin 3 → K), Faithful S pt ln

/-- The dual scheme: points and lines exchanged. -/
def Scheme.dual (S : Scheme) : Scheme := ⟨S.L, S.P, fun l p => S.inc p l⟩

theorem Faithful.dual {S : Scheme} {pt : S.P → Fin 3 → K} {ln : S.L → Fin 3 → K}
    (h : Faithful S pt ln) : Faithful S.dual ln pt :=
  ⟨h.ln_ne, h.pt_ne, fun l p => by rw [dotProduct_comm]; exact h.inc_iff p l, h.ln_inj,
    h.pt_inj⟩

/-- Faithful realisability is self-dual. -/
theorem realisable_dual_iff (S : Scheme) : Realisable S.dual K ↔ Realisable S K :=
  ⟨fun ⟨pt, ln, h⟩ => ⟨ln, pt, h.dual⟩, fun ⟨pt, ln, h⟩ => ⟨ln, pt, h.dual⟩⟩

theorem sep_pt {S : Scheme} {pt : S.P → Fin 3 → K} {ln : S.L → Fin 3 → K}
    (hpt : ∀ p, pt p ≠ 0) (hinc : ∀ p l, pt p ⬝ᵥ ln l = 0 ↔ S.inc p l) {p q : S.P} (l : S.L)
    (hp : S.inc p l) (hq : ¬ S.inc q l) : pt p ⨯₃ pt q ≠ 0 :=
  cross_ne_zero_of_sep (hpt p) ((hinc p l).2 hp) (fun h => hq ((hinc q l).1 h))

theorem sep_ln {S : Scheme} {pt : S.P → Fin 3 → K} {ln : S.L → Fin 3 → K}
    (hln : ∀ l, ln l ≠ 0) (hinc : ∀ p l, pt p ⬝ᵥ ln l = 0 ↔ S.inc p l) {l m : S.L} (p : S.P)
    (hl : S.inc p l) (hm : ¬ S.inc p m) : ln l ⨯₃ ln m ≠ 0 :=
  cross_ne_zero_of_sep (hln l) (by rw [dotProduct_comm]; exact (hinc p l).2 hl)
    (fun h => hm ((hinc p m).1 (by rw [dotProduct_comm]; exact h)))

end Schemes

/-- Add one Desargues gadget `D(τ t 0, τ t 1, τ t 2)` for every `t : T`: seven new points and
nine new declared lines per gadget.  The line through the three old points is not declared. -/
def withGadgets (S : Scheme) (T : Type) (τ : T → Fin 3 → S.P) : Scheme where
  P := S.P ⊕ (T × Fin 7)
  L := S.L ⊕ (T × Fin 9)
  inc
    | .inl p, .inl l => S.inc p l
    | .inr _, .inl _ => False
    | .inl p, .inr tj => ∃ k, slot tj.2 = some k ∧ τ tj.1 k = p
    | .inr ti, .inr tj => ti.1 = tj.1 ∧ gInc ti.2 tj.2

section Gadgets

variable {K : Type*} [Field K]

/-- **Soundness of the gadgets.**  A faithful realisation of the extended scheme restricts to a
faithful realisation of the old scheme in which every gadget's three old points are
collinear.  Valid over every field. -/
theorem withGadgets_sound {S : Scheme} {T : Type} {τ : T → Fin 3 → S.P}
    {pt : (withGadgets S T τ).P → Fin 3 → K} {ln : (withGadgets S T τ).L → Fin 3 → K}
    (h : Faithful (withGadgets S T τ) pt ln) :
    Faithful S (fun p => pt (.inl p)) (fun l => ln (.inl l)) ∧
      ∀ t, Coll (pt (.inl (τ t 0))) (pt (.inl (τ t 1))) (pt (.inl (τ t 2))) := by
  refine ⟨⟨fun p => h.pt_ne _, fun l => h.ln_ne _, fun p l => h.inc_iff (.inl p) (.inl l),
    fun p q hpq => h.pt_inj _ _ (fun e => hpq (Sum.inl_injective e)),
    fun l m hlm => h.ln_inj _ _ (fun e => hlm (Sum.inl_injective e))⟩, fun t => ?_⟩
  have I : ∀ i j, gInc i j → pt (.inr (t, i)) ⬝ᵥ ln (.inr (t, j)) = 0 :=
    fun i j hij => (h.inc_iff (.inr (t, i)) (.inr (t, j))).2 (show t = t ∧ gInc i j from ⟨rfl, hij⟩)
  have J : ∀ j k, slot j = some k → pt (.inl (τ t k)) ⬝ᵥ ln (.inr (t, j)) = 0 :=
    fun j k hjk => (h.inc_iff (.inl (τ t k)) (.inr (t, j))).2
      (show ∃ k', slot j = some k' ∧ τ t k' = τ t k from ⟨k, hjk, rfl⟩)
  have DP : ∀ i i' : Fin 7, i ≠ i' → pt (.inr (t, i)) ⨯₃ pt (.inr (t, i')) ≠ 0 :=
    fun i i' hii => h.pt_inj _ _ (fun e => hii (Prod.ext_iff.1 (Sum.inr_injective e)).2)
  have DL : ∀ j j' : Fin 9, j ≠ j' → ln (.inr (t, j)) ⨯₃ ln (.inr (t, j')) ≠ 0 :=
    fun j j' hjj => h.ln_inj _ _ (fun e => hjj (Prod.ext_iff.1 (Sum.inr_injective e)).2)
  exact desargues_forcing (h.pt_ne _) (h.ln_ne _) (h.ln_ne _) (h.ln_ne _)
    (I 0 0 (by decide)) (I 1 0 (by decide)) (I 4 0 (by decide))
    (I 0 1 (by decide)) (I 2 1 (by decide)) (I 5 1 (by decide))
    (I 0 2 (by decide)) (I 3 2 (by decide)) (I 6 2 (by decide))
    (I 1 3 (by decide)) (I 2 3 (by decide)) (J 3 0 (by decide))
    (I 4 4 (by decide)) (I 5 4 (by decide)) (J 4 0 (by decide))
    (I 2 5 (by decide)) (I 3 5 (by decide)) (J 5 1 (by decide))
    (I 5 6 (by decide)) (I 6 6 (by decide)) (J 6 1 (by decide))
    (I 3 7 (by decide)) (I 1 7 (by decide)) (J 7 2 (by decide))
    (I 6 8 (by decide)) (I 4 8 (by decide)) (J 8 2 (by decide))
    (DP 0 1 (by decide)) (DP 0 2 (by decide)) (DP 0 3 (by decide))
    (DP 1 2 (by decide)) (DP 2 3 (by decide)) (DP 3 1 (by decide))
    (DP 4 5 (by decide)) (DP 5 6 (by decide)) (DP 6 4 (by decide))
    (DL 3 4 (by decide)) (DL 5 6 (by decide)) (DL 7 8 (by decide))

/-! ### Parameters of all gadgets at once -/

variable {T : Type}

/-- First parameter vector of gadget `t`. -/
def uOf (w : T × Bool × Fin 3 → K) (t : T) : Fin 3 → K := fun k => w (t, false, k)

/-- Second parameter vector of gadget `t`. -/
def vOf (w : T × Bool × Fin 3 → K) (t : T) : Fin 3 → K := fun k => w (t, true, k)

/-- Assemble a parameter point from per-gadget vectors. -/
def assign (U V : T → Fin 3 → K) : T × Bool × Fin 3 → K :=
  fun s => if s.2.1 then V s.1 s.2.2 else U s.1 s.2.2

@[simp] theorem uOf_assign (U V : T → Fin 3 → K) (t : T) : uOf (assign U V) t = U t := by
  funext k; simp [uOf, assign]

@[simp] theorem vOf_assign (U V : T → Fin 3 → K) (t : T) : vOf (assign U V) t = V t := by
  funext k; simp [vOf, assign]

theorem uOf_poly (t : T) : IsPolyV (K := K) (fun w : T × Bool × Fin 3 → K => uOf w t) :=
  fun k => IsPoly.var (t, false, k)

theorem vOf_poly (t : T) : IsPolyV (K := K) (fun w : T × Bool × Fin 3 → K => vOf w t) :=
  fun k => IsPoly.var (t, true, k)

theorem gPt_poly (x z : Fin 3 → K) (t : T) (i : Fin 7) :
    IsPolyV (fun w : T × Bool × Fin 3 → K => gPt x z (uOf w t) (vOf w t) i) := by
  have hu := uOf_poly (K := K) t
  have hv := vOf_poly (K := K) t
  have hx := IsPolyV.const (σ := T × Bool × Fin 3) x
  have hz := IsPolyV.const (σ := T × Bool × Fin 3) z
  fin_cases i
  · exact hv.sub hu
  · exact hu
  · exact hu.sub hx
  · exact hu.sub hz
  · exact hv
  · exact hv.sub hx
  · exact hv.sub hz

theorem gLn_poly (x z : Fin 3 → K) (t : T) (j : Fin 9) :
    IsPolyV (fun w : T × Bool × Fin 3 → K => gLn x z (uOf w t) (vOf w t) j) := by
  have hu := uOf_poly (K := K) t
  have hv := vOf_poly (K := K) t
  have hx := IsPolyV.const (σ := T × Bool × Fin 3) x
  have hz := IsPolyV.const (σ := T × Bool × Fin 3) z
  fin_cases j
  · exact hu.cross hv
  · exact (hu.sub hx).cross (hv.sub hx)
  · exact (hu.sub hz).cross (hv.sub hz)
  · exact hu.cross hx
  · exact hv.cross hx
  · exact (hu.sub hx).cross (hu.sub hz)
  · exact (hv.sub hx).cross (hv.sub hz)
  · exact hu.cross hz
  · exact hv.cross hz

open Classical in
/-- The non-incidence conditions of the extended realisation, as functions of the
parameters (the constant `1` where an incidence is declared). -/
noncomputable def cond {S : Scheme} (τ : T → Fin 3 → S.P) (pt : S.P → Fin 3 → K)
    (ln : S.L → Fin 3 → K) (x z : T → Fin 3 → K) :
    (T × Fin 7 × S.L) ⊕ (T × Fin 7 × T × Fin 9) ⊕ (S.P × T × Fin 9) →
      (T × Bool × Fin 3 → K) → K
  | .inl (t, i, l) => fun w => gPt (x t) (z t) (uOf w t) (vOf w t) i ⬝ᵥ ln l
  | .inr (.inl (t, i, t', j)) =>
      if t = t' ∧ gInc i j then fun _ => 1
      else fun w => gPt (x t) (z t) (uOf w t) (vOf w t) i ⬝ᵥ
        gLn (x t') (z t') (uOf w t') (vOf w t') j
  | .inr (.inr (p, t, j)) =>
      if ∃ k, slot j = some k ∧ τ t k = p then fun _ => 1
      else fun w => pt p ⬝ᵥ gLn (x t) (z t) (uOf w t) (vOf w t) j

/-- **Completeness of the gadgets (generic completion, Lemma 1.2 for all gadgets at once).**
Over an infinite field of any characteristic, a faithful realisation of a finite scheme in
which every gadget's three (distinct) old points are collinear extends to a faithful
realisation of the scheme with all gadgets added. -/
theorem withGadgets_complete [Infinite K] {S : Scheme} [Finite S.P] [Finite S.L] [Finite T]
    (τ : T → Fin 3 → S.P) {pt : S.P → Fin 3 → K} {ln : S.L → Fin 3 → K}
    (hF : Faithful S pt ln) (hτ : ∀ t, Function.Injective (τ t))
    (hcoll : ∀ t, Coll (pt (τ t 0)) (pt (τ t 1)) (pt (τ t 2))) :
    ∃ (pt' : (withGadgets S T τ).P → Fin 3 → K) (ln' : (withGadgets S T τ).L → Fin 3 → K),
      Faithful (withGadgets S T τ) pt' ln' ∧ (∀ p, pt' (.inl p) = pt p) ∧
        (∀ l, ln' (.inl l) = ln l) := by
  classical
  have norm : ∀ t, ∃ x z : Fin 3 → K, x ⨯₃ z ≠ 0 ∧
      ∀ k, ∃ s : K, pt (τ t k) = s • oldPt x z k := by
    intro t
    have hd : ∀ k k', k ≠ k' → pt (τ t k) ⨯₃ pt (τ t k') ≠ 0 :=
      fun k k' hk => hF.pt_inj _ _ (fun e => hk (hτ t e))
    obtain ⟨x, z, hxz, hs⟩ := normalise (hF.pt_ne (τ t 0)) (hd 0 1 (by decide))
      (hd 1 2 (by decide)) (hd 0 2 (by decide)) (hcoll t)
    refine ⟨x, z, hxz, fun k => ?_⟩
    obtain ⟨s, e⟩ := hs k
    refine ⟨s, ?_⟩
    rw [← e]
    fin_cases k <;> rfl
  choose x z hxz hold using norm
  have hpoly : ∀ c, IsPoly (cond τ pt ln x z c) := by
    rintro (⟨t, i, l⟩ | ⟨t, i, t', j⟩ | ⟨p, t, j⟩)
    · simp only [cond]
      exact IsPoly.dot (gPt_poly _ _ t i) (IsPolyV.const _)
    · simp only [cond]
      split_ifs
      · exact IsPoly.const 1
      · exact IsPoly.dot (gPt_poly _ _ t i) (gLn_poly _ _ t' j)
    · simp only [cond]
      split_ifs
      · exact IsPoly.const 1
      · exact IsPoly.dot (IsPolyV.const _) (gLn_poly _ _ t j)
  have hne : ∀ c, ∃ w, cond τ pt ln x z c w ≠ 0 := by
    rintro (⟨t, i, l⟩ | ⟨t, i, t', j⟩ | ⟨p, t, j⟩)
    · obtain ⟨m, hm⟩ := exists_dot_ne (hF.ln_ne l)
      obtain ⟨u, v, huv⟩ := gPt_surj (x t) (z t) m i
      refine ⟨assign (fun _ => u) (fun _ => v), ?_⟩
      simp only [cond, uOf_assign, vOf_assign, huv]
      exact hm
    · simp only [cond]
      split_ifs with hd
      · exact ⟨fun _ => 0, one_ne_zero⟩
      · by_cases htt : t = t'
        · subst htt
          have hij : ¬ gInc i j := fun hij => hd ⟨rfl, hij⟩
          obtain ⟨u, v, huv⟩ := internal_witness (hxz t) i j hij
          refine ⟨assign (fun _ => u) (fun _ => v), ?_⟩
          simp only [uOf_assign, vOf_assign]
          exact huv
        · obtain ⟨u', v', h'⟩ := gLn_witness (hxz t') j
          obtain ⟨m, hm⟩ := exists_dot_ne h'
          obtain ⟨u, v, huv⟩ := gPt_surj (x t) (z t) m i
          refine ⟨assign (fun s => if s = t then u else u') (fun s => if s = t then v else v'),
            ?_⟩
          simp only [uOf_assign, vOf_assign, if_neg (Ne.symm htt), ↓reduceIte, huv]
          exact hm
    · simp only [cond]
      split_ifs with hd
      · exact ⟨fun _ => 0, one_ne_zero⟩
      · push Not at hd
        have hsep : ∀ k, slot j = some k → pt p ⨯₃ oldPt (x t) (z t) k ≠ 0 := by
          intro k hk
          obtain ⟨s, hs⟩ := hold t k
          apply cross_ne_of_smul (s := s)
          rw [← hs]
          exact hF.pt_inj _ _ (Ne.symm (hd k hk))
        obtain ⟨u, v, huv⟩ := old_witness (hF.pt_ne p) j (hsep 0) (hsep 1) (hsep 2)
        refine ⟨assign (fun _ => u) (fun _ => v), ?_⟩
        simp only [uOf_assign, vOf_assign]
        exact huv
  obtain ⟨w0, hw0⟩ := exists_common_ne_zero (cond τ pt ln x z) hpoly hne
  let pt' : (withGadgets S T τ).P → Fin 3 → K :=
    Sum.elim pt (fun ti => gPt (x ti.1) (z ti.1) (uOf w0 ti.1) (vOf w0 ti.1) ti.2)
  let ln' : (withGadgets S T τ).L → Fin 3 → K :=
    Sum.elim ln (fun tj => gLn (x tj.1) (z tj.1) (uOf w0 tj.1) (vOf w0 tj.1) tj.2)
  have hinc : ∀ a b, pt' a ⬝ᵥ ln' b = 0 ↔ (withGadgets S T τ).inc a b := by
    rintro (p | ⟨t, i⟩) (l | ⟨t', j⟩)
    · exact hF.inc_iff p l
    · show pt p ⬝ᵥ gLn (x t') (z t') (uOf w0 t') (vOf w0 t') j = 0 ↔
        ∃ k, slot j = some k ∧ τ t' k = p
      by_cases hd : ∃ k, slot j = some k ∧ τ t' k = p
      · refine iff_of_true ?_ hd
        obtain ⟨k, hk, rfl⟩ := hd
        obtain ⟨s, hs⟩ := hold t' k
        rw [hs, smul_dotProduct, gadget_inc_old _ _ _ _ j k hk, smul_zero]
      · refine iff_of_false ?_ hd
        have := hw0 (.inr (.inr (p, t', j)))
        simp only [cond, if_neg hd] at this
        exact this
    · show gPt (x t) (z t) (uOf w0 t) (vOf w0 t) i ⬝ᵥ ln l = 0 ↔ False
      refine iff_of_false ?_ id
      have := hw0 (.inl (t, i, l))
      simp only [cond] at this
      exact this
    · show gPt (x t) (z t) (uOf w0 t) (vOf w0 t) i ⬝ᵥ
          gLn (x t') (z t') (uOf w0 t') (vOf w0 t') j = 0 ↔ t = t' ∧ gInc i j
      by_cases hd : t = t' ∧ gInc i j
      · refine iff_of_true ?_ hd
        obtain ⟨rfl, hij⟩ := hd
        exact gadget_inc _ _ _ _ i j hij
      · refine iff_of_false ?_ hd
        have := hw0 (.inr (.inl (t, i, t', j)))
        simp only [cond, if_neg hd] at this
        exact this
  have hD1 : ∀ i : Fin 7, ∃ j : Fin 9, ¬ gInc i j := by decide
  have hD2 : ∀ j : Fin 9, ∃ i : Fin 7, ¬ gInc i j := by decide
  have hD3 : ∀ i : Fin 7, ∃ j : Fin 9, slot j = none ∧ gInc i j := by decide
  have hD4 : ∀ i i' : Fin 7, i ≠ i' → ∃ j, gInc i j ∧ ¬ gInc i' j := by decide
  have hD5 : ∀ j : Fin 9, ∃ i : Fin 7, gInc i j := by decide
  have hD6 : ∀ j j' : Fin 9, j ≠ j' → ∃ i, gInc i j ∧ ¬ gInc i j' := by decide
  have hpt : ∀ a, pt' a ≠ 0 := by
    rintro (p | ⟨t, i⟩)
    · exact hF.pt_ne p
    · obtain ⟨j, hj⟩ := hD1 i
      intro h0
      have := (hinc (.inr (t, i)) (.inr (t, j))).1 (by rw [h0, zero_dotProduct])
      exact hj (show t = t ∧ gInc i j from this).2
  have hln : ∀ b, ln' b ≠ 0 := by
    rintro (l | ⟨t, j⟩)
    · exact hF.ln_ne l
    · obtain ⟨i, hi⟩ := hD2 j
      intro h0
      have := (hinc (.inr (t, i)) (.inr (t, j))).1 (by rw [h0, dotProduct_zero])
      exact hi (show t = t ∧ gInc i j from this).2
  have key_pt : ∀ (t : T) (i : Fin 7) (b : (withGadgets S T τ).P), b ≠ .inr (t, i) →
      pt' (.inr (t, i)) ⨯₃ pt' b ≠ 0 := by
    intro t i b hb
    rcases b with q | ⟨t', i'⟩
    · obtain ⟨j, hj0, hij⟩ := hD3 i
      refine sep_pt hpt hinc (.inr (t, j)) (show t = t ∧ gInc i j from ⟨rfl, hij⟩) ?_
      rintro ⟨k, hk, -⟩
      rw [hj0] at hk
      cases hk
    · by_cases htt : t' = t
      · subst htt
        have hii : i ≠ i' := fun e => hb (by rw [e])
        obtain ⟨j, hij, hij'⟩ := hD4 i i' hii
        exact sep_pt hpt hinc (.inr (t', j)) (show t' = t' ∧ gInc i j from ⟨rfl, hij⟩)
          (fun h => hij' (show t' = t' ∧ gInc i' j from h).2)
      · obtain ⟨j, -, hij⟩ := hD3 i
        exact sep_pt hpt hinc (.inr (t, j)) (show t = t ∧ gInc i j from ⟨rfl, hij⟩)
          (fun h => htt (show t' = t ∧ gInc i' j from h).1)
  have hptinj : ∀ a b, a ≠ b → pt' a ⨯₃ pt' b ≠ 0 := by
    rintro (p | ⟨t, i⟩) b hab
    · rcases b with q | ⟨t', i'⟩
      · exact hF.pt_inj p q (fun e => hab (by rw [e]))
      · exact cross_ne_zero_symm (key_pt t' i' (.inl p) hab)
    · exact key_pt t i b (Ne.symm hab)
  have key_ln : ∀ (t : T) (j : Fin 9) (b : (withGadgets S T τ).L), b ≠ .inr (t, j) →
      ln' (.inr (t, j)) ⨯₃ ln' b ≠ 0 := by
    intro t j b hb
    rcases b with m | ⟨t', j'⟩
    · obtain ⟨i, hij⟩ := hD5 j
      exact sep_ln hln hinc (.inr (t, i)) (show t = t ∧ gInc i j from ⟨rfl, hij⟩)
        (fun h => (show False from h))
    · by_cases htt : t' = t
      · subst htt
        have hjj : j ≠ j' := fun e => hb (by rw [e])
        obtain ⟨i, hij, hij'⟩ := hD6 j j' hjj
        exact sep_ln hln hinc (.inr (t', i)) (show t' = t' ∧ gInc i j from ⟨rfl, hij⟩)
          (fun h => hij' (show t' = t' ∧ gInc i j' from h).2)
      · obtain ⟨i, hij⟩ := hD5 j
        exact sep_ln hln hinc (.inr (t, i)) (show t = t ∧ gInc i j from ⟨rfl, hij⟩)
          (fun h => htt (show t = t' ∧ gInc i j' from h).1.symm)
  have hlninj : ∀ a b, a ≠ b → ln' a ⨯₃ ln' b ≠ 0 := by
    rintro (l | ⟨t, j⟩) b hab
    · rcases b with m | ⟨t', j'⟩
      · exact hF.ln_inj l m (fun e => hab (by rw [e]))
      · exact cross_ne_zero_symm (key_ln t' j' (.inl l) hab)
    · exact key_ln t j b (Ne.symm hab)
  exact ⟨pt', ln', ⟨hpt, hln, hinc, hptinj, hlninj⟩, fun p => rfl, fun l => rfl⟩

end Gadgets

/-! ### Lemma 1.2 for a single gadget -/

/-- Three points and no lines. -/
abbrev threePoints : Scheme := ⟨Fin 3, Empty, fun _ _ => False⟩

instance : Finite threePoints.P := inferInstanceAs (Finite (Fin 3))
instance : Finite threePoints.L := inferInstanceAs (Finite Empty)

/-- The bare Desargues gadget `D(X, Y, Z)`: 10 points, 9 lines. -/
def gadgetScheme : Scheme := withGadgets threePoints Unit (fun _ => id)

/-- **Lemma 1.2 (generic completion of one gadget), every characteristic.**  Over every
infinite field, any three distinct collinear points `X, Y, Z` extend to a faithful realisation
of the gadget: all 27 declared incidences hold and no other incidence among its 10 points and
9 lines holds; points and lines pairwise distinct. -/
theorem gadget_generic {K : Type*} [Field K] [Infinite K] {a b c : Fin 3 → K} (ha : a ≠ 0)
    (hb : b ≠ 0) (hc : c ≠ 0) (hab : a ⨯₃ b ≠ 0) (hbc : b ⨯₃ c ≠ 0) (hac : a ⨯₃ c ≠ 0)
    (hcoll : Coll a b c) :
    ∃ (pt : gadgetScheme.P → Fin 3 → K) (ln : gadgetScheme.L → Fin 3 → K),
      Faithful gadgetScheme pt ln ∧ pt (.inl (0 : Fin 3)) = a ∧ pt (.inl (1 : Fin 3)) = b ∧
        pt (.inl (2 : Fin 3)) = c := by
  have hF : Faithful threePoints (K := K) ![a, b, c] (fun l => Empty.elim l) := by
    refine ⟨fun p => ?_, fun l => Empty.elim l, fun p l => Empty.elim l, fun p q hpq => ?_,
      fun l => Empty.elim l⟩
    · fin_cases p
      exacts [ha, hb, hc]
    · fin_cases p <;> fin_cases q <;>
        first
        | exact absurd rfl hpq
        | exact hab | exact hbc | exact hac
        | exact cross_ne_zero_symm hab | exact cross_ne_zero_symm hbc
        | exact cross_ne_zero_symm hac
  obtain ⟨pt, ln, h, hpt, -⟩ := withGadgets_complete (T := Unit)
    (τ := fun _ => (id : Fin 3 → threePoints.P)) hF
    (fun _ => Function.injective_id) (fun _ => by exact hcoll)
  exact ⟨pt, ln, h, hpt 0, hpt 1, hpt 2⟩

/-! ## Virtual lines: chaining gadgets -/

section Chain

variable {K : Type*} [Field K]

/-- **Chaining (Corollary 1.3).**  If consecutive triples of pairwise distinct points
`w 0, …, w (n-1)` are collinear, all the points lie on one line. -/
theorem chain_collinear {n : ℕ} (w : Fin n → Fin 3 → K) (hn : 2 ≤ n)
    (hdist : ∀ i j, i ≠ j → w i ⨯₃ w j ≠ 0)
    (hcoll : ∀ k (hk : k + 2 < n),
      Coll (w ⟨k, by omega⟩) (w ⟨k + 1, by omega⟩) (w ⟨k + 2, hk⟩)) :
    ∃ ℓ : Fin 3 → K, ℓ ≠ 0 ∧ ∀ i, w i ⬝ᵥ ℓ = 0 := by
  have hℓ0 : w ⟨0, by omega⟩ ⨯₃ w ⟨1, by omega⟩ ≠ 0 := hdist _ _ (by simp [Fin.ext_iff])
  have step : ∀ m (hm : m + 1 < n), w ⟨m, by omega⟩ ⬝ᵥ (w ⟨0, by omega⟩ ⨯₃ w ⟨1, by omega⟩) = 0
      ∧ w ⟨m + 1, hm⟩ ⬝ᵥ (w ⟨0, by omega⟩ ⨯₃ w ⟨1, by omega⟩) = 0 := by
    intro m
    induction m with
    | zero => intro hm; exact ⟨dot_self_cross _ _, dot_cross_self _ _⟩
    | succ m ih =>
      intro hm
      obtain ⟨h1, h2⟩ := ih (by omega)
      exact ⟨h2, on_line_of_coll h1 h2 (hdist _ _ (by simp [Fin.ext_iff])) (hcoll m hm)⟩
  refine ⟨_, hℓ0, fun i => ?_⟩
  by_cases hi : i.1 + 1 < n
  · exact (step i.1 hi).1
  · have e : i = ⟨(i.1 - 1) + 1, by omega⟩ := Fin.ext (by simp; omega)
    rw [e]
    exact (step (i.1 - 1) (by omega)).2

end Chain

/-! ## The reduction: undeclare long lines, replace them by virtual lines -/

/-- Designated long lines of a scheme, each with an enumeration of its points. -/
structure LongLines (S : Scheme) where
  /-- which lines are long -/
  long : S.L → Prop
  /-- number of points on a long line -/
  len : S.L → ℕ
  /-- enumeration of the points of a long line -/
  pts : (l : S.L) → Fin (len l) → S.P
  inj : ∀ l, long l → Function.Injective (pts l)
  spec : ∀ l, long l → ∀ p, S.inc p l ↔ ∃ k, pts l k = p
  three_le : ∀ l, long l → 3 ≤ len l

/-- The scheme with the long lines removed. -/
def Scheme.short (S : Scheme) (long : S.L → Prop) : Scheme :=
  ⟨S.P, {l // ¬ long l}, fun p l => S.inc p l.1⟩

namespace LongLines

variable {S : Scheme} (D : LongLines S)

/-- Consecutive triples on the long lines. -/
def Trip : Type := Σ l : {l // D.long l}, Fin (D.len l.1 - 2)

/-- The three points of a consecutive triple. -/
def trip : D.Trip → Fin 3 → S.P :=
  fun t m => D.pts t.1.1 ⟨t.2.1 + m.1, by have := t.2.2; have := m.2; omega⟩

end LongLines

/-- `T(S)`: every long line is undeclared and replaced by a chain of Desargues gadgets on
consecutive triples of its points (a virtual line); short lines stay declared. -/
def virtualise (S : Scheme) (D : LongLines S) : Scheme :=
  withGadgets (S.short D.long) D.Trip D.trip

/-- A weak realisation: faithful on the short lines, every long line's points collinear (the
long lines themselves are not required to be distinct from anything, nor to avoid other
points). -/
def WeakRealisable (S : Scheme) (D : LongLines S) (K : Type*) [Field K] : Prop :=
  ∃ (pt : S.P → Fin 3 → K) (ln : {l // ¬ D.long l} → Fin 3 → K),
    Faithful (S.short D.long) pt ln ∧
      ∀ l, D.long l → ∃ ℓ : Fin 3 → K, ℓ ≠ 0 ∧ ∀ p, S.inc p l → pt p ⬝ᵥ ℓ = 0

section Reduction

variable {K : Type*} [Field K]

/-- **Soundness of the reduction**, over every field. -/
theorem virtualise_sound {S : Scheme} (D : LongLines S) :
    Realisable (virtualise S D) K → WeakRealisable S D K := by
  rintro ⟨pt, ln, h⟩
  obtain ⟨hS, hcoll⟩ := withGadgets_sound h
  refine ⟨_, _, hS, fun l hl => ?_⟩
  obtain ⟨ℓ, hℓ, hall⟩ := chain_collinear (fun k => pt (.inl (D.pts l k)))
    (by have := D.three_le l hl; omega)
    (fun i j hij => hS.pt_inj _ _ (fun e => hij (D.inj l hl e)))
    (fun k hk => hcoll ⟨⟨l, hl⟩, ⟨k, show k < D.len l - 2 by omega⟩⟩)
  refine ⟨ℓ, hℓ, fun p hp => ?_⟩
  obtain ⟨k, rfl⟩ := (D.spec l hl p).1 hp
  exact hall k

/-- **Completeness of the reduction**, over every infinite field. -/
theorem virtualise_complete [Infinite K] {S : Scheme} [Finite S.P] [Finite S.L]
    (D : LongLines S) : Realisable S K → Realisable (virtualise S D) K := by
  rintro ⟨pt, ln, h⟩
  have hS : Faithful (S.short D.long) pt (fun l => ln l.1) :=
    ⟨h.pt_ne, fun l => h.ln_ne _, fun p l => h.inc_iff p l.1, h.pt_inj,
      fun l m hlm => h.ln_inj _ _ (fun e => hlm (Subtype.ext e))⟩
  haveI : Finite (S.short D.long).P := ‹Finite S.P›
  haveI : Finite (S.short D.long).L := Subtype.finite
  haveI : Finite D.Trip := by unfold LongLines.Trip; infer_instance
  have hinj : ∀ t, Function.Injective (D.trip t) := by
    rintro ⟨⟨l, hl⟩, k⟩ m m' hmm
    have := D.inj l hl hmm
    simp only [Fin.mk.injEq] at this
    exact Fin.ext (by omega)
  have hcoll : ∀ t, Coll (pt (D.trip t 0)) (pt (D.trip t 1)) (pt (D.trip t 2)) := by
    rintro ⟨⟨l, hl⟩, k⟩
    have on : ∀ m, pt (D.trip ⟨⟨l, hl⟩, k⟩ m) ⬝ᵥ ln l = 0 :=
      fun m => (h.inc_iff _ _).2 ((D.spec l hl _).2 ⟨_, rfl⟩)
    exact coll_of_on_line (h.ln_ne l) (on 0) (on 1) (on 2)
  obtain ⟨pt', ln', h', -, -⟩ := withGadgets_complete (S := S.short D.long) D.trip hS hinj hcoll
  exact ⟨pt', ln', h'⟩

/-- The input that the degree-four construction is assumed to supply, as an explicit
hypothesis: a family of schemes `Sch F` with designated long lines such that
(completeness) a solvable system gives a faithfully realisable scheme, and
(weak soundness) a weak realisation (short lines faithful, long lines' points collinear) gives a
solution. -/
def DegreeFourInput (K : Type*) [Field K] {Sys : Type*} (Solv : Sys → Prop)
    (Sch : Sys → Scheme) (D : ∀ F, LongLines (Sch F)) : Prop :=
  (∀ F, Solv F → Realisable (Sch F) K) ∧ (∀ F, WeakRealisable (Sch F) (D F) K → Solv F)

/-- **The reduction to point-degree-three-type schemes (Theorem A, modulo the input).**  Under
the degree-four input, the virtualised scheme `T(S_F)` is faithfully realisable over the
infinite field `K` iff `F` is solvable. -/
theorem degree_three_reduction [Infinite K] {Sys : Type*} {Solv : Sys → Prop}
    {Sch : Sys → Scheme} {D : ∀ F, LongLines (Sch F)} [∀ F, Finite (Sch F).P]
    [∀ F, Finite (Sch F).L] (H : DegreeFourInput K Solv Sch D) (F : Sys) :
    Realisable (virtualise (Sch F) (D F)) K ↔ Solv F :=
  ⟨fun h => H.2 F (virtualise_sound (D F) h), fun h => virtualise_complete (D F) (H.1 F h)⟩

/-- **Theorem B form.**  The same equivalence for the dual scheme, in which the roles of points
and lines are exchanged. -/
theorem degree_three_reduction_dual [Infinite K] {Sys : Type*} {Solv : Sys → Prop}
    {Sch : Sys → Scheme} {D : ∀ F, LongLines (Sch F)} [∀ F, Finite (Sch F).P]
    [∀ F, Finite (Sch F).L] (H : DegreeFourInput K Solv Sch D) (F : Sys) :
    Realisable (virtualise (Sch F) (D F)).dual K ↔ Solv F :=
  (realisable_dual_iff _).trans (degree_three_reduction H F)

end Reduction

end DesarguesWall
