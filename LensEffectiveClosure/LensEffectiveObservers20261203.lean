import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Finite observers for framed tensor isomorphism

Let two bilinear maps have first-mode frames indexed by the same list
0,…,s. Their slices are Aᵢ : V → W and A'ᵢ : V' → W'. Assume A₀ and A'₀
are invertible. The remaining markings are a vector v and linear form λ
on V, and v' and λ' on V'. Put Bᵢ = A₀⁻¹Aᵢ and B'ᵢ = (A'₀)⁻¹A'ᵢ for
i > 0. The frame is to be preserved; the second and third changes of
basis are unknown. Assume the orbit of v spans V and the orbit of λ in the
dual spans V*, and impose the analogous hypotheses on the other map.
These two promises can be tested by the span algorithm below.

Then the infinite tests λ B_w v = λ' B'_w v' for all words w are equivalent
to a marked isomorphism, and one can recover the changes of basis using
at most D retained tests and at most 1+sD candidate transitions,
where D = dim V + dim V'. This is deterministic bit-polynomial for a
fixed finite field with explicit entries.

Form the paired vectors x_w = (B_w v, B'_w v'). Start by processing x_empty,
and for every newly independent vector process its images under the s
paired transitions. Keep each vector that enlarges the span. At termination,
the retained span H contains the seed and is invariant, so it is exactly
the span of all x_w. In particular, the test functional h(a,b) =
λ(a) − λ'(b) need vanish only on the retained basis. If a test fails,
remember the predecessor and last letter to recover a word of length
at most D. In dense coordinates, incremental elimination and transition
evaluation use O((s+1)D³) field operations after slice normalization.
The same procedure on a single realization and on its dual verifies
reachability and observability.

If h vanishes on H, both projections of H are onto by reachability.
If (0,b) belongs to H, invariance and h = 0 give λ'B'_w b = 0 for every
word, so b = 0 by observability. The other projection is injective
by the symmetric argument. Thus H is the graph of an invertible map S
that carries v to v', satisfies λ'S = λ, and intertwines each Bᵢ. Recover
S by projecting the paired basis to the two modes and solving a linear
system. Take R = A'₀SA₀⁻¹ to obtain A'ᵢS = RAᵢ for every i, including 0.
Conversely any marked isomorphism gives such an S and hence equality of
every observation. For example, a nilpotent shift with the first cyclic
vector and the last coordinate functional gives reachable and observable
inputs of arbitrarily large dimension.

The linear realization argument is classical in weighted automata
(Schützenberger; see Stefan Kiefer, https://arxiv.org/abs/2009.01217).
The application here is to framed tensor slices with explicit isomorphism
recovery. The Lean theorems prove the finite word cutoff and the sufficiency
of selected generators of a transition-invariant span.
-/

namespace LensEffectiveObservers

variable {K M A : Type*} [Field K] [AddCommGroup M] [Module K M]

/-- A word of linear transitions applied to an initial state. -/
def run (step : A → M →ₗ[K] M) (seed : M) : List A → M
  | [] => seed
  | a :: w => step a (run step seed w)

/-- The span reached by words of bounded length. -/
def cut (step : A → M →ₗ[K] M) (seed : M) (n : ℕ) : Submodule K M :=
  Submodule.span K {x | ∃ w : List A, w.length ≤ n ∧ run step seed w = x}

theorem finite_word_checks [FiniteDimensional K M]
    (step : A → M →ₗ[K] M) (seed : M) (observe : M →ₗ[K] K) :
    (∀ w : List A, observe (run step seed w) = 0) ↔
      (∀ w : List A, w.length ≤ Module.finrank K M → observe (run step seed w) = 0) := by
  constructor
  · intro h w _
    exact h w
  · intro h
    have mono : Monotone (cut step seed) := by
      intro n m hnm
      apply Submodule.span_mono
      rintro _ ⟨w, hw, rfl⟩
      exact ⟨w, hw.trans hnm, rfl⟩
    have stable : ∃ n ≤ Module.finrank K M, cut step seed n = cut step seed (n + 1) := by
      by_contra! hn
      have rankLower (n : ℕ) (bound : n ≤ Module.finrank K M + 1) :
          n ≤ Module.finrank K (cut step seed n) := by
        induction n with
        | zero => exact Nat.zero_le _
        | succ n ih =>
          have strict : cut step seed n < cut step seed (n + 1) :=
            lt_of_le_of_ne (mono (Nat.le_succ n)) (hn n (by omega))
          have rise := Submodule.finrank_lt_finrank_of_lt strict
          have lower := ih (by omega)
          omega
      have above := rankLower (Module.finrank K M + 1) (Nat.le_refl _)
      have below := Submodule.finrank_le (cut step seed (Module.finrank K M + 1))
      omega
    obtain ⟨n, hnd, hn⟩ := stable
    have preserve (a : A) :
        cut step seed n ≤ (cut step seed n).comap (step a) := by
      apply Submodule.span_le.mpr
      rintro _ ⟨w, hw, rfl⟩
      change step a (run step seed w) ∈ cut step seed n
      rw [hn]
      exact Submodule.subset_span ⟨a :: w, by simpa using Nat.succ_le_succ hw, rfl⟩
    have reached (w : List A) : run step seed w ∈ cut step seed n := by
      induction w with
      | nil => exact Submodule.subset_span ⟨[], Nat.zero_le _, rfl⟩
      | cons a w ih => exact preserve a ih
    have vanishes : cut step seed n ≤ LinearMap.ker observe := by
      apply Submodule.span_le.mpr
      rintro _ ⟨w, hw, rfl⟩
      exact LinearMap.mem_ker.mpr (h w (hw.trans hnd))
    intro w
    exact LinearMap.mem_ker.mp (vanishes (reached w))

/-- A closed span of selected states suffices for all word observations. -/
theorem selected_word_checks (step : A → M →ₗ[K] M) (seed : M) (observe : M →ₗ[K] K)
    (selected : Finset M)
    (initial : seed ∈ Submodule.span K (selected : Set M))
    (closed : ∀ a x, x ∈ selected → step a x ∈ Submodule.span K (selected : Set M))
    (checks : ∀ x ∈ selected, observe x = 0) :
    ∀ w : List A, observe (run step seed w) = 0 := by
  have stable (a : A) : Submodule.span K (selected : Set M) ≤
      (Submodule.span K (selected : Set M)).comap (step a) :=
    Submodule.span_le.mpr (fun x hx => closed a x hx)
  have reached (w : List A) : run step seed w ∈ Submodule.span K (selected : Set M) := by
    induction w with
    | nil => exact initial
    | cons a w ih => exact stable a ih
  have vanishes : Submodule.span K (selected : Set M) ≤ LinearMap.ker observe :=
    Submodule.span_le.mpr (fun x hx => LinearMap.mem_ker.mpr (checks x hx))
  exact fun w => LinearMap.mem_ker.mp (vanishes (reached w))

end LensEffectiveObservers
