import Mathproof.Computability.UEAlg1216Translate

/-!
# Adaptive parity measurements with unknown vertex potentials

An observation of an edge is the difference of its endpoint potentials
plus the product of the edge label with one common unknown bit.
-/

namespace UEOffsetWalk
open EngineCoverage

inductive Walk {V Q : Type} (l r : Q → V) (label : Q → Bool) (qs : List Q) :
    V → V → Bool → Prop where
  | refl (v) : Walk l r label qs v v false
  | edge (q) (h : q ∈ qs) : Walk l r label qs (l q) (r q) (label q)
  | rev {i j b} : Walk l r label qs i j b → Walk l r label qs j i b
  | join {i j k a b} : Walk l r label qs i j a → Walk l r label qs j k b →
      Walk l r label qs i k (a ^^ b)

def read {V Q : Type} (l r : Q → V) (label : Q → Bool) (q : Q)
    (x : Bool × (V → Bool)) : Bool :=
  (x.1 && label q) ^^ (x.2 (l q) ^^ x.2 (r q))

theorem potential {V Q : Type} (l r : Q → V) (label : Q → Bool) (qs : List Q)
    (h : ¬ ∃ v, Walk l r label qs v v true) :
    ∃ z : V → Bool, ∀ q ∈ qs, (z (l q) ^^ z (r q)) = label q := by
  let C := fun v w => ∃ b, Walk l r label qs v w b
  have existsRoot (v : V) : ∃ w, C v w := ⟨v, false, .refl v⟩
  let pick := fun P : {P : V → Prop // ∃ w, P w} => Classical.choose P.2
  let root := fun v => pick ⟨C v, existsRoot v⟩
  have path (v : V) : ∃ b, Walk l r label qs v (root v) b :=
    Classical.choose_spec (existsRoot v)
  refine ⟨fun v => Classical.choose (path v), ?_⟩
  intro q hq
  have edge := Walk.edge (l := l) (r := r) (label := label) q hq
  have same : root (l q) = root (r q) := by
    apply congrArg pick
    apply Subtype.ext
    funext w
    apply propext
    constructor
    · rintro ⟨b, hb⟩
      exact ⟨_, edge.rev.join hb⟩
    · rintro ⟨b, hb⟩
      exact ⟨_, edge.join hb⟩
  have s := Classical.choose_spec (path (l q))
  have t := Classical.choose_spec (path (r q))
  rw (occs := .pos [1]) [same] at s
  have loop := (s.join t.rev).join edge.rev
  by_contra hn
  have neq : ∀ a b : Bool, a ≠ b → (a ^^ b) = true := by decide
  rw [neq _ _ hn] at loop
  exact h ⟨_, loop⟩

theorem xorPath {V Q : Type} (l r : Q → V) (label : Q → Bool) (qs : List Q)
    (z : V → Bool) (hz : ∀ q ∈ qs, (z (l q) ^^ z (r q)) = label q)
    {i j b} (walk : Walk l r label qs i j b) : (z i ^^ z j) = b := by
  induction walk with
  | refl => exact Bool.xor_self _
  | edge q hq => exact hz q hq
  | rev _ ih => rw [Bool.xor_comm, ih]
  | join _ _ ih ik =>
    rw [← ih, ← ik]
    exact (show ∀ a b c : Bool, (a ^^ c) = ((a ^^ b) ^^ (b ^^ c)) by decide) _ _ _

theorem exactWalk {V Q : Type} (l r : Q → V) (label : Q → Bool)
    (cost : Q → Nat) (b : Nat) :
    Feasible (_root_.UEOffsetWalk.read l r label) cost (fun x a => x.1 = a) (fun _ => True) b ↔
    ∃ qs : List Q, (qs.map cost).sum ≤ b ∧ ∃ v, _root_.UEOffsetWalk.Walk l r label qs v v true := by
  constructor
  · intro h
    obtain ⟨t, ht, ok⟩ := (exactBudget _ _ _ _ _).mp h
    let x : Bool × (V → Bool) := (false, fun _ => false)
    obtain ⟨qs, hq, same⟩ := UETranslate.branch (read l r label) cost x t
    refine ⟨qs, Nat.le_trans hq ht, ?_⟩
    by_contra hn
    obtain ⟨z, hz⟩ := potential l r label qs hn
    have eq : false = true :=
      (ok x trivial).trans ((same (true, z) (by
        intro q hmem
        simp only [x, read, hz q hmem, Bool.false_and, Bool.true_and, Bool.xor_self])).trans (ok (true, z) trivial).symm)
    exact Bool.false_ne_true eq
  · rintro ⟨qs, hq, v, hv⟩
    have h : Feasible (read l r label) cost (fun x a => x.1 = a) (fun _ => True)
        (qs.map cost).sum := by
      apply scan (read l r label) cost _ _ qs
      intro x _
      refine ⟨x.1, ?_⟩
      intro y _ he
      by_contra hn
      let z := fun i => x.2 i ^^ y.2 i
      have hz : ∀ q ∈ qs, (z (l q) ^^ z (r q)) = label q := by
        intro q hmem
        exact (show ∀ a b c u v w d : Bool, b ≠ a →
          ((a && c) ^^ (u ^^ v)) = ((b && c) ^^ (w ^^ d)) →
          ((u ^^ w) ^^ (v ^^ d)) = c by decide) _ _ _ _ _ _ _ hn (he q hmem)
      have bad := xorPath l r label qs z hz hv
      rw [Bool.xor_self] at bad
      exact Bool.false_ne_true bad
    obtain ⟨t, ht, hw⟩ := (exactBudget _ _ _ _ _).mp h
    exact (exactBudget _ _ _ _ _).mpr ⟨t, Nat.le_trans ht hq, hw⟩

end UEOffsetWalk
