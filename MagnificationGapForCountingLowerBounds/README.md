# MagnificationGapForCountingLowerBounds

**Status: written proof, not independently audited.**

**Question.** Can the superlinear lower bound E^NP ⊄ SIZE(c·m·√log m) be pushed into hardness magnification and so reach NP ⊄ P/poly? That bound follows from the October 2026 deterministic subexponential #k-SAT algorithm ("The Exponential Time Hypothesis is False", Theorem 1.1, Theorem D.1, Corollary 1.4). This package measures the gap exactly.

## Results

| # | Statement | Status |
|---|---|---|
| M1–M4 | McKay–Murray–Williams 2019 Thm 1.4 and Lemma 3.1, Chen–Jin–Williams 2019 Thm 1.1, and the Chen–Hirahara–Oliveira–Pich–Rajgopal–Santhanam locality barrier, restated with their size thresholds. | KNOWN |
| 2.1–2.2 | **Size gap.** The counting route stops at m·(log m)^{1/2}. Magnification needs N·(log N)^{e} for every e (MMW, conclusion NP ⊄ P/poly), and at least N(log N)². Chen–Jin–Williams and Oliveira–Pich–Santhanam need N^{1+ε}. | PROVED |
| 3.1–3.3 | **Class gap.** The route certifies only its diagonal witness language in E^NP. Padding into P^NP leaves a sublinear bound, O(log N·√log log N). The NQP version is unavailable at these savings. | PROVED (3.1 describes the known argument) |
| 4.1 | For every oracle A, search-MCSP^A[s] has circuits with O(N(s log s)²) wires whose non-binary gates are arbitrary functions of fan-in s². | PROVED (unconditional, from MMW Lemma 3.1) |
| 4.2–4.3 | **The route is local.** Any counter whose cost depends only on the edge count of a tensor network, with D.1 as the example, yields lower bounds valid against such local gates. So no speed-up of D.1 that keeps its interface can deliver the MMW hypothesis. | PROVED |
| 5 | Exactly what would be needed: (1) savings beyond every polylog denominator; (2) a counter whose guarantee fails for arbitrary polylog-fan-in gates; (3) a hardness transfer from the diagonal language to a specific PH or sparse NP problem at the same input length. | Statement; closing it is OPEN |

## Known versus not found

- **Known.** The magnification theorems and the general locality barrier.
- **Not found in the literature.** Two observations:
  - the counting route through Theorem D.1 is local, so locality comes from the counter's indifference to gate type rather than from the diagonalization;
  - an explicit G-wire upper bound O(N(s log s)²) for search-MCSP^A, derived from MMW Lemma 3.1.

## Weakest step

Proposition 3.1 describes why the known argument cannot be aimed at a fixed problem; it is not a theorem about every variant. The rigorous obstruction is Corollary 4.3. It covers every variant that keeps the edge-only cost interface of Theorem D.1.

## Open questions

- Is there a counter for B2 circuits whose speed provably relies on the binary basis, so that its guarantee fails for polylog-fan-in arbitrary gates?
- Can the witness language of the algorithmic method be made 2^{n^{o(1)}}-sparse, or placed in NP?

## Credits

- D. McKay, C. Murray, R. Williams: magnification for search-MCSP.
- L. Chen, C. Jin, R. Williams: sparse NP magnification.
- I. Oliveira, R. Santhanam, J. Pich: magnification.
- L. Chen, S. Hirahara, I. Oliveira, J. Pich, N. Rajgopal, R. Santhanam: the locality barrier.
- R. Williams: the algorithmic method.
- C. Murray, R. Williams: NQP lower bounds.
- OpenAI: Theorem 1.1, Corollary 1.4, Theorem D.1.
