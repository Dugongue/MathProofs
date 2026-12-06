import ActualWordLower
import TranslateAverage
import SymbolicSeparation

/-! Crossings in translated rectangles give the lower bound for the actual parabolic words. -/

open Set MeasureTheory
open scoped BigOperators

namespace Manin.SymbolicLower

open Manin.CrossingCount

private theorem qmap_surjective : Function.Surjective qmap := by
  rintro ⟨x, y⟩
  obtain ⟨u, rfl⟩ := QuotientAddGroup.mk_surjective x
  obtain ⟨v, rfl⟩ := QuotientAddGroup.mk_surjective y
  exact ⟨(u, v), rfl⟩

open Classical in
private theorem count_shifted_rectangles (θ : ℝ) (hθ : Irrational θ) (n : ℕ)
    (hn : 0 < n) (D : Set Torus) (hD : Dense D)
    (hsep : ∀ x v x' v' : Circle,
      Manin.ParabolicFourier.word (θ : Circle) n x v =
      Manin.ParabolicFourier.word (θ : Circle) n x' v' → dist x x' < (10 : ℝ) / n)
    (P : Finset Torus)
    (hP : ∀ p ∈ P, ∃ j k : ℕ, j < k ∧ k < n/80 ∧
      OnBoundary 2 (parabolicTarget θ) p j ∧ OnBoundary 2 (parabolicTarget θ) p k)
    (τ : Torus) :
    (P.filter fun p => p-τ ∈ region n).card ≤ (wordSet θ n D).card := by
  classical
  obtain ⟨t, rfl⟩ := qmap_surjective τ
  let Q (r : Fin (n/20)) := P.filter fun p => p-qmap t ∈ box n r
  have hlift (r : Fin (n/20)) (p : ↑(Q r)) : ∃ q ∈ realBox n r t, qmap q = p.val := by
    have hp := (Finset.mem_filter.mp p.property).2
    change p.val ∈ {u : Torus | u - qmap t ∈ box n r} at hp
    rw [← image_realBox n r t] at hp
    exact hp
  let f (r : Fin (n/20)) : ↑(Q r) ↪ ℝ × ℝ :=
    ⟨fun p => (hlift r p).choose,
      fun p q he => Subtype.ext ((hlift r p).choose_spec.2.symm.trans
        ((congrArg qmap he).trans (hlift r q).choose_spec.2))⟩
  let L (r : Fin (n/20)) := (Finset.univ : Finset ↑(Q r)).map (f r)
  have cardL (r : Fin (n/20)) : (L r).card = (Q r).card := by
    simp [L]
  have hL (r : Fin (n/20)) (p : ℝ × ℝ) (hp : p ∈ L r) :
      p ∈ realBox n r t ∧ ∃ j k : ℕ, j < k ∧ k < n/80 ∧
        OnBoundary 2 (parabolicTarget θ) (qmap p) j ∧
        OnBoundary 2 (parabolicTarget θ) (qmap p) k := by
    obtain ⟨q, _, rfl⟩ := Finset.mem_map.mp hp
    exact ⟨(hlift r q).choose_spec.1,
      (hlift r q).choose_spec.2.symm ▸ hP q.val (Finset.mem_filter.mp q.property).1⟩
  let code (p : ℝ × ℝ) := Manin.ParabolicFourier.word (θ : Circle) n (qmap p).1 (qmap p).2
  have hwords : (∑ r, (L r).card) ≤ (wordSet θ n D).card := by
    apply SymbolicCrossing.separated_crossing_embeddings_card
      (fun r => realBox n r t) L (wordSet θ n D) (fun _ => code)
    · intro r
      obtain ⟨e, he⟩ := box_word_embedding θ hθ n hn r t (L r) D hD (hL r)
      exact ⟨e, fun p => by
        obtain ⟨q, hq, _, h⟩ := he p
        exact ⟨q, hq, h⟩⟩
    · intro r s p q hp hq he
      by_contra hne
      have hpr : qmap p - qmap t ∈ box n r :=
        show qmap p ∈ {u | u - qmap t ∈ box n r} by
          rw [← image_realBox]
          exact ⟨p, hp, rfl⟩
      have hqs : qmap q - qmap t ∈ box n s :=
        show qmap q ∈ {u | u - qmap t ∈ box n s} by
          rw [← image_realBox]
          exact ⟨q, hq, rfl⟩
      have hd := boxes_separated n hn hne hpr hqs
      change (19 : ℝ) / n ≤ dist ((qmap p).1-(qmap t).1) ((qmap q).1-(qmap t).1) at hd
      rw [dist_sub_right] at hd
      have hclose := hsep (qmap p).1 (qmap p).2 (qmap q).1 (qmap q).2 he
      exact (not_lt_of_ge hd) (hclose.trans (by
        apply div_lt_div_of_pos_right (by norm_num)
        exact_mod_cast hn))
  have hcount : P.filter (fun p => p-qmap t ∈ region n) = Finset.univ.biUnion Q := by
    ext p
    simp only [Finset.mem_filter, Finset.mem_biUnion, Finset.mem_univ, true_and, Q]
    simp only [region, mem_iUnion, exists_and_left]
  calc
    _ = (Finset.univ.biUnion Q).card := congrArg Finset.card hcount
    _ ≤ ∑ r, (Q r).card := Finset.card_biUnion_le
    _ ≤ _ := by simpa only [cardL] using hwords

/-- The cubic lower bound applies even if witnesses are restricted to any
dense subset of the normalized torus. -/
theorem wordSet_card_cubic (θ : ℝ) (hθ : Irrational θ) (D : Set Torus) (hD : Dense D) :
    ∃ N : ℕ, ∀ n ≥ N,
      (n : ℝ)^3 / (25*6*160^3) ≤ ((wordSet θ n D).card : ℝ) := by
  classical
  obtain ⟨N, hN⟩ := Manin.SquareWave.eventual_word_separation θ hθ
  refine ⟨max 240 N, fun n hn => ?_⟩
  have hn240 : 240 ≤ n := (le_max_left _ _).trans hn
  have hn0 : 0 < n := by omega
  have hcard := card_parabolicCrossings hθ 2 (n/80) (by decide)
  let K := Crossings 2 (n/80) (parabolicTarget θ)
  have hpos : 0 < (n/80+1).choose 3 := Nat.choose_pos (by omega)
  let : Finite K := Nat.finite_of_card_ne_zero (by
    change Nat.card (Crossings 2 (n/80) (parabolicTarget θ)) ≠ 0
    rw [hcard]
    omega)
  let : Fintype K := Fintype.ofFinite K
  let emb : K ↪ Torus := ⟨Subtype.val, Subtype.val_injective⟩
  let P := (Finset.univ : Finset K).map emb
  have hP (p : Torus) (hp : p ∈ P) : ∃ j k : ℕ, j < k ∧ k < n/80 ∧
      OnBoundary 2 (parabolicTarget θ) p j ∧ OnBoundary 2 (parabolicTarget θ) p k := by
    obtain ⟨q, _, rfl⟩ := Finset.mem_map.mp hp
    exact q.property
  have hPc : P.card = 4*(n/80+1).choose 3 := by
    simpa only [P, Finset.card_map, Finset.card_univ, ← Nat.card_eq_fintype_card] using hcard
  let counts (τ : Torus) (_ : Fin 1) := (P.filter fun p => p-τ ∈ region n).card
  have sch (τ : Torus) : (∑ r : Fin 1, counts τ r) = (P.filter fun p => p-τ ∈ region n).card := by
    simp [counts]
  have hc := SymbolicCrossing.torus_word_card_bound torusMeasure P (region n)
    (isOpen_region n).measurableSet (fun p τ => p-τ)
    (fun p _ => torusMeasure_sub_left p) (wordSet θ n D) counts
    (Filter.Eventually.of_forall fun τ => by rw [sch])
    (Filter.Eventually.of_forall fun τ => by
      rw [sch]
      exact count_shifted_rectangles θ hθ n hn0 D hD (hN n ((le_max_right _ _).trans hn)) P hP τ)
    n hPc (measure_region n hn0)
  exact (SymbolicCrossing.torus_factor_cubic n hn240).trans hc

end Manin.SymbolicLower
