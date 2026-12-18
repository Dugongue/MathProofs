# Log-rank holds for Boolean matrices without large signed identity submatrices

**Status of the ProofAtlas problem (rank 108, Log-Rank Conjecture):** open. We prove the conjecture, with exponent 2 and a linear factor in k, for every Boolean matrix that has no k × k signed identity submatrix of one of the two signs. As a consequence, any counterexample family must contain signed identity submatrices of both signs whose size is superpolylogarithmic in the rank.

## Results

| # | Statement | Status | Inputs |
|---|---|---|---|
| 1 | Cleanup lemma: a 0/1 matrix of rank ≤ r with at most a 1/(4r) fraction of 0-entries (or of 1-entries) contains a monochromatic rectangle on half the rows and half the columns | PROVED | linear algebra only |
| 2 | Cross-removal lemma: a 0/1 matrix of rank ≤ r with no induced k-matching among its 1-entries has a monochromatic rectangle A'×B' with \|A'\| ≥ δ\|A\| and \|B'\| ≥ δ\|B\|, where δ = (4r)^{−(k−1)} | PROVED | Item 1 |
| 3 | Rectangle-to-protocol lemma (Nisan–Wigderson recursion, hereditary form, with explicit constants) | PROVED (method KNOWN: Nisan–Wigderson 1995) | rank of block matrices, protocol balancing |
| 4 | **Main theorem.** If f : X×Y → {−1,1} and M_f has rank r ≥ 2 and contains no k×k submatrix equal (after permuting rows and columns) to J − 2I, or contains none equal to 2I − J, then D(f) ≤ 30·k·(log₂ r + 3)² | PROVED | Items 2, 3 |
| 5 | Structure of counterexamples: D(f) ≤ C·min{μ(f)·log² r, √r}, where μ(f) is the smaller of the two signed induced-matching numbers. A counterexample to log-rank must have μ(f) ≥ (log r)^{C'} for every C' along the family | PROVED from Item 4, plus Sudakov–Tomon (KNOWN) for the √r term | Item 4 |
| 6 | Graph corollary: a graph of adjacency rank r whose adjacency matrix has no induced bipartite k-matching has a pure pair with both sides ≥ ⌊n(4r)^{−(k−1)}/2⌋ | PROVED | Item 2 |

## 0. Definitions

**Matrices and rank.** A Boolean matrix is M : A × B → {0,1} on finite sets A and B. rk denotes rank over ℝ, although every argument below works over any field. A *rectangle* is A'×B' with A'⊆A and B'⊆B. It is *monochromatic* if M is constant on it. For a sign matrix M_f(x,y) = f(x,y) ∈ {−1,1}, set P_f = (J − M_f)/2, where J is the all-ones matrix. P_f is a 0/1 matrix, and rk P_f ≤ rk M_f + 1.

**Protocols.** A deterministic protocol is a binary tree. Each internal node is owned by Alice or by Bob. An Alice node v carries a function a_v : A → {0,1}, and a Bob node carries b_v : B → {0,1}. Each input (x,y) follows one root-to-leaf path. The set of inputs reaching a node is a rectangle R_v. A protocol *computes* M if every leaf rectangle is monochromatic. D(M) is the least depth of such a tree. This is exactly the price V of an optimal observation tree in the decision model of the UniversalEngineDiscovery package (repository Dugongue/MathProofs, folder UniversalEngineDiscovery, §1). There a world is a pair (x,y), the affordable questions are "is x in S?" and "is y in T?" at price 1, and an answer is valid when it equals M(x,y). L(M) denotes the least number of leaves of a protocol computing M. Clearly D(P_f) = D(f).

**Signed identities and induced matchings.** An *induced k-matching among the 1-entries* of M consists of distinct rows a_1,…,a_k and distinct columns b_1,…,b_k with M(a_i,b_j) = 1 if i = j and 0 if i ≠ j. Equivalently, M has the k×k identity I_k as a submatrix after permuting rows and columns. Let μ_1(M) be the largest such k, and let μ_0(M) = μ_1(J − M) be the largest k for which J_k − I_k occurs. For a sign matrix, define μ_±(f) as the largest k for which ±(2I_k − J_k) occurs in M_f, and set μ(f) = min{μ_+(f), μ_−(f)}. Every one of these parameters is at most the rank plus 1, since I_k has rank k. All of them are monotone under taking submatrices.

**Twin reduction.** Deleting a repeated row or column does not change rk, μ_0 or μ_1. A protocol for the reduced matrix computes the original matrix with the same tree, because each player replaces their input by its representative. A 0/1 matrix of rank r has at most 2^r distinct rows. To see this, choose r columns on which the projection of the row space is injective. Distinct 0/1 rows then differ on those r coordinates. The same bound holds for columns.

## 1. Cleanup lemma (PROVED)

**Lemma 1.** Let M : A×B → {0,1} have rank ≤ r, with r ≥ 1, and let ε ≤ 1/(4r). If at most ε|A||B| entries of M equal 0, then there are A₁ ⊆ A and B₁ ⊆ B with |A₁| ≥ |A|/2 and |B₁| ≥ |B|/2 such that M ≡ 1 on A₁×B₁. The same holds with 0 and 1 exchanged.

*Proof.* Let A₁ be the set of rows with at most 2ε|B| zeros. By Markov's inequality, |A₁| ≥ |A|/2. The rows of M[A₁,B] span a space of dimension s ≤ r, so we can choose a basis of s rows u_1,…,u_s from A₁. Let B₁ be the set of columns on which every u_i equals 1. Each u_i has at most 2ε|B| zeros, so |B \ B₁| ≤ 2rε|B| ≤ |B|/2. Now take any x ∈ A₁ and write row x = Σ c_i u_i. On B₁ every u_i is identically 1, so row x is constant on B₁ with value Σ c_i. That value is an entry of M, so it lies in {0,1}. If it were 0, row x would have at least |B₁| ≥ |B|/2 > 2ε|B| zeros, which contradicts x ∈ A₁, because 2ε ≤ 1/(2r) ≤ 1/2 and |B| > 0. Hence A₁×B₁ is all-ones.

For the exchanged statement, let A₁ be the set of rows with at most 2ε|B| ones, and let B₁ be the set of columns on which every u_i is 0. Then row x vanishes on B₁, which has at least |B|/2 columns. ∎

The column version (rows and columns exchanged) follows by transposition.

## 2. Cross-removal lemma (PROVED)

For a 1-entry (a,b), write N(a) = {y : M(a,y)=1} and N(b) = {x : M(x,b)=1}. The *cross complement* of (a,b) is the submatrix on (A \ N(b)) × (B \ N(a)).

**Observation.** If μ_1(M) < k, the cross complement of any 1-entry (a,b) has μ_1 < k − 1. Suppose instead that (a_i,b_i), i < k, were an induced (k−1)-matching inside it. Then a_i ∉ N(b), so M(a_i,b) = 0, and b_i ∉ N(a), so M(a,b_i) = 0. Also a ∈ N(b), so a ≠ a_i, and b ≠ b_i likewise. Adding (a,b) therefore gives an induced k-matching in M, a contradiction.

**Lemma 2.** Let M : A×B → {0,1} with A and B nonempty, rk M ≤ r, r ≥ 1, and μ_1(M) < k, k ≥ 1. Put ε = 1/(4r). Then M has a monochromatic rectangle A'×B' with |A'| ≥ ε^{k−1}|A| and |B'| ≥ ε^{k−1}|B|.

*Proof.* We induct on k with δ_k := ε^{k−1}. If k = 1, M has no 1-entry and A×B is monochromatic. Let k ≥ 2.

*Case 1.* Some 1-entry (a,b) has |A \ N(b)| ≥ ε|A| and |B \ N(a)| ≥ ε|B|. Both sets are then nonempty. By the Observation, the cross complement has μ_1 < k − 1, and its rank is at most r. Induction gives a monochromatic rectangle in it with sides ≥ δ_{k−1}ε|A| = δ_k|A| and δ_k|B|.

*Case 2.* Every 1-entry (a,b) has |N(a)| > (1−ε)|B| or |N(b)| > (1−ε)|A|. Let A_h = {a : |N(a)| > (1−ε)|B|} and B_h = {b : |N(b)| > (1−ε)|A|}. Every 1-entry then lies in A_h×B or in A×B_h, so (A\A_h)×(B\B_h) is all-zero.
- If |A\A_h| ≥ |A|/2 and |B\B_h| ≥ |B|/2, this zero rectangle has the required sides, since δ_k ≤ 1/2.
- Otherwise suppose |A_h| > |A|/2. The submatrix M[A_h,B] has rank ≤ r, and each of its rows has fewer than ε|B| zeros, so it has at most ε|A_h||B| zeros. Lemma 1 gives an all-ones rectangle with sides ≥ |A_h|/2 ≥ |A|/4 and ≥ |B|/2. Since δ_k ≤ ε ≤ 1/4, this suffices.
- If instead |B_h| > |B|/2, apply the column version of Lemma 1 to M[A,B_h]. ∎

## 3. Rectangle-to-protocol lemma (PROVED; method KNOWN)

**Lemma 3a (rank of strips).** Let M be a 0/1 matrix of rank r and let R = A'×B' be monochromatic. Then rk M[A',B] + rk M[A,B'] ≤ r + 3. Hence one of the two strips has rank ≤ ⌊(r+3)/2⌋.

*Proof.* First suppose R is all-zero. Write M = [[0,S],[Q,T]] in the row order (A', A\A') and the column order (B', B\B'). Choose a nonsingular rk S × rk S submatrix S' of S and a nonsingular rk Q × rk Q submatrix Q' of Q. The minor that uses their rows and columns is block anti-triangular with blocks S' and Q', so it is nonsingular. Hence rk M ≥ rk S + rk Q = rk M[A',B] + rk M[A,B'].

If R is all-ones, apply this to M' = J − M, which has rank ≤ r+1 and is zero on R. Each strip changes rank by at most 1 under M ↦ J − M, which gives r + 1 + 2. ∎

**Lemma 3b (balancing).** If L(M) ≤ L with L ≥ 1, then D(M) ≤ 2⌈log_{3/2} L⌉.

*Proof.* If L = 1, the single leaf answers and no bits are needed. Otherwise, walk from the root into the child with more leaves until reaching a node v whose subtree has between L/3 and 2L/3 leaves. Alice sends [x ∈ A_v] and Bob sends [y ∈ B_v], where R_v = A_v×B_v.

If both bits are 1, the players continue in the subtree of v. If not, they continue in the tree with v's subtree deleted and v's parent contracted into v's sibling. This is correct, because an input outside R_v never enters v's subtree. Both trees have ≤ 2L/3 leaves. ∎

**Lemma 3c (Nisan–Wigderson recursion, hereditary form).** Let 𝒞 be a class of 0/1 matrices closed under submatrices. Let δ : ℕ → (0,1] be nonincreasing, and suppose every nonempty M ∈ 𝒞 of rank ≤ s has a monochromatic rectangle with sides ≥ δ(s)|A| and ≥ δ(s)|B|. Define r_0 = r and r_{i+1} = ⌊(r_i+3)/2⌋, and let t be the first index with r_t ≤ 3. Then every M ∈ 𝒞 of rank ≤ r satisfies

  log₂ L(M) ≤ 6 + Σ_{i<t} log₂( 2 + 2r_i ln 4 / δ(r_i)² ).

*Proof.* Let Λ(s) be the supremum of L over matrices in 𝒞 of rank ≤ s. A rank ≤ 3 matrix has at most 8 distinct rows and 8 distinct columns, so Λ(s) ≤ 64 for s ≤ 3.

Take s ≥ 4 and M ∈ 𝒞 of rank ≤ s, twin-reduced, with size σ = |A||B| ≤ 4^s. Pick the rectangle R. If the row strip has rank ≤ ⌊(s+3)/2⌋, Alice announces [x ∈ A']. On "yes" the players continue on M[A',B]. On "no" they continue on M[A\A',B], whose size is ≤ (1−δ(s)²)σ and which is still in 𝒞 with rank ≤ s. The column strip case is symmetric, with Bob announcing. After twin-reducing the current matrix, repeat.

Along the chain of "no" answers, the size after j steps is ≤ (1−δ²)^j 4^s, which is < 1 for j ≥ s ln 4/δ². The chain therefore ends after at most ⌈s ln 4/δ(s)²⌉ steps, at an empty side or a trivial matrix. Each step spawns one "yes" subproblem of rank ≤ ⌊(s+3)/2⌋. Hence Λ(s) ≤ (2 + 2s ln 4/δ(s)²)·Λ(⌊(s+3)/2⌋), using ⌈x⌉+1 ≤ 2+2x. Iterating gives the claim. Since r_{i+1} ≤ r_i/2 + 3/2, the index t satisfies t ≤ log₂ r + 2. ∎

The recursion is that of N. Nisan and A. Wigderson, "On rank vs. communication complexity", Combinatorica 15 (1995). It is used in the same form in S. Lovett, "Communication is bounded by root of rank" (arXiv:1306.1877, J. ACM 2016). Here it is stated for an arbitrary hereditary class with explicit constants.

## 4. Main theorem (PROVED)

**Theorem 4.** Let M be a 0/1 matrix of rank r ≥ 2 with μ_1(M) < k, where k ≥ 1. Then

  D(M) ≤ 2⌈log_{3/2} L(M)⌉ ≤ 30·k·(log₂ r + 3)².

The same bound holds when μ_0(M) < k, with r replaced by r + 1. For a sign matrix M_f of rank r ≥ 2 with μ_+(f) < k or μ_−(f) < k, we have D(f) ≤ 30·k·(log₂(r+2) + 3)².

*Proof.* The class 𝒞_k = {M : μ_1(M) < k} is closed under submatrices. By Lemma 2 it satisfies Lemma 3c with δ(s) = (4s)^{−(k−1)}, which is nonincreasing in s. Each term of the sum is

  log₂(2 + 2r_i ln 4 · (4r_i)^{2(k−1)}) ≤ 2 + log₂ r_i + 2(k−1)log₂(4r_i) ≤ 2k(log₂ r + 2) + 1.

There are t ≤ log₂ r + 2 terms. So log₂ L ≤ 6 + (log₂ r + 2)(2k(log₂ r + 2) + 1) ≤ 3k(log₂ r + 3)². Lemma 3b then gives D ≤ 2(log_{3/2} 2)·log₂ L + 2 ≤ 3.42·3k(log₂ r+3)² + 2 ≤ 30k(log₂ r+3)².

For the μ_0 case, apply the result to J − M, which has rank ≤ r+1 and the same D. For sign matrices, the two 0/1 encodings P_f and J − P_f have rank ≤ r+2. μ_±(f) < k means exactly that one of them has no induced k-matching among its 1-entries: a submatrix 2I−J of M_f is an identity submatrix of (J+M_f)/2 = J − P_f. ∎

**Remark.** For fixed k this is the log-rank conjecture with exponent 2 on the class. Greater-Than on n bits lies in the class with k = 2. Its rank is 2^n and its complexity is Θ(n), so the class is not trivial. The complement of the identity lies in the class with k = 3, and it has rank n and complexity Θ(log n).

## 5. Structure of counterexamples (PROVED, with one KNOWN input)

**Corollary 5.** For every f with rank r ≥ 2,

  D(f) ≤ min{ 30(μ(f)+1)(log₂(r+2)+3)², C₀√r },

where the second term is the theorem of B. Sudakov and I. Tomon, "Matrix discrepancy and the log-rank conjecture" (arXiv:2311.18524; main theorem, D = O(√rank)), which is KNOWN. Consequently, if a family f_n has D(f_n) ≥ (log r_n)^{C'} for some C' > 2 and r_n → ∞, then M_{f_n} contains both 2I_k − J_k and J_k − 2I_k with k ≥ (log r_n)^{C'−2}/c. In words, a counterexample to the conjecture must contain large signed identity submatrices of **both** signs.

*Proof.* Apply Theorem 4 with k = μ(f) + 1. The other statement is the contrapositive. ∎

## 6. Graph corollary (PROVED)

**Corollary 6.** Let G be an n-vertex graph whose adjacency matrix A_G has rank r ≥ 1 and μ_1(A_G) < k. Then G has a pure pair (two disjoint vertex sets that are complete or anticomplete to each other) with both sides ≥ ⌊m/2⌋, where m = ⌈n(4r)^{−(k−1)}⌉.

*Proof.* Lemma 2 gives a monochromatic rectangle A'×B' of A_G with |A'|,|B'| ≥ m.

If it is all-ones, then A' ∩ B' = ∅, because the diagonal of A_G is 0. So (A',B') is a complete pair.

If it is all-zero, let X = A'\B', Y = B'\A' and C = A'∩B'. Choose C₁ ⊆ C with |C₁| = max(0, ⌊m/2⌋ − |X|), which is possible because |X|+|C| ≥ m. Put A'' = X ∪ C₁ and B'' = Y ∪ (C\C₁). These sets are disjoint and anticomplete, since A''×B'' ⊆ A'×B'. We have |A''| ≥ ⌊m/2⌋. If C₁ = ∅ then |B''| ≥ |B'| ≥ m. Otherwise |B''| = |A'∪B'| − ⌊m/2⌋ ≥ ⌈m/2⌉. ∎

This adds a hereditary subclass to the rank-to-pure-pair picture of the repository packages RankBoundsTransferToColouringAndPurePairs and PurePairsAreEquivalentToLogRank. In that subclass, pure pairs have polynomial rather than 2^{−Θ(√r)} relative size.

## How the Universal Engine enters

- **Observation trees (UniversalEngineDiscovery).** The communication protocol is the Engine's priced decision tree, with membership questions of price 1. Lemma 3b is a rebalancing of such trees, and it bounds the Engine price by the logarithm of the leaf count.
- **Lexicographic potentials (UniversalEngineExistence).** The proof of Lemma 2 is a descent on the potential μ_1. Each Case 1 step removes the cross of a 1-entry and lowers μ_1 by one at a multiplicative cost ε in both sides. Lemma 3c is a descent on the pair (rank, size). This is a lexicographic potential: rank halves on "yes" and size shrinks on "no".
- **Exact transfer (UniversalEngineTransfer / UniversalEngineReductions).** The step from rectangle size to protocol is a costed reduction with explicit loss. The output is a finite witness, a protocol tree, whose depth is bounded explicitly.

## Enumeration-only data

None. No computation was used; all statements are proved by hand above.

## Open questions

1. **Bounded VC dimension.** μ_1(M) < k implies VC-dimension < k: shattering d columns requires an induced d-matching. Does log-rank hold for 0/1 matrices of VC-dimension ≤ d with polylog bounds depending on d? The cross-removal descent does not apply directly.
2. **Is the rank hypothesis needed in Lemma 2?** Do bipartite graphs with no induced k-matching have homogeneous pairs of linear size c_k·n, with no dependence on rank? A positive answer would give D = O(log² r + log r·log(1/c_k)).
3. **Is the factor k necessary?** Is D = O(log² r + k) or O(polylog(r)·log k) possible on the class μ_1 < k? A bound polylogarithmic in k would, by Corollary 5, prove the log-rank conjecture outright, since μ ≤ r + 1.
4. **Equivalence form.** Corollary 5 shows that log-rank is equivalent to the statement that matrices with μ(f) ≥ (log r)^{C} satisfy log-rank. Is there a direct way to find a large monochromatic rectangle inside a large signed identity or anti-identity configuration?

## Relation to earlier work

The recursion in Lemma 3c is that of Nisan and Wigderson (1995). Lemma 1 is in the spirit of the Gavinsky–Lovett cleanup ("En route to the log-rank conjecture: new reductions and equivalent formulations", ICALP 2014), but uses its own self-contained basis-row argument. Lovett's O(√r log r) and Sudakov–Tomon's O(√r) bounds apply to all matrices. Hambardzumyan–Hatami–Hatami ("Dimension-free bounds and structural results in communication complexity", Israel J. Math. 2023) relate bounded complexity to large monochromatic rectangles. Known special cases of log-rank include XOR functions of low degree or small Fourier sparsity (Tsang–Wong–Xie–Zhang; Shpilka–Tal–Volk), AND-functions up to polylog n factors (Knop–Lovett–McGuire–Yuan), and symmetric functions. A brief literature search found no treatment of the class of matrices without large signed identity submatrices. The repository packages PurePairsAreEquivalentToLogRank, PurePairsTrackColouringForFieldRanksNotSignRankOrMinrank and RankBoundsTransferToColouringAndPurePairs concern the equivalence of log-rank with pure pairs and colourings in general. They do not contain this class, the cross-removal lemma, or the two-sided structure statement for counterexamples (Corollary 5).
