import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic.Abel
import Mathlib.Data.Nat.Choose.Sum

namespace Manin.CrossingCount

open scoped BigOperators

abbrev Torus := UnitAddCircle

def CircleFiber (n : ℕ) (z : Torus) := {x : Torus // n • x = z}

theorem circle_nsmul_surjective (n : ℕ) [NeZero n] :
    Function.Surjective (fun x : Torus => n • x) := by
  intro z
  obtain ⟨a, rfl⟩ := QuotientAddGroup.mk_surjective z
  refine ⟨((a / n : ℝ) : Torus), ?_⟩
  change n • ((a / n : ℝ) : Torus) = (a : Torus)
  rw [← AddCircle.coe_nsmul, nsmul_eq_mul]
  congr 1
  exact mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr (NeZero.ne n))

noncomputable def zeroFiberEquiv (n : ℕ) [NeZero n] : ZMod n ≃ CircleFiber n 0 :=
  Equiv.ofBijective
    (fun j => ⟨ZMod.toAddCircle j, by
      rw [← map_nsmul, nsmul_eq_mul, ZMod.natCast_self n, zero_mul, map_zero]⟩)
    (by
      constructor
      · intro j k h
        exact ZMod.toAddCircle_injective n (congrArg Subtype.val h)
      · intro x
        obtain ⟨m, hm, hmx⟩ := (AddCircle.nsmul_eq_zero_iff (NeZero.pos n)).mp x.property
        refine ⟨m, Subtype.ext ?_⟩
        simpa only [ZMod.toAddCircle_natCast, mul_one] using hmx)

noncomputable def fiberEquiv (n : ℕ) [NeZero n] (z : Torus) : ZMod n ≃ CircleFiber n z := by
  let p := Classical.choose (circle_nsmul_surjective n z)
  have hp : n • p = z := Classical.choose_spec (circle_nsmul_surjective n z)
  exact (zeroFiberEquiv n).trans {
    toFun x := ⟨x.1 + p, by rw [nsmul_add, x.2, hp, zero_add]⟩
    invFun x := ⟨x.1 - p, by rw [nsmul_sub, x.2, hp, sub_self]⟩
    left_inv x := Subtype.ext (add_sub_cancel_right _ _)
    right_inv x := Subtype.ext (sub_add_cancel _ _) }

theorem card_circleFiber (n : ℕ) [NeZero n] (z : Torus) :
    Nat.card (CircleFiber n z) = n := by
  rw [Nat.card_congr (fiberEquiv n z).symm, Nat.card_eq_fintype_card, ZMod.card]

def StripPair (c j k : ℕ) (a b : Torus) :=
  {p : Torus × Torus // 2 • p.2 + (c * j) • p.1 = a ∧
    2 • p.2 + (c * k) • p.1 = b}

/-- Solve first for the horizontal torus coordinate, then for the two vertical lifts. -/
def stripPairEquiv (c j k : ℕ) (hjk : j ≤ k) (a b : Torus) :
    StripPair c j k a b ≃
      (x : CircleFiber (c * (k-j)) (b-a)) × CircleFiber 2 (a - (c*j) • x.1) := by
  have hmul : c * k = c * j + c * (k-j) := by
    rw [← Nat.mul_add, Nat.add_comm j, Nat.sub_add_cancel hjk]
  have hsmul (x : Torus) : (c*k) • x = (c*j) • x + (c*(k-j)) • x := by
    exact hmul ▸ (add_nsmul x (c*j) (c*(k-j)))
  exact {
    toFun p :=
      ⟨⟨p.1.1, by
        have h := p.2.2
        rw [hsmul, ← add_assoc, p.2.1] at h
        exact eq_sub_of_add_eq (by simpa only [add_comm] using h)⟩,
      ⟨p.1.2, eq_sub_of_add_eq p.2.1⟩⟩
    invFun p :=
      ⟨(p.1.1, p.2.1), by
        have hx := p.1.2
        have hy := p.2.2
        constructor
        · rw [hy]; abel
        · rw [hsmul, hx, hy]; abel⟩
    left_inv _ := rfl
    right_inv _ := rfl }

theorem card_stripPair (c j k : ℕ) (hc : 0 < c) (hjk : j < k) (a b : Torus) :
    Nat.card (StripPair c j k a b) = 2 * c * (k-j) := by
  let : NeZero (c * (k-j)) := ⟨Nat.ne_of_gt (Nat.mul_pos hc (Nat.sub_pos_of_lt hjk))⟩
  let : Finite (CircleFiber (c * (k-j)) (b-a)) :=
    Finite.of_equiv (ZMod (c * (k-j))) (fiberEquiv _ _)
  let : Fintype (CircleFiber (c * (k-j)) (b-a)) := Fintype.ofFinite _
  let (x : CircleFiber (c * (k-j)) (b-a)) : Finite (CircleFiber 2 (a - (c*j) • x.1)) :=
    Finite.of_equiv (ZMod 2) (fiberEquiv _ _)
  rw [Nat.card_congr (stripPairEquiv c j k hjk.le a b), Nat.card_sigma]
  simp only [card_circleFiber, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    ← Nat.card_eq_fintype_card]
  change (c * (k-j)) * 2 = 2 * c * (k-j)
  ac_rfl

theorem card_normalizedCrossing (j k : ℕ) (hjk : j < k) (a b : Torus) :
    Nat.card (StripPair 2 j k a b) = 4 * (k-j) :=
  card_stripPair 2 j k (by decide) hjk a b

theorem card_originalCrossing (j k : ℕ) (hjk : j < k) (a b : Torus) :
    Nat.card (StripPair 4 j k a b) = 8 * (k-j) :=
  card_stripPair 4 j k (by decide) hjk a b

theorem sum_pair_gaps (m : ℕ) :
    (∑ k ∈ Finset.range m, ∑ j ∈ Finset.range k, (k-j)) = (m+1).choose 3 := by
  have inner (k : ℕ) : (∑ j ∈ Finset.range k, (k-j)) = (k+1).choose 2 := by
    calc
      (∑ j ∈ Finset.range k, (k-j))
        = ∑ j ∈ Finset.range k, ((k-1-j)+1) := by
            apply Finset.sum_congr rfl
            intro j hj
            have := Finset.mem_range.mp hj
            omega
      _ = ∑ j ∈ Finset.range k, (j+1) := Finset.sum_range_reflect (fun j => j+1) k
      _ = (k+1).choose 2 := by
        cases k with
        | zero => decide
        | succ n => simpa only [Nat.choose_one_right] using Nat.sum_range_add_choose n 1
  simp only [inner]
  induction m with
  | zero => decide
  | succ m ih =>
    rw [Finset.sum_range_succ, ih]
    exact ((Nat.choose_succ_succ (m+1) 2).trans (add_comm _ _)).symm

/-- Cardinality with crossings indexed by their ordered pair of time levels.
The no-three theorem makes the labels redundant for the actual parabolic family. -/
theorem total_strip_pair_count (c m : ℕ) (hc : 0 < c) (a : ℕ → Torus) :
    (∑ k ∈ Finset.range m, ∑ j ∈ Finset.range k,
      Nat.card (StripPair c j k (a j) (a k))) = 2*c*(m+1).choose 3 := by
  rw [← sum_pair_gaps]
  simp_rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro j hj
  exact card_stripPair c j k hc (Finset.mem_range.mp hj) _ _

end Manin.CrossingCount
