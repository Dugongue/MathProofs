# Survey of defect dials: where the law holds and where it fails (2026-12-03)

Sources: Curticapean–Xia, "Parameterizing the permanent: genus, apices, minors, evaluation mod 2^k", arXiv 1511.02321 (FOCS'15) (read, §1). Hung–Kuo, "The computational complexity of quantum determinants", arXiv 2302.08083 (abstract only, via search). Everything else is marked (recall) or proved here.

## 0. Verdict up front

The defect-order law as stated (XP + not-FPT + #P-hard at poly δ) is **KILLED as a universal law**. It fails at several natural dials around the planar/Pfaffian free-fermion point, and at the mixed-discriminant rank dial. Clauses 1 and 3 (n^{O(δ)} upper bound; #P-hard at δ = poly(n)) survive in every case checked. Only clause 2 (not FPT) is discriminating. FPT dials at 2^{O(δ)} are automatically compatible with #P-hardness at δ = n.

Corrected law (PLAUSIBLE, the dial survey form): **the cost is (states per defect, after quotienting by the free-fermion point's symmetry)^δ.**
- **Class Q-bdd.** Quenched defects (located in the instance) of bounded arity a. Each defect is a linear combination of ≤ 2^a free-fermion gadgets (Curticapean–Xia combined matchgates), so FPT 2^{aδ}.
- **Class Q-unb.** Quenched defects of arity ~n (an apex vertex). There are n states per defect, so XP n^δ, and these are #W[1]-hard.
- **Class A.** Annealed / spectral defects. The defect is part of the *polynomial*, and its position is summed over: inversion pairs, character boxes, 2-adic digits. Each insertion has poly(n) positions, so XP, and these are W[1]/#W[1]-hard.
- **Class S (symmetry compression).** Defects that respect the free-fermion point's continuous GL-symmetry compress to a δ-dimensional problem, so FPT even though each defect has arity n. Example: mixed discriminants.

## 1. Classification table

| # | Dial (base = free-fermion point) | Defect δ | Best algorithm | Hardness in δ | Law? | Class | Status |
|---|---|---|---|---|---|---|---|
| 1 | PerfMatch on graphs of genus g (base: planar FKT) | g | 4^g · n^3 (Galluccio–Loebl; Tesler; Regge–Zecchina; CX §4 reproof) | none in g; #P-hard at g = poly n | **FAILS** (FPT) | Q-bdd | KNOWN (CX §1.1) |
| 2 | Planar + δ extra edges (non-planar edges) | δ | 2^δ planar instances: sum over subsets S of extra edges used, delete their endpoints (planar minus vertices is planar) | none; #P-hard at δ = poly n | **FAILS** | Q-bdd | PROVED (trivial) |
| 3 | Drawing with c crossings | c | 2^c (delete one edge per crossing, as in #2) or 4^c (handle per crossing, genus ≤ c) | none | **FAILS** | Q-bdd | PROVED |
| 4 | Excluded single-crossing minor H (base: K_{3,3}-free / K_5-free poly) | \|H\| | FPT, O(n^4) per fixed H (Curticapean 2014, cited in CX) | none | **FAILS** | Q-bdd | KNOWN (CX) |
| 5 | k-apex graphs (planar + k vertices) | k | n^{k+O(1)} brute force | #W[1]-hard; no n^{o(k/log k)} under #ETH (CX Thm 1.2) | **HOLDS** | Q-unb | KNOWN (CX) |
| 6 | Hadwiger number (K_k-minor-free) | k | **XP open** (CX: open whether n^{f(k)}) | #W[1]-hard (CX Thm 1.1, via apex) | partial: XP part OPEN | Q-unb (via structure thm: apices + vortices) | KNOWN + OPEN |
| 7 | perm mod 2^k | k | n^{k+O(1)} (Björklund–Husfeldt–Lyckberg); O(n^{4k−3}) Valiant | W[1]-hard under randomized reductions (from parity PartitionedSub [Björklund–Dell–Husfeldt]), **even on k-apex graphs** (CX Thm 1.3) | **HOLDS** | A (and CX realises it as Q-unb apices) | KNOWN; confirms original conjecture's "recall" |
| 8 | perm mod p^k, odd p | k | none: δ = 1 is already Mod_pP-complete (Valiant 1979, restated in CX §1.2) | hard at k = 1 | **vacuous** (no free-fermion point p-adically near q = 1) | — | KNOWN |
| 9 | Pfaffian → hafnian via Haf_q = Σ_M q^{cr(M)} w(M) (q = −1 Pf, q = 1 Haf); Taylor order K at q = −1 | K | n^{O(K)} (§2) ⇒ Haf mod 2^K in n^{O(K)} | Haf mod 2^K ⊇ perm mod 2^K (bipartite graphs) ⇒ W[1]-hard (CX); Haf #P-hard | **HOLDS** | A | PROVED (algorithm); hardness by restriction to bipartite graphs |
| 10 | Per_q at q = i, and generally q a root of unity | 𝔭-adic order K, where 𝔭 \| (q+1) | n^{O(K/v_𝔭(q+1))} for Per_q mod 𝔭^K (§3) | q of odd prime-power order: Mod_pP-hard exactly (Hung–Kuo 2302.08083) | **HOLDS 𝔭-adically iff q+1 is a non-unit**; otherwise no dial | A | algorithm PROVED; exact Per_i #P-hardness OPEN (PLAUSIBLE) |
| 11 | Permanent of rank-r matrices | r | n^{O(r)} (Barvinok 1996 (recall)); explicitly per(UV^T) = Σ_m (Π_j m_j!) c_m(U) c_m(V) over the C(n+r−1, r−1) compositions m (§4) | **OPEN.** No W[1]-hardness found; a search turned up only Determinant-Maximization W[1]-hardness in rank, arXiv 2209.12519, a different problem | unknown; not a det-defect (det = 0 at rank < n) | "other: dimension dial" | OPEN |
| 12 | Mixed discriminant D(A_1..A_n), base: all A_i rank 1 (D = det·det) | δ = #{i : rank A_i > 1} | **2^δ · poly(n)** (§5) | none in δ; #P-hard at δ = n (rank-2 already, Gurvits (recall)) | **FAILS** | S | PROVED |
| 13 | Treewidth / pathwidth of the bipartite graph | tw | 2^{O(tw)} n (standard DP (recall)) | none | **FAILS**, but the base point is trivial, not free-fermion | other | KNOWN (folklore) |
| 14 | Planar Ising with external field on δ sites | δ | ghost vertex of degree δ ⇒ genus ≤ δ ⇒ 4^δ · poly (via the dimer/FKT mapping) | #P-hard with field everywhere (recall) | **FAILS** | Q-bdd | PLAUSIBLE (genus bound immediate; Ising → dimer standard) |
| 15 | Immanants, Per_q at q = −1 (original conjecture) | b, K | n^{O(δ)} | W[1]-hard (Curticapean 2102.04340) for immanants | HOLDS | A | KNOWN (original conjecture) |

**Contrast pair (cleanest kill).** Take a planar bipartite graph and add δ extra *entries* to its biadjacency matrix: this is FPT (2^δ). Add δ extra *dense rows*: this is #W[1]-hard (k-apex, CX). Both are the "same" perturbation of the permanent away from the planar free-fermion point; they differ only in the arity of each defect.

## 2. Haf_q Taylor algorithm (PROVED)

- Write the vertices as 1..2n. For a perfect matching M, let cr(M) = #crossing pairs of edges, so Pf(A) = Σ_M (−1)^{cr(M)} w(M).
- Expanding q^{cr} = ((q+1) − 1)^{cr} gives Haf_q = Σ_k T_k (q+1)^k, with T_k = Σ_M (−1)^{cr(M)−k} C(cr(M), k) w(M) ∈ Z[w].
- C(cr(M), k) counts k-sets P of crossing edge pairs inside M. Each P determines a partial matching F(P) with ≤ 2k edges on ≤ 4k vertices; there are n^{O(k)} such P.
- **Pfaffian Laplace.** For a fixed partial matching F with vertex set W, Σ_{M ⊇ F} (−1)^{cr(M)} w(M) = (−1)^{cr(F) + Σ_{(a,b)∈F} #{v ∉ W : a<v<b}} w(F) Pf(A[V∖W]).
  - Reason: an edge of M∖F crosses (a,b) iff exactly one of its endpoints lies strictly between a and b. Edges with both endpoints inside contribute an even count, so the crossing parity is #(outside-W vertices in (a,b)) mod 2.
- Hence T_k costs n^{O(k)} Pfaffians.
- At q = 1, Haf = Σ_k 2^k T_k, so **Haf mod 2^K is n^{O(K)}**.
- The identical argument (Laplace on determinants) is the original conjecture's Per_q algorithm and gives **perm mod 2^K in n^{O(K)}**. This recovers Valiant / BHL up to the constant in the exponent, with one proof for both the q-dial and the 2-adic dial. The original conjecture's dials 2 and 3 are the same dial.

## 3. The 𝔭-adic q-line (PROVED algorithm; the main new observation)

- T_k ∈ Z[x], and Per_q = Σ_k T_k (q+1)^k is a polynomial identity.
- Let q be in a number ring O and 𝔭 a prime with v = v_𝔭(q+1) ≥ 1. Then Per_q mod 𝔭^K needs only T_0 … T_{⌈K/v⌉−1}, so it costs **n^{O(K/v)}**.

When q is a root of unity, q+1 is a non-unit iff −q has prime-power order p^b; then 𝔭 lies over p.
- **q = 1** (−q has order 2): 𝔭 = 2. This is perm mod 2^k, and it is the *only* prime for the permanent. That explains why odd p is hard at k = 1: 1 + 1 = 2.
- **q = i** (order 4): q+1 = 1+i is a uniformizer at 2, so Per_i mod (1+i)^K costs n^{O(K)}. In particular Per_i mod 2^k costs n^{O(k)}.
- **q = ζ_{2^a}**: v_π(1+ζ) = 1 in Z[ζ], so the same holds.
- **q = −ω** (primitive 6th root): q+1 = 1−ω, so this is a **3-adic** defect-order dial. Per_{ζ_6} mod (1−ω)^K costs n^{O(K)}.
- **q of odd prime-power order p^a**: q ≡ 1 mod π_p, so Per_q ≡ perm mod π_p, which is Mod_pP-hard. This is consistent with Hung–Kuo's Mod_pP-hardness for exactly these q. **There is no dial: no free-fermion point is 𝔭-adically close.**

Status of the claims:
- The rule "a dial exists iff q+1 is a 𝔭-adic non-unit" is PROVED as an upper bound.
- The matching lower bounds (W[1]-hardness in K at q = i or ζ_6) are OPEN. They are PLAUSIBLE by porting CX §6 (discrete derivatives).
- Exact Per_i #P-hardness is OPEN. Hung–Kuo cover odd prime-power orders only.

## 4. Rank-r permanent (OPEN on hardness)

- per(UV^T) = Σ_{m ⊢ n into r parts} (Π m_j!) c_m(U) c_m(V), where c_m(U) = [y^m] Π_i ⟨u_i, y⟩. This is the apolar pairing of two products of n linear forms in r variables on Sym^n(C^r), whose dimension is n^{Θ(r)}.
- An FPT algorithm would be an f(r)·poly(n) inner product of two product states in the n-boson / r-mode sector.
- I found no W[1]-hardness. It is not a det-defect dial (det vanishes at rank < n), so it falls outside the law's scope.
- Classified OPEN. Conjecture XP-tight, PLAUSIBLE: the polynomial is GL_r-covariant but with no compression below n^{r}, since the n linear forms are in general position.

## 5. Mixed discriminant compression (PROVED)

**Claim.** Let A_{δ+1}, …, A_n be rank one, A_i = u_i v_i^T, and let A_1, …, A_δ be arbitrary. Then D(A_1, …, A_n) is computable with O(2^δ δ^3 + n^3) arithmetic operations.

**Proof.**
1. Let U = [u_{δ+1} … u_n] and V likewise. If either has rank < n−δ, then D = 0.
2. Otherwise complete them to bases [U E] and [V F].
3. In these coordinates, Σ t_i A_i = [[T + X_11, X_12], [X_21, X_22(t)]], with T = diag(t_{δ+1}, …, t_n) and X_22 = Σ_{i≤δ} t_i Ẽ^T A_i F̃. Here Ẽ, F̃ are the dual bases annihilating U, V.
4. The coefficient of Π_{i>δ} t_i in the determinant is det X_22(t), up to the factor 1/(det[U E] det[V F]).
5. So D(A_1..A_n) ∝ D_δ(B_1, …, B_δ), where B_i = Ẽ^T A_i F̃ is δ×δ.
6. That is the multilinear coefficient of det(Σ t_i B_i), which inclusion–exclusion gives as Σ_{S⊆[δ]} (−1)^{δ−|S|} det(Σ_{i∈S} B_i): 2^δ determinants. ∎

The reason it is FPT: D is GL_n × GL_n covariant, so the n−δ "fermions" can be rotated away and the defects live in a δ-dimensional quotient. The permanent's sign defects are not covariant under any continuous group, so no such quotient exists.

## 6. Verdict lines

- Universal defect-order law (clause 2, not FPT): **KILLED** by #1, #2, #3, #4, #12, #14.
- Clause 1 (n^{O(δ)} upper bound): survives every dial checked. **PLAUSIBLE** as a theorem; #6 (Hadwiger) is the one where even XP is OPEN.
- Clause 3 (#P-hard at δ = poly n): survives every dial checked; **PLAUSIBLE**.
- perm mod 2^k W[1]-hard: **KNOWN** (CX Thm 1.3; randomized reductions; even on k-apex graphs).
- Haf_q Taylor and Haf mod 2^K in n^{O(K)}: **PROVED** (§2).
- 𝔭-adic q-line dial, n^{O(K/v_𝔭(q+1))}: **PROVED** upper bound (§3). Lower bound OPEN.
- Mixed discriminant rank-defect FPT: **PROVED** (§5).
- Rank-r permanent hardness in r: **OPEN**.
- Corrected law (states per defect modulo symmetry; classes Q-bdd/Q-unb/A/S): **PLAUSIBLE** (conjecture, for the order-parameter note).

## 7. Three strongest results
1. **Clean kill with a matched pair.** Planar + δ entries is FPT (2^δ); planar + δ dense rows is #W[1]-hard (CX). The obstruction is defect arity, not defect count.
2. **The 𝔭-adic q-line.** Per_q mod 𝔭^K costs n^{O(K/v_𝔭(q+1))}. "Why 2^k and not p^k" is answered by 1+1 = 2. This predicts new dials (Per_i 2-adic, Per_{ζ_6} 3-adic) and is consistent with Hung–Kuo's hardness at odd prime-power roots.
3. **Mixed-discriminant compression.** A rank defect of arity n is still FPT, because the problem is GL-covariant. Arity must therefore be measured modulo the base point's symmetry group.

## 8. Best next thread
Prove W[1]-hardness of Per_i mod 2^k, or of Per_{ζ_6} mod (1−ω)^K, by porting CX §6 (discrete derivatives of combined matchgates). The cheaper alternative: show Per_q mod 𝔭^K reduces to perm mod 2^{K'} (q = i) via the polynomial identity. A positive answer makes the 𝔭-adic q-line a second, fully XP-tight family beyond immanants.
