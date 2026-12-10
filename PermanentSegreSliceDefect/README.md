# Slice defects and the Segre border rank of the row permanent

Status: informal, written proof, not independently audited. The general conjecture $b_n=2^{n-1}$ remains open.

Let $P_n=\sum_{\sigma\in S_n}e_{\sigma(1)}\otimes\cdots\otimes e_{\sigma(n)}$ with one Segre factor per row, and $b_n$ its geometric Segre border rank.

| Result | Status |
|---|---|
| Prior art: $b_n=2^{n-1}$ is not proved for general $n$ (Han states the Segre case is open; known exact values $n\le6$) | survey |
| Theorem A: for a border decomposition of length $r$ with flat limit $Z_0$ and any chain of row sets growing by two, $r\ge2^{n-1}-\sum_j\varepsilon(J_j)$, where $\varepsilon(J)$ is the slice defect of $Z_0$ | proved, every characteristic |
| Corollary B: if for some three rows every slice of $P_n$ lies in the multilinear span of $Z_0$ projected to the other $n-3$ rows, then $r\ge2^{n-1}$ | proved |
| Han's staircase Young flattening read for Segre: $b_n\ge2^{\binom n2}/\rho_n$ with $2^{\binom{n-1}2}\le\rho_n\le\prod_i\binom{n-1}i$, $\rho_4=9$, reproving $b_4=8$ | proved; $n=5$ needs $\rho_5\le68$ (open) |
| Table of lower-bound techniques for $P_n$ and where each stalls | survey |

Open: show every border decomposition has an $(n-3)$-row set of zero slice defect, or that the Segre border cactus rank of $P_n$ is $2^{n-1}$; either gives the conjecture.

Credits: builds on Liu's evaluation-space method (hexagonmath.org 2611.01113, 2611.01116), Han (arXiv 2609.09141), Han–Ju–Kim (arXiv 2503.12032) and Buczyńska–Buczyński border apolarity.

See [Proof.md](Proof.md).
