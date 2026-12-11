# Unit equations with linear height bounds, and the complexity map of the Subspace route

**Status: informal, not independently audited.**

**Label:** given the 41 announced statements (Alpöge, Dec 2026; proofs not public). Statements used: 11 (`EffectiveRoth.lean`) and 13 (`EffectiveSubspace.lean`); the map table also quotes 40 (`SkolemProblem.lean`) through the companion package SkolemAndSimplePositivityTowerHeightsAndHardness. "Proved" refers to the derivations below. Rows marked unconditional need nothing announced.

## The point

The announced effective Subspace theorem (statement 13) has two features that decide the complexity of everything built on it:

- the threshold for the point height is **linear** in the arithmetic data h(L), log|D_K| and Σ_{v∈T} log Nv;
- the hyperplane that captures a large solution has height at most 4^r(r+1)^2(1 + h(L)), again **linear** in h(L).

The doubly exponential constant SB(r, R, d, t) depends only on the shape parameters r, R, d, t. In a descent on the number of terms, the output of one step enters the next step only through h(L), log|D_K| and Σ log Nv. The descent therefore composes affine maps, and the final bound is still linear in the data, with a constant that stays doubly exponential in the number of terms. Tower height does not grow with the depth of the recursion. It would grow only if a solution bound were fed back into r, R or t.

## Results

Notation: K is a number field of degree d, S a finite set of finite places, O_S^* the S-units, h the absolute logarithmic Weil height (projective for vectors), and Λ_S = log|D_K| + Σ_{v∈S} log Nv.

| # | Statement | Status |
|---|---|---|
| A | **Linear effective unit theorem.** Let m ≥ 2 and a_1, …, a_m ∈ K^* with max h(a_i) ≤ H. Every solution x ∈ (O_S^*)^m of a_1x_1 + ⋯ + a_mx_m = 0 with no vanishing proper subsum satisfies h(x_1 : ⋯ : x_m) ≤ U_m(d)·(1 + H + Λ_S). Here U_2 = 2 and, for m ≥ 3, U_m(d) ≤ 2^{(32m)^{3m+68}(d+1)^7(1+⌊log₂(d+1)⌋)^7}. The bound is linear in H, log|D_K| and Σ log Nv, and does not depend on \|S\| otherwise | PROVED from statement 13 |
| A′ | Inhomogeneous form: non-degenerate solutions of a_1x_1 + ⋯ + a_mx_m = 1 have max h(x_i) ≤ U_{m+1}(d)(1 + H + Λ_S) | PROVED from A |
| B | **m-term S-unit equations over Q, primes in the input** (decide ∃ x_i ∈ Z[1/p_1⋯p_s]^* with Σ a_ix_i = c). If a solution exists, one exists with all exponents at most 6U_{m+1}(1)·n in absolute value, where n is the input length. Hence the problem is in NP for every fixed m, in P for every fixed (m, s), and in 2-EXPTIME with m and s in the input | PROVED from A |
| C | **Linear descent principle.** A procedure that applies statement 13 k times with shape parameters bounded by (ρ, P, τ) fixed in advance, feeding each output height into the next step only through h(L), log\|D_K\| and Σ log Nv by affine maps with coefficients ≤ κ, ends with a bound (κ·SB(ρ, P, d, τ))^{O(k)}·(1 + data). If instead an output height is fed into t, each step adds one exponential | PROVED (bookkeeping) |
| D | **Good rational approximations in polynomial time.** Fix d ≥ 2 and n ≥ 0. Given an irreducible f ∈ Z[X] of degree ≤ d and an isolating interval for a real root α, the list of all reduced x/y with \|α − x/y\| < y^{−2−1/(n+1)} is finite, has at most 2·4^{n+1} + 2 + 3T(1 + log‖f‖₁) elements, and is computable in time polynomial in the bit length of f. Uniformly in d the time is quasi-polynomial, since log T = O_n(log^5 d) | PROVED from statement 11 |
| E | Goel's effective Evertse lower bound for sums of S-units (Hexagon 2612.00955, Thm 3.2) has an elementary threshold: doubly exponential in the number q of terms, singly exponential in a polynomial of d and pH/ε | PROVED modulo the proof in Goel's Appendix A.2 (opened); bookkeeping only |

## The Section VI complexity map

"Before" is what our earlier packages and the literature gave. "Now" is what follows from statements 11–13 and 40 with their explicit constants.

| Problem | Before | Now (given the 41) | Lower bound |
|---|---|---|---|
| m-term S-unit equations over Q, m ≥ 4 | decidability not known (subspace route ineffective) | NP for fixed m; P for fixed (m, s); 2-EXPTIME uniformly (Thm B) | open (see open questions) |
| a u + b v = c over Q, primes in input | NP; P for fixed s (abc route; NPCertificatesForAbcDecidableEquations) | same; Thm B recovers it via statement 13 | open |
| m-term unit equations over K | ineffective (Evertse–Schlickewei–Schmidt counts) | linear height bound, constant 2^{2^{O(m log m)}·poly(d)} (Thm A) | — |
| Thue, Thue–Mahler | NP (statement 16; IntegralPointsThueMahlerAndTwoUnknownComplexity) | NP also via statements 11/12, with constant quasi-polynomial in the degree | Thue: open |
| Good approximations to algebraic numbers | ineffective (Roth) | P for fixed (d, ε), quasi-polynomial in d (Thm D) | — |
| Skolem, order in input | decidable (statement 40) | 7-EXPTIME; zero set in 7-EXPTIME | NP-hard already for simple recurrences (companion package) |
| Skolem, fixed order | coRP (SkolemProblemAtEveryFixedOrderInCoRP) | unchanged | not NP-hard unless NP ⊆ coNP (earlier package) |
| Positivity, simple recurrences | decidable (statement 40) | 8-EXPTIME | coNP-hard (companion package) |
| Ultimate positivity, simple recurrences | decidable, unconditional (Ouaknine–Worrell, cited by name) | unchanged | — |
| Positivity, non-simple, critical order-6 shape | not decided | **still not decided by any of the 41** (AnnouncedSkolemAndPositivityStatementsConsistency) | Diophantine-approximation hard (Ouaknine–Worrell) |
| Exponential-polynomial equations with constant coefficients and linear exponents (effective Laurent), Pell tori in every fibre dimension | decidable given statement 13 (FixedBaseExponentialEquationsAndPellToriDecidability; Goel Thm 3.4) | elementary: Thm A plus Masser's bound for multiplicative relations (cited by name, not opened) | — |
| Mann data of Th(Z, +, 2^N, 3^N, 5^N) (non-degenerate solutions of linear equations in powers) | computable given statement 13 (IntegersWithAdditionAndFinitelyManyPowerSetsAreDecidable) | listable in 2-EXPTIME (Thm B with s = 3); complexity of the full theory still open | — |
| Multiple reachability, diagonalisable maps (Goel, Hexagon 2612.00955) | decidable given statement 13, complexity not analysed | its three tools are elementary (Thm A, Thm E, Laurent); a full bound needs the Section 5–6 descent checked against Thm C | — |
| MSO model checking of linear dynamical systems | decidable (LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity) | data complexity 8-EXPTIME, combined complexity non-elementary unconditionally (companion package) | non-elementary (Meyer) |

**Answer to "primitive recursive but not elementary, now elementary?".** In Section VI this class is empty. Problems reached by Baker's method (Thue, Thue–Mahler, two-term unit equations, Pell, Skolem of order ≤ 4) already had elementary bounds. Problems that need the Subspace theorem (unit equations in ≥ 3 unknowns, Skolem in general, simple positivity, Laurent, Mann data) had no computable bound at all. The 41 statements move the second group from "not known computable" straight to ELEMENTARY, with explicit tower height between 2 (unit equations) and 8 (simple positivity).

**Answer to "is anything still non-elementary?".** Yes, two kinds. (1) Logical: MSO model checking of orbits is non-elementary already for the 1 × 1 identity matrix, so no arithmetic input can help. Its arithmetic part (data complexity) is elementary. (2) Arithmetic: positivity of non-simple recurrences in the critical order-6 shape is not decided at all. Its obstruction is a Lagrange-constant question for transcendental numbers arg(λ)/2π. Effective Roth and Subspace speak only about algebraic numbers. No Subspace-route problem in our catalogue has a proven non-elementary arithmetic lower bound.

## What heights of subspaces buy

Number-of-subspaces bounds (Evertse, Evertse–Schlickewei) count the exceptional hyperplanes but cannot list them. Statement 13 bounds their heights, so they can be listed by effective Northcott. In Theorem A this is what turns the classical descent into an algorithm, and its linearity in h(L) is what keeps the algorithm elementary. The same mechanism decides "are there infinitely many solutions?" for unit equations. Infinitely many solutions exist exactly when some partition into minimal vanishing subsums has a homogeneous part that is solvable and the S-unit group has positive rank. The parts are found by Theorem B. See Proof.md §2.

## Open questions

1. Is m-term SUNIT over Q, with m in the input, NP-hard? Is it in NEXP? The witness has exponential length, but the numbers in it have doubly exponential bit length.
2. Norm-form and decomposable-form equations (Goel, Hexagon 2612.01090, cited by name, not opened): is the descent linear in the sense of Theorem C? If so they are elementary with tower height 2.
3. The digit-counting rate of EffectivePrimeFactorsAndDigitsOfConvergentsToAlgebraicNumbers is the inverse of a K-fold iterate. Is that iteration a feedback into t (non-elementary in K) or removable by Theorem C?
4. Th(Z, +, 2^N, 3^N, 5^N): is the full theory elementary?

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (statements 11, 13, 40). D. Goel, Hexagon 2612.00955 (Theorem 2.1 transcription, Theorems 3.1, 3.2, 3.4 and Appendix A, which Theorem A makes explicit and linear); D. Goel, Hexagon 2612.01090 (cited by name). W. M. Schmidt, H. P. Schlickewei, J.-H. Evertse, A. J. van der Poorten, K. Győry (unit equations, subspace theorem). D. W. Masser (multiplicative relations, cited by name). A.-M. Legendre (convergent criterion). J. Ouaknine and J. Worrell (positivity; cited by name). A. R. Meyer (non-elementary lower bound, cited by name). Earlier packages: NPCertificatesForAbcDecidableEquations, SUnitEquationsWithPrimesInTheInputComplexityWindow, IntegralPointsThueMahlerAndTwoUnknownComplexity, FixedBaseExponentialEquationsAndPellToriDecidability, IntegersWithAdditionAndFinitelyManyPowerSetsAreDecidable, AnnouncedSkolemAndPositivityStatementsConsistency, SkolemProblemAtEveryFixedOrderInCoRP, LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity, EffectivePrimeFactorsAndDigitsOfConvergentsToAlgebraicNumbers.

Proofs: [Proof.md](Proof.md).
