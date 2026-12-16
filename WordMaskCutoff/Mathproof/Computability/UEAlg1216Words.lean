import Mathproof.Computability.EngineCoverage
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# A finite length cutoff for adaptive linear tests on words

A linear map realizes each question by retaining its input state on a true
reply and killing it on a false reply. A linear residual tests each answer.
The same length bound works for every tree, regardless of price or depth.
-/

namespace UEWordCutoff
open EngineCoverage Module

theorem allStates {K V I : Type} [Field K] [AddCommGroup V] [Module K V]
    [FiniteDimensional K V] (state : List I → V) (step : I → V →ₗ[K] V)
    (law : ∀ i w, state (i :: w) = step i (state w)) :
    ∀ w, state w ∈ Submodule.span K {v | ∃ u, u.length < finrank K V ∧ state u = v} := by
  let L := fun n : Nat => Submodule.span K {v | ∃ u, u.length < n ∧ state u = v}
  have monoL {n m : Nat} (h : n ≤ m) : L n ≤ L m := by
    apply Submodule.span_mono
    rintro _ ⟨u, hu, rfl⟩
    exact ⟨u, Nat.lt_of_lt_of_le hu h, rfl⟩
  by_cases stable : ∃ n < finrank K V, L n = L (n+1)
  · obtain ⟨n, hn, he⟩ := stable
    have stays (i : I) : L n ≤ (L n).comap (step i) := by
      apply Submodule.span_le.mpr
      rintro _ ⟨u, hu, rfl⟩
      change step i (state u) ∈ L n
      rw [← law, he]
      exact Submodule.subset_span ⟨i :: u, Nat.succ_lt_succ hu, rfl⟩
    have inside (w : List I) : state w ∈ L n := by
      induction w with
      | nil =>
        rw [he]
        exact Submodule.subset_span ⟨[], Nat.zero_lt_succ n, rfl⟩
      | cons i w ih =>
        rw [law]
        exact stays i ih
    exact fun w => monoL hn.le (inside w)
  · have grow (n : Nat) (hn : n ≤ finrank K V) : n ≤ finrank K (L n) := by
      induction n with
      | zero => exact Nat.zero_le _
      | succ n ih =>
        have h : L n < L (n+1) := lt_of_le_of_ne (monoL (Nat.le_succ n))
          (fun he => stable ⟨n, hn, he⟩)
        exact Nat.succ_le_of_lt (Nat.lt_of_le_of_lt (ih (Nat.le_of_succ_le hn))
          (Submodule.finrank_lt_finrank_of_lt h))
    have topL : L (finrank K V) = ⊤ :=
      Submodule.eq_top_of_finrank_eq (Nat.le_antisymm (Submodule.finrank_le _) (grow _ le_rfl))
    intro w
    change state w ∈ L (finrank K V)
    rw [topL]
    exact Submodule.mem_top

theorem residual {K V X A Q : Type} [Field K] [AddCommGroup V] [Module K V]
    (state : X → V) (read : Q → X → Bool) (proj : Q → V →ₗ[K] V)
    (mask : ∀ q x, proj q (state x) = if read q x then state x else 0)
    (bad : A → V →ₗ[K] K) (t : Tree Q A) :
    ∃ f : V →ₗ[K] K, ∀ x, f (state x) = bad (t.run read x) (state x) := by
  induction t with
  | stop a => exact ⟨bad a, fun _ => rfl⟩
  | ask q l r ihl ihr =>
    obtain ⟨f, hf⟩ := ihl
    obtain ⟨g, hg⟩ := ihr
    refine ⟨f + (g - f).comp (proj q), ?_⟩
    intro x
    cases h : read q x <;> simp [Tree.run, mask, h, hf, hg]

theorem budgetCutoff {K V I A Q : Type} [Field K] [AddCommGroup V] [Module K V]
    [FiniteDimensional K V] (state : List I → V) (step : I → V →ₗ[K] V)
    (law : ∀ i w, state (i :: w) = step i (state w))
    (read : Q → List I → Bool) (proj : Q → V →ₗ[K] V)
    (mask : ∀ q w, proj q (state w) = if read q w then state w else 0)
    (bad : A → V →ₗ[K] K) (legal : List I → Prop) (good : List I → A → Prop)
    (valid : ∀ w a, (legal w → good w a) ↔ bad a (state w) = 0)
    (price : Q → Nat) (b : Nat) :
    Feasible read price good legal b ↔
    Feasible read price good (fun w => legal w ∧ w.length < finrank K V) b := by
  rw [exactBudget, exactBudget]
  constructor
  · rintro ⟨t, ht, ok⟩
    exact ⟨t, ht, fun w hw => ok w hw.1⟩
  · rintro ⟨t, ht, ok⟩
    obtain ⟨f, hf⟩ := residual state read proj mask bad t
    have vanish : Submodule.span K {v | ∃ u, u.length < finrank K V ∧ state u = v} ≤
        LinearMap.ker f := by
      apply Submodule.span_le.mpr
      rintro _ ⟨u, hu, rfl⟩
      change f (state u) = 0
      rw [hf]
      exact (valid u _).mp (fun h => ok u ⟨h, hu⟩)
    refine ⟨t, ht, ?_⟩
    intro w
    apply (valid w _).mpr
    rw [← hf]
    exact vanish (allStates state step law w)

end UEWordCutoff
