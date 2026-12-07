# ArithmeticalLevelsAboveHilbertTenth

**Status: written proof; internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.** Four statements were corrected; see "Audit (2026-12-07)" below.

H10 itself is Σ1-complete wherever it is undecidable in this series (package MyhillCollapseForDiophantineProblems). Its natural variants are not. This package places them exactly in the arithmetical and Ershov hierarchies: counting solutions, inclusion and equality of Diophantine sets, questions about mapping-degree sets, uniform H10 over computable fields, and the classification questions "is H10 decidable / complete for this field".

## Results

| # | Statement | Status |
|---|---|---|
| 1.0 | Davis 1972: {P : #solutions ∈ M} is undecidable for every nontrivial M | KNOWN |
| 1.1 | ≥k solutions Σ1-complete; exactly k ∈ D_2 and Π1-hard (k ≥ 1); infinitely many ∈ Π2 and Σ1-hard (so not co-c.e.); finitely many Π1-hard. Corrected: "infinitely many is not c.e." is not proved unconditionally | PROVED |
| 1.2 | Finite-fold representations ⇒ "infinitely many solutions" Π2-complete; single-fold with integer unknowns ⇒ "exactly k" D_2-complete (Corrected: single-fold over N alone does not suffice over Z). The value-set versions (projection infinite / of size k) are Π2- and D_2-complete unconditionally | CONDITIONAL / PROVED |
| 1.3 | Is "infinitely many solutions" over Z even non-c.e.? | OPEN (the level of a natural question is undetermined between Σ1-hard and Π2) |
| 1.4 | Same over Q (assuming Bhargava–Burungale, arXiv 2611.16130), O_K, Z[S⁻¹]; Π2-completeness would also need a finite-fold Diophantine definition of Z | PROVED / CONDITIONAL |
| 2.1 | Inclusion/equality of Diophantine (projected) sets Π2-complete; of zero sets Π1-complete | PROVED |
| 3.1–3.2 | Mapping-degree sets: D(M,N) = {0} Π1, finite Σ2, infinite Π2, equality Π2, cofinal Σ3, decidable Σ3, Turing complete Σ4, each complete | CONDITIONAL on uniformity (U) of the one-signed realisation theorem; upper bounds unconditional (Löh–Uschold) |
| 4.1 | Computable fields: uniform H10 Π2-complete as a set (Σ1 as a promise problem); "H10 decidable" Σ3-complete; "H10 Turing complete" Σ4-complete; existential equivalence Π2-complete (= isomorphism on the realising family); "H10 1-complete" in Σ3; Update: Σ3-complete by HilbertTenthIndexSetsAndDegreeSpectra, Thm 5.2 | PROVED (exact level of (e) by the companion package) |

## Known vs new

KNOWN: Davis's 1972 theorem, the classical index sets (Soare), Matiyasevich's single-fold exponential representations and the finite-fold problem, Löh–Uschold. New here (not found in the literature): the exact placements 1.1–1.2 and 1.4, the observation that solution counting and value counting separate exactly at the finite-fold problem, the degree-set transfer (under U), and Theorem 4.1. Theorem 4.1 uses the uniform family of HilbertTenthDegreesOfComputableFields.

## Update (later packages)

The finite-fold problem is described here as open. A 2026 preprint announces a proof that every c.e. set has a single-fold Diophantine representation over N, with a simplified proof by Cantone–Omodeo (arXiv 2611.38234); neither is checked here. If accepted, 1.2 gives: "infinitely many integer solutions" is Π2-complete, and "exactly k solutions" over N is D_2-complete; over Z the D_2 statement still needs a single-fold passage from N to Z. The consequences, the unconditional versions over polynomial rings D[T] (Miller–Shlapentokh), and the levels over other rings are in SolutionCountLevelsUnderSingleFoldRepresentations and InfinitelyManyPointsAcrossRings. Open question 1 below is answered under that hypothesis (not c.e.; Π1-hard); no unconditional Π1-hardness construction was found there (Davis-style products do not give one).

## Audit (2026-12-07)

Internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Sources read: the OpenAI single-fold preprint, Koymans–Pagano (arXiv 2412.01768, Theorems 1.1–1.2), Alpöge–Bhargava–Ho–Shnidman (arXiv 2501.18774, Theorem 1.1, Corollary 1.2), Bhargava–Burungale (arXiv 2611.16130, Theorem A, Corollary 1.2).

| Statement | Verdict | Note |
|---|---|---|
| 1.0 (Davis) | VERIFIED-MODULO-UNREAD | KNOWN; original not read |
| 1.1(a)–(c) | VERIFIED | |
| 1.1(d), hardness | VERIFIED | |
| 1.1(d), "Inf is not c.e." | GAP-OPEN | does not follow from $\Sigma_1$-hardness (which gives only "not co-c.e."); holds under finite-fold; Corrected in Proof.md |
| 1.2(a) | VERIFIED | implication from finite-fold representations of primitive recursive relations |
| 1.2(b) | GAP-REPAIRED | the hypothesis must be single-fold with integer unknowns; the claimed single-fold theorem is over $\mathbb N$ and does not supply it |
| 1.2(c), value-set $\Pi_2$ | VERIFIED | |
| 1.2(c), value-set $D_2$ | GAP-REPAIRED | the written reduction reduced the symmetric difference; corrected reduction given |
| 1.4 | GAP-REPAIRED | the gadget left the witness unknowns of the definition of $\mathbb Z$ free, so all counts were $\aleph_0$; corrected gadget given. $\mathcal O_K$ input is Koymans–Pagano Thm 1.2 (Diophantine subset); ABHS Cor. 1.2 states only a Diophantine model |
| 2.1(a), (b) | VERIFIED | |
| 3.1, 3.2 | VERIFIED as implications from (U) | (U) itself not checked; Löh–Uschold upper bound VERIFIED-MODULO-UNREAD |
| 4.1(a)–(e) | VERIFIED-MODULO [the family $K_{f(a)}$ of HilbertTenthDegreesOfComputableFields, Thm 2.2] | quantifier counts re-derived; the family is audited separately and found verified. Σ3-hardness for (e) comes from HilbertTenthIndexSetsAndDegreeSpectra Thm 5.2 (a finite-injury construction), which was not re-derived here: VERIFIED-MODULO-UNREAD |
| Remark (isomorphism $\Sigma^1_1$-complete) | VERIFIED-MODULO-UNREAD | KNOWN (Calvert) |

Classical versus new: 1.1, 2.1 and the value-set part of 1.2(c) are routine consequences of DPRM and classical index sets (FOLKLORE-LIKELY); 1.2(a) is the standard observation behind Matiyasevich's finite-fold problem (KNOWN in substance).

## Weakest step

Hypothesis (U): we did not check that the topological constructions behind the one-signed degree-set theorem (Sullivan realisation, aspherical blocks, connected sums) are algorithmic. Without (U) only the upper bounds and the uniform-membership result survive. Theorem 1.0 is cited from a secondary account of Davis's paper; the original was not read.

## Open questions

1. Is {P : P = 0 has infinitely many integer solutions} c.e.? Is it Π1-hard? Either answer is new information about finite-fold representations.
2. Is "exactly one solution" Σ1-hard without single-fold representations?
3. Exact level of {e : H10 of the computable field K_e is 1-complete} (Σ3; is it Σ3-hard?).
4. Prove (U).

## Credits

Davis; Matiyasevich; Robinson, Putnam (DPRM); Soare, Rogers (index sets); Löh–Uschold (degree sets c.e.); the realisation theorems of the earlier degree-set packages; Calvert, Friedman–Stanley (isomorphism of computable fields, cited in a remark); Bhargava–Burungale (used where stated).

Files: Proof.md.
