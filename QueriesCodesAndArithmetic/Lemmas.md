# Five supporting lemmas in Lean

These lemmas have been checked in Lean 4.33.0 with Mathlib. Each covers one step in a written argument.

* **cornerProduct** reconstructs unique normalized factors from the partial transpose identity.
* **onePerLabel** proves that deletion by a positive difference set keeps exactly one representative per attained label, assuming the stated difference test.
* **separatedSite** finds a separating coordinate surviving two sets of changes.
* **maskCovariance** verifies the conditional expectation identity for the centered mask.
* **lightCoordinate** proves the exponent estimate for a coordinate whose projection weight is at most one half.

The complete theorems in the accompanying notes are mathematical proofs for review. The code below can be saved verbatim as a Lean file.

~~~lean
import Mathlib.Data.Nat.Find
import Mathlib.Data.Finset.Card
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Group.Defs
import Mathlib.Logic.ExistsUnique

theorem cornerProduct {R I J : Type} [MulOneClass R] (a : I) (b : J)
    (x : I → J → R) (h : x a b = 1)
    (swap : ∀ i j, x i j * x a b = x a j * x i b) :
    ∃! p : (I → R) × (J → R), p.1 a = 1 ∧ p.2 b = 1 ∧
      ∀ i j, x i j = p.2 j * p.1 i := by
  refine ⟨(fun i => x i b, fun j => x a j), ⟨h, h, ?_⟩, ?_⟩
  · intro i j
    have e := swap i j
    rw [h, mul_one] at e
    exact e
  · intro p hp
    apply Prod.ext
    · funext i
      have e := hp.2.2 i b
      rw [hp.2.1, one_mul] at e
      exact e.symm
    · funext j
      have e := hp.2.2 a j
      rw [hp.1, mul_one] at e
      exact e.symm

theorem onePerLabel (S R : Set ℕ) (f : ℕ → ℕ) (h0 : 0 ∉ R)
    (h : ∀ a ∈ S, ∀ b ∈ S, a < b → (b - a ∈ R ↔ f a = f b))
    (x : ℕ) (hx : ∃ a ∈ S, f a = x) :
    ∃! b, b ∈ S ∧ f b = x ∧ ¬ ∃ a ∈ S, ∃ r ∈ R, a + r = b := by
  classical
  let b := Nat.find hx
  have hb : b ∈ S ∧ f b = x := Nat.find_spec hx
  refine ⟨b, ⟨hb.1, hb.2, ?_⟩, ?_⟩
  · rintro ⟨a, ha, r, hr, e⟩
    have hn : r ≠ 0 := fun he => h0 (he ▸ hr)
    have lt : a < b := by omega
    have hr' : b - a ∈ R := (show r = b - a by omega) ▸ hr
    have hf := (h a ha b hb.1 lt).mp hr'
    exact Nat.find_min hx lt ⟨ha, hf.trans hb.2⟩
  · rintro c ⟨hc, hfc, hnc⟩
    have hbc : b ≤ c := Nat.find_min' hx ⟨hc, hfc⟩
    by_contra ne
    have lt : b < c := by omega
    exact hnc ⟨b, hb.1, c - b, (h b hb.1 c hc lt).mpr
      (hb.2.trans hfc.symm), by omega⟩

theorem separatedSite {n w : ℕ} (D X Y : Finset (Fin n))
    (hd : 2*w < D.card) (hx : X.card ≤ w) (hy : Y.card ≤ w) :
    ∃ i ∈ D, i ∉ X ∧ i ∉ Y := by
  by_contra bad
  have sub : D ⊆ X ∪ Y := by
    intro i hi
    by_cases h : i ∈ X
    · exact Finset.mem_union.mpr (Or.inl h)
    · exact Finset.mem_union.mpr (Or.inr (by
        by_contra h'
        exact bad ⟨i, hi, h, h'⟩))
  have h := Finset.card_le_card sub
  have g := Finset.card_union_le X Y
  omega

theorem maskCovariance (p a b : ℝ) :
    p * (1-p) * a + (1-p) * (-p) * b = p * (1-p) * (a-b) := by
  ring

theorem lightCoordinate (a m t h : ℝ) (hh : h ≤ 1/2)
    (ht : t^2 ≤ a^2) :
    -(2*a^2+2*m^2) ≤ t^2/2 - (t-m)^2/(2*(1-h)) := by
  have hs : (t-m)^2 ≤ 2*a^2 + 2*m^2 := by
    nlinarith [sq_nonneg (t+m)]
  have hp : 0 < 2*(1-h) := by linarith
  have hv : (t-m)^2 / (2*(1-h)) ≤ (t-m)^2 := by
    apply (div_le_iff₀ hp).mpr
    nlinarith [mul_nonneg (sq_nonneg (t-m)) (show 0 ≤ 1-2*h by linarith)]
  linarith [sq_nonneg t]
~~~
