# Exponential unit systems are NP-complete over every ring of S-integers, given the announced Subspace theorem

**Status: informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used: 13 (EffectiveSubspace), crossed with the unit-equation fragment ELE of rank-two matrix completion (ExponentialUnitEquationsInsideRankTwoCompletion; UnitEquationsAndTheSkolemProblem). No earlier crossover with the announced statements touched this fragment. The derivations are proved. Theorem 2 is unconditional.

## Setting

ELE(O): finite systems in unknowns ε_i ranging over the unit group O^× of a ring of S-integers O, with multiplicative constraints ε_iε_j = ε_k and ε_i = κ (κ a named unit), and linear equations Σ c_kε_{i_k} = c_0 with c_k ∈ O. ELE_{≤m} bounds each linear equation to m terms, the constant counting as a term. The fragment sits inside rank-two completion COMPL_2(O). Before this package, ELE(O) was decidable at unit rank ≤ 1 (gap lemma). At unit rank ≥ 2 it contained three-unknown S-unit equations, with no decision procedure known.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Upper bound.** For every fixed ring of S-integers O and every m, ELE_{≤m}(O) ∈ NP. Over ℚ this holds even with the primes of S in the input (O = ℤ[1/p_1⋯p_s]). With unbounded equation length, ELE(O) is decidable in time 2^{2^{O(n log n)}}. A single equation without multiplicative constraints is in P for fixed O and m | proved from 13 |
| 2 | **Hardness.** For every integral domain O of characteristic 0, ELE_{≤4}(O) is NP-hard: ε_x² = 1 makes Boolean variables ±1, and ε_x + ε_y + ε_z = −1 says "exactly one true" | proved, unconditional |
| 2.1 | Hence, given 13, ELE_{≤m}(O) is **NP-complete for every ring of S-integers and every m ≥ 4**. Unconditionally so when O^× is finite | proved |
| 2.2 | Rank-two completion COMPL_2(O) is NP-hard over every ring of S-integers (via the known embedding ELE ≤ COMPL_2) | proved, unconditional |

## How the statement is used

The certificate is a partition of every linear equation into minimal vanishing subsums, together with the ratios inside each block (or the values, in the block carrying the constant). Theorem A, the linear unit theorem derived from statement 13, bounds the heights of these ratios linearly in the input. So they have polynomially many digits, and what remains is a linear system over ℤ (exponents) and over ℤ/w (torsion), solved by Hermite normal form. Without statement 13 the ratios of a non-degenerate block of ≥ 3 unknowns have no known computable bound at unit rank ≥ 2. The linearity, not mere effectivity, is what gives NP rather than a tower.

## What changes in earlier maps

- ExponentialUnitEquationsInsideRankTwoCompletion, open questions 1 and 3: ELE(O) is decidable for every O, and ELE(ℤ[1/p]) is NP-complete. In its Corollary D table, the rank ≥ 2 obstruction (three-unknown S-unit equations) disappears given 13. COMPL_2(O) itself stays open, and its open part is the interaction of units with the SL_2-type product gates, as at unit rank 1.
- UnitEquationsAndTheSkolemProblem: both "open" corners of its table become effective given 13. The cell (4 terms, rank ≥ 2) is NP-complete for systems and P for single equations. The cell (5 terms, rank 1), Skolem at order 5, is P (FixedOrderSkolemIsInPolynomialTimeUnderAnnouncedSubspace). What separates the two problems after the announcement is complexity, not effectivity: systems sharing unknowns are NP-complete already at four terms, while one recurrence of fixed order is in P.

## Prior art

ELE and its embedding into COMPL_2 come from the earlier packages named above. The NP-hardness gadget is a standard 1-in-3 encoding. We did not check whether NP-hardness of rank-two completion over these rings was already recorded. Hermite and Smith normal forms in polynomial time: Kannan–Bachem (cited by name).

## Open questions

1. ELE_{≤3}(O): decidable unconditionally (Baker–Győry, by the earlier package). Is it in P? The hardness gadget needs four terms.
2. Is ELE(O) with unbounded equation length in NEXP? The obstacle is that the certified ratios have doubly exponential height, through the constant of statement 13 in the number of terms.
3. Does COMPL_2(ℤ[1/6]) become decidable given 13 plus a treatment of the product gates?

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (EffectiveSubspace.lean). Dirichlet, Chevalley, Hasse (S-unit theorem). T. J. Schaefer (1-in-3-SAT). R. Kannan and A. Bachem (Hermite normal form). Baker, Győry (two-unknown S-unit equations).
