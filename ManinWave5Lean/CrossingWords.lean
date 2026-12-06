import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Crossing-to-word injection in a lifted thin rectangle

The two lines at each simple crossing determine a right-opening sector. The crossing is
uniquely pinned as the leftmost point by their weak sign inequalities. This gives a direct
count of coding words from crossing points without an Euler characteristic argument.
-/

open Set Filter Topology

namespace SymbolicCrossing

variable {ι : Type*} [DecidableEq ι]

abbrev Point := ℝ × ℝ

def lineValue (slope offset : ι → ℝ) (k : ι) (p : Point) : ℝ :=
  p.2 + slope k * p.1 - offset k

noncomputable def signWord (slope offset : ι → ℝ) (p : Point) : ι → Bool :=
  fun k => decide (0 < lineValue slope offset k p)

noncomputable def rightLabel (slope offset : ι → ℝ) (p : Point) (upper : ι) : ι → Bool :=
  fun k => decide (0 < lineValue slope offset k p ∨
    (lineValue slope offset k p = 0 ∧ k = upper))

omit [DecidableEq ι] in
/-- The weak inequalities of the two crossing lines force the x-coordinate to be at least
that of the crossing, and equality fixes the y-coordinate as well. -/
theorem unique_leftmost_of_signs (slope offset : ι → ℝ) {p q : Point} {i j : ι}
    (hij : slope i < slope j) (hi : lineValue slope offset i p = 0)
    (hj : lineValue slope offset j p = 0) (hqi : lineValue slope offset i q ≤ 0)
    (hqj : 0 ≤ lineValue slope offset j q) : p.1 ≤ q.1 ∧ (p.1 = q.1 → p = q) := by
  unfold lineValue at hi hj hqi hqj
  have hprod : 0 ≤ (slope j - slope i) * (q.1 - p.1) := by nlinarith only [hi, hj, hqi, hqj]
  refine ⟨sub_nonneg.mp (nonneg_of_mul_nonneg_right hprod (sub_pos.mpr hij)), ?_⟩
  intro hx
  refine Prod.ext hx ?_
  rw [← hx] at hqi hqj
  linarith only [hi, hj, hqi, hqj]

private theorem rightLabel_constraints (slope offset : ι → ℝ) {p q : Point} {i j j' : ι}
    (hij : slope i < slope j) (hi : lineValue slope offset i p = 0)
    (hj : lineValue slope offset j p = 0)
    (H : rightLabel slope offset p j = rightLabel slope offset q j') :
    lineValue slope offset i q ≤ 0 ∧ 0 ≤ lineValue slope offset j q := by
  have hinj : i ≠ j := fun h => (lt_irrefl (slope j)) (h ▸ hij)
  have hiEq := congrFun H i
  have hjEq := congrFun H j
  simp only [rightLabel, hi, lt_self_iff_false, true_and, false_or, hinj,
    decide_false] at hiEq
  simp only [rightLabel, hj, lt_self_iff_false, true_and, false_or, decide_true] at hjEq
  refine ⟨?_, ?_⟩
  · by_contra! ht
    simp [ht] at hiEq
  · have hpos : _ ∨ _ := of_decide_eq_true hjEq.symm
    exact hpos.elim le_of_lt fun h => le_of_eq h.1.symm

/-- Distinct crossings cannot carry the same right-opening label. -/
theorem rightLabel_eq_implies_crossing_eq (slope offset : ι → ℝ) {p q : Point}
    {i j i' j' : ι} (hij : slope i < slope j) (hij' : slope i' < slope j')
    (hi : lineValue slope offset i p = 0) (hj : lineValue slope offset j p = 0)
    (hi' : lineValue slope offset i' q = 0) (hj' : lineValue slope offset j' q = 0)
    (H : rightLabel slope offset p j = rightLabel slope offset q j') : p = q := by
  obtain ⟨hqi, hqj⟩ := rightLabel_constraints slope offset hij hi hj H
  obtain ⟨hpi, hpj⟩ := rightLabel_constraints slope offset hij' hi' hj' H.symm
  obtain ⟨hpq, hpin⟩ := unique_leftmost_of_signs slope offset hij hi hj hqi hqj
  obtain ⟨hqp, _⟩ := unique_leftmost_of_signs slope offset hij' hi' hj' hpi hpj
  exact hpin (le_antisymm hpq hqp)

/-- A small rightward displacement through the midpoint of the crossing slopes realizes the
label inside any open neighborhood of a simple crossing, away from every line. -/
theorem rightLabel_realized [Finite ι] (slope offset : ι → ℝ) {U : Set Point}
    (hU : IsOpen U) {p : Point} (hp : p ∈ U) {i j : ι} (hij : slope i < slope j)
    (hi : lineValue slope offset i p = 0) (hj : lineValue slope offset j p = 0)
    (hother : ∀ k, k ≠ i → k ≠ j → lineValue slope offset k p ≠ 0) :
    ∃ q ∈ U, (∀ k, lineValue slope offset k q ≠ 0) ∧
      signWord slope offset q = rightLabel slope offset p j := by
  let middle := (slope i + slope j) / 2
  let go (t : ℝ) : Point := (p.1 + t, p.2 - t * middle)
  have hgo : Continuous go := by dsimp [go]; fun_prop
  have h0 : go 0 = p := by simp [go]
  have hchange (k : ι) (t : ℝ) :
      lineValue slope offset k (go t) = lineValue slope offset k p + t * (slope k - middle) := by
    unfold lineValue go
    ring
  have hnear : ∀ᶠ t in 𝓝[>] (0 : ℝ), go t ∈ U := by
    apply Filter.Eventually.filter_mono (f₂ := 𝓝 (0 : ℝ)) nhdsWithin_le_nhds
    exact hgo.continuousAt.eventually_mem (hU.mem_nhds (by simpa only [h0] using hp))
  have hothers : ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ k, k ≠ i → k ≠ j →
      (lineValue slope offset k (go t) ≠ 0 ∧
        (0 < lineValue slope offset k (go t) ↔ 0 < lineValue slope offset k p)) := by
    apply eventually_all.mpr
    intro k
    by_cases hki : k = i
    · exact Filter.Eventually.of_forall fun _ hk => (hk hki).elim
    by_cases hkj : k = j
    · exact Filter.Eventually.of_forall fun _ _ hk => (hk hkj).elim
    have hc : ContinuousAt (fun t => lineValue slope offset k (go t)) 0 := by
      unfold lineValue
      fun_prop
    apply Filter.Eventually.filter_mono (f₂ := 𝓝 (0 : ℝ)) nhdsWithin_le_nhds
    rcases (hother k hki hkj).lt_or_gt with hneg | hpos
    · have ev := hc.eventually_mem (Iio_mem_nhds (by simpa only [h0] using hneg))
      filter_upwards [ev] with t ht _ _
      exact ⟨ne_of_lt ht, iff_of_false (not_lt_of_ge ht.le) (not_lt_of_ge hneg.le)⟩
    · have ev := hc.eventually_mem (Ioi_mem_nhds (by simpa only [h0] using hpos))
      filter_upwards [ev] with t ht _ _
      exact ⟨ne_of_gt ht, iff_of_true ht hpos⟩
  have hpos : ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < t := self_mem_nhdsWithin
  obtain ⟨t, htU, htAll, ht⟩ := (hnear.and (hothers.and hpos)).exists
  have hneg : lineValue slope offset i (go t) < 0 := by
    rw [hchange, hi, zero_add]
    exact mul_neg_of_pos_of_neg ht (by dsimp [middle]; linarith)
  have hpos' : 0 < lineValue slope offset j (go t) := by
    rw [hchange, hj, zero_add]
    exact mul_pos ht (by dsimp [middle]; linarith)
  have hijne : i ≠ j := fun h => (lt_irrefl (slope j)) (h ▸ hij)
  have hsign (k : ι) : lineValue slope offset k (go t) ≠ 0 ∧
      signWord slope offset (go t) k = rightLabel slope offset p j k := by
    by_cases hki : k = i
    · subst k
      exact ⟨ne_of_lt hneg, by simp [signWord, rightLabel, hi, hijne, not_lt_of_ge hneg.le]⟩
    by_cases hkj : k = j
    · subst k
      exact ⟨ne_of_gt hpos', by simp [signWord, rightLabel, hj, hpos']⟩
    obtain ⟨hn, he⟩ := htAll k hki hkj
    exact ⟨hn, by simp [signWord, rightLabel, hother k hki hkj, he]⟩
  exact ⟨go t, htU, fun k => (hsign k).1, funext fun k => (hsign k).2⟩

/-- An open rectangle with one wall per local coordinate has at least as many realized coding
words as simple crossing points, provided its coding words decode the local signs. -/
theorem crossing_word_embedding [Finite ι] {W : Type*}
    (slope offset : ι → ℝ) {U : Set Point} (hU : IsOpen U)
    (crossings : Finset Point) (words : Finset W) (code : Point → W) (decode : W → ι → Bool)
    (hP : ∀ p ∈ crossings, p ∈ U ∧ ∃ i j, slope i < slope j ∧
      lineValue slope offset i p = 0 ∧ lineValue slope offset j p = 0 ∧
      ∀ k, k ≠ i → k ≠ j → lineValue slope offset k p ≠ 0)
    (hcode : ∀ q ∈ U, (∀ k, lineValue slope offset k q ≠ 0) →
      code q ∈ words ∧ decode (code q) = signWord slope offset q) :
    ∃ e : (↑crossings : Type) ↪ (↑words : Type _),
      ∀ p : (↑crossings : Type), ∃ q ∈ U, code q = (e p).val := by
  classical
  have cData (p : ↑crossings) := (hP p.val p.property).2
  choose i j hij hi hj hother using cData
  have existsPoint (p : ↑crossings) := rightLabel_realized slope offset hU
    (hP p.val p.property).1 (hij p) (hi p) (hj p) (hother p)
  choose q hq hqoff hqWord using existsPoint
  let f (p : ↑crossings) : ↑words := ⟨code (q p), (hcode (q p) (hq p) (hqoff p)).1⟩
  have hlabel (p : ↑crossings) : decode (f p).val = rightLabel slope offset p.val (j p) :=
    ((hcode (q p) (hq p) (hqoff p)).2).trans (hqWord p)
  have hfinj : Function.Injective f := by
    intro p p' H
    have Hread := (hlabel p).symm.trans ((congrArg (fun w : ↑words => decode w.val) H).trans (hlabel p'))
    exact Subtype.ext (rightLabel_eq_implies_crossing_eq slope offset (hij p) (hij p')
      (hi p) (hj p) (hi p') (hj p') Hread)
  exact ⟨⟨f, hfinj⟩, fun p => ⟨q p, hq p, rfl⟩⟩

/-- The half-circle code is the parity of the doubled floor. Two values on opposite
sides of a half-integer wall and less than half a unit apart have different bits. -/
theorem thin_wall_separates_bits {x y : ℝ} {m : ℤ}
    (hxy : y - x < 1 / 2) (hx : x < (m : ℝ) / 2) (hy : (m : ℝ) / 2 < y) :
      ⌊2 * x⌋ % 2 ≠ ⌊2 * y⌋ % 2 := by
  have h₁ : ⌊2 * x⌋ < m := Int.floor_lt.mpr (by linarith)
  have h₂ : m - 1 ≤ ⌊2 * x⌋ := Int.le_floor.mpr (by push_cast; linarith)
  have h₃ : m ≤ ⌊2 * y⌋ := Int.le_floor.mpr (by linarith)
  have h₄ : ⌊2 * y⌋ < m + 1 := Int.floor_lt.mpr (by push_cast; linarith)
  omega

/-- Within one half-unit of a wall, its upper side is read from parity of the doubled floor. -/
theorem half_integer_decoder (x : ℝ) (m : ℤ)
    (hnear : |x - (m : ℝ) / 2| < 1 / 2) (haway : x ≠ (m : ℝ) / 2) :
    ⌊2 * x⌋ % 2 = m % 2 ↔ (m : ℝ) / 2 < x := by
  obtain ⟨hl, hh⟩ := abs_lt.mp hnear
  rcases haway.lt_or_gt with hx | hx
  · have flo : ⌊2 * x⌋ < m := Int.floor_lt.mpr (by linarith)
    have bhi : m - 1 ≤ ⌊2 * x⌋ := Int.le_floor.mpr (by push_cast; linarith)
    have he : ⌊2 * x⌋ = m - 1 := by omega
    rw [he, iff_false_intro (not_lt_of_ge hx.le)]
    apply iff_false_intro
    intro hpar
    have hfalse := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp hpar
    rw [show m - 1 - m = -1 by ring] at hfalse
    norm_num at hfalse
  · have flo : ⌊2 * x⌋ < m + 1 := Int.floor_lt.mpr (by push_cast; linarith)
    have bhi : m ≤ ⌊2 * x⌋ := Int.le_floor.mpr (by linarith)
    have he : ⌊2 * x⌋ = m := by omega
    simp [he, hx]

/-- A half-integer line arrangement on a thin open region realizes at least one word for
every simple crossing. Only the bits at walls meeting the region are needed. -/
theorem half_integer_crossing_words [Finite ι] {W : Type*} (slope : ι → ℝ) (wall : ι → ℤ)
    {U : Set Point} (hU : IsOpen U) (crossings : Finset Point) (words : Finset W)
    (code : Point → W) (readBit : W → ι → ℤ)
    (hwall : ∀ k, ∃ p ∈ U, p.2 + slope k * p.1 = (wall k : ℝ) / 2)
    (hwidth : ∀ q ∈ U, ∀ p ∈ U, ∀ k,
      (q.2 + slope k * q.1) - (p.2 + slope k * p.1) < 1 / 2)
    (hP : ∀ p ∈ crossings, p ∈ U ∧ ∃ i j, slope i < slope j ∧
      lineValue slope (fun k => (wall k : ℝ) / 2) i p = 0 ∧
      lineValue slope (fun k => (wall k : ℝ) / 2) j p = 0 ∧
      ∀ k, k ≠ i → k ≠ j → lineValue slope (fun k => (wall k : ℝ) / 2) k p ≠ 0)
    (hcode : ∀ q ∈ U, (∀ k, lineValue slope (fun k => (wall k : ℝ) / 2) k q ≠ 0) →
      code q ∈ words ∧ ∀ k, readBit (code q) k = ⌊2 * (q.2 + slope k * q.1)⌋ % 2) :
    ∃ e : (↑crossings : Type) ↪ (↑words : Type _),
      ∀ p : (↑crossings : Type), ∃ q ∈ U, code q = (e p).val := by
  let decode (w : W) (k : ι) := decide (readBit w k = wall k % 2)
  refine crossing_word_embedding slope (fun k => (wall k : ℝ) / 2) hU crossings words code decode hP ?_
  intro q hq haway
  obtain ⟨hmem, hread⟩ := hcode q hq haway
  refine ⟨hmem, funext fun k => ?_⟩
  obtain ⟨p, hp, hpk⟩ := hwall k
  have hnear : |q.2 + slope k * q.1 - (wall k : ℝ) / 2| < 1 / 2 := by
    rw [← hpk, abs_lt]
    refine ⟨?_, hwidth q hq p hp k⟩
    linarith [hwidth p hp q hq k]
  have hne : q.2 + slope k * q.1 ≠ (wall k : ℝ) / 2 := fun he =>
    haway k (sub_eq_zero.mpr he)
  unfold decode signWord lineValue
  rw [Bool.eq_iff_iff]
  simp only [decide_eq_true_eq, hread, sub_pos]
  exact half_integer_decoder _ _ hnear hne

/-- Distinct regions whose realized word sets are disjoint can pool their crossing counts. -/
theorem separated_crossing_embeddings_card {R W : Type*} [Fintype R]
    (region : R → Set Point) (crossings : R → Finset Point) (words : Finset W)
    (code : R → Point → W)
    (hasEmbedding : ∀ r, ∃ e : (↑(crossings r) : Type) ↪ (↑words : Type _),
      ∀ p : (↑(crossings r) : Type), ∃ q ∈ region r, code r q = (e p).val)
    (hsep : ∀ r s p q, p ∈ region r → q ∈ region s → code r p = code s q → r = s) :
    (∑ r, (crossings r).card) ≤ words.card := by
  classical
  choose e h using hasEmbedding
  let f (p : Σ r, (↑(crossings r) : Type)) : ↑words := e p.1 p.2
  have hinj : Function.Injective f := by
    rintro ⟨r, pr⟩ ⟨s, ps⟩ he
    obtain ⟨x, hx, hxe⟩ := h r pr
    obtain ⟨y, hy, hye⟩ := h s ps
    have hrs : r = s := hsep r s x y hx hy (hxe.trans ((congrArg Subtype.val he).trans hye.symm))
    subst s
    have eq : pr = ps := (e r).injective he
    subst ps
    rfl
  simpa only [Fintype.card_sigma, Fintype.card_coe] using Fintype.card_le_of_injective f hinj

end SymbolicCrossing

#print axioms SymbolicCrossing.unique_leftmost_of_signs
#print axioms SymbolicCrossing.rightLabel_eq_implies_crossing_eq
#print axioms SymbolicCrossing.rightLabel_realized
#print axioms SymbolicCrossing.crossing_word_embedding
#print axioms SymbolicCrossing.thin_wall_separates_bits
#print axioms SymbolicCrossing.half_integer_decoder
#print axioms SymbolicCrossing.half_integer_crossing_words
#print axioms SymbolicCrossing.separated_crossing_embeddings_card
