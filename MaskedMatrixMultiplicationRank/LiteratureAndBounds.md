# M4: literature and prior art on masked matmul rank

"Read" means the cited statement and the relevant proof passage were read in the source. "[mem]" means cited from memory, not read.

## 0. Verdict first

**Nothing found settles MASKRANK hardness or tractability.** No source treats the complexity of computing rank (or border, or support rank) of a partial/masked matrix-multiplication tensor T_S. Every published NP-hardness or undecidability reduction for rank uses tensors whose support is **not free**: two nonzero entries agree in two coordinates. A mask's support is free (any two legs determine the third), and M1 makes masks a strict subclass of free 0/1 supports.

The question "is rank NP-hard on tensors with free support?" also appears open; I found no paper stating it.

## 1. What each source proves (exact statements)

| # | Source | Statement | Read? | Support of the hard family |
|---|---|---|---|---|
| L1 | Håstad, *Tensor rank is NP-complete*, J. Algorithms 11 (1990) (author copy `hastad-tensorrank.pdf`) | Thm 1: rank NP-complete over every finite field, NP-hard over Q. Lemma 2: for 3-CNF φ (n vars, m clauses) the explicit tensor of format (2+n+2m)×3n×(3n+m) has rank 4n+2m iff φ is satisfiable, and larger otherwise. | Read, Thm 1, the construction, Lemma 2 and Lemmas 3-4 | Entries in {0,±1}. **Non-free**: clause slice C_l has the row u₁−u₂ (two entries in one row of one slice). The lower bound is the Hopcroft–Kerr/Ja'Ja' slice-substitution lemma. |
| L2 | Hillar–Lim, *Most tensor problems are NP-hard*, J. ACM 60 (2013), arXiv 0911.1393 | Thm 8.2: rank is NP-hard over every field F ⊇ Q, in particular R and C, because Håstad's argument "uses only the field axioms". Conj 13.2 (symmetric rank NP-hard) and Conj 13.3 (rank over Q undecidable). | Read §8 and §13 | Håstad's tensor |
| L3 | Shitov, *How hard is the tensor rank?*, arXiv 1611.01559 | Thm 2: for integral domains R ⊆ S, a polynomial system F over R can be mapped in polynomial time to (T, r) with rank_S T ≤ r iff F has a solution in S, and T, r do not depend on S. Thm 3 is the equivalence form. Cor 4: rank over Z is undecidable. Cor 5: NP-hard over every integral domain. Thm 7: rank-3 completion of a partial matrix ≡ polynomial solvability over every commutative ring. Lemma 9: Ja'Ja' substitution. Lemmas 13-16: Derksen transfer over domains. | Read §§1-5 | T(B) = (B with * set to 0) ⊗ e₀ plus one matrix unit per *. **Non-free**: the zeroth slice and the unit slices share (row, column), and B has off-block * positions. |
| L4 | Schaefer–Štefankovič, *The complexity of tensor rank*, arXiv 1612.04338 | Thm 1.1: for every field F, rank over F is polynomial-time equivalent to ETh(F), via a minimum-rank problem. | Statement read, proof skimmed | General linear-matrix instances, not free |
| L5 | Derksen, *Matrix completion and tensor rank*, arXiv 1302.2639 | Thm 2: rank(A + U) + s = rank(Ã), where Ã = A⊗e_{s+1} + Σ_k u_k⊗v_k⊗e_k. Remark 3: u_k, v_k need not be basis vectors. | Read | Non-free, same as L3 |
| L6 | Swernofsky, *Tensor rank is hard to approximate*, APPROX 2018, ECCC TR18-086 rev. 1 | Thm 1: approximating rank within 1 + 1/1852 − δ is NP-hard over every field, via E3-OCC-MAX-2SAT and a slimmed Håstad tensor of format (1+n+m)×2n×(n+m). Lemma 3: rank T = min rank of a realisation of a matrix M with affine entries, plus n+m. | Read §§1-3.1 | {0,±1}; **non-free** (clause slice row v_{ℓ1} − v_{ℓ2}) |
| L7 | Bläser–Ikenmeyer–Jindal–Lysikov, *Generalized matrix completion and algebraic natural proofs*, STOC 2018, ECCC TR18-064 | Completion rank CR(A₀,…,A_m) = min_λ rk(A₀ + Σλ_iA_i). Thm 3: border completion rank ≤ r is NP-hard over every field (Max-2-SAT, 2×2 clause gadgets [[1−ℓ₁, 1],[0, 1−ℓ₂]]). Thm 18 (Derksen): R(t) = CR(t) + m when A₁..A_m are rank one and A₀..A_m are independent; only R̲ ≤ R̲CR + m is known for borders. Thm 20 and Thm 23: completion rank and tensor rank are NP-hard to approximate within 1+ε. | Read §1.4, §3 to Lemma 13, Thm 18 | Repeated variables on diagonal positions; the A₀ diagonal and the A_i diagonals share (row, column), so **non-free** |
| L8 | Alexeev–Forbes–Tsimerman, *Tensor rank: some lower and upper bounds*, arXiv 1102.0072 | Explicit 0/1 tensors of rank about 3n − O(log n). Def 6.1, Prop 6.2: "permutation tensors" (0/1, exactly one 1 in each line, i.e. Latin squares) of rank Ω(n log_{|F|} n) exist over every finite field (counting). | Read §6.1, intro | Latin squares: **free**, but they are generally **not masks** (M1 fails: the co-occurrence graphs are connected) |
| L9 | Bläser, *Fast matrix multiplication*, ToC Graduate Surveys 5 (2013) | Research Problem 5.11 (complexity of rank; asks for upper bounds over Q). §6: the Bini–Capovani–Lotti–Romani partial product {z₁₁, z₁₂, z₂₁} of 2×2 matrices has rank 6 (substitution proof given) and border rank ≤ 5. Lemma 7.1: R(⟨k,1,n⟩⊕⟨1,m,1⟩) = kn+m while R̲ ≤ kn+1 for m = (n−1)(k−1). Thm 7.5: Schönhage's τ-theorem. §11: support rank (Cohn–Umans), Thm 11.4: ω ≤ (3ω_s − 2)/2. | Read §§5.11, 6, 7, 11 | (no hardness content) |
| L10 | Schönhage, *Partial and total matrix multiplication*, SIAM J. Comput. 10 (1981) 434-455 | Thm 4.1 (as quoted in L11 and L9): if the partial product M_{A,B} = Σ 1_A(i,j)1_B(j,k) x_{ij}y_{jk}z_{ki} has f terms, then ω ≤ 3 log R̲(M_{A,B}) / log f. §8: asks whether this extends to masks that are also partial in C ("trace of a product of three partially filled matrices"). τ-theorem (asymptotic sum inequality). | **Not read in source**: SIAM is behind a browser challenge, which was not bypassed. Statements taken from L9 and L11. | Product-form masks S = {(i,j,k): (i,j)∈A, (j,k)∈B} |
| L11 | Vrana, *Partial and weighted matrix multiplication*, arXiv 2408.15728 (2024) | Defines M_Φ = Σ_{(i,j,k)∈Φ} x_{ij}y_{jk}z_{ki} for arbitrary Φ ⊆ [l]×[m]×[n]: **exactly our T_S**. Prop 3.2 / Cor 4.3: support rank is monotone under images of product maps (f×g×h)(Φ). Thm 4.9: ω_s ≤ 3 log R̲_s(S_Φ) / log|Φ|. Says it is open whether Schönhage's Thm 4.1 extends to rank (not support rank) of general M_Φ. | Read §§1, 3, 4 (statements and Prop 3.2 proof) | Asymptotic content only; no complexity statements |
| L12 | Bläser–Christandl–Zuiddam, *The border support rank of two-by-two matrix multiplication is seven*, arXiv 1705.09652 | Thm 1: support rank of ⟨2,2,2⟩ is 7 over every field. Thm 2: border support rank is 7 over C. Intro: support rank of a matrix is NP-hard over R ([BK15], Bhangale–Kopparty), cited, not read. | Statements and intro read | ⟨2,2,2⟩ is a mask |
| L13 | Bowen–Chen–Orem–van Schaardenburg, *Group-theoretic partial matrix multiplication*, arXiv 0902.2407 | Thm 5.1: PARTIAL-TENSOR-ONES (choosing aliasing zero-patterns to maximise the Cohn–Umans count f(I,J)) is NP-complete, from INDEPENDENT-SET. | Read §5 | Combinatorial; **not a rank problem**, irrelevant to MASKRANK |
| L14 | Aliabadi–Friedland, arXiv 2002.07151 | Effective-Nullstellensatz linear-algebra test for rank over the algebraic closure; exponential size. | Abstract and intro | (none) |
| L15 | Gonzalez–Ja'Ja' 1980 [mem, via L1 intro] | NP-completeness of multiplicative complexity when only constants 0, 1 and no subtraction are allowed. | Not read | Monotone model, not rank |
| L16 | Shitov, *A counterexample to Strassen's direct sum conjecture*, Acta Math. 222 (2019) [mem] | Rank is not additive under direct sums (over some fields). | Not read | Masks are closed under ⊕ (block-diagonal disjoint union), so rank of masks is not additive a priori either. |

## 2. Consequences for the other notes

**P1 (for M1). Over F₂ the 0/1 condition is not the obstacle; freeness is.** Over F₂ Håstad's tensor (L1) is already 0/1, because −1 = 1. Its NP-completeness over F₂ therefore gives "rank of 0/1 tensors over F₂ is NP-complete". So the only property separating Håstad from a MASKRANK instance is freeness (plus M1's stronger mask condition). The same holds for Swernofsky's family (L6). The useful target is a **freeness-restoring gadget**. A tensor product with a free tensor cannot help: the support of T⊠T' is free iff both factors are free.

**P2 (for M1, M3). Latin-square tensors are the natural free, NP-unknown class next to masks.** AFT's permutation tensors (L8) are free 0/1 tensors with superlinear rank over finite fields, by counting. They are not masks by M1. No hardness result is known for them either. Masks and Latin tensors are the two natural "linear-support" classes, and both are open.

**P3 (for M3). Small masks already show the gaps that hardness needs.**
- The Bini partial product {z₁₁, z₁₂, z₂₁} (6 triangles) has rank 6 = |S|, yet border rank ≤ 5 (L9 §6).
- ⟨k,1,n⟩ ⊕ ⟨1,m,1⟩ is a block-diagonal mask with rank kn+m, but border rank ≤ kn+1 (L9 Lemma 7.1).
- So rank ≠ border rank already on masks with |S| = 6, and on the border side masks degenerate a lot.

**P4 (lower bounds available on every mask).**
- Flattening: the slices of distinct a-variables have disjoint supports, so R(T_S) ≥ max(#a, #b, #c) ≥ |S|^{2/3}, by Loomis–Whitney (|S|² ≤ #a·#b·#c). Elementary; PROVED.
- Asymptotic: R̲_s ≥ |S|^{ω_s/3} on tensor powers (L11 Thm 4.9), and for product-form masks R̲ ≥ f^{ω/3} (L10 Thm 4.1). These say nothing about complexity.

**P5 (for M2). Every Σ1-hardness route in the literature runs through an off-block wildcard completion** (L3 Thm 7, L5, L7 Thm 18). None realises completion with in-block wildcards only. No source discusses in-block-only completion, which is the gap S1 identified.

**P6 (support rank).** Support rank of matrices is NP-hard over R (BK15, cited in L12, not read). For 3-tensors I found no hardness result for support rank, and none for masks. Note that rank over F₂ of a 0/1 tensor equals its support rank over F₂, since nonzero means 1. So MASKRANK over F₂ is support rank of a mask over F₂.

**P7 (this repository).** [HozaGrochowIsolation/SharedSelectors.md](https://github.com/Dugongue/MathProofs/tree/main/HozaGrochowIsolation) builds the "masked tensor" with three pair masks: S = {(i,j,k): (i,j)∈P₁, (j,k)∈P₂, (k,i)∈P₃}. It does this by approximative restriction from a contraction tree. It concerns isolation and selectors, not rank complexity, so it does not overlap with the round-2 target. The repository grep result is in §4.

## 3. Bearing on round-1 claims (cross-reference to [the audit of S3](AuditOfPrecisionResults.md))

- S3 T1 (bounded-coefficient NP-hardness, B ≥ 192) follows from L1 + L2 with **B = 1**. Håstad's yes-witness has every factor entry in {0, ±1} (checked in [the audit of S3](AuditOfPrecisionResults.md) §1.6). T1 is therefore true but **prior art in substance**, and Shitov is not needed for it.
- S3 T4: no literature statement of the rational-κ trichotomy was found among L1-L16. Hackbusch (read by S3) covers r = 2, 3 rates only.

## 4. Clone grep (job 2)

A repository-wide search found no collision with the headlines here.


- **Graph minrank ≤ 3 is NP-hard over every field: Peeters, *Orthogonal representations over finite fields and the chromatic number of graphs*, Combinatorica 16 (1996) 417-431.** Not read in source (paywalled). The statement is cited by Derksen (1302.2639, ref [16], "Theorem 3.1") and by BIJL (TR18-064, p. 4: "NP-hard, even when the resulting matrix has rank 3"). Both citations were read.
  - Graph minrank uses a nonzero diagonal, zeros on non-edges and free entries on edges. Over a field, scaling rows makes the diagonal 1, so unit-diagonal minrank and nonzero-diagonal minrank coincide.
  - With M1's Thm L (rank T_G = |E| + minrk(G)), this already gives NP-hardness over every field. So M1's NP-hardness rests on Peeters. M1 should cite it rather than re-prove it, unless [M1](LinearSupportHardness.md) proves minrank hardness itself.
- **Caveat (read, Shitov 1611.01559 p. 4):** Shitov writes that Derksen "explicitly mentioned" NP-hardness of minimal-rank completion, "but I do not see how can the source he refers to be useful to prove it". His objection concerns general completion with arbitrary fixed entries, not graph minrank. Peeters' graph theorem is the narrower statement. Its exact form (minrank ≤ 3 over each fixed field, with which reduction) should be checked in the source before any push.
- **Over Z:** unit-diagonal and nonzero-diagonal minrank differ, because rows cannot be rescaled. I found no source on minrank over Z or over rings. The M2 candidate "unit-diagonal integer minrank ≤ 3 is Σ1-hard" has no prior art I could find.
  - Shitov Thm 7 needs arbitrary integer constants ω(u,v) at the fixed positions of B. A graph pattern allows only 1 on the diagonal and 0 off it.
  - So Thm 7 does not specialise directly. A reduction would have to encode the constants (including the many ±1 entries of B) by 0/1/diagonal patterns.

## 4'. Clone grep result (final)

The run finished with rc=0, at 00:51–01:37 PST, over 61 file hits. There is **no collision with round-1 or round-2 headlines.**
- Masked, partial or sparse matmul rank: nothing.
- Bounded-coefficient rank, zero-extra-register, budget window, retraction monotonicity, products of domains: nothing.
- The only "masked matrix multiplication" hit is HozaGrochowIsolation (§2 P7).
- "mask rank" and "completion rank" hits refer to don't-care integer matrix completion, the public P / NP-c / Halting-c trichotomy in ManinAIFrontiers/completion and RankTwoAndRingUniversality. That is the source of S4's "masked synthesis r=2 NP-c, r≥3 undecidable". It is the don't-care notion, not triangle masks.
- "precision exponent" (DieudonneFour, FixedRingFour, ManinLensCombinatorialAdvances) means p-adic or dyadic precision, unrelated to T4.
- "triangle tensor" refers to tensor networks (Gesmundo P19), unrelated.
