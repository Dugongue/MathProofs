import Mathlib.Data.List.Basic
import Mathlib.Algebra.Order.Monoid.Unbundled.Pow

/-! The padded-anchor equivalence relation uses the published unary headers on literal bitstrings. -/

namespace FortnowGrochow.Anchor

abbrev Bits := List Bool
abbrev Oracle := Bits → Bool
abbrev Verifier := Oracle → Bits → Bits → Bool

def unary (n : ℕ) : Bits := List.replicate n true ++ [false]

def header (x : Bits) (d : ℕ) : Bits := unary x.length ++ x ++ unary d

def anchor (x : Bits) (d : ℕ) : Bits :=
  false :: (header x d ++ List.replicate ((x.length + 2)^d) false)

def witness (x : Bits) (d : ℕ) (w : Bits) : Bits := true :: (header x d ++ w)

def accept (V : Verifier) (A : Oracle) (e : ℕ) (x w : Bits) : Bool :=
  decide (w.length ≤ (x.length + 2)^e) && V A x w

def splitUnary : Bits → Option (ℕ × Bits)
  | [] => none
  | false :: bs => some (0, bs)
  | true :: bs => (splitUnary bs).map fun (n, rest) => (n+1, rest)

@[simp] theorem splitUnary_prefix (n : ℕ) (bs : Bits) :
    splitUnary (unary n ++ bs) = some (n, bs) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simpa [unary, List.replicate_succ, splitUnary] using ih

theorem splitUnary_sound {bs rest : Bits} {n : ℕ} (h : splitUnary bs = some (n, rest)) :
    bs = unary n ++ rest := by
  induction bs generalizing n rest with
  | nil => simp [splitUnary] at h
  | cons b bs ih =>
    cases b
    · simp only [splitUnary, Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨rfl,rfl⟩ := h
      rfl
    · cases hs : splitUnary bs with
      | none => simp [splitUnary, hs] at h
      | some p =>
        obtain ⟨m, tail⟩ := p
        simp only [splitUnary, hs, Option.map_some, Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨rfl,rfl⟩ := h
        simp [ih hs, unary, List.replicate_succ, List.append_assoc]

/-- A header can be parsed without looking at the evaluation of the verifier. -/
def parseHeader (bs : Bits) : Option (Bits × ℕ × Bits) := do
  let (n, rest) ← splitUnary bs
  if n ≤ rest.length then
    let (d, tail) ← splitUnary (rest.drop n)
    return (rest.take n, d, tail)
  else none

@[simp] theorem parseHeader_prefix (x : Bits) (d : ℕ) (rest : Bits) :
    parseHeader (header x d ++ rest) = some (x, d, rest) := by
  simp [parseHeader, header, List.append_assoc]

theorem parseHeader_sound {bs x tail : Bits} {d : ℕ}
    (h : parseHeader bs = some (x,d,tail)) : bs = header x d ++ tail := by
  cases hp : splitUnary bs with
  | none => simp [parseHeader,hp] at h
  | some pair =>
    obtain ⟨n,rest⟩ := pair
    by_cases hn : n ≤ rest.length
    · cases hd : splitUnary (rest.drop n) with
      | none => simp [parseHeader,hp,hn,hd] at h
      | some pair =>
        obtain ⟨d',tail'⟩ := pair
        simp [parseHeader,hp,hn,hd] at h
        obtain ⟨rfl,rfl,rfl⟩ := h
        rw [splitUnary_sound hp, header, List.length_take, min_eq_left hn]
        simp only [List.append_assoc]
        rw [← splitUnary_sound hd, List.take_append_drop]
    · simp [parseHeader,hp,hn] at h

theorem header_injective {x y : Bits} {d j : ℕ} (he : header x d = header y j) :
    x = y ∧ d = j := by
  have e := congrArg (fun p => parseHeader (p ++ [])) he
  simpa only [parseHeader_prefix, Option.some.injEq, Prod.mk.injEq, and_true] using e

/-- Saturated multiplication avoids intermediate integers larger than the cap. -/
def powCapped (base cap : ℕ) : ℕ → ℕ
  | 0 => min cap 1
  | d+1 => min cap (powCapped base cap d * base)

theorem powCapped_eq_min (base cap d : ℕ) (hb : 1 ≤ base) :
    powCapped base cap d = min cap (base^d) := by
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [powCapped, ih, Nat.pow_succ]
    by_cases hc : cap ≤ base^d
    · rw [min_eq_left hc, min_eq_left, min_eq_left]
      · exact hc.trans (Nat.le_mul_of_pos_right _ (by omega))
      · exact Nat.le_mul_of_pos_right _ (by omega)
    · rw [min_eq_right (by omega : base^d ≤ cap)]

/-- The full input has accepted format if it is a positive-exponent padded anchor or
an accepting witness with its exact parsed key. -/
def classify (V : Verifier) (A : Oracle) (e : ℕ) : Bits → Option (Bits × ℕ)
  | [] => none
  | tag :: bs => do
    let (x,d,w) ← parseHeader bs
    if 0 < d then
      if tag then
        if accept V A e x w then some (x,d) else none
      else
        if w.all (! ·) && (w.length == powCapped (x.length+2) (w.length+1) d) then
          some (x,d)
        else none
    else none

/-- The first tag separates verified class keys from literal singleton strings. -/
def invariant (V : Verifier) (A : Oracle) (e : ℕ) (z : Bits) : Bits :=
  match classify V A e z with
  | none => true :: z
  | some (x,d) => false :: header x d

def Rel (V : Verifier) (A : Oracle) (e : ℕ) (z z' : Bits) : Prop :=
  invariant V A e z = invariant V A e z'

def Canonical (V : Verifier) (A : Oracle) (e : ℕ) (c : Bits → Bits) : Prop :=
  (∀ z, Rel V A e z (c z)) ∧
    ∀ z z', Rel V A e z z' → c z = c z'

lemma cap_check_iff (x w : Bits) (d : ℕ) :
    (w.length == powCapped (x.length+2) (w.length+1) d) = true ↔
      w.length = (x.length+2)^d := by
  rw [powCapped_eq_min _ _ _ (by omega), beq_iff_eq]
  omega

@[simp] theorem classify_anchor (V : Verifier) (A : Oracle) (e : ℕ) (x : Bits)
    {d : ℕ} (hd : 0 < d) : classify V A e (anchor x d) = some (x,d) := by
  simp [anchor, classify, hd, List.all_eq_true]
  rw [powCapped_eq_min _ _ _ (by omega), min_eq_right (by omega)]

@[simp] theorem classify_witness (V : Verifier) (A : Oracle) (e : ℕ) (x w : Bits)
    {d : ℕ} (hd : 0 < d) (hw : accept V A e x w = true) :
    classify V A e (witness x d w) = some (x,d) := by
  simp [witness,classify,hd,hw]

theorem classify_sound {V : Verifier} {A : Oracle} {e : ℕ} {z x : Bits} {d : ℕ}
    (hc : classify V A e z = some (x,d)) :
    0 < d ∧ (z = anchor x d ∨ ∃ w, z = witness x d w ∧ accept V A e x w = true) := by
  cases z with
  | nil => simp [classify] at hc
  | cons tag bs =>
    cases hp : parseHeader bs with
    | none => simp [classify,hp] at hc
    | some tuple =>
      obtain ⟨y,j,w⟩ := tuple
      by_cases hj : 0 < j
      · have hb := parseHeader_sound hp
        cases tag with
        | false =>
          simp [classify,hp,hj] at hc
          obtain ⟨⟨hnot,hlen⟩,rfl,rfl⟩ := hc
          have hw := (cap_check_iff y w j).mp (beq_iff_eq.mpr hlen)
          have hz : w = List.replicate ((y.length+2)^j) false := by
            rw [← hw]
            apply List.eq_replicate_iff.mpr
            refine ⟨rfl,fun b hm => ?_⟩
            cases b
            · rfl
            · exact (hnot hm).elim
          exact ⟨hj,Or.inl (by rw [hb,hz]; rfl)⟩
        | true =>
          by_cases hw : accept V A e y w
          · simp [classify,hp,hj,hw] at hc
            obtain ⟨rfl,rfl⟩ := hc
            exact ⟨hj,Or.inr ⟨w,by rw [hb]; rfl,hw⟩⟩
          · simp [classify,hp,hj,hw] at hc
      · simp [classify,hp,hj] at hc

/-- Exact preimage of a nonsingleton-format key, also allowing anchors with no witnesses. -/
theorem related_anchor_iff (V : Verifier) (A : Oracle) (e : ℕ) (x z : Bits)
    {d : ℕ} (hd : 0 < d) :
    Rel V A e (anchor x d) z ↔
      z = anchor x d ∨ ∃ w, z = witness x d w ∧ accept V A e x w = true := by
  constructor
  · intro hr
    have hc : classify V A e z = some (x,d) := by
      unfold Rel invariant at hr
      rw [classify_anchor V A e x hd] at hr
      cases he : classify V A e z with
      | none => simp [he] at hr
      | some p =>
        obtain ⟨y,j⟩ := p
        simp [he] at hr
        obtain ⟨rfl,rfl⟩ := header_injective hr
        rfl
    exact (classify_sound hc).2
  · rintro (rfl | ⟨w,rfl,hw⟩)
    · rfl
    · simp [Rel,invariant,hd,hw]

theorem anchor_length (x : Bits) (d : ℕ) :
    (anchor x d).length = 2*x.length + d + 3 + (x.length+2)^d := by
  simp [anchor,header,unary]; omega

theorem witness_length (x : Bits) (d : ℕ) (w : Bits) :
    (witness x d w).length = 2*x.length + d + 3 + w.length := by
  simp [witness,header,unary]; omega

theorem witness_clock_scale (V : Verifier) (A : Oracle) {e d : ℕ} {x w : Bits}
    (he : 0 < e) (hw : accept V A e x w = true) :
    (witness x d w).length + 1 ≤ (d+10)*(x.length+2)^e := by
  have hw' : w.length ≤ (x.length+2)^e := by
    simpa [accept] using (Bool.and_eq_true_iff.mp hw).1
  have hx : x.length+2 ≤ (x.length+2)^e := by
    calc x.length+2 = (x.length+2)^1 := by simp
      _ ≤ _ := Nat.pow_le_pow_right (by omega) (by omega)
  have h1 : 1 ≤ (x.length+2)^e := by omega
  have hmul := Nat.mul_le_mul_left (d+7) h1
  rw [witness_length, show d+10 = (d+7)+3 by omega, Nat.add_mul]
  omega

def decideFromCanonical (c : Bits → Bits) (d : ℕ) (x : Bits) : Bool :=
  (c (anchor x d)).headD false

/-- The canonical output is exactly the anchor on a no instance. On a yes instance it
is a genuine accepting witness string, once the fixed exponent dominates its output bound. -/
theorem canonical_anchor_output (V : Verifier) (A : Oracle) (e d C k : ℕ)
    (c : Bits → Bits) (hc : Canonical V A e c)
    (hclock : ∀ z, (c z).length ≤ C*(z.length+1)^k)
    (he : 0 < e) (hd : 0 < d) (x : Bits)
    (hgap : C*(d+10)^k * (x.length+2)^(e*k) < (x.length+2)^d) :
    (¬ ∃ w, accept V A e x w = true) ∧ c (anchor x d) = anchor x d ∨
      (∃ w, accept V A e x w = true ∧ c (anchor x d) = witness x d w) := by
  have hclass := (related_anchor_iff V A e x _ hd).mp (hc.1 _)
  rcases hclass with hEq | ⟨w,hw,ha⟩
  · refine Or.inl ⟨?_,hEq⟩
    rintro ⟨w,hw⟩
    have hrel : Rel V A e (anchor x d) (witness x d w) :=
      (related_anchor_iff V A e x _ hd).mpr (Or.inr ⟨w,rfl,hw⟩)
    have hcanon := hc.2 _ _ hrel
    have hpow := Nat.pow_le_pow_left (witness_clock_scale V A (d := d) he hw) k
    have hsmall : (c (witness x d w)).length < (x.length+2)^d := by
      refine (hclock _).trans_lt ((Nat.mul_le_mul_left C hpow).trans_lt ?_)
      simpa only [Nat.mul_pow, ← Nat.pow_mul, ← Nat.mul_assoc] using hgap
    rw [← hcanon,hEq,anchor_length] at hsmall
    omega
  · exact Or.inr ⟨w,ha,hw⟩

theorem decideFromCanonical_correct (V : Verifier) (A : Oracle) (e d C k : ℕ)
    (c : Bits → Bits) (hc : Canonical V A e c)
    (hclock : ∀ z, (c z).length ≤ C*(z.length+1)^k)
    (he : 0 < e) (hd : 0 < d) (x : Bits)
    (hgap : C*(d+10)^k * (x.length+2)^(e*k) < (x.length+2)^d) :
    decideFromCanonical c d x = true ↔ ∃ w, accept V A e x w = true := by
  rcases canonical_anchor_output V A e d C k c hc hclock he hd x hgap with
    ⟨hno,hout⟩ | ⟨w,hw,hout⟩
  · rw [decideFromCanonical,hout]
    simp [anchor,hno]
  · rw [decideFromCanonical,hout]
    simp [witness]
    exact ⟨w,hw⟩

/-- Distinct strings share an invariant precisely when both passed classification at one key. -/
theorem rel_iff_same_key_or_equal (V : Verifier) (A : Oracle) (e : ℕ) (z z' : Bits) :
    Rel V A e z z' ↔ z = z' ∨
      ∃ key, classify V A e z = some key ∧ classify V A e z' = some key := by
  constructor
  · intro h
    unfold Rel invariant at h
    cases h1 : classify V A e z with
    | none =>
      cases h2 : classify V A e z' with
      | none => exact Or.inl (by simpa [h1,h2] using h)
      | some p => simp [h1,h2] at h
    | some p =>
      cases h2 : classify V A e z' with
      | none => simp [h1,h2] at h
      | some q =>
        obtain ⟨x,d⟩ := p
        obtain ⟨y,j⟩ := q
        have hh : header x d = header y j := by simpa [h1,h2] using h
        obtain ⟨rfl,rfl⟩ := header_injective hh
        exact Or.inr ⟨(x,d),rfl,rfl⟩
  · rintro (rfl | ⟨⟨x,d⟩,h1,h2⟩)
    · rfl
    · simp [Rel,invariant,h1,h2]

/-- For a fixed positive exponent, constructing the anchor requires a polynomial number of bits. -/
theorem anchor_length_le (x : Bits) {d : ℕ} (hd : 0 < d) :
    (anchor x d).length ≤ (d+6)*(x.length+2)^d := by
  have hx : x.length+2 ≤ (x.length+2)^d := by
    calc x.length+2 = (x.length+2)^1 := by simp
      _ ≤ _ := Nat.pow_le_pow_right (by omega) (by omega)
  have h1 : 1 ≤ (x.length+2)^d := by omega
  have hmul := Nat.mul_le_mul_left (d+3) h1
  rw [anchor_length, show d+6 = (d+3)+3 by omega, Nat.add_mul]
  omega

/-- Recover the payload of the canonical witness, whenever the output has the witness tag. -/
def recoverFromCanonical (c : Bits → Bits) (d : ℕ) (x : Bits) : Option Bits :=
  match c (anchor x d) with
  | true :: bs => (parseHeader bs).map fun (_, _, w) => w
  | _ => none

theorem recoverFromCanonical_correct (V : Verifier) (A : Oracle) (e d C k : ℕ)
    (c : Bits → Bits) (hc : Canonical V A e c)
    (hclock : ∀ z, (c z).length ≤ C*(z.length+1)^k)
    (he : 0 < e) (hd : 0 < d) (x : Bits)
    (hgap : C*(d+10)^k * (x.length+2)^(e*k) < (x.length+2)^d) :
    (∀ w, recoverFromCanonical c d x = some w → accept V A e x w = true) ∧
      ((recoverFromCanonical c d x).isSome = true ↔ ∃ w, accept V A e x w = true) := by
  rcases canonical_anchor_output V A e d C k c hc hclock he hd x hgap with
    ⟨hno,hout⟩ | ⟨w,hw,hout⟩
  · rw [recoverFromCanonical,hout]
    simp [anchor,hno]
  · rw [recoverFromCanonical,hout]
    simp [witness,hw]
    exact ⟨w,hw⟩
end FortnowGrochow.Anchor

#print axioms FortnowGrochow.Anchor.splitUnary_sound
#print axioms FortnowGrochow.Anchor.parseHeader_sound
#print axioms FortnowGrochow.Anchor.powCapped_eq_min
#print axioms FortnowGrochow.Anchor.classify_sound
#print axioms FortnowGrochow.Anchor.related_anchor_iff
#print axioms FortnowGrochow.Anchor.witness_clock_scale
#print axioms FortnowGrochow.Anchor.canonical_anchor_output
#print axioms FortnowGrochow.Anchor.decideFromCanonical_correct
#print axioms FortnowGrochow.Anchor.rel_iff_same_key_or_equal
#print axioms FortnowGrochow.Anchor.anchor_length_le
#print axioms FortnowGrochow.Anchor.recoverFromCanonical_correct
