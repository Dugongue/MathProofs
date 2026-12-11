# Pure pairs track colouring for field ranks, not sign-rank or minrank: definitions and proofs

Status: written proof, not independently audited.

## 0. Conventions

Graphs are finite, simple and loopless. A_G is the 0/1 adjacency matrix with zero diagonal. For a field F, rk_F(G) is the rank of A_G over F. Two disjoint nonempty sets A, B ⊆ V(G) form a **pure pair** if A × B consists only of edges (a **complete** pair) or only of non-edges (an **anticomplete** pair). Vertices u, v are **twins** if their rows of A_G coincide.

Fix a graph parameter μ that is monotone under induced subgraphs. Then:
- PP_μ(s, δ) means: every graph H with μ(H) ≤ s and |V(H)| ≥ 2 has a pure pair with both sides ≥ δ|V(H)|.
- COL_μ(s, X) means: every graph H with μ(H) ≤ s has χ(H) ≤ X.

A rate is a nonincreasing function δ(s) ∈ (0, 1/2], and we write φ(s) = log₂(1/δ(s)).

## 1. Basic facts, over an arbitrary field F

**F1 (heredity).** A_{G[S]} is a principal submatrix of A_G, so rk_F G[S] ≤ rk_F G.

**F2 (anticomplete pairs).** If (A, B) is anticomplete, then A_{G[A∪B]} = diag(A_{G[A]}, A_{G[B]}), so rk_F G[A] + rk_F G[B] ≤ rk_F G.

**Lemma 1 (complete pairs).** If (A, B) is complete, then rk_F G[A] + rk_F G[B] ≤ rk_F G + 2.

*Proof.* Write A_{G[A∪B]} = [[X, J], [Jᵀ, Y]], where J is the all-ones A × B block. The matrix N = [[0, J], [Jᵀ, 0]] has rank 2 over F. So rk X + rk Y = rk(A_{G[A∪B]} − N) ≤ rk A_{G[A∪B]} + 2 ≤ rk_F G + 2. ∎

**F3 (twins).**
- (a) Twins are non-adjacent. If rows u and v coincide, then A_{uv} = A_{vv} = 0. Hence every twin class is an independent set.
- (b) A graph with rk_F G = r has at most 2^r twin classes. Choose a set C of r columns that spans the column space over F. Then A_G = A_C · Y for some matrix Y over F. So each row is determined by its restriction to C, which lies in {0,1}^r.
- (c) Hence α(G) ≥ |V(G)|/2^{rk_F G}.

**F4 (twin reduction and greedy colouring).** Let T be the induced subgraph on one representative of each twin class.
- Then χ(G) = χ(T): each twin class takes the colour of its representative, the classes are independent by F3(a), and vertices in different classes are adjacent iff their representatives are.
- Suppose |V(T)| ≤ 2^{Kr} and every induced subgraph H of T satisfies α(H) ≥ β|V(H)|. Colour T by repeatedly removing a maximum independent set. The number of vertices left after k colours is at most (1 − β)^k 2^{Kr} < e^{−βk} 2^{Kr}. So χ(G) ≤ ⌊Kr ln 2/β⌋ + 1.

## 2. The splitting–twin law

**Theorem L.** Let μ be monotone under induced subgraphs with integer values ≥ 0. Assume:
- (S) μ(G[A]) + μ(G[B]) ≤ μ(G) + c for every pure pair (A, B) of G, with c ≥ 0 an integer;
- (T) every G with μ(G) ≤ s has at most 2^{Ks} twin classes.

Let δ be a rate such that PP_μ(s, δ(s)) holds for all s ≤ r. Define r_0 = r and r_{i+1} = ⌊(r_i + c)/2⌋, and let k be the least i with r_i ≤ c. Then:

(i) every H with μ(H) ≤ r has α(H) ≥ 2^{−Kc} · Π_{i<k} δ(r_i) · |V(H)|;

(ii) COL_μ(r, X) holds with X = ⌊Kr ln 2 · 2^{Kc} Π_{i<k} δ(r_i)^{−1}⌋ + 1;

(iii) conversely, for every hereditary class, COL_μ(r, X) ⇒ PP_μ(r, 1/(4X)).

*Proof.*

(i) Let β(s) = inf{α(H)/|V(H)| : μ(H) ≤ s}. This is nonincreasing in s.
- Base. For s ≤ c, (T) and F3(a) give β(s) ≥ 2^{−Ks} ≥ 2^{−Kc}.
- Step. Let s > c and μ(H) ≤ s. If H has no edge, α(H) = |V(H)|. Otherwise PP_μ(s, δ(s)) gives a pure pair (A, B) with sides ≥ δ(s)|V(H)|. By (S) one side S satisfies μ(H[S]) ≤ ⌊(μ(H) + c)/2⌋ ≤ ⌊(s + c)/2⌋. Hence α(H) ≥ α(H[S]) ≥ β(⌊(s+c)/2⌋) · δ(s) |V(H)|.
- So β(s) ≥ δ(s) β(⌊(s + c)/2⌋) for s > c. Since s > c implies ⌊(s+c)/2⌋ < s, the recursion terminates, and iterating it from r gives (i).

(ii) The class {μ ≤ r} is hereditary and its twin-reduced graphs have at most 2^{Kr} vertices by (T). Apply F4 with β from (i).

(iii) Let μ(H) ≤ r and n = |V(H)| ≥ 2.
- If n < 2X, any two vertices form a pure pair with sides 1 ≥ n/(4X).
- Otherwise H has an independent set I with |I| ≥ n/X ≥ 2. Split I into two halves, each of size ≥ ⌊|I|/2⌋ ≥ n/(4X). These halves form an anticomplete pair. ∎

## 3. Rank over a field: the sum form

By F2 and Lemma 1, μ = rk_F satisfies (S) with c = 2. By F3(b) it satisfies (T) with K = 1. We use the base s ≤ 3 instead of s ≤ 2, which only weakens the constant.

**Theorem A.** Let F be any field, and suppose every graph of F-rank ≤ s has a pure pair with sides ≥ 2^{−φ(s)} n, for all s ≤ r, with φ nondecreasing. Put r_0 = r and r_{i+1} = ⌊(r_i + 2)/2⌋, and let k be least with r_k ≤ 3. Then:
- every graph of F-rank ≤ r has α ≥ (1/8) 2^{−Σ_{i<k} φ(r_i)} n;
- every such graph has log₂ χ ≤ Σ_{i<k} φ(r_i) + log₂(r ln 2 · 8 + 1) + 1 ≤ Σ_{i<k} φ(r/2^i + 2) + log₂ r + 4.

Here k ≤ log₂ r, and r_i ≤ r/2^i + 2.

*Proof.* This is Theorem L with c = 2 and K = 1, using base rank ≤ 3 (F3(c) gives α ≥ n/8).
- Induction gives r_i ≤ r/2^i + 2: r_{i+1} ≤ (r_i + 2)/2 ≤ (r/2^i + 4)/2 = r/2^{i+1} + 2.
- If r/2^i < 2 then r_i < 4, so k ≤ ⌊log₂ r⌋ for r ≥ 4.
- The final estimate uses log₂(8r ln 2 + 1) + 1 ≤ log₂ r + 4. ∎

**Corollary B (no log loss at polynomial rates).** Suppose that for some a > 0 the function φ(x)/x^a is nondecreasing for x ≥ 1. Then every graph of F-rank r satisfies

  log₂ χ ≤ (1 + 1/(1 − 2^{−a})) φ(r) + log₂ r + 4.

*Proof.*
- For 1 ≤ i < k we have r_i ≥ 4, so r/2^i + 2 ≥ 4 and hence r/2^i ≥ 2. This gives r_i ≤ r/2^i + 2 ≤ r/2^{i−1}.
- By monotonicity of φ(x)/x^a, φ(r_i) ≤ φ(r/2^{i−1}) ≤ 2^{−a(i−1)} φ(r).
- Summing the geometric series and adding the i = 0 term φ(r) proves the claim. ∎

So at every polynomial rate the exponents of the pure-pair rate and of the colouring rate agree up to a constant factor and an additive log r. The other direction is Theorem L(iii). This removes the extra log r factor of PurePairsAreEquivalentToLogRank (6d018c1) in that regime. It also removes the clique-number potential, which is no longer needed.

At polylog rates φ = K log^c, the sum is Θ(log^{c+1} r). That is exactly the loss in the Nisan–Wigderson bound D ≤ O(log² r + Σ_i c(r/2^i)), and removing it is open in both settings.

**Named-input corollary.** Hexagon 2612.01226 (Song–Zhang) gives deterministic protocols of cost D = O(r^{1/3} log⁷(2r)) for rank-r Boolean matrices. By Lovász–Saks this gives χ ≤ 2^{O(r^{1/3} log⁷ r)}, and Theorem L(iii) then gives pure pairs with sides n · 2^{−O(r^{1/3} log⁷ r)} in every graph of real rank r. By Corollary B, a pure-pair bound 2^{−O(r^a)} with a < 1/3 would in turn give χ ≤ 2^{O(r^a)} with only a constant-factor loss.

## 4. Cleanup: almost-pure pairs are pure pairs

**Lemma C.** Let M be an m × n 0/1 matrix of rank ≤ r over a field F, with r ≥ 1. Suppose the fraction of 1-entries is at most ε ≤ 1/(4r). Then M has an all-zero submatrix R' × C with |R'| ≥ m/2 and |C| ≥ n/2.

*Proof.*
- Call a row heavy if it has more than 2εn ones. If h rows are heavy, then h · 2εn < εmn, so h < m/2. Let R' be the set of light rows; then |R'| ≥ m/2.
- The rows in R' span a space of dimension k ≤ r over F. Choose rows b_1, …, b_k in R' that form a basis of it.
- Let C be the set of columns where every b_t is zero. Each b_t has at most 2εn ones, so |C| ≥ n − 2εkn ≥ n(1 − 2εr) ≥ n/2.
- Every row in R' is an F-linear combination of the b_t, so it vanishes on C. ∎

**Corollary C′ (pure-pair cleanup).** Let G have rk_F G = r, and let A, B be disjoint with sides a and b.
- If e(A, B) ≤ ab/(4(r+1)), then there are A' ⊆ A and B' ⊆ B with |A'| ≥ a/2 and |B'| ≥ b/2 that form an anticomplete pair.
- If e(A, B) ≥ ab(1 − 1/(4(r+1))), then the same holds with a complete pair.

*Proof.* For the first case, apply Lemma C to the submatrix A_G[A, B], whose rank is ≤ r. For the second, apply Lemma C to J − A_G[A, B], whose rank is ≤ r + 1. ∎

Consequently, in Theorem A and Corollary B the hypothesis "pure pair with sides ≥ δn" may be replaced by "a pair with sides ≥ δn and edge density ≤ 1/(4(r+1)) or ≥ 1 − 1/(4(r+1))", at the cost of replacing δ by δ/2. This is the pure-pair analogue of the Gavinsky–Lovett cleanup lemma.

## 5. Over F₂: the law holds, and the conjecture fails

**Proposition D.** Let δ*_F(r) be the best constant in PP_{rk_F}(r, ·), and let X*_F(r) be the best constant in COL_{rk_F}(r, ·).
- (a) For every field F: Theorem A holds, δ*_F(r) ≥ 2^{−r−2} and X*_F(r) ≤ 2^r.
- (b) For F = F₂ and even r ≥ 2: δ*(r) ≤ 2^{1 − r/2} and X*(r) ≥ 2^{r/2 − 1}.

*Proof.*

(a) X* ≤ 2^r: colour each twin class with its own colour, using F3(a) and F3(b).

For the bound on δ*, let H have rank ≤ r over F and n ≥ 2 vertices.
- If n < 2^{r+1}, any two vertices give a pure pair with sides 1 > n/2^{r+2}.
- Otherwise the largest twin class has ≥ n/2^r ≥ 2 vertices and is independent. Its halves have size ≥ n/2^{r+2} and form an anticomplete pair.

(b) Let V be the set of even-weight vectors of F₂^r, so n = 2^{r−1}. Join x ≠ y iff ⟨x, y⟩ = 1.
- **Rank.** A_G is the Gram matrix of V over F₂, because ⟨x, x⟩ = 0 for even weight. So rk_{F₂} ≤ r.
- **Independent sets.** An independent set I spans a totally isotropic subspace of the nondegenerate form ⟨·,·⟩ on F₂^r. So dim span I ≤ r/2 and |I| ≤ 2^{r/2}. Hence χ ≥ 2^{r−1}/2^{r/2}.
- **Anticomplete pairs.** If (A, B) is anticomplete then span B ⊆ (span A)^⊥. So dim span A + dim span B ≤ r and |A||B| ≤ 2^r.
- **Complete pairs.** If (A, B) is complete, fix a_0 ∈ A and let U = span(A − a_0). For a ∈ A and b ∈ B, ⟨a − a_0, b⟩ = 1 − 1 = 0, so B ⊆ U^⊥. Then |A| ≤ 2^{dim U} and |B| ≤ 2^{r − dim U}, so again |A||B| ≤ 2^r.
- **Conclusion.** Every pure pair has min side ≤ 2^{r/2} = 2^{1−r/2} n. ∎

So over F₂ the law holds but is uninformative in the sense that both rates are 2^{Θ(r)}. The log-rank conjecture is a statement about characteristic 0, and possibly about large characteristic. The law itself is field-free.

## 6. Sign-rank: the equivalence fails

The **sign-rank** of a graph G is the least d for which there are vectors u_x, v_x ∈ ℝ^d with ⟨u_x, v_y⟩ > 0 if x ~ y and < 0 if x ≁ y, for x ≠ y. Our constructions also control the diagonal.

The **shift graph** S_n has vertex set {(i, j) : 1 ≤ i < j ≤ n}, with (i, j) ~ (k, l) iff j = k or l = i. It is triangle-free and χ(S_n) = ⌈log₂ n⌉ (Erdős–Hajnal 1968; Harner–Entringer).

**Theorem E.**
- (a) S_n has sign-rank ≤ 10.
- (b) Every induced subgraph H of every S_n, with N ≥ 2 vertices, has an anticomplete pair with both sides ≥ N/24.

Consequently the class of graphs of sign-rank ≤ 10 satisfies PP(10, 1/24) and has ω ≤ 2 on this subclass, but χ is unbounded on it. No function X(d) gives COL for sign-rank d, so Theorem L(ii) has no sign-rank analogue.

*Proof.*

(a) For x = (i, j) and y = (k, l), put P_{xy} = 1/2 − (j − k)²(l − i)².
- If x ~ y, the product vanishes and P_{xy} = 1/2 > 0.
- Otherwise, including x = y, we have j ≠ k and l ≠ i. Both are integers, so the product is ≥ 1 and P_{xy} ≤ −1/2 < 0.
- Expand (j − k)² = j²·1 + j·(−2k) + 1·k² and (l − i)² = 1·l² + (−2i)·l + i²·1. Each is a sum of 3 terms of the form f(x)g(y). Their product is a sum of 9 such terms, and the constant 1/2 adds one more. So rk P ≤ 10, and P realizes the sign pattern.

(b) If N < 24, two vertices give sides 1 ≥ N/24. Assume N ≥ 24. For 1 ≤ t ≤ n + 1 define the partition

  L_t = {(i,j) ∈ H : j < t},  M_t = {(i,j) ∈ H : i < t ≤ j},  R_t = {(i,j) ∈ H : i ≥ t},

and C_t = {(i, j) ∈ H : j = t}.

- L_t and R_t are anticomplete. For (i,j) ∈ L_t and (k,l) ∈ R_t we have j < t ≤ k, so j ≠ k; and l > k ≥ t > j > i, so l ≠ i.
- M_t is independent. For two of its members, j = k would need j ≥ t > k, which is impossible; l = i fails in the same way.
- C_t is independent. For (i,t) and (i',t), an edge would need t = i' or t = i, but i, i' < t.
- Halving an independent set of size m ≥ 8 gives an anticomplete pair with sides ⌊m/2⌋ ≥ m/2 − 1/2.

Case 1: some |M_t| ≥ N/3. Halving M_t gives sides ≥ N/6 − 1/2 ≥ N/8.

Case 2: all |M_t| < N/3.
- Since R_1 = H and R_{n+1} = ∅, the value t* = max{t : |R_t| ≥ N/3} exists and t* ≤ n.
- If |L_{t*}| ≥ N/12, then (L_{t*}, R_{t*}) is the required pair.
- Otherwise |R_{t*+1}| < N/3 and |M_{t*+1}| < N/3, so |L_{t*+1}| > N/3. Since L_{t*+1} = L_{t*} ⊔ C_{t*}, we get |C_{t*}| > N/4 ≥ 6. Halving C_{t*} gives sides > N/8 − 1/2 ≥ N/12.

In all cases the sides are ≥ N/24. ∎

**Which axiom fails.** For sign-rank, (T) fails: K_m has m twin classes, and its sign-rank is at most 3 (the sign pattern of the complement of equality). In the shift-graph class, ω is bounded and pure pairs are linear, but the number of twin classes grows with n. The greedy colouring therefore costs log n, and χ(S_n) = ⌈log₂ n⌉ shows this cost is attained. For any hereditary class in which every induced subgraph H has α(H) ≥ β|V(H)|, greedy colouring gives χ ≤ 1 + ln n/β. So log n is the most that a failure of (T) alone can cost.

## 7. Minrank: the equivalence fails

The **minrank** minrk_F(G) is the least rank of a matrix M over F with M_xx ≠ 0 for all x and M_xy = 0 whenever x ≠ y and x ≁ y (Haemers). We have α(G) ≤ minrk(G) ≤ χ(Ḡ), where χ(Ḡ) is the clique cover number. So χ(G) ≥ n/minrk(G) is never bounded, and the natural colouring target for minrank is the clique cover number.

**Theorem F.** Let G_n be the complement of S_n.
- (a) minrk_ℝ(G_n) ≤ 4.
- (b) Every induced subgraph of G_n with N ≥ 2 vertices has a complete pair with sides ≥ N/24.
- (c) The clique cover number of G_n is χ(S_n) = ⌈log₂ n⌉, and χ(G_n) ≥ |V(G_n)|/2.

Hence the class of graphs of real minrank ≤ 4 satisfies PP(4, 1/24), yet neither χ nor the clique cover number is bounded on it.

*Proof.*

(a) Put Q_{xy} = (j − k)(l − i) for x = (i, j) and y = (k, l).
- The diagonal is (j − i)² ≠ 0.
- If x ≠ y are non-adjacent in G_n, they are adjacent in S_n, so j = k or l = i, and Q_{xy} = 0.
- Q = jl − ij − kl + ik is a sum of 4 products f(x)g(y), so it has rank ≤ 4.

(b) Complementation turns Theorem E(b) into this statement, because induced subgraphs of G_n are complements of induced subgraphs of S_n.

(c) Clique covers of G_n are exactly proper colourings of S_n. Also α(G_n) = ω(S_n) = 2. ∎

**Which axiom fails.** For minrank, (T) fails: minrk(K_m) = 1 via the all-ones matrix, while K_m has m twin classes. (S) also fails across complete pairs, for the same reason.

## 8. Summary of the dichotomy

| parameter μ | (S) | (T) | PP ⇔ COL | separating example |
|---|---|---|---|---|
| rank over ℝ, or any field of characteristic 0 | c = 2 | K = 1 | yes, with sum-form loss | — (log-rank open) |
| rank over F₂ | c = 2 | K = 1 | yes; both rates 2^{Θ(r)} | inner-product graph (Prop. D) |
| sign-rank | fails | fails | no | shift graph, d ≤ 10 |
| minrank over ℝ (target: clique cover) | fails | fails | no | complement of shift graph, minrk ≤ 4 |

The not-a-renaming test:
- Lovász–Saks covers only F = ℝ and says nothing about pure pairs.
- Nisan–Wigderson concerns bipartite rectangles, and a direct reduction fails (6d018c1, §6).
- Gavinsky–Lovett gives no balanced sides.
- 6d018c1 had the extra log r and needed ω.

None of these instances alone gives the polynomial-rate exactness, the field-free form, or the sign-rank and minrank separations.

## 9. Crossings examined and killed

- **Fuglede in F₁₇³ (2612.01266).** A spectrum is a clique in the Cayley graph on the Fourier zero set of 1_S, and a tiling complement is an independent set in the Cayley graph of (S − S)∖{0}. Restating Fuglede in that language does not use rank, and no rank bound on these Cayley graphs was found. Renaming, killed.
- **Pure O-sequences for rank-five matroids (2612.01255) and Reed's conjecture counterexamples (2612.01193).** No low-rank structure links them to pure pairs. Not pursued.
