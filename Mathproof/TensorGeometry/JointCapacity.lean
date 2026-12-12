import Mathproof.TensorGeometry.PathCapacity

/-!
# When joint extraction improves the growth rate

The line placement value multiplies for products of sums of paths. The
optimal placements for the two factors can differ. We characterize
strict amplification exactly by disjointness of their minimizing sets.
All capacities here are limits of optimal extraction in the expanded
block model, independently identified by the placement formula.
-/

namespace JointCapacity

open Real Filter Topology PathTilt

variable {I J : Type} [Fintype I] [Fintype J]

def wires (a : I → ℕ) (c : J → ℕ) (p : I × J) := a p.1 * c p.2

def Rate (a b : I → ℕ) (r : ℝ) : Prop :=
  Tendsto (fun n : ℕ => (PathTilt.size a b n : ℝ) ^ (1 / (n : ℝ))) atTop (𝓝 r)

def Best (a b : I → ℕ) (t : ℝ) : Prop :=
  t ∈ Set.Icc (0 : ℝ) 1 ∧ ∀ s ∈ Set.Icc (0 : ℝ) 1, price a b t ≤ price a b s

private theorem positive [Nonempty I] (a b : I → ℕ) (t : ℝ) :
    0 < price a b t :=
  Finset.sum_pos (fun _ _ => Real.exp_pos _) Finset.univ_nonempty

theorem product_price (a b : I → ℕ) (c d : J → ℕ) (ha : ∀ i, 0 < a i)
    (hb : ∀ i, 0 < b i) (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j) (t : ℝ) :
    price (wires a c) (wires b d) t = price a b t * price c d t := by
  unfold price
  rw [Fintype.sum_prod_type, Finset.sum_mul]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  unfold weight wires
  simp only [Nat.cast_mul]
  rw [Real.log_mul (Nat.cast_ne_zero.mpr (ha i).ne') (Nat.cast_ne_zero.mpr (hc j).ne'),
    Real.log_mul (Nat.cast_ne_zero.mpr (hb i).ne') (Nat.cast_ne_zero.mpr (hd j).ne'),
    ← Real.exp_add]
  congr 1
  ring

theorem amplification {I J : Type} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
    (a b : I → ℕ) (c d : J → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j) :
    ∃ r s u, Rate a b r ∧ Rate c d s ∧ Rate (wires a c) (wires b d) u ∧
      r*s ≤ u ∧ (r*s < u ↔ ¬ ∃ t, Best a b t ∧ Best c d t) := by
  obtain ⟨x, hx, hx', rx⟩ := PathCapacity.placement_formula a b ha hb
  obtain ⟨y, hy, hy', ry⟩ := PathCapacity.placement_formula c d hc hd
  obtain ⟨z, hz, hz', rz⟩ := PathCapacity.placement_formula (wires a c) (wires b d)
    (fun p => Nat.mul_pos (ha _) (hc _)) (fun p => Nat.mul_pos (hb _) (hd _))
  simp_rw [product_price a b c d ha hb hc hd] at hz' rz
  have lower := mul_le_mul (hx' z hz) (hy' z hz)
    (positive c d y).le (positive a b z).le
  refine ⟨_, _, _, rx, ry, rz, lower, ?_⟩
  constructor
  · rintro h ⟨t, ht, ht'⟩
    exact h.not_ge ((hz' t ht.1).trans (mul_le_mul (ht.2 x hx) (ht'.2 y hy)
      (positive c d t).le (positive a b x).le))
  · intro h
    by_contra! he
    apply h
    refine ⟨z, ⟨hz, fun s hs => le_trans ?_ (hx' s hs)⟩,
      ⟨hz, fun s hs => le_trans ?_ (hy' s hs)⟩⟩
    · exact le_of_mul_le_mul_right ((mul_le_mul_of_nonneg_left (hy' z hz)
        (positive a b z).le).trans he) (positive c d y)
    · exact le_of_mul_le_mul_left ((mul_le_mul_of_nonneg_right (hx' z hz)
        (positive c d z).le).trans he) (positive a b x)

end JointCapacity
