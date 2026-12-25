# Log-Treewidth Counting: Narrow Branching Programs, AC⁰ Closure and Weighted Histograms

**Status:** informal, for review. Every algorithmic result here is **conditional on** the deterministic counting theorem for circuits of logarithmic gate treewidth in the AI-generated manuscript *Deterministic #SAT for Boolean Formulas of Superpolynomial Size and Near-Linear-Width Branching Programs* (JetBrains Research, Algorithms and Complexity Theory Lab, December 2026; [source](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/02-exact-formula-counting), Hexagon 2612.07895; cited below as [EFC]). Its authors say it has not been checked by humans. The graph-theoretic lemmas below are elementary and were checked by hand. Section 5 is additionally conditional on a transfer theorem of Murray and Williams (2018), whose exact hypotheses we quote from memory and flag for checking.

This package continues [JetComplexity_FormulaCountingCrossovers_20261225](../JetComplexity_FormulaCountingCrossovers_20261225/README.md) and settles its open question 2.

## Results

| # | Statement | Depends on |
| --- | --- | --- |
| A | A deterministic layered branching program (BP) of width W ≥ 4 and length T, non-oblivious, is computed by a circuit of gate treewidth ≤ 2⌈log₂W⌉ − 1, with fewer than 4W·⌈log₂W⌉·T + 4W gates, each gate having ≤ 3 gate inputs and ≤ 1 raw read. | elementary |
| B | Gate treewidth is preserved by AC⁰ on top and AC⁰ at the bottom: if C has gate treewidth k, then any poly-size formula over vertex-disjoint copies of such circuits, with raw reads replaced by poly-size formulas, has gate treewidth ≤ max(k, 1). | elementary |
| C | **Weighted histograms.** For circuits C of gate treewidth α·log n + O(1) and size n^{(1−α)cF(n)}, and integer weights \|a_i\| ≤ n^{O(1)}, the full distribution K ↦ #{x : C(x) = 1, Σ a_i x_i = K} is computed in time 2^{n−n^{1−o(1)}}. In particular the Hamming-weight histogram, and min/max-weight satisfying assignments with their counts. This answers open question 2 of the earlier package: [\|x\| = k] has gate treewidth **1**. | B + [EFC] Thm 4.7 |
| D | **Circuits ∧ narrow BPs.** #{x : C(x) = 1 and D₁(x) = ⋯ = D_r(x) = 1}, for C as in C and r = n^{O(1)} deterministic BPs of width ≤ n^{α/2} and poly length, is computed in time 2^{n−n^{1−o(1)}}. This includes counting inside an affine F₂-subspace or an integer linear system Ax = b with poly-bounded entries, and mod-m constraints. | A + B + [EFC] Thm 4.7 |
| E | (conditional on a Murray–Williams transfer theorem) For every fixed α < 1: NQP is not contained in poly-size circuits of gate treewidth ≤ α·log n. In particular, NQP is not contained in poly-length deterministic BPs of width n^δ for any fixed δ < 1/2. | A + B + [EFC] Thm 4.7(ii) + [MW18] |

F(n) = log log n / log log log n throughout, and 0 < c < 1/12 as in [EFC].

## 1. The black box

**(EFC-T)** [EFC, Thm 4.7(i)]. Fix α, β, γ ≥ 0 and C₁ ≥ 1 with ξ = 1 − max(α+β, γ) > 0, and fix 0 < c < 1/12. Let C be a single-output acyclic circuit of truth-table gates, each with at most C₁n^β gate inputs and at most C₁n^γ direct raw reads, with gate treewidth at most α log n + C₁ and at most n^{ξcF(n)} gates. Then #C is computed deterministically in time 2^{n − n·2^{−(log n)^{2/3+4c+o(1)}}} + poly(\|C\|)·2^{n^{1−o(1)}}. For S ≤ n^k gates, part (ii) sharpens the saving to n·2^{−7(log n)^{2/3}(log log n)^{O(k/ξ)}}.

The **gate graph** is the simple undirected graph on the gates alone. An edge joins two gates when a wire connects them. Raw input vertices are omitted, so fan-out of raw inputs is free. A formula has gate treewidth 1 ([EFC, §2.1]).

We use β = γ = 0 and a fixed constant C₁. Fan-out of gates is unrestricted.

## 2. Two gluing facts

Write tw(G) for treewidth.

**Fact 1 (one-vertex gluing).** If G = G₁ ∪ G₂ and V(G₁) ∩ V(G₂) = {v}, then tw(G) = max(tw G₁, tw G₂). Take decompositions of each and join a bag containing v in the first to a bag containing v in the second. Running intersection holds because v is the only shared vertex.

**Fact 2 (pendant trees).** Attaching a tree to G at one vertex does not raise the treewidth above max(tw G, 1). This is Fact 1 with G₂ a tree.

## 3. Theorem A: narrow BPs have small gate treewidth

**Model.** Layers V₀, …, V_T, each with at most W nodes. V₀ holds the start node. A node q ∈ V_i with i < T reads one variable x_{v(q)} and has successors δ₀(q), δ₁(q) ∈ V_{i+1}. The variable may depend on q (non-oblivious). Nodes of V_T are accepting or rejecting. A general BP of size s is layered with W, T ≤ s.

**Construction.** Let L = ⌈log₂ W⌉ and encode the nodes of each layer as distinct strings in {0,1}^L. The layer-i state is held by L gates S_i = {g_{i,1}, …, g_{i,L}}. S₀ is a constant and is folded into the truth tables of the gates that read it.

For i < T and 1 ≤ j ≤ L, bit j of the next state is computed by a complete binary decision tree T_{i,j} of depth L.

- Its leaf for s ∈ {0,1}^L is a gate with one raw read. It outputs bit j of δ_{x_{v(s)}}(s), or 0 if s encodes no node.
- Its internal nodes at depth ℓ are 2-to-1 multiplexers selecting on g_{i,ℓ+1}. Each has 3 gate inputs: two children and the selector.
- Its root is g_{i+1,j}.

Acceptance is one more decision tree on S_T with constant leaves.

By induction on i, the gates S_i carry the encoding of the node that x reaches in layer i, so the output equals D(x). Each tree has 2^{L+1} − 1 < 4W gates. That gives fewer than 4W·L·T + 4W gates in total.

**Tree decomposition of width 2L − 1.**

- *Hubs.* For each i, take a hub bag H_i = S_i ∪ S_{i+1}, of size 2L. The hubs form a path H₀ − H₁ − ⋯.
- *Tree bags.* For each tree T_{i,j}, give each non-root node u the bag {u, parent(u)} ∪ S_i, of size L + 2. Arrange these bags in the shape of the tree, and attach the bags of the root's two children to H_i.
- *Edges are covered.* A tree edge {u, parent u} lies in u's bag. A multiplexer u with its selector in S_i lies in u's bag, or in H_i when u is the root. The final acceptance tree is handled the same way, with bags of size ≤ L + 2 attached to H_{T−1}.
- *Running intersection.* A non-root tree gate appears in its own bag and in its children's bags, which form a star. A root g_{i+1,j} appears in H_i, H_{i+1}, the bags of its two children (attached to H_i), and every layer-(i+1) tree bag (attached to H_{i+1}). These bags are connected. A vertex of S_i appears in H_{i−1}, H_i and the layer-i tree bags (attached to H_i), which are also connected.

So the width is max(2L, L+2) − 1 = 2L − 1 once L ≥ 2. ∎

**Remark.** Counters modulo p are BPs of width p, so Theorem A also gives exact-weight tests by Chinese remaindering over primes p ≤ n^δ, at treewidth O(δ log n). Theorem B makes this unnecessary for weight tests, but Theorem A is what handles general narrow BPs, which have no poly-size formulas known (the standard formula for a width-W length-T BP has W(2W)^{⌈log T⌉} leaves).

## 4. Theorem B and the counting consequences

**Theorem B.** Let C₁, …, C_m be vertex-disjoint circuits of gate treewidth ≤ k. Let Φ be a formula with binary gates whose leaves are the outputs of the C_t, raw literals or constants. Then Φ(C₁, …, C_m) has gate treewidth ≤ max(k, 1). Next, replace each raw read of each gate α by a fresh copy of a formula φ_{α,i}. The result still has gate treewidth ≤ max(k, 1), and d_α increases by at most the original r_α.

*Proof.* The formula's gates form a tree. Each C_t meets the rest of the graph only at its output gate, which is adjacent to one tree gate. Repeated use of Fact 1 gives the first claim. For bottom substitution, each φ_{α,i} together with the edge to α is a pendant tree at α, so Fact 2 applies. ∎

Since unbounded fan-in AC⁰ circuits of depth O(1) and poly size unfold into poly-size binary formulas, AC⁰ ∘ 𝒞 ∘ AC⁰ ⊆ 𝒞 up to poly size and constant changes of C₁. Here 𝒞 is the class of poly-size circuits of gate treewidth ≤ α log n + O(1) with constant fan-in.

**Theorem C (weighted histograms).** Fix 0 < α < 1, 0 < c < 1/12 and b₀ ≥ 1. Let C be in the class of (EFC-T) with ξ = 1 − α and at most n^{(1−α)cF(n)} gates, and let a ∈ ℤⁿ with \|a_i\| < 2^b, b ≤ b₀ log n. For each K the count N_K = #{x : C(x) = 1, Σ a_i x_i = K} is computed in time 2^{n−n^{1−o(1)}}. There are at most 2n^{b₀+1} + 1 values of K, so the whole distribution is computed in the same time bound.

*Proof.* [EFC, Lemma "Explicit iterated addition and gate simulation"(i)] gives explicit binary formulas with 128ℓ₀²n^{5.13} leaves for each of the ℓ₀ = b + ⌈log n⌉ + 1 bits of Σ\|a_i\|y_i′. Here y_i′ = x_i or ¬x_i, using the shift for negative a_i from the proof of that lemma, part (ii). A conjunction comparing these bits with the shifted target K′ is one poly(n)-size formula E_K computing [Σ a_i x_i = K].

The circuit C ∧ E_K has gate treewidth ≤ max(tw C, 1) by Theorem B. It has at most n^{(1−α)cF(n)} + poly(n) ≤ n^{(1−α)c′F(n)} gates for any c′ ∈ (c, 1/12). Apply (EFC-T) with c′. ∎

The case α = 0 (formulas, or treewidth O(1)) is covered by taking any small α > 0.

*Consequences.*

- With a = (1, …, 1), the Hamming-weight histogram takes n + 1 calls.
- The minimum and maximum of Σ a_i x_i over satisfying assignments, and the number of minimisers, come from the histogram. A minimiser comes from n further calls that fix variables. Fixing a variable is a projection, which does not raise treewidth.
- Counting under an interval constraint lo ≤ Σ a_i x_i ≤ hi is a sum of histogram entries.
- Counting under a congruence Σ a_i x_i ≡ K (mod m) is also a sum of histogram entries.

**Theorem D (conjunction with narrow BPs).** Fix 0 < α < 1 and c, b₀ as above. Let D₁, …, D_r be deterministic BPs with r ≤ n^{b₀}, each of width ≤ n^{α/2} and length ≤ n^{b₀}. Then #{x : C(x) = 1, D₁(x) = ⋯ = D_r(x) = 1} is computed in time 2^{n−n^{1−o(1)}}.

*Proof.* By Theorem A, each D_t is a circuit of gate treewidth ≤ 2⌈(α/2) log n⌉ − 1 ≤ α log n + 1, with constant fan-in and poly(n) gates. Make all copies vertex-disjoint and AND them together with C by a binary tree. Theorem B gives treewidth ≤ α log n + max(C₁, 1). The size is n^{(1−α)cF(n)} + poly(n). Apply (EFC-T) with c′ ∈ (c, 1/12) and C₁ + 1. ∎

*Instances.*

- An affine F₂-subspace {Mx = v} with poly many rows: each row is a width-2 BP, or a parity chain. Together with Theorem C this gives the weight distribution of the satisfying assignments of C inside any coset of a linear code.
- An integer system Ax = b with poly(n) rows and poly-bounded entries: each row is one formula E_K from Theorem C.
- Any poly number of read-many automata with n^{α/2} states, scanning the variables in arbitrary and state-dependent order.

**Why this is not trivial.** Without C, an integer system Ax = b alone is counted in time 2^{n/2}poly(n) by meet-in-the-middle. A width-W BP alone is counted in time poly(W, T) by dynamic programming. The conjunction with an arbitrary log-treewidth circuit defeats both, and before [EFC] no deterministic algorithm with time 2^n/n^{ω(1)} was known even for C a formula of size n³ (see [EFC, §1] for prior bounds). The point of Theorems A and D is that narrow BPs, which have no poly-size formulas known, still fit inside (EFC-T) because only gate-to-gate wires count.

## 5. Theorem E: a conditional NQP lower bound (Murray–Williams transfer)

**(MW-T)** Murray and Williams, "Circuit lower bounds for nondeterministic quasi-polytime: an easy witness lemma for NP and NQP", STOC 2018. As we recall it: let 𝒞 be a circuit class closed under projections and under composition with AC⁰ on top and at the bottom, up to poly size. Suppose that for some ε > 0 and every k, satisfiability of n-input, n^k-size 𝒞-circuits is decidable in nondeterministic time 2^{n−n^ε}. Then NQP ⊄ 𝒞. **The exact closure conditions should be checked against the paper before Theorem E is relied on.**

**Theorem E.** Assume (EFC-T) and (MW-T). For every fixed 0 ≤ α < 1, NQP is not contained in the class 𝒞_α of poly-size circuits of gate treewidth ≤ α log n + O(1) with constant fan-in. Consequently, for every fixed δ < 1/2, NQP is not contained in deterministic BPs of width n^δ and poly length.

Erratum: Theorem E is withdrawn; see JetComplexity_MurrayWilliamsTransferAudit_20261225.

*Proof.* Fix α′ ∈ (α, 1). Closure under projections is [the earlier package, Lemma B1]. Closure under AC⁰ ∘ 𝒞_α ∘ AC⁰ holds with treewidth unchanged up to O(1) and constant fan-in growth, by Theorem B. Satisfiability is a special case of counting.

For n^k-size circuits, (EFC-T)(ii) with ξ = 1 − α gives deterministic time 2^{n − n·2^{−7(log n)^{2/3}(log log n)^{O(k)}}}. This is at most 2^{n − n^{ε}} for every ε < 1 and large n. So (MW-T) applies.

The BP statement follows from Theorem A: a BP of width n^δ has gate treewidth ≤ 2δ log n + 1, and 2δ < 1. ∎

*Comparison.* [EFC, §7] obtains NE ⊄ NC¹ (formulas) by a different route, through Chen–Ren hard tables and depth. Theorem E covers a class that contains NC¹ and narrow BPs, at the cost of the larger class NQP. Narrow BPs are not known to be in NC¹. [EFC] Thm 1.2 counts BPs of width up to n^{1−ε} directly, but BPs are not obviously closed under AC⁰ on top, so it does not feed (MW-T) by itself. Theorem A is what puts BPs inside a typical class.

## Open questions

1. Can width n^δ for δ ≥ 1/2 be reached in Theorems D and E? This would need a BP encoding with gate treewidth (1+o(1))log W, or a version of (EFC-T) above log n.
2. Is there a nondeterministic-BP analogue? The subset-of-states encoding costs W bits, which is far too many.
3. Do Theorems C and D extend to the polynomial-treewidth and planar regime ([EFC] Thm 5.1)? Theorem B keeps the treewidth; planarity needs separate care.
4. Check the hypotheses of (MW-T) exactly.

## Credits

The source theorems are by the AI-generated manuscript [EFC] (jet-complexity/ai-complexity-notes, paper 02). The gate-treewidth model is from [EFC]. The algorithm-to-lower-bound method is due to Williams and to Murray–Williams. Theorems A–E are elementary reductions, written for review.

Authored by AI; not verified by humans.
