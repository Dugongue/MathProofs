# Pure pairs are equivalent to the log-rank conjecture: definitions and proofs

Status: written proof, not independently audited.

## 0. Conventions

Graphs are finite, simple and loopless. A_G is the 0/1 adjacency matrix (zero diagonal), rk(G) its rank over ℝ, α(G) the independence number, ω(G) the clique number, χ(G) the chromatic number. For S ⊆ V(G), G[S] is the induced subgraph. Disjoint nonempty A, B ⊆ V(G) form a **pure pair** if A × B consists only of edges (complete) or only of non-edges (anticomplete).

For an integer x ≥ 0 put ℓ(x) = ⌈log₂(x + 1)⌉, so ℓ(0) = 0, ℓ(1) = 1, ℓ(2) = ℓ(3) = 2.

**Hypothesis PP(r, δ)** (0 < δ ≤ 1/2): every graph H with rk(H) ≤ r and |V(H)| ≥ 2 has a pure pair (A, B) with |A|, |B| ≥ δ |V(H)|.

**Hypothesis COL(r, X)**: every graph G with rk(G) ≤ r has χ(G) ≤ X.

The graph form of the log-rank conjecture (Lovász–Saks 1988; van Nuffelen, Fajtlowicz) asks for COL(r, 2^{polylog r}); Lovász and Saks showed it is equivalent to the log-rank conjecture for Boolean matrices.

## 1. Five elementary facts

**F1 (heredity).** rk(G[S]) ≤ rk(G), since A_{G[S]} is a principal submatrix.

**F2 (additivity over anticomplete pairs).** If A, B are disjoint and anticomplete then A_{G[A ∪ B]} = diag(A_{G[A]}, A_{G[B]}), so rk(G[A ∪ B]) = rk(G[A]) + rk(G[B]) ≤ rk(G).

**F3 (cliques are bounded by rank).** For m ≥ 2, A_{K_m} = J − I has eigenvalues m − 1 and −1 (multiplicity m − 1), so rank m. By F1, ω(G) ≤ max(1, rk(G)).

**F4 (additivity over complete pairs).** If A, B are disjoint and complete then the union of a clique of G[A] and a clique of G[B] is a clique, so ω(G[A]) + ω(G[B]) ≤ ω(G).

**F5 (twin reduction).** Call u, v twins if their rows of A_G coincide.
(a) Twins are non-adjacent: if rows u and v coincide and u ~ v, then A_{uu} = A_{vu} = 1, contradicting the zero diagonal.
(b) A 0/1 matrix of rank r has at most 2^r distinct rows. Proof: choose a set C of r columns with rk(M_C) = r. Then the column space of M_C equals that of M, so M = M_C X for some matrix X, and every row m_i = (M_C)_i X is determined by its restriction (M_C)_i ∈ {0,1}^r.
(c) Let T be the induced subgraph on one representative of each twin class. Then |V(T)| ≤ 2^{rk(G)}, every induced subgraph of T has rank ≤ rk(G), and χ(G) = χ(T): colour each twin class by the colour of its representative; classes are independent by (a), and two vertices in different classes are adjacent iff their representatives are.

## 2. The splitting lemma (the law)

**Theorem 1.** Assume PP(r, δ). Then every graph H with rk(H) ≤ r satisfies

  α(H) ≥ δ^{ℓ(rk H) + ℓ(ω H)} · |V(H)| ≥ δ^{2ℓ(r)} · |V(H)|.

*Proof.* Put L(H) = ℓ(rk H) + ℓ(ω H). The second inequality follows from ℓ(rk H) ≤ ℓ(r) and, by F3, ℓ(ω H) ≤ ℓ(max(1, r)) ≤ ℓ(r) when r ≥ 1 (for r = 0, H is edgeless).

Halving step: if x ≥ 1 and 0 ≤ x' ≤ x/2 are integers then ℓ(x') ≤ ℓ(x) − 1. Indeed write 2^{m−1} < x + 1 ≤ 2^m with m = ℓ(x). Then x ≤ 2^m − 1, so x' ≤ (2^m − 1)/2, hence x' ≤ 2^{m−1} − 1 and x' + 1 ≤ 2^{m−1}, i.e. ℓ(x') ≤ m − 1.

Induction on n = |V(H)|. If H has no edge then α(H) = n and we are done (δ ≤ 1). Otherwise n ≥ 2, rk(H) ≥ 2 and ω(H) ≥ 2. By PP(r, δ) there is a pure pair (A, B) with |A|, |B| ≥ δn.

- If (A, B) is anticomplete, by F2 rk(H[A]) + rk(H[B]) ≤ rk(H), so one side S ∈ {A, B} has rk(H[S]) ≤ rk(H)/2, hence ℓ(rk H[S]) ≤ ℓ(rk H) − 1; and ω(H[S]) ≤ ω(H).
- If (A, B) is complete, by F4 one side S has ω(H[S]) ≤ ω(H)/2, hence ℓ(ω H[S]) ≤ ℓ(ω H) − 1; and rk(H[S]) ≤ rk(H) by F1.

In both cases L(H[S]) ≤ L(H) − 1, rk(H[S]) ≤ r and |S| < n. By induction and δ ≤ 1,

  α(H) ≥ α(H[S]) ≥ δ^{L(H[S])} |S| ≥ δ^{L(H) − 1} · δ n = δ^{L(H)} n. ∎

**Abstract form.** The proof uses only the following. f and g are nonnegative-integer parameters on a hereditary class, monotone under induced subgraphs. f(H[A]) + f(H[B]) ≤ f(H) for anticomplete pairs. g(H[A]) + g(H[B]) ≤ g(H) for complete pairs. f(H) = 0 or g(H) ≤ 1 implies H is edgeless. Under these conditions the same induction gives α ≥ δ^{ℓ(f)+ℓ(g)} n.

The two potentials do the work: rank is additive over anticomplete pairs, clique number over complete pairs, and each step of the recursion halves one of them. Without a potential of this kind, the general implication from pure pairs only gives homogeneous sets of polynomial size n^{c(δ)} (Alon–Pach–Pinchasi–Radoičić–Sharir; Fox–Pach). Here it gives a linear-size independent set with loss δ^{O(log r)}.

## 3. From linear independent sets to colourings

**Theorem 2** (greedy; Lovász 1975, in the rank form of Beniamini–Linial–Shraibman). Let 0 < β ≤ 1 and suppose every graph H with rk(H) ≤ r has α(H) ≥ β |V(H)|. Then every graph G with rk(G) ≤ r has

  χ(G) ≤ ⌊r ln 2 / β⌋ + 1.

*Proof.* By F5(c), χ(G) = χ(T) with τ = |V(T)| ≤ 2^r, and every induced subgraph of T has rank ≤ r. Colour T greedily: repeatedly give a new colour to a maximum independent set of the subgraph induced on the uncoloured vertices. If m_k vertices remain after k colours, then m_{k+1} ≤ (1 − β) m_k, so m_k ≤ (1 − β)^k τ ≤ e^{−βk} 2^r. For k = ⌊r ln 2/β⌋ + 1 we have βk > r ln 2, so m_k < 1, i.e. m_k = 0. ∎

## 4. The equivalence

**Theorem 3.** For every r ≥ 1 and 0 < δ ≤ 1/2:

(i) PP(r, δ) ⇒ COL(r, X) with X = ⌊r ln 2 · δ^{−2ℓ(r)}⌋ + 1.

(ii) COL(r, X) ⇒ PP(r, 1/(4X)).

*Proof.* (i) Theorems 1 and 2 with β = δ^{2ℓ(r)}.

(ii) Let H have rk(H) ≤ r and n ≥ 2 vertices. If n < 2X, any two vertices form a pure pair with sides 1 ≥ n/(2X) ≥ n/(4X). Otherwise χ(H) ≤ X gives an independent set I with |I| ≥ n/X ≥ 2. Split I into halves A, B with |A|, |B| ≥ ⌊|I|/2⌋ ≥ ⌊n/(2X)⌋ ≥ n/(4X), using n/(2X) ≥ 1. The pair (A, B) is anticomplete. ∎

**Corollary 4 (log-rank ⇔ polylog pure pairs).** The following are equivalent:

(a) the log-rank conjecture: there is c with log χ(G) ≤ O(log^c rk(G)) for all graphs, equivalently (Lovász–Saks) D(M) ≤ O(log^c rk M) for Boolean matrices;

(b) there is c' such that every graph G on n ≥ 2 vertices has a pure pair with both sides at least n · 2^{−O(log^{c'} rk(G))}.

Quantitatively, (a) with exponent c gives (b) with c' = c. Conversely, (b) with exponent c' gives (a) with c = c' + 1: if log₂(1/δ) ≤ K log^{c'} r, then

  log₂ χ ≤ 2 ℓ(r) K log^{c'} r + log₂(r ln 2 + 1) + 1 = O(log^{c'+1} r).

*Proof.* Theorem 3, with δ(r) nonincreasing in r and r := rk(G). ∎

**Corollary 5 (the same with any rate).** For every nondecreasing φ, the statements "PP(r, 2^{−φ(r)}) for all r" and "log χ ≤ ψ(r) for all r" are equivalent up to ψ ≤ 2ℓ(r)φ + log r + O(1) and φ ≤ ψ + 2. In particular, the unconditional bounds transfer in both directions:
- Sudakov–Tomon (D = O(√r)), through the pure-pair law of a8cb7ef or Theorem 3(ii), give pure pairs of size n · 2^{−O(√r)};
- the cube-root protocol claimed in Hexagon 2612.01226 gives pure pairs of size n · 2^{−O(r^{1/3} log⁷ r)}.

Neither direction loses more than a factor O(log r) in the exponent.

**Corollary 6 (linear Erdős–Hajnal form).** The log-rank conjecture is also equivalent to: (c) every graph of rank r has α(G) ≥ n · 2^{−polylog r}. Indeed (a) ⇒ (c) via α ≥ n/χ, and (c) ⇒ (a) is Theorem 2. This leg is implicit in Beniamini–Linial–Shraibman (Claim 3.2 with their footnote on rank). It is recorded here so that (b) ⇒ (c) ⇒ (a) is a closed chain. The new implication is (b) ⇒ (c), Theorem 1.

## 5. Spectral certificates are capped at the rank (the cross with Hexagon 2612.01265)

Let G have at least one edge, and let λ₁ ≥ … ≥ λ_n be the eigenvalues of A_G, with n₊, n₋ the numbers of positive and negative eigenvalues and s± the sums of their squares. Since tr A_G = 0 and A_G ≠ 0, we have n₊, n₋ ≥ 1 and n₊ + n₋ = rk(G).

**Theorem 7.** Each of the following lower bounds for χ(G) is at most 1 + n₋ ≤ rk(G):
- Hoffman: 1 + λ₁/|λ_n|;
- Ando–Lin (sum of squares): 1 + s₊/s₋;
- inertial: 1 + n₊/n₋.

*Proof.* Trace zero gives Σ_{λ>0} λ = Σ_{λ<0} |λ|.
- Hoffman: λ₁ ≤ Σ_{λ>0} λ = Σ_{λ<0} |λ| ≤ n₋ |λ_n|.
- Ando–Lin: s₊ ≤ (Σ_{λ>0} λ)² = (Σ_{λ<0} |λ|)² ≤ n₋ s₋ by Cauchy–Schwarz.
- Inertial: n₊/n₋ ≤ n₊ ≤ rk − 1 = n₊ + n₋ − 1.

Finally 1 + n₋ ≤ n₊ + n₋ = rk since n₊ ≥ 1. ∎

The same holds for the Cvetković inertia bound α ≤ n − max(n₊(W), n₋(W)) used in Hexagon 2612.01265. With W = A_G it never certifies n/α ≥ n/(n − rk/2). So in the low-rank regime every eigenvalue certificate sees at most the rank. The true χ of rank-r graphs exceeds r (Alon–Seymour 1989, a counterexample to the rank-colouring conjecture) and can be superpolynomial in r (Nisan–Wigderson 1995). By Corollary 4, the combinatorial certificate that does capture χ up to quasi-polynomial loss is the size of pure pairs.

Hexagon 2612.01265 shows that even in the full-rank regime (disjointness graphs of downsets, whose matrix D_F = Zᵀ diag((−1)^{|C|}) Z is invertible) the inertia bound and the weighted Hoffman bound / Schrijver's ϑ′ separate by a constant proportion. Theorem 7 is the complementary low-rank statement: all such spectral bounds collapse to at most the rank, while pure pairs do not.

## 6. Remarks and checks

- Theorem 1 needs both potentials. With only an anticomplete-pair hypothesis it would be vacuous, since K₂ has no anticomplete pair. With only a complete-pair hypothesis, edgeless graphs fail.
- Some dependence of the loss on r is necessary. The hereditary family of complete graphs K_m with m ≤ r has rank ≤ r, and every member on at least 2 vertices has a pure pair with sides ⌊m/2⌋ ≥ m/3. Yet α(K_r) = 1 = n/r. So no bound α ≥ f(δ) n with f independent of r follows from pure pairs alone. Theorem 1 pays δ^{2ℓ(r)}, which is r^{−O(log(1/δ))}.
- Bipartite form. For bipartite graphs with a fixed bipartition, pure pairs with one side in each part are monochromatic rectangles of the biadjacency matrix. The corresponding equivalence is Nisan–Wigderson's rectangle theorem. Corollary 4 is the non-bipartite, symmetric analogue, where the adversary may place both sides inside one part. That is exactly why a direct reduction to Nisan–Wigderson fails: low-rank graphs always contain trivial pure pairs inside twin classes. The potential argument of Theorem 1 replaces that reduction.
