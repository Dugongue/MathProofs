# Lean companion

The three theorems below establish descent of locally admissible continuous maps through a quotient, the coordinatewise bound criterion for any graph of numerical constraints, and preservation of infinite paths when arbitrary finite countdown alternatives are attached. Each theorem passed a fresh Lean 4.33.0 kernel and transitive-axiom check. The manifold constructions, descriptive complexity and solution-space homeomorphisms have written proofs in the accompanying manuscripts.

```lean
import Mathlib.Topology.Constructions
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Instances.Discrete

namespace ManinLens

universe u v w

/-- A collection of spaces with an arbitrary list of point identifications. -/
def Seam {I : Type u} {X : I → Type v} {J : Type w}
    (left right : J → Sigma X) (a b : Sigma X) : Prop :=
  ∃ j, a = left j ∧ b = right j

/-- Restriction of a map on the glued space to a single piece. -/
def restrictPiece {I : Type u} {X : I → Type v} {J : Type w}
    {left right : J → Sigma X} {Y : Type*}
    (f : Quot (Seam left right) → Y) (i : I) (x : X i) : Y :=
  f (Quot.mk _ ⟨i, x⟩)

theorem coherent_extension_iff {I : Type u} {X : I → Type v} {J : Type w}
    [∀ i, TopologicalSpace (X i)] {Y : Type*} [TopologicalSpace Y]
    (left right : J → Sigma X) (admissible : (i : I) → (X i → Y) → Prop) :
    (∃ f : Quot (Seam left right) → Y, Continuous f ∧
      ∀ i, admissible i (restrictPiece f i)) ↔
    ∃ g : (i : I) → X i → Y, (∀ i, Continuous (g i)) ∧
      (∀ i, admissible i (g i)) ∧
      ∀ j, g (left j).1 (left j).2 = g (right j).1 (right j).2 := by
  constructor
  · rintro ⟨f, hf, ha⟩
    refine ⟨restrictPiece f, fun i => hf.comp (continuous_quot_mk.comp continuous_sigmaMk),
      ha, fun j => ?_⟩
    exact congrArg f (Quot.sound (show Seam left right (left j) (right j) from ⟨j, rfl, rfl⟩))
  · rintro ⟨g, hg, ha, hj⟩
    let h (x : Sigma X) : Y := g x.1 x.2
    have hs : ∀ a b, Seam left right a b → h a = h b := by
      rintro _ _ ⟨j, rfl, rfl⟩
      exact hj j
    exact ⟨Quot.lift h hs, continuous_quot_lift hs (continuous_sigma_iff.mpr hg), ha⟩


/-- A single bound per vertex characterizes solvability of all constraints, even on an
uncountable graph. Each finite test may choose its own assignment within those bounds. -/
theorem bounded_finite_tests_iff {V E : Type*} (src dst : E → V)
    (accepts : E → ℕ → ℕ → Prop) :
    (∃ x : V → ℕ, ∀ e, accepts e (x (src e)) (x (dst e))) ↔
    ∃ b : V → ℕ, ∀ s : Finset E, ∃ x : (v : V) → Fin (b v + 1),
      ∀ e ∈ s, accepts e (x (src e)) (x (dst e)) := by
  constructor
  · rintro ⟨x, hx⟩
    exact ⟨x, fun _ => ⟨fun v => ⟨x v, Nat.lt_succ_self _⟩, fun e _ => hx e⟩⟩
  · rintro ⟨b, hb⟩
    let A := (v : V) → Fin (b v + 1)
    let good (e : E) : Set A := {x | accepts e (x (src e)) (x (dst e))}
    have closed (e : E) : IsClosed (good e) := by
      let pairs : Set (Fin (b (src e) + 1) × Fin (b (dst e) + 1)) :=
        {p | accepts e p.1 p.2}
      let readPair (x : A) := (x (src e), x (dst e))
      have hc : Continuous readPair :=
        (continuous_apply (src e)).prodMk (continuous_apply (dst e))
      change IsClosed (readPair ⁻¹' pairs)
      exact (isClosed_discrete pairs).preimage hc
    have finiteTests (s : Finset E) : (⋂ e ∈ s, good e).Nonempty := by
      obtain ⟨x, hx⟩ := hb s
      exact ⟨x, Set.mem_iInter₂.mpr hx⟩
    obtain ⟨x, hx⟩ := CompactSpace.iInter_nonempty closed finiteTests
    exact ⟨fun v => (x v).val, Set.mem_iInter.mp hx⟩

/-- Infinite paths starting at a prescribed state. -/
def Branch {V : Type*} (r : V → V → Prop) (a : V) : Prop :=
  ∃ p : ℕ → V, p 0 = a ∧ ∀ n, r (p n) (p (n+1))

private theorem branch_step {V : Type*} {r : V → V → Prop} {a : V} :
    Branch r a ↔ ∃ b, r a b ∧ Branch r b := by
  constructor
  · rintro ⟨p, h, hp⟩
    exact ⟨p 1, h ▸ hp 0, fun n => p (n+1), rfl, fun n => hp (n+1)⟩
  · rintro ⟨b, hab, p, h, hp⟩
    refine ⟨Nat.rec a (fun n _ => p n), rfl, ?_⟩
    intro n
    cases n with
    | zero =>
      change r a (p 0)
      simpa only [h] using hab
    | succ n => exact hp n

inductive Port (V : Type*) where
  | start
  | live (v : V)
  | countdown (n : ℕ)

inductive Padded {V : Type*} (r : V → V → Prop) (a : V) : Port V → Port V → Prop where
  | enter : Padded r a .start (.live a)
  | wait (n : ℕ) : Padded r a .start (.countdown n)
  | tick (n : ℕ) : Padded r a (.countdown (n+1)) (.countdown n)
  | step {x y : V} : r x y → Padded r a (.live x) (.live y)

def Prefix {V : Type*} (r : V → V → Prop) : ℕ → V → Prop
  | 0, _ => True
  | n+1, x => ∃ y, r x y ∧ Prefix r n y

private theorem countdown_prefix {V : Type*} (r : V → V → Prop) (a : V) (n : ℕ) :
    Prefix (Padded r a) n (.countdown n) := by
  induction n with
  | zero => trivial
  | succ n ih => exact ⟨_, .tick n, ih⟩

private theorem countdown_stops {V : Type*} (r : V → V → Prop) (a : V) (n : ℕ) :
    ¬ Branch (Padded r a) (.countdown n) := by
  induction n with
  | zero =>
    intro h
    obtain ⟨_, hs, _⟩ := branch_step.mp h
    cases hs
  | succ n ih =>
    intro h
    obtain ⟨_, hs, ht⟩ := branch_step.mp h
    cases hs
    exact ih ht

/-- Every finite test succeeds, with exactly the original infinite-branch predicate. -/
theorem padded_tests {V : Type*} (r : V → V → Prop) (a : V) :
    (∀ n, Prefix (Padded r a) n .start) ∧
    (Branch (Padded r a) .start ↔ Branch r a) := by
  refine ⟨?_, ?_⟩
  · intro n
    cases n with
    | zero => trivial
    | succ n => exact ⟨_, .wait n, countdown_prefix r a n⟩
  constructor
  · intro h
    obtain ⟨_, hs, ht⟩ := branch_step.mp h
    cases hs with
    | wait n => exact False.elim (countdown_stops r a n ht)
    | enter =>
      obtain ⟨p, h0, hp⟩ := ht
      let read : Port V → V
        | .live x => x
        | _ => a
      have live (n : ℕ) : p n = .live (read (p n)) := by
        induction n with
        | zero => rw [h0]
        | succ n ih =>
          have step := hp n
          rw [ih] at step
          generalize hq : p (n+1) = q at step ⊢
          cases step
          rfl
      refine ⟨fun n => read (p n), congrArg read h0, fun n => ?_⟩
      have step := hp n
      rw [live n, live (n+1)] at step
      cases step with
      | step hr => exact hr
  · rintro ⟨p, h0, hp⟩
    apply branch_step.mpr
    exact ⟨_, .enter, fun n => .live (p n), congrArg Port.live h0, fun n => .step (hp n)⟩

end ManinLens
```
