import Mathproof.TensorGeometry.ExtremalPrices
import Mathlib.Order.Interval.Finset.Fin

/-!
# Cyclic descent filters for ordered words

The column test here is one minus the number of strict descents around
a directed triangle. It vanishes when two letters agree and the third
differs. It also vanishes on one of the two orientations of a triple of
distinct letters. Thus its bound applies under a weaker exclusion than
sunflower freeness.

This is a three-site instance of the column-filter method of OpenAI's
*An exponential bound for sunflowers* (2026). Compare the word bounds
of Naslund and Sawin, *Upper bounds for sunflower-free sets* (2017).
-/

namespace DescentFilter

open Finset

variable {q : ℕ} {I U : Type} [Fintype I] [Fintype U]

/-- The cyclic descent test on one ordered column. -/
def test (x y z : Fin (q + 1)) : ℚ :=
  1 + ((if y < x then -1 else 0) +
    ((if z < y then -1 else 0) + (if x < z then -1 else 0)))

private abbrev V (q : ℕ) := Option (Fin q)
private abbrev Edge (q : ℕ) := Σ i : Fin q, Option ↥(Ici i)
private abbrev T (q : ℕ) := Option (Edge q ⊕ Edge q ⊕ Edge q)

private def score (x : Fin (q + 1)) : V q → ℚ
  | none => 1
  | some i => if x = i.succ then -1 else 0

private def right (e : Edge q) : V q := e.2.map Subtype.val

private def sites : T q → V q × V q × V q
  | none => (none, none, none)
  | some (.inl e) => (some e.1, right e, none)
  | some (.inr (.inl e)) => (none, some e.1, right e)
  | some (.inr (.inr e)) => (right e, none, some e.1)

private theorem edge_eval (x y : Fin (q + 1)) :
    (∑ e : Edge q, score x (some e.1) * score y (right e)) =
      if y < x then -1 else 0 := by
  rw [Fintype.sum_sigma]
  simp only [right, ← Finset.mul_sum]
  simp only [Fintype.sum_option, Option.map_none, Option.map_some,
    score, ite_mul, zero_mul]
  cases x using Fin.cases with
  | zero => simp [eq_comm, Fin.succ_ne_zero]
  | succ i =>
    simp only [Fin.succ_inj, Finset.sum_ite_eq, mem_univ, if_true]
    cases y using Fin.cases with
    | zero => simp [eq_comm, Fin.succ_ne_zero]
    | succ j =>
      simp only [Fin.succ_inj, Fin.succ_lt_succ_iff]
      rw [Finset.sum_coe_sort (Ici i) (fun a => if j = a then (-1 : ℚ) else 0)]
      by_cases h : i ≤ j
      · simp [h, not_lt_of_ge h]
      · simp [h, lt_of_not_ge h]

private theorem expansion (x y z : Fin (q + 1)) :
    test x y z = ∑ t : T q,
      score x (sites t).1 * (score y (sites t).2.1 * score z (sites t).2.2) := by
  rw [Fintype.sum_option, Fintype.sum_sum_type, Fintype.sum_sum_type]
  simp only [sites, show score x none = 1 from rfl, show score y none = 1 from rfl,
    show score z none = 1 from rfl, one_mul, mul_one]
  rw [edge_eval, edge_eval]
  unfold test
  rw [← edge_eval z x]
  simp only [mul_comm]

private def w : V q → ℕ
  | none => q
  | some _ => 2

private theorem cost (hq : 2 ≤ q) (t : T q) :
    4 * q ≤ w (sites t).1 * (w (sites t).2.1 * w (sites t).2.2) := by
  have hw (i : V q) : 2 ≤ w i := by cases i <;> simp [w, hq]
  have hb (i j : V q) : 4 * q ≤ w i * (w j * q) := by
    rw [← mul_assoc]
    exact Nat.mul_le_mul_right _ (Nat.mul_le_mul (hw i) (hw j))
  rcases t with _ | (e | e | e)
  · exact hb none none
  · exact hb (some e.1) (right e)
  · simpa only [sites, mul_comm, mul_left_comm, mul_assoc, w] using hb (some e.1) (right e)
  · simpa only [sites, mul_comm, mul_left_comm, mul_assoc, w] using hb (some e.1) (right e)

private theorem budget [DecidableEq I] :
    (∑ s : I → V q, ∏ i, w (s i)) ≤ (3 * q) ^ Fintype.card I := by
  rw [← Fintype.prod_sum (fun _ : I => (w (q := q)))]
  have e : ∑ j : V q, w j = 3 * q := by
    rw [Fintype.sum_option]
    simp [w]
    omega
  simp [e]

/-- For three lists of N words on q + 1 letters, N³ ≤ (27 q² / 4)^n
if diagonal triples pass with value one and every mixed triple has a
coordinate with exactly one cyclic descent. -/
theorem descent_bound (hq : 2 ≤ q) (a b c : U → I → Fin (q + 1))
    (live : ∀ u i, test (a u i) (b u i) (c u i) = 1)
    (kill : ∀ u v w, ¬ (u = v ∧ v = w) → ∃ i, test (a u i) (b v i) (c w i) = 0) :
    Fintype.card U ^ 3 * (4 * q) ^ Fintype.card I ≤ ((3 * q) ^ Fintype.card I) ^ 3 := by
  classical
  let f (x : U → I → Fin (q + 1)) (s : I → V q) (u : U) := ∏ i, score (x u i) (s i)
  refine SupportPrices.weight_bound (fun t : I → T q => fun i => (sites (t i)).1)
    (fun t => fun i => (sites (t i)).2.1) (fun t => fun i => (sites (t i)).2.2)
    (f a) (f b) (f c) ?_ _ _ _ budget budget budget ?_
  · intro u v k
    simp only [f, ← Finset.prod_mul_distrib]
    rw [← Fintype.prod_sum (fun i (t : T q) =>
      score (a u i) (sites t).1 * (score (b v i) (sites t).2.1 * score (c k i) (sites t).2.2))]
    simp only [← expansion]
    by_cases e : u = v ∧ v = k
    · obtain ⟨rfl, rfl⟩ := e
      simp [live]
    · obtain ⟨i, hi⟩ := kill u v k e
      rw [if_neg e]
      exact (Finset.prod_eq_zero (mem_univ i) hi).symm
  · intro t
    simp only [← Finset.prod_mul_distrib]
    simpa using Finset.prod_le_prod (s := univ) (fun _ _ => Nat.zero_le (4 * q))
      (fun i _ => cost hq (t i))

private lemma partial_zero (x y z : Fin (q + 1))
    (not_same : ¬ (x = y ∧ y = z))
    (not_distinct : ¬ (x ≠ y ∧ y ≠ z ∧ x ≠ z)) : test x y z = 0 := by
  unfold test
  by_cases xy : x = y
  · subst y
    rcases lt_or_gt_of_ne (show x ≠ z by simp_all) with h | h <;>
      simp [h, not_lt_of_ge h.le]
  by_cases yz : y = z
  · subst z
    rcases lt_or_gt_of_ne xy with h | h <;> simp [h, not_lt_of_ge h.le]
  have xz : x = z := by by_contra h; exact not_distinct ⟨xy, yz, h⟩
  subst z
  rcases lt_or_gt_of_ne xy with h | h <;> simp [h, not_lt_of_ge h.le]

/-- Three-petal sunflower bound for ordered words. -/
theorem sunflower_bound (hq : 2 ≤ q) (F : Finset (I → Fin (q + 1)))
    (free : ∀ x ∈ F, ∀ y ∈ F, ∀ z ∈ F, x ≠ y → y ≠ z → x ≠ z →
      ∃ i, ¬ ((x i = y i ∧ y i = z i) ∨ (x i ≠ y i ∧ y i ≠ z i ∧ x i ≠ z i))) :
    F.card ^ 3 * (4 * q) ^ Fintype.card I ≤ ((3 * q) ^ Fintype.card I) ^ 3 := by
  classical
  rw [← Fintype.card_coe F]
  refine descent_bound hq (fun x : F => x.val) (fun x : F => x.val) (fun x : F => x.val)
    (by simp [test]) ?_
  intro x y z ne
  have change : ¬ ∀ i, x.val i = y.val i ∧ y.val i = z.val i :=
    fun e => ne ⟨Subtype.ext (funext fun i => (e i).1), Subtype.ext (funext fun i => (e i).2)⟩
  obtain ⟨i, hi⟩ := not_forall.mp change
  by_cases dist : x.val i ≠ y.val i ∧ y.val i ≠ z.val i ∧ x.val i ≠ z.val i
  · obtain ⟨j, hj⟩ := free x.val x.property y.val y.property z.val z.property
      (fun e => dist.1 (congrFun e i)) (fun e => dist.2.1 (congrFun e i))
      (fun e => dist.2.2 (congrFun e i))
    exact ⟨j, partial_zero _ _ _ (fun e => hj (.inl e)) (fun e => hj (.inr e))⟩
  · exact ⟨i, partial_zero _ _ _ hi dist⟩

end DescentFilter

#print axioms DescentFilter.descent_bound
#print axioms DescentFilter.sunflower_bound
