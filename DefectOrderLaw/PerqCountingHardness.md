# Counting hardness of the q-permanent jets

**Question.** Per_q(X) = Σ_σ q^{inv σ} m_σ, where m_σ = Π_i x_{iσ(i)}. Put t = q + 1 and write Per_q = Σ_j T_j t^j.
- The jets T_0, …, T_{K−1} are integers for an integer matrix.
- They are computable in n^{O(K)} ([UpperBound.md](UpperBound.md)).
- Per_q mod t^K is ⊕W[1]-hard in K ([LowerBound.md](LowerBound.md)).

Is the integer-valued problem #W[1]-hard in K?

**Answer: yes.** Bipartite #k-matching reduces to the jets with K = k² + 1. The reduction is an FPT Turing reduction, and it works even when every oracle matrix is 0/1.

**Linear parameter (§5).** Counting homomorphisms from a 4-regular graph F on k vertices reduces with **K = 2k + 1**. With F ranging over 4-regular expanders, this parameter blow-up is linear. Conditionally on #ETH it would mean the n^{O(K)} algorithm is optimal up to a log factor in the exponent; that conditional is context only, not evidence.

The proof uses no planarity, no apex vertices and no cancellation gadgets. The unbounded inversions turn out to be a one-body charge (Spearman's footrule) plus a pattern-only remainder. The charge is divided out inside the ring of jets, which is legal because 1/q is a power series at q = −1.

**Status.** Informal proofs, not refereed.
- One person found the theorem.
- An independent audit re-derived every step.
- The audit also re-ran the full weighted pipeline in C++ (12/12 instances).
- The two 0/1 gadgets were each checked in C++ separately (20/20 and 15/15 with a failing control). The full 0/1 pipeline has not been run end to end.

## Verdicts

| Claim | Verdict |
|---|---|
| Footrule lemma: inv σ − Σ\|σ(i) − i\| depends only on the pattern of σ on its support | PROVED; C++: all of S_n, n ≤ 9 |
| Integer jets at q = −1 are #W[1]-hard in K (Turing), with K = k² + 1, integer entries | PROVED (informal, audited, C++ end to end) |
| The same for 0/1 matrices | PROVED (informal; both gadgets checked in C++, no end-to-end run) |
| Lemma A: bounded inversions ⇒ FPT; the jets at q = 0 and q = ∞ are FPT | PROVED |
| The jets are FPT exactly at the two points where Per_q is a single monomial (0 and ∞), and hard at every other base point | PROVED (but only q = −1 also has a known n^{O(K)} upper bound) |
| "Any hardness proof must make high-inversion terms cancel" (an earlier version of this note) | KILLED |
| Re-weighting entries alone cannot give K = o(k²) from k-matchings (crossing-cube lemma) | PROVED |
| Block lemma: for F-structured permutations (2 moved points per block, simple 2-in/2-out block digraph F), R = const + Σ_blocks (two terms, each taking 2 adjacent values), so R has width ≤ 2k | PROVED; C++: exact width 2k on circulants k ≤ 12 and on 300 random 2-in/2-out digraphs; width c(c−1)k for c = 3 |
| K = 2k + 1 from #Hom(F → ·), F 4-regular on k vertices; #W[1]-hard with a linear parameter | PROVED (informal); blow-up identity checked in C++ |
| q-Kasteleyn: lozenge tilings of "convex" honeycomb regions all have the same inversion number | PROVED; C++ on 11 hexagons |
| Kasteleyn-signed graphs with a flippable 4-cycle (e.g. square grids) are never inversion-rigid | PROVED |
| Many-one reduction; hardness of the single jet T_{K−1} | OPEN |

## 1. The footrule lemma

Let σ ∈ S_n with support S = {i : σ(i) ≠ i}, |S| = m, and let π ∈ S_m be the pattern of σ on S. Let D(σ) = Σ_i |σ(i) − i| be Spearman's footrule.

**Lemma 1.** R(σ) := inv σ − D(σ) equals inv π − D(π). In words, it depends only on the pattern.

*Proof.* Let s_1 < … < s_m be the elements of S, and let c'_a = #{b ≤ a : σ(s_b) > s_a}, a number determined by π.
- Every unit gap between s_a and s_{a+1} is crossed by exactly 2c'_a arcs i → σ(i): c'_a going right and the same number going left, because σ is a bijection. So D(σ) = Σ_a 2c'_a·(s_{a+1} − s_a).
- A fixed point p lying between s_a and s_{a+1} forms an inversion with a moved point s exactly when p lies strictly between s and σ(s). There are 2c'_a such s. Inversions among the moved points are those of π. So inv σ = inv π + Σ_a 2c'_a·(s_{a+1} − s_a − 1).
- Subtracting, R(σ) = inv π − Σ_a 2c'_a. This is the same expression evaluated at π, where every gap has length 1. ∎

**Range.** Diaconis–Graham give I + T ≤ D ≤ 2I, where T is the Cayley distance (recall). Hence −I ≤ R ≤ −T ≤ 0. Since D(π) ≤ ⌊m²/2⌋, also R ≥ −⌊m²/4⌋. The lower bound is attained for every m ≤ 9 (C++).

Inserting a fixed point under c arcs raises both inv and D by c. The lemma is exactly this observation.

**Special case.** For an involution with arc set M, R = −|M| − 2·cr(M).

## 2. The reduction

**Source.** Counting k-matchings in a bipartite graph H with biadjacency matrix B is #W[1]-complete. This is KNOWN: Curticapean ICALP'13 and Curticapean–Marx FOCS'14, as cited in Curticapean, [arXiv:2102.04340](https://arxiv.org/abs/2102.04340), §1.2.

1. **Support sums.** Let M = [[0, B], [J, 0]], with zero diagonal. A permutation with support of size exactly 2k has m_σ(M) ≠ 0 only if:
   - it sends k left vertices to k right vertices along B, which is a k-matching;
   - it sends those right vertices back arbitrarily, in k! ways.

   So Σ_{|supp σ| = 2k} m_σ(M) = k!·m_k(H).
2. **Oracle matrices.** Let X(s, y) = I + s·(M ∘ Y), where Y_{ij} = y^{|i−j|}. Then Per_q X(s, y) = Σ_σ q^{inv σ}·s^{|supp σ|}·y^{D(σ)}·m_σ(M).
3. **Interpolation.** Query T_0, …, T_{K−1} at (2n + 1)(2n² + 1) integer points (s, y). This recovers, mod t^K, each polynomial h_d(q) = Σ_{|supp σ| = 2k, D(σ) = d} q^{inv σ} m_σ(M).
4. **Footrule division.** Since q = t − 1 is a unit in Z[[t]], we can form F = Σ_d q^{−d}·h_d mod t^K. By Lemma 1, F ≡ G(q) := Σ_{|supp σ| = 2k} q^{R(σ)} m_σ(M), where every R(σ) lies in [−k², 0].
5. **Read-off.** q^{k²}·G has degree ≤ k². With K = k² + 1 it is therefore known exactly. Evaluating at q = 1 gives k!·m_k(H). ∎

**Cost.** O(n³) oracle calls, each with K = k² + 1. Entries have O(n log n) bits, and CRT over small primes brings them down to O(log n).

**Why this does not contradict Lemma A.** At q = 0 the substitution y = 1/q has a pole, and the jets there stay FPT (§4).

## 3. The 0/1 version

Both non-0/1 weights in §2 can be simulated by 0/1 gadgets.

- **Padding replaces y.** Insert L new indices into every gap. Each new index has diagonal entry 1 and no other entries.
  - The permutations are unchanged, and Per_q(X^{(L)}) = Σ_σ q^{inv σ + L·D(σ)} m_σ(X).
  - D is even, and q² = 1 + (t² − 2t). So mod t^K every jet is a polynomial in L of degree < K.
  - Interpolate from L = 0, …, K − 1 and extrapolate to L = −1. The binomial series is valid at negative exponents, so this yields Σ_σ q^{R(σ)} m_σ mod t^K, which is step 4 of §2 without y.
  - C++: 20/20.
- **Diagonal blocks replace s.**
  - Blow each vertex ("port") of M up into an interval block [[1, u], [vᵀ, I]] with c "partners": u_j = v_j = 1 for j = 2..c+1, and 0 elsewhere.
  - A block not used by the outer permutation either stays fixed or swaps its port with one partner. A transposition has R = −1, so the block has weight λ_c = 1 + c·q^{−1}.
  - Inversions between a free block and the arcs passing over it behave exactly as for fixed points, so R adds over blocks.
  - The differences λ_c − λ_{c'} are units in Q[[t]], so a Vandermonde system in c = 0..2n isolates the terms with support size 2k.
  - C++: 15/15, and a wrong λ fails as a control.
- **Cost.** O(nK) oracle calls on 0/1 matrices of size O(n²K).

## 4. The base points of the q-line

**Lemma A.** If every σ in the support has ≤ D inversions, then Σ_σ w(inv σ) m_σ costs O(n·D²·(D+1)!).

*Proof.*
- Split σ into irreducible interval blocks.
- An irreducible block of size s has a connected inversion graph, so it has ≥ s − 1 inversions. Hence every block has size ≤ D + 1.
- A dynamic program over positions, with an inversion budget, finishes the count. ∎

| Base point q₀ | Per_{q₀} | Integer jets to order K |
|---|---|---|
| 0 | Π x_ii | **FPT**, O(n·K²·K!) (Lemma A) |
| ∞ | anti-diagonal product | **FPT** (column reversal: Per_q(XW₀) = q^{C(n,2)}·Per_{1/q}(X)) |
| −1 | det | n^{O(K)}; **#W[1]-hard** (§2) and ⊕W[1]-hard (mod 2^K) |
| other q₀ ≠ 0, ∞ | — | #W[1]-hard by the same proof (q is a unit there); no XP bound known |
| +1 | perm | #P-hard already at K = 1 |

**Reading.** The jets are FPT exactly at the two points where Per_q is a single monomial. Everywhere else the footrule charge can be divided out, and the problem is as hard as counting k-matchings.

The q-line is thus a dial on which both the counting and the parity versions are XP-tight at the determinant:
- the time is n^{O(K)};
- the problem is #W[1]-hard with K = k² + 1;
- it is #P/VNP-hard once K is polynomial in n.

This confirms the "summed, interacting" row of the corrected law in [README.md](README.md) §5. The interaction is the pattern part R; the summed one-body part D is removable.

## 5. Linear parameter: K = 2k + 1

**Why k-matchings give k².** *Crossing-cube lemma (proved).* Suppose a reduction only re-weights entries, i.e. it removes some one-body charge. The remaining statistic still has range ≥ m²/4 over all patterns of support size m, and ≥ k²/16 on k-matching patterns. The fix is not a better charge but a source whose patterns are almost rigid.

**Source.** Let F be a simple 4-regular graph on k vertices. Orient it along Euler circuits, so every vertex has in-degree 2 and out-degree 2; there are no loops and no parallel arcs. Let G be a graph with adjacency matrix A.
- #Hom(F → G) is #W[1]-hard in k whenever the family {F_k} has unbounded treewidth. This is Dalmau–Jonsson 2004 (recall).
- 4-regular expanders, for example LPS graphs with p = 3, have treewidth Θ(k). The usual #ETH lower bound for counting homomorphisms from expanders is n^{Ω(k/log k)} (Marx 2010, recall; context only).

**Matrix.** Take one block of positions per vertex x of F, each a copy of V(G), with blocks in a fixed order. Put entries A[v, w] from (x, v) to (y, w) for each arc x → y of F, 1 on the diagonal, and 0 elsewhere. Call σ **F-structured** if every arc of F is used by exactly one moved point. Then each block has exactly 2 moved points.

**Block lemma (proved; C++).** For F-structured σ, R(σ) = inv σ − D(σ) = C_F + Σ_x (f_out(x) + f_in(x)), where each f takes two adjacent integer values. So R lies in an interval of width ≤ 2k.

*Proof.* Compute R on the compressed pattern, where block x holds its 2 moved points at ranks 1, 2.
- A pair of moved points from different source blocks with images in different target blocks is inverted or not according to block order alone. Its contribution is constant.
- Two points of the same source block map to different target blocks, because F has no parallel arcs. Whether they form an inversion depends only on which of them has rank 1.
- Symmetrically for two points with images in the same target block.
- The footrule of the compressed pattern is Σ_p (2|b_p − a_p| + ε_p(r′_p − r_p)), where ε_p = sgn(b_p − a_p). It splits into a constant plus one term per point, depending only on the point's own ranks.
- Grouping by block, the out-part is f_out = [inverted out-pair] + Σ_s ε_s·r_s.
  - If both out-arcs point the same way, Σ ε r is constant and the inversion is 0 or 1.
  - If one points right and one left, the inversion occurs exactly when the right-going point has rank 1, and then Σ ε r = −1, so f_out ∈ {0, 1}.
- The in-part is symmetric. ∎

C++ check (`blockrange.cpp`, `randf.cpp`): the width is exactly 2k on circulant F with offsets {1,2} and {1,3} for k ≤ 12, and on 300 random 2-in/2-out digraphs. Computing R on real positions agrees with the compressed computation (3000/3000). With 3 moved points per block the width is exactly 6k = c(c−1)k.

**Reduction.**
1. **Arc variables.** Multiply the entries of each arc e by a variable z_e = λ_e·s.
   - Interpolate in s to keep total degree 2k.
   - Inclusion–exclusion over λ ∈ {0,1}^{E(F)} keeps the monomial Π z_e, i.e. exactly the F-structured σ.
   - This costs 2^{2k}·poly(n) calls.
2. **Footrule division.** Add the weights y^{|i−j|} as in §2, or use padding for 0/1 matrices. This turns the restricted sum into G(q) = Σ_{F-structured σ} q^{R(σ)} m_σ mod t^K.
3. **Read-off.** By the block lemma, q^{−C_F}·G has degree ≤ 2k. So **K = 2k + 1** jets determine it, and its value at q = 1 is P_F(G) := Σ_{F-structured σ} m_σ.
4. **From P_F to Hom.** Moved points in one block are distinct positions, so P_F counts homomorphism-like maps that are injective inside each block. Replace G by its r-fold twin blow-up G^{(r)}, where each vertex becomes r copies with the same adjacencies. Inclusion–exclusion over which blocks have their two points merged gives

   P_F(G^{(r)}) = Σ_{T ⊆ V(F)} (−1)^{|T|}·r^{2k−|T|}·(terms with k + (k − |T|) vertices).

   The only terms on exactly k vertices are those with every block merged. All of them equal Hom(F → G), and there are 4^k of them over 2^k relabellings. So

   [r^k] P_F(G^{(r)}) = (−2)^k·Hom(F → G).

   Interpolating over r = 1, …, 2k + 1 extracts it. C++: the identity checks exactly on a 3-block instance (−32 = −32).

**Theorem (proved, informal).** Computing the integer jets T_0, …, T_{2k} of Per_q at q = −1 is at least as hard as #Hom(F → G) for 4-regular F on k vertices, under FPT Turing reductions with 2^{O(k)}·poly(n) oracle calls.

So the integer jets are #W[1]-hard with K linear in the source parameter. The same holds for 0/1 matrices, by combining with §3 (plausible; the combination has not been machine-checked).

**Exponent picture.** The algorithm runs in n^{O(K)}. Conditionally on #ETH, the hardness is n^{Ω(K/log K)}, compared with n^{Ω(√K/log K)} from the k-matching reduction.

**Why one point per block fails.** With one moved point per block, the pattern is rigid (width 0, K = 1). But every vertex then has in- and out-degree 1, so F is a union of cycles and the count is a trace, which is in P. Hardness needs c ≥ 2 points per block, and then the width c(c−1)k is unavoidable for this construction.

### Other findings from the apex route
- **Apex Neutrality Lemma (proved).** Order the rows and columns of a k-apex instance as follows:
  - apex rows last;
  - apex columns first, ordered oppositely to the apex rows;
  - each apex's two ports adjacent.

  Then the two apex edges of each pair contribute exactly (#other matched edges) + a constant, which is independent of σ. The apex layer is therefore q-neutral for free.
- **Grid route (superseded).** Footrule division inside Curticapean–Xia's grid-tiling encoding ([arXiv:1511.02321](https://arxiv.org/abs/1511.02321), §5) was the earlier candidate for linear K. The block construction above reaches K = 2k + 1 more simply.
- **Constant-spectrum barrier (proved).** If Per_q(Y) = c·q^e·P with P free of q, then perm(Y) = ±det(Y). So no single family can be fully inversion-rigid and hard at the same time.

## 6. Inversion-rigid matrices (q-Kasteleyn)

The original apex plan needed planar pieces on which q^{inv} is constant. That plan is moot after §2, but the findings stand.

- **Two-layer reformulation (proved).** For a matching M, inv(σ_M) equals the number of crossings when the rows are drawn on one line and the columns on a parallel line.
- **Layered lemma (proved).** Suppose the vertices fall into alternating row/column levels, edges go only to the neighbouring level, and there are no crossings within a type. Then inv equals a constant plus a one-body edge charge. So Per_q on such supports is a q-weighted Kasteleyn count, computable in polynomial time.
- **Honeycomb q-Kasteleyn (proved).** Take a hexagonal-lattice region in which every line meets the region in an interval, with vertices ordered lexicographically along the 30° direction. Every lozenge tiling then has the same inversion number, so Per_q = q^c·#tilings. C++: checked on 11 hexagons up to H(3,3,3), which has 980 tilings.
- **No-go (proved).** A Kasteleyn signing, or any weighting with perm = ±#PM, produces no cancellation within an inversion level. Graphs with a flippable 4-cycle are never rigid, which rules out square grids.

## 7. Superseded routes

These closures from the first version of this note remain correct as stated:
- **Lemma B.** Averaging over simultaneous reorderings needs n^{Ω(j)} calls (plausible).
- **Pattern-only grouping.** A jet term's coefficient depends only on the order pattern of its pinned rows, so grouping terms cannot express ρ(R) = R (proved).
- **Amplification through q₀ = 2^s − 1.** It yields only 2-adic information.

The footrule reduction avoids all three because it puts positional information into the matrix entries.

## Open questions

1. **Tight constant.** Can the 2 in K = 2k + 1 be improved? A source needs ≥ 2 points per block to be hard, and the block lemma's width is then exactly 2k. Is there a matching lower bound for the width over all hard sources?
2. A **many-one** reduction, or hardness of the single top jet T_{K−1}.
3. An end-to-end machine check of the 0/1 pipelines (§3, and §3 combined with §5).
4. **Other dials.** Footrule division is a general tool: divide out a one-body charge using a unit of the jet ring. Does it give #W[1]-hardness for:
   - Per_i mod 2^k;
   - Per_{ζ₆} at the prime above 3;
   - the crossing-number q-hafnian?
