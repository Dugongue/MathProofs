# Proofs

Matrices are square with entries in ℤ₊ = {0, 1, 2, …} unless stated otherwise. ‖A‖ denotes the largest entry. A is *essential* if it has no zero row and no zero column. Every A is SSE to the essential matrix A° obtained by repeatedly deleting zero rows and columns ("stranded vertices"), because X_A = X_{A°} as edge shifts. A° is computable.

## 1. Σ⁰₁ (correction)

**Theorem 1.** {(A, B) : A SSE B over ℤ₊} is Σ⁰₁, and so is SE.

*Proof.* A SSE B iff ∃ℓ ∃ sizes m₁,…,m_{ℓ−1} ∃ (R_i, S_i)_{i≤ℓ} with A = R₁S₁, S_iR_i = R_{i+1}S_{i+1} and S_ℓR_ℓ = B. The witness is a finite tuple of nonnegative integer matrices, codable by one natural number, and verifying it is matrix multiplication. SE likewise: ∃ℓ, R, S satisfying four matrix identities. ∎

So SSE is r.e. The pasted classification as Σ¹₁ confuses "a sequence of matrices" with "an infinite sequence". Strong shift equivalence uses finitely many matrices.

## 2. Elementary SSE between essential matrices

**Theorem 2.** If A (n×n) and B (m×m) are essential and A = RS, B = SR with R ∈ ℤ₊^{n×m}, S ∈ ℤ₊^{m×n}, then all entries of R and S are ≤ ‖A‖. Hence A ≈₁ B is decidable for essential A, B.

*Proof.* If row k of S were zero, then row k of B = SR would be zero, contradicting essentiality of B. So for each k there is j with S_{kj} ≥ 1, and then R_{ik} ≤ R_{ik}S_{kj} ≤ A_{ij} ≤ ‖A‖ for every i. Symmetrically, if column k of R were zero, then column k of B would be zero. So for each k there is i with R_{ik} ≥ 1, and S_{kj} ≤ A_{ij} ≤ ‖A‖. The sizes n, m are those of A and B, so the search space is finite. ∎

## 3. Entry bound for irreducible matrices

**Theorem 3.** Let C be an irreducible m×m matrix over ℤ₊ with Perron root λ. Then C_{ij} ≤ λ^m for all i, j.

*Proof.* If m = 1, C = (λ). Otherwise λ ≥ 1: for m ≥ 2, irreducibility gives every row a nonzero entry, so every row sum is ≥ 1, and the Perron root is at least the minimal row sum. Let v > 0 be a Perron eigenvector. Fix i, j with C_{ij} ≥ 1. Then λv_i = (Cv)_i ≥ C_{ij}v_j. By irreducibility there is a path from j to i of length L ≤ m − 1 (L = 0 if i = j), so (C^L)_{ji} ≥ 1 and λ^L v_j = (C^L v)_j ≥ v_i. Combining, C_{ij} ≤ λ v_i / v_j ≤ λ^{L+1} ≤ λ^m. ∎

**Corollary 3.1.** For each s and each algebraic λ, the set 𝓜_s(λ) of irreducible essential matrices of size ≤ s with Perron root λ is finite and computable. (Equality of Perron roots is decidable for algebraic numbers.)

## 4. Size-bounded SSE is decidable

**Lemma 4.1.** If C is essential and X_C is an irreducible shift space, then C is irreducible. The Perron root is a conjugacy invariant (entropy log λ).

*Proof.* In an essential graph every edge lies on a bi-infinite path, so every edge e occurs in X_C. Given vertices u, v, pick an edge e leaving u and an edge f entering v. Irreducibility of X_C gives a word e w f in the language, which is a path from u to v. Entropy is invariant under conjugacy, and h(X_C) = log λ_C. ∎

**Theorem 4.** For irreducible essential A, B and s ≥ max(size A, size B), it is decidable whether there is a chain A = C₀ ≈₁ C₁ ≈₁ … ≈₁ C_ℓ = B with every C_i essential of size ≤ s. If there is one, there is one with ℓ < |𝓜_s(λ_A)|.

*Proof.* Each C_i is SSE to A, so X_{C_i} ≅ X_A is irreducible. By Lemma 4.1, C_i is irreducible with Perron root λ_A, so C_i ∈ 𝓜_s(λ_A). Form the finite graph on 𝓜_s(λ_A) whose edges are the elementary SSEs, which are decidable by Theorem 2. The question is reachability from A to B, and a shortest path repeats no vertex. ∎

## 5. Decidability ⇔ computable size bound

We use Williams' decomposition theorem (Williams 1973; Lind–Marcus, Ch. 7; recalled, not reopened). Every conjugacy between edge shifts of essential graphs is a composition of state-splitting and amalgamation codes through essential graphs. A splitting G → G′ yields an elementary SSE A_G = DE, A_{G′} = ED. So **any SSE between essential matrices is realised by a chain through essential matrices** (★).

**Theorem 5.** Restricted to pairs of irreducible essential matrices, the following are equivalent:
(i) SSE is decidable;
(ii) non-SSE is r.e.;
(iii) there is a computable β such that whenever A SSE B, some essential chain from A to B has all sizes ≤ β(A, B).

*Proof.* (i) ⇔ (ii) because SSE is r.e. (Theorem 1). (iii) ⇒ (i): decide with Theorem 4 at s = β(A, B). (i) ⇒ (iii): set β(A, B) = 1 if A, B are not SSE. Otherwise enumerate essential chains until one from A to B appears, which happens by (★), and output its maximal size. ∎

*Remark (known invariants do not suffice).* SE is decidable (Kim–Roush 1988), but by Kim–Roush (1999) there are primitive pairs that are SE and not SSE. So no procedure that only computes SE-invariants (the dimension group with its automorphism, the Bowen–Franks group, zeta functions) decides SSE. Wagoner's obstruction for the Kim–Roush pairs lives in the topology of the space RS of strong shift equivalences, beyond SE.

## 6. Dimension d ≥ 2: Σ⁰₁-complete

A ℤ^d SFT is given by a finite alphabet 𝒜 and a finite set F of forbidden patterns. X_F is the set of x ∈ 𝒜^{ℤ^d} containing no pattern from F. Conjugacies are invertible sliding block codes (Curtis–Hedlund–Lyndon).

**Lemma 6.1 (compactness).** Let X = X_F and let Φ be a block code. Let E be a finite set of patterns with support contained in a fixed finite window W. Then "∀x ∈ X, (Φx)|_W ∉ E" holds iff there is n such that every locally admissible pattern on [−n, n]^d (one containing no F-pattern) has a Φ-image on W outside E. Hence the statement is Σ⁰₁ uniformly.

*Proof.* (⇐) Given x ∈ X, its restriction to [−n, n]^d is locally admissible. (⇒) Suppose for each n there is a locally admissible p_n on [−n, n]^d with bad image on W. By compactness of 𝒜^{ℤ^d}, some subsequence of arbitrary extensions of p_n converges to some x. Every finite window of x agrees with a window of some p_n, so it contains no F-pattern, and x ∈ X. The image on W is determined by a finite window, so (Φx)|_W ∈ E. ∎

**Theorem 6.** (a) For any d, {(X, Y) : X ≅ Y} on ℤ^d SFTs is Σ⁰₁. (b) For d ≥ 2, {X : X ≅ F₂} (F₂ the full shift on {0, 1}^{ℤ^d}) is Σ⁰₁-complete.

*Proof.* (a) X ≅ Y iff there exist block codes Φ: 𝒜_X → 𝒜_Y and Ψ: 𝒜_Y → 𝒜_X (finitely many for each radius, so they can be enumerated) such that Φ(X) ⊆ Y, Ψ(Y) ⊆ X, (ΨΦx)₀ = x₀ on X, and (ΦΨy)₀ = y₀ on Y. Each condition is an instance of Lemma 6.1 (shift invariance reduces each to the origin window), hence Σ⁰₁. So the existential is Σ⁰₁.

(b) Hardness. Berger's theorem (1966), in its standard computational form: there is a uniform reduction from the halting problem to emptiness of ℤ² SFTs (machine halts ⇔ X_M = ∅). Emptiness is r.e. by Lemma 6.1 with E = all patterns, so it is Σ⁰₁-complete. Lift to ℤ^d by forbidding any change in the extra coordinate directions. Given T = X_F over 𝒜_T, let X_T be the SFT over {0, 1} ⊔ 𝒜_T whose forbidden patterns are F together with all two-cell patterns, in each of the 2d unit directions, with one symbol from {0, 1} and one from 𝒜_T. Since ℤ^d is connected under unit steps, every configuration uses only one of the two alphabets, so X_T = F₂ ⊔ T.
- If T = ∅, then X_T = F₂.
- If T ≠ ∅, then X_T is a union of two disjoint nonempty closed shift-invariant sets. F₂ has a dense orbit, and having one is a conjugacy invariant. A dense orbit in X_T would lie in one of the two closed invariant pieces, so that piece would be all of X_T, which is a contradiction. Hence X_T ≇ F₂.

So T ↦ X_T reduces emptiness to conjugacy with F₂. Membership is Σ⁰₁ by (a). ∎

For d = 1, emptiness and all the Lemma 6.1 questions are decidable (finite graphs), and part (a) still gives Σ⁰₁. Whether conjugacy is decidable is exactly Williams' question. Theorem 6 shows that every route to a decision procedure must use one-dimensionality.

## 7. Over ℝ₊

**Theorem 7.** For A, B with real-algebraic entries and fixed ℓ and sizes ≤ s, the existence of a lag-ℓ chain of elementary SSEs over ℝ₊ is decidable. Hence SSE-ℝ₊ is Σ⁰₁ on real-algebraic inputs.

*Proof.* The statement is ∃ (finitely many real variables) [nonnegativity ∧ polynomial matrix identities], a sentence in the first-order theory of real closed fields with real-algebraic parameters. Tarski's theorem decides it. Then take the union over (ℓ, s). ∎

(There is no entry bound over ℝ₊, so the analogue of Theorem 4 needs Tarski rather than finiteness.)

## 8. Where analytic complexity actually appears

**Theorem 8.** Let 𝒦 be the hyperspace of closed subsets of 𝒜^ℤ (Vietoris topology, compact metrizable), and 𝒮 ⊆ 𝒦 the closed set of subshifts. The conjugacy relation {(X, Y) ∈ 𝒮² : X ≅ Y} is F_σ.

*Proof.* There are countably many pairs (Φ, Ψ) of block codes. For each pair, {(X, Y) : Φ(X) ⊆ Y} is closed: X ↦ Φ(X) is Vietoris-continuous because Φ is continuous on a compact space, and inclusion is a closed relation on 𝒦. {X : ΨΦ|_X = id} = {X : X ⊆ Fix(ΨΦ)} is closed. The same holds for the symmetric conditions. The conjugacy relation is the union over pairs of the intersection of these four closed sets. ∎

So topological conjugacy of subshifts, in full generality, is Borel and low: F_σ, with countable classes (cf. Clemens on its universality among countable Borel equivalence relations). The complete analytic level appears for *measure-theoretic* isomorphism of ergodic transformations (Foreman–Rudolph–Weiss, Annals 2011, cited). That is the correct home of a "Σ¹₁ symbolic dynamics" claim.
