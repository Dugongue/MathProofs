# Proofs

Status: informal, not independently audited. "Base package": FixedObjectUniversalityForDecisionProblems. ∅^{(k)} is the k-th jump; by Post's theorem, Σ₁^{∅^{(k)}} = Σ⁰_{k+1} uniformly. ∀^∞ m φ means ∃p ∀m > p φ, and ∃^∞ m φ means ∀p ∃m > p φ.

## 1. Relativised Inf and Cof

**Lemma 1.1.** For every oracle A there are computable functions (independent of A) witnessing:
(a) for every Π₂^A set Y ⊆ ℕ × ℕ^r, uniformly in a Π₂^A-index of Y, a computable h with (n, z̄) ∈ Y ⟺ W^A_{h(n, z̄)} is infinite;
(b) for every Σ₃^A set Y, uniformly, a computable g with (n, z̄) ∈ Y ⟺ W^A_{g(n, z̄)} is cofinite.

*Proof.* These are the Π₂- and Σ₃-completeness of Inf and Cof (Soare IV.3.2 and IV.3.5). The proofs build W_{h(x)}, W_{g(x)} by s-m-n from the defining formula of Y and use the oracle only inside the enumerations, so they relativise with computable h, g. ∎

## 2. Normal form (Theorem 1)

Write F_j(V) = {n : ∀^∞ m₁ … ∀^∞ m_j V(n, m₁, …, m_j)} and G_j(V) = {n : ∃^∞ m₀ ∀^∞ m₁ … ∀^∞ m_j V(n, m₀, …, m_j)}.

**Theorem 1.** For all j ≥ 0: {F_j(V) : V c.e.} = Σ⁰_{2j+1} and {G_j(V) : V c.e.} = Π⁰_{2j+2}, with computable passage between indices in both directions. The same holds with parameters: for c.e. V ⊆ ℕ^{s} × ℕ × ℕ^{j}, the relation {(z̄, n) : ∀^∞ m̄ V(z̄, n, m̄)} ranges over all Σ⁰_{2j+1} relations.

*Proof.* Upper bounds: ∀^∞ applied to a Σ⁰_k relation is ∃∀ in front of Σ⁰_k. For k = 1 this is Σ⁰₃; in general ∀^∞(Σ⁰_{2i+1}) ⊆ Σ⁰_{2i+3}. Induction gives F_j(V) ∈ Σ⁰_{2j+1}. Likewise ∃^∞(Σ⁰_{2j+1}) = ∀∃(Σ⁰_{2j+1}) ⊆ Π⁰_{2j+2}.
Lower bound for F_j, by induction on j, in the parametrised form. j = 0: a Σ⁰₁ relation is c.e. Step j → j + 1: let Y ⊆ ℕ^{s+1} be Σ⁰_{2j+3} = Σ₃^A with A = ∅^{(2j)}. By Lemma 1.1(b), (z̄, n) ∈ Y ⟺ W^A_{g(z̄, n)} is cofinite ⟺ ∀^∞ m₁ [m₁ ∈ W^A_{g(z̄, n)}]. The bracket is a Σ₁^A = Σ⁰_{2j+1} relation of (z̄, n, m₁). By induction it equals ∀^∞ m₂ … ∀^∞ m_{j+1} V(z̄, n, m₁, …, m_{j+1}) for a c.e. V. So Y = {(z̄, n) : ∀^∞ m₁ … ∀^∞ m_{j+1} V}.
Lower bound for G_j: let Y be Π⁰_{2j+2} = Π₂^A, A = ∅^{(2j)}. By Lemma 1.1(a), n ∈ Y ⟺ ∃^∞ m₀ [m₀ ∈ W^A_{h(n)}], and the bracket is Σ⁰_{2j+1}, hence of the form F_j with parameter m₀ by the first part.
All steps are uniform in indices. ∎

## 3. One object (Theorem 2)

Fix N. Let V* ⊆ ℤ × ℕ × ℕ^{N+1} be the c.e. relation V*(e, n, k₀, …, k_N) ⟺ ⟨n, k₀, …, k_N⟩ ∈ W_e (with e < 0 giving the empty relation). Apply the base Lemma 1.1 with N + 3 parameters (the proof is the same: DPRM for V*, each parameter in one equation z = parameter), and then the base Theorems 1.2 (or 1.3) and 2.1: the parameters enter linearly through N + 3 right sides, so there are X_N and markings with Sol(e, n, k̄) ⟺ V*(e, n, k̄).
For j ≤ N and any Σ⁰_{2j+1} set Y, Theorem 1 gives a c.e. V with Y = F_j(V); choose e an index of {⟨n, k₀, k₁, …, k_j, 0, …, 0⟩ : V(n, k₁, …, k_j), k₀ ∈ ℕ} — that is, k₀ is a dummy and the unused k_i are 0. Then {n : ∀^∞ k₁ … ∀^∞ k_j Sol(e, n, 0, k₁, …, k_j, 0, …)} = Y. (We set k₀ = 0 in this question.) For Π⁰_{2j+2} use G_j with k₀ as the ∃^∞ variable. Conversely each such answer set is Σ⁰_{2j+1} or Π⁰_{2j+2} by the upper bound. Complements give Π⁰_{2j+1} and Σ⁰_{2j+2}. ∎

## 4. Index sets (Theorem 3)

For fixed n write the Σ⁰_n family on X_N as e ↦ A_e (for even n = 2j+2 this is the complement of the G_j-family; for odd n = 2j+1 the F_j-family). By the uniformity in Theorem 1, there are computable a, b with A_{a(i)} = W_i^{∅^{(n−1)}} and W_{b(e)}^{∅^{(n−1)}} = A_e (each A_e is Σ⁰_n uniformly in e, hence c.e. in ∅^{(n−1)} uniformly). So {e : A_e ∈ 𝒬} ≡_m {i : W_i^{∅^{(n−1)}} ∈ 𝒬} for every 𝒬. Soare's index-set theorems relativise to A = ∅^{(n−1)} with computable reductions, and Π_k^A = Π⁰_{k+n−1}, Σ_k^A = Σ⁰_{k+n−1}. This gives the table: empty Π₁^A, finite Σ₂^A, infinite and = ℕ Π₂^A, cofinite and computable-in-A Σ₃^A, Turing-complete (≡_T A′) Σ₄^A. Rice's theorem relativises the same way. ∎

## 5. Σ¹₁ by chains (Theorem 5)

By UniversalSigmaOneOneDiophantineEquations, Theorem 1.1 (chain normal form), with R_{k,a} = {(x, y) ∈ ℤ² : π₃(a, x, y) ∈ W_k}: every Σ¹₁ set is {a : R_{k,a} has a chain} for some k, where a chain is an integer sequence (d_t) with R_{k,a}(d_t, d_{t+1}) for all t, and every such set is Σ¹₁. The relation {(k, a, x, y) : π₃(a, x, y) ∈ W_k} is c.e. (π₃ a computable injection ℤ³ → ℕ). Apply the base Lemma 1.1 with four integer parameters and base Theorems 1.2/1.3 and 2.1: there are Y and m_0, …, m_4 with Sol(k, a, x, y) ⟺ (x, y) ∈ R_{k,a}. Then {a : ∃(x_t) ∀t Sol(k, a, x_t, x_{t+1})} = {a : R_{k,a} has a chain}. Since the chain normal form is uniform (s-m-n for the numbering k ↦ chain set), the proofs of Theorem 3 of OneFixedObjectRealisesEverySigmaThreeAndSigmaOneOneSetWithExactIndexSets apply verbatim. ∎

For the CW-pair instance of the base package §5.2, Sol(k, a, x, y) reads: the map with degrees (k, a, x, y) on four fixed spheres (and fixed degrees elsewhere) extends over the fixed pair. The Σ¹₁ question asks for an infinite sequence of degrees x_t such that every consecutive pair extends.
