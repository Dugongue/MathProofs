# A finite-cut test for a countable preorder

Suppose $xRy$ iff $\exists u\,\forall v\,p(x,y,u,v)$ on the natural numbers. At budget $n$ and stage $s$ allow the arrow $x\to y$ for $x,y\le n$ if some $u\le n$ passes all tests through $s$. A cut survives if it is closed under these arrows.

Then $iRj$ iff for all sufficiently large budgets, at every stage, every surviving cut containing $i$ contains $j$. Indeed one true witness suffices in the forward direction. In the reverse direction, at each fixed budget all spurious candidates disappear after a common finite stage. The true upper set of $i$ then survives. For budgets covering $i,j$ only membership up to the budget matters. Equivalently, the reachable set of $i$ is the least surviving cut containing $i$ on this finite domain.

This is the discrete criterion used in the [preorder construction](Comparison.md). The proof below covers the criterion alone. It was checked with Lean 4.33.0 with dependencies on propext, Classical.choice and Quot.sound.

```lean
import Lean

def survivesCut (p : Nat → Nat → Nat → Nat → Prop) (n s : Nat) (C : Nat → Prop) : Prop :=
  ∀ x ≤ n, ∀ y ≤ n, C x → (∃ u ≤ n, ∀ v ≤ s, p x y u v) → C y

theorem eventualCutComparison (R : Nat → Nat → Prop)
    (reflR : ∀ i, R i i) (transR : ∀ i j k, R i j → R j k → R i k)
    (p : Nat → Nat → Nat → Nat → Prop)
    (rep : ∀ x y, R x y ↔ ∃ u, ∀ v, p x y u v) (i j : Nat) :
    R i j ↔ ∃ N, ∀ n ≥ N, ∀ s, ∀ C, survivesCut p n s C → C i → C j := by
  classical
  constructor
  · intro h
    obtain ⟨u, hu⟩ := (rep i j).mp h
    refine ⟨i+j+u, ?_⟩
    intro n hn s C hc hi
    exact hc i (by omega) j (by omega) hi ⟨u, by omega, fun v _ => hu v⟩
  · rintro ⟨n, hn⟩
    have compact : ∀ (P : Nat → Nat → Prop), (∀ k, ∃ b, ∀ s ≥ b, P k s) →
        ∀ a, ∃ b, ∀ s ≥ b, ∀ k ≤ a, P k s := by
      intro P h a
      induction a with
      | zero =>
        obtain ⟨b, hb⟩ := h 0
        refine ⟨b, fun s hs k hk => ?_⟩
        have : k = 0 := by omega
        subst k
        exact hb s hs
      | succ a ih =>
        obtain ⟨b, hb⟩ := ih
        obtain ⟨c, hc⟩ := h (a+1)
        refine ⟨b+c, fun s hs k hk => ?_⟩
        by_cases he : k = a+1
        · subst k
          exact hc s (by omega)
        · exact hb s (by omega) k (by omega)
    have bound : ∃ b, ∀ s ≥ b, ∀ x ≤ n, ∀ y ≤ n, ∀ u ≤ n,
        (∀ v ≤ s, p x y u v) → R x y := by
      refine compact _ ?_ n
      intro x
      refine compact _ ?_ n
      intro y
      refine compact _ ?_ n
      intro u
      by_cases h : R x y
      · exact ⟨0, fun _ _ _ => h⟩
      have ex : ∃ v, ¬ p x y u v := by
        apply Classical.byContradiction; intro he
        exact h ((rep x y).mpr ⟨u, fun v => by
          apply Classical.byContradiction; intro hv
          exact he ⟨v, hv⟩⟩)
      obtain ⟨v, hv⟩ := ex
      exact ⟨v, fun s hs hall => (hv (hall v hs)).elim⟩
    obtain ⟨b, hb⟩ := bound
    apply hn n (Nat.le_refl n) b (R i) _ (reflR i)
    rintro x hx y hy hi ⟨u, hu, hp⟩
    exact transR i x y hi (hb b (Nat.le_refl b) x hx y hy u hu hp)
```
