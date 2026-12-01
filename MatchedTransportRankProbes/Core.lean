namespace MatchedProbe

structure Iso (X Y : Type) where
  toFun : X → Y
  invFun : Y → X
  left_inv : ∀ x, invFun (toFun x) = x
  right_inv : ∀ y, toFun (invFun y) = y

structure ProbeHom {U X Y V S T : Type} (ref : U → X → Y)
    (obj : V → S → T) (p : U → V) where
  onX : X → S
  onY : Y → T
  intertwines : ∀ u x, obj (p u) (onX x) = onY (ref u x)

theorem probeHom_bijection {U X Y V S T V' S' T' : Type}
    (ref : U → X → Y) (obj : V → S → T) (obj' : V' → S' → T')
    (f : V → V') (g : Iso S S') (h : Iso T T')
    (commutes : ∀ v s, obj' (f v) (g.toFun s) = h.toFun (obj v s))
    (p : U → V) :
    Nonempty (Iso (ProbeHom ref obj p) (ProbeHom ref obj' (fun u => f (p u)))) := by
  let forward (a : ProbeHom ref obj p) : ProbeHom ref obj' (fun u => f (p u)) :=
    ⟨fun x => g.toFun (a.onX x), fun y => h.toFun (a.onY y),
      fun u x => (commutes (p u) (a.onX x)).trans (congrArg h.toFun (a.intertwines u x))⟩
  let backward (b : ProbeHom ref obj' (fun u => f (p u))) : ProbeHom ref obj p :=
    ⟨fun x => g.invFun (b.onX x), fun y => h.invFun (b.onY y), by
      intro u x
      have eq := commutes (p u) (g.invFun (b.onX x))
      rw [g.right_inv, b.intertwines] at eq
      simpa only [h.left_inv] using (congrArg h.invFun eq.symm)⟩
  refine ⟨⟨forward, backward, ?_, ?_⟩⟩
  · intro a
    cases a
    simp [forward, backward, g.left_inv, h.left_inv]
  · intro b
    cases b
    simp [forward, backward, g.right_inv, h.right_inv]

end MatchedProbe
