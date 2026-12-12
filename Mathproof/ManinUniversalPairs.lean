import Mathproof.DegreeSynthesisTwoMarks
import Mathproof.ManinMarkedPrediction
import Mathproof.ManinUniversalLine

/-!
# Simultaneous coding on pairs of fixed marks

One cone works for all uniformly enumerable families. Each row is read
on infinitely many pairwise disjoint affine progressions. Given a finite
set of marks, every sufficiently late copy works from its first input
at every distinct pair in that set. The cutoff is uniform in the row.

The exceptional integral solutions for a pair of marks have bounded
indices. Choosing the copy index large puts its entire progression
above those exceptions, without changing the cone or the marks.
-/

namespace ManinBilinear.MarkedPrediction

open FixedMachine FixedImage FixedMarks

def bound (i j : ℤ) := (i+j).natAbs + ((4+(i-j)^2)^3).natAbs + 1

theorem outside {i j : ℤ} {n : ℕ} (h : bound i j ≤ n) :
    ¬ (2*(n : ℤ)-i-j)^2 ∣ (4+(i-j)^2)^3 := by
  intro hd
  have hp : 0 < (4+(i-j)^2)^3 := by positivity
  have he := Int.le_of_dvd hp hd
  unfold bound at h
  have hx : (4+(i-j)^2)^3 < 2*(n : ℤ)-i-j := by omega
  have hy : 1 ≤ 2*(n : ℤ)-i-j := by omega
  nlinarith

theorem universal_pairs :
    ∃ G : Program,
      (∀ i j : ℤ, i ≠ j → ∀ n : ℕ, locallyExact G {i,j} n) ∧
      ∀ R : ℕ × ℕ → Prop, REPred R →
        ∃ f : ℕ × ℕ → ℕ, Primrec f ∧ Function.Injective f ∧
          (∀ u v n m, slot (f u) n = slot (f v) m → u = v ∧ n = m) ∧
          ∀ S : Finset ℤ, ∃ K : ℕ, ∀ row k : ℕ, K ≤ k → ∀ n : ℕ,
            ∀ i ∈ S, ∀ j ∈ S, i ≠ j →
              (realized G {i,j} (slot (f (row,k)) n) ↔ R (row,n)) := by
  obtain ⟨G,hG⟩ := two_fixed_marks U_re
  refine ⟨G,?_,?_⟩
  · intro i j hij n
    obtain ⟨X,hX,hc⟩ := (hG i j hij n).1
    refine ⟨X,fun m hm => ⟨?_,(hX m hm).2.2⟩,hc⟩
    intro r hr
    rcases Set.mem_insert_iff.mp hr with rfl | h
    · exact (hX m hm).1
    · rw [Set.mem_singleton_iff.mp h]
      exact (hX m hm).2.1
  intro R h
  obtain ⟨f,hf,hinj,hbig,hread⟩ := parallel h
  refine ⟨f,hf,hinj,fun _ _ _ _ he => ⟨hinj (slot_eq he).1,(slot_eq he).2⟩,?_⟩
  intro S
  let K := S.sup fun i => S.sup (bound i)
  refine ⟨K,?_⟩
  intro row k hk n i hi j hj hij
  have hK : bound i j ≤ K :=
    (Finset.le_sup (f := bound i) hj).trans (Finset.le_sup (f := fun a => S.sup (bound a)) hi)
  let a := slot (f (row,k)) n
  have ha : bound i j ≤ a := by
    have he : k < f (row,k) := lt_of_le_of_lt (Nat.le_add_left k row) (hbig row k)
    have hp := Nat.lt_two_pow_self (n := f (row,k))
    exact (hK.trans hk).trans ((he.trans hp).le.trans (Nat.le_mul_of_pos_right _ (by omega)))
  have eq := (hG i j hij a).2
  rw [hread row k n]
  change realized G {i,j} a ↔ U a
  refine Iff.trans ?_ (eq.trans (or_iff_left (fun h => outside ha h.1)))
  constructor
  · rintro ⟨x,hx,hm⟩
    exact ⟨x,hx,hm i (by simp),hm j (by simp)⟩
  · rintro ⟨x,hx,hi',hj'⟩
    refine ⟨x,hx,?_⟩
    intro r hr
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hr
    rcases hr with rfl|rfl
    · exact hi'
    · exact hj'

end ManinBilinear.MarkedPrediction
