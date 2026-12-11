# Isomorphism-reflecting maps from graphs to groups: proofs

Written proof, not independently audited.

## 0. Definitions

All graphs are finite and simple. For a class 𝒞 of graphs closed under isomorphism, 𝒞_n is the set of graphs in 𝒞 on n vertices and t_𝒞(n) is the number of isomorphism classes in 𝒞_n. Logarithms are to base 2.

A map F from 𝒞_n to finite groups is **isomorphism-reflecting** if F(X) ≅ F(Y) implies X ≅ Y. A *kernel reduction* (X, Y) ↦ (F(X), F(Y)) from isomorphism on 𝒞 to group isomorphism is correct exactly when F preserves and reflects isomorphism, so every kernel reduction is isomorphism-reflecting. The Baer–Lovász–Tutte map X ↦ P_X (groups of order p^{n+|E(X)|}) is one (He–Qiao, arXiv:2003.07200, Theorem 1.1).

A **disjunctive** map assigns to each X a nonempty finite set F(X) of finite groups such that X ≇ Y implies that no group in F(X) is isomorphic to a group in F(Y). (This covers reductions that output several candidate groups and accept if any pair matches.)

The **size** of F on 𝒞_n is N_F(n) = max |A| over X ∈ 𝒞_n and A ∈ F(X), and L_F(n) = log N_F(n).

## 1. Upper count: solvable groups

**Lemma 1.1.** Let N ≥ 16 and L = log N. The number of isomorphism classes of solvable groups of order N is at most 2^{L³/2 + L²}. The number of isomorphism classes of solvable groups of order at most N is at most 2^{L³/2 + L² + L}.

*Proof.* Let G be solvable of order N = p_1 ⋯ p_m (primes with repetition, m ≤ L). Refine a derived series to a composition series G = G_1 ▷ G_2 ▷ ⋯ ▷ G_{m+1} = 1; every factor G_i/G_{i+1} is cyclic of prime order, say p_i (after renaming). Choose a_i ∈ G_i ∖ G_{i+1}.

(i) Normal form. The cosets of G_{i+1} in G_i are a_i^e G_{i+1}, 0 ≤ e < p_i, because a_i G_{i+1} generates G_i/G_{i+1}. By induction on i from m down to 1, every element of G_i has a unique expression a_i^{e_i} a_{i+1}^{e_{i+1}} ⋯ a_m^{e_m} with 0 ≤ e_k < p_k.

(ii) Relations. a_i^{p_i} ∈ G_{i+1}, so a_i^{p_i} = w_{ii}, a normal-form word in a_{i+1}, …, a_m. For i < j, a_j ∈ G_j ⊆ G_{i+1} and G_{i+1} ⊴ G_i, so a_i^{-1} a_j a_i = w_{ij}, a normal-form word in a_{i+1}, …, a_m.

(iii) The data determine G. Let P be the group with generators x_1, …, x_m and the relations x_i^{p_i} = w_{ii}(x), x_i^{-1} x_j x_i = w_{ij}(x) for i < j. The assignment x_i ↦ a_i satisfies the relations, so P maps onto G. Let P_i = ⟨x_i, …, x_m⟩. We show |P_i| ≤ p_i ⋯ p_m by downward induction. For i = m, x_m^{p_m} = w_{mm} is the empty word, so |P_m| ≤ p_m. For i < m, conjugation y ↦ x_i^{-1} y x_i maps the generators of P_{i+1} into P_{i+1}, hence maps P_{i+1} into itself; it is injective and P_{i+1} is finite by induction, so it is a bijection of P_{i+1}, and conjugation by x_i^{-1} also preserves P_{i+1}. So x_i normalises P_{i+1}, P_i = ⟨x_i⟩ P_{i+1}, and x_i^{p_i} ∈ P_{i+1} gives |P_i| ≤ p_i |P_{i+1}|. Hence |P| ≤ N = |G|, and the surjection P → G is an isomorphism.

(iv) Counting. The data are: the sequence (p_1, …, p_m), at most m! ≤ 2^{L log L} choices; m power words and m(m−1)/2 conjugation words, each one of at most ∏_{k} p_k = N normal forms. So the number of classes is at most 2^{L log L} · N^{m + m(m−1)/2} ≤ 2^{L log L + L² + L²(L−1)/2} = 2^{L³/2 + L²/2 + L log L}, and L log L ≤ L²/2 for L ≥ 4. Summing over the at most N orders ≤ N adds L to the exponent. ∎

For arbitrary finite groups we use Pyber's enumeration theorem (L. Pyber, *Enumerating finite groups of given order*, Ann. of Math. 137 (1993) 203–220; main theorem; the paper was not re-opened for this package): the number of groups of order N is at most N^{(2/27 + o(1)) μ(N)²}, μ(N) the largest exponent in the prime factorisation of N; in particular at most 2^{(2/27 + o(1)) L³}.

## 2. Lower count: class-2 groups of exponent p

**Lemma 2.1.** Let p be an odd prime and m ≥ 6. There are at least p^{(2/27) m³ − 2m²} pairwise non-isomorphic groups of order p^m, all of nilpotency class ≤ 2 and exponent p.

*Proof.* Let d = ⌈2m/3⌉, e = m − d, V = F_p^d, D = dim Λ²V = d(d−1)/2; then 0 ≤ e ≤ D. For a subspace U ⊆ Λ²V of codimension e, let π_U : Λ²V → W_U = Λ²V/U and define P_U on the set V × W_U by

  (v, w)(v′, w′) = (v + v′, w + w′ + ½ π_U(v ∧ v′)).

This is Baer's construction: associativity holds because (v, v′) ↦ ½π_U(v ∧ v′) is bilinear, the identity is (0, 0), and (v, w)^{-1} = (−v, −w). Since v ∧ v = 0, (v, w)^k = (kv, kw), so P_U has exponent p; |P_U| = p^{d+e} = p^m. The commutator of (v, w) and (v′, w′) is (0, π_U(v ∧ v′)), independent of w, w′. As π_U is onto, P_U′ = 0 × W_U, which is central; so Φ(P_U) = P_U^p P_U′ = 0 × W_U and P_U/Φ(P_U) ≅ V.

Suppose φ : P_U → P_{U′} is an isomorphism. It maps Φ(P_U) onto Φ(P_{U′}) and induces F_p-linear bijections g : V → V and h : W_U → W_{U′}. Applying φ to commutators, h(π_U(v ∧ v′)) = π_{U′}(gv ∧ gv′) for all v, v′, so h ∘ π_U = π_{U′} ∘ Λ²g. Taking kernels, Λ²g(U) = U′. So isomorphic groups come from subspaces in one GL(V)-orbit, and the number of isomorphism classes is at least the number of codimension-e subspaces divided by |GL_d(F_p)| < p^{d²}. The number of e-dimensional subspaces of F_p^D (equivalently of codimension-e subspaces) is at least p^{e(D−e)}.

Estimate: d ≤ 2m/3 + 1, m/3 − 1 ≤ e ≤ m/3, D ≥ 2m²/9 − m/3, so D − e ≥ 2m²/9 − 2m/3 and e(D − e) ≥ (m/3 − 1)(2m²/9 − 2m/3) ≥ 2m³/27 − 4m²/9. With d² ≤ 4m²/9 + 4m/3 + 1 ≤ 14m²/9 for m ≥ 2, the exponent is at least 2m³/27 − 2m². ∎

## 3. The counting barrier

**Theorem 3.1.** Let F be an isomorphism-reflecting or disjunctive map on 𝒞_n.

(a) If every group in the image is solvable, then L_F(n) ≥ (2 log t_𝒞(n))^{1/3} − 1.

(b) For arbitrary groups, modulo Pyber's theorem, L_F(n) ≥ ((27/2) log t_𝒞(n))^{1/3} (1 − o(1)) as t_𝒞(n) → ∞.

*Proof.* Choose one representative X_1, …, X_t of each isomorphism class of 𝒞_n (t = t_𝒞(n)). Isomorphism-reflecting: the classes of F(X_1), …, F(X_t) are pairwise distinct. Disjunctive: the sets of classes of F(X_1), …, F(X_t) are nonempty and pairwise disjoint, so picking one class from each again gives t distinct classes. In both cases t is at most the number of isomorphism classes of groups of order ≤ N_F(n). With L = L_F(n), Lemma 1.1 gives log t ≤ L³/2 + L² + L ≤ (L + 1)³/2 (if N_F(n) < 16 the bound is trivial after adjusting constants), so L + 1 ≥ (2 log t)^{1/3}. For (b) use Pyber's bound in the same way. ∎

**Theorem 3.2 (sharpness, as functions).** Let p be an odd prime and m ≥ 6. If t_𝒞(n) ≤ p^{(2/27)m³ − 2m²}, there is an isomorphism-preserving and isomorphism-reflecting map from 𝒞_n to groups of order p^m (class 2, exponent p).

*Proof.* By Lemma 2.1 there are at least t_𝒞(n) isomorphism classes of such groups; send the i-th class of 𝒞_n to the i-th group class. ∎

So the least possible size of an isomorphism-reflecting map is 2^{Θ((log t_𝒞(n))^{1/3})}; for solvable targets this is unconditional at both ends, and for arbitrary targets the upper constant comes from Pyber. Theorem 3.2 says nothing about computability.

## 4. Counts for specific classes

**Lemma 4.1.**
(a) All graphs, and all tournaments: t(n) ≥ 2^{n(n−1)/2}/n!, so log t(n) ≥ n²/2 − n log n.
(b) Disjoint unions of cycles (2-regular graphs): log t(n) ≥ √n − 3 for n ≥ 9.

*Proof.* (a) There are 2^{n(n−1)/2} labelled graphs (tournaments) on [n], and an isomorphism class contains at most n! of them. (b) Let k = ⌊√n⌋. For each subset S ⊆ {3, …, k} take the disjoint union of cycles of the lengths in S together with one cycle of length n − ΣS. Since ΣS ≤ k²/2 ≤ n/2, the last cycle has length ≥ n/2 > k, so it is the unique longest cycle and S is recovered from the isomorphism class. This gives 2^{k−2} ≥ 2^{√n − 3} classes. ∎

**Corollary 4.2.**
(a) Every isomorphism-reflecting (or disjunctive) map from graphs, or from tournaments, on n vertices to solvable groups has size ≥ 2^{(1−o(1)) n^{2/3}}; to arbitrary groups, modulo Pyber, ≥ 2^{(1−o(1))(27/4)^{1/3} n^{2/3}} ≈ 2^{1.89 n^{2/3}}.
(b) For disjoint unions of cycles, whose isomorphism problem is trivial, the size is ≥ 2^{(2√n − 6)^{1/3} − 1} = 2^{Ω(n^{1/6})} for solvable targets.
(c) Hence there is no polynomial-time kernel reduction from isomorphism on any class with log t_𝒞(n) = ω(log³ n) to GpI-Table with solvable output groups (unconditionally), or with arbitrary output groups (modulo Pyber): a polynomial-time reduction writes Cayley tables of size N² ≤ poly(n), so L = O(log n) and log t_𝒞(n) = O(log³ n). This covers graph isomorphism, tournament isomorphism, and even 2-regular graphs.

*Proof.* Theorem 3.1 with Lemma 4.1. ∎

**Remark 4.3 (conjunctive maps escape counting).** If F(X) = (F_1(X), …, F_k(X)) and X ≅ Y ⟺ F_i(X) ≅ F_i(Y) for all i, counting only gives k · log(#groups) ≥ log t, which allows k = poly(n) and tiny groups: for instance F_i(X) = Z/2 or Z/3 according to the i-th bit of a canonical form of X. Such maps are computable exactly as fast as a complete invariant of the matching shape. So the barrier is specific to kernel and disjunctive shapes.

## 5. Kernel routes through 3-tensors

**Proposition 5.1.** Let F map n-vertex graphs to 3-tensors over finite fields F_q (q may depend on the graph) of format a × b × c, preserving and reflecting isomorphism (GL_a × GL_b × GL_c). Let s = a + b + c, maximised over the graphs. Then s · log q ≥ 3 ((log t(n))/2)^{1/3} for the largest q^{s} used, so q^s ≥ 2^{3((n²/2 − n log n)/2)^{1/3}} = 2^{(1−o(1)) (27/4)^{1/3} n^{2/3}}. Consequently, composing any kernel reduction GI → 3-TI with an algorithm running in time q^{O(a+b+c)} (for instance Qiao–Zhang, Theorem 1.2, claimed) gives at best 2^{Ω(n^{2/3})} for GI.

*Proof.* For a fixed field and format there are at most q^{abc} ≤ q^{(s/3)³} tensors. Let T be the largest value of q^{(s/3)³} over the outputs. The pairs (q, format) with q^{(s/3)³} ≤ T number at most T (for T ≥ 2, crudely), so the outputs fall into at most T · T = T² classes, and reflection gives t(n) ≤ T². Hence (s/3)³ log q ≥ (log t)/2 for the maximising output, and since log q ≥ 1, s log q ≥ 3 ((log t)/2)^{1/3} (log q)^{2/3} ≥ 3 ((log t)/2)^{1/3}. ∎

## 6. Complexity consequences of a reduction (folklore and the claimed Qiao–Zhang theorem)

**Proposition 6.1 (folklore).** If a language A reduces to GpI-Table by a polynomial-time many-one (or polynomial-time Turing) reduction, then A ∈ DTIME(n^{O(log n)}).

*Proof.* Each query is a pair of groups of order N ≤ poly(n). A group of order N has a generating sequence of length ≤ log N (each new element at least doubles the subgroup). Generator enumeration: fix such a sequence for the first group, try all ≤ N^{log N} images in the second, and check whether the map extends to an isomorphism by breadth-first search over words, in poly(N) each. Total n^{O(log n)}. ∎

So GI ≤_p GpI-Table would give GI in exp(O(log² n)); the best published unconditional bound for GI is quasipolynomial (Babai 2016). Under the claimed Qiao–Zhang Theorem 1.1 (GpI-Table in poly(N)), any such reduction puts A in P, and conversely every A ∈ P reduces trivially; so for every graph class, "isomorphism on 𝒞 reduces to GpI-Table" is equivalent to "isomorphism on 𝒞 is in P". (This equivalence is also recorded in the companion package on automorphism-faithful reductions.)

## 7. Self-check

- Lemma 1.1 (iii): the bound |P| ≤ N uses only that x_i normalises P_{i+1}; the finiteness of P_{i+1} is supplied by induction before it is used. No consistency check of the presentation is needed because we start from an actual group.
- Lemma 2.1: the factor ½ needs p odd. The iso-invariance argument uses only that φ preserves Φ and commutators.
- Theorem 3.1 uses only reflection, not preservation; preservation is needed only for the reduction to be correct.
- Weakest point: part (b) of Theorem 3.1 and the "arbitrary groups" halves of Corollary 4.2 rest on Pyber's theorem, which we cite without re-opening. Everything stated for solvable targets is self-contained.
- Proposition 5.1: the summation over formats is crude; only the order of magnitude 2^{Θ(n^{2/3})} is claimed.

## References

L. Babai, Graph isomorphism in quasipolynomial time, STOC 2016. X. He, Y. Qiao, On the Baer–Lovász–Tutte construction of groups from graphs: isomorphism types and homomorphism notions, arXiv:2003.07200 (Eur. J. Combin. 2021), Theorem 1.1. G. L. Miller, On the n^{log n} isomorphism technique, STOC 1978. L. Pyber, Enumerating finite groups of given order, Ann. of Math. 137 (1993). Y. Qiao, C. Zhang, Testing isomorphism of finite groups in time polynomial in the group order, manuscript, 3 November 2026, Theorems 1.1 and 1.2 (claimed, unrefereed). R. Baer, Groups with abelian central quotient group, Trans. AMS 44 (1938).
