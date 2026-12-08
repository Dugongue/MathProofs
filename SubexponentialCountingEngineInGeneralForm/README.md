# SubexponentialCountingEngineInGeneralForm

This package extracts the counting engine behind OpenAI's *The Exponential Time Hypothesis is False* (Oct 2026) and states it in its most general form, with the dependence on every parameter. It also proves that the √log n saving is the best each of the paper's two algorithmic frameworks can achieve as specified.

**Status: written proof, not independently audited.** Informal mathematics. The results of the ETH paper are used as hypotheses and named each time.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Sum-product engine (Prop. 3.4 + Lemma 4.7): Z = Σ_x Π_f Φ_f(x_{I_f}) for arbitrary polynomial factors over a Q-algebra, in 2^{O((n+d)(log log n)²/√log n)}. Here d is the product degree in incidence variables; scopes and incidences are polylogarithmic | KNOWN (paper); d-dependence made explicit |
| 2 | Tensor engine (Thm. D.1) ⇒ any #CSP with arbitrary constraints, total length L, counted in 2^{O(L/√log L)}. Polynomial degree is irrelevant. One symmetric or threshold gate on top is free | KNOWN in substance (paper §D.2; k-CNF clause-length form already in the literature) |
| 3 | F₂ systems with m ≤ Bn equations, degree ≤ k, scope ≤ w: effective size s = O(kn·log(Bw+2)), time 2^{O(s/√log s)}. Subexponential iff k·log(Bw) = o(√log n) | PROVED from the paper's Lemmas 6.1, 6.2, D.2 and Thm. D.1; this parametrised form not found in the literature |
| 4 | Exact sources: k (sparsification exponent, degree in d, 2^k monomials, arity), m (only log log n after compression), √log n (square root of the logarithm of a polynomial-size interpolation grid) | exposition with exact references |
| 5 | Method limit for §§2–5: the routine as specified costs ≥ 2^{Ω(min(n, d(log log n)^{3/2}/√log n))}; the paper attains d(log log n)²/√log n | PROVED for the routine as specified |
| 6 | Method limit for App. D: on κ-crossing networks (for example expanders), the root call enumerates ≥ 2^{Ω(s/√log s)} tuples, so Thm. D.1 is tight for its own algorithm | PROVED for the algorithm as specified |
| 7 | Comparison with Lokshtanov–Paturi–Tamaki–Williams–Yu, Björklund–Kaski–Williams and Dinur. The new engine wins (n(1−o(1)) saving, exact deterministic counting) iff the system is sparse, near-linear in size and of degree o(√log n). The polynomial method wins for dense systems, n^{1+ε} equations, or degree ≥ √log n | exposition |
| 8 | Interface rule: the engine beats 2ⁿ iff the effective size is ≤ c₀·n√log n. Threshold gates of large fan-in break this rule; for AND∘THR the engine is weaker than known 0-1 ILP algorithms | consequence |

## Known vs new

- Statements 1 and 2 are the paper's theorems, reworded. The k-CNF clause-length form of statement 2 already appears in the counting theorem quoted by Wu–Wang (arXiv 2611.02560). Wu–Wang also use an extension-ring form of Thm. D.1.
- Statements 3, 5 and 6 were not found in the literature. Dias–Lima (arXiv 2611.00517) give different limits: constants, and a treewidth cost model for the clause-product scheme. They do not give a √log n limit for either framework.

## Weakest step

Statements 5 and 6 are limits for the paper's algorithms as written.
- Statement 5 uses the paper's accounting of measurement rows: zero rows are enumerated. A rank-aware implementation could escape the bound on the auxiliary dimension only by taking superpolynomially many auxiliary coordinates. Whether that keeps the realised measurements few is open.
- Statement 6 assumes a constant fraction of crossing edges and the precision of the paper's Lemma D.5.

Neither statement is a lower bound for the counting problem itself.

## Open questions

1. Close the √(log log n) gap in statement 5, or show that a rank-aware version of §4 with superpolynomial auxiliary dimension beats √log n.
2. Is there any interpolation framework with a grid of superpolynomial size that keeps polynomial-size local data? This is what any saving beyond √log n would need.
3. Find an encoding of a fan-in-n threshold gate into the tensor engine using o(n√log n) wires. None is known; the obvious ones cost n^{10/9} or n log n.

## Credits

- OpenAI (the ETH paper).
- D. Lokshtanov, R. Paturi, S. Tamaki, R. Williams, H. Yu.
- A. Björklund, P. Kaski, R. Williams.
- I. Dinur.
- M. Wu, M. Wang.
- F. Dias, Y. Lima.
- R. Impagliazzo, S. Lovett, R. Paturi, S. Schneider.
- R. Beigel, J. Tarui.
- R. Ash.

[Proof](Proof.md)
