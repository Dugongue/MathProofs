import Mathproof.MatchingSynthesisPattern

/-!
# A sharp cut principle for finite strict orders

Put a vertex below the cut if it has at least as many successors as
predecessors. At least half of all comparable pairs cross this cut.
To prove this, delete a maximal vertex below the cut. Each predecessor
loses one unit of positive imbalance, and no successor acquires any.
The fraction one half is asymptotically attained on chains.

This gives uniform matching bounds in every finite incidence pattern.
-/

namespace PrimeMatching

open Finset

variable {I : Type} (R : I → I → Prop) [DecidableRel R]

private def outDeg (s : Finset I) (i : I) := ∑ j ∈ s, if R i j then 1 else 0
private def inDeg (s : Finset I) (j : I) := ∑ i ∈ s, if R i j then 1 else 0

private theorem degrees (s : Finset I) :
    (∑ i ∈ s, outDeg R s i) = ∑ i ∈ s, inDeg R s i := by
  unfold outDeg inDeg
  rw [sum_comm]

private theorem growth (irr : ∀ i, ¬ R i i)
    (trans : ∀ i j k, R i j → R j k → R i k)
    (s : Finset I) {i j : I} (hi : i ∈ s) (h : R i j) :
    inDeg R s i < inDeg R s j ∧ outDeg R s j ≤ outDeg R s i := by
  simp only [inDeg, outDeg, sum_boole, Nat.cast_id]
  constructor
  · refine card_lt_card ⟨?_, ?_⟩
    · intro k hk
      obtain ⟨hk, he⟩ := mem_filter.mp hk
      exact mem_filter.mpr ⟨hk, trans k i j he h⟩
    · intro hh
      exact irr i (mem_filter.mp (hh (mem_filter.mpr ⟨hi, h⟩))).2
  · apply card_le_card
    intro k hk
    obtain ⟨hk, he⟩ := mem_filter.mp hk
    exact mem_filter.mpr ⟨hk, trans i j k h he⟩

private theorem imbalance (irr : ∀ i, ¬ R i i)
    (trans : ∀ i j k, R i j → R j k → R i k) (s : Finset I) :
    (∑ i ∈ s, outDeg R s i) ≤ 2 * ∑ i ∈ s, (outDeg R s i - inDeg R s i) := by
  classical
  refine Finset.strongInductionOn s ?_
  · intro s ih
    rcases s.eq_empty_or_nonempty with rfl | hs
    · simp
    let L := s.filter fun i => inDeg R s i ≤ outDeg R s i
    have hL : L.Nonempty := by
      by_contra hn
      have hall (i : I) (hi : i ∈ s) : outDeg R s i < inDeg R s i :=
        lt_of_not_ge (fun h => hn ⟨i, mem_filter.mpr ⟨hi, h⟩⟩)
      exact (sum_lt_sum_of_nonempty hs hall).ne (degrees R s)
    obtain ⟨v, hv, hmax⟩ := L.exists_max_image (inDeg R s) hL
    obtain ⟨hv, hvd⟩ := mem_filter.mp hv
    let t := s.erase v
    have back : s = insert v t := (insert_erase hv).symm
    have nt : v ∉ t := notMem_erase _ _
    have out (i : I) : outDeg R s i = outDeg R t i + (if R i v then 1 else 0) := by
      unfold outDeg
      rw [back, sum_insert nt, add_comm]
    have inn (i : I) : inDeg R s i = inDeg R t i + (if R v i then 1 else 0) := by
      unfold inDeg
      rw [back, sum_insert nt, add_comm]
    have vi : inDeg R t v = inDeg R s v := by simpa [irr v] using (inn v).symm
    have loss (i : I) (hi : i ∈ t) :
        outDeg R s i - inDeg R s i =
          (outDeg R t i - inDeg R t i) + (if R i v then 1 else 0) := by
      have hi' := (mem_erase.mp hi).2
      have ho := out i
      have hn := inn i
      by_cases h : R i v
      · have h' : ¬ R v i := fun h' => irr i (trans i v i h h')
        obtain ⟨a,b⟩ := growth R irr trans s hi' h
        simp only [if_pos h, if_neg h'] at *
        omega
      · by_cases h' : R v i
        · have low : outDeg R s i < inDeg R s i := by
            refine lt_of_not_ge fun hh => ?_
            exact (growth R irr trans s hv h').1.not_ge (hmax i (mem_filter.mpr ⟨hi', hh⟩))
          simp only [if_neg h, if_pos h'] at *
          omega
        · simp only [if_neg h, if_neg h'] at *
          omega
    have total (f : I → ℕ) : (∑ i ∈ s, f i) = f v + ∑ i ∈ t, f i := by
      rw [back, sum_insert nt]
    have edge : (∑ i ∈ s, outDeg R s i) =
        outDeg R s v + ((∑ i ∈ t, outDeg R t i) + inDeg R s v) := by
      rw [total, sum_congr rfl (fun i _ => out i), sum_add_distrib, ← vi]
      rfl
    have delta : (∑ i ∈ s, (outDeg R s i - inDeg R s i)) =
        outDeg R s v + ∑ i ∈ t, (outDeg R t i - inDeg R t i) := by
      rw [total, sum_congr rfl loss, sum_add_distrib]
      change _ + (_ + inDeg R t v) = _
      omega
    have prev := ih t (erase_ssubset hv)
    omega

private theorem balance [Fintype I] (L : I → ℕ) :
    (∑ e : Edge R, L e.val.1) = ∑ i, outDeg R univ i * L i := by
  rw [← Finset.sum_subtype (univ.filter fun e : I × I => R e.1 e.2)
    (by simp : ∀ e, e ∈ univ.filter (fun e : I × I => R e.1 e.2) ↔ R e.1 e.2)
    (fun e => L e.1), sum_filter, Fintype.sum_prod_type]
  simp only [outDeg, sum_mul, ite_mul, one_mul, zero_mul]

private theorem balance' [Fintype I] (L : I → ℕ) :
    (∑ e : Edge R, L e.val.2) = ∑ i, inDeg R univ i * L i := by
  rw [← Finset.sum_subtype (univ.filter fun e : I × I => R e.1 e.2)
    (by simp : ∀ e, e ∈ univ.filter (fun e : I × I => R e.1 e.2) ↔ R e.1 e.2)
    (fun e => L e.2), sum_filter, Fintype.sum_prod_type, sum_comm]
  simp only [inDeg, sum_mul, ite_mul, one_mul, zero_mul]

/-- A downward closed set separates at least half the comparable pairs. -/
theorem half_cut {I : Type} [Fintype I] (R : I → I → Prop) [DecidableRel R]
    (irr : ∀ i, ¬ R i i) (trans : ∀ i j k, R i j → R j k → R i k) :
    ∃ L : I → ℕ, (∀ i, L i ≤ 1) ∧ (∀ i j, R i j → L j ≤ L i) ∧
      Fintype.card (Edge R) ≤ 2 * ∑ e : Edge R, (L e.val.1 - L e.val.2) := by
  let L (i : I) : ℕ := if inDeg R univ i ≤ outDeg R univ i then 1 else 0
  have mono (i j : I) (h : R i j) : L j ≤ L i := by
    obtain ⟨a,b⟩ := growth R irr trans univ (mem_univ i) h
    unfold L
    split_ifs <;> omega
  refine ⟨L, fun i => by unfold L; split <;> omega, mono, ?_⟩
  have eq (i : I) : outDeg R univ i * L i =
      (outDeg R univ i - inDeg R univ i) + inDeg R univ i * L i := by
    unfold L
    split <;> simp <;> omega
  have canc : (∑ e : Edge R, (L e.val.1 - L e.val.2)) =
      ∑ i, (outDeg R univ i - inDeg R univ i) := by
    apply Nat.add_right_cancel (m := ∑ e : Edge R, L e.val.2)
    rw [← sum_add_distrib, sum_congr rfl (fun e _ => Nat.sub_add_cancel (mono _ _ e.property)),
      balance, balance', sum_congr rfl (fun i _ => eq i), sum_add_distrib]
  have count := balance R (fun _ => 1)
  simp only [sum_const, card_univ, smul_eq_mul, mul_one] at count
  rw [canc, count]
  exact imbalance R irr trans univ

end PrimeMatching

#print axioms PrimeMatching.half_cut
