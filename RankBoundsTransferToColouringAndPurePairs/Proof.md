# Rank bounds transfer to colouring, pure pairs and Fourier sparsity: proofs

Status: written proof, not independently audited.

## 0. Conventions

A *Boolean matrix* is a map M : X × Y → {0,1} on finite sets. rank M is its rank over ℝ (equal to its rank over ℂ, since rank does not change under field extension). A *rectangle* is R × C with R ⊆ X, C ⊆ Y; it is *b-monochromatic* if M ≡ b on it. D(M) is the deterministic two-party communication complexity of M (Alice holds x, Bob holds y, both learn M(x,y)).

**Fact P (protocol partition; Yao 1979).** A deterministic protocol of cost c partitions X × Y into at most 2^c monochromatic rectangles (the leaves of the protocol tree).

**Fact T (trivial bound).** D(M) ≤ ⌈log₂(number of distinct rows)⌉ + 1 ≤ rank M + 1, because a 0/1 vector in an r-dimensional row space is determined by its entries on r columns indexing a basis of the column space, so there are at most 2^r distinct rows.

**Rank-to-protocol hypothesis H(φ).** φ : ℕ → ℝ_{≥0} is nondecreasing and D(M) ≤ φ(rank M) for every Boolean matrix M.

Known and claimed instances of H(φ):

| φ(r) | source | status |
|---|---|---|
| r + 1 | Fact T | classical |
| O(√r · log r) | S. Lovett, J. ACM 63 (2016), "Communication is bounded by root of rank" | proved |
| O(√r) | B. Sudakov, I. Tomon, "Matrix discrepancy and the log-rank conjecture" (2023) | proved |
| C · r^{1/3} · log⁷(2r) | Hexagon 2612.01226 (Z. Song, X. Zhang), main theorem | named input, as claimed there |

Lower limit: Göös, Pitassi and Watson (FOCS 2015) give Boolean matrices with D(M) ≥ Ω̃(log² rank M), so no φ below (log r)^{2−o(1)} satisfies H(φ).

All results below are stated for an arbitrary φ satisfying H(φ). The new numerical cases are obtained by inserting the φ of 2612.01226; the only step of that work used is its main theorem as stated in the abstract (total Boolean functions on finite input sets, real rank r ≥ 1, deterministic protocol, O(r^{1/3} log⁷(2r)) bits).

## 1. The diagonal cover law

**Lemma 1.1.** Let J be the all-ones V × V matrix and A any real V × V matrix. Then rank A − 1 ≤ rank(J − A) ≤ rank A + 1.

*Proof.* Subadditivity of rank and rank J = 1. ∎

**Theorem 1.2 (diagonal cover law).** Let M : V × V → {0,1} satisfy M(v,v) = 1 for every v. Then V can be partitioned into at most 2^{D(M)} sets S with M ≡ 1 on S × S. Under H(φ), into at most 2^{φ(rank M)} such sets.

*Proof.* Fix an optimal protocol and the partition of Fact P into at most 2^{D(M)} monochromatic rectangles. Each diagonal cell (v,v) lies in exactly one rectangle R_v × C_v of the partition; since M(v,v) = 1 that rectangle is 1-monochromatic, and v ∈ R_v ∩ C_v. For a rectangle Q = R × C of the partition let S_Q = {v : R_v × C_v = Q}. The sets S_Q partition V, there are at most 2^{D(M)} of them, and S_Q ⊆ R ∩ C, so S_Q × S_Q ⊆ R × C, on which M ≡ 1. ∎

Note that M need not be symmetric. The law is the forward direction of the Lovász–Saks equivalence (L. Lovász, M. Saks, FOCS 1988), stated for an arbitrary rank-to-protocol function φ.

**Corollary 1.3 (colouring).** Let G be a graph with adjacency matrix A (zero diagonal) of real rank r. Then χ(G) ≤ 2^{φ(r+1)}. With the φ of 2612.01226:

  log₂ χ(G) ≤ C (r+1)^{1/3} log⁷(2r+2).

*Proof.* Put M = J − A. Then M(v,v) = 1, and for u ≠ v, M(u,v) = 1 iff u and v are non-adjacent. A set S with M ≡ 1 on S × S is independent in G. Theorem 1.2 partitions V(G) into at most 2^{D(M)} independent sets, and rank M ≤ r + 1 by Lemma 1.1; φ is nondecreasing. ∎

**Corollary 1.4 (clique partition).** With the same G, the vertex set of G is partitioned into at most 2^{φ(rank(A+I))} cliques. (Apply Theorem 1.2 to M = A + I.)

## 2. The pure-pair law

A *pure pair* in G is a pair of disjoint vertex sets X, Y such that every vertex of X is adjacent to every vertex of Y (complete pair) or to none (anticomplete pair).

**Theorem 2.1 (pure-pair law).** Let G have n vertices and adjacency matrix A, and let c = D(A). Then G has a pure pair (X, Y) with |X|, |Y| ≥ ⌊n / 2^{c+2}⌋. Under H(φ), c may be replaced by φ(rank A).

*Proof.* Fact P partitions V × V (n² cells) into at most 2^c monochromatic rectangles, so one of them, R × C, has |R||C| ≥ n²/2^c. Since |R|, |C| ≤ n, both |R| ≥ n/2^c and |C| ≥ n/2^c.

*Case 1: R × C is 1-monochromatic.* Since A(v,v) = 0, R ∩ C = ∅. Take X = R, Y = C: a complete pair with both sides ≥ n/2^c.

*Case 2: R × C is 0-monochromatic.* Let Z = R ∩ C.
 (a) If |R ∖ Z| ≥ |R|/2, put X = R ∖ Z, Y = C. They are disjoint because X ∩ C = (R ∖ C) ∩ C = ∅. X × Y ⊆ R × C, so the pair is anticomplete, with |X| ≥ n/2^{c+1}, |Y| ≥ n/2^c.
 (b) If |C ∖ Z| ≥ |C|/2, symmetric.
 (c) Otherwise |Z| > |R|/2 ≥ n/2^{c+1}. Split Z into X and Y of sizes ⌊|Z|/2⌋ and ⌈|Z|/2⌉. Then X × Y ⊆ R × C is all zero, so (X,Y) is anticomplete, and |X| ≥ ⌊|Z|/2⌋ ≥ ⌊n/2^{c+2}⌋.

In every case both sides have size at least ⌊n/2^{c+2}⌋. ∎

**Corollary 2.2.** Every n-vertex graph whose adjacency matrix has real rank r contains a pure pair with both sides of size at least ⌊n · 2^{−φ(r)−2}⌋; with the φ of 2612.01226, at least ⌊n · 2^{−C r^{1/3} log⁷(2r) − 2}⌋.

Comparison: Fact T alone gives the bound n · 2^{−r−O(1)}; Lovett and Sudakov–Tomon give n · 2^{−O(√r)}.

## 3. The Fourier-sparsity law

Let Γ be a finite abelian group, Γ̂ its dual, and f : Γ → {0,1}. Write f̂(χ) = |Γ|^{−1} Σ_x f(x) χ̄(x) and spec f = {χ : f̂(χ) ≠ 0}, s(f) = |spec f|.

**Lemma 3.1.** The Boolean matrix F(x,y) = f(x − y) on Γ × Γ has rank exactly s(f).

*Proof.* By Fourier inversion F(x,y) = Σ_χ f̂(χ) χ(x) χ̄(y), i.e. F = U Λ U* with U the character table (columns χ) and Λ = diag(f̂(χ)). By orthogonality of characters U*U = |Γ| I, so U is invertible and rank F = rank Λ = s(f) over ℂ, hence over ℝ. ∎

**Theorem 3.2 (Fourier-sparsity law).** For every f : Γ → {0,1}, D(f(x − y)) ≤ φ(s(f)). For Γ = 𝔽₂ⁿ this is the XOR-function f(x ⊕ y).

*Proof.* Lemma 3.1 and H(φ). ∎

**Corollary 3.3 (Cayley graphs).** Let D ⊆ Γ ∖ {0} with D = −D and G = Cay(Γ, D) (x ~ y iff x − y ∈ D). Let s = s(1_D), the number of nonzero eigenvalues of G. Then

  χ(G) ≤ 2^{φ(s+1)},  and G has a pure pair with sides ≥ ⌊|Γ| · 2^{−φ(s)−2}⌋.

*Proof.* The adjacency matrix is 1_D(x − y), of rank s by Lemma 3.1; apply Corollaries 1.3 and 2.2. ∎

Comparison: annihilating the span of spec(1_D) gives a subgroup H with D ∩ H = ∅ (1_D is constant on cosets of H and vanishes at 0), so χ(G) ≤ [Γ : H] ≤ 2^{dim span spec} ≤ 2^s over 𝔽₂ⁿ; Sanyal (Theory of Computing 15 (2019)) bounds the Fourier dimension by O(√s log s), giving log χ = O(√s log s). The 2612.01226 input lowers the exponent to 1/3.

## 4. Not-a-renaming check

Each instance alone (Lovász–Saks; Lovett; Sudakov–Tomon; Kotlov–Lovász/Fact T; Sanyal) gives an exponent 1 or 1/2 in the rank or sparsity. The law turns any protocol bound into three structural bounds simultaneously, and with the new input it yields the exponent 1/3 in colouring (Cor. 1.3), pure pairs (Cor. 2.2) and Cayley graphs/XOR functions (Thm 3.2, Cor. 3.3), none of which follows from any previously known instance.

## 5. Limits

- The transfer loses nothing in the exponent, but it cannot beat the protocol bound: by the Lovász–Saks converse, a polylogarithmic colouring bound for all graphs would give the log-rank conjecture, so further progress on Cor. 1.3 is equivalent (up to polynomial loss) to progress on log-rank.
- The Göös–Pitassi–Watson separation shows that φ(r) ≥ (log r)^{2−o(1)} for any valid φ.
- Biclique partitions: if E(G) is partitioned into k complete bipartite graphs then rank A ≤ 2k (A = XYᵀ + YXᵀ with X, Y the 0/1 incidence matrices of the two sides), so Cor. 1.3 gives log χ ≤ φ(2k+1). This is weaker than the bound χ ≤ k^{O(log k)} that follows from Yannakakis' clique-versus-independent-set protocol and is recorded only as a consistency check.
