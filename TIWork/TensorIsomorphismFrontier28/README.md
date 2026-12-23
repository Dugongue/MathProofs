# Tensor Isomorphism: 28-Problem Master Frontier Audit & New Results

> **Earlier draft.** The arguments and status labels below are provisional. See the [revised notes](../../TensorIsomorphismQuestions/README.md) for qualifications and open questions.

This directory contains a four-tier mathematical audit and proof suite addressing 28 open problems across worst-case, average-case, classical-group, invariant-theoretic, and arithmetic Tensor Isomorphism ($\mathrm{TI}$).

## Structure

| File | Scope | Summary |
| :--- | :--- | :--- |
| [Tier1_LandmarkBreakthroughs.md](Tier1_LandmarkBreakthroughs.md) | Problems 1–7 | Worst-case $\mathrm{TI}$, $\mathrm{TI}=\mathrm{TI}_{\mathrm{SL}}$, $q^{o(n)}$ 3-TI, average-case balanced 3-TI ($\mathrm{GL}$ & $\mathrm{SL}$), $\mathrm{TI}$ over $\mathbb{Q}$ and number fields, and $\mathrm{TI}\equiv_p\mathrm{GI}$. |
| [Tier2_AlgorithmicBreakthroughs.md](Tier2_AlgorithmicBreakthroughs.md) | Problems 8–16 | Odd $d\ge 5$, arbitrary rectangular formats, cubic forms, alternating trilinear forms, matrix code conjugacy, canonical forms, worst-case canonization, automorphism groups, and distribution-preserving reductions. |
| [Tier3_ClassicalGroupEquivalences.md](Tier3_ClassicalGroupEquivalences.md) | Problems 17–21 | $\mathrm{TI}_O=\mathrm{TI}$, $\mathrm{TI}_{\mathrm{Sp}}=\mathrm{TI}$, $\mathrm{TI}_U=\mathrm{TI}$, unified classical-group classification, and determinant-constrained equivalence for arbitrary stabilizers. |
| [Tier4_InvariantTheoryAndArithmetic.md](Tier4_InvariantTheoryAndArithmetic.md) | Problems 22–28 | Generic odd-order invariants, $\mathrm{SL}$ orbit-closure intersection, nullcone membership, complex $\mathrm{TI}\in\mathsf{AM}\cap\mathsf{coAM}$, odd-order $\mathrm{TI}$ over number fields, local-global theory, and general $\mathrm{GL}$-to-$\mathrm{SL}$ orbit splitting. |

## Highlights of New Proved Results

1. **Problem 12 — General Matrix Code Conjugacy Solved Deterministically to Density $1 - o(1)$ (`Tier2`, Theorem 12.1 & Corollaries 12.2–12.3):** Deterministic $\mathrm{poly}(n,m,\log q)$ all-target decision, witness recovery, and trivial-automorphism certification across all $0 \le m \le n^2$ and all characteristics (including characteristic 2), plus a Las Vegas poly-time canonical form on density $1 - o(1)$.
2. **Problem 28 — General $\mathrm{GL}$-to-$\mathrm{SL}$ Orbit Splitting Classified (`Tier4`, Theorems 28.1–28.3):** Canonical bijection $S\backslash(G\cdot T)\cong(K^\times)^d/\det(H)$, 6-class taxonomy, characteristic-0 Lie-trace dichotomy ($\dim_{\mathbb{C}}\mathrm{tr}(\mathrm{Der}(T))\in\{d-1,d\}$) deciding $\mathrm{GL}\cdot T = \mathrm{SL}\cdot T$ in deterministic $\mathrm{P}$, and Kannan–Bachem SNF index/membership algorithms.
3. **Problem 6 — Exponential Witness Bit-Length Lower Bound & Effective $\mathsf{PSPACE}$/$\mathsf{AM}_{\mathrm{GRH}}$ Bounds (`Tier1`, Theorems 6.2 & 6.3):** Explicit geometrically strongly rigid $n\times n\times n$ arrowhead pairs over $\mathbb{Q}$ with $3n-2$ entries in $\{1,2\}$ whose every transporter over $\overline{\mathbb{Q}}$ has entry ratio $2^{2^{n-2}}$ (binary bit-length $\ge 2^{n-3}$), ruling out explicit-matrix $\mathsf{NP}$ certificates and witness-preserving poly-time reductions $\mathrm{TI}(\mathbb{Q})\to\mathrm{GI}$; plus unconditional $\mathsf{PSPACE}$ ($2^{O(n^2)}\mathrm{poly}(b)$) and $\mathsf{AM}_{\mathrm{GRH}}$ upper bounds on the $H^1(K,\mathrm{Aut}(T))=1$ locus.
4. **Problems 8 & 9 — Odd-Order $q^{n/2}$ Bound & Balanced Bipartition Poly-Time (`Tier2`, Theorem 8.1 & Corollary 9.1):** Deterministic $q^{n/2+O(1)}\mathrm{poly}(n^d,\log q)$ all-target decision and search on density $1 - q^{-\Omega(n)}$ for every odd $d\ge 5$, and deterministic polynomial-time mean complexity for every $d\ge 4$ (even or odd) rectangular format admitting a balanced bipartition.
5. **Problem 16 — Randomized Distribution-Preserving Reduction Obstruction (`Tier2`, Theorem 16.1):** Rules out arbitrary randomized (including orbit-randomized) exact distribution-preserving reductions from $d$-TI ($d\ge 4$) to balanced $3$-TI via the arithmetic orbit-count gap.
6. **Problems 17, 19, 20, 21 — Classical-Group & Determinant-Constrained Classification (`Tier3`, Theorems 17.1, 19.1–19.3, 20.1, 21.1–21.3):** Rules out arbitrary-degree polynomial reductions to definite $O(m)$ over ordered fields; establishes $\mathrm{TI}$-hardness of $\mathrm{TI}_{\mathrm{SU}}$ over every involutive field; provides a 4-tier classical-group classification and exact complexity classification for determinant-constrained equivalence (deterministic $\mathrm{P}$ over $\mathbb{Q}$ without factoring; fixed-$q$/smooth $\mathrm{P}$, $\mathsf{BQP}$, and DDH-hardness for growing $q, d\ge 2$).
7. **Problem 25 — Bounded-Degree $\mathsf{AM}\cap\mathsf{coAM}$ & Soundness Barrier (`Tier4`, Theorems 25.1–25.2):** Places bounded-degree $\mathrm{TI}_{\mathbb{C}}^{(D)}$ in $\mathsf{AM}\cap\mathsf{coAM}$ under ERH and proves an unconditional $2^{-n/2}$ mod-$p$ soundness barrier for finite-field $\mathsf{coAM}$ protocols on integer $3$-tensors.

## 28-Problem Master Scorecard

| # | Problem | Status | Summary |
| :---: | :--- | :---: | :--- |
| **1** | Worst-case poly-time TI | **OPEN** | Published best $q^{\tilde{O}(n^{1.5})}$; conditional $q^{O(n)}$ for 3-TI. |
| **2** | $\mathrm{TI} = \mathrm{TI}_{\mathrm{SL}}$ | **OPEN** | $\mathrm{TI}\le_m^p\mathrm{TI}_{\mathrm{SL}}$ unconditional; reverse open. Universal $\mathrm{KUM}$-vanishing over $\overline{F}$ + char-0 derivation-trace collapse (Thm 2.1). |
| **3** | Worst-case $q^{o(n)}$ balanced 3-TI | **OPEN** | Marked-query search-to-decision requires $\tilde{\Theta}(q^{n-1})$ queries. |
| **4** | Avg-case $\mathrm{P}$ balanced 3-TI ($\mathrm{GL}$) | **OPEN** | Best balanced cube: $q^{n/2+3.5}\mathrm{poly}$ ($\mathsf{RP}$) on density $1-q^{-\Omega(n)}$. |
| **5** | Avg-case $\mathrm{P}$ balanced 3-TI ($\mathrm{SL}$) | **OPEN** | Solved for even $d\ge 4$, rectangular regimes, and $n=O(\log\log q)$; on rigid core, $\mathrm{GL}$-search $\implies\mathrm{SL}$-decision in det. $\mathrm{P}$. |
| **6** | TI over $\mathbb{Q}$ and number fields | **DECIDABLE; PARTIAL** | Decidable (Sarkisyan 1980 / Grunewald–Segal 1980). $2^{n-3}$ witness bit-length lower bound (Thm 6.2); $\mathsf{PSPACE}$/$\mathsf{AM}_{\mathrm{GRH}}$ on $H^1=1$ core (Thm 6.3). |
| **7** | $\mathrm{TI} \equiv_p \mathrm{GI}$ | **OPEN** | $\mathrm{GI}\le_p\text{3-TI}$ holds; witness-preserving poly-time $\mathrm{TI}(\mathbb{Q})\to\mathrm{GI}$ ruled out (Cor. 6.2b). |
| **8** | Avg-case $\mathrm{P}$ for odd $d \ge 5$ | **OPEN** ($q^{n/2}$) | Improved to deterministic $q^{n/2+O(1)}\mathrm{poly}$ on density $1-q^{-\Omega(n)}$ (Thm 8.1). |
| **9** | Avg-case $\mathrm{P}$ rectangular formats | **PARTIAL** | Phase diagram mapped; deterministic poly-time mean complexity for every balanced-bipartition $d\ge 4$ format (Cor. 9.1). |
| **10** | Avg-case $\mathrm{P}$ cubic forms | **OPEN** (fixed $q$) | $q^{o(n)}$ for growing $q$; $q^{n/2}\mathrm{poly}_q$ ($\mathsf{RP}$) / $q^{2n/3+o(n)}$ det. for fixed $q$. |
| **11** | Avg-case $\mathrm{P}$ alternating trilinear | **OPEN** (fixed $q$) | Same frontier as #10; sharp rigidity threshold $3 \le m \le \binom{n}{2}-3$. |
| **12** | Avg-case $\mathrm{P}$ matrix code conjugacy | **SOLVED** ($1-o(1)$) | Deterministic $\mathrm{poly}(n,m,\log q)$ across all $0\le m\le n^2$ and all char (incl. char 2) + LV canonical form (Thm 12.1, Cor. 12.2). |
| **13** | Poly-time canonical forms (generic 3-TI) | **OPEN** (fixed $q$) | Deterministic $q^{o(n)}$ for growing $q$; fixed $q$ open. |
| **14** | Worst-case canonization relative to TI | **OPEN** (obstructed) | Marked-query $\tilde{\Theta}(q^{n-1})$ lower bound; $\mathrm{TI}_\subseteq$ is $\mathsf{NP}$-complete. |
| **15** | Worst-case tensor automorphism groups | **OPEN** | Worst-case open; det. poly-time trivial-automorphism certification for $1-o(1)$ of matrix codes (Cor. 12.3). |
| **16** | Distribution-preserving TI reductions | **OBSTRUCTED** | Arbitrary randomized exact reductions $d$-TI ($d\ge 4$) $\to$ balanced 3-TI ruled out (Thm 16.1). |
| **17** | $\mathrm{TI}_O = \mathrm{TI}$ | **SOLVED** (non-real / indef.) | Solved over non-formally-real, char-2, and indefinite $O(p,q)$; arbitrary-degree polynomial reductions to definite $O(m)$ ruled out (Thm 17.1). |
| **18** | $\mathrm{TI}_{\mathrm{Sp}} = \mathrm{TI}$ | **SOLVED** | Solved unconditionally over every field. |
| **19** | $\mathrm{TI}_U = \mathrm{TI}$ | **SOLVED** (finite & split) | Solved for $\mathbb{F}_{q^2}/\mathbb{F}_q$ and split $U(n,n)$; $\mathrm{TI}$-hardness of $\mathrm{TI}_{\mathrm{SU}}$ over every involutive field (Thms 19.1–19.3). |
| **20** | Classical group TI classification | **PARTIAL / MAPPED** | Unified 4-tier classification (Thm 20.1). |
| **21** | Det.-constrained equiv. (arbitrary stab.) | **SOLVED** (classified) | Exact complexity classification across $\mathbb{Q}$, finite fields, and $\mathbb{C}/\mathbb{R}$ (Thms 21.1–21.3). |
| **22** | Complete invariants (generic odd-order) | **PARTIAL / OPEN** | Solved for even $d\ge 4$ and $n=O(\log\log q)$; fixed-field odd $d\ge 3$ open. |
| **23** | Poly-time $\mathrm{SL}$ orbit-closure intersection | **OPEN** | Solved for matrix tuples; general $d\ge 3$ open. |
| **24** | Poly-time tensor nullcone membership | **OPEN** | $1/\mathrm{poly}$ scaling approximation known; exact poly-time for $d\ge 3$ open. |
| **25** | Complex $\mathrm{TI} \in \mathsf{AM} \cap \mathsf{coAM}$ | **OPEN** (sharpened) | Bounded-degree $\mathrm{TI}_{\mathbb{C}}^{(D)} \in \mathsf{AM}\cap\mathsf{coAM}$ under ERH (Thm 25.1); $2^{-n/2}$ mod-$p$ soundness barrier (Thm 25.2). |
| **26** | Generic poly-time odd-order TI over $K$ | **OPEN** | Even $d\ge 4$ solved over number fields; odd $d\ge 3$ open. |
| **27** | Effective local-global theory for TI | **PARTIAL / OPEN** | Unconditional when $H^1(K,\mathrm{Aut}(T))=1$; general Brauer–Manin / Tate–Shafarevich obstructions open. |
| **28** | $\mathrm{GL}\to\mathrm{SL}$ orbit splitting (general stab.) | **SOLVED** | Complete algebraic & algorithmic classification (Thms 28.1–28.3). |
