# The complexity of deciding whether a smooth hypersurface contains a line over ℂ

**Status: informal written proofs, not independently audited.**

Input: an integer form F of degree d in N + 1 variables. Question: does the hypersurface V(F) ⊂ P^N_ℂ contain a line? Over Q̄ the answer is the same, by the Nullstellensatz. The variant SMOOTH-LINE carries the promise that V(F) is smooth. We locate the problem as a function of (N, d) and of the input encoding.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | If d ≤ 2N − 3, every hypersurface of degree d in P^N contains a line, including singular ones and F = 0. So for fixed d the answer is eventually always yes. | KNOWN (classical; written out) |
| 2 | For fixed N, LINE is in P (deterministic), for dense input and for sparse input with the degree in unary. | PROVED (from Chistov–Grigoriev) |
| 3 | Dense input, N and d both part of the input: LINE is in deterministic quasi-polynomial time 2^{O(log³ I)}, where I is the input length. Hence it is not NP-hard under polynomial-time reductions unless NP ⊆ QP. | PROVED |
| 4 | Sparse construction. Take a projective scheme W ⊂ P^m given by sparse integer forms of degree ≤ 3. A randomised polynomial-time algorithm outputs a sparse integer form F of degree d = 2N + 1 in P^N, N = poly(m). With probability ≥ 1 − 2^{−j}, V(F) is smooth and every complex line of V(F) lies in W × P¹ ⊂ V(F). Then the set of complex lines of V(F) is W(ℂ), and its rational lines are W(ℚ). Whatever the coin flips, W(ℂ) injects into the lines of V(F). | PROVED (sparse, randomised form of 2612.00619 Thm 2.1) |
| 5 | SMOOTH-LINE with sparse input is NP-hard under randomised polynomial-time reductions. Counting the lines of a smooth hypersurface with finitely many lines is #P-hard under randomised parsimonious reductions. In the hard instances all lines are rational and there are finitely many. | PROVED |
| 6 | LINE with sparse input (degree in unary) is in AM, assuming ERH (Alpöge et al., statement 1), by Koiran's theorem. Unconditionally it is in PSPACE. | CONDITIONAL on ERH (statement 1, treated as proved) |
| 7 | Consequently sparse SMOOTH-LINE over ℂ lies between NP (randomised hardness) and AM, exactly the bracket known for Hilbert's Nullstellensatz. In contrast, dense input is quasi-polynomial (3) and fixed N is polynomial (2). | PROVED / CONDITIONAL as above |
| Q1 | Is sparse SMOOTH-LINE equivalent to HN under deterministic reductions? We do not derandomise the choice of a smooth member. | OPEN |
| Q2 | Our hard instances have d = 2N + 1. Hardness at d = 2N − 2, the first degree where lines are not forced, is open. Between d = 2N − 2 and d = 2N + 1 the status is not determined. | OPEN |
| Q3 | Is dense LINE in P? | OPEN |

Why the encodings differ. In the hard instances d ≈ 2N, so the dense encoding has about C(3N, N) coefficients. That is exponential in N, and the d^{O(N²)} elimination bound becomes quasi-polynomial in the input length.

## Relation to earlier work

- Hexagon 2612.00619 (D. Ganz), Thm 10.1 and Prop 9.1, give the analogous randomised parsimonious reduction from 3-CNF to *conics through two fixed rational marks*. There, extra curves are excluded exactly by prescribed jets, and only smoothness is random. For lines without marks no jet can exclude the extra lines. Row 4 instead uses a sparse perturbation space rich enough to run Ganz's rank estimate (2612.00619 §2.2) on every line, combined with an effective Bézout bound, so that Schwartz–Zippel applies.
- A literature search (arXiv and web, "complexity / NP-hard / lines on hypersurface / Fano scheme") found no complexity classification of this problem. The closest results concern points on hypersurfaces (Kopparty–Yekhanin over finite fields; Rojas over number rings).

## Credits

D. Ganz (Hexagon 2612.00619); P. Koiran, *Hilbert's Nullstellensatz is in the polynomial hierarchy*, J. Complexity 12 (1996); A. Chistov and D. Grigoriev (1984) for subexponential elimination over algebraically closed fields; J. Heintz, *Definability and fast quantifier elimination in algebraically closed fields*, TCS 24 (1983), for the Bézout inequality; J. Schwartz and R. Zippel; J. Harris, *Algebraic Geometry: A First Course*, for row 1; Alpöge et al., statement 1 (ERH).
