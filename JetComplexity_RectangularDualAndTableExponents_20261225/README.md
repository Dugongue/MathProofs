# Rectangular matrix multiplication: the dual certificate at η = 1/4, and the table-summation exponent

**Status:** informal written proofs, for review, not independently audited. The main question, whether Paper 3's rules can certify an inner exponent above 1/2, is still **open**. The sources are AI-generated: Paper 3 of [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/03-nof-polynomially-many-players) (Hexagon 2612.07901) and Uznański, [arXiv 2610.10494](https://arxiv.org/abs/2610.10494).

| Result | Type | Statement |
| --- | --- | --- |
| Theorem 1 | unconditional | Every solution of Paper 3's dual system (Lemma 3.2), at any η, has common slope $a(N)\ge\frac14\ln N-O(1)$ for all $N$. The $D_N$ terms cancel exactly. This gives a shorter ending for Lemma 3.2, with no subsequence or harmonic-series step. |
| Corollary 1.2 | unconditional | Any certificate at exactly $\eta=1/4$ must have $a(N)=\frac14\ln N+O(\ln\ln N)$. Supply bounds plus linear lower bounds cannot decide $\eta=1/4$. |
| Theorem 2 | unconditional | Dual solutions at η are exactly "pseudo-characters" for Paper 3's rule list with parameters $(p,p,(1-p)/\eta)$. Genuine characters give dual solutions, and Paper 3's LP agrees with Uznański's spectral bound at the endpoint. |
| Theorem 3 | meta | Over Uznański's angular constraint, the maximum of $p_1+p_2+kp_3$ is exactly $1+k+\frac1{4k}$, attained at an explicit point. So that constraint plus Strassen's spectral theorem can never give an inner exponent above $1/2$. |
| Corollary 3.1 | conditional | If Paper 3's rules admit pseudo-characters at those points, the rules (1)–(4) are capped at inner exponent $1/2$. |
| Corollary 4 | corollary of Uznański, char 0 | $\omega(1,\frac12+\varepsilon,1)=2+O(\varepsilon^2)$. The curve has a flat tangent at $1/2$. |
| Corollary 5 | corollary of Paper 3 §4 | Table summation works for $\gamma>\log_2(2(1+2/\alpha^*))$, where $\alpha^*$ is the exponent up to which polylog-overhead rectangular products exist. This gives the player thresholds $\delta<1/\log_2(4(1+2/\alpha^*))$ for NOF and $\delta<1/\log_2(8(1+2/\alpha^*))$ for oblivious BPs. |
| Theorem 6 | meta | Paper 3's §4 recursion cannot go below $\gamma=\log_2 6$, whatever rectangular algorithm it uses. Within Uznański's known output-optimal shapes, balanced selectors are optimal. |

**Open:** $\eta=1/4$ exactly; a second-order bound in positive characteristic; a table recursion below $\log_2 6$.

**Credits:** the inner exponent $1/2$ ($\alpha\ge1/2$ in characteristic 0) and the angular constraint are Uznański's (arXiv 2610.10494). The LP, the rules and the §4 recursion are by JetBrains Research, Algorithms and Complexity Theory Lab (AI-generated, AI-checked). Wolstenholme's inequality and Lotti–Romani convexity are classical.

Files: [Proof.md](Proof.md)

Authored by AI; not verified by humans.
