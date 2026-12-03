import Mathlib.Algebra.Group.Basic
import Mathlib.Data.Nat.Init

namespace AdditionChainTransport

variable {M : Type*} [CommGroup M]

/-- Successive multiplicative equations with earlier inputs give a single free torus coordinate. -/
theorem chain_coordinates (m : ℕ) (l r n : ℕ → ℕ) (z d u : ℕ → M)
    (hn₀ : n 0 = 1) (hd₀ : d 0 = 1)
    (hchain : ∀ i, 0 < i → i ≤ m →
      l i < i ∧ r i < i ∧ n i = n (l i) + n (r i))
    (hoffset : ∀ i, 0 < i → i ≤ m → d i * z i = d (l i) * d (r i)) :
    (∀ i, 0 < i → i ≤ m → u i * z i = u (l i) * u (r i)) ↔
      ∀ i, i ≤ m → u i = d i * u 0 ^ n i := by
  have step (i : ℕ) (hi : 0 < i) (him : i ≤ m)
      (hl : u (l i) = d (l i) * u 0 ^ n (l i))
      (hr : u (r i) = d (r i) * u 0 ^ n (r i)) :
      u (l i) * u (r i) = (d i * u 0 ^ n i) * z i := by
    obtain ⟨_, _, hs⟩ := hchain i hi him
    calc
      u (l i) * u (r i) = (d (l i) * d (r i)) * (u 0 ^ n (l i) * u 0 ^ n (r i)) := by
        rw [hl, hr]
        ac_rfl
      _ = (d i * z i) * u 0 ^ n i := by rw [← pow_add, ← hs, hoffset i hi him]
      _ = (d i * u 0 ^ n i) * z i := by ac_rfl
  constructor
  · intro h i
    induction i using Nat.strong_induction_on with
    | h i ih =>
      intro him
      by_cases hi : i = 0
      · subst i
        simp [hn₀, hd₀]
      · have hip := Nat.pos_of_ne_zero hi
        obtain ⟨hl, hr, _⟩ := hchain i hip him
        exact mul_right_cancel ((h i hip him).trans
          (step i hip him (ih (l i) hl (Nat.le_trans (Nat.le_of_lt hl) him))
            (ih (r i) hr (Nat.le_trans (Nat.le_of_lt hr) him))))
  · intro h i hi him
    obtain ⟨hl, hr, _⟩ := hchain i hi him
    rw [step i hi him (h (l i) (Nat.le_trans (Nat.le_of_lt hl) him))
      (h (r i) (Nat.le_trans (Nat.le_of_lt hr) him)), ← h i him]

/-- Closing the chain cuts out exactly the power equation for its free coordinate. -/
theorem guarded_cycle (m a b q : ℕ) (l r n : ℕ → ℕ) (z d u : ℕ → M)
    (hn₀ : n 0 = 1) (hd₀ : d 0 = 1)
    (hchain : ∀ i, 0 < i → i ≤ m →
      l i < i ∧ r i < i ∧ n i = n (l i) + n (r i))
    (hoffset : ∀ i, 0 < i → i ≤ m → d i * z i = d (l i) * d (r i))
    (ha : a ≤ m) (hb : b ≤ m) (hq : n a + n b = q + 1) :
    ((∀ i, 0 < i → i ≤ m → u i * z i = u (l i) * u (r i)) ∧
      u 0 * z 0 = u a * u b) ↔
    ((∀ i, i ≤ m → u i = d i * u 0 ^ n i) ∧
      z 0 = (d a * d b) * u 0 ^ q) := by
  rw [chain_coordinates m l r n z d u hn₀ hd₀ hchain hoffset]
  apply and_congr_right
  intro h
  have product : u a * u b = u 0 * ((d a * d b) * u 0 ^ q) := by
    calc
      u a * u b = (d a * d b) * (u 0 ^ n a * u 0 ^ n b) := by
        rw [h a ha, h b hb]
        ac_rfl
      _ = u 0 * ((d a * d b) * u 0 ^ q) := by
        rw [← pow_add, hq, pow_succ]
        ac_rfl
  rw [product]
  exact ⟨mul_left_cancel, congrArg (u 0 * ·)⟩

end AdditionChainTransport
