import Mathproof.ManinSquareBlocks
import Mathlib.Data.Fintype.Powerset

/-!
# Finite Boolean observations on a fixed quadratic image

The truth-table question of Allender, Buhrman and Koucký, as treated in
kolinhuang0427/open-math-results at revision
313fcff443d5470f67193aefae7e4f8baecf1ca0,
targets/allender-tr04-044-dtt-rc-decidable, motivates studying Boolean
combinations of membership questions about nearby target values.

There is one integral quadratic image for which every Boolean observation
of consecutive target values is recursively enumerable exactly when its
truth table is monotone. This holds at every positive sampling stride.
-/

namespace ManinBilinear.SquareBlocks

open FixedMachine FixedImage

section Closure

variable {A I : Type} [Primcodable A] {P Q : A → Prop}

private theorem constant_re (p : Prop) : REPred fun _ : A => p :=
  Partrec.const' (Part.assert p fun _ => Part.some ())

private theorem meet_re (h : REPred P) (k : REPred Q) :
    REPred fun x => P x ∧ Q x := by
  unfold REPred at h k ⊢
  refine (Partrec.bind h (Partrec.comp k (Computable.fst (β := Unit))).to₂).of_eq ?_
  intro x
  apply Part.ext
  rintro ⟨⟩
  simp [Part.mem_bind_iff, Part.mem_assert_iff]

private theorem join_re (h : REPred P) (k : REPred Q) :
    REPred fun x => P x ∨ Q x := by
  unfold REPred at h k ⊢
  obtain ⟨f,hf,he⟩ := Partrec.merge h k (fun _ _ _ _ _ => Subsingleton.elim _ _)
  refine hf.of_eq fun x => Part.ext fun y => ?_
  cases y
  rw [he]
  simp [Part.mem_assert_iff]

private theorem any_re (s : Finset I) (R : I → A → Prop) (h : ∀ i, REPred (R i)) :
    REPred fun x => ∃ i ∈ s, R i x := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using (constant_re (A := A) False)
  | @insert i s hi ih =>
    exact (join_re (h i) ih).of_eq fun x => by simp

private theorem all_re (s : Finset I) (R : I → A → Prop) (h : ∀ i, REPred (R i)) :
    REPred fun x => ∀ i ∈ s, R i x := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using (constant_re (A := A) True)
  | @insert i s hi ih =>
    exact (meet_re (h i) ih).of_eq fun x => by simp

private theorem monotone_re [Fintype I] (R : I → A → Prop) (h : ∀ i, REPred (R i))
    {Φ : (I → Prop) → Prop} (hΦ : Monotone Φ) :
    REPred fun x => Φ (fun i => R i x) := by
  classical
  have ht := any_re (Finset.univ : Finset (Finset I))
    (fun s x => Φ (fun i => i ∈ s) ∧ ∀ i ∈ s, R i x)
    (fun s => meet_re (constant_re _) (all_re s R h))
  refine ht.of_eq fun x => ⟨?_,?_⟩
  · rintro ⟨s,_,hs,hR⟩
    exact hΦ (show (fun i => i ∈ s) ≤ (fun i => R i x) from hR) hs
  · intro hx
    refine ⟨Finset.univ.filter (fun i => R i x),Finset.mem_univ _,?_,?_⟩
    · simpa using hx
    · simp

end Closure

def window (H : ℕ → Prop) (m w a : ℕ) (i : Fin w) : Prop := H (m*a + i.val)

/-- A single primitive recursive, injective sequence switches from a lower
word P to an upper word Q according to a universal enumerable predicate. -/
theorem switch {m w : ℕ} (hm : 0 < m) {P Q : Fin w → Prop} (hPQ : P ≤ Q) :
    ∃ f : ℕ → ℕ, Primrec f ∧ Function.Injective f ∧
      ∀ n, (U n → window V m w (f n) = Q) ∧ (¬U n → window V m w (f n) = P) := by
  let R (z : ℕ × ℕ) := ∃ i ∈ (Finset.univ : Finset (Fin w)),
    z.1 = i.val ∧ (P i ∨ (Q i ∧ U z.2))
  have hR : REPred R := by
    refine any_re Finset.univ
      (fun i (z : ℕ × ℕ) => z.1 = (i : Fin w).val ∧ (P i ∨ (Q i ∧ U z.2))) ?_
    intro i
    have he : PrimrecPred (fun z : ℕ × ℕ => z.1 = i.val) :=
      Primrec.eq.comp Primrec.fst (Primrec.const i.val)
    have hu : REPred (fun z : ℕ × ℕ => U z.2) := Partrec.comp U_re Computable.snd
    exact meet_re he.computablePred.to_re (join_re (constant_re _) (meet_re (constant_re _) hu))
  have hw := Nat.le_mul_of_pos_left (w+1) hm
  obtain ⟨b,hb,hmb,h⟩ := blocks (m*(w+1)) (by omega) hR
  have hd : m ∣ b := dvd_trans (dvd_mul_right m _) hmb
  let f := fun n : ℕ => (b*(2*n+1))^2 / m
  have hf (n : ℕ) : m * f n = (b*(2*n+1))^2 := by
    apply Nat.mul_div_cancel'
    rw [pow_two]
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left hd _) _
  refine ⟨f,?_,?_,?_⟩
  · exact Primrec.nat_div.comp (Primrec.nat_pow.comp (Primrec.nat_mul.comp
      (Primrec.const b) (Primrec.nat_add.comp (Primrec.nat_mul.comp
        (Primrec.const 2) Primrec.id) (Primrec.const 1))) (Primrec.const 2)) (Primrec.const m)
  · intro i j hij
    have he := congrArg Nat.sqrt ((hf i).symm.trans
      ((congrArg (fun t => m*t) hij).trans (hf j)))
    rw [Nat.sqrt_eq', Nat.sqrt_eq'] at he
    have := Nat.eq_of_mul_eq_mul_left hb he
    omega
  · intro n
    have hs (i : Fin w) : window V m w (f n) i ↔ P i ∨ (Q i ∧ U n) := by
      unfold window
      rw [hf, h n i.val (by omega)]
      constructor
      · rintro ⟨j,_,he,hj⟩
        have hij : i = j := Fin.ext he
        subst j
        exact hj
      · exact fun hi => ⟨i,Finset.mem_univ _,rfl,hi⟩
    constructor
    · intro hu
      funext i
      apply propext
      rw [hs]
      exact ⟨fun h => h.elim (hPQ i) And.left, fun h => Or.inr ⟨h,hu⟩⟩
    · intro hu
      funext i
      apply propext
      rw [hs]
      simp [hu]

/-- A single upward change makes the observation one-one hard for all
enumerable predicates, regardless of its behavior on other words. -/
theorem rise {m w : ℕ} (hm : 0 < m) {Φ : (Fin w → Prop) → Prop}
    {P Q : Fin w → Prop} (hPQ : P ≤ Q) (hP : ¬Φ P) (hQ : Φ Q) :
    U ≤₁ (fun a => Φ (window V m w a)) := by
  obtain ⟨f,hf,hi,h⟩ := switch hm hPQ
  refine ⟨f,hf.to_comp,hi,fun n => ?_⟩
  change U n ↔ Φ (window V m w (f n))
  constructor
  · intro hn
    rw [(h n).1 hn]
    exact hQ
  · intro hx
    by_contra hn
    rw [(h n).2 hn] at hx
    exact hP hx

theorem window_re {m w : ℕ} (hm : 0 < m) (Φ : (Fin w → Prop) → Prop) :
    REPred (fun a => Φ (window V m w a)) ↔ Monotone Φ := by
  constructor
  · intro h P Q hPQ hP
    by_contra hQ
    obtain ⟨f,hf,_,hs⟩ := switch hm hPQ
    have hh : REPred (fun n => Φ (window V m w (f n))) := Partrec.comp h hf.to_comp
    have hu : REPred (fun n => ¬U n) := by
      refine hh.of_eq fun n => ?_
      by_cases hn : U n
      · rw [(hs n).1 hn]
        simp [hQ,hn]
      · rw [(hs n).2 hn]
        simp [hP,hn]
    exact U_undecidable (ComputablePred.computable_iff_re_compl_re'.mpr ⟨U_re,hu⟩)
  · intro hΦ
    refine monotone_re (fun (i : Fin w) (a : ℕ) => V (m*a + i.val)) ?_ hΦ
    intro i
    exact Partrec.comp V_re (Primrec.nat_add.comp (Primrec.nat_mul.comp
      (Primrec.const m) Primrec.id) (Primrec.const i.val)).to_comp

theorem window_core {m w : ℕ} (hm : 0 < m) (Φ : (Fin w → Prop) → Prop) :
    REPred (fun a => ¬Φ (window V m w a)) ↔ Antitone Φ := by
  rw [window_re hm (fun p => ¬Φ p)]
  constructor
  · intro h P Q hPQ hQ
    by_contra hP
    exact h hPQ hP hQ
  · exact fun h _ _ hPQ hP hQ => hP (h hPQ hQ)

theorem window_decidable {m w : ℕ} (hm : 0 < m) (Φ : (Fin w → Prop) → Prop) :
    ComputablePred (fun a => Φ (window V m w a)) ↔ ∀ P Q, Φ P ↔ Φ Q := by
  rw [ComputablePred.computable_iff_re_compl_re',window_re hm Φ,window_core hm Φ]
  constructor
  · rintro ⟨hp,hn⟩ P Q
    have he (S : Fin w → Prop) : Φ ⊥ ↔ Φ S := ⟨hp bot_le, hn bot_le⟩
    exact (he P).symm.trans (he Q)
  · intro h
    exact ⟨fun P Q _ => (h P Q).mp, fun P Q _ => (h P Q).mpr⟩

/-- This classification holds for the same quadratic map at all strides,
widths and truth tables, including width zero and constant tables. -/
theorem fixed_observations :
    ∃ G : Program,
      (∀ k : ℤ, 2 ≤ k → ∀ y : Rows G, ∃ x, form G x x = (k,y)) ∧
      ∀ m w : ℕ, 0 < m → ∀ Φ : (Fin w → Prop) → Prop,
        (REPred (fun a => Φ (window (Hit G) m w a)) ↔ Monotone Φ) ∧
        (REPred (fun a => ¬Φ (window (Hit G) m w a)) ↔ Antitone Φ) ∧
        (ComputablePred (fun a => Φ (window (Hit G) m w a)) ↔ ∀ P Q, Φ P ↔ Φ Q) ∧
        ∀ P Q, P ≤ Q → ¬Φ P → Φ Q → U ≤₁ (fun a => Φ (window (Hit G) m w a)) := by
  obtain ⟨G,hf,hg,_⟩ := universal_line V_re
  have he : Hit G = V := funext fun a => propext (hg a)
  refine ⟨G,hf,fun m w hm Φ => ?_⟩
  rw [he]
  exact ⟨window_re hm Φ, window_core hm Φ, window_decidable hm Φ,
    fun _ _ hpq hp hq => rise hm hpq hp hq⟩

end ManinBilinear.SquareBlocks
