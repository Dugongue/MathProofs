import TileEnumerationCatalog

namespace CoreTileLean
namespace Enumeration

def prefixEqual (s t : Prefix) : Bool :=
  s.left == t.left && s.right == t.right && s.used == t.used

theorem prefixEqual_sound {s t : Prefix} (h : prefixEqual s t = true) : s = t := by
  cases s
  cases t
  simp only [prefixEqual,Bool.and_eq_true_iff,beq_iff_eq] at h
  obtain ⟨⟨rfl,rfl⟩,rfl⟩ := h
  rfl

def known (states : List Prefix) (s : Prefix) : Bool :=
  states.any (fun t => prefixEqual s t)

theorem known_sound {states : List Prefix} {s : Prefix} (hit : known states s = true) :
    s ∈ states := by
  obtain ⟨v,mem,eq⟩ := List.any_eq_true.mp hit
  simpa [prefixEqual_sound eq] using mem

def top (c : Context) (covered : List Vertex → Bool) (knownAtCut : Prefix → Bool) :
    Nat → Prefix → Bool
  | fuel,s => match terminal s with
    | some none => true
    | some (some p) => covered p
    | none => match fuel with
      | 0 => knownAtCut s
      | fuel + 1 => (moves c s).all
          (fun x => top c covered knownAtCut fuel (push s x (fromLeft s)))

private theorem checkTerminal {c covered fuel s p} (h : terminal s = some p) :
    check c covered fuel s = p.elim true covered := by
  cases fuel <;> cases p <;> simp [check,h]
theorem glue {c covered knownAtCut tail head s}
    (onCut : ∀ u, knownAtCut u = true → check c covered tail u = true)
    (verified : top c covered knownAtCut head s = true) :
    check c covered (tail+head) s = true := by
  induction head generalizing s with
  | zero =>
    cases h : terminal s with
    | none =>
      have e : knownAtCut s = true := by simpa [top,h] using verified
      simpa using onCut s e
    | some p =>
      rw [checkTerminal h]
      cases p <;> simpa [top,h] using verified
  | succ head ih =>
    cases h : terminal s with
    | some p =>
      rw [checkTerminal h]
      cases p <;> simpa [top,h] using verified
    | none =>
      have e : (moves c s).all
          (fun x => top c covered knownAtCut head (push s x (fromLeft s))) = true := by
        simpa [top,h] using verified
      rw [Nat.add_succ]
      simp only [check,h]
      apply List.all_eq_true.mpr
      intro x hx
      exact ih (List.all_eq_true.mp e x hx)

theorem verify_cut {c t states}
    (upper : top c (lookup t) (known states) 6 (firstState c) = true)
    (lower : states.all (check c (lookup t) 46) = true) :
    check c (lookup t) 52 (firstState c) = true :=
  glue (fun s hs => List.all_eq_true.mp lower s (known_sound hs)) upper

end Enumeration
end CoreTileLean
