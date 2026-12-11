# Left to Solve solved items crossed with our work (December 2026)

We read the Lean statements of 34 items marked solved or proof-accepted on Left to Solve that touch our lines: Hilbert's tenth problem and decidability, logic, Manin and abc, and algebraic complexity. We checked each statement against its source and derived new results where we could.

**Status:** written proofs, not independently audited. The Hilbert's tenth problem cluster was only partly covered.

**Main findings**

- The Lean-accepted disproof of Manin's conjecture is a mistranslation. Its counterexample has dimension 0, and the encoding is weak enough that it holds even for the Fermat cubic surface.
- The Waring rank of the 3×3 determinant is 18: the Lean statement is faithful and the result is real. We give a human proof of it.
- The border rank of 3×3 matrix multiplication is still open, in {17, …, 20}. The Lean entry formalizes only the known bounds.
- Several logic items are vacuous or weakened. One of them uses an ω-rule that excludes PA.

**Packages**

- [AbcMordellLeftToSolveFidelityAudit](../AbcMordellLeftToSolveFidelityAudit/) — Of ten Left to Solve abc/Mordell/Manin items marked solved, three are mistranslated or trivialised, one is vacuous, five are known and one is faithful; none settles an open problem.
- [AlgebraicComplexityLeftToSolveFidelityAudit](../AlgebraicComplexityLeftToSolveFidelityAudit/) — Audit of eight Left to Solve algebraic-complexity items: the 3x3 matrix-multiplication border-rank entry only formalizes the known 17 to 20 bounds (value still open), several items are weakened or vacuous, and two are faithful real results.
- [BivariateMasonStothersEqualityIsOneVariable](../BivariateMasonStothersEqualityIsOneVariable/) — Equality deg rad(abc) = deg + 1 for coprime a + b = c in K[x,y] forces a, b, c to be polynomials in one linear form, answering two of the forbidden identities of MathOverflow 112662 unconditionally.
- [DecidablePlusExpansionNotFinitelyAxiomatizableOverInduction](../DecidablePlusExpansionNotFinitelyAxiomatizableOverInduction/) — (ℕ; +, {2^{k!}}) is decidable but not finitely axiomatizable over induction, a short proof of the Lean-accepted negative answer to MathOverflow 452326 Q1, plus why Q2 needs nonstandard models.
- [HilbertSystemDecidabilityIsSigma3Complete](HilbertSystemDecidabilityIsSigma3Complete/) — Deciding whether a finite Hilbert system has a decidable derivability problem is Σ⁰₃-complete, sharpening a Lean-accepted disproof for MathOverflow 225204.
- [LogicAuditCountableProvabilitySystemsAreFinite](../LogicAuditCountableProvabilitySystemsAreFinite/) — Fidelity audit of eight Left to Solve logic and Busy Beaver results: one vacuous, one vacuous for intended instances (its omega-rule makes countable provability systems finite), three weakened, three faithful.
- [ManinLeanDisproofIsDimensionZero](../ManinLeanDisproofIsDimensionZero/) — The Lean-accepted refutation of Manin's conjecture on Left to Solve uses a single point of P^1; with dimension >= 1 the same encoding holds for the Fermat cubic surface by deleting points one at a time.
- [PermanentOfTheInverseCongruencesModTwentyFour](../PermanentOfTheInverseCongruencesModTwentyFour/) — Audit and proofs for the Lean-settled MathOverflow 513259 congruences: per(B) ≡ 1 mod 4 for every even-diagonal symmetric B of odd determinant, the reduction of the mod-24 law, and a conjectured mod-8 generalization (diagonal ≡ 0 mod 4).
- [VidelaCharTwoLemmaFailsButUndecidabilityStands](../VidelaCharTwoLemmaFailsButUndecidabilityStands/) — The Lean-accepted counterexample to Videla's Lemma 2.1 (MathOverflow 303716, PR #215855) is faithful but already in the question; we describe what the four equations actually define and why H10 for F(t) in characteristic 2 is unaffected.
- [WaringRankOfTheThreeByThreeDeterminantIsEighteen](../WaringRankOfTheThreeByThreeDeterminantIsEighteen/) — The 3×3 determinant is a sum of 18 cubes and no fewer: a human proof of the Lean-checked Left to Solve result, so det₃ has rank above border rank (18 > 17) and is harder than perm₃ (≤ 16).

Credits: the Left to Solve contributors named in each package, the MathOverflow askers, and the authors cited there.
