# Mutation equivalence of acyclic exchange matrices is graph-isomorphism complete

## Headline

Mutation equivalence of two acyclic exchange matrices (quivers or valued quivers) is polynomial-time equivalent to graph isomorphism (GI) (Theorems 2 and 3). It is therefore solvable in quasipolynomial time, lies in NP ∩ coAM, and is not NP-complete unless the polynomial hierarchy collapses. This settles the complexity of the comparison step in Qiyue Tang's papers on Fomin's mutation-equivalence problem. In "Decidability of Mutation-Acyclicity" (Hexagon 2611.00163, Lemma on acyclic comparison) that step is an exhaustive 2^m search over orientations. In "Complexity of Mutation-Acyclicity and Matrix Mutation Equivalence" (Hexagon 2611.00180, Theorem 1.2) it gives an NP upper bound with no lower bound. For the promise problem in which both inputs are mutation-acyclic, our results give promise-(NP ∩ coAM) membership and GI-hardness. Tang classified the mutation-cyclic side exactly (RE-complete and strongly NP-hard). The acyclic side now has a classification too: it is exactly as hard as GI.

## Results

| # | Statement | Source question | Status |
|---|---|---|---|
| 1 | Two acyclic orientations of a finite graph are joined by source reversals iff they have the same circulation on every cycle (self-contained proof of Pretzel's criterion) | Tool for 2611.00163 Lemma 4.1 / 2611.00180 Lemma 7.1 | PROVED (known result; new short proof) |
| 2 | Mutation equivalence of two acyclic skew-symmetrizable matrices reduces in polynomial time to GI, via a cyclic cover digraph with M = 2n+1 sheets | Complexity of acyclic comparison, 2611.00163 §4, 2611.00180 Thm 1.2 | PROVED (uses Caldero–Keller / Liu–Pan source–sink theorem) |
| 3 | GI reduces in polynomial time to mutation equivalence of two connected, bipartite, acyclic quivers with all multiplicities 1 | Lower bound for 2611.00180 Thm 1.2 | PROVED |
| 4 | Corollaries: acyclic-pair equivalence is GI-complete; it runs in quasipolynomial time and lies in NP ∩ coAM; it is not NP-hard unless PH = Σ₂ᵖ; it is in P for bounded valence; the promise problem (both inputs mutation-acyclic) is in promise-(NP ∩ coAM) and GI-hard | Same | PROVED (given the cited theorems of Babai, Luks, Goldreich–Micali–Wigderson, Boppana–Håstad–Zachos, Tang) |

### Conventions

An exchange matrix is an integral n×n matrix B = (b_ij) with a positive integral diagonal D = diag(d_i) such that d_i b_ij = −d_j b_ji. Then b_ij and b_ji are both zero or have opposite signs. The underlying valued graph Γ(B) has vertex set {1,…,n}, an edge {i,j} whenever b_ij ≠ 0, and the label (|b_ij|, |b_ji|) attached to the ordered pair (i,j). The orientation of B is the antisymmetric function ε_B(i,j) = sign(b_ij) ∈ {±1} on ordered pairs (i,j) that span an edge; we write i → j when b_ij > 0. Thus B is determined by Γ(B) together with ε_B. B is acyclic if this directed graph has no directed cycle. Mutation μ_k is the Fomin–Zelevinsky formula

(μ_k B)_ij = −b_ij if k ∈ {i,j}; otherwise b_ij + [b_ik]_+[b_kj]_+ − [−b_ik]_+[−b_kj]_+.

B ~ C (mutation equivalent up to relabeling) if C = Pᵀ μ_{k_t}⋯μ_{k_1}(B) P for some permutation matrix P.

**Source and sink mutations.** If k is a source (b_ik ≤ 0 ≤ b_kj for all i, j), then [b_ik]_+ = 0 and [−b_kj]_+ = 0, so both correction terms vanish. The same holds at a sink. Hence μ_k only negates row and column k. It reverses every edge at k, preserves Γ(B), turns k into a sink (resp. source) and preserves acyclicity.

**Input theorem (acyclic comparison).** If two acyclic exchange matrices are mutation equivalent up to relabeling, then they are joined by source and sink mutations followed by a relabeling. This is Caldero–Keller, *From triangulated categories to cluster algebras II*, Corollary 4, for skew-symmetric matrices, and Liu–Pan, Theorem 3, for sign-skew-symmetric matrices. Tang uses both in exactly this form in Hexagon 2611.00163, Lemma 4.1.

Circulation: for a closed walk W = (v_0, v_1, …, v_ℓ = v_0) in Γ(B), put c_B(W) = Σ ε_B(v_{s−1}, v_s). This is the number of edges traversed forward minus the number traversed backward. For a simple cycle, |c_B(W)| ≤ ℓ ≤ n.

### 1. Flip criterion (PROVED)

**Proposition 1.** Let G be a finite graph and let O_1, O_2 be acyclic orientations of G, with sign functions ε_1, ε_2. The following are equivalent:
(a) O_2 is obtained from O_1 by a finite sequence of source reversals;
(b) O_2 is obtained from O_1 by a finite sequence of source and sink reversals;
(c) c_1(W) = c_2(W) for every closed walk W;
(d) there is g : V → ℤ with ε_1(x,y) − ε_2(x,y) = 2(g(y) − g(x)) on every edge.

This is Pretzel's theorem (O. Pretzel, *On reorienting graphs by pushing down maximal vertices*, Order 3 (1986)). The following short proof is self-contained.

*Proof.* (a)⇒(b) is trivial.

(b)⇒(d). Reversing a source s of O changes ε(s,y) from +1 to −1 for each neighbour y, and changes nothing else. This adds 2(h(y) − h(s)) with h = 1_{s}, so it changes the potential by +1 at s. A sink reversal changes it by −1 at s. Summing over the sequence gives g.

(d)⇒(c). The right side of (d) telescopes to 0 around any closed walk.

(c)⇒(d). Let d = (ε_1 − ε_2)/2. This takes values in {0, ±1}, is antisymmetric, and has zero sum around every closed walk. On each connected component, fix a root and define g(v) as the sum of d along any path from the root. This is well defined by (c), and d(x,y) = g(y) − g(x).

(d)⇒(a). Work on one component; source reversals on different components do not interact. Shift g so that its maximum is m⁺. Induct on Φ = Σ_v (m⁺ − g(v)) ≥ 0. If Φ = 0, then g is constant, d = 0 and O_1 = O_2. Otherwise let m = min g < m⁺ and U = {v : g(v) = m}, a proper nonempty subset of V.

For u ∈ U and a neighbour w ∉ U we have g(w) > g(u) and g(w) − g(u) = d(u,w) ≤ 1. Hence d(u,w) = 1, so ε_1(u,w) = +1, that is, u → w in O_1. The restriction of O_1 to U is acyclic, so it has a source s. Every edge at s that leaves U also points away from s, so s is a source of O_1. Reverse s. The new ε_1′ satisfies (d) with g′ = g + 1_{s}, which is still integral. Since g′(s) = m + 1 ≤ m⁺, the maximum is unchanged and Φ drops by 1. Iterate. ∎

*Enumeration-only data:* `flipcheck.cpp` checks (a)⇔(c) by brute force on C5, C6, K4, K5, K3,3, the triangular prism and a disconnected graph. It also checks that (c) modulo 2n+1 agrees with (c). No mismatches; the class counts are (n−1)! for K_n, as Greene–Zaslavsky predict.

### 2. Reduction to graph isomorphism (PROVED)

**Construction.** Let B be an acyclic exchange matrix of order n and let M = 2n + 1. The coloured digraph D(B) has vertex set {1,…,n} × ℤ/M and two kinds of arcs:
- shift arcs (x,t) → (x,t+1), coloured "shift";
- for every ordered pair (x,y) spanning an edge of Γ(B), and every t, an arc (x,t) → (y, t + ε_B(x,y)), coloured by the label (|b_xy|, |b_yx|).

Labels are numbered jointly for the two inputs. D(B) has nM vertices and M(n + 2|E|) arcs, so it is computable in polynomial time from the binary input. Isomorphism of vertex- and arc-coloured digraphs reduces in polynomial time to GI by standard gadgets (Miller 1979; Köbler–Schöning–Torán, *The Graph Isomorphism Problem*, 1993, §1).

**Theorem 2.** Let B_1, B_2 be acyclic exchange matrices of the same order n. Then B_1 ~ B_2 if and only if D(B_1) ≅ D(B_2) as coloured digraphs.

*Proof.* (⇒) By the input theorem, there are a permutation φ and source/sink mutations taking B_1 to the relabeled matrix B_2^φ with entries (B_2)_{φ(i)φ(j)}. Source and sink mutations preserve Γ, so φ is an isomorphism of valued graphs Γ(B_1) → Γ(B_2). Write ε_2^φ(x,y) = ε_2(φx, φy).

By Proposition 1 (b)⇒(d), there is g : V → ℤ with ε_1(x,y) − ε_2^φ(x,y) = 2(g(y) − g(x)). Put f = −2g. Then ε_1(x,y) + f(y) − f(x) = ε_2^φ(x,y) on every edge.

Define Ψ(x,t) = (φx, t + f(x)) mod M. Ψ is a bijection that sends shift arcs to shift arcs. It sends the arc (x,t) → (y, t + ε_1(x,y)) to (φx, t + f(x)) → (φy, t + ε_1(x,y) + f(y)) = (φy, (t + f(x)) + ε_2(φx,φy)). That is an arc of D(B_2) with the same label. Both digraphs have the same number of arcs, so Ψ is an isomorphism.

(⇐) Let Ψ : D(B_1) → D(B_2) be an isomorphism. Shift arcs form n disjoint directed M-cycles, one for each fibre {x} × ℤ/M. Ψ permutes these cycles and commutes with the shift, so Ψ(x,t) = (φx, t + f(x)) for a bijection φ and some f : V → ℤ/M.

Ψ preserves labelled arcs, and each edge of Γ(B_i) gives exactly 2M labelled arcs. Hence φ is an isomorphism of valued graphs, and ε_1(x,y) + f(y) − f(x) ≡ ε_2^φ(x,y) (mod M) on every edge. Summing around a closed walk, the terms in f cancel, so c_1(W) ≡ c_2^φ(W) (mod M).

Take W to be a fundamental cycle with respect to a spanning forest. W is simple, so |c_i(W)| ≤ n < M/2, and the congruence becomes an equality. The fundamental cycles generate the cycle space, and c is additive on it, so c_1 = c_2^φ on all closed walks. By Proposition 1 (c)⇒(a), the orientation of B_1 reaches that of B_2^φ by source reversals. These are source mutations, and they keep Γ(B_1) = Γ(B_2^φ). Since B is determined by Γ and ε, the mutations take B_1 to B_2^φ, so B_1 ~ B_2. ∎

### 3. Graph isomorphism reduces to acyclic comparison (PROVED)

**Theorem 3.** There is a polynomial-time map G ↦ Q_G from finite simple graphs to connected (when G is connected), bipartite, acyclic quivers with all entries in {0, ±1} such that G ≅ H if and only if Q_G ~ Q_H.

*Construction.* G⁺ attaches three new pendant vertices to every vertex of G. S(G⁺) subdivides every edge of G⁺ once. Q_G orients every edge of S(G⁺) from its endpoint in V(G⁺) to the subdivision vertex. Q_G has no directed path of length 2, so it is acyclic.

*Proof.* If G ≅ H, then the isomorphism extends to the pendant and subdivision vertices and gives a quiver isomorphism Q_G ≅ Q_H, hence Q_G ~ Q_H.

Conversely, suppose Q_G ~ Q_H. By the input theorem and because source/sink mutations preserve underlying graphs, S(G⁺) ≅ S(H⁺) as graphs. In S(G⁺), the degree-2 vertices are exactly the subdivision vertices: original vertices have degree deg_G(v) + 3 ≥ 3 and pendant vertices have degree 1. An isomorphism therefore maps subdivision vertices to subdivision vertices. Two non-subdivision vertices are adjacent in G⁺ exactly when they have a common subdivision neighbour. Hence G⁺ ≅ H⁺. In G⁺ the degree-1 vertices are exactly the pendant vertices, so deleting them gives G ≅ H. ∎

GI restricted to connected graphs is GI-complete: replace both graphs by their complements when G is disconnected, and output a fixed "no" instance when exactly one is connected. So the hardness holds for connected inputs.

### 4. Consequences (PROVED, given the cited theorems)

Let ACYC-ME be the language of pairs of acyclic exchange matrices that are mutation equivalent up to relabeling. Acyclicity is testable in polynomial time.

(i) ACYC-ME is GI-complete under polynomial-time many-one reductions (Theorems 2 and 3). This holds already for skew-symmetric matrices with entries in {0, ±1}.

(ii) ACYC-ME is decidable in time exp((log L)^{O(1)}) by Babai's quasipolynomial GI algorithm (STOC 2016). Tang's comparison searches 2^m orientations. Tang's general certificate bound in Hexagon 2611.00180 runs in time (2nh)^{poly(n)}.

(iii) ACYC-ME ∈ NP ∩ coAM, because GI ∈ coAM (Goldreich–Micali–Wigderson). If ACYC-ME were NP-hard, then coNP ⊆ AM and PH = Σ₂ᵖ (Boppana–Håstad–Zachos). The NP upper bound of 2611.00180, Theorem 1.2, therefore cannot be matched by an NP-hardness result on acyclic inputs unless PH collapses.

(iv) For bounded maximum valence Δ of Γ(B), D(B) has valence ≤ 2Δ + 2. The coloured-digraph-to-graph gadgets keep the valence bounded, so ACYC-ME restricted to valence ≤ Δ is in P by Luks's bounded-valence algorithm (1982).

(v) Promise problem with both inputs mutation-acyclic. "Equivalent" has NP certificates (Tang, 2611.00180, Theorem 1.2). For "inequivalent", Merlin sends Tang's Euler/real-root certificates for B_1 and B_2. These are polynomial-size, exist for every mutation-acyclic input by 2611.00180 Theorem 1.1, and are deterministically verified. An accepted certificate yields acyclic S(E_i) ~ B_i. Theorem 2 then reduces the question to graph non-isomorphism, which is in AM. Since MAM = AM, the promise problem is in promise-(NP ∩ coAM). By Theorem 3 it is GI-hard. The same holds for Tang's one-sided promise problem (at least one input mutation-acyclic) whenever the other input is also mutation-acyclic; the remaining case requires certifying mutation-cyclicity (Open question 1).

## What is new relative to the sources

- 1: Known (Pretzel 1986). New here: the short potential-descent proof, and its use for mutation equivalence. Tang uses a word-compression lemma instead (2611.00180, Lemma 7.1).
- 2: New. The Z/(2n+1) cyclic-cover encoding turns the comparison of acyclic seeds into graph isomorphism. Tang's comparison is a 2^m search (2611.00163) or an NP guess (2611.00180).
- 3: New. Neither source gives a lower bound for mutation equivalence with acyclic or mutation-acyclic inputs. Their hardness results (RE-completeness, strong NP-hardness) concern mutation-cyclic pairs only.
- 4: New corollaries: quasipolynomial time, NP ∩ coAM, non-NP-hardness unless PH collapses, P at bounded valence, and coAM for the two-sided promise problem.

## Enumeration-only data

`flipcheck.cpp` (C++, `g++ -O2 -std=c++17`, under 1 s). For every pair of acyclic orientations of C5, C6, K4, K5, K3,3, the prism and C3 ⊔ P3, source-reversal reachability (BFS) agrees with the integral potential criterion and with its reduction modulo 2n+1. Class counts: C5: 4, C6: 5, K4: 6, K5: 24, K3,3: 31, prism: 26, C3 ⊔ P3: 2. Zero mismatches. This is a sanity check, not part of any proof.

## Open questions

1. **Lower bound for mutation-acyclicity.** Is recognizing mutation-acyclicity (in NP by Hexagon 2611.00180, Theorem 1.1) NP-hard, or in coNP, or in P? Nothing in Theorems 2–3 addresses recognition; they concern only the comparison once acyclic representatives are known. Equivalently: is mutation-cyclicity certifiable?
2. **Search versus decision.** Given a mutation-acyclic B, can an acyclic representative be found in polynomial time? If so, (v) gives the one-sided promise problem of 2611.00163 GI-completeness outright.
3. **Least undecidable order.** Tang's RE-complete instance (Hexagon 2611.00158, Theorem 1.1) has a fixed but large order N₀. Order 3 is decidable (Assem–Blais–Brüstle–Samson for cyclic classes; Tang for acyclic ones). Is mutation equivalence of two mutation-cyclic quivers of order 4 decidable?
4. **Canonical acyclic representatives.** Each flip class contains exactly one acyclic orientation with a unique sink at a prescribed vertex (Gebhard–Sagan). Can Babai's quasipolynomial canonical forms be combined with an efficient construction of this orientation from the cohomology class [ε] to give a quasipolynomial canonical form for mutation classes of acyclic matrices?
