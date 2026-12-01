namespace MatroidGauge

/-- The two alternating products on a four-cycle acquire the same
factor under independent row and column scaling. -/
theorem scale_four_cycle (r₁ r₂ c₁ c₂ a b c d : Int) :
    ((r₁ * a * c₁) * (r₂ * d * c₂) - (r₁ * b * c₂) * (r₂ * c * c₁)) =
      (r₁ * r₂ * c₁ * c₂) * (a * d - b * c) := by
  rw [Int.mul_sub]
  congr 1 <;> ac_rfl

end MatroidGauge
