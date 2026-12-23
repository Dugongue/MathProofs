import Mathlib.Logic.Function.Iterate
import Mathlib.Data.Set.Finite.Lattice

/- Inspiration: deckard -/

namespace ThreeMoveBalance

open Function Set

abbrev State := ℕ × ℕ

inductive Move where
  | both | left | right
  deriving DecidableEq

open Move

structure System where
  a : ℕ
  b : ℕ
  ha : 0 < a
  hb : 0 < b
  step : State → State
  move : State → Move
  law : ∀ z, match move z with
    | both => step z = (z.1 + a, z.2 + a)
    | left => ((step z).1 + b, (step z).2) = z
    | right => ((step z).1, (step z).2 + b) = z

namespace System

variable (s : System) (z : State)

def D := s.a + s.a + s.b

def count (m : Move) : ℕ → ℕ
  | 0 => 0
  | n + 1 => count m n + if s.move (s.step^[n] z) = m then 1 else 0

def orbit := range (fun n : ℕ => s.step^[n] z)

theorem balance (n : ℕ) :
    s.count z both n + s.count z left n + s.count z right n = n ∧
    (s.step^[n] z).1 + s.b * s.count z left n = z.1 + s.a * s.count z both n ∧
    (s.step^[n] z).2 + s.b * s.count z right n = z.2 + s.a * s.count z both n := by
  induction n with
  | zero => simp [count]
  | succ n ih =>
    have h := s.law (s.step^[n] z)
    cases e : s.move (s.step^[n] z) <;>
      simp [e, Prod.ext_iff] at h <;>
      simp only [iterate_succ_apply', count, e, Nat.mul_add] <;>
      simp <;> omega

theorem excursion (n : ℕ) :
    s.D * s.count z both n + (z.1 + z.2) =
      s.b * n + ((s.step^[n] z).1 + (s.step^[n] z).2) := by
  obtain ⟨h, hx, hy⟩ := s.balance z n
  have e := congrArg (s.b * ·) h
  simp only [Nat.mul_add] at e
  simp only [D, Nat.add_mul]
  omega

private theorem finite_of_repeat {i j : ℕ} (lt : i < j) (eq : s.step^[i] z = s.step^[j] z) :
    (s.orbit z).Finite := by
  let w := (fun n : ℕ => s.step^[n] z) '' (↑(Finset.range j) : Set ℕ)
  have sub : ∀ n : ℕ, s.step^[n] z ∈ w := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      by_cases hn : n < j
      · exact ⟨n, Finset.mem_range.mpr hn, rfl⟩
      · have h : s.step^[n - j + i] z = s.step^[n] z := by
          rw [iterate_add_apply, eq, ← iterate_add_apply, Nat.sub_add_cancel (by omega)]
        exact h ▸ ih (n - j + i) (by omega)
  apply ((Finset.range j).finite_toSet.image (fun n : ℕ => s.step^[n] z)).subset
  rintro _ ⟨n, rfl⟩
  exact sub n

theorem escape (inf : (s.orbit z).Infinite) (k : ℕ) :
    ∃ N, ∀ n ≥ N, s.b * n + k < s.D * s.count z both n := by
  have inj : Injective (fun n : ℕ => s.step^[n] z) := by
    intro i j e
    rcases lt_trichotomy i j with h | h | h
    · exact (inf (s.finite_of_repeat z h e)).elim
    · exact h
    · exact (inf (s.finite_of_repeat z h e.symm)).elim
  let t := (↑(Finset.range (k + z.1 + z.2 + 1)) : Set ℕ)
  have ht : t.Finite := Finset.finite_toSet _
  have box := ht.biUnion (t := fun i => (fun j => (i, j)) '' t)
    (fun i _ => ht.image (fun j => (i, j)))
  obtain ⟨m, hm⟩ := (box.preimage inj.injOn).bddAbove
  refine ⟨m + 1, ?_⟩
  intro n hn
  by_contra h
  have e := s.excursion z n
  have hx : (s.step^[n] z).1 ∈ t := Finset.mem_range.mpr (by omega)
  have hy : (s.step^[n] z).2 ∈ t := Finset.mem_range.mpr (by omega)
  have : n ≤ m := hm (show s.step^[n] z ∈ ⋃ i ∈ t, (fun j => (i, j)) '' t from
    mem_iUnion₂.mpr ⟨_, hx, _, hy, rfl⟩)
  omega

theorem finite_iff_cofinal :
    (s.orbit z).Finite ↔
      ∃ k : ℕ, ∀ N : ℕ, ∃ n ≥ N, s.D * s.count z both n ≤ s.b * n + k := by
  constructor
  · intro h
    obtain ⟨k, hk⟩ := (h.image (fun p => p.1 + p.2)).bddAbove
    refine ⟨k, fun n => ⟨n, le_rfl, ?_⟩⟩
    have : (s.step^[n] z).1 + (s.step^[n] z).2 ≤ k :=
      hk ⟨_, ⟨n, rfl⟩, rfl⟩
    have := s.excursion z n
    omega
  · rintro ⟨k, hk⟩
    by_contra inf
    obtain ⟨N, hN⟩ := s.escape z inf k
    obtain ⟨n, hn, he⟩ := hk N
    exact (hN n hn).not_ge he

def target : Move → ℕ
  | both => s.b
  | left | right => s.a

private theorem side_bound {p q u l n k : ℕ}
    (bal : q + s.b * l = p + s.a * u)
    (hp : p ≤ k) (hq : q ≤ k)
    (ub : s.D * u ≤ s.b * n + k) (lb : s.b * n ≤ s.D * u + k) :
    s.D * l ≤ s.a * n + (s.D * k + s.a * k) ∧
    s.a * n ≤ s.D * l + (s.D * k + s.a * k) := by
  have e := congrArg (s.D * ·) bal
  simp only [Nat.mul_add, Nat.mul_left_comm s.D s.b, Nat.mul_left_comm s.D s.a] at e
  have hp' := Nat.mul_le_mul_left s.D hp
  have hq' := Nat.mul_le_mul_left s.D hq
  have hu := Nat.mul_le_mul_left s.a ub
  have hl := Nat.mul_le_mul_left s.a lb
  simp only [Nat.mul_add, Nat.mul_left_comm s.a s.b] at hu hl
  have h := Nat.mul_le_mul_right (s.D * k + s.a * k) (show 1 ≤ s.b from s.hb)
  rw [Nat.one_mul] at h
  constructor <;> apply Nat.le_of_mul_le_mul_left _ s.hb <;> rw [Nat.mul_add] <;> omega

theorem finite_iff_discrepancy :
    (s.orbit z).Finite ↔ ∃ K : ℕ, ∀ n : ℕ, ∀ m : Move,
      s.D * s.count z m n ≤ s.target m * n + K ∧
      s.target m * n ≤ s.D * s.count z m n + K := by
  constructor
  · intro h
    obtain ⟨k, hk⟩ := (h.image (fun p => p.1 + p.2)).bddAbove
    have hp : z.1 + z.2 ≤ k := hk ⟨z, ⟨0, rfl⟩, rfl⟩
    refine ⟨k + (s.D * k + s.a * k), ?_⟩
    intro n m
    have hq : (s.step^[n] z).1 + (s.step^[n] z).2 ≤ k :=
      hk ⟨_, ⟨n, rfl⟩, rfl⟩
    obtain ⟨_, hx, hy⟩ := s.balance z n
    have e := s.excursion z n
    have hu : s.D * s.count z both n ≤ s.b * n + k := by omega
    have hl : s.b * n ≤ s.D * s.count z both n + k := by omega
    have bx := s.side_bound hx (by omega : z.1 ≤ k) (by omega) hu hl
    have by' := s.side_bound hy (by omega : z.2 ≤ k) (by omega) hu hl
    cases m <;> simp only [target] <;> omega
  · rintro ⟨K, h⟩
    exact (s.finite_iff_cofinal z).mpr ⟨K, fun n => ⟨n, le_rfl, (h n both).1⟩⟩


theorem return_iff (n : ℕ) :
    s.step^[n] z = z ↔ ∃ k : ℕ,
      s.count z both n = s.b / Nat.gcd s.a s.b * k ∧
      s.count z left n = s.a / Nat.gcd s.a s.b * k ∧
      s.count z right n = s.a / Nat.gcd s.a s.b * k := by
  obtain ⟨_, hx, hy⟩ := s.balance z n
  let g := Nat.gcd s.a s.b
  have hg : 0 < g := Nat.gcd_pos_of_pos_left _ s.ha
  have hg1 : g * (s.a / g) = s.a := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have hg2 : g * (s.b / g) = s.b := Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)
  have swap (k : ℕ) : s.a * (s.b / g * k) = s.b * (s.a / g * k) := by
    rw [← Nat.mul_assoc, ← Nat.mul_assoc]
    congr 1
    calc
      _ = g * (s.a / g) * (s.b / g) := by rw [hg1]
      _ = g * (s.b / g) * (s.a / g) := by ac_rfl
      _ = _ := by rw [hg2]
  constructor
  · intro h
    rw [h] at hx hy
    have eq : s.a * s.count z both n = s.b * s.count z left n := by omega
    have red : s.a / g * s.count z both n = s.b / g * s.count z left n := by
      apply Nat.eq_of_mul_eq_mul_left hg
      rw [← Nat.mul_assoc, ← Nat.mul_assoc, hg1, hg2, eq]
    obtain ⟨k, hk⟩ := (Nat.coprime_div_gcd_div_gcd hg).symm.dvd_of_dvd_mul_left
      (show s.b / g ∣ s.a / g * s.count z both n from ⟨_, red⟩)
    rw [hk, swap] at hx hy
    unfold g at hx hy
    exact ⟨k, hk, Nat.eq_of_mul_eq_mul_left s.hb (by omega),
      Nat.eq_of_mul_eq_mul_left s.hb (by omega)⟩
  · rintro ⟨k, hu, hl, hr⟩
    rw [hu, hl, swap] at hx
    rw [hu, hr, swap] at hy
    unfold g at hx hy
    exact Prod.ext (by omega) (by omega)

theorem period_divides {n : ℕ} (h : s.step^[n] z = z) :
    (s.b / Nat.gcd s.a s.b + s.a / Nat.gcd s.a s.b + s.a / Nat.gcd s.a s.b) ∣ n := by
  obtain ⟨k, hu, hl, hr⟩ := (s.return_iff z n).mp h
  refine ⟨k, ?_⟩
  have e := (s.balance z n).1.symm
  rw [hu, hl, hr] at e
  rw [Nat.add_mul, Nat.add_mul]
  exact e

end System
end ThreeMoveBalance
