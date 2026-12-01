namespace PacketFlags

/-- A representative with the same vector image leaves a residual map fixing that vector. -/
theorem transversal_step {G X : Type} (act : G → X → X) (mul : G → G → G)
    (inv : G → G) (hact : ∀ g h x, act (mul g h) x = act g (act h x))
    (undo : ∀ g x, act (inv g) (act g x) = x)
    (cancel : ∀ r g, mul r (mul (inv r) g) = g)
    (r g : G) (x : X) (same : act r x = act g x) :
    ∃ h, act h x = x ∧ mul r h = g := by
  refine ⟨mul (inv r) g, ?_, cancel r g⟩
  rw [hact, ← same, undo]

end PacketFlags
