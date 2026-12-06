import AffineSignBound
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

open Finset
open scoped BigOperators

namespace ManinSymbolic.Upper

abbrev Word (n : ℕ) := Fin n → Bool × Bool

private def xObs (θ : ℝ) (k : ℕ) (u : ℝ) : ℝ := u + k * θ
private def yObs (θ : ℝ) (k : ℕ) (z : Point) : ℝ :=
  2*z.2 + 4*k*z.1 + 2*(k : ℝ)^2*θ

/-- Both coordinates of the actual half-open itinerary for the parabolic map
(x,y) ↦ (x+θ,y+2x+θ) modulo one. -/
noncomputable def halfOpenWord (θ : ℝ) (n : ℕ) (z : Point) : Word n :=
  fun k => (decide (1-θ ≤ Int.fract (xObs θ k.val z.1)),
    decide (1/2 ≤ Int.fract (yObs θ k.val z / 2)))

def InBox (z : Point) : Prop := 0 ≤ z.1 ∧ z.1 < 1 ∧ 0 ≤ z.2 ∧ z.2 < 1

def InStrip {n : ℕ} (s : Fin n) (z : Point) : Prop :=
  (s.val : ℝ) / n ≤ z.1 ∧ z.1 < ((s.val : ℝ) + 1) / n ∧ 0 ≤ z.2 ∧ z.2 < 1

noncomputable def fullWords (θ : ℝ) (n : ℕ) : Finset (Word n) := by
  classical exact univ.filter fun w => ∃ z, InBox z ∧ halfOpenWord θ n z = w

@[simp] theorem mem_fullWords {θ : ℝ} {n : ℕ} {w : Word n} :
    w ∈ fullWords θ n ↔ ∃ z, InBox z ∧ halfOpenWord θ n z = w := by
  classical
  exact ⟨fun h => (mem_filter.mp h).2, fun h => mem_filter.mpr ⟨mem_univ _, h⟩⟩

private noncomputable def stripWords (θ : ℝ) (n : ℕ) (s : Fin n) : Finset (Word n) := by
  classical exact univ.filter fun w => ∃ z, InStrip s z ∧ halfOpenWord θ n z = w

private theorem stripWitness {θ : ℝ} {n : ℕ} {s : Fin n} {w : Word n}
    (h : w ∈ stripWords θ n s) : ∃ z, InStrip s z ∧ halfOpenWord θ n z = w := by
  classical simpa [stripWords] using h

private theorem floor_eq_of_thresholds {K : ℕ} {b x y : ℝ}
    (hx0 : b ≤ x) (hx1 : x < b + K)
    (hy0 : b ≤ y) (hy1 : y < b + K)
    (h : ∀ j : Fin K, ((⌊b⌋ + (j.val : ℤ) + 1 : ℤ) : ℝ) ≤ x ↔
        ((⌊b⌋ + (j.val : ℤ) + 1 : ℤ) : ℝ) ≤ y) :
    ⌊x⌋ = ⌊y⌋ := by
  have lo (z : ℝ) (hz : b ≤ z) : ⌊b⌋ ≤ ⌊z⌋ := Int.floor_mono hz
  have hi (z : ℝ) (hz : z < b + K) : ⌊z⌋ ≤ ⌊b⌋ + (K : ℤ) := by
    apply Int.floor_le_iff.mpr
    push_cast
    linarith [Int.lt_floor_add_one b]
  have mk (z : ℝ) (hz : ⌊b⌋ < ⌊z⌋) (hz' : ⌊z⌋ ≤ ⌊b⌋ + (K : ℤ)) :
      ∃ j : Fin K, ⌊b⌋ + (j.val : ℤ) + 1 = ⌊z⌋ := by
    let j := ⌊z⌋ - ⌊b⌋ - 1
    have hj : 0 ≤ j := by dsimp [j]; omega
    have hj' : j < (K : ℤ) := by dsimp [j]; omega
    refine ⟨⟨j.toNat, by omega⟩, ?_⟩
    change ⌊b⌋ + (j.toNat : ℤ) + 1 = ⌊z⌋
    rw [Int.toNat_of_nonneg hj]
    dsimp [j]
    omega
  apply le_antisymm
  · by_contra! hn
    obtain ⟨j,hj⟩ := mk x (lt_of_le_of_lt (lo y hy0) hn) (hi x hx1)
    exact hn.not_ge (Int.le_floor.mpr (by simpa only [hj] using (h j).mp (by simpa only [hj] using Int.floor_le x)))
  · by_contra! hn
    obtain ⟨j,hj⟩ := mk y (lt_of_le_of_lt (lo x hx0) hn) (hi y hy1)
    exact hn.not_ge (Int.le_floor.mpr (by simpa only [hj] using (h j).mpr (by simpa only [hj] using Int.floor_le y)))

private theorem upperBitX {θ x : ℝ} :
    1-θ ≤ Int.fract x ↔ ⌊x⌋ + 1 ≤ ⌊x + θ⌋ := by
  rw [Int.fract, Int.le_floor, Int.cast_add, Int.cast_one]
  constructor <;> intro h <;> linarith

private theorem upperBitY (r : ℝ) :
    (1/2 : ℝ) ≤ Int.fract (r / 2) ↔ ⌊r⌋ / 2 * 2 + 1 ≤ ⌊r⌋ := by
  have h : ⌊r / 2⌋ = ⌊r⌋ / 2 := Int.floor_div_cast_of_nonneg (by decide : (0 : ℤ) ≤ 2) r
  rw [Int.fract, h, Int.le_floor]
  push_cast
  constructor <;> intro hh <;> linarith

private abbrev Wall (n : ℕ) := Fin (n+1) ⊕ (Fin n × Fin 6)

private noncomputable def xBase {n : ℕ} (θ : ℝ) (s : Fin n) (k : Fin (n+1)) : ℝ :=
  xObs θ k.val ((s.val : ℝ) / n)

private noncomputable def yBase {n : ℕ} (θ : ℝ) (s k : Fin n) : ℝ :=
  yObs θ k.val ((s.val : ℝ) / n, 0)

private def wallNormal {n : ℕ} : Wall n → Point
  | .inl _ => (1,0)
  | .inr (k,_) => (4*(k.val : ℝ),2)

private noncomputable def wallOffset {n : ℕ} (θ : ℝ) (s : Fin n) : Wall n → ℝ
  | .inl k => k.val * θ - ((⌊xBase θ s k⌋ + 1 : ℤ) : ℝ)
  | .inr (k,j) => 2*(k.val : ℝ)^2*θ - ((⌊yBase θ s k⌋ + (j.val : ℤ) + 1 : ℤ) : ℝ)

private theorem xBounds {n : ℕ} {θ : ℝ} {s : Fin n} {z : Point}
    (hz : InStrip s z) (k : Fin (n+1)) :
    xBase θ s k ≤ xObs θ k.val z.1 ∧ xObs θ k.val z.1 < xBase θ s k + 1 := by
  have hn : 0 < (n : ℝ) := Nat.cast_pos.mpr (Nat.zero_lt_of_lt s.isLt)
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast (Nat.zero_lt_of_lt s.isLt)
  have hdiv : (1 : ℝ) / n ≤ 1 := (div_le_iff₀ hn).mpr (by simpa using hn1)
  have h := hz.2.1
  rw [add_div] at h
  unfold xBase xObs
  exact ⟨by linarith [hz.1], by linarith⟩

private theorem yBounds {n : ℕ} {θ : ℝ} {s : Fin n} {z : Point}
    (hz : InStrip s z) (k : Fin n) :
    yBase θ s k ≤ yObs θ k.val z ∧ yObs θ k.val z < yBase θ s k + 6 := by
  have hn : 0 < (n : ℝ) := Nat.cast_pos.mpr (Nat.zero_lt_of_lt s.isLt)
  have hk : (k.val : ℝ) ≤ n := Nat.cast_le.mpr k.isLt.le
  have ha : 0 ≤ z.1 - (s.val : ℝ)/n := sub_nonneg.mpr hz.1
  have h := hz.2.1
  rw [add_div] at h
  have hb : z.1 - (s.val : ℝ)/n < 1/n := by linarith
  have hc : (k.val : ℝ)*(z.1-(s.val : ℝ)/n) < 1 := by
    calc
      _ ≤ n*(z.1-(s.val : ℝ)/n) := mul_le_mul_of_nonneg_right hk ha
      _ < n*(1/n) := mul_lt_mul_of_pos_left hb hn
      _ = 1 := by rw [mul_one_div_cancel (ne_of_gt hn)]
  have hd := mul_nonneg (Nat.cast_nonneg (α := ℝ) k.val) ha
  unfold yBase yObs
  exact ⟨by nlinarith [hz.2.2.1], by nlinarith [hz.2.2.2]⟩

/-- Matching affine signs, with zeros included in the positive sign, determine
the whole pair of half-open words on each strip. -/
private theorem code_eq_of_sign_eq {n : ℕ} {θ : ℝ} {s : Fin n} {p q : Point}
    (hp : InStrip s p) (hq : InStrip s q)
    (heq : signs wallNormal (wallOffset θ s) p = signs wallNormal (wallOffset θ s) q) :
    halfOpenWord θ n p = halfOpenWord θ n q := by
  have hx (k : Fin (n+1)) : ⌊xObs θ k.val p.1⌋ = ⌊xObs θ k.val q.1⌋ := by
    apply floor_eq_of_thresholds (b := xBase θ s k) (K := 1)
      (xBounds hp k).1 (by simpa using (xBounds hp k).2)
      (xBounds hq k).1 (by simpa using (xBounds hq k).2)
    intro j
    have hj : j.val = 0 := by omega
    have h := Finset.ext_iff.mp heq (.inl k)
    rw [mem_signs, mem_signs] at h
    simp only [eval, wallNormal, wallOffset, zero_mul, add_zero, one_mul] at h
    simp only [hj, Nat.cast_zero, add_zero]
    unfold xObs
    constructor
    · intro h₀; linarith only [h.mp (by linarith only [h₀])]
    · intro h₀; linarith only [h.mpr (by linarith only [h₀])]
  have hy (k : Fin n) : ⌊yObs θ k.val p⌋ = ⌊yObs θ k.val q⌋ := by
    apply floor_eq_of_thresholds (b := yBase θ s k) (K := 6)
      (yBounds hp k).1 (by simpa using (yBounds hp k).2)
      (yBounds hq k).1 (by simpa using (yBounds hq k).2)
    intro j
    have h := Finset.ext_iff.mp heq (.inr (k,j))
    rw [mem_signs, mem_signs] at h
    simp only [eval, wallNormal, wallOffset] at h
    unfold yObs
    constructor
    · intro h₀; linarith only [h.mp (by linarith only [h₀])]
    · intro h₀; linarith only [h.mpr (by linarith only [h₀])]
  funext k
  apply Prod.ext
  · have hfirst (z : Point) :
        (1-θ ≤ Int.fract (xObs θ k.val z.1)) ↔
          ⌊xObs θ k.castSucc.val z.1⌋ + 1 ≤ ⌊xObs θ k.succ.val z.1⌋ := by
      rw [upperBitX]
      simp only [Fin.val_castSucc, Fin.val_succ]
      have hval : xObs θ (k.val + 1) z.1 = xObs θ k.val z.1 + θ := by
        unfold xObs
        push_cast
        ring
      rw [hval]
    simp only [halfOpenWord, hfirst, hx]
  · simp only [halfOpenWord, upperBitY, hy]

private theorem strip_card {n : ℕ} (θ : ℝ) (s : Fin n) :
    (stripWords θ n s).card ≤ 1 + (7*n+1) + (7*n+1).choose 2 := by
  classical
  let f (w : Word n) : Finset (Wall n) :=
    if h : w ∈ stripWords θ n s then
      signs wallNormal (wallOffset θ s) (Classical.choose (stripWitness h))
    else ∅
  have hi : (stripWords θ n s).card ≤ (signFamily wallNormal (wallOffset θ s)).card := by
    apply Finset.card_le_card_of_injOn f
    · intro w hw
      change w ∈ stripWords θ n s at hw
      simp only [f, dif_pos hw]
      exact mem_signFamily.mpr ⟨_, rfl⟩
    · intro u hu v hv H
      change u ∈ stripWords θ n s at hu
      change v ∈ stripWords θ n s at hv
      simp only [f, dif_pos hu, dif_pos hv] at H
      obtain ⟨hup, hue⟩ := Classical.choose_spec (stripWitness hu)
      obtain ⟨hvp, hve⟩ := Classical.choose_spec (stripWitness hv)
      exact hue.symm.trans ((code_eq_of_sign_eq hup hvp H).trans hve)
  have hw : Fintype.card (Wall n) = 7*n+1 := by simp [Wall]; ring
  exact hi.trans (by simpa only [hw] using signFamily_card wallNormal (wallOffset θ s))

private theorem box_covered {n : ℕ} (hn : 0 < n) {z : Point} (hz : InBox z) :
    ∃ s : Fin n, InStrip s z := by
  have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr hn
  have ha : 0 ≤ (n : ℝ)*z.1 := mul_nonneg hn'.le hz.1
  have hb : (n : ℝ)*z.1 < n := by
    simpa using mul_lt_mul_of_pos_left hz.2.1 hn'
  let s : Fin n := ⟨⌊(n : ℝ)*z.1⌋₊, (Nat.floor_lt ha).mpr hb⟩
  have hs0 : (s.val : ℝ) ≤ n*z.1 := Nat.floor_le ha
  have hs1 : (n : ℝ)*z.1 < (s.val : ℝ)+1 := Nat.lt_floor_add_one _
  refine ⟨s, ?_, ?_, hz.2.2⟩
  · exact (div_le_iff₀ hn').mpr (by simpa [mul_comm] using hs0)
  · exact (lt_div_iff₀ hn').mpr (by simpa [mul_comm] using hs1)

/-- Exact polynomial upper bound on all words on both axes, including words
at a partition edge or at an intersection of partition edges. -/
theorem fullWords_card_le (θ : ℝ) {n : ℕ} (hn : 0 < n) :
    (fullWords θ n).card ≤ n * (1 + (7*n+1) + (7*n+1).choose 2) := by
  classical
  have h : fullWords θ n ⊆ (univ : Finset (Fin n)).biUnion (stripWords θ n) := by
    intro w hw
    obtain ⟨z,hz,rfl⟩ : ∃ z, InBox z ∧ halfOpenWord θ n z = w := by
      simpa [fullWords] using hw
    obtain ⟨s,hs⟩ := box_covered hn hz
    exact mem_biUnion.mpr ⟨s, mem_univ s, by exact mem_filter.mpr ⟨mem_univ _, ⟨z,hs,rfl⟩⟩⟩
  calc
    (fullWords θ n).card ≤ _ := Finset.card_le_card h
    _ ≤ ∑ s : Fin n, (stripWords θ n s).card := Finset.card_biUnion_le
    _ ≤ ∑ _s : Fin n, (1 + (7*n+1) + (7*n+1).choose 2) :=
      Finset.sum_le_sum fun s _ => strip_card θ s
    _ = _ := by simp

end ManinSymbolic.Upper
