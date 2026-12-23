import Mathlib.Logic.Function.Iterate
import Mathlib.Data.Set.Finite.Lattice

/-!
# Asynchronous observation of deterministic orbits

A relation may be checked only at pairs of late times. No bound on gaps,
canonical synchronizing sequence or injective encoding is needed.
-/

namespace OrbitSampling

open Function Set

variable {X Y : Type*} {f : X → X} {g : Y → Y} {x : X} {y : Y}

def orbit (f : X → X) (x : X) : Set X := range (fun n : ℕ => f^[n] x)

private theorem finite_of_repeat {i j : ℕ} (hij : i < j) (h : f^[i] x = f^[j] x) :
    (orbit f x).Finite := by
  let s := (fun n : ℕ => f^[n] x) '' (↑(Finset.range j) : Set ℕ)
  have sub : ∀ n : ℕ, f^[n] x ∈ s := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      by_cases hn : n < j
      · exact ⟨n, Finset.mem_range.mpr hn, rfl⟩
      · have eq : f^[n - j + i] x = f^[n] x := by
          rw [iterate_add_apply, h, ← iterate_add_apply, Nat.sub_add_cancel (by omega)]
        exact eq ▸ ih (n - j + i) (by omega)
  apply ((Finset.range j).finite_toSet.image (fun n : ℕ => f^[n] x)).subset
  rintro _ ⟨n, rfl⟩
  exact sub n

/-- An orbit is finite precisely when some finite window of states is visited
at arbitrarily late times. -/
theorem finite_iff_revisit :
    (orbit f x).Finite ↔ ∃ s : Set X, s.Finite ∧ ∀ k : ℕ, ∃ n ≥ k, f^[n] x ∈ s := by
  refine ⟨fun h => ⟨_, h, fun k => ⟨k, le_rfl, k, rfl⟩⟩, ?_⟩
  rintro ⟨s, hs, visits⟩
  by_contra hn
  have hinj : Injective (fun n : ℕ => f^[n] x) := by
    intro i j he
    rcases lt_trichotomy i j with lt | eq | gt
    · exact (hn (finite_of_repeat lt he)).elim
    · exact eq
    · exact (hn (finite_of_repeat gt he.symm)).elim
  obtain ⟨b, hb⟩ := (hs.preimage hinj.injOn).bddAbove
  obtain ⟨n, hbn, hn'⟩ := visits (b + 1)
  have : n ≤ b := hb (show n ∈ (fun i : ℕ => f^[i] x) ⁻¹' s from hn')
  omega

/-- Matching time pairs may depend on the requested horizon. -/
def Cofinal (f : X → X) (g : Y → Y) (R : X → Y → Prop) (x : X) (y : Y) : Prop :=
  ∀ k : ℕ, ∃ i j : ℕ, k ≤ i ∧ k ≤ j ∧ R (f^[i] x) (g^[j] y)

variable {R : X → Y → Prop}

theorem Cofinal.flip (h : Cofinal f g R x y) : Cofinal g f (fun b a => R a b) y x := by
  intro k
  obtain ⟨i, j, hi, hj, hR⟩ := h k
  exact ⟨j, i, hj, hi, hR⟩

theorem Cofinal.finite (h : Cofinal f g R x y)
    (fib : ∀ a, {b | R a b}.Finite) (hx : (orbit f x).Finite) :
    (orbit g y).Finite := by
  refine finite_iff_revisit.mpr ⟨⋃ a ∈ orbit f x, {b | R a b}, hx.biUnion (fun a _ => fib a), ?_⟩
  intro k
  obtain ⟨i, j, _, hj, hR⟩ := h k
  exact ⟨j, hj, mem_iUnion₂.mpr ⟨f^[i] x, ⟨i, rfl⟩, hR⟩⟩

theorem Cofinal.reaches {P : X → Prop} {Q : Y → Prop} (h : Cofinal f g R x y)
    (stable : ∀ a, P a → P (f a)) (obs : ∀ a b, R a b → P a → Q b)
    (hit : ∃ n : ℕ, P (f^[n] x)) : ∃ n : ℕ, Q (g^[n] y) := by
  obtain ⟨n, hn⟩ := hit
  obtain ⟨i, j, hi, _, hR⟩ := h n
  refine ⟨j, obs _ _ hR ?_⟩
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hi
  clear hR hi
  induction d with
  | zero => exact hn
  | succ d ih =>
    rw [Nat.add_succ, iterate_succ_apply']
    exact stable _ ih

/-- Finite fibers suffice in the relevant direction for finiteness.
Observation of stable predicates needs no fiber hypothesis. -/
theorem cofinal_transfer {P : X → Prop} {Q : Y → Prop} (h : Cofinal f g R x y)
    (right : ∀ a, {b | R a b}.Finite) (left : ∀ b, {a | R a b}.Finite)
    (hp : ∀ a, P a → P (f a)) (hq : ∀ b, Q b → Q (g b))
    (obs : ∀ a b, R a b → (P a ↔ Q b)) :
    ((orbit f x).Finite ↔ (orbit g y).Finite) ∧
      ((∃ n : ℕ, P (f^[n] x)) ↔ ∃ n : ℕ, Q (g^[n] y)) :=
  ⟨⟨h.finite right, h.flip.finite left⟩,
    ⟨h.reaches hp (fun a b r => (obs a b r).mp),
      h.flip.reaches hq (fun b a r => (obs a b r).mpr)⟩⟩

/-- A two-sided return with arbitrary positive durations yields cofinal matches. -/
theorem cofinal_of_blocks (start : R x y)
    (step : ∀ a b, R a b → ∃ i j : ℕ, 0 < i ∧ 0 < j ∧ R (f^[i] a) (g^[j] b)) :
    Cofinal f g R x y := by
  intro k
  induction k with
  | zero => exact ⟨0, 0, le_rfl, le_rfl, start⟩
  | succ k ih =>
    obtain ⟨i, j, hi, hj, hr⟩ := ih
    obtain ⟨u, v, hu, hv, hs⟩ := step _ _ hr
    exact ⟨u + i, v + j, by omega, by omega, by simpa only [iterate_add_apply] using hs⟩

theorem block_transfer {P : X → Prop} {Q : Y → Prop} (start : R x y)
    (step : ∀ a b, R a b → ∃ i j : ℕ, 0 < i ∧ 0 < j ∧ R (f^[i] a) (g^[j] b))
    (right : ∀ a, {b | R a b}.Finite) (left : ∀ b, {a | R a b}.Finite)
    (hp : ∀ a, P a → P (f a)) (hq : ∀ b, Q b → Q (g b))
    (obs : ∀ a b, R a b → (P a ↔ Q b)) :
    ((orbit f x).Finite ↔ (orbit g y).Finite) ∧
      ((∃ n : ℕ, P (f^[n] x)) ↔ ∃ n : ℕ, Q (g^[n] y)) :=
  cofinal_transfer (cofinal_of_blocks start step) right left hp hq obs

end OrbitSampling
