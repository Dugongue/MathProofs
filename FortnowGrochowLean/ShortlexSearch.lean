import Mathlib.Data.List.Shortlex
import Mathlib.Order.BooleanAlgebra.Basic

/-! Bounded prefix search for the least representative of a binary equivalence class. -/

namespace FortnowGrochow.Shortlex

abbrev Word := List Bool

/-- The class of `x` contains a word of exact length `n` extending `p`. -/
def prefixSpec (R : Word → Word → Prop) (x : Word) (n : ℕ) (p : Word) : Prop :=
  ∃ w, w.length = n ∧ p <+: w ∧ R x w

structure PrefixOracle (R : Word → Word → Prop) where
  accepts : Word → ℕ → Word → Bool
  correct : ∀ x n p, accepts x n p = true ↔ prefixSpec R x n p

private theorem prefixSpec_append_iff {R : Word → Word → Prop} {x p : Word} {k : ℕ} :
    prefixSpec R x (p.length + k) p ↔ ∃ s : Word, s.length = k ∧ R x (p ++ s) := by
  constructor
  · rintro ⟨w, hw, ⟨s, rfl⟩, hR⟩
    exact ⟨s, by simpa using hw, hR⟩
  · rintro ⟨s, hs, hR⟩
    exact ⟨p ++ s, by simp [hs], List.prefix_append _ _, hR⟩

/-- The least accepted length up to the bound, returning the bound if none is accepted. -/
def firstLength (accepts : ℕ → Bool) : ℕ → ℕ
  | 0 => 0
  | k + 1 =>
    let m := firstLength accepts k
    if accepts m then m else k + 1

theorem firstLength_le (accepts : ℕ → Bool) (bound : ℕ) :
    firstLength accepts bound ≤ bound := by
  induction bound with
  | zero => exact Nat.le_refl 0
  | succ k ih =>
    simp only [firstLength]
    split <;> omega

theorem firstLength_spec (accepts : ℕ → Bool) (bound : ℕ) :
    ∀ m ≤ bound, accepts m = true →
      accepts (firstLength accepts bound) = true ∧ firstLength accepts bound ≤ m := by
  induction bound with
  | zero =>
    intro m hm ha
    have h : m = 0 := by omega
    subst m
    exact ⟨ha, Nat.le_refl 0⟩
  | succ k ih =>
    intro m hm ha
    by_cases hmk : m ≤ k
    · obtain ⟨h, hle⟩ := ih m hmk ha
      simpa [firstLength, h] using And.intro h hle
    · have he : m = k + 1 := by omega
      subst m
      by_cases h : accepts (firstLength accepts k) = true
      · simp [firstLength, h, (firstLength_le accepts k).trans (Nat.le_succ k)]
      · simp [firstLength, h, ha]

/-- Choose the next bit by one existential query. -/
def nextBit (accepts : Word → Bool) (p : Word) : Bool :=
  if accepts (p ++ [false]) then false else true

/-- Return the suffix of the prescribed length, always trying false first. -/
def complete (accepts : Word → Bool) (p : Word) : ℕ → Word
  | 0 => []
  | k + 1 =>
    let b := nextBit accepts p
    b :: complete accepts (p ++ [b]) k

theorem complete_spec {R : Word → Word → Prop} (O : PrefixOracle R) (x : Word) (n k : ℕ)
    (p : Word) (hn : n = p.length + k)
    (h : ∃ s : Word, s.length = k ∧ R x (p ++ s)) :
    let t := complete (O.accepts x n) p k
    t.length = k ∧ R x (p ++ t) ∧
      ∀ s : Word, s.length = k → R x (p ++ s) → t = s ∨ List.Lex (· < ·) t s := by
  induction k generalizing p with
  | zero =>
    obtain ⟨s, hs, hR⟩ := h
    rw [List.length_eq_zero_iff.mp hs] at hR
    exact ⟨rfl, hR, fun _ hw _ => Or.inl (List.length_eq_zero_iff.mp hw).symm⟩
  | succ k ih =>
    let b := nextBit (O.accepts x n) p
    have hlen (c : Bool) : n = (p ++ [c]).length + k := by
      simp only [List.length_append, List.length_singleton]
      omega
    have child (c : Bool) : O.accepts x n (p ++ [c]) = true ↔
        ∃ s : Word, s.length = k ∧ R x (p ++ (c :: s)) := by
      rw [O.correct, hlen c, prefixSpec_append_iff]
      simp [List.append_assoc]
    have rejection (s : Word) (hs : s.length = k) (hR : R x (p ++ false :: s)) :
        b = false := by
      have ha := (child false).2 ⟨s, hs, hR⟩
      simp [b, nextBit, ha]
    have hb : ∃ s : Word, s.length = k ∧ R x ((p ++ [b]) ++ s) := by
      by_cases ha : O.accepts x n (p ++ [false]) = true
      · simpa [b, nextBit, ha, List.append_assoc] using (child false).1 ha
      · obtain ⟨s, hs, hR⟩ := h
        cases s with
        | nil => simp at hs
        | cons c s =>
          have hsk : s.length = k := by simpa using hs
          cases c with
          | false => exact (ha ((child false).2 ⟨s, hsk, hR⟩)).elim
          | true => exact ⟨s, hsk, by simpa [b, nextBit, ha, List.append_assoc] using hR⟩
    obtain ⟨ht, hRt, hmin⟩ := ih (p ++ [b]) (hlen b) hb
    let t := complete (O.accepts x n) (p ++ [b]) k
    change (b :: t).length = k + 1 ∧ R x (p ++ (b :: t)) ∧ _
    refine ⟨by simp [t, ht], by simpa [List.append_assoc, t] using hRt, ?_⟩
    intro s hs hR
    cases s with
    | nil => simp at hs
    | cons c s =>
      have hsk : s.length = k := by simpa using hs
      by_cases he : b = c
      · subst c
        have hRs : R x ((p ++ [b]) ++ s) := by simpa [List.append_assoc] using hR
        rcases hmin s hsk hRs with hEq | hLex
        · exact Or.inl (congrArg (List.cons b) hEq)
        · exact Or.inr (List.Lex.cons hLex)
      · have hc : c = true := by
          cases c with
          | true => rfl
          | false => exact (he (rejection s hsk hR)).elim
        subst c
        have hb0 : b = false := Bool.eq_false_of_not_eq_true he
        exact Or.inr (List.Lex.rel (by
          change b < true
          rw [hb0]
          decide))

/-- With the original length as a feasible bound, the two searches return a shortlex representative. -/
def canonical {R : Word → Word → Prop} (O : PrefixOracle R) (x : Word) : Word :=
  let n := firstLength (fun m => O.accepts x m []) x.length
  complete (O.accepts x n) [] n

theorem canonical_spec {R : Word → Word → Prop} (O : PrefixOracle R) (hR : ∀ x, R x x)
    (x : Word) :
    R x (canonical O x) ∧ (canonical O x).length ≤ x.length ∧
      ∀ w, R x w → canonical O x = w ∨
        List.Shortlex (fun a b : Bool => a < b) (canonical O x) w := by
  let f := fun m => O.accepts x m []
  let n := firstLength f x.length
  have hx : f x.length = true := (O.correct x x.length []).2 ⟨x, rfl, List.nil_prefix, hR x⟩
  have hn : f n = true := (firstLength_spec f x.length x.length (Nat.le_refl _) hx).1
  have hbound : n ≤ x.length := firstLength_le f x.length
  have hf := (O.correct x n []).1 hn
  obtain ⟨ht, htx, hmin⟩ := complete_spec O x n n [] (by simp) (by
    exact prefixSpec_append_iff.mp (by simpa using hf))
  change (complete (O.accepts x n) [] n).length = n at ht
  change R x (complete (O.accepts x n) [] n) at htx
  refine ⟨htx, ht ▸ hbound, ?_⟩
  intro w hw
  have hle : n ≤ w.length := by
    by_cases h : w.length ≤ x.length
    · have ha : f w.length = true :=
        (O.correct x w.length []).2 ⟨w, rfl, List.nil_prefix, hw⟩
      exact (firstLength_spec f x.length w.length h ha).2
    · exact hbound.trans (by omega)
  by_cases he : n = w.length
  · rcases hmin w he.symm hw with hEq | hLex
    · exact Or.inl hEq
    · exact Or.inr (List.Shortlex.of_lex (ht.trans he) hLex)
  · exact Or.inr (List.Shortlex.of_length_lt (ht ▸ (show n < w.length by omega)))

theorem canonical_related {R : Word → Word → Prop} (O : PrefixOracle R) (hR : ∀ x, R x x)
    (x : Word) : R x (canonical O x) := (canonical_spec O hR x).1

theorem canonical_eq_iff {R : Word → Word → Prop} (O : PrefixOracle R) (hR : Equivalence R)
    (x y : Word) : canonical O x = canonical O y ↔ R x y := by
  have hx := canonical_spec O hR.refl x
  have hy := canonical_spec O hR.refl y
  constructor
  · intro he
    exact hR.trans hx.1 (hR.symm (he.symm ▸ hy.1))
  · intro hr
    rcases hx.2.2 _ (hR.trans hr hy.1) with he | hlt
    · exact he
    · rcases hy.2.2 _ (hR.trans (hR.symm hr) hx.1) with he | hgt
      · exact he.symm
      · exact (asymm hlt hgt).elim

end FortnowGrochow.Shortlex
