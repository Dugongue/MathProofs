import Mathproof.ProbeSynthesisCatalyst

/-!
# Integer certificates for strict placement inequality

A catalyst with a uniform margin can be checked at finitely many
integer probes. Only the breakpoints on the smaller side are needed.
Between consecutive breakpoints that side is linear, while the other
side lies above its secant. Both vanish at the two ends of the
normalized probe interval.
-/

namespace PathCertificates

open Real Finset PathTilt JointCapacity PathUniform

variable {I J : Type} [Fintype I] [Fintype J]

private noncomputable def curve (a b : I → ℕ) (t : ℝ) :=
  ∑ i, min (t * a i) ((1-t) * b i)

private noncomputable def knot (a b : ℕ) := (b : ℝ) / (a + (b : ℝ))

private lemma bracket (S : Finset ℝ) (h0 : 0 ∈ S) (h1 : 1 ∈ S)
    (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) :
    ∃ x ∈ S, ∃ z ∈ S, x ≤ t ∧ t ≤ z ∧ ∀ u ∈ S, u ≤ x ∨ z ≤ u := by
  let L := S.filter fun u => u ≤ t
  let R := S.filter fun u => t ≤ u
  have l : L.Nonempty := ⟨0, mem_filter.mpr ⟨h0, ht.1⟩⟩
  have r : R.Nonempty := ⟨1, mem_filter.mpr ⟨h1, ht.2⟩⟩
  obtain ⟨hx, hxt⟩ := mem_filter.mp (max'_mem L l)
  obtain ⟨hz, htz⟩ := mem_filter.mp (min'_mem R r)
  refine ⟨_, hx, _, hz, hxt, htz, fun u hu => ?_⟩
  rcases le_total u t with h | h
  · exact Or.inl (le_max' L u (mem_filter.mpr ⟨hu, h⟩))
  · exact Or.inr (min'_le R u (mem_filter.mpr ⟨hu, h⟩))

private lemma above (a b : I → ℕ) {x t z : ℝ} (hx : x ≤ t) (hz : t ≤ z) :
    (z-t) * curve a b x + (t-x) * curve a b z ≤ (z-x) * curve a b t := by
  unfold curve
  rw [mul_sum, mul_sum, mul_sum, ← sum_add_distrib]
  refine sum_le_sum fun i _ => ?_
  rw [mul_min_of_nonneg _ _ (sub_nonneg.mpr (hx.trans hz))]
  apply le_min
  · refine (add_le_add (mul_le_mul_of_nonneg_left (min_le_left _ _) (sub_nonneg.mpr hz))
      (mul_le_mul_of_nonneg_left (min_le_left _ _) (sub_nonneg.mpr hx))).trans_eq ?_
    ring
  · refine (add_le_add (mul_le_mul_of_nonneg_left (min_le_right _ _) (sub_nonneg.mpr hz))
      (mul_le_mul_of_nonneg_left (min_le_right _ _) (sub_nonneg.mpr hx))).trans_eq ?_
    ring

private lemma affine (a b : I → ℕ) (ha : ∀ i, 0 < a i)
    {x t z : ℝ} (hx : x ≤ t) (hz : t ≤ z)
    (h : ∀ i, knot (a i) (b i) ≤ x ∨ z ≤ knot (a i) (b i)) :
    (z-t) * curve a b x + (t-x) * curve a b z = (z-x) * curve a b t := by
  unfold curve
  rw [mul_sum, mul_sum, mul_sum, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  have pos : 0 < (a i : ℝ) + b i :=
    add_pos_of_pos_of_nonneg (Nat.cast_pos.mpr (ha i)) (Nat.cast_nonneg _)
  rcases h i with h | h
  · have H (u : ℝ) (hu : x ≤ u) : (1-u) * b i ≤ u * a i := by
      have k := (div_le_iff₀ pos).mp (h.trans hu)
      linarith
    rw [min_eq_right (H x le_rfl), min_eq_right (H z (hx.trans hz)), min_eq_right (H t hx)]
    ring
  · have H (u : ℝ) (hu : u ≤ z) : u * a i ≤ (1-u) * b i := by
      have k := (le_div_iff₀ pos).mp (hu.trans h)
      linarith
    rw [min_eq_left (H x (hx.trans hz)), min_eq_left (H z le_rfl), min_eq_left (H t hz)]
    ring

private lemma normalization (a b : I → ℕ) (p q : ℝ) (h : 0 < p+q) :
    test a b 1 p q = (p+q) * curve a b (p/(p+q)) := by
  have he : test a b 1 p q = ∑ i, min (p * a i) (q * b i) := by
    unfold test dims
    rw [← Equiv.sum_comp (Fin.consEquiv (fun (_ : Fin (0+1)) => I)), Fintype.sum_prod_type]
    simp [Fin.consEquiv]
  rw [he, curve, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_min_of_nonneg _ _ h.le, ← mul_assoc, ← mul_assoc, mul_div_cancel₀ _ h.ne',
    mul_sub, mul_one, mul_div_cancel₀ _ h.ne', add_sub_cancel_left]

private lemma evaluate (a b : I → ℕ) (p q : ℕ) (hp : 0 < p) :
    ((∑ i, min (p * a i) (q * b i) : ℕ) : ℝ) =
      (q + (p : ℝ)) * curve a b (knot q p) := by
  rw [knot, add_comm (q:ℝ), curve, mul_sum, Nat.cast_sum]
  have h : 0 < (p:ℝ) + q := by positivity
  refine sum_congr rfl fun i _ => ?_
  rw [Nat.cast_min, Nat.cast_mul, Nat.cast_mul, mul_min_of_nonneg _ _ h.le,
    ← mul_assoc, ← mul_assoc, mul_div_cancel₀ _ h.ne',
    mul_sub, mul_one, mul_div_cancel₀ _ h.ne', add_sub_cancel_left]

/-- Test only the integer probes supplied by the left-hand dimensions. -/
theorem finite_probes (a b : I → ℕ) (c d : J → ℕ)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (l r : ℕ) :
    (∀ p q : ℝ, 0 < p → 0 < q →
      (l:ℝ) * test a b 1 p q ≤ r * test c d 1 p q) ↔
    ∀ i, l * (∑ v, min (b i * a v) (a i * b v)) ≤
      r * (∑ v, min (b i * c v) (a i * d v)) := by
  have knots (i : I) :
      l * (∑ v, min (b i * a v) (a i * b v)) ≤
        r * (∑ v, min (b i * c v) (a i * d v)) ↔
      l * curve a b (knot (a i) (b i)) ≤ r * curve c d (knot (a i) (b i)) := by
    have pos : 0 < (a i : ℝ) + b i := by have := ha i; positivity
    rw [← Nat.cast_le (α := ℝ), Nat.cast_mul, Nat.cast_mul, evaluate a b _ _ (hb i),
      evaluate c d _ _ (hb i), mul_left_comm (l:ℝ), mul_left_comm (r:ℝ),
      mul_le_mul_iff_right₀ pos]
  constructor
  · intro H i
    have hp : 0 < (b i : ℝ) := Nat.cast_pos.mpr (hb i)
    have hq : 0 < (a i : ℝ) := Nat.cast_pos.mpr (ha i)
    have h := H _ _ hp hq
    rw [normalization a b _ _ (add_pos hp hq), normalization c d _ _ (add_pos hp hq),
      mul_left_comm (l:ℝ), mul_left_comm (r:ℝ), mul_le_mul_iff_right₀ (add_pos hp hq),
      add_comm (b i:ℝ)] at h
    exact (knots i).mpr h
  · intro H p q hp hq
    let t := p / (p+q)
    let S := insert (0:ℝ) (insert 1 (univ.image fun i => knot (a i) (b i)))
    have endpt (u : ℝ) (hu : u ∈ S) : l * curve a b u ≤ r * curve c d u := by
      simp only [S, mem_insert, mem_image] at hu
      rcases hu with rfl | rfl | ⟨i, _, rfl⟩
      · simp [curve]
      · simp [curve]
      · exact (knots i).mp (H i)
    have ht : t ∈ Set.Icc (0 : ℝ) 1 :=
      ⟨(div_pos hp (add_pos hp hq)).le, (div_le_one (add_pos hp hq)).mpr (by linarith)⟩
    obtain ⟨x, hx, z, hz, hxt, htz, he⟩ := bracket S (by simp [S]) (by simp [S]) t ht
    rw [normalization a b _ _ (add_pos hp hq), normalization c d _ _ (add_pos hp hq),
      mul_left_comm (l:ℝ), mul_left_comm (r:ℝ), mul_le_mul_iff_right₀ (add_pos hp hq)]
    rcases (hxt.trans htz).eq_or_lt with h | h
    · exact endpt t ((le_antisymm hxt (h ▸ htz)) ▸ hx)
    have A := affine a b ha hxt htz (fun i => he _ (by simp [S]))
    have B := above c d hxt htz
    have e := add_le_add (mul_le_mul_of_nonneg_left (endpt x hx) (sub_nonneg.mpr htz))
      (mul_le_mul_of_nonneg_left (endpt z hz) (sub_nonneg.mpr hxt))
    apply le_of_mul_le_mul_left _ (sub_pos.mpr h)
    change (z-x) * (l * curve a b t) ≤ (z-x) * (r * curve c d t)
    linarith only [e, congrArg (fun w : ℝ => l * w) A, mul_le_mul_of_nonneg_left B
      (Nat.cast_nonneg r : 0 ≤ (r:ℝ))]

/-- The strict order of the entire placement curves has a certificate
whose verification uses natural number arithmetic alone. -/
theorem strict_iff_finite {I J : Type} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
    (a b : I → ℕ) (c d : J → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hc : ∀ j, 0 < c j) (hd : ∀ j, 0 < d j) :
    (∀ t ∈ Set.Icc (0 : ℝ) 1, price a b t < price c d t) ↔
    ∃ (K : Type) (_ : Fintype K) (_ : Nonempty K) (x y : K → ℕ) (m : ℕ),
      (∀ k, 0 < x k) ∧ (∀ k, 0 < y k) ∧ 0 < m ∧
      ∀ u : I × K,
        (m + 1) * (∑ v : I × K, min (wires b y u * wires a x v) (wires a x u * wires b y v)) ≤
          m * (∑ v : J × K, min (wires b y u * wires c x v) (wires a x u * wires d y v)) := by
  rw [PathCatalysis.strict_iff_catalyst a b c d ha hb hc hd]
  constructor
  · rintro ⟨K, kfin, kne, x, y, m, hx, hy, hm, H⟩
    refine ⟨K, kfin, kne, x, y, m, hx, hy, hm, ?_⟩
    apply (finite_probes (wires a x) (wires b y) (wires c x) (wires d y)
      (fun _ => Nat.mul_pos (ha _) (hx _)) (fun _ => Nat.mul_pos (hb _) (hy _)) (m+1) m).mp
    simpa only [Nat.cast_add, Nat.cast_one] using H
  · rintro ⟨K, kfin, kne, x, y, m, hx, hy, hm, H⟩
    refine ⟨K, kfin, kne, x, y, m, hx, hy, hm, ?_⟩
    simpa only [Nat.cast_add, Nat.cast_one] using
      (finite_probes (wires a x) (wires b y) (wires c x) (wires d y)
        (fun _ => Nat.mul_pos (ha _) (hx _)) (fun _ => Nat.mul_pos (hb _) (hy _)) (m+1) m).mpr H

end PathCertificates
