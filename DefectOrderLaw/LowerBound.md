# Unified lower bound for the defect-order law (2026-12-03)

Papers used:
- Curticapean, "A full complexity dichotomy for immanant families", STOC'21, arXiv 2102.04340.
- Curticapean–Xia, "Parameterizing the permanent: genus, apices, minors, evaluation mod 2^k", FOCS'15, arXiv 1511.02321.

Notation: t := q+1. Per_q(X) = Σ_σ q^{inv σ} m_σ = Σ_j T_j t^j with T_j = (-1)^j Σ_σ sgn σ C(inv σ, j) m_σ ∈ Z[x]. The problem "Per_q mod (q+1)^K" means: given an integer matrix X, output T_0,…,T_{K-1}.

## 1. Literature check

**1a. Immanants.**
- KNOWN (Curticapean 2021, Thm 1). If b(λ) grows polynomially, Imm is VNP-complete and #P-hard.
- KNOWN (same paper, Thm 2). If b is unbounded, the family is not in FP unless FPT = #W[1], and not in VP unless VFPT = VW[1].
- **Correction to the original conjecture.** Curticapean explicitly does *not* prove #W[1]-hardness "in b" for a fixed family. Imm(λ) with b(λ) ~ log n is trivially FPT in b, because n^{O(b)} ≤ f(b) there. So "W[1]-hard in b" is false per family. It is true only when λ is part of the input (1c).
- The technique (Section 6) is an edge gadget, and each *active* gadget consumes one non-vanishing tetromino, i.e. two boxes outside a domino tiling. Defect cost is O(1) per matching edge. The reduction source is #Match(H,k).

**1b. Permanent mod 2^k.**
- KNOWN (Curticapean–Xia 2015, Thm 1.3). Evaluating the permanent mod 2^k is ⊕W[1]-hard in k, even on O(k)-apex bipartite graphs with edge weights in {−1, 1}.
  - The reduction source is ⊕GridTiling with |C| = O(k) cells. It is a parameterized Turing reduction with 3^{|C|} oracle calls, at modulus 2^{2|C|+1}.
  - It becomes W[1]-hard under randomized reductions via Björklund–Dell–Husfeldt.
  - The upper bound n^{k+O(1)} is Björklund–Husfeldt–Lyckberg (cited in C–X).
- So the original conjecture's recollection is correct, with one refinement: the hardness class is ⊕W[1], not #W[1].
- Mechanism: each "defect" cell gate needs a factor-2 linear-combination step (they avoid the weight 1/2). The 2-adic cost per active cell is O(1).

**1c. Immanants with λ in the input: PROVED (routine corollary).**
- Take λ = (12k+1, 1^N) with N ≈ 2n² + 4kn. This is a hook: b = 12k, and s(λ) ≥ 3k because tetrominos peel off the arm and (4) is non-vanishing.
- Then d(λ) ≥ n² + n + 2kn − 5k, so Curticapean's Lemma 32(2) gives #Match(H,k) = c · imm_λ(G).
- Hence Imm, with λ given in unary and parameter b(λ), is **#W[1]-hard** (parameterized Turing reduction, no interpolation needed).

**1d. q-permanent.** I found no parameterized result in the literature. The only fact used below is the integrality of the T_j.

## 2. New results

**Theorem A (PROVED). Per_q mod (q+1)^K is ⊕W[1]-hard in K.** This is new as far as I know.

Proof.
- For an integer matrix X, Per_q(X) ∈ Z[q] = Z[t]. Substituting t = 2 (i.e. q = 1):
  perm(X) = Σ_j 2^j T_j ≡ Σ_{j<K} 2^j T_j (mod 2^K).
- So one call to Per_q mod (q+1)^K gives perm(X) mod 2^K, with the same parameter K.
- Compose this with Curticapean–Xia Thm 1.3, whose instances are integer matrices with entries ±1.
- The result is not FPT unless ⊕W[1] = FPT. Under randomized reductions it is not FPT unless W[1] = FPT.

Slogan: **the (q+1)-adic dial specialises to the 2-adic dial at q = 1.** So dial 3 ≤ dial 2, and one reduction (C–X) covers both.

**Theorem B (PROVED). Polynomial K gives #P-hardness and VNP-hardness.**
- Padding: Per_q(A ⊕ I_N) = Per_q(A), since the identity block adds no inversions.
- Given an n×n matrix A and any ε > 0, take N with N^ε > C(n,2). Then Per_q mod (q+1)^K at K = N^ε is all of Per_q(A).
- perm(A) is then the linear combination Σ 2^j T_j of the outputs. This is a c-reduction, so the problem is VNP-hard.
- For 0/1 matrices, K ≥ n log n already suffices to read off perm, so it is #P-hard.
- The same padding gives #P-hardness for perm mod 2^{n^ε}.

**Theorem C (PROVED). A positional block of r "permanental rows" is FPT.**
- Let R be a set of r consecutive rows, and let Ψ_R(X) = Σ_σ (−1)^{inv_out σ} m_σ, where inv_out counts only the inversions that are not inside R. This is the generalized Laplace sum Σ_C ± per(X[R,C]) det(X[R^c, C^c]).
- Ψ_R is computable in (r!)² · poly(n). Sketch:
  - Group the σ by the relative order π ∈ S_r of their images on R.
  - For fixed π, write det(X[R^c, C^c]) via Plücker duality as κ · det(W_C), with the Laplace sign cancelling the shuffle sign.
  - Expand det(W_C) = Σ_τ sgn τ Π_j w_{τ(j), c_j}. Each τ term is then a sum over increasing column sequences of a product, which is DAG path-counting.
- Relevance: symmetrizing Per_q(P_π X) over the S_r of an interval of rows gives [r]_q! · Ψ_R. Its t-valuation is ⌊r/2⌋, with unit leading factor, because [2i]_q ≈ i·t at q = −1.
  - So Per_q mod t^{⌊r/2⌋+1} computes Ψ_R. But Ψ_R is FPT, so **this local-symmetrization route to #W[1]-hardness is KILLED**.
  - For the order-parameter note, it is a counterexample to "local (per-row) symmetry breaking ⇒ XP-tight": r permanental rows is a local defect, yet FPT. Hook immanants, by contrast, are class-function defects and are #W[1]-hard (1c).

**Proposition D (PROVED). There is no linear unification of the 2-adic and character filtrations.**
- Claim: for n ≥ 2j+3, perm mod 4 is not a Z_(2)-combination of the Imm_λ with b(λ) ≤ j.
- That span is sgn · span{χ^μ : μ_1 ≥ n−j}. Its class functions depend only on the counts c_1,…,c_j of short cycles.
- So g = sgn · perm-character would be constant on the cycle types (n) and (n−a, a) with a, n−a > j. But g ≡ sgn (mod 4) takes the values ±1 on those two types, and 1 ≢ −1 (mod 4).
- Hence any unified reduction from dial 3 to dial 1 must use gadgets; it cannot be a linear combination of immanants.

## 3. Verdicts
- Imm W[1]-hard in b for every fixed family: **KILLED** (Curticapean's own remark; Imm(log) is FPT).
- Imm #W[1]-hard in b with λ as input: **PROVED** (corollary of Curticapean Lemma 32).
- Imm #P/VNP-hard for polynomial b: **KNOWN** (Curticapean Thm 1).
- perm mod 2^k ⊕W[1]-hard in k: **KNOWN** (Curticapean–Xia Thm 1.3).
- perm mod 2^{n^ε} #P-hard: **PROVED** (padding).
- Per_q mod (q+1)^K ⊕W[1]-hard in K: **PROVED** (Thm A; new).
- Per_q mod (q+1)^K #P/VNP-hard at K = n^ε: **PROVED** (Thm B).
- Per_q mod (q+1)^K #W[1]-hard (integer outputs): **now PROVED, by footrule division, with K = k² + 1; see [PerqCountingHardness.md](PerqCountingHardness.md).** The local-symmetrization route is KILLED (Thm C).
- A single reduction covering all three dials: **PARTIAL**.
  - C–X covers dials 2 and 3 through q = 1.
  - Immanants need Curticapean's separate #Match reduction.
  - A linear bridge from mod 2^k to immanants is KILLED (Prop D).
- Common template: an edge or cell gadget whose active state costs O(1) defect units (a tetromino, a factor 2, a factor t). **PLAUSIBLE** as the shared mechanism. It is not yet a theorem.

## 4. Next thread
- (Done another way, by footrule division: see PerqCountingHardness.md. The apex plan below is kept for the K = O(k) question.) Make Per_q integer-#W[1]-hard by running C–X Thm 1.2, the #W[1]-hardness of the permanent on k-apex graphs, inside the (q+1)-adic ring.
- The two places that need checking:
  - Do their planar matchgates keep q-inversion weights local?
  - Can the apex rows and columns be placed so that inversions involving them are controlled to O(k)?
- If either fails, look for an FPT algorithm for Per_q mod t^K over Z restricted to ⊕-free information. That direction is unlikely to succeed.
