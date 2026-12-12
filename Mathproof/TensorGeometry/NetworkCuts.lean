import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Tactic.Linarith

/-!
# Separating line placements of shared labels

For a bit shared by a nonempty finite set of sites on a line, the mean-width
formula of OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*,
gives the length of its span. A signed weight can account for the difference
between two products of independent labels. No linear combination of tensors
is being priced here.

We prove an exact cut integral, including a separating threshold for every
negative price difference. The vertex type can be infinite.
-/

namespace TensorGeometry.Cuts

open MeasureTheory Finset Set

section
variable {V E : Type} [Fintype E]

noncomputable def line (s : E → Finset V) (h : ∀ e, (s e).Nonempty)
    (w : E → ℝ) (x : V → ℝ) : ℝ :=
  ∑ e, w e * ((s e).sup' (h e) x - (s e).inf' (h e) x)

def crosses (s : Finset V) (A : Set V) : Prop :=
  (∃ i ∈ s, i ∈ A) ∧ (∃ j ∈ s, j ∉ A)

noncomputable def cut (s : E → Finset V) (w : E → ℝ) (A : Set V) : ℝ := by
  classical
  exact ∑ e, if crosses (s e) A then w e else 0

end

section
variable {V E : Type} [Fintype E] (s : E → Finset V)
  (h : ∀ e, (s e).Nonempty) (w : E → ℝ)

lemma cut_binary (A : Set V) :
    cut s w A = line s h w (A.indicator (fun _ => 1)) := by
  classical
  let x : V → ℝ := A.indicator (fun _ => 1)
  unfold cut line
  apply Finset.sum_congr rfl
  intro e _
  obtain ⟨i,hi,hmax⟩ := Finset.exists_mem_eq_sup' (h e) x
  obtain ⟨j,hj,hmin⟩ := Finset.exists_mem_eq_inf' (h e) x
  change (if crosses (s e) A then w e else 0) =
    w e * ((s e).sup' (h e) x - (s e).inf' (h e) x)
  rw [hmax, hmin]
  have mono (k : V) (hk : k ∈ s e) : x j ≤ x k ∧ x k ≤ x i := by
    rw [← hmax, ← hmin]
    exact ⟨Finset.inf'_le x hk, Finset.le_sup' x hk⟩
  split
  · rename_i hc
    obtain ⟨⟨a,ha,ha'⟩,⟨b,hb,hb'⟩⟩ := hc
    have h1 := (mono a ha).2
    have h0 := (mono b hb).1
    have hi' : i ∈ A := by
      by_contra hn
      simp [x, ha', hn] at h1
      exact one_pos.not_ge h1
    have hj' : j ∉ A := by
      intro hin
      simp [x, hb', hin] at h0
      exact one_pos.not_ge h0
    simp [x, hi', hj']
  · rename_i hc
    have he : i ∈ A ↔ j ∈ A :=
      ⟨fun ha => by_contra fun hb => hc ⟨⟨i,hi,ha⟩,⟨j,hj,hb⟩⟩,
       fun ha => by_contra fun hb => hc ⟨⟨j,hj,ha⟩,⟨i,hi,hb⟩⟩⟩
    simp [x, Set.indicator, he]

lemma coarea (x : V → ℝ) :
    line s h w x = ∫ t : ℝ, cut s w {v | t ≤ x v} := by
  classical
  let J (e : E) := Set.Ioc ((s e).inf' (h e) x) ((s e).sup' (h e) x)
  have hc (e : E) (t : ℝ) : crosses (s e) {v | t ≤ x v} ↔ t ∈ J e := by
    constructor
    · rintro ⟨⟨i,hi,hi'⟩, ⟨j,hj,hj'⟩⟩
      exact ⟨lt_of_le_of_lt (Finset.inf'_le x hj) (lt_of_not_ge hj'),
        le_trans hi' (Finset.le_sup' x hi)⟩
    · rintro ⟨ht,ht'⟩
      obtain ⟨i,hi,hmax⟩ := Finset.exists_mem_eq_sup' (h e) x
      obtain ⟨j,hj,hmin⟩ := Finset.exists_mem_eq_inf' (h e) x
      exact ⟨⟨i,hi,ht'.trans_eq hmax⟩,⟨j,hj,not_le.mpr (hmin.symm.trans_lt ht)⟩⟩
  have hf : (fun t : ℝ => cut s w {v | t ≤ x v}) =
      fun t => ∑ e, (J e).indicator (fun _ => w e) t := by
    funext t
    unfold cut
    exact Finset.sum_congr rfl fun e _ => by simp only [Set.indicator, hc]
  rw [hf, integral_finsetSum]
  · unfold line
    apply Finset.sum_congr rfl
    intro e _
    obtain ⟨i,hi⟩ := h e
    unfold J
    rw [integral_indicator_const _ measurableSet_Ioc,
      Real.volume_real_Ioc_of_le ((Finset.inf'_le x hi).trans (Finset.le_sup' x hi)),
      smul_eq_mul, mul_comm]
  · intro e _
    exact (integrable_indicator_iff measurableSet_Ioc).mpr (integrableOn_const measure_Ioc_lt_top.ne)

end

theorem optimal {V E : Type} [Fintype E] (s : E → Finset V)
    (h : ∀ e, (s e).Nonempty) (w : E → ℝ) :
    ((∀ x, 0 ≤ line s h w x) ↔ (∀ A, 0 ≤ cut s w A)) ∧
    ∀ x, line s h w x = (∫ t : ℝ, cut s w {v | t ≤ x v}) ∧
      (line s h w x < 0 → ∃ t : ℝ, cut s w {v | t ≤ x v} < 0) := by
  constructor
  · constructor
    · intro hl A
      rw [cut_binary s h]
      exact hl _
    · intro hc x
      rw [coarea]
      exact integral_nonneg fun _ => hc _
  · intro x
    refine ⟨coarea s h w x, ?_⟩
    intro hx
    by_contra! hn
    rw [coarea] at hx
    exact hx.not_ge (integral_nonneg hn)

end TensorGeometry.Cuts
