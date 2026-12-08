# Diophantine sets whose essential total space is a curve are in P

Status: **written proof, not independently audited.**

For a Diophantine representation U(x, ȳ) = 0, let the essential total space E_U be the Zariski closure of all integer solutions (x, ȳ).

| # | Statement | Status |
|---|---|---|
| 1 | If dim E_U ≤ 1, the represented set is in P (non-uniformly: the algorithm's constants may not be computable from U) | PROVED (uses Siegel's theorem, KNOWN) |
| 2 | Every representation of a set not in P (undecidable sets, EXP-complete sets) has dim E_U ≥ 2 | PROVED |
| 3 | If the set is not in P, E_U has a component of dimension ≥ 2 that is not of log general type, is weakly special and has dense integral points. In two unknowns: if every surface component of {U = 0} is of log general type, the set is in P | PROVED from the announced Lang–Vojta statement (December 2026, full proof not yet public) |
| 4 | Every representation of an NP-complete set has dim E_U ≥ 2 | CONDITIONAL on P ≠ NP (open) |
| – | Some NP-complete set has a representation with dim E_U = 2 | OPEN |

Known versus new: Siegel's theorem and its precise form over Z (curves with infinitely many integral points are A¹ or real-quadratic norm tori; Poulakis 2003, Alvanos 2009) are classical. The polynomial-time membership argument and the corollaries were not found in the literature.

Weakest step: the reduction of integral points on a norm-one torus to finitely many cosets of a unit group through bounded denominators (case (β) of Theorem 1).

Open questions:
1. Exactly which 2-dimensional essential total spaces (A², Pell-type surfaces, …) can carry an NP-complete set?
2. Can the non-uniformity be removed under the announced effective statements?

Credits: C. L. Siegel; D. Poulakis; P. Alvanos; M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich. The announced Lang–Vojta statement is due to L. Alpöge.
