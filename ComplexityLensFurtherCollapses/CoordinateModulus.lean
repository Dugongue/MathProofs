import Init.Data.Nat.Lemmas

theorem lens_nilpotent_coordinate_modulus (k delta a b : Nat) :
    (k * delta) ^ (a + (b + 1)) =
      delta * ((k * delta) ^ a * k ^ (b + 1)) * delta ^ b := by
  rw [Nat.pow_add (k * delta) a (b + 1),
    Nat.mul_pow k delta (b + 1), Nat.pow_add_one delta b]
  ac_rfl
