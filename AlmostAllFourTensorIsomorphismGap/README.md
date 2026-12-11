# Almost-all 4-tensor isomorphism: a quantified gap at order four

Status: informal, not independently audited. This is an audit note. The gap computation and the uniformity lemma are proved unconditionally.

## The claim audited

Li, Li, Qiao, Tao and Wang (arXiv 2604.00591, Theorem 1.3) give a randomised poly(n, q) algorithm for 4-tensor isomorphism of n×n×n×n tensors over a fixed F_q. It succeeds on a 1/poly(q) fraction of first inputs; the analysis uses flattening corank exactly 3. Their Problem 1.7 asks for a 1/O(q) fraction.

D. Ganz, Hexagon 2612.00981, §10.4, Theorem II.4 claims much more. For every even order d ≥ 4 it claims a deterministic polynomial-time algorithm on an invariant source class of density 1 − o(1), with witness search and exact transporter counting. The written argument is a proof sketch with two branches:
- an invertible branch, which applies when the balanced flattening F is invertible;
- a singular branch, which applies when F has small corank and uses kernel covectors.

For d = 4 the singular branch is deferred to a "d = 4 singular-cut projection" that is never defined.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Anchor equivariance in the invertible branch: C = contraction of T with F^{−T} over modes 2 and 4 lies in End(V₁⊗V₃) and transforms by conjugation by g₁⊗g₃. Moreover Tr_{V₃}C = Tr_{V₁}C = n·I identically, so first-order partial traces carry no information and the squares in E_i = Tr(C²) are necessary. In characteristic 2, tr(C²) = (tr C)². | verified |
| 2 | **Gap.** At d = 4 the singular branch needs both kernel covectors, reshaped to n×n, to be invertible. Given corank 1 the two kernel lines are independent and uniform, so this holds with probability → φ(q)², where φ(q) = ∏_{i≥1}(1−q^{−i}). The corank-1 probability tends to φ(q)q^{−1}/(1−q^{−1})². Hence the sources reached by neither branch as written have density ≥ φ(q)q^{−1}(1−φ(q)²)/(1−q^{−1})² + o(1). This is about 0.53 for q = 2, about 0.29 for q = 3, and about 2/q² for large q: bounded away from 0 for every fixed q. | proved |
| 3 | **Partial repair lemma.** In the corank-1 case with both kernel reshapings invertible, identify V₂ ≅ V₁* and V₄ ≅ V₃*. Then T becomes Z ∈ End(V₁⊗V₃), uniform over the matrices with Tr_{V₁}Z = 0 and Tr_{V₃}Z = 0, conditioned on an event of probability ≥ φ(q). The anchor E = Tr_{V₃}(Z²) is within total variation q^{−(n−2)n(n−1)+n²}/φ(q) of uniform: on M_n(F_q) for q odd, and on the trace-zero matrices for q even. | proved |
| 4 | QZ machinery does not close the gap. Transport under all four GL(V_i) is degree 4, outside QZ Thm 8.10; QZ Prop 7.11 explicitly does not assert degree-r transport. Flattening to a 3-tensor gives q^{O(n²)}, which is the brute-force order. | observation |
| 5 | Minor: the certified-stabiliser failure exponent dn² − n^d − 1 is too optimistic. A nonscalar tuple such as (diag(λ,1,…,1), I, I, I) fixes a subspace of codimension n^{d−1}. The correct union bound q^{dn²−n^{d−1}} is still o(1) for d ≥ 4. Witness extraction in step 3 requires roots of possibly large order in F_{q^e}, and the sketch does not justify doing this deterministically. The decision part can avoid it via characters. | proved / flagged |

**Verdict.** At d = 4, Theorem II.4 is unverified, and the written argument does not reach density 1 − o(1). For d ≥ 6 the reshapings are n × n^{d/2−1} and the singular-branch condition holds with probability 1 − o(1). There the remaining unverified core is the near-uniformity of the invertible-branch anchors. The best rigorous order-4 average-case result remains LLQTW Theorem 1.3.

Observation. The invertible branch alone covers density φ(q) ≥ 1/4. A rigorous version of that branch alone would therefore answer LLQTW Problem 1.7. Lemma 3 shows that the Fourier mechanism of the sketch works, with a stronger bound q^{−Ω(n³)}, in the corank-1 sub-branch where the conditioning is linear. What is missing is a second equivariant that, together with E, generates M_n.

## Prior art

LLQTW 2604.00591 (Theorem 1.3, Problems 1.5–1.8, §4). Hexagon 2612.00981 (D. Ganz), §10.4. The kernel-uniformity argument and the rank-counting formula are those of LLQTW §4.2.

## Open questions

1. Prove the invertible branch: does the pair (Tr_{V₃}(C²), Tr_{V₃}(C³)) generate M_n(F_q) with probability 1 − o(1) when F is uniform in GL_{n²}(q)?
2. Is 4-TI over F_q decidable in q^{O(n)} in the worst case? This is degree-4 quotient tensor-module transport.

## Credits

T. Li, Y. Li, Y. Qiao, D. Tao, Y. Wang; D. Ganz (Hexagon 2612.00981); Y. Qiao and C. Zhang (manuscript, for the degree bounds).
