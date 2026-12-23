# Cross-Domain Pure Mathematics Theorems

Seven self-contained pure-mathematics theorems across algebraic isomorphism, finite-field factorization, discrete geometry, probabilistic combinatorics, analytic number theory, and mathematical logic.

All proofs are purely mathematical (no numerical computation and no formalization code). External results and conditional hypotheses are cited on a theorem-by-theorem basis.

## Contents

- [Theorems.md](Theorems.md) — Complete statements, self-contained proofs, explicit dependency tags, and scope/limitation notes for Lemma 0 and Theorems 1–7.

## Summary of Results

| # | Result | Exact Dependency Status |
| :---: | :--- | :--- |
| **1** | **Deterministic Excluded-Topological-Minor FPT, Exact $\mathrm{Aut}(A)$ Lifting, and Planar-Galois $K_t$-Obstruction for Loewy-Length 2 Algebras** | Algorithm: excluded-topological-minor GI FPT (Ye–Chu–Zhang, Thm 1) + deterministic finite-field factorization (Ye–Zhang, Thm 1) under $\mathrm{GRH}(p, \max(r, e_{\max}))$ (**GRH-unconditional** if $p \le \max(2, en^2)$). Rigid encoding (Lemma 0), $\mathrm{Aut}(A)$ exact sequence, and planar-Galois $K_{\Theta(n^{1/4})}$ obstruction: **unconditional**. |
| **2** | **All-Characteristic (Including $p = 2$) Deterministic Polynomial-Time Full 3-TI for Regular and Singular $2 \times m \times n$ Matrix Pencils over $\mathbb{F}_{p^e}$** | Ye–Zhang Thm 1 + $\mathrm{GRH}(p, \min(m, n))$; **unconditional** whenever $p \le \max(2, e\min(m, n))$ (in particular, unconditional for all $p = 2$). |
| **3** | **Fermat Two-Square Square-Torus Classification ($L^2 = 576(a^2+b^2)$), Universal Area-Deficit Quantization Gap ($\frac{1}{6\cdot 10^7}$), and Comparison-Forcing Cost Dichotomy (2 vs. 3) for $\{1,2,3\}$-Disk Packings** | **Unconditional** (modulo Ye's $\{1,2,3\}$-disk packing classification/stability and [ComparisonGeometry/Forcing.md](../ComparisonGeometry/Forcing.md) Thm 1 & Prop 3). |
| **4** | **Exact $p$-Bond Percolation Domination Asymptotics, Uniform Non-Prime-Power Noisy Covering Codes, and Chromatic–Domination Dichotomy at $p = 1/2$** | Part (1): **unconditional**. Parts (2)–(3): **unconditional** modulo Ye's asymptotic Cartesian-product domination theorem (`ADCP` Thm 1 / Cor 3) and [GenusColouringsAndTournaments/Retention.md](../GenusColouringsAndTournaments/Retention.md). |
| **5** | **Quantitative Prime-Denominator Equidistribution at $\theta = 0.1129$ on the $r = 3$ Rational-Distance Circle and the Hyperbolic Norm-1 Torus $u^2 - 2v^2 = 1$** | **Unconditional** (uses Ye's Gaussian/$\mathbb{Z}[\sqrt{2}]$ sector-prime bounds at $\theta = 0.1129$). |
| **6** | **Unbounded-Block-Dimension and Treewidth/Degree-Parameterized $\mathsf{P}$ for 3-Tensor Isomorphism, Exact $\mathrm{Aut}_{\mathrm{GL}^3}(T)$ Generation, and Deterministic FPT Monomial $d$-TI** | Conditional on Ye–Chu–Zhang Thm 1 (Las Vegas primary splitting over $\mathbb{F}_q$, or deterministic under $\mathrm{GRH}(p, n)$ via Theorem 1; Monomial $d$-TI deterministic modulo Ye–Chu–Zhang). Treewidth, degree, and $\mathrm{Aut}$ proofs: **unconditional**. |
| **7** | **First-Order Logic of Quadratic Collatz Dynamics: Unconditional Büchi Decidability, Separation from Full $(\mathbb{N}, +, <, V_2)$, and Conditional Two-Sorted Decidability** | Parts (1)–(2): **unconditional** (uses Ye's orbit classification for quadratic Collatz maps). Part (3): conditional on effective truncated Vojta (via [AdditionWithAllSimpleRecurrenceMaps](../AdditionWithAllSimpleRecurrenceMaps/)). |
