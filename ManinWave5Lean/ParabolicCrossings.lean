import TorusCrossings
import SlantedBoundary
import Mathlib.Tactic.LinearCombination

namespace Manin.CrossingCount

open scoped BigOperators

def OnBoundary (c : ℕ) (a : ℕ → Torus) (p : Torus × Torus) (j : ℕ) : Prop :=
  2 • p.2 + (c * j) • p.1 = a j

def Crossings (c m : ℕ) (a : ℕ → Torus) :=
  {p : Torus × Torus // ∃ j k : ℕ, j < k ∧ k < m ∧
    OnBoundary c a p j ∧ OnBoundary c a p k}

def LabeledCrossings (c m : ℕ) (a : ℕ → Torus) :=
  (k : Fin m) × (j : Fin k.val) × StripPair c j.val k.val (a j.val) (a k.val)

theorem uniqueTimePair {P : ℕ → Prop}
    (noTriple : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → P i → P j → P k → False)
    {i j i' j'} (hi : P i) (hj : P j) (hi' : P i') (hj' : P j')
    (hij : i < j) (hij' : i' < j') : i = i' ∧ j = j' := by
  classical
  have locate {t : ℕ} (ht : P t) : t = i ∨ t = j := by
    by_contra hno
    push Not at hno
    exact noTriple i j t (Nat.ne_of_lt hij) hno.1.symm hno.2.symm hi hj ht
  rcases locate hi' with e | e <;> rcases locate hj' with f | f <;> omega

noncomputable def forgetTimePair (c m : ℕ) (a : ℕ → Torus)
    (noTriple : ∀ p i j k, i ≠ j → i ≠ k → j ≠ k →
      OnBoundary c a p i → OnBoundary c a p j → OnBoundary c a p k → False) :
    LabeledCrossings c m a ≃ Crossings c m a :=
  Equiv.ofBijective
    (fun p => ⟨p.2.2.val, ⟨p.2.1.val, p.1.val, p.2.1.isLt, p.1.isLt, p.2.2.2⟩⟩)
    (by
      constructor
      · rintro ⟨k, j, p⟩ ⟨k', j', p'⟩ h
        have hp : p.val = p'.val := congrArg Subtype.val h
        have hi' : OnBoundary c a p.val j'.val := hp.symm ▸ p'.2.1
        have hj' : OnBoundary c a p.val k'.val := hp.symm ▸ p'.2.2
        obtain ⟨e, f⟩ := uniqueTimePair (noTriple p.val) p.2.1 p.2.2 hi' hj' j.isLt j'.isLt
        have hk : k = k' := Fin.ext f
        subst k'
        have hj : j = j' := Fin.ext e
        subst j'
        have he : p = p' := Subtype.ext hp
        subst p'
        rfl
      · rintro ⟨p, j, k, hjk, hm, ha, hb⟩
        exact ⟨⟨⟨k, hm⟩, ⟨j, hjk⟩, ⟨p, ha, hb⟩⟩, rfl⟩)

theorem card_labeledCrossings (c m : ℕ) (hc : 0 < c) (a : ℕ → Torus) :
    Nat.card (LabeledCrossings c m a) = 2*c*(m+1).choose 3 := by
  let (k : Fin m) (j : Fin k.val) : Finite (StripPair c j.val k.val (a j.val) (a k.val)) :=
    Nat.finite_of_card_ne_zero (by
      rw [card_stripPair c j.val k.val hc j.isLt]
      exact Nat.ne_of_gt (Nat.mul_pos (Nat.mul_pos (by decide) hc) (Nat.sub_pos_of_lt j.isLt)))
  change Nat.card ((k : Fin m) × (j : Fin k.val) × StripPair c j.val k.val (a j.val) (a k.val)) = _
  rw [Nat.card_sigma]
  simp only [Nat.card_sigma]
  have eqInner (k : Fin m) :
      (∑ j : Fin k.val, Nat.card (StripPair c j.val k.val (a j.val) (a k.val))) =
      ∑ j ∈ Finset.range k.val, Nat.card (StripPair c j k.val (a j) (a k.val)) :=
    Fin.sum_univ_eq_sum_range (fun j => Nat.card (StripPair c j k.val (a j) (a k.val))) k.val
  simp only [eqInner]
  rw [Fin.sum_univ_eq_sum_range (fun k =>
    ∑ j ∈ Finset.range k, Nat.card (StripPair c j k (a j) (a k)))]
  exact total_strip_pair_count c m hc a

def parabolicTarget (θ : ℝ) (j : ℕ) : Torus :=
  ((-(2 * (j : ℝ)^2 * θ) : ℝ) : Torus)

theorem parabolic_noTriple {θ : ℝ} (hθ : Irrational θ) (c : ℕ) :
    ∀ p i j k, i ≠ j → i ≠ k → j ≠ k →
      OnBoundary c (parabolicTarget θ) p i →
      OnBoundary c (parabolicTarget θ) p j →
      OnBoundary c (parabolicTarget θ) p k → False := by
  rintro ⟨x, y⟩ i j k hij hik hjk hi hj hk
  obtain ⟨u, rfl⟩ := QuotientAddGroup.mk_surjective x
  obtain ⟨v, rfl⟩ := QuotientAddGroup.mk_surjective y
  have lift {t : ℕ} (ht : OnBoundary c (parabolicTarget θ) ((u : Torus), (v : Torus)) t) :
      Manin.SymbolicDynamicsAudit.slantedBoundary θ ((c : ℝ) * u / 4) v t := by
    change 2 • (v : Torus) + (c*t) • (u : Torus) =
      ((-(2 * (t : ℝ)^2 * θ) : ℝ) : Torus) at ht
    have hz := sub_eq_zero.mpr ht
    rw [← AddCircle.coe_nsmul, ← AddCircle.coe_nsmul, ← AddCircle.coe_add,
      ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff] at hz
    obtain ⟨s, hs⟩ := hz
    refine ⟨s, ?_⟩
    push_cast
    simp only [nsmul_eq_mul, zsmul_eq_mul, mul_one, Nat.cast_mul] at hs
    linear_combination -hs
  exact Manin.SymbolicDynamicsAudit.no_three_slanted_boundaries hθ
    (by exact_mod_cast hij) (by exact_mod_cast hik) (by exact_mod_cast hjk)
    (lift hi) (lift hj) (lift hk)

theorem card_parabolicCrossings {θ : ℝ} (hθ : Irrational θ)
    (c m : ℕ) (hc : 0 < c) :
    Nat.card (Crossings c m (parabolicTarget θ)) = 2*c*(m+1).choose 3 := by
  rw [Nat.card_congr (forgetTimePair c m (parabolicTarget θ) (parabolic_noTriple hθ c)).symm]
  exact card_labeledCrossings c m hc (parabolicTarget θ)

end Manin.CrossingCount
