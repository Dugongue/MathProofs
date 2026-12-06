import Mathlib.Tactic.Ring

namespace SparseRankOneSAT

universe u v w

variable {R : Type u} [CommRing R] {ι : Type v} {κ : Type w}

/-- A signed literal. Its falsity indicator is either 1 − x or x. -/
structure Literal (ι : Type v) where
  index : ι
  positive : Bool

def Literal.flip (l : Literal ι) : Literal ι := ⟨l.index, !l.positive⟩

def Literal.falseAt (l : Literal ι) (x : ι → R) : R :=
  if l.positive then 1 - x l.index else x l.index

structure Clause (ι : Type v) where
  first : Literal ι
  second : Literal ι
  third : Literal ι

structure Assignment (R : Type u) [CommRing R] (F : κ → Clause ι) where
  value : ι → R
  idempotent : ∀ i, value i * value i = value i
  satisfies : ∀ c, ((F c).first.falseAt value * (F c).second.falseAt value) *
    (F c).third.falseAt value = 0

abbrev Array (R : Type u) (ι : Type v) (κ : Type w) :=
  Option (ι ⊕ κ) → Option ι → R

def rightFalse (A : Array R ι κ) (l : Literal ι) (r : Option (ι ⊕ κ)) : R :=
  if l.positive then A r none - A r (some l.index) else A r (some l.index)

def pairFalse (A : Array R ι κ) (a b : Literal ι) : R :=
  if a.positive then rightFalse A b none - rightFalse A b (some (.inl a.index))
  else rightFalse A b (some (.inl a.index))

/-- All the displayed equations are affine-linear in the matrix entries.
After the two anchor coordinates are normalized to 1, each equation is a
single product of two linear forms in the left and right coordinates. -/
structure Compiled (F : κ → Clause ι) (A : Array R ι κ) : Prop where
  anchor : A none none = 1
  leftBit : ∀ i, A (some (.inl i)) none - A (some (.inl i)) (some i) = 0
  rightBit : ∀ i, A none (some i) - A (some (.inl i)) (some i) = 0
  gateZero : ∀ c, rightFalse A (F c).second.flip (some (.inr c)) = 0
  gateEqual : ∀ c, pairFalse A (F c).first (F c).second -
    rightFalse A (F c).second (some (.inr c)) = 0
  clauseZero : ∀ c, rightFalse A (F c).third (some (.inr c)) = 0

/-- Vanishing 2 × 2 minors, valid over arbitrary commutative rings. -/
def MinorZero (A : Array R ι κ) : Prop :=
  ∀ r s i j, A r i * A s j = A r j * A s i

theorem minorZero_iff (A : Array R ι κ) (hA : A none none = 1) :
    MinorZero A ↔ ∀ r i, A r i = A r none * A none i := by
  constructor
  · intro h r i
    simpa [hA] using h r none i none
  · intro h r s i j
    rw [h r i, h s j, h r j, h s i]
    ring

private def row (F : κ → Clause ι) (x : ι → R) : Option (ι ⊕ κ) → R
  | none => 1
  | some (.inl i) => x i
  | some (.inr c) => (F c).first.falseAt x * (F c).second.falseAt x

private def col (x : ι → R) : Option ι → R
  | none => 1
  | some i => x i

private theorem rightFalse_factor (u : Option (ι ⊕ κ) → R) (v : ι → R)
    (l : Literal ι) (r : Option (ι ⊕ κ)) :
    rightFalse (fun r i => u r * col v i) l r = u r * l.falseAt v := by
  cases l with
  | mk i p => cases p <;> simp [rightFalse, Literal.falseAt, col, mul_sub]

private theorem pairFalse_factor (u : Option (ι ⊕ κ) → R) (hu : u none = 1)
    (v : ι → R) (a b : Literal ι) :
    pairFalse (fun r i => u r * col v i) a b =
      a.falseAt (fun i => u (some (.inl i))) * b.falseAt v := by
  cases a with
  | mk i p =>
    cases b with
    | mk j q =>
      cases p <;> cases q <;>
        simp [pairFalse, Literal.falseAt, rightFalse_factor, hu, sub_mul]

private theorem falseAt_flip (x : ι → R) (l : Literal ι) :
    l.flip.falseAt x = 1 - l.falseAt x := by
  cases l with
  | mk i p => cases p <;> simp [Literal.flip, Literal.falseAt]

private theorem falseAt_idempotent (x : ι → R) (hx : ∀ i, x i * x i = x i)
    (l : Literal ι) :
    l.falseAt x * l.falseAt x = l.falseAt x := by
  cases l with
  | mk i p =>
    cases p
    · exact hx i
    · change (1 - x i) * (1 - x i) = 1 - x i
      calc
        _ = (1 - x i) + (x i * x i - x i) := by ring
        _ = _ := by rw [hx i, sub_self, add_zero]

def encode (F : κ → Clause ι) (x : Assignment R F) : Array R ι κ :=
  fun r i => row F x.value r * col x.value i

theorem encode_compiled (F : κ → Clause ι) (x : Assignment R F) :
    Compiled F (encode F x) := by
  constructor
  · simp [encode, row, col]
  · intro i
    simp [encode, row, col, x.idempotent i]
  · intro i
    simp [encode, row, col, x.idempotent i]
  · intro c
    unfold encode
    rw [rightFalse_factor, falseAt_flip]
    change ((F c).first.falseAt x.value * (F c).second.falseAt x.value) *
      (1 - (F c).second.falseAt x.value) = 0
    rw [mul_assoc, mul_sub, mul_one, falseAt_idempotent _ x.idempotent, sub_self, mul_zero]
  · intro c
    unfold encode
    rw [pairFalse_factor (row F x.value) rfl, rightFalse_factor]
    change ((F c).first.falseAt x.value * (F c).second.falseAt x.value) -
      ((F c).first.falseAt x.value * (F c).second.falseAt x.value) *
        (F c).second.falseAt x.value = 0
    rw [mul_assoc, falseAt_idempotent _ x.idempotent, sub_self]
  · intro c
    unfold encode
    rw [rightFalse_factor]
    exact x.satisfies c

theorem encode_minorZero (F : κ → Clause ι) (x : Assignment R F) :
    MinorZero (encode F x) := by
  intro r s i j
  unfold encode
  ring

/-- A normalized sparse rank-one solution determines a unique ring-valued
assignment of idempotents, with a uniquely determined auxiliary per clause. -/
theorem decode (F : κ → Clause ι) (A : Array R ι κ)
    (hA : Compiled F A) (hM : MinorZero A) :
    ∃ x : Assignment R F, encode F x = A := by
  let u (r : Option (ι ⊕ κ)) := A r none
  let v (i : ι) := A none (some i)
  have hu : u none = 1 := hA.anchor
  have hprod : A = fun r i => u r * col v i := by
    funext r i
    cases i with
    | none => simp [u, col]
    | some i => exact (minorZero_iff A hA.anchor).mp hM r (some i)
  have hcopy (i : ι) : u (some (.inl i)) = v i :=
    (sub_eq_zero.mp (hA.leftBit i)).trans (sub_eq_zero.mp (hA.rightBit i)).symm
  have hidem (i : ι) : v i * v i = v i := by
    have h := (sub_eq_zero.mp (hA.rightBit i)).symm
    change A (some (.inl i)) (some i) = v i at h
    calc
      v i * v i = u (some (.inl i)) * col v (some i) := by rw [hcopy]; rfl
      _ = A (some (.inl i)) (some i) := congrFun (congrFun hprod _) _ |>.symm
      _ = v i := h
  have haux (c : κ) :
      u (some (.inr c)) = (F c).first.falseAt v * (F c).second.falseAt v := by
    have h₁ := hA.gateZero c
    have h₂ := hA.gateEqual c
    rw [hprod, rightFalse_factor, falseAt_flip] at h₁
    rw [hprod, pairFalse_factor _ hu, rightFalse_factor, funext hcopy] at h₂
    rw [mul_sub, mul_one] at h₁
    exact (sub_eq_zero.mp h₁).trans (sub_eq_zero.mp h₂).symm
  have hsat (c : κ) :
      ((F c).first.falseAt v * (F c).second.falseAt v) * (F c).third.falseAt v = 0 := by
    have h := hA.clauseZero c
    rw [hprod, rightFalse_factor, haux c] at h
    exact h
  refine ⟨⟨v, hidem, hsat⟩, ?_⟩
  have hrow : row F v = u := by
    funext r
    cases r with
    | none => exact hu.symm
    | some r =>
      cases r with
      | inl i => exact (hcopy i).symm
      | inr c => exact (haux c).symm
  unfold encode
  rw [hprod]
  exact congrArg (fun f => fun r i => f r * col v i) hrow

theorem encode_injective (F : κ → Clause ι) :
    Function.Injective (encode (R := R) F) := by
  intro x y h
  cases x with
  | mk x hx hxs =>
    cases y with
    | mk y hy hys =>
      have hxy : x = y := by
        funext i
        have hi := congrFun (congrFun h none) (some i)
        simpa [encode, row, col] using hi
      subst y
      rfl

theorem compiled_iff_existsUnique (F : κ → Clause ι) (A : Array R ι κ) :
    Compiled F A ∧ MinorZero A ↔ ∃! x : Assignment R F, encode F x = A := by
  constructor
  · rintro ⟨hA, hM⟩
    obtain ⟨x, hx⟩ := decode F A hA hM
    exact ⟨x, hx, fun y hy => encode_injective F (hy.trans hx.symm)⟩
  · rintro ⟨x, rfl, _⟩
    exact ⟨encode_compiled F x, encode_minorZero F x⟩

/-- In a domain the idempotent coordinates are ordinary Boolean values. -/
theorem coordinate_boolean [IsDomain R] (F : κ → Clause ι) (x : Assignment R F) (i : ι) :
    x.value i = 0 ∨ x.value i = 1 := by
  have h : x.value i * (x.value i - 1) = 0 := by
    rw [mul_sub, mul_one, x.idempotent, sub_self]
  exact (mul_eq_zero.mp h).imp id sub_eq_zero.mp

end SparseRankOneSAT

