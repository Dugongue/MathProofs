import Mathlib.LinearAlgebra.Matrix.Rank

/-!
# Two-site prices and interpolation on a path

In the two-site specialization of OpenAI's *Euclidean geometry in the asymptotic
spectrum of tensors*, the spectral value before taking logarithms is matrix rank.
Collapsing either edge of a three-site path gives two such tests. They suffice
simultaneously. Moreover the middle tensor can be sampled from the original one.
Working with the value itself also covers the zero tensor and empty index sets.
-/

namespace PathPricing

open Matrix Module Submodule

variable {K A B C : Type} [Field K] [Fintype A] [Fintype B] [Fintype C]

def leftCut (T : A → B → C → K) : Matrix A (B × C) K :=
  Matrix.of fun a p => T a p.1 p.2

def rightCut (T : A → B → C → K) : Matrix C (A × B) K :=
  Matrix.of fun c p => T p.1 p.2 c

def Realizes (T : A → B → C → K) (r s : ℕ) : Prop :=
  ∃ (L : A → Fin r → K) (G : Fin r → B → Fin s → K) (R : C → Fin s → K),
    ∀ a b c, T a b c = ∑ i, L a i * ∑ j, R c j * G i b j

/-- Select as many actual rows as the rank, and interpolate every row. -/
theorem interpolate (M : Matrix A B K) :
    ∃ (p : Fin M.rank → A) (L : A → Fin M.rank → K),
      ∀ a b, M a b = ∑ i, L a i * M (p i) b := by
  classical
  rw [← M.rank_transpose, Matrix.rank_eq_finrank_span_cols]
  obtain ⟨f, hf, hspan, _⟩ := exists_fun_fin_finrank_span_eq K (Set.range Mᵀ.col)
  choose p hp using hf
  have h (a : A) : Mᵀ.col a ∈ span K (Set.range f) := by
    rw [hspan]
    exact subset_span (Set.mem_range_self a)
  choose L hL using fun a => (mem_span_range_iff_exists_fun K).mp (h a)
  refine ⟨p, L, fun a b => ?_⟩
  have e := congrFun (hL a).symm b
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, ← hp] at e
  exact e

omit [Fintype A] in
theorem factor_bound (M : Matrix A B K) {r : ℕ} (U : A → Fin r → K)
    (V : Fin r → B → K) (h : ∀ a b, M a b = ∑ i, U a i * V i b) :
    M.rank ≤ r := by
  have he : M = Matrix.of U * Matrix.of V := by
    ext a b
    exact h a b
  rw [he]
  exact (Matrix.rank_mul_le_left _ _).trans
    ((Matrix.rank_le_card_width _).trans (Fintype.card_fin r).le)

/-- Simultaneous interpolation uses the same sampled rectangle in every slice. -/
theorem sample_path (T : A → B → C → K) :
    ∃ (p : Fin (leftCut T).rank → A) (q : Fin (rightCut T).rank → C)
      (L : A → Fin (leftCut T).rank → K) (R : C → Fin (rightCut T).rank → K),
      ∀ a b c, T a b c = ∑ i, L a i * ∑ j, R c j * T (p i) b (q j) := by
  obtain ⟨p, L, hl⟩ := interpolate (leftCut T)
  obtain ⟨q, R, hr⟩ := interpolate (rightCut T)
  refine ⟨p, q, L, R, fun a b c => (hl a (b,c)).trans ?_⟩
  exact Finset.sum_congr rfl fun i _ => congrArg (L a i * ·) (hr c (p i,b))

theorem path_capacity {K A B C : Type} [Field K] [Fintype A] [Fintype B] [Fintype C]
    (T : A → B → C → K) (m n : ℕ) :
    (∃ r ≤ m, ∃ s ≤ n, Realizes T r s) ↔
      (leftCut T).rank ≤ m ∧ (rightCut T).rank ≤ n := by
  constructor
  · rintro ⟨r, hr, s, hs, L, G, R, h⟩
    constructor
    · refine le_trans (factor_bound (leftCut T) L
        (fun i p => ∑ j, R p.2 j * G i p.1 j) ?_) hr
      exact fun a p => h a p.1 p.2
    · refine le_trans (factor_bound (rightCut T) R
        (fun j p => ∑ i, L p.1 i * G i p.2 j) ?_) hs
      rintro c ⟨a,b⟩
      change T a b c = ∑ j, R c j * ∑ i, L a i * G i b j
      rw [h]
      simp only [Finset.mul_sum]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun j _ =>
        Finset.sum_congr rfl fun i _ => mul_left_comm _ _ _
  · rintro ⟨hm, hn⟩
    obtain ⟨p, q, L, R, h⟩ := sample_path T
    exact ⟨_, hm, _, hn, L, fun i b j => T (p i) b (q j), R, h⟩

end PathPricing
