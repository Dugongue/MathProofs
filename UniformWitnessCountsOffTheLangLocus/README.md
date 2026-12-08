# Uniform witness counts off the Lang locus

Status: **written proof, not independently audited.**

For a Diophantine representation U(x, ȳ) = 0 of degree d in m unknowns, what do the uniform Bombieri–Lang and Mordell statements announced in December 2026 (full proofs not yet public) say about the witnesses of each fibre?

| # | Statement | Status |
|---|---|---|
| 1 | For every x, the rational points of the fibre lying outside the Lang locus (the union of subvarieties dominating no general-type variety) number at most ack 23 (max(m,d,1)+1). The bound is uniform in x and independent of any Mordell–Weil rank. | PROVED from announced UniformBombieriLang.Lang |
| 2 | Positive-dimensional components of the closure of the integral points lie in the Lang locus | PROVED from announced statements |
| 3 | The witness count of every fibre equals the count on the Lang locus up to an additive O(1); parity is not determined | PROVED from announced statements |
| 4 | Two unknowns: integer points on genus ≥ 2 components of a fibre are at most B₂(d) in number and have O(n) bits | PROVED from announced MordellPlaneCurves and UniformMordellCountSharp |
| 5 | Closing up over the x-line: the generic fibre can be of general type and non-isotrivial while the witness pairs are Zariski dense (b² = a⁵ + a² + x) | PROVED (elementary) |
| – | The announced effective Bombieri–Lang height bound is Ackermannian in the input length, so it gives no polynomial witness bound in dimension ≥ 2 | observation |

Known versus new: that Bombieri–Lang implies uniform bounds for curves is classical (Caporaso–Harris–Mazur 1997; Abramovich; Pacelli). Gelfond's factor-height inequality and resultant bounds are classical. The application to witness sets of Diophantine representations, and Theorem 4 and Proposition 5, were not found in the literature.

Weakest step: the reading of the quantifiers of the announced uniform Lang statement (rational points over Q, coefficients of the variety in Q̄), and constants that were not made explicit in the height bounds of Theorem 4.

Open questions:
1. Is the Lang locus of a fibre Zariski closed, and can it be computed?
2. In two unknowns, is the set of x having a witness on a genus ≥ 2 component decidable in polynomial time?
3. Is the value set of b² − a⁵ − a² in P?

Credits: L. Caporaso, J. Harris, B. Mazur; D. Abramovich; P. Pacelli; A. O. Gelfond. The announced statements are due to L. Alpöge (December 2026).
