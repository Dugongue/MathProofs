# Monotone and negation-limited lower bounds beyond graph CLIQUE

Sources borrowed from (both written by GPT-6 under the direction of Max Kanat-Alexander, 16 December 2026, https://mkanat.github.io/axioms/complexity/):

- [SS] "A Two-Thirds Exponent for Monotone CLIQUE" (split symbols).
- [NC] "Near-Optimal Negation Bounds for CLIQUE".

All logarithms are to base 2. N always denotes the number of input bits.

## 0. Tools used

**T1 (Markov's theorem; Markov 1958, see Jukna, *Boolean Function Complexity*, §10.1).** For f : {0,1}^N → {0,1} let the *decrease* d(f) be the maximum, over chains x¹ < x² < … < x^k in the Boolean lattice, of the number of indices i with f(xⁱ) = 1, f(x^{i+1}) = 0. The least number of NOT gates in a circuit (AND, OR, NOT, any size) computing f is ⌈log(d(f)+1)⌉. Refining a chain never lowers the count (if f(x)=1, f(y)=0 and x<z<y then one of x→z, z→y is a drop), so d(f) may be computed over covering chains from 0 to 1^N.

**T2 (Fischer 1975).** A function with circuits of size s has circuits of size poly(s, N) using ⌈log(N+1)⌉ NOT gates.

**T3 (Cruz's disjunction lemma, ECCC TR26-361, Lemma 1; short proof in [NC] §2.1).** If F(0) = 0 and the OR of m ≥ 2^b copies of F on disjoint variable blocks has a circuit of size s with b NOT gates, then F has a monotone circuit of size ≤ s. (I re-derived this proof; it is correct.)

**T4 (Harnik–Raz function with the parameters of [SS] §2 / [NC] §2.2).** For ℓ ≥ 10, h = 14 + ⌊log ℓ⌋, v = 3 + ⌈log(24ℓ(h + ⌊log h⌋))⌉, Q = 2^v, D = 2ℓ, M = Dv, F = F_Q, distinct α_0,…,α_{M−1} ∈ F, the function H_ℓ on the M·Q bits x_{i,a} accepts iff some P ∈ F[X], deg P < D, has x_{i,P(α_i)} = 1 for all i < M. Every monotone real circuit with final threshold computing H_ℓ has size ≥ (1 − 2^{−20})4^ℓ, and there are distributions μ (accepted) and ν (rejected) with Pr_μ[g=1] − Pr_ν[g=1] ≤ (s+1)4^{−ℓ} for every such g of size s (Harnik–Raz; Cavalar–Kumar–Rossman; formalised by S. Schlesinger, as cited in [SS] Lemma 2). Q, M = Θ(ℓ log ℓ) and D ≤ M < Q.

**T5 (the additive-FFT verifier, [SS] Lemma 3).** For every d ≥ 0 there is a family of J = Q(1 + v² + v³) auxiliary "roles", each with 4 labelled choices, and pairwise tests (between two roles, or between one role and one bit of an external word y : F → F) such that all tests are simultaneously satisfiable iff y is the evaluation table of a polynomial of degree < d.

## 1. Audit of [SS] and [NC]

I checked every step of [SS] §§2–6 and [NC] §§2–8 that the results below rely on. **No error was found.** Details worth recording:

1. [SS] Lemma 3: the recursion through g(X) = X(X − a) is correct (g is F_2-linear on S with kernel {0,a}; the basis g^i, Xg^i of degree < d gives decomposition (2); X² = g(X) + aX gives the coefficient update). The count is exact: each level costs Qv + Qv² roles, there are v levels and Q one-point leaves, so J = Q(1+v²+v³). At every level the degree bound ⌈D/2^j⌉ is ≤ |S| = Q/2^j because D < Q, so the decomposition (U,V) is unique.
2. [SS] Lemma 4: the vertex count B = 2AQR + 4J with R = 2^{⌈v/2⌉} ≤ √(2Q) is exact; each table bit sits on exactly one edge (left string × right string at one active α). Hence B = O(Q^{3/2}) for A = 1, and with ℓ = ⌊c n^{2/3}/log n⌋ one gets Q = O(c n^{2/3}), B ≤ ⌊n/2⌋, K = O(n^{2/3} log³ n). The 2/3 exponent is correct.
3. [SS] constants in §5.2: 1+v²+v³ ≤ 2048R, Q ≤ 8192ℓL(ℓ), L(5t) ≤ 4L(t), B² ≤ 2·8194²A²Q³, and 36·8194²·163840³ < 2^{84} (log of the left side ≈ 83.15) all check.
4. [SS] Theorem 7 (limit of the method): the identity R(U) = Γ(P), the per-vertex-set count ≤ Q^ℓ (both cases r ≤ 2ℓ and r > 2ℓ, using r ≤ M < Q), Vandermonde, and the deduction MQℓ ≤ 8n² are correct.
5. [NC] Lemma 5 (opposite corners): uniqueness, inducedness (a differing basis coefficient c_j ≠ c'_j makes x_p(s)_j = y_p(s')_j) and the count ∏(1 − 2^{−i}) ≥ 1/4 are correct. Lemma 6 (≤ 4Q roles, ≤ 4Q^{2B+1} vertices), Lemma 7, Lemma 8 (P_0 = 2^{4v²}, the three bounds against 2^E, A = ⌊U/(4P_0)⌋, U² ≤ 256Q²m) and Theorem 11 (the hybrid with h monotone, telescoping to 2^b − 1) are correct.
6. [NC] §8.3 cites Błasiok–Meierhöfer for r ≤ a^{1/4}; their range is r ≤ a^{1/2−δ}/log² a, which contains a^{1/4} for large a when δ < 1/4, as the paper says.

One clarification (not an error): the projection of [SS] Lemma 4 is not parsimonious. Each "bit" role uses only the first label bit and each one-point role ignores its label, so every polynomial witness corresponds to exactly 2^{Qv²}·4^{Q + J_0} cliques (J_0 = padding roles). The multiplicity is independent of the witness, which is what Remark 6.4 below uses.

## 2. Theorem 1 (split symbols in r parts: uniform hypergraph CLIQUE)

Fix r ≥ 2. The r-uniform hypergraph clique function CLIQUE^{(r)}_{n,k} has one bit for every r-subset of [n] and accepts iff some k vertices have all their r-subsets present. Here N = C(n,r).

**Statement.**

(a) There are c_r, C_r > 0 such that for all large n and C_r n^{r/(r+1)} log³ n ≤ k ≤ ⌈n/2⌉, every monotone real circuit (fan-in 2, nondecreasing gates, final threshold) computing CLIQUE^{(r)}_{n,k} has size ≥ 2^{c_r n^{r/(r+1)}/log n}. The same holds for distributions over such circuits with two-sided error 1/3. In input bits the exponent is Ω_r(N^{1/(r+1)}/log N).

(b) For fixed r and d, every circuit of size ≤ n^d computing CLIQUE^{(r)}_{n,⌈n/2⌉} with b NOT gates satisfies
  b ≥ r log n − (r+1) log log n − (r+1) log log log n − O_{r,d}(1) = log N − (r+1) log log N − (r+1) log log log N − O_{r,d}(1).
By T2 this is within O_r(log log N) of the optimum at polynomial size.

(c) (The exponent r/(r+1) is the limit of the method.) Suppose a hypergraph on n vertices has every r-subset labelled by a constant or a conjunction of table bits of H_ℓ, and has a k-clique exactly when H_ℓ(x) = 1. Then C(M,ℓ)·Q^ℓ ≤ Σ_{j ≤ rℓ} C(n,j), hence n ≥ (r/e)·ℓ^{1−1/r}(MQ)^{1/r}, i.e. n = Ω_r(Q^{1+1/r}/(log Q)^{1−1/r}). Consequently no such encoding yields more than 2^{O(n^{r/(r+1)}/(log n)^{2/(r+1)})} from the 4^ℓ bound.

For r = 2, (a) and (c) are [SS] Theorems 1 and 7. The construction in (a) needs O(Q^{1+1/r}) vertices and (c) shows that this is optimal up to a factor (log Q)^{1−1/r}.

**Construction.** Let A ≥ 1 and let tables x^u, u ∈ [A]^r, be independent copies of the input of H_ℓ. Write v = v_1 + … + v_r with v_j ∈ {⌊v/r⌋, ⌈v/r⌉} and fix a linear isomorphism F ≅ F_2^v, cut into r consecutive blocks of v_1, …, v_r bits. Vertex classes ("roles"):

- side roles (α, j) for α ∈ F and j ∈ [r]; a vertex of (α,j) is a pair (u_j, σ) with u_j ∈ [A] and σ ∈ {0,1}^{v_j}, meaning "block j of y(α) is σ, and side j uses chunk u_j";
- the J auxiliary roles of T5 for d = D, four vertices each.

Define a symmetric compatibility relation on vertices by their names:
1. two distinct vertices of the same role are incompatible;
2. vertices of (α,j) and (α',j) with α ≠ α' are compatible iff their chunks agree;
3. side vertices with different j are compatible;
4. auxiliary–auxiliary and auxiliary–side pairs are compatible iff they pass the pairwise tests of T5 (a test against bit t of y(α) is read from the vertex of the side role containing bit t).

The value of an r-set S is 0 if S contains an incompatible pair. Otherwise, if S consists of exactly one vertex (u_j, σ_j) from each of the roles (α_i, 1), …, (α_i, r) for an active row i < M, its value is the table bit x^{(u_1,…,u_r)}_{i,z}, where z ∈ F has blocks σ_1,…,σ_r. Every other S gets value 1. Let K = rQ + J be the number of roles. Add k − K *universal* vertices, compatible with everything, and fill up to n with *isolated* vertices, incompatible with everything; r-sets containing them follow the same rule. The base part has
  B_r = rQ·A·2^{⌈v/r⌉} + 4J ≤ 2rA·Q^{1+1/r} + 4J
vertices. Every table bit x^u_{i,z} labels exactly one r-set, and all other labels are constants, so this is a positive projection.

**Lemma 1.1.** If k ≥ K and n − k ≥ B_r, the hypergraph has a k-clique iff H_ℓ(x^u) = 1 for some u ∈ [A]^r.

*Proof.* Let W be a k-clique. Since k ≥ K ≥ r, any two vertices of W lie in a common r-subset of W, which must have nonzero value, so all pairs in W are compatible. Hence W has no isolated vertex and at most one vertex per role, so |W| = k forces W to contain all k − K universal vertices and exactly one vertex in each of the K roles. By rule 2 all vertices of side j carry one chunk u_j; put u = (u_1,…,u_r). Their strings define y : F → F. By rule 4 and T5, y is the evaluation of some P with deg P < D. For each active row i, the r-set formed by the chosen vertices of (α_i,1),…,(α_i,r) lies in W, so its value x^u_{i,P(α_i)} is 1. Hence H_ℓ(x^u) = 1.

Conversely, let P witness H_ℓ(x^u) = 1. Put y = P on all of F, choose in each (α,j) the vertex (u_j, block j of y(α)), choose the auxiliary labels given by T5, and add all universal vertices. All pairs are compatible. An r-subset of this set is either one of the special r-sets for an active row i, whose value is x^u_{i,P(α_i)} = 1, or it has value 1. So the set is a k-clique. ∎

*Proof of (a).* Take A = 1 and ℓ = ⌊c·n^{r/(r+1)}/log n⌋. From the definitions, Q ≤ 384ℓ(h + log h) ≤ c' ℓ log ℓ ≤ c'c·n^{r/(r+1)}, so 2rQ^{1+1/r} ≤ 2r(c'c)^{(r+1)/r} n. Also J = O(Q log³ Q) = o(n). For c small, B_r ≤ ⌊n/2⌋ ≤ n − k, and K = rQ + J ≤ C_r n^{r/(r+1)} log³ n ≤ k. Substitute the projection into the circuit; no gate is added. T4 gives size ≥ (1 − 2^{−20})4^ℓ = 2^{Ω(n^{r/(r+1)}/log n)}. For randomized circuits, μ and ν of T4 map to distributions on yes- and no-hypergraphs, so 1/3 ≤ p − q ≤ (s+1)4^{−ℓ}. ∎

*Proof of (b).* Let ℓ = (d+1)(⌊log n⌋ + 2), so 4^ℓ > 2n^d ≥ 2s, and Q = O_d(log n · log log n). Take k = ⌈n/2⌉ and A = ⌊(⌊n/2⌋ − 4J)/(2rQ^{1+1/r})⌋. Then B_r ≤ n − k, and K ≤ k for large n. If A^r ≥ 2^b, substitute the projection. The result is a size-s circuit with b negations for the OR of A^r ≥ 2^b independent copies of H_ℓ, and H_ℓ(0) = 0. By T3, H_ℓ then has a monotone circuit of size ≤ s < 4^ℓ/2, contradicting T4. Hence 2^b > A^r ≥ (n/(5rQ^{1+1/r}))^r for large n, so b > r log n − (r+1) log Q − r log(5r). Insert log Q ≤ log log n + log log log n + O_d(1). Finally log N = r log n − log r! + o(1) and log log N = log log n + O_r(1). ∎

*Proof of (c).* Follow [SS] Theorem 7 with r endpoints per cell. For a vertex set S let R(S) be the set of cells required by the labels of all r-subsets of S. Let Γ(P) be the M cells of the graph of P, and set exactly these bits. For any accepting clique U we have R(U) ⊆ Γ(P). Setting only R(U) keeps U a clique, so R(U) contains the cell set of some accepted table, which has ≥ M cells. Hence R(U) = Γ(P).

Count pairs (P, T) with T ⊆ Γ(P) and |T| = ℓ; there are Q^D C(M,ℓ) of them. For each pair, pick an accepting clique U and, for each cell of T, the r vertices of one r-subset of U requiring it. The union S has |S| ≤ rℓ, and since S ⊆ U all r-subsets of S lie in the clique, so T ⊆ R(S) ⊆ Γ(P). For a fixed S with ρ = |R(S)|, the number of pairs (P,T) with T ⊆ R(S) ⊆ Γ(P) is ≤ Q^ℓ. Indeed, if ρ ≤ D, interpolation leaves Q^{D−ρ} polynomials and there are C(ρ,ℓ) ≤ Q^{ρ−ℓ} sets T; if ρ > D, at most one P and C(ρ,ℓ) ≤ Q^ℓ, using ρ ≤ M < Q. Hence Q^{D}C(M,ℓ) ≤ Q^{D−ℓ}·Σ_{j≤rℓ}C(n,j), which is the first claim.

If n < rℓ the right side is 2^n < 2^{rℓ} < Q^ℓ (v > r for large ℓ), which is impossible. So n ≥ rℓ, and Σ_{j≤rℓ}C(n,j) ≤ (en/(rℓ))^{rℓ}. With C(M,ℓ) ≥ (M/ℓ)^ℓ this gives (MQ/ℓ)^{1/r} ≤ en/(rℓ), which is the stated bound. With M, Q = Θ(ℓ log ℓ) it reads n = Ω(ℓ^{1+1/r}(log ℓ)^{2/r}), i.e. ℓ = O(n^{r/(r+1)}/(log n)^{2/(r+1)}). ∎

**Status.** Proved: (a), including the randomized form, (b) deterministic, and (c). The randomized form of (b) should follow from the hybrid argument of [NC] §7 run over the A^r tables, but I have not written it out.

**Credit.** [SS] (split symbols, positive projection, FFT verifier, limit count), [NC] and Cruz (disjunction lemma), Harnik–Raz / Cavalar–Kumar–Rossman (T4). New here: splitting into r strings, reading a symbol from an r-set, the A^r-table packing, and the r-endpoint limit count.

## 3. Theorem 2 (F_2-singularity: alternation and negation complexity)

Let SING_n(X) = [det X = 0 over F_2] on n×n 0/1 matrices (N = n²).

**Statement.** For n ≥ 3,
  (n² − 4n + 6)/2 ≤ d(SING_n) ≤ (n² − n + 1)/2,
and for odd n the lower bound improves to (n−1)(n−2)/2. Exact values for n = 2,3,4,5 are 1, 2, 4, 7, which fits ⌊(n² − 3n + 4)/2⌋. Consequently, with L = ⌈log(n²+1)⌉ (Fischer's count), for every n ≥ 2:
  L − 2 ≤ inv(SING_n) ≤ L − 1,
where inv counts the NOT gates of circuits of unbounded size. Polynomial-size circuits exist with L NOT gates. So the negation complexity of F_2-singularity is pinned to within two in every size regime, with no size hypothesis. For half-CLIQUE, in contrast, unbounded size needs no negations at all, and [NC] gets 2 log n − O(log log n) only for polynomial size.

**Lemma 2.1.** Let E ⊂ F_2^n be the even-weight hyperplane. If the rows of X other than row i form a basis of E, then det X = |row_i| mod 2.

*Proof.* det is linear in row i and vanishes when row i ∈ E. It is not identically zero, because completing the basis of E by any odd vector gives det ≠ 0. A nonzero linear functional on F_2^n with kernel E is the parity functional. ∎

**Lemma 2.2.** Let u_j = e_j + e_{j+1} (1 ≤ j ≤ n−1), a basis of E. For vectors Y_1,…,Y_{i−1} ∈ E, the set {Y_1,…,Y_{i−1}, u_i,…,u_{n−1}} is a basis of E iff the (i−1)×(i−1) matrix (Y_{jk})_{j,k<i} is nonsingular.

*Proof.* W = span(u_i,…,u_{n−1}) is the set of even vectors supported on {i,…,n}. The map E → F_2^{i−1}, v ↦ (v_1,…,v_{i−1}), is onto and its kernel is W. So Y_1,…,Y_{i−1} extend the basis of W to a basis of E iff their images are independent. ∎

*Proof of the lower bound.* Let X⁰ have row 1 = 0 and row j = u_{j−1} for 2 ≤ j ≤ n. Define Y:
- row i, 1 ≤ i ≤ n−2: ones in columns [n−1] ∖ {i+1}, plus column n iff n is odd;
- row n−1: ones in [n−1], plus column n iff n is even;
- row n: all ones if n is even, all ones except column 1 if n is odd.

Every row of X⁰ and of Y has even weight, and X⁰ ≤ Y entrywise. For k ≤ n−1, the leading k×k block of Y is J_k + S_k, where S_k has ones at (i,i+1). Its rows ρ_i = 1 + e_{i+1} (i < k) and ρ_k = 1 satisfy ρ_i + ρ_{i+1} = e_{i+1} + e_{i+2} (i ≤ k−2) and ρ_{k−1} + ρ_k = e_k. So the span contains e_k, e_{k−1}, …, e_2 and then e_1; the block is nonsingular.

The chain: first add the cells of X⁰ in any order (row 1 stays zero, so det = 0). Then for i = 1,…,n add the cells of Y_i ∖ X⁰_i one at a time. During phase i, rows j < i equal Y_j and rows j > i equal u_{j−1}. By Lemma 2.2 and the leading blocks, these rows are a basis of E, so by Lemma 2.1 det toggles at every step of the phase. The phase starts and ends at even weight, so it contains (|Y_i| − |X⁰_i|)/2 transitions det 0 → 1, each a drop of SING_n. In total there are (|Y| − |X⁰|)/2 drops. Here |X⁰| = 2(n−1), and |Y| = n² − 2n + 4 for n even and n(n−1) for n odd. ∎

*Proof of the upper bound.* Take a maximal chain 0 = X_0 < … < X_{n²} = J. SING_n(0) = SING_n(J) = 1 for n ≥ 2, so drops and rises alternate and are equal in number d. The first drop needs a nonsingular matrix, hence at least n ones, so it occurs at step ≥ n. Thus 2d ≤ n² − n + 1. ∎

*Proof of the corollary.* inv = ⌈log(d+1)⌉ by T1. The upper bound gives d + 1 ≤ (n² + 1)/2, so inv ≤ L − 1. For the lower bound, 2^{L−3} ≤ n²/4 < (n² − 4n + 8)/2 ≤ d + 1 whenever n ≠ 4, which gives inv ≥ L − 2; n = 2, 3, 4 are checked from the exact values. SING_n has polynomial-size circuits (Gaussian elimination), so T2 applies. ∎

**More general thresholds (lower bound).** For f_r = [rank_{F_2} X ≤ r] on m×n matrices with r + 1 ≤ min(m,n), placing a chain for SING_{r+1} in the top-left block (all other cells 0) gives d(f_r) ≥ d(SING_{r+1}).

**Exact values** (exhaustive dynamic programming over all 2^{mn} matrices, mn ≤ 25):

| m×n | r=0 | r=1 | r=2 | r=3 | r=4 |
|---|---|---|---|---|---|
| 3×3 | 1 | 3 | 2 | | |
| 3×4 | 1 | 4 | 3 | | |
| 3×5 | 1 | 5 | 5 | | |
| 3×6 | 1 | 6 | 6 | | |
| 3×7 | 1 | 7 | 8 | | |
| 3×8 | 1 | 8 | 9 | | |
| 4×4 | 1 | 5 | 5 | 4 | |
| 4×5 | 1 | 6 | 7 | 6 | |
| 4×6 | 1 | 7 | 9 | 8 | |
| 5×5 | 1 | 7 | 9 | 8 | 7 |

In every computed case d(f_{m−1}) = ⌊(mn − 3m + 4)/2⌋ for m ≤ n (conjecture), and the maximum number of rank-decreasing steps along any chain is ⌊mn/2⌋ − 1.

**Status.** Proved: both bounds on d(SING_n), the window inv ∈ {L−2, L−1}, and the block-embedding lower bound. The exact formula is a conjecture, verified for n ≤ 5. The explicit chain was checked by program for 3 ≤ n ≤ 20: every phase step toggles det, and the drop count equals the formula.

**Credit.** [NC] (the question of exact negation counts near Fischer's bound, and Kardeş's remark that fixed savings below log N are possible in P/poly); our exact F_2 rank results (the rank threshold functions and their row and column structure); Markov, Fischer.

## 4. Theorem 3 (a graph property in P with negation complexity pinned at every size)

Let V be even and let EVENPM_V(G) = [G has an even number of perfect matchings], on N = C(V,2) edge bits.

**Statement.** d(EVENPM_V) ≥ V²/8 − V + 3 for V ≥ 6. Hence every circuit of any size for EVENPM_V uses at least ⌈log(V²/8 − V + 4)⌉ = 2 log V − 3 − o(1) = log N − 2 − o(1) NOT gates. Polynomial-size circuits exist with ⌈log(N+1)⌉ NOT gates. Exact values: d = 2, 5, 11 for V = 4, 6, 8 (and d = 1, 4, 10 for the complement ODDPM).

*Proof.* For an alternating matrix over a commutative ring, det = Pf², and over F_2 the Pfaffian of the adjacency matrix A_G (zero diagonal, symmetric, hence alternating) counts perfect matchings mod 2. So #PM(G) ≡ Pf(A_G) = Pf(A_G)² = det(A_G) mod 2, and EVENPM_V(G) = [det_{F_2} A_G = 0] is in P.

For the lower bound, let n = V/2 and map an n×n matrix X to the bipartite graph with sides {r_1..r_n}, {c_1..c_n} and edges r_i c_j for X_{ij} = 1, all other edge bits 0. This map is injective and order-preserving. #PM of that graph is perm X ≡ det X mod 2, so EVENPM_V composed with the map is SING_n. A chain of matrices maps to a chain of graphs with the same drops, so d(EVENPM_V) ≥ d(SING_n) ≥ (n² − 4n + 6)/2 = V²/8 − V + 3. Apply T1 and T2. ∎

**Status.** Proved. The exact values for V ≤ 8 (d = 11 at V = 8, against N = 28) suggest d(EVENPM_V) = N/2 − O(V); the bipartite embedding loses a factor of about 2, one unit of log.

**Credit.** [NC] (the target: a negation count within O(1) of log N for a natural graph property, which for CLIQUE holds only at polynomial size and only to O(log log N)). Our F_2 determinant work, Theorem 2, Markov, Fischer.

## 5. Theorem 4 (rank at most one: exact alternation)

**Statement.** For m, n ≥ 2 and RANK1(X) = [rank_{F_2} X ≤ 1] on m×n 0/1 matrices, d(RANK1) = m + n − 3, so inv(RANK1) = ⌈log(m+n−2)⌉. For square matrices this is about ½ log N, half of Fischer's count and of the singularity count of Theorem 2. (Also d([rank ≤ 0]) = 1.)

*Proof.* Over F_2 a 1-dimensional row space has a single nonzero vector, so RANK1(X) = 1 iff X = 1_R 1_C^T is a combinatorial rectangle R×C (possibly empty). Write s(R×C) = |R| + |C|.

*Upper bound.* Take a maximal chain from 0 to J. Let R_1 ⊊ R_2 ⊊ … ⊊ R_d be the rectangles from which the drops occur; they are distinct states of an increasing chain, so they are strictly increasing, and nonempty because 0 → single cell is not a drop. Let R'_a be the first rectangle reached after drop a; it exists since J is a rectangle. The drop adds a cell (i,j) ∉ R_a = A×B, and R'_a ⊇ A×B ∪ {(i,j)}. Hence s(R'_a) ≥ s(R_a) + 1. If R_a is 1×1, then i ∉ A and j ∉ B (otherwise the result is still a rectangle), so s(R'_a) ≥ s(R_a) + 2 = 4. Either way s(R'_1) ≥ 4, because if R_1 is not 1×1 then s(R_1) ≥ 3. For a ≥ 2, R_a ⊇ R'_{a−1} gives s(R'_a) ≥ s(R'_{a−1}) + 1. So m + n ≥ s(R'_d) ≥ d + 3.

*Lower bound.* Add (1,1) [rank 1], then (2,2) [rank 2: drop], then (1,2), (2,1) [J_{2×2}, rank 1]. For each column j = 3..n add (1,j) [rows 1 and 2 differ: drop] and then (2,j) [rank 1]. For each row i = 3..m add (i,1) [row i = e_1 differs from the full rows: drop] and then (i,2),…,(i,n) [rank 1 at the end]. In total 1 + (n−2) + (m−2) drops. ∎

**Status.** Proved, and confirmed by exhaustive computation for all mn ≤ 25 (table above, column r = 1).

**Credit.** Our F_2 rank-property results (the same rank-threshold family whose decision-tree, sensitivity and F_2-degree we determined exactly); [NC] (motivation); Markov.

## 6. Theorem 5 (every linear-code membership function is evasive; in particular Harnik–Raz)

**Statement.** Let F = F_q, q = p^e, and let C ⊆ F^M be an additive subgroup (e.g. an F-linear code) such that every coordinate projection π_i(C) is all of F. Let H_C on the M·q bits x_{i,a} accept iff some c ∈ C has x_{i,c_i} = 1 for all i. Then H_C is evasive: its deterministic decision-tree complexity is Mq. The OR of any number m of independent copies of H_C is evasive too. In particular the Harnik–Raz function H_ℓ of [SS]/[NC] (C = Reed–Solomon, constants in C) is evasive. So is the restriction of CLIQUE_{n,k} to the subcube of [NC] Lemma 8, on its m·MQ free edges.

*Proof.* (Rivest–Vuillemin.) If a decision tree of depth < Mq computes f, each accepting leaf is a subcube of dimension ≥ 1, whose signed weight sum is zero, so χ(f) := Σ_x (−1)^{|x|} f(x) = 0.

The group C, an elementary abelian p-group, acts on cells by (i,a) ↦ (i, a + c_i) and hence on inputs. It preserves H_C, since a witness c' moves to c' + c ∈ C, and it preserves weight. Each orbit of inputs has p-power size, and inputs in one orbit contribute equal terms, so χ(H_C) ≡ Σ_{x fixed} (−1)^{|x|}H_C(x) (mod p). The orbit of the cell (i,a) is {i}×(a + π_i(C)) = row i, so the fixed inputs are exactly the unions of rows. Such a union is accepted iff it contains every row. Hence χ ≡ ±1 (mod p), χ ≠ 0, and H_C is evasive.

For an OR of m copies use the product group. The fixed inputs are tuples (R_1,…,R_m) of row sets, accepted iff some R_t is all rows. The weight of a fixed input is q·Σ|R_t|. If p = 2 the fixed accepted count is 2^{Mm} − (2^M − 1)^m, which is odd. If p is odd, Σ (−1)^{Σ|R_t|} over accepted tuples is 0 − (0 − (−1)^M)^m = ±1. Either way χ ≢ 0 (mod p). The CLIQUE statement follows because, on that subcube, [NC] Lemma 8 makes CLIQUE equal to such an OR, with each variable on its own edge. ∎

**Status.** Proved, and checked by exhaustive minimax for Reed–Solomon codes over F_4 with M = 3, D = 1, 2 (depth 12 = Mq in both cases; a non-evasive control function gives the expected depth).

**Credit.** [SS]/[NC] (the function H_ℓ and the subcube embedding); our evasiveness results (the same prime-power fixed-point method we used for 2×2×n tensor properties and k-way arrays); Rivest–Vuillemin.

## 7. Theorem 6 (monotone arithmetic and tropical complexity of the Harnik–Raz polynomial; brute-force decoding is optimal)

Let C = {(P(α_i))_{i<M} : deg P < D} ⊆ F_Q^M be Reed–Solomon with ⌈M/3⌉ ≥ D (true for the parameters of T4, where M = Dv ≥ 16D). Let
  f_C = Σ_{c ∈ C} ∏_{i<M} x_{i,c_i}   (variables x_{i,a}),
  Dec_C(w) = min_{c∈C} Σ_i w_{i,c_i}   (w ∈ ℝ_{≥0}^{M×Q}; soft-decision maximum-likelihood decoding with costs −log Pr).

**Statement.** (a) Every monotone arithmetic circuit (+, ×, nonnegative constants) computing f_C has ≥ Q^D = |C| gates. (b) Every (min,+) circuit with nonnegative constants computing Dec_C on ℝ_{≥0}^{M×Q} has ≥ Q^D gates. Both are tight up to a factor M (brute force). With the parameters of T4, Q^D = (4^ℓ)^v: the monotone arithmetic and tropical bounds are the v-th power, with v = Θ(log ℓ), of the monotone Boolean bound for the same table.

**Lemma 6.1 (product decomposition; Hyafil, Valiant–Skyum–Berkowitz–Rackoff).** If a homogeneous monotone circuit of size s computes a homogeneous f of degree d ≥ 2, then f = Σ_{t≤s} g_t h_t with g_t, h_t homogeneous with nonnegative coefficients and d/3 ≤ deg g_t < 2d/3.

*Proof.* Expand f as the sum of values of parse trees. In a parse tree, walk from the root: at a + gate follow the chosen child, at a × gate the child of larger degree. Let u be the first node of degree < 2d/3. Its parent is a × gate of degree ≥ 2d/3, so d/3 ≤ deg u < 2d/3. The node u exists because inputs have degree ≤ 1 < 2d/3. The stopping rule depends only on gate degrees and on the choices above u. So the parse trees stopping at gate u are exactly the products of an arbitrary parse tree of u with a "holed" tree from a set depending only on u. Hence f = Σ_u f_u·h_u with h_u ≥ 0. ∎

**Lemma 6.2 (lowest-degree part).** If a monotone circuit of size s computes P ≠ 0, then the lowest-degree homogeneous component low(P) is computed by a homogeneous monotone circuit of size ≤ s.

*Proof.* Replace each gate by the lowest component of its polynomial. Nonnegativity rules out cancellation, so low(pq) = low(p)low(q), and low(p+q) is low(p), low(q) or their sum according to degrees (a wire in the first two cases). ∎

*Proof of (a).* Any monotone circuit for the homogeneous f_C can be made homogeneous by Lemma 6.2 (f_C = low(f_C)). Apply Lemma 6.1 with d = M. Nonnegativity gives Mon(g_t)·Mon(h_t) ⊆ Mon(f_C). A monomial α of g_t times one of h_t is x^{1_c}, so α picks one cell in each of deg g_t ≥ ⌈M/3⌉ ≥ D rows, consistently with c. Likewise every β ∈ Mon(h_t) covers > M/3, hence ≥ D, rows and so determines c by interpolation. If α, α' ∈ Mon(g_t) and β ∈ Mon(h_t), both αβ and α'β equal x^{1_c} for the codeword c determined by β, so α = α'. Thus each nonzero term contributes one monomial, and s ≥ |Mon(f_C)| = Q^D. ∎

*Proof of (b).* By induction a (min,+) circuit Φ computes Φ(w) = min_{(μ,a)∈Σ} (⟨μ,w⟩ + a) for a finite "spectrum" Σ ⊂ ℕ^{cells} × ℝ_{≥0}, with union at min gates and Minkowski sum at + gates. The arithmetic circuit Φ* (min → +, + → ×, constants → 1) has the same size and computes P with Mon(P) = {μ : (μ,a) ∈ Σ}.

(i) Every (μ,a) ∈ Σ has supp μ ⊇ cells(c) for some c. Otherwise put weight t on cells outside supp μ and 0 inside: Dec_C ≥ t but Φ ≤ a, a contradiction for t > a. Hence deg μ ≥ M, with equality only if μ = 1_c.

(ii) Each 1_c ∈ Mon(P). Take w = t on cells outside c and ε on the cells of c, with t > εM. Then Dec_C(w) = εM, since every other codeword has a cell outside c. A minimising (μ,a) must have supp μ ⊆ cells(c), so by (i) μ ≥ 1_c. Then εM = ε deg μ + a ≥ εM forces deg μ = M and μ = 1_c.

So low(P) = Σ_c λ_c x^{1_c} with all λ_c ≥ 1. By Lemma 6.2 it has a homogeneous monotone circuit of size ≤ |Φ|, and the argument of (a) uses only Mon(low P) = Mon(f_C). ∎

**Remark 6.3.** The condition used is only that any ⌈M/3⌉ coordinates determine the codeword, i.e. minimum distance > M − ⌈M/3⌉. Any such additive code C gets the bound |C|.

**Remark 6.4.** By the multiplicity count in §1, substituting the [SS] projection into the K-clique polynomial of the projected graph gives 2^{Qv²}4^{Q+J_0}·f_C, and the min-weight K-clique with the table costs on the variable edges and 0 elsewhere equals Dec_C. These transfers give only 2^{Θ(n^{2/3})} for clique polynomials, which Schnorr's C(n,k)-type bound already beats. So the content of Theorem 6 is on the code side.

**Status.** Proved.

**Credit.** [SS]/[NC] (the table and its role as a hard monotone object); our monotone and algebraic complexity work (VP vs VNP programme, permanent/determinant structure); Hyafil, Valiant–Skyum–Berkowitz–Rackoff, Jerrum–Snir (the tropical-to-arithmetic transfer idea), Schnorr.

## 8. Ranking

1. **Theorem 1** (r-uniform split symbols): monotone 2^{Ω(n^{r/(r+1)}/log n)} for hypergraph half-clique; polynomial-size negation bound log N − O_r(log log N); the exponent r/(r+1) is optimal for the method up to a (log)^{2/(r+1)} factor.
2. **Theorem 2** (F_2-singularity): d(SING_n) = n²/2 − Θ(n); negation complexity within {L−2, L−1} of Fischer's L at every size, unconditionally.
3. **Theorem 3** (EVENPM): a natural graph property in P needing log N − 2 − o(1) negations at every size; the unconditional analogue of the [NC] CLIQUE bound.
4. **Theorem 6** (Reed–Solomon / Harnik–Raz polynomial): monotone arithmetic and (min,+) complexity exactly |C| up to a factor M; brute-force soft decoding is optimal for tropical circuits.
5. **Theorem 4** (rank ≤ 1): exact d = m+n−3 and inv = ⌈log(m+n−2)⌉.
6. **Theorem 5** (linear-code membership is evasive, including H_ℓ and ORs of copies).
7. **Audit** of [SS] and [NC]: no errors; parsimony multiplicity recorded.

## 9. Open questions

1. Polynomial-size negation complexity of RANK1. It lies between ⌈log(m+n−2)⌉ (Theorem 4, any size) and ⌈log(mn+1)⌉ (Fischer). The identity RANK1 = [|X| ≥ a(X)·b(X)], with a, b the numbers of nonzero rows and columns, gives ⌈log(m+1)⌉ + ⌈log(n+1)⌉ via sorted-bit inversion, which is no better. Can O(log(m+n)) NOT gates suffice at polynomial size? A gap here would separate Markov's measure from the polynomial-size measure for a natural function in P.
2. Is d(SING_n) = ⌊(n² − 3n + 4)/2⌋ for all n, and d(f_{m−1}) = ⌊(mn − 3m + 4)/2⌋ for m ≤ n? Is the maximal number of rank drops along a chain ⌊mn/2⌋ − 1?
3. Is d(EVENPM_V) = N/2 − O(V)? That would move Theorem 3 to {L−2, L−1}, like Theorem 2.
4. Hypergraph analogue of the opposite-corners packing of [NC]: dense families of induced r-partite r-uniform matchings with consistent row labels would improve Theorem 1(b) to log N − 2 log log N − O(log log log N). The naive r-sided corners construction (letters a_j + (k + c_j)d_j over F_r, d_j line representatives) is induced but has only about P_0² matchings, too sparse for r ≥ 3.
5. Theorem 6 for codes with no ⌈M/3⌉-determination (e.g. dual-BCH tables): is the tropical complexity still |C|^{Ω(1)}?

