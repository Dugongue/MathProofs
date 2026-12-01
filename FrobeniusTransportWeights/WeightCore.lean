namespace FrobeniusWeights

/-- The orbit count in prime-degree norm descent forces a fixed point. -/
theorem positive_fixed_count {p fixed moving size ambient : Nat}
    (partition : size = fixed + p * moving)
    (lagrange : size ∣ ambient) (avoid : ¬p ∣ ambient) : 0 < fixed := by
  apply Nat.pos_of_ne_zero
  intro empty
  have hsize : p ∣ size := ⟨moving, by simpa [empty] using partition⟩
  exact avoid (Nat.dvd_trans hsize lagrange)

/-- A cycle of length d whose weight has period r contributes on the cone d*r. -/
theorem weighted_cone_iff (d r e : Nat) (hd : 0 < d) :
    (d ∣ e ∧ r ∣ e / d) ↔ d * r ∣ e := by
  constructor
  · rintro ⟨hde, hperiod⟩
    obtain ⟨a, ha⟩ := hperiod
    refine ⟨a, ?_⟩
    calc
      e = d * (e / d) := (Nat.mul_div_cancel' hde).symm
      _ = d * r * a := by rw [ha, Nat.mul_assoc]
  · rintro ⟨a, rfl⟩
    refine ⟨⟨r * a, Nat.mul_assoc _ _ _⟩, ?_⟩
    rw [Nat.mul_assoc, Nat.mul_div_cancel_left _ hd]
    exact ⟨a, rfl⟩

end FrobeniusWeights
