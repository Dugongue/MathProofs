import Mathproof.MatchingSynthesisTripleProduct
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.PGroup

/-!
# A uniform simultaneous triple product gap for direct powers

A nontrivial solvable normal subgroup in a finite group G supplies
a nontrivial elementary abelian subgroup normal in G. In every direct
power Gᵐ, each copy then discounts the cubed sum of matrix volumes
to the two-thirds power by at least a factor of 27/32.
The sets of a simultaneous triple product family may mix coordinates
arbitrarily and may all have different cardinalities.
-/

namespace PrimeMatching.Border

open Subgroup
open scoped IsMulCommutative

variable {G : Type} [Group G]

private theorem abelian_part (N : Subgroup G) [N.Normal] [hN : Group.IsSolvable N] (hn : N ≠ ⊥) :
    ∃ D : Subgroup G, D.Normal ∧ IsMulCommutative D ∧ D ≠ ⊥ := by
  classical
  let D (n : ℕ) := (derivedSeries N n).map N.subtype
  have start : D 0 = N := by simp [D, ← MonoidHom.range_eq_map]
  have normal (n : ℕ) : (D n).Normal := by
    induction n with
    | zero => rw [start]; infer_instance
    | succ n ih =>
      unfold D at *
      rw [derivedSeries_succ, map_commutator]
      exact Subgroup.commutator_normal _ _
  have stop : ∃ k, D k = ⊥ := by
    obtain ⟨k,hk⟩ := hN.solvable
    exact ⟨k, by simp [D,hk]⟩
  have pos : Nat.find stop ≠ 0 := by
    intro eq
    have h := Nat.find_spec stop
    rw [eq, start] at h
    exact hn h
  obtain ⟨k, he⟩ := Nat.exists_eq_succ_of_ne_zero pos
  refine ⟨D k, normal k, ?_, Nat.find_min stop (by omega : k < Nat.find stop)⟩
  have h := Nat.find_spec stop
  rw [he] at h
  apply Subgroup.commutator_self_eq_bot_iff.mp
  unfold D at *
  rwa [derivedSeries_succ, map_commutator] at h

private theorem elementary_part [Fintype G] (D : Subgroup G) (normal : D.Normal)
    (abelian : IsMulCommutative D) (hn : D ≠ ⊥) :
    ∃ (p r : ℕ) (H : Subgroup G), p.Prime ∧ 1 ≤ r ∧ H.Normal ∧
      IsMulCommutative H ∧ (∀ x : H, x ^ p = 1) ∧ Nat.card H = p ^ r := by
  classical
  have big := D.one_lt_card_iff_ne_bot.mpr hn
  obtain ⟨p,hp,hd⟩ := Nat.exists_prime_and_dvd big.ne'
  have fact : Fact p.Prime := ⟨hp⟩
  obtain ⟨x,hx⟩ := exists_prime_orderOf_dvd_card' p hd
  let H : Subgroup G :=
    { carrier := {g | g ∈ D ∧ g ^ p = 1}
      one_mem' := ⟨D.one_mem, one_pow _⟩
      mul_mem' := by
        intro a b ha hb
        have comm : Commute a b := setLike_mul_comm ha.1 hb.1
        exact ⟨D.mul_mem ha.1 hb.1, by rw [comm.mul_pow, ha.2, hb.2, one_mul]⟩
      inv_mem' := by
        intro a ha
        exact ⟨D.inv_mem ha.1, by rw [inv_pow, ha.2, inv_one]⟩ }
  have normalH : H.Normal := by
    constructor
    intro a ha g
    exact ⟨normal.conj_mem a ha.1 g, by rw [conj_pow, ha.2, mul_one, mul_inv_cancel]⟩
  have commH : IsMulCommutative H := by
    apply IsMulCommutative.of_setLike_mul_comm
    intro a ha b hb
    exact setLike_mul_comm ha.1 hb.1
  have exp (u : H) : u ^ p = 1 := Subtype.ext u.property.2
  have hgroup : IsPGroup p H := fun u => ⟨1, by rw [pow_one, exp]⟩
  obtain ⟨r,hr⟩ := IsPGroup.iff_card.mp hgroup
  have nz : H ≠ ⊥ := by
    intro hh
    have hm : x.val ∈ H := ⟨x.property, by
      have hpow : x ^ p = 1 := hx ▸ pow_orderOf_eq_one x
      exact congrArg Subtype.val hpow⟩
    rw [hh, Subgroup.mem_bot] at hm
    have xe : x = 1 := Subtype.ext hm
    rw [xe, orderOf_one] at hx
    exact hp.one_lt.ne hx
  have := H.one_lt_card_iff_ne_bot.mpr nz
  have hr' : 1 ≤ r := by
    by_contra! hk
    rw [show r = 0 by omega, pow_zero] at hr
    omega
  exact ⟨p,r,H,hp,hr',normalH,commH,exp,hr⟩

variable [Fintype G] {B : Type} [Fintype B]

/-- Every independent direct factor contributes its full elementary
abelian rank, even when the sets are correlated across all factors. -/
theorem power_gap {p r : ℕ} [Fact p.Prime] (H : Subgroup G)
    [hn : H.Normal] [IsMulCommutative H] (exponent : ∀ x : H, x ^ p = 1)
    (size : Nat.card H = p ^ r) (m : ℕ) (X Y Z : B → Finset (Fin m → G))
    (ok : Simultaneous X Y Z) :
    (∑ i, (((X i).card : ℝ) * (Y i).card * (Z i).card) ^ ((2 : ℝ) / 3)) ^ 3 *
      (32 : ℝ) ^ (r * m) ≤ ((Fintype.card G : ℝ) ^ 3) ^ m * (27 : ℝ) ^ (r * m) := by
  classical
  let S : Subgroup (Fin m → G) :=
    { carrier := {g | ∀ i, g i ∈ H}
      one_mem' := fun _ => H.one_mem
      mul_mem' := fun ha hb i => H.mul_mem (ha i) (hb i)
      inv_mem' := fun ha i => H.inv_mem (ha i) }
  have normal : S.Normal := ⟨fun a ha b i => hn.conj_mem (a i) (ha i) (b i)⟩
  have comm : IsMulCommutative S := by
    apply IsMulCommutative.of_setLike_mul_comm
    exact fun a ha b hb => funext fun i => setLike_mul_comm (ha i) (hb i)
  have exp (u : S) : u ^ p = 1 := by
    apply Subtype.ext
    funext i
    change u.val i ^ p = 1
    exact congrArg Subtype.val (exponent ⟨u.val i, u.property i⟩)
  let e : S ≃ (Fin m → H) :=
    { toFun := fun x i => ⟨x.val i, x.property i⟩
      invFun := fun f => ⟨fun i => (f i).val, fun i => (f i).property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  have card : Nat.card S = p ^ (r * m) := by
    rw [Nat.card_congr e, Nat.card_fun, Nat.card_fin, size, pow_mul]
  have gap := simultaneous_gap S exp card X Y Z ok
  rw [Fintype.card_fun, Fintype.card_fin, Nat.cast_pow, pow_right_comm _ m 3] at gap
  exact gap

/-- No prescribed subgroup, prime or coordinates are needed beyond
a single nontrivial solvable normal subgroup. -/
theorem solvable_normal_gap {G B : Type} [Group G] [Fintype G] [Fintype B]
    (N : Subgroup G) [N.Normal] [Group.IsSolvable N] (hn : N ≠ ⊥)
    (m : ℕ) (X Y Z : B → Finset (Fin m → G)) (ok : Simultaneous X Y Z) :
    (∑ i, (((X i).card : ℝ) * (Y i).card * (Z i).card) ^ ((2 : ℝ) / 3)) ^ 3 *
      (32 : ℝ) ^ m ≤ ((Fintype.card G : ℝ) ^ 3 * 27) ^ m := by
  obtain ⟨D,hd,comm,ne⟩ := abelian_part N hn
  obtain ⟨p,r,H,hp,hr,hH,cH,exp,card⟩ := elementary_part D hd comm ne
  have fact : Fact p.Prime := ⟨hp⟩
  have h := power_gap H exp card m X Y Z ok
  have hm : m ≤ r * m := by simpa using Nat.mul_le_mul_right m hr
  apply le_of_mul_le_mul_right _ (by positivity : (0 : ℝ) < 32 ^ (r * m - m))
  rw [mul_assoc, ← pow_add, Nat.add_sub_of_le hm, mul_pow _ _ m, mul_assoc]
  refine h.trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
  calc
    _ = (27 : ℝ) ^ m * 27 ^ (r * m - m) := by rw [← pow_add, Nat.add_sub_of_le hm]
    _ ≤ _ := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by norm_num) (by norm_num) _)
      (by positivity)

/-- In particular every nontrivial finite solvable group has the same
per-copy discount. -/
theorem solvable_gap [Nontrivial G] [Group.IsSolvable G]
    (m : ℕ) (X Y Z : B → Finset (Fin m → G)) (ok : Simultaneous X Y Z) :
    (∑ i, (((X i).card : ℝ) * (Y i).card * (Z i).card) ^ ((2 : ℝ) / 3)) ^ 3 *
      (32 : ℝ) ^ m ≤ ((Fintype.card G : ℝ) ^ 3 * 27) ^ m :=
  solvable_normal_gap ⊤ top_ne_bot m X Y Z ok

end PrimeMatching.Border

#print axioms PrimeMatching.Border.power_gap
#print axioms PrimeMatching.Border.solvable_normal_gap
#print axioms PrimeMatching.Border.solvable_gap
