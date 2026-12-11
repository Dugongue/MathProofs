# Fidelity audit: abc, Mordell and Manin items solved on Left to Solve (2026-12)

For each item we read the MathOverflow, arXiv or Wikipedia source, the statement file `statements/<id>.lean` in lefttosolve2/open-math-agents, and, where we could fetch it, the merged proof file. "Faithful" means the Lean statement says what the source asks, or what its accepted answer asserts. Each finding below comes with the short argument that supports it.

## A. Mistranslated or trivialised

**A1. mo-414431 (PR #196187).** The question asks whether a "variety attack" on abc is unconditionally known to fail. The attack uses an identity a + b − c = f·g in several variables, where f = 0 has infinitely many integral points, the radical of abc has small degree, and gcd(a, b) is bounded on f = 0. The formal statement is one-variable Mason–Stothers, and the proof is the single Mathlib call `Polynomial.abc`. The question itself already uses that theorem for the genus-0 case. **Mistranslated**: the statement does not mention varieties, integral points or integer specialisations.

What the question really asks splits as follows:
- *Affine integral points on a curve f = 0.* By Siegel's theorem, infinitely many integral points force genus 0 and at most two points at infinity. The attack then reduces to integer values along a one-variable polynomial family (one point at infinity) or along Pell-type families (two points at infinity).
- *Projective curves, where "integral points" means rational points.* Genus ≥ 2 has finitely many points (Faltings), so no attack. Genus 1 of positive rank, and higher-dimensional f, are where the attack lives. There, excluding it unconditionally is an instance of Vojta's conjecture and is open.

**A2. mo-331354 (PR #111357).** The question asks whether a special case of abc is known: triples a(P) + b(P) = c(P) at the integer points P of a curve f = 0, where a + b = c + f. The formal statement asserts that OrdinaryABC is equivalent to VarietyABC. VarietyABC quantifies over every number of variables n and every polynomial F, including F = 0. The proof takes F = 0 and A = X_0, B = X_1, C = X_0 + X_1, which makes the "special case" literally abc. **Trivialised.** The equivalence stays trivial even if F must be nonzero: add a dummy variable and take F = X_2, C = X_0 + X_1 − X_2. The intended question has f defining a curve in two variables. By Siegel it reduces to abc along integer specialisations of a fixed one-variable (or Pell-type) polynomial identity. That contains, for example, abc for values of t^n − 1, which governs the radical of t^n − 1 and is not known unconditionally. The intended special case is therefore open, and the Lean result does not touch it.

**A3. arxiv-2312.13914 (PR #207142).** The source is Santens' paper on Manin's conjecture for integral points on toric varieties. The formal statement is the parametrisation of primitive solutions of xy = z^2 as (εu^2, εv^2, uv). That fact is quoted from one worked example in Section 6.3 of the paper. **Vacuous relative to the source:** this elementary fact is classical. Its standard proof is to write x = εu^2, which forces y = εv^2 by coprimality. None of the paper's theorems is formalised.

**A4. wp-manin-conjecture (PR #168860).** The accepted refutation is the case n = d = 1, where the hypersurface is a single point. **Mistranslated.** The full analysis is in the separate package ManinLeanDisproofIsDimensionZero.

## B. Faithful, already known

**B1. mo-185349 (PR #207218, disproof).** The formal statement is the version refuted in a comment on the question (credited to J. F. Voloch): F = x^4 + y^4 − z^4 along (m, 1, m) has |F| = 1 while the height tends to infinity. Faithful to that version. The edited question, about curves with no rational points, is not stated. Known and trivial.

**B2. mo-333407 (disproof).** The statement claims that y^2 = x^5 − x (genus 2 in characteristic 3, since x^5 − x is squarefree there) has finitely many points over every finitely generated field of characteristic 3. That is false. Over the function field K of the curve itself, the generic point and its Frobenius iterates (x^{3^k}, y^{3^k}) are infinitely many distinct K-points. Faithful as a partial answer to "over which fields does Mordell hold?". This is the classical isotrivial exception (Mordell over function fields needs non-isotriviality: Manin, Grauert, Samuel). Known.

**B3. mo-106989 (PR #205541).** The statement is that abc implies Fermat–Catalan finiteness, with all six coordinates bounded. The argument: rad(x^p y^q z^r) ≤ xyz ≤ c^{1/p+1/q+1/r} ≤ c^{41/42}, so c is bounded, which bounds x, y, z, p, q, r. Faithful as an answer to one item of "what follows from abc". Folklore.

**B4. mo-450737 (PR #124051).** Schanuel's count for smooth adelic metrics implies Schanuel's count for the standard height, by squeezing the max norm between L^{2k} norms. The local volumes are 2^{n+1} (real) and π^{n+1} (complex polydisc). Faithful, conditional by design, and the argument is the standard one.

**B5. mo-215764 (PR #252969).** Weak Bombieri–Lang implies that pairs of rational points on common quadratic twists of y^2 = f(x), with deg f ≥ 6, satisfy finitely many algebraic relations. This is a conditional statement in the style of Caporaso–Harris–Mazur. "General type" is encoded through pluricanonical forms regular at every discrete valuation ring. That encoding is plausible, because every valuation has a centre on a proper model, but we have not checked it to the end. Probably faithful, known.

## C. Faithful, with a new strengthening

**C1. mo-112662 (PR #212212).** Faithful and correct. The rank hypothesis on v^2 = u^4 + k is never used beyond k ≠ 0. The separate package BivariateMasonStothersEqualityIsOneVariable classifies the equality case of bivariate Mason–Stothers and derives parts 1 and 3 in two lines.

Status: written proof, not independently audited.
