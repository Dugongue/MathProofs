# S1: the coefficient-ring axis for bilinear-algorithm synthesis

> **Later corrections.**
> - Masked rank (C14 below) remains open over F_q and Z. The later notes reduce it to small finite rank questions and to one lower bound ([ConditionalNPHardness](ConditionalNPHardness.md)).


Pure mathematics, informal proofs.

## 0. Sources read

- Shitov, *How hard is the tensor rank?*, arXiv 1611.01559 . Read: Theorems 2, 3, 7, Corollaries 4, 5, Observation 8, Lemma 9 (statement), Definition 10, Lemma 11 (proof), Lemmas 13–16 (proofs).
  - **Thm 2 (exact).** Let R ⊆ S be integral domains and f_1..f_p ∈ R[x]. A polynomial-time algorithm builds an order-3 tensor T over R and an integer r with: the f's have a common zero in S ⟺ rank_S T ≤ r. T, r do not depend on S.
  - **Encoding.** Entries of T lie in R and are dot products of label vectors built from the coefficients of the f's: arbitrary elements of R, **not 0/1**. The tensor is T(B) = (zeroth slice = incomplete matrix B with * set to 0) + (one matrix-unit slice per * entry) (Derksen's construction), with rank T(B) = ℓ + 3 iff B has a rank-3 completion over S.
  - Cor 4: rank over Z undecidable. Cor 5: NP-hard over every integral domain. Thm 7 (rank-3 matrix completion) is stated for commutative rings. The tensor step (Lemmas 14, 16) uses a field containing S, so it needs a domain.
- Håstad, *Tensor rank is NP-complete*. Read: Thm 1 (NP-complete over every finite field, NP-hard over Q), and the construction: slices V_i, S_i, M_i, C_l, size (2+n+2m)×3n×(3n+m), entries in {0, ±1}. The support is **not linear**: position (1, 2i−1) is nonzero in both V_i and M_i.
- Cited but not re-read: Schaefer–Štefankovič (ER-completeness of real rank); Koymans–Pagano Thm 1.1, Demeyer 2007, and the ring-interpretation theorem (arXiv 1805.02573, Thm 2.17), used as in [Top10CrossoverProofs](https://github.com/Dugongue/MathProofs/tree/main/Top10CrossoverProofs); Koiran 1996 (HN_C ∈ AM under GRH); BCS Ch. 17 (R(K[x]/(x^n)) = 2n−1 for |K| ≥ 2n−2); Strassen / Winograd (R⟨2,2,2⟩ = 7).

Prior-art check: the general ring table "tensor rank = existential theory of the ring" is already atlas entry D9 in [ComplexityPhaseDiagrams](https://github.com/Dugongue/MathProofs/tree/main/ComplexityPhaseDiagrams). A repository-wide search for "masked / partial matrix multiplication" did not finish (F: drive contention). The targeted folders read show nothing on masked-matmul rank complexity.

**Convention.** rank_A T is the least r with T = Σ_{t≤r} a_t⊗b_t⊗c_t, where a_t, b_t, c_t are vectors over A. Over every commutative ring, rank_A T ≤ min(ab, bc, ca): expand along any two legs. So a binary r above this cap is a trivial yes.

## 1. The ring classification (general tensors and the universal matmul-native families)

**Theorem A (PROVED, modulo the cited HTP theorem).** Inputs are integer tensors, or tensors over a fixed presented ring A, with r in binary.

| Ring A | Complexity of "rank_A T ≤ r" |
|---|---|
| finite field, or any finite reduced commutative ring | NP-complete |
| Q | many-one equivalent to HTP(Q). Undecidable CONDITIONAL on Z being Diophantine in Q |
| R | ER-complete |
| C | many-one equivalent to HN_C: NP-hard, in PSPACE, in AM under GRH |
| infinite f.g. integral domain (Z, O_K, F_p[t], …), or any f.g. ring with such a direct factor | Σ_1-complete |

*Proof.*
- **Upper bounds.** "rank ≤ r" is the cubic system Σ_t a_{tα} b_{tβ} c_{tγ} = T_{αβγ}, with integer coefficients and r below the cap. Over a finite ring it has a polynomial-size certificate. Over Z or a f.g. ring, enumerate tuples.
- **Lower bounds over domains.** Apply Shitov Thm 2. For Q, take R = Z, S = Q. For R and C, take R = Z and S = R or C. For a finite field, take R = S = F_q with Observation 8's 3-SAT system. For an infinite f.g. domain D, take R = S = D. HTP(D) is Σ_1-complete by Koymans–Pagano (characteristic 0) and Demeyer via ring interpretation (characteristic p). An infinite f.g. domain of characteristic p contains a transcendental t, since a f.g. algebra that is algebraic over F_p is finite. So it is covered.
- **Lemma P (product rings).** rank_{A_1×…×A_m}(T_1,…,T_m) = max_i rank_{A_i} T_i.
  - (≥) Each component of an A-rank-one tensor has rank ≤ 1.
  - (≤) Pad each component decomposition with zero terms and combine the terms coordinatewise.
  - A finite reduced ring is a finite product of finite fields, so T ↦ (T,0,…,0) gives NP-hardness.
  - With an infinite-domain factor, the same map gives Σ_1-hardness. ∎

**Corollary B (matmul-native families, PROVED).** For each ring in the table, the same classification holds for the bilinear complexity of two families.
- (i) Structure tensors of associative algebras, even nilpotent of index 3, given by structure constants. Given T ∈ U⊗V⊗W, let N_T = U⊕V⊕W with uv = T(u,v) and all other basis products 0. Every product lies in W, and W annihilates N_T, so all triple products vanish and N_T is associative. Its structure tensor is T padded by zeros, and projecting onto the block shows the rank is unchanged over any ring.
- (ii) Structured matrix–vector products (M,y) ↦ My, with M ranging over a given submodule L ⊆ A^{c×b}. Take L to be the span of the x-slices of T.

Both reductions are tautological: these families already contain every tensor.

**KILLED (S1-C9).** "Unital algebras shift the rank by a formula": for N = (x)/(x^3) inside K[x]/(x^3), rank(N) = 1 and dim N = 2, but R(K[x]/(x^3)) = 5, not 1 + 2·2 + 1 = 6. A rank shift for unitalization is not a function of (rank N, dim N).

**Tie to Manin 7.2.** Theorem A has exactly the shape of the bilinear-systems classification in this repository: zero ⇒ trivial, finite ⇒ NP-complete, infinite ⇒ Σ_1-complete. The two problems decide finiteness of different rings:
- for rank, the coefficient ring A;
- for Manin systems with fixed B, the centre C of the adjoint algebra of B.

Over Z both are Σ_1-complete, so general tensor rank over Z and fixed-B Manin systems are many-one equivalent for every nonzero B. This follows from Shitov + DPRM, and from 7.2 in the other direction.

**SKETCH (S1-C8): finite non-reduced rings (Z/4, F_q[ε]/ε²).** The NP upper bound holds. For hardness:
- Build Shitov's T over Z from the 3-SAT system.
- **Satisfiable ⇒ rank_A ≤ ℓ+3.** Lemma 15 is a formal identity in Boolean ξ, so it holds in any ring.
- **Unsatisfiable ⇒ rank_A > ℓ+3.** Reduce to the residue field k. This needs Lemma 11 for B̄ = B mod p, which has more * entries than Shitov's B(F mod p).
- Checked so far: every specified entry used in the proof of Lemma 11 (Steps 2–8) is an integer polynomial identity or a member of F, so it stays specified mod p. Not yet checked: label collisions mod p (notably p = 2, where ±v coincide) and the case splits of Step 7.

## 2. Masked matrix multiplication (the 0/1 matmul-native family)

T_S = Σ_{(i,j,k)∈S} x_{ij}⊗y_{jk}⊗z_{ki}, with S ⊆ [n]×[m]×[p].

**Lemma M1 (which supports are masks; PROVED).** Let Σ ⊆ A×B×C be a concise 0/1 support. Let κ_AB be the connected-component map of the bipartite co-occurrence graph on A⊔B, and define κ_BC and κ_CA likewise.
- **Claim.** The 0/1 tensor on Σ is a mask, up to relabelling coordinates, iff α ↦ (κ_CA(α), κ_AB(α)) is injective on A, and cyclically on B and C.
- (⇐) Put i = κ_CA, j = κ_AB, k = κ_BC. Each triple is a consistent triangle, and injectivity makes the variables, and hence the triangles, distinct.
- (⇒) Co-occurring α, β share j, so j is constant on AB-components, and similarly for i and k.
- **Consequence: masks are linear.** Any two legs of a triangle determine the third.
- **KILLED (S1-C1).** (x_1+x_2)⊗y_1⊗z_1 has a non-linear support. The Z/3 group tensor is linear but fails, because its co-occurrence graphs are complete, which forces 9 distinct z's.

**Lemma M2 (block structure; PROVED).** x_{ij} and y_{j'k} lie in a common triangle only if j = j′. Hence T_S ∈ ⊕_j X_j⊗Y_j⊗Z, and cyclically ⊕_k Y_k⊗Z_k⊗X and ⊕_i Z_i⊗X_i⊗Y. Each layer T_j = Σ_{(i,k)∈S_j} x_{ij} y_{jk} z_{ki} has rank |S_j|.

**KILLED (S1-C10).** Rank is not additive over layers: for ⟨2,2,2⟩ the layers give 4+4 = 8, but the rank is 7.

**Lemma M3 (freeing; PROVED over fields).** Let F ⊆ S be the triangles whose z-variable occurs only once, and ℓ = |F|. Their z-slices are distinct matrix units E_{x,y}, which are linearly independent and rank-one. By JaJa's lemma (Shitov Lemma 9):

rank T_S = ℓ + min_W rank(T_{S∖F} + W),

where W ranges over tensors supported on the fibres (x_{ij}, y_{jk}, ·) with (i,j,k) ∈ F. The same holds in the x- and y-directions, and the three can be iterated when the singleton variables are disjoint.

**Corollary M4 (PROVED, any integral domain).** If at most one z-variable z* occurs in two or more triangles, then rank T_S = |S|.
- By M3 the core is the single slice of z*, plus wildcards. All wildcards from z-freeing lie at legal (in-block) positions, so the slice stays block-diagonal by M2, with off-block entries specified 0.
- Each block j ∈ S_{z*} holds a specified 1, so the completion rank is at least |S_{z*}|.
- Over a domain, use rank_D ≥ rank_{Frac D}.

**Proposition M5 (upper bounds; PROVED).** Masked rank lies in the class of the table row for every ring, because it is a sub-family of general rank. In particular, masked rank over Z many-one reduces to fixed-B Manin systems for every nonzero B: masked rank over Z gives a cubic system over Z, an instance of HTP(Z), which compiles by 7.2.

**OPEN (S1-C14).** Is masked rank NP-hard over F_q, ER-hard over R, or Σ_1-hard over Z? Over Z this is equivalent to "masked rank over Z ≡_m Manin bilinear systems over Z". The obstacles:
1. Håstad's and Shitov's tensors have non-linear supports and arbitrary coefficients, while masks are 0/1 and linear (M1).
2. Derksen/minrank gadgets need off-block wildcard entries. z-freeing yields only in-block wildcards (M2, M3). x- and y-freeing yield whole free lines, which make single-slice completions trivial (M4).
3. No rank-exact splitting gadget is known that turns a non-linear support into a linear one.

Hardness must come from interaction between two or more shared z-slices, as in ⟨n,n,n⟩. The weighted variant (Vrana, arXiv 2408.15728) does not help: it has the same linear-support constraint.

## 3. Weakest steps

1. Theorem A's Σ_1 row relies on HTP over every infinite f.g. domain. That is cited, not re-read.
2. The Q row's undecidability is conditional.
3. Corollary B is tautological, and its novelty is nil beyond packaging.
4. S1-C8 is only a sketch.
5. The masked-matmul hardness, which is the actual target of this note, is OPEN.

Kills: 3 (C1, C9, C10).

## 4. Addendum: repository search

- `HexagonResearchExtensions/SparseRankThree.md` and `ManinAIFrontiers/completion/PROOF.md` (ours): rank-3 matrix completion over Z is undecidable already with binary {0,1} observations and bounded degrees. This removes obstacle 1 of S1-C14 (integer coefficients) at the completion level: via Derksen, 0/1 tensors are Sigma_1-hard over Z. Obstacle 2 (masks are linear and block-diagonal, so no off-block wildcards) remains. Next step: test whether the binary SparseRankThree pattern can be realised as a masked core under Lemmas M1-M3.
- `HozaGrochowIsolation/SharedSelectors.md`: masked matmul appears as an approximative restriction target. It has no rank-complexity content, so the novelty status of S1-C14 is unchanged.
