import TorusRectangles
import CrossingWords
import ParabolicCrossings
import ParabolicFourierSeparation
import TranslateAverage

open Set MeasureTheory
open scoped BigOperators

namespace Manin.SymbolicLower

open Manin.CrossingCount Manin.ParabolicFourier

def raw (θ : ℝ) (p : ℝ × ℝ) (k : ℕ) : ℝ :=
  p.2 + (k : ℝ) * p.1 + (k : ℝ)^2 * θ

lemma phase_lift (θ : ℝ) (p : ℝ × ℝ) (k : ℕ) :
    phase (θ : Circle) (qmap p).1 (qmap p).2 k = (raw θ p k : Circle) := by
  unfold phase qmap raw
  rw [AddCircle.coe_add, AddCircle.coe_add, ← AddCircle.coe_nsmul, ← AddCircle.coe_nsmul]
  push_cast
  simp only [nsmul_eq_mul, Nat.cast_pow]

lemma boundary_lift (θ : ℝ) (p : ℝ × ℝ) (k : ℕ) :
    OnBoundary 2 (parabolicTarget θ) (qmap p) k ↔ ∃ z : ℤ, raw θ p k = (z : ℝ) / 2 := by
  change 2 • (p.2 : Circle) + (2*k) • (p.1 : Circle) =
    ((-(2 * (k : ℝ)^2 * θ) : ℝ) : Circle) ↔ _
  rw [← sub_eq_zero, ← AddCircle.coe_nsmul, ← AddCircle.coe_nsmul, ← AddCircle.coe_add,
    ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff]
  simp only [nsmul_eq_mul, Nat.cast_mul, Nat.cast_ofNat, zsmul_eq_mul, mul_one]
  constructor
  · rintro ⟨z,hz⟩
    exact ⟨z, by unfold raw; linear_combination -hz/2⟩
  · rintro ⟨z,hz⟩
    exact ⟨z, by unfold raw at hz; linear_combination -2*hz⟩

def readBool (b : Bool) : ℤ := if b then 1 else 0

/-- The canonical half-open coding bit equals the parity of the doubled lifted floor. -/
theorem codingBit_lift (x : ℝ) :
    readBool (codingBit (x : Circle)) = ⌊2*x⌋ % 2 := by
  have hRep : (AddCircle.equivIco (1 : ℝ) 0 (x : Circle)).val = Int.fract x := by
    simp [AddCircle.coe_equivIco_mk_apply]
  have he : 2*x = 2*Int.fract x + ((2*⌊x⌋ : ℤ) : ℝ) := by
    push_cast
    unfold Int.fract
    ring
  rw [he, Int.floor_add_intCast]
  have hpar : (⌊2*Int.fract x⌋ + 2*⌊x⌋) % 2 = ⌊2*Int.fract x⌋ % 2 := by omega
  rw [hpar]
  unfold codingBit readBool
  rw [hRep]
  have hlo := Int.fract_nonneg x
  have hhi := Int.fract_lt_one x
  by_cases h : 1 / 2 ≤ Int.fract x
  · have hf : ⌊2*Int.fract x⌋ = 1 := Int.floor_eq_iff.mpr (by push_cast; constructor <;> linarith)
    simpa [hf, one_div] using h
  · have hf : ⌊2*Int.fract x⌋ = 0 := Int.floor_eq_iff.mpr (by push_cast; constructor <;> linarith)
    simpa [hf, one_div] using lt_of_not_ge h

lemma raw_width (θ : ℝ) (n : ℕ) (hn : 0 < n) (r : Fin (n/20)) (t : ℝ × ℝ)
    {p q : ℝ × ℝ} (hp : p ∈ realBox n r t) (hq : q ∈ realBox n r t)
    (k : ℕ) (hk : k < n/80) : raw θ q k - raw θ p k < 1/2 := by
  have hx : q.1 - p.1 < 1 / (n : ℝ) := by
    have h1 := hp.1.1
    have h2 := hq.1.2
    unfold right at h2
    linarith
  have hy : q.2 - p.2 < 1/4 := by linarith [hp.2.1,hq.2.2]
  have hkn : (k : ℝ) * 80 ≤ n := by exact_mod_cast (show k * 80 ≤ n by omega)
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hSlope : (k : ℝ) * (1/(n : ℝ)) ≤ 1/80 := by
    rw [← mul_div_assoc, mul_one, div_le_iff₀ hn']
    linarith
  have h := (mul_le_mul_of_nonneg_left hx.le (show (0 : ℝ) ≤ k by positivity)).trans hSlope
  unfold raw
  linarith

noncomputable def wordSet (θ : ℝ) (n : ℕ) (D : Set Torus) : Finset (Fin n → Bool) := by
  classical
  exact Finset.univ.filter fun w => ∃ p ∈ D, word (θ : Circle) n p.1 p.2 = w

lemma word_mem (θ : ℝ) (n : ℕ) (D : Set Torus) (p : Torus) (hp : p ∈ D) :
    word (θ : Circle) n p.1 p.2 ∈ wordSet θ n D := by
  classical
  simp only [wordSet, Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨p,hp,rfl⟩

lemma wall_unique (θ : ℝ) (n : ℕ) (hn : 0 < n) (r : Fin (n/20)) (t : ℝ × ℝ)
    {p q : ℝ × ℝ} (hp : p ∈ realBox n r t) (hq : q ∈ realBox n r t)
    (k : ℕ) (hk : k < n/80) {a b : ℤ}
    (ha : raw θ p k = (a : ℝ)/2) (hb : raw θ q k = (b : ℝ)/2) : a = b := by
  have h1 := raw_width θ n hn r t hp hq k hk
  have h2 := raw_width θ n hn r t hq hp k hk
  rw [ha, hb] at h1 h2
  have h3 : (b : ℝ) < (a : ℝ) + 1 := by linarith
  have h4 : (a : ℝ) < (b : ℝ) + 1 := by linarith
  exact le_antisymm (by exact Int.lt_add_one_iff.mp (by exact_mod_cast h4))
    (by exact Int.lt_add_one_iff.mp (by exact_mod_cast h3))

/-- Each actual crossing lifted into a translated box produces a distinct actual coding word. -/
theorem box_word_embedding (θ : ℝ) (hθ : Irrational θ) (n : ℕ) (hn : 0 < n)
    (r : Fin (n/20)) (t : ℝ × ℝ) (P : Finset (ℝ × ℝ)) (D : Set Torus) (hD : Dense D)
    (hP : ∀ p ∈ P, p ∈ realBox n r t ∧
      ∃ j k : ℕ, j < k ∧ k < n/80 ∧
        OnBoundary 2 (parabolicTarget θ) (qmap p) j ∧
        OnBoundary 2 (parabolicTarget θ) (qmap p) k) :
    ∃ e : (↑P : Type) ↪ (↑(wordSet θ n D) : Type),
      ∀ p : (↑P : Type), ∃ q ∈ realBox n r t,
        qmap q ∈ D ∧ word (θ : Circle) n (qmap q).1 (qmap q).2 = (e p).val := by
  classical
  let U := realBox n r t
  let Time := {k : Fin (n/80) // ∃ p ∈ U, ∃ z : ℤ, raw θ p k.val = (z : ℝ)/2}
  let time (k : Time) : ℕ := k.val.val
  let slope (k : Time) : ℝ := time k
  let wall (k : Time) : ℤ := k.property.choose_spec.2.choose
  have atWall (k : Time) : ∃ p ∈ U, raw θ p (time k) = (wall k : ℝ)/2 :=
    ⟨k.property.choose,k.property.choose_spec.1,k.property.choose_spec.2.choose_spec⟩
  let offset (k : Time) := (wall k : ℝ)/2 - (time k : ℝ)^2 * θ
  let timeN (k : Time) : Fin n := ⟨time k, by have := k.val.isLt; dsimp [time]; omega⟩
  let decode (w : Fin n → Bool) (k : Time) := decide (readBool (w (timeN k)) = wall k % 2)
  have line (k : Time) (p : ℝ × ℝ) :
      SymbolicCrossing.lineValue slope offset k p = raw θ p (time k) - (wall k : ℝ)/2 := by
    unfold SymbolicCrossing.lineValue slope offset raw
    ring
  have onWall {p : ℝ × ℝ} (hp : p ∈ U) (k : Time)
      (hk : OnBoundary 2 (parabolicTarget θ) (qmap p) (time k)) :
      SymbolicCrossing.lineValue slope offset k p = 0 := by
    obtain ⟨w,hw⟩ := (boundary_lift θ p (time k)).mp hk
    obtain ⟨q,hq,he⟩ := atWall k
    have eq := wall_unique θ n hn r t hp hq (time k) k.val.isLt hw he
    rw [line,hw,eq,sub_self]
  have distinct {i j : Time} (h : i ≠ j) : time i ≠ time j := by
    intro eq
    exact h (Subtype.ext (Fin.ext eq))
  let good (p : ℝ × ℝ) := p ∈ U ∧ ∀ k, SymbolicCrossing.lineValue slope offset k p ≠ 0
  have closeSign (p : ℝ × ℝ) (hp : good p) :
      ∃ q : ℝ × ℝ, good q ∧ qmap q ∈ D ∧
        SymbolicCrossing.signWord slope offset q = SymbolicCrossing.signWord slope offset p := by
    have openCoe : IsOpenMap ((↑) : ℝ → Circle) := QuotientAddGroup.isOpenMap_coe
    have openMap : IsOpenMap qmap := openCoe.prodMap openCoe
    let S (k : Time) : Set (ℝ × ℝ) := {q |
      if 0 < SymbolicCrossing.lineValue slope offset k p then
        0 < SymbolicCrossing.lineValue slope offset k q
      else SymbolicCrossing.lineValue slope offset k q < 0}
    have sa (k : Time) : IsOpen (S k) := by
      have continuousLine : Continuous (SymbolicCrossing.lineValue slope offset k) := by
        unfold SymbolicCrossing.lineValue
        fun_prop
      change IsOpen {q | if 0 < SymbolicCrossing.lineValue slope offset k p then _ else _}
      split
      · exact isOpen_lt continuous_const continuousLine
      · exact isOpen_lt continuousLine continuous_const
    have ps (k : Time) : p ∈ S k := by
      simp only [S,mem_ofPred_eq]
      split
      · assumption
      · exact lt_of_le_of_ne (le_of_not_gt (by assumption)) (hp.2 k)
    have Uo : IsOpen (U ∩ ⋂ k, S k) := (isOpen_realBox n r t).inter (isOpen_iInter_of_finite sa)
    obtain ⟨q,hq,hDq⟩ := (hD.preimage openMap).inter_open_nonempty _ Uo
      ⟨p,hp.1,mem_iInter.mpr ps⟩
    have qS (k : Time) : q ∈ S k := mem_iInter.mp hq.2 k
    have signs (k : Time) := qS k
    refine ⟨q,⟨hq.1,fun k => ?_⟩,hDq,funext fun k => ?_⟩
    · specialize signs k
      simp only [S,mem_ofPred_eq] at signs
      split at signs
      · exact ne_of_gt signs
      · exact ne_of_lt signs
    · specialize signs k
      unfold SymbolicCrossing.signWord
      simp only [S,mem_ofPred_eq] at signs
      split at signs
      · rename_i hpos
        simp [signs, hpos]
      · rename_i hneg
        simp [not_lt_of_ge signs.le, hneg]
  have inDense (p : ℝ × ℝ) (hp : p ∈ U) : ∃ q ∈ U, qmap q ∈ D := by
    have openCoe : IsOpenMap ((↑) : ℝ → Circle) := QuotientAddGroup.isOpenMap_coe
    have openMap : IsOpenMap qmap := openCoe.prodMap openCoe
    exact (hD.preimage openMap).inter_open_nonempty U (isOpen_realBox n r t) ⟨p,hp⟩
  let selected (p : ℝ × ℝ) :=
    if hp : good p then (closeSign p hp).choose
    else if hu : p ∈ U then (inDense p hu).choose else p
  have selected_spec (p : ℝ × ℝ) (hp : good p) :
      good (selected p) ∧ qmap (selected p) ∈ D ∧
        SymbolicCrossing.signWord slope offset (selected p) =
          SymbolicCrossing.signWord slope offset p := by
    simpa [selected,hp] using (closeSign p hp).choose_spec
  let code (p : ℝ × ℝ) :=
    word (θ : Circle) n (qmap (selected p)).1 (qmap (selected p)).2
  have locality (p : ℝ × ℝ) (hp : p ∈ U) : selected p ∈ U ∧ qmap (selected p) ∈ D := by
    by_cases h : good p
    · exact ⟨(selected_spec p h).1.1,(selected_spec p h).2.1⟩
    · simpa [selected,h,hp] using (inDense p hp).choose_spec
  suffices hex : ∃ e : (↑P : Type) ↪ (↑(wordSet θ n D) : Type),
      ∀ p : (↑P : Type), ∃ q ∈ U, code q = (e p).val by
    obtain ⟨e,he⟩ := hex
    refine ⟨e, fun p => ?_⟩
    obtain ⟨q,hq,hw⟩ := he p
    exact ⟨selected q,(locality q hq).1,(locality q hq).2,hw⟩
  refine SymbolicCrossing.crossing_word_embedding slope offset (isOpen_realBox n r t)
    P (wordSet θ n D) code decode ?_ ?_
  · intro p hp
    obtain ⟨hpU,j,k,hjk,hk,hjB,hkB⟩ := hP p hp
    let j' : Time := ⟨⟨j, hjk.trans hk⟩, p, hpU, (boundary_lift θ p j).mp hjB⟩
    let k' : Time := ⟨⟨k, hk⟩, p, hpU, (boundary_lift θ p k).mp hkB⟩
    refine ⟨hpU,j',k',?_,onWall hpU j' hjB,onWall hpU k' hkB,?_⟩
    · change (j : ℝ) < k
      exact_mod_cast hjk
    · intro l hlj hlk he
      have hlb : OnBoundary 2 (parabolicTarget θ) (qmap p) (time l) :=
        (boundary_lift θ p (time l)).mpr ⟨wall l, sub_eq_zero.mp ((line l p).symm.trans he)⟩
      exact parabolic_noTriple hθ 2 (qmap p) j k (time l) hjk.ne
        (distinct hlj).symm (distinct hlk).symm hjB hkB hlb
  · intro p hp hne
    have hselected := selected_spec p ⟨hp,hne⟩
    refine ⟨word_mem θ n D (qmap (selected p)) hselected.2.1,?_⟩
    rw [← hselected.2.2]
    let z := selected p
    have hz : z ∈ U := hselected.1.1
    have hzne : ∀ k, SymbolicCrossing.lineValue slope offset k z ≠ 0 := hselected.1.2
    funext k
    obtain ⟨q,hq,he⟩ := atWall k
    have hnear : |raw θ z (time k) - (wall k : ℝ)/2| < 1/2 := by
      rw [← he,abs_lt]
      refine ⟨?_, raw_width θ n hn r t hq hz (time k) k.val.isLt⟩
      linarith [raw_width θ n hn r t hz hq (time k) k.val.isLt]
    have haway : raw θ z (time k) ≠ (wall k : ℝ)/2 := by
      intro eq
      exact hzne k ((line k z).trans (sub_eq_zero.mpr eq))
    have hread : readBool (code p (timeN k)) = ⌊2*raw θ z (time k)⌋ % 2 := by
      change readBool (codingBit (phase (θ : Circle) (qmap z).1 (qmap z).2 (time k))) = _
      rw [phase_lift, codingBit_lift]
    unfold decode SymbolicCrossing.signWord
    rw [Bool.eq_iff_iff]
    simp only [decide_eq_true_eq,hread,line,sub_pos]
    exact SymbolicCrossing.half_integer_decoder _ _ hnear haway
end Manin.SymbolicLower

#print axioms Manin.SymbolicLower.codingBit_lift
#print axioms Manin.SymbolicLower.boundary_lift
#print axioms Manin.SymbolicLower.raw_width
#print axioms Manin.SymbolicLower.box_word_embedding
