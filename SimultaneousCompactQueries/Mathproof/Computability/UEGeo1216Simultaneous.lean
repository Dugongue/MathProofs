import Mathproof.Computability.UEGeo1216Compact

/-! Approximation of arbitrary families of losses by finite observation trees. -/

namespace EngineCoverage
open Set

/-- Every finite list of objectives can be met at every relaxed level precisely
when each full observation class has a single answer meeting all exact levels.
The tree and its price may depend on both the objectives and the relaxation. -/
theorem compactSimultaneous {Q X A I L : Type} [TopologicalSpace X] [TopologicalSpace A]
    [CompactSpace A] [Nonempty A] [LinearOrder L] [DenselyOrdered L] [NoMaxOrder L]
    {S : Set X} (hs : IsCompact S)
    (read : Q → X → Bool) (bits : ∀ q b, IsOpen {y | read q y = b})
    (cost : Q → Nat) (loss : I → X → A → L)
    (hx : ∀ i a t, IsOpen {x | loss i x a < t})
    (ha : ∀ i x t, IsClosed {a | loss i x a ≤ t}) (r : L) :
    (∀ F : Finset I, ∀ t : L, r < t → ∃ b,
      EngineCoverage.Feasible read cost (fun x a => ∀ i ∈ F, loss i x a < t) (· ∈ S) b) ↔
    (∀ x ∈ S, ∃ a, ∀ y ∈ S, (∀ q, read q x = read q y) → ∀ i, loss i y a ≤ r) := by
  classical
  constructor
  · intro h x _
    let Y := {y ∈ S | ∀ q, read q x = read q y}
    let J := Finset I × Set.Ioi r
    let V : J → Set A := fun p => ⋂ y ∈ Y, ⋂ i ∈ p.1, {a | loss i y a ≤ p.2.val}
    have hv : ∀ p, IsClosed (V p) := fun _ => isClosed_iInter (fun y =>
      isClosed_iInter (fun _ => isClosed_iInter (fun i => isClosed_iInter (fun _ => ha i y _))))
    obtain ⟨u, hu⟩ := exists_gt r
    let _ : Nonempty J := ⟨(∅, ⟨u, hu⟩)⟩
    have hd : Directed (· ⊇ ·) V := by
      intro p q
      let z : J := (p.1 ∪ q.1, ⟨min p.2.val q.2.val, lt_min p.2.property q.2.property⟩)
      refine ⟨z, ?_, ?_⟩
      · intro a haz
        refine mem_iInter₂.mpr (fun y hy => mem_iInter₂.mpr (fun i hi => ?_))
        have hi' : i ∈ z.1 := Finset.mem_union.mpr (Or.inl hi)
        have e : loss i y a ≤ min p.2.val q.2.val :=
          mem_iInter₂.mp (mem_iInter₂.mp haz y hy) i hi'
        exact e.trans (min_le_left _ _)
      · intro a haz
        refine mem_iInter₂.mpr (fun y hy => mem_iInter₂.mpr (fun i hi => ?_))
        have hi' : i ∈ z.1 := Finset.mem_union.mpr (Or.inr hi)
        have e : loss i y a ≤ min p.2.val q.2.val :=
          mem_iInter₂.mp (mem_iInter₂.mp haz y hy) i hi'
        exact e.trans (min_le_right _ _)
    have hn : ∀ p, (V p).Nonempty := by
      intro p
      obtain ⟨b, hb⟩ := h p.1 p.2.val p.2.property
      obtain ⟨tree, _, hw⟩ := (exactBudget _ _ _ _ b).mp hb
      refine ⟨tree.run read x, mem_iInter₂.mpr (fun y hy => mem_iInter₂.mpr (fun i hi => ?_))⟩
      change loss i y (tree.run read x) ≤ p.2.val
      rw [indistinguishable read x y hy.2 tree]
      exact (hw y hy.1 i hi).le
    obtain ⟨a, hall⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      V hd hn (fun p => (hv p).isCompact) hv
    refine ⟨a, ?_⟩
    intro y hy e i
    by_contra no
    have bad := lt_of_not_ge no
    obtain ⟨t, ht, lt⟩ := exists_between bad
    let p : J := ({i}, ⟨t, ht⟩)
    have hi : i ∈ p.1 := Finset.mem_singleton_self _
    have hle : loss i y a ≤ t :=
      mem_iInter₂.mp (mem_iInter₂.mp (mem_iInter.mp hall p) y ⟨hy, e⟩) i hi
    exact lt.not_ge hle
  · intro h F t ht
    let good := fun x a => ∀ i ∈ F, loss i x a < t
    have ho : ∀ a, IsOpen {x | good x a} := by
      intro a
      have eq : {x | good x a} = ⋂ i ∈ F, {x | loss i x a < t} := by
        ext x
        simp [good]
      rw [eq]
      exact isOpen_biInter_finset fun i _ => hx i a t
    apply (compactCoverage hs read bits cost good ho).mpr
    intro x hxs
    obtain ⟨a, ok⟩ := h x hxs
    exact ⟨a, fun y hy e i _ => (ok y hy e i).trans_lt ht⟩

end EngineCoverage
