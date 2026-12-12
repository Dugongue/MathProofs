import Mathproof.ManinSelectorEdit
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-!
# A linear checksum that freezes a witness during verification

For each original test Qᵢ add the checksum of all data to M Qᵢ and
add another test consisting only of the checksum. A free data register
makes the checksum adjustable. Balance the tests with a final selector
whose coefficient is minus the sum of the others.

Every data edit increases the checksum by one. While some selectors
are on and others are off, its coefficient is nonzero and smaller than M
in absolute value. Thus no other change to the weighted sum can cancel
it. This works for unbounded integer witnesses and all integer tests.
-/

namespace ManinBilinear.ChecksumEdit

open SelectorEdit
open ProductEdit (Step)

variable {K I J : Type}

def checksum [Fintype I] (x : I → ℤ) : ℤ := ∑ i, x i

theorem checksum_step [Fintype I] {x y : I → ℤ} (h : Step x y) :
    checksum y = checksum x + 1 := by
  classical
  obtain ⟨i,hi,hj⟩ := h
  have he : ∑ j ∈ Finset.univ.erase i, y j = ∑ j ∈ Finset.univ.erase i, x j :=
    Finset.sum_congr rfl fun j hj' => hj j (Finset.mem_erase.mp hj').1
  unfold checksum
  rw [← Finset.sum_erase_add _ y (Finset.mem_univ i),
    ← Finset.sum_erase_add _ x (Finset.mem_univ i),he,hi,add_assoc]

variable [Fintype K]

def modulus (K : Type) [Fintype K] : ℤ := Fintype.card K + 1

theorem modulus_pos : 0 < modulus K := by
  unfold modulus
  omega

def tilt (s : Option K → ℤ) := ∑ i : K, (s (some i) - s none)

theorem tilt_bounds {s : Option K → ℤ} (h : bit s) :
    -(modulus K) < tilt s ∧ tilt s < modulus K := by
  have le : ∑ i : K, (-1 : ℤ) ≤ tilt s := by
    apply Finset.sum_le_sum
    intro i _
    have hp := h (some i)
    have hn := h none
    omega
  have ge : tilt s ≤ ∑ i : K, (1 : ℤ) := by
    apply Finset.sum_le_sum
    intro i _
    have hp := h (some i)
    have hn := h none
    omega
  simp at le ge
  unfold modulus
  omega

theorem tilt_ne {s : Option K → ℤ} (h : bit s) (h₀ : ¬ flat s 0) (h₁ : ¬ flat s 1) :
    tilt s ≠ 0 := by
  intro e
  unfold tilt at e
  rcases h none with h'|h'
  · have p (i : K) (_ : i ∈ Finset.univ) : 0 ≤ s (some i) - s none := by
      have := h (some i)
      omega
    have t := (Finset.sum_eq_zero_iff_of_nonneg p).mp e
    apply h₀
    rintro (_|i)
    · exact h'
    · have := t i (Finset.mem_univ _)
      omega
  · have p (i : K) (_ : i ∈ Finset.univ) : s (some i) - s none ≤ 0 := by
      have := h (some i)
      omega
    have t := (Finset.sum_eq_zero_iff_of_nonpos p).mp e
    apply h₁
    rintro (_|i)
    · exact h'
    · have := t i (Finset.mem_univ _)
      omega

def balance (r : K → ℤ) : Option K → ℤ
  | none => -∑ i, r i
  | some i => r i

theorem balanced (r : K → ℤ) : ∑ j, balance r j = 0 := by
  rw [Fintype.sum_option]
  simp [balance]

variable [Fintype I] (q : (I → ℤ) → K → ℤ)

def tests (d : I → ℤ) : Option K → ℤ :=
  balance (fun i => checksum d + modulus K * q d i)

def weighted (s : Option K → ℤ) (d : I → ℤ) :=
  ∑ i : K, (s (some i) - s none) * q d i

theorem score_eq {s : Option K → ℤ} (hs : bit s) (d : I → ℤ) :
    score (tests q) s d = 4 * (tilt s * checksum d + modulus K * weighted q s d) := by
  let r := fun i => checksum d + modulus K * q d i
  have ht (i) : term (tests q d i) (s i) = 4 * s i * balance r i := by
    change term (balance r i) (s i) = _
    rcases hs i with h|h <;> simp [term,h]
  unfold score
  simp only [ht]
  rw [Fintype.sum_option]
  simp only [balance]

  rw [mul_neg,Finset.mul_sum,← Finset.sum_neg_distrib,← Finset.sum_add_distrib]
  unfold tilt weighted
  rw [Finset.sum_mul,Finset.mul_sum,← Finset.sum_add_distrib,Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  unfold r
  ring

theorem frozen : Frozen (tests q) := by
  intro s hs h₀ h₁ x y he hx hy
  rw [score_eq q hs] at hx hy
  rw [checksum_step he] at hy
  have eq : tilt s + modulus K * (weighted q s y - weighted q s x) = 0 := by
    linarith
  obtain ⟨hl,hu⟩ := tilt_bounds hs
  have hp : 0 < modulus K := modulus_pos
  apply tilt_ne hs h₀ h₁
  generalize weighted q s y - weighted q s x = c at eq
  rcases lt_trichotomy c 0 with h|h|h
  · have he' : modulus K * c ≤ modulus K * (-1) :=
      mul_le_mul_of_nonneg_left (by omega) hp.le
    linarith
  · rw [h,mul_zero,add_zero] at eq
    exact eq
  · have he' : modulus K * 1 ≤ modulus K * c :=
      mul_le_mul_of_nonneg_left (by omega) hp.le
    linarith

def padded (Q : (I → ℤ) → J → ℤ) (d : Option I → ℤ) : Option J → ℤ
  | none => 0
  | some j => Q (fun i => d (some i)) j

variable [Fintype J] (Q : (I → ℤ) → J → ℤ)

theorem tests_iff :
    (∃ d, ∀ i, tests (padded Q) d i = 0) ↔ ∃ x, ∀ i, Q x i = 0 := by
  constructor
  · rintro ⟨d,h⟩
    have e : checksum d = 0 := by simpa [tests,balance,padded] using h (some none)
    refine ⟨fun i => d (some i),fun j => ?_⟩
    have hn : modulus (Option J) ≠ 0 := ne_of_gt modulus_pos
    simpa [tests,balance,padded,e,mul_eq_zero,hn] using h (some (some j))
  · rintro ⟨x,h⟩
    let d : Option I → ℤ := balance x
    have e : checksum d = 0 := balanced x
    have hz (i : Option J) : padded Q d i = 0 := by
      cases i with
      | none => rfl
      | some i => exact h i
    refine ⟨d,?_⟩
    rintro (_|j) <;> simp [tests,balance,e,hz]

theorem path_iff :
    ProductEdit.Chain (ok (tests (padded Q))) (point 0 0) (point 1 0) ↔
      ∃ x, ∀ i, Q x i = 0 :=
  (SelectorEdit.path_iff _ (frozen (padded Q)) (fun _ => balanced _)).trans (tests_iff Q)

end ManinBilinear.ChecksumEdit
