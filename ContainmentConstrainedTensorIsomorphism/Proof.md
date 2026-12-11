# Proofs: containment-constrained tensor isomorphism

Status: informal, not independently audited.

## 0. Notation

F = F_q. For a 3-tensor T ∈ F^{n₁} ⊗ F^{n₂} ⊗ F^{n₃}, the group G = GL_{n₁}(F) × GL_{n₂}(F) × GL_{n₃}(F) acts by (A,B,C)·T. Aut(T) is the stabiliser. For cubes (n₁ = n₂ = n₃ = n), Σ = SL_n(F)³, Z_T = {(xI, yI, zI) : xyz = 1}, and T is **strongly rigid** if Aut(T) = Z_T. Write m_k = (q^k − 1)/(q − 1) for the number of lines in F^k, γ = gcd(n, q − 1) and ε = 2γ·q^{−(n−1)}.

**TI_⊆ (containment-constrained tensor isomorphism).** Input: tensors T, T′ of the same format and subspaces U, W ⊆ F^{n₁}, given by bases. Question: is there (A,B,C) ∈ G with (A,B,C)·T = T′ and A(U) ⊆ W? Constraints on modes 2 and 3 are handled the same way after permuting modes.

The exact-mark version asks for A(U) = W. It is equivalent to TI by the standard marking constructions (Futorny–Grochow–Sergeichuk; Grochow–Qiao). Containment differs only in "⊆".

## 1. Automorphisms of the unit tensor

Let ⟨m⟩ = Σ_{i=1}^m e_i ⊗ e_i ⊗ e_i.

**Lemma 1.1.** Aut(⟨m⟩) = {(P d₁, P d₂, P d₃) : P a permutation matrix, d_i invertible diagonal, d₁d₂d₃ = I}. Its projection to mode 1 is the full monomial group Mon_m(F).

*Proof.* The mode-1 slices of ⟨m⟩ span the space 𝒟 of diagonal matrices. The slice space of (A,B,C)·⟨m⟩ is B𝒟Cᵀ, since A only recombines slices. So an automorphism satisfies B𝒟Cᵀ = 𝒟. The rank-one elements of 𝒟 are exactly the nonzero multiples of e_ie_iᵀ. The map X ↦ BXCᵀ preserves rank, so it permutes these lines: Be_ie_iᵀCᵀ = λ_i e_{π(i)}e_{π(i)}ᵀ. Hence Be_i ∈ ⟨e_{π(i)}⟩ and Ce_i ∈ ⟨e_{π(i)}⟩, so B = Pd₂ and C = Pd₃ with P = P_π. Then (A,B,C)⟨m⟩ = Σ_i (d₂)_i(d₃)_i·Ae_i ⊗ e_{π(i)} ⊗ e_{π(i)}. This equals ⟨m⟩ iff Ae_i = ((d₂)_i(d₃)_i)^{−1}e_{π(i)}, that is, A = Pd₁ with d₁d₂d₃ = I. Conversely every such triple fixes ⟨m⟩. Given any monomial Pd₁, the triple (Pd₁, P, Pd₁^{−1}) is an automorphism, so the mode-1 projection is all of Mon_m(F). ∎

(The same description is eq. (20) of Grochow–Qiao, arXiv 2306.16317, used there for the k-diagonal gadget.)

## 2. Theorem 1: TI_⊆ is NP-complete over every finite field

**Theorem 1.** For every fixed q, TI_⊆ over F_q is NP-complete. It stays NP-hard with T = T′ = ⟨m⟩ and dim U = 1.

*Membership.* A witness (A,B,C) is checked by linear algebra.

*Step 1: exact weight in a linear code is NP-complete over F_q.* This is the classical result of Berlekamp, McEliece and van Tilborg (1978) for q = 2. We include a short reduction that works for every q.

Reduce from 3-dimensional matching (3DM): sets X, Y, Z of size r and triples t_1, …, t_k ⊆ X ⊔ Y ⊔ Z; is there a set of r disjoint triples covering everything? Let H ∈ F^{3r×k} be the incidence matrix (column j has 1 in the three rows of t_j). Put L = k + 1 and

  W = {(x, s, s, …, s) ∈ F^{k+L} : Hx = s·𝟙},

a linear subspace (𝟙 the all-ones vector of length 3r). Claim: W has a vector of weight exactly r + L iff a perfect matching exists.

- If M is a perfect matching, x = 𝟙_M and s = 1 give Hx = 𝟙 and weight r + L.
- Conversely, let (x, s𝟙_L) ∈ W have weight r + L. If s = 0, the weight is wt(x) ≤ k < r + L, which is impossible. So s ≠ 0 and wt(x) = r. Every element e has Σ_{j : e ∈ t_j} x_j = s ≠ 0, so some triple in supp(x) covers e. The triples in supp(x) cover elements 3·wt(x) = 3r times in total, and each of the 3r elements at least once. So each element is covered exactly once, and supp(x) is a perfect matching.

*Step 2: exact weight to TI_⊆.* Given a subspace W ⊆ F^m (as above, m = k + L) and a weight w, let u = e_1 + ⋯ + e_w and output (⟨m⟩, ⟨u⟩), (⟨m⟩, W). By Lemma 1.1 an isomorphism ⟨m⟩ → ⟨m⟩ is an automorphism, and its mode-1 part ranges over all monomial matrices. The set {Au : A monomial} is exactly the set of vectors of weight w. So the instance is a YES instance iff W contains a vector of weight w. ∎

**Variant for q ≥ 3 with U fixed.** Take a graph Γ = (V, E), let u = 𝟙 ∈ F^E and let W be the cut space {(x_a − x_b)_{ab ∈ E} : x ∈ F^V} (any orientation). Monomial images of 𝟙 are exactly the nowhere-zero vectors. A nowhere-zero cut vector is a proper colouring with colours in F. So the instance is a YES instance iff Γ is q-colourable, which is NP-complete for q ≥ 3.

**Corollary 1.2.** If TI_⊆ ≤_T^p TI over F_q, then PH = Σ₂^p.

*Proof.* TI over F_q is in NP ∩ coAM. Membership in coAM comes from the private-coin non-isomorphism protocol of Goldreich–Micali–Wigderson, which works verbatim for any action of a uniformly samplable group, together with the Goldwasser–Sipser simulation. Schöning (1988) showed that every set in NP ∩ coAM is in the second level of the low hierarchy, so Σ₂^{TI} = Σ₂^p. If SAT ≤_T^p TI_⊆ ≤_T^p TI, then Σ₃^p = Σ₂^{SAT} ⊆ Σ₂^{TI} = Σ₂^p. ∎

So **exact marks are free inside TI and containment marks are not**, unless the polynomial hierarchy collapses. The hardness comes entirely from large automorphism groups: in Theorem 1, T has |Aut| ≥ m!.

## 3. Theorem 2: on strongly rigid tensors, containment is search

Fix a strongly rigid n×n×n tensor T and T′ = g₀T with g₀ = (A₀,B₀,C₀). Every isomorphism T → T′ lies in g₀Z_T, so A₀ is determined up to a scalar. For each U, W the answer to TI_⊆ on ((T,U),(T′,W)) is therefore [A₀U ⊆ W].

**Theorem 2.**
(a) TI_⊆ on rigid pairs reduces to TI search: compute g₀ and test A₀U ⊆ W.
(b) Conversely, given an oracle answering TI_⊆ for the fixed pair (T, T′), in any mode and with any U, W, one computes g₀ modulo Z_T. This takes at most 3q(n+1)(n−1) containment queries, one TI query and poly(n, log q) field operations.
(c) Any algorithm that accesses (T, T′) only through mode-1 containment queries [A₀U ⊆ W] and outputs the line A₀⟨e₁⟩ needs at least q·(p − 1/m_n) queries to succeed with probability p over uniform g₀.

*Proof of (b).* First check T ≅ T′ with the TI query.

Next, locate the line ℓ = A₀⟨v⟩ for a given v ≠ 0 using queries with U = ⟨v⟩. Keep a subspace V_k ∋ A₀v of dimension k, starting from V_n = F^n. If k ≥ 2, choose a (k−2)-dimensional subspace C ⊂ V_k. The q + 1 hyperplanes of V_k containing C cover V_k. Query q of them in turn. Stop at the first YES, or take the last one if all q answers are NO. The chosen hyperplane contains A₀v. Set V_{k−1} to it. After n − 1 steps V₁ = ℓ. This costs at most q(n−1) queries.

Do this for v = e_1, …, e_n, e_1 + ⋯ + e_n. These n + 1 lines are a projective frame, and their images ℓ_1, …, ℓ_{n+1} determine A₀ up to a scalar. Pick w_i spanning ℓ_i and solve Σ λ_i w_i ∈ ℓ_{n+1} for λ, which is unique up to a common scalar. Then A₀ ∝ (λ_1w_1 | ⋯ | λ_nw_n).

Repeat for modes 2 and 3 by permuting modes in both tensors. This gives (A, B, C) with g₀ = (aA, bB, cC). Then T′ = abc·(A,B,C)T, so abc is found by comparing one nonzero entry. Replace C by abc·C. ∎

*Proof of (c).* Define a fake oracle that answers YES when U = 0 or W = F^n, and NO otherwise. For fixed U ≠ 0 and W ≠ F^n, pick u ∈ U ∖ 0. Then Pr[A₀U ⊆ W] ≤ Pr[A₀u ∈ W] = (q^{dim W} − 1)/(q^n − 1) ≤ 1/q, because A₀u is uniform on F^n ∖ 0. In the fake world the queries depend only on the coins, so a union bound shows that the real and fake transcripts differ with probability at most t/q. In the fake world the output is independent of g₀ and is correct with probability 1/m_n. So p ≤ t/q + 1/m_n. ∎

**Corollary 2.1.** For q ≤ poly(n), the following are equivalent:
- TI search on strongly rigid tensors (worst case over pairs) is in FP^{TI};
- TI_⊆ restricted to strongly rigid pairs is ≤_T^p TI.

For general q only the direction "search ⇒ TI_⊆" survives, and (c) shows that the descent route is genuinely pseudo-polynomial.

**Corollary 2.2 (link to OQ 1.9).** On strongly rigid T, TI_SL(T, T′) is decided from g₀ = (A₀,B₀,C₀): T ≅_SL T′ iff det g₀ ∈ det(Σ·Z_T) = {(a^n, b^n, c^n) : abc = 1}. That holds iff d₁d₂d₃ = 1 and d₁, d₂ are n-th powers, which is tested by d^{(q−1)/γ} = 1 without factoring. So TI_⊆|rigid ≤ TI would give TI_SL ≤ TI on strongly rigid instances (promise version). This is the search route recorded in ChargePseudorandomnessForSpecialLinearTI (Proposition 5), now phrased as one decision problem.

## 4. Theorem 3: structure queries cannot express containment

Model S, the dichotomy (Proposition 3) and the determinant simulation (Theorem A) are those of the package TensorStructureQueriesSeeOnlyDeterminants (Sections 1–4 of its proof). We use Theorem A as stated there: n ≥ 3, q ≥ 3, Aut(T) central, any Q-query algorithm in model S, and g₀ drawn from any right-Σ-invariant distribution. Except with probability Qε, the transcript equals Fake(coins, det g₀). No size bound on the queries is needed.

**Theorem 3.** Let n ≥ 3, q ≥ 3, T strongly rigid, v ≠ 0 and W ⊆ F^n of dimension k with 1 ≤ k ≤ n − 1. Put p = (q^k − 1)/(q^n − 1). Suppose an algorithm in model S (knowing T, v, W) outputs [A₀v ∈ W] with error at most 1/3 on every input (T, g₀T). Then it makes at least

  Q ≥ p(1 − p)/(3ε)

queries. For a hyperplane (k = n − 1) this gives Q ≥ q^{n−1}/(9(q+1)γ) ≥ q^{n−2}/(18γ).

*Proof.* Let g₀ be uniform in G. Let Y be the event A₀v ∈ W.

First, Y is independent of (det g₀, coins). Conditioned on det g₀ = d, g₀ = c_d s with s uniform in Σ. So A₀v = (c_d)₁(s₁v), and s₁v is uniform on F^n ∖ 0 because SL_n(q) is transitive on nonzero vectors. Hence Pr[Y | d] = p.

Let τ be the real transcript and φ = Fake(coins, det g₀). Then Pr[τ ≠ φ] ≤ Qε (Theorem A), so Pr[τ ≠ φ | Y] ≤ Qε/p and Pr[τ ≠ φ | ¬Y] ≤ Qε/(1 − p). Since φ is independent of Y, Pr[out(φ) = 1 | Y] = Pr[out(φ) = 1 | ¬Y]. Correctness requires Pr[out(τ) = 1 | Y] ≥ 2/3 and Pr[out(τ) = 1 | ¬Y] ≤ 1/3. Hence

  1/3 ≤ Qε(1/p + 1/(1 − p)) = Qε/(p(1 − p)).

For k = n − 1 we have 1/(q+1) ≤ p ≤ 1/q and 1 − p ≥ 2/3. ∎

**Matching upper bound.** In model S, O(n·q^{n−1}) individualisation queries recover g₀ modulo Z_T (TensorStructureQueriesSeeOnlyDeterminants, Section 4), and then [A₀v ∈ W] is read off. So containment costs between q^{n−2}/(18γ) and O(n q^{n−1}) structure queries. The gap is a factor O(nqγ).

**Reading.** The descent of Theorem 2(b) uses about nq containment queries. Each one costs at least q^{n−2}/poly structure queries. A hyperplane query has answer probability about 1/q. Proposition 3 forbids every probability strictly between ε and 1 for a single structure query, and Theorem 3 extends this to whole adaptive algorithms. So the halving step that the route needs is exactly the kind of question model S cannot ask.

## 5. Weakest steps

- Theorem 3 inherits Theorem A, whose weakest steps (Lemma 2, type II; Proposition 3, Case B2) were re-audited in that package. Nothing new is assumed.
- Corollary 1.2 uses TI ∈ coAM over F_q via the generic group-action protocol, and Schöning's lowness theorem. Both are standard; we did not re-open the sources for theorem numbers.
- Theorem 2 is stated for strongly rigid T. For T with small non-central Aut(T), the descent recovers g₀·Aut(T). The containment answer becomes "some automorphism-translate fits", and the equivalence with search needs Aut(T) to be enumerable.
