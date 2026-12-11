# Proofs

## 0. Definitions and named inputs

**Hypergraphs.** A *d-uniform hypergraph* H = (V, E) has V finite and E a set of d-subsets of V (no repeated edges). The *codegree* of a (d−1)-set T is the number of edges containing T; r(H) is the maximum codegree. The *conflict graph* G_H has vertex set E, with e ~ e' iff e ≠ e' and |e ∩ e'| = d − 1. Write χ(H) := χ(G_H). *Rosenfeld at (d, r)*, written R(d, r), says: every d-uniform H with r(H) ≤ r has χ(H) ≤ r + d − 1. The conjecture is ∀d ≥ 2 ∀r R(d, r). A *counterexample at (d, r)* is H with r(H) ≤ r and χ(H) ≥ r + d.

**Superpermutations.** L(n) is the least length of a word over [n] containing every permutation of [n] as a contiguous block. Egan(n) = n! + (n−1)! + (n−2)! + (n−3)! + n − 3.

**Bondy.** B(k, G): if G is k-connected on n vertices and (k+1)δ(G) ≥ n + k(k−1), then for every longest cycle C every path in G − V(C) has at most k − 1 vertices.

**Named inputs** (Lean statements; fidelity checked in ThreeLeftToSolveLeanStatementsAreFaithful):

- **(R̄)** ¬∀d ≥ 2 ∀r R(d, r). From the proof of `grid_exists`: with d₀ = 2^128, N₀ = 2^192, r₀ = 3·2^190, there is a d₀-partite d₀-uniform hypergraph H₀ on 2^128 · 2^192 = 2^320 vertices with r(H₀) ≤ r₀, at least 2^{192·2^128 − 1} edges, and χ(H₀) ≥ (16/19)·N₀.
- **(S)** ∀n > 7: L(n) < Egan(n). The Lean word has length n! + (n−1)! + (n−2)! + (4/5)(n−3)! + (2n−7)(n−4)!/40 for n ≥ 9.
- **(B)** ∀k ≥ 1 ∀G: B(k, G).

Classical inputs: Vizing's theorem (R(2, r) for all r); Holyer's theorem (deciding χ'(G) = 3 for cubic G is NP-complete); Σ⁰₁-completeness of Q; the lower bound L(n) ≥ n! + (n−1)! + (n−2)! + n − 3 (n ≥ 2; Houston, Pantone, Vatter after an anonymous argument); Ma–Ning–Zhao: B(k, G) when n ≥ 5k² + 7k.

---

## 1. Logical form

**Theorem 1.** Each of the following is equivalent, provably in elementary arithmetic, to a Π⁰₁ sentence: (a) ∀d ≥ 2 ∀r R(d, r); (b) ∀n > 7 ∃s (s is a superpermutation on [n] ∧ |s| < Egan(n)); (c) ∀k ≥ 1 ∀G B(k, G). Given the named inputs, (a) is false and (b), (c) are true.

*Proof.* Code finite structures on [N] by natural numbers.

(a) R(d, r) is equivalent to: for every N and every set E of d-subsets of [N], if every (d−1)-subset of [N] lies in at most r members of E, then there is c : E → [r + d − 1] proper on G_E. Every finite V is in bijection with some [N], and the property is invariant under relabelling. The inner ∃c ranges over a finite set bounded primitive-recursively in (N, d, r), and the check is primitive recursive. So ∀d ∀r R(d, r) is ∀d ∀r ∀N ∀E φ with φ decidable: Π⁰₁.

(b) The ∃s ranges over words of length < Egan(n) over [n], a finite set computable from n. "Superpermutation" is a decidable check over the n! permutations. So the sentence is ∀n ψ(n) with ψ decidable: Π⁰₁.

(c) k-connectivity, minimum degree, the set of cycles, the circumference and the paths of G − V(C) are all computable from a finite G, and the real inequality is equivalent to the integer inequality (k+1)δ ≥ n + k(k−1). So ∀k ∀n ∀G on [n] B(k, G) is Π⁰₁.

The truth values are (R̄), (S), (B). ∎

**Corollary 1.1.** (i) "Rosenfeld's conjecture is false" is a true Σ⁰₁ sentence, so it is provable in Robinson's Q; the proof obtained by Σ⁰₁-completeness from H₀ verifies a witness with more than 2^{2^{135}} edges. (ii) The least number of vertices N* of a counterexample to Rosenfeld's conjecture is a computable number, and N* ≤ 2^320. (iii) For each fixed n > 7, the instance of (b) is a finite computation; for each fixed k, the instance ∀G B(k, G) is a finite computation given Ma–Ning–Zhao, since only the graphs with n < 5k² + 7k remain. So the new content of the two Lean proofs is uniformity in n and in k respectively.

*Proof.* (i) Q proves every true Σ⁰₁ sentence. H₀ has |E| ≥ 2^{192·2^128 − 1} > 2^{2^135}, since 192·2^128 = 1.5·2^135. (ii) A counterexample exists by (R̄). Search N = 1, 2, …: for each N, enumerate all d ≤ N and all sets E of d-subsets of [N], take r = r(E), and test χ(G_E) ≥ r + d. Taking r = r(E) loses nothing, because a counterexample at (d, r) with r ≥ r(E) is also one at (d, r(E)): the palette only shrinks. The search halts by (R̄), and at the latest at N = 2^320 because H₀ has 2^320 vertices. (iii) For fixed n the instance is a check over finitely many words. For fixed k, graphs with n ≥ 5k² + 7k satisfy B(k, G) by Ma–Ning–Zhao, and the finitely many graphs with fewer vertices can be checked one by one. ∎

---

## 2. Where Rosenfeld fails

**Lemma 2.1 (apex padding).** Let H = (V, E) be d-uniform with r(H) ≤ r, r ≥ 1, and let z ∉ V. Put H⁺ = (V ∪ {z}, {e ∪ {z} : e ∈ E}). Then H⁺ is (d+1)-uniform, r(H⁺) ≤ r, and G_{H⁺} ≅ G_H.

*Proof.* Let T be a d-subset of V ∪ {z}. If z ∈ T, then T = T₀ ∪ {z} with |T₀| = d − 1, and e ∪ {z} ⊇ T iff e ⊇ T₀; there are at most r such e. If z ∉ T, then T ⊆ e ∪ {z} forces T ⊆ e, and |T| = |e| = d gives T = e: at most one edge. So r(H⁺) ≤ max(r, 1) = r. For edges, |(e ∪ {z}) ∩ (e' ∪ {z})| = |e ∩ e'| + 1, which equals d iff |e ∩ e'| = d − 1. So e ↦ e ∪ {z} is an isomorphism of conflict graphs. ∎

**Lemma 2.2 (monotone in r).** If r(H) ≤ r ≤ r', then H satisfies the hypothesis of R(d, r'). So a counterexample at (d, r) with χ(H) ≥ r' + d is a counterexample at (d, r'). ∎

**Proposition 2.3.** R(d, r) holds when d ≤ 2 or r ≤ 2. Hence every counterexample has d ≥ 3 and r ≥ 3.

*Proof.* d = 1 is Lemma 1.1 of the companion audit; d = 2 is Vizing's theorem. For r ≤ 2: an edge e has d facets (its (d−1)-subsets); each conflict partner of e shares exactly one facet with e, and each facet lies in at most r − 1 other edges. So G_H has maximum degree at most d(r − 1), and greedy colouring uses at most d(r − 1) + 1 colours. For r = 1 this is 1 ≤ r + d − 1, and for r = 2 it is d + 1 = r + d − 1. (For r = 0 there are no edges.) ∎

**Theorem 2.4.** R(d, r) fails for every (d, r) with d ≥ 2^128, r ≥ 3·2^190 and r + d ≤ (16/19)·2^192. In particular R(d, 3·2^190) fails for every integer d with 2^128 ≤ d ≤ (7/76)·2^192.

*Proof.* Apply Lemma 2.1 to H₀ t = d − 2^128 times. The result H_t is d-uniform with r(H_t) ≤ r₀ ≤ r and χ(H_t) = χ(H₀) ≥ (16/19)·2^192 ≥ r + d > r + d − 1. By Lemma 2.2 it is a counterexample at (d, r). For the second sentence take r = r₀ = (3/4)·2^192; the condition becomes d ≤ (16/19 − 3/4)·2^192 = (7/76)·2^192, and 2^128 ≤ (7/76)·2^192. ∎

*Remark.* Combined with the companion package RosenfeldVizingFailsByFactorNearD (every d ≥ 10^8, not yet audited), Lemma 2.1 shows that each of its counterexamples, with colouring number χ, also refutes R(d', r) for every d' from d up to χ − r.

---

## 3. Complexity placements

**Theorem 3.1.** Let RC_k be the problem: given a d-uniform H, decide χ(H) ≤ k(H). With k(H) = r(H), RC is NP-complete for each fixed d ≥ 2. With k(H) = r(H) + d − 1, RC is in NP; for d = 2 and for r(H) ≤ 2 the answer is always yes; for d = 2^128 the answer can be no.

*Proof.* Membership in NP: a colouring is a certificate, checked in time polynomial in |E| and d. Hardness at k = r: for d = 2, H is a graph and G_H is its line graph; for cubic H, r(H) = 3 and "χ(G_H) ≤ 3" is Holyer's NP-complete problem. For fixed d > 2, apply Lemma 2.1 d − 2 times; this is a polynomial-time map that preserves the conflict graph and the codegree 3, so it reduces the d = 2 problem to uniformity d. The palette r + d − 1: d = 2 is Vizing, r ≤ 2 is Proposition 2.3, and H₀ is a "no" instance. ∎

**Proposition 3.2 (Rosenfeld index).** Let ρ(d, r) = sup χ(H) over d-uniform H with r(H) ≤ r. For d ≥ 2, r ≥ 2: max(r, d + 1) ≤ ρ(d, r) ≤ d(r − 1) + 1. ρ is the limit of a computable non-decreasing sequence. ρ(2^128, 3·2^190) ≥ (16/19)·2^192 = (64/57)·3·2^190.

*Proof.* Upper bound: Proposition 2.3's degree count. Lower bounds: r edges through a common (d−1)-set T, with distinct extra vertices, form a clique of size r in G_H, and every other (d−1)-set has codegree at most 1; the d + 1 d-subsets of a (d+1)-set pairwise meet in d − 1 points and every (d−1)-set has codegree 2 ≤ r. Approximation: ρ_N(d, r) = max over hypergraphs on [N] is computable, non-decreasing in N, bounded, and converges to ρ. The last claim is (R̄). ∎

**Proposition 3.3 (superpermutations).** L is computable. The set {(1ⁿ, ℓ) : L(n) ≤ ℓ} (ℓ in binary) is in NEXP. For n ≥ 9, n! + (n−1)! + (n−2)! + n − 3 ≤ L(n) ≤ n! + (n−1)! + (n−2)! + (4/5)(n−3)! + (2n−7)(n−4)!/40.

*Proof.* If ℓ ≥ Egan(n), accept (Egan's construction). Otherwise guess a word s with |s| ≤ ℓ < Egan(n) ≤ 4·n! = 2^{O(n log n)} and check each of the n! permutations as a block, in time 2^{O(n log n)}. Computability follows. The bounds are the classical lower bound and the length of the Lean word from (S). ∎

**Proposition 3.4 (Bondy filter).** Fix k. Given G satisfying Bondy's hypotheses and a cycle C, if G − V(C) contains a path on k vertices, then C is not a longest cycle; this test runs in time O(n^k).

*Proof.* The contrapositive of (B). A path on k vertices is found by trying all ordered k-tuples. ∎

---

## 4. Combination table

| Statement | Form | Truth | Witness in Lean | Smallest witness computable | Each instance decidable before Lean |
|---|---|---|---|---|---|
| Rosenfeld ∀d∀r R(d,r) | Π⁰₁ | false | no (counting) | yes, ≤ 2^320 vertices | per (d, r): open |
| Sub-Egan ∀n>7 | Π⁰₁ (bounded ∃) | true | yes (base trails, cycles) | yes | yes |
| Bondy ∀k∀G | Π⁰₁ | true | none needed | — | yes, given Ma–Ning–Zhao |
