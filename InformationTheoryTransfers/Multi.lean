import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Nested layer prices on unequal parallel links

For independent pipes of capacities `1 / r i`, measure a receiver's charge
in units of its entire pipe. A layer on S has reward w S per bit, so its
covering constraint is ∑ i ∈ S, r i * p S i ≥ w S. On a chain of nested
sets each receiver can spend its pipe at any layer before it leaves.

The finite game below even lets each departing receiver choose any superset
of the current set. The exact minimax value survives this relaxation.
The proof uses marginal prices and a deletion order biased by inverse capacity.
The unit reward specializes to the unweighted sum in the nested model of
the information-theory project, “How much private broadcast capacity can
a fixed Marton construction recover?”, section 6.4. No channel coding theorem
or reduction of general broadcast channels to parallel pipes is assumed.
-/

namespace CapacityTransfer
open Finset
noncomputable section
variable {ι : Type*} [DecidableEq ι]

def marginal (v : Finset ι → ℝ) (i : ι) (s : Finset ι) : ℝ :=
  v s - v (s.erase i)

def load (r : ι → ℝ) (v : Finset ι → ℝ) (s : Finset ι) : ℝ :=
  ∑ i ∈ s, r i * marginal v i s

def value (r : ι → ℝ) (w : Finset ι → ℝ) (s : Finset ι) : ℝ :=
  (w s + ∑ i ∈ s, if _h : i ∈ s then r i * value r w (s.erase i) else 0) /
    ∑ i ∈ s, r i
termination_by s.card
decreasing_by exact card_erase_lt_of_mem _h

variable {r : ι → ℝ} {w : Finset ι → ℝ}

@[simp] theorem value_empty : value r w ∅ = 0 := by
  rw [value]
  simp

theorem balance (hr : ∀ i, 0 < r i) (hw : w ∅ = 0) :
    load r (value r w) = w := by
  funext s
  rcases s.eq_empty_or_nonempty with h | h
  · subst s
    simp [load, hw]
  have hpos : 0 < ∑ i ∈ s, r i := sum_pos (fun i _ => hr i) h
  have hv : value r w s = (w s + ∑ i ∈ s, r i * value r w (s.erase i)) /
      ∑ i ∈ s, r i := by
    rw [value]
    congr 2
    exact sum_congr rfl fun i hi => dif_pos hi
  simp only [load, marginal, mul_sub, sum_sub_distrib, ← sum_mul]
  linarith [(eq_div_iff hpos.ne').mp hv]

theorem commute (r : ι → ℝ) (v : Finset ι → ℝ) (i : ι) :
    load r (marginal v i) = marginal (load r v) i := by
  funext s
  dsimp only [load, marginal]
  rw [sum_erase s (f := fun j => r j * (v (s.erase i) - v ((s.erase i).erase j)))
    (a := i) (by simp), ← sum_sub_distrib]
  refine sum_congr rfl fun j _ => ?_
  rw [erase_right_comm (a := j) (b := i)]
  ring

theorem compare (hr : ∀ i, 0 < r i) {u v : Finset ι → ℝ} (h₀ : u ∅ ≤ v ∅)
    (h : ∀ s, load r u s ≤ load r v s) (s : Finset ι) : u s ≤ v s := by
  induction s using Finset.eraseInduction with
  | _ s ih =>
    rcases s.eq_empty_or_nonempty with he | he
    · exact he.symm ▸ h₀
    by_contra! hlt
    apply (h s).not_gt
    refine sum_lt_sum_of_nonempty he fun i hi => mul_lt_mul_of_pos_left ?_ (hr i)
    unfold marginal
    linarith [ih i hi]

def Diminishing (v : Finset ι → ℝ) : Prop :=
  ∀ i j, i ≠ j → ∀ s, marginal (marginal v i) j s ≤ 0

theorem marginal_mono {v : Finset ι → ℝ} (hd : Diminishing v)
    {i : ι} {s t : Finset ι} (hi : i ∈ s) (hst : s ⊆ t) :
    marginal v i t ≤ marginal v i s := by
  induction t using Finset.eraseInduction with
  | _ t ih =>
    by_cases ht : t ⊆ s
    · exact le_of_eq (congrArg _ (Subset.antisymm ht hst))
    obtain ⟨j,hj,hjs⟩ := Finset.exists_of_ssubset ⟨hst,ht⟩
    have hij : i ≠ j := by rintro rfl; exact hjs hi
    apply (sub_nonpos.mp (hd i j hij t)).trans
    apply ih j hj
    intro k hk
    exact mem_erase.mpr ⟨fun he => hjs (he ▸ hk), hst hk⟩

theorem inheritance (hr : ∀ i, 0 < r i) (hw : w ∅ = 0)
    (hm : Monotone w) (hd : Diminishing w) :
    (∀ i s, 0 ≤ marginal (value r w) i s) ∧ Diminishing (value r w) := by
  constructor
  · intro i
    apply compare (u := fun _ => 0) hr
    · simp [marginal]
    intro s
    rw [commute, balance hr hw]
    simpa [load, marginal] using sub_nonneg.mpr (hm (erase_subset i s))
  · intro i j hij
    apply compare (v := fun _ => 0) hr
    · simp [marginal]
    intro s
    rw [commute, commute, balance hr hw]
    simpa [load, marginal] using hd i j hij s

def Covers (r : ι → ℝ) (w : Finset ι → ℝ) (p : Finset ι → ι → ℝ) : Prop :=
  (∀ s i, 0 ≤ p s i) ∧ ∀ s, w s ≤ ∑ i ∈ s, r i * p s i

inductive Branch (p : Finset ι → ι → ℝ) (root : Finset ι) : Finset ι → ℝ → Prop
  | empty : Branch p root ∅ 0
  | step {s t : Finset ι} {i : ι} {x : ℝ} (hi : i ∈ s) (hst : s ⊆ t)
      (ht : t ⊆ root) (tail : Branch p root (s.erase i) x) :
      Branch p root s (p t i + x)

theorem best_response (hr : ∀ i, 0 < r i) (hw : w ∅ = 0)
    {p : Finset ι → ι → ℝ} (hp : Covers r w p) (root s : Finset ι) (hs : s ⊆ root) :
    ∃ x, Branch p root s x ∧ value r w s ≤ x := by
  induction s using Finset.eraseInduction with
  | _ s ih =>
    rcases s.eq_empty_or_nonempty with he | he
    · subst s
      exact ⟨0, .empty, by simp⟩
    have h : ∑ i ∈ s, r i * marginal (value r w) i s ≤ ∑ i ∈ s, r i * p s i :=
      (congrFun (balance hr hw) s).le.trans (hp.2 s)
    obtain ⟨i,hi,hp'⟩ := exists_le_of_sum_le he h
    have hm := le_of_mul_le_mul_left hp' (hr i)
    obtain ⟨x,hx,hv⟩ := ih i hi ((erase_subset i s).trans hs)
    refine ⟨_, .step hi (Subset.refl s) hs hx, ?_⟩
    unfold marginal at hm
    linarith

/-- The least uniform bound over all layer prices and all deletion orders.
The lower proof uses only prices of the current set, so the answer also holds
if each charge must be spent precisely at departure. -/
theorem nested_minimax (hr : ∀ i, 0 < r i) (hw : w ∅ = 0)
    (hm : Monotone w) (hd : Diminishing w) (root : Finset ι) :
    IsLeast {b : ℝ | ∃ p, Covers r w p ∧ ∀ x, Branch p root root x → x ≤ b}
      (value r w root) := by
  obtain ⟨hn,hv⟩ := inheritance hr hw hm hd
  let p := fun s i => marginal (value r w) i s
  constructor
  · refine ⟨p, ⟨fun s i => hn i s, fun s => (congrFun (balance hr hw) s).ge⟩, ?_⟩
    have h : ∀ s x, Branch p root s x → x ≤ value r w s := by
      intro s x hb
      induction hb with
      | empty => simp
      | step hi hst _ _ ih =>
        have ht := marginal_mono hv hi hst
        dsimp only [p, marginal] at ht ⊢
        linarith
    exact h root
  · rintro b ⟨p',hp',hb⟩
    obtain ⟨x,hx,hv'⟩ := best_response hr hw hp' root root (Subset.refl _)
    exact hv'.trans (hb x hx)

end
end CapacityTransfer
