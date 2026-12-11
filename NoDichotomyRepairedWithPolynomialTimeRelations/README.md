# No dichotomy for bounded existential problems: a gap and its repair

The package NoDichotomyForBoundedExistentialProblems (4bd2f9a) claims that "every bounded existential problem BEX(M, D) over a structure with polynomially coded device is in P or NP-complete" is equivalent to P = NP. Its setting requires the atomic relations of M to be decidable in polynomial time. Pushing the world ¬(P = NP) through that proof shows that the witness structure M_A does not meet this requirement: its unary relation U = 1W ∪ 0A is decidable in polynomial time only if A ∈ P, and the proof applies it to a Ladner set A ∉ P. The same defect affects the graph-isomorphism example and the small-slice theorem. We replace the unary predicate by one polynomial-time binary relation that carries the NP witness, prove the universality lemma again for it, and recover the equivalence with P = NP. The repaired proof relativizes, which gives a twin equivalence with the canonical-form theorem of D. Ganz, Hexagon 2612.00981, in every oracle world, and a relativization barrier for both.

A *hypoworld* below means a hypothesis world: an open hypothesis H together with everything already proved.

## Worlds used
- H = (P = NP) and ¬H, pushed through 4bd2f9a (Theorem B) and through Hexagon 2612.00981 (invariants versus canonical forms).
- Oracle worlds: P^O = NP^O (Baker–Gill–Solovay oracle O = a PSPACE-complete set) and P^O ≠ NP^O (Baker–Gill–Solovay).
- Pair world: (dichotomy for BEX) ∧ ¬(polynomial-time canonical forms for complete invariants), and its mirror.

## Results

| # | Statement | Type | Status | Score |
|---|---|---|---|---|
| 0 | **Gap.** In 4bd2f9a, the structures M_A (Theorem A applied to A ∉ P, used in Theorem B), M_GI (Theorem E) and M_U (Theorem C) have an atomic relation that is not polynomial-time decidable unless A ∈ P, GI ∈ P, resp. U ∈ P (which the proofs exclude). So Theorems B, C, E are not proved in the stated setting | audit | PROVED (the defect) | 5 |
| 1 | **Universality, repaired.** For every A ∈ NP there is a structure M_V with one binary relation R ∈ P (and equality), with the length device, such that A ≤_m BEX(M_V, D) ≤_m A^∧ | A (unconditional) | PROVED | 4.5 |
| 2 | **Dichotomy ⇔ P = NP, repaired.** "Every BEX(M, D) with polynomial-time relations and polynomially coded device is in P or NP-complete" holds iff P = NP | C | PROVED (Ladner, Turing form) | 5 |
| 3 | **Graph isomorphism, repaired.** There is a structure with one polynomial-time binary relation whose bounded existential problem is ≡_m GI | A | PROVED | 4 |
| 4 | **Small slices (Theorem C of 4bd2f9a).** The structure (ℕ; S, 0, U) with U ∉ P is outside the setting; the claim "dichotomy fails already for slices of size N + 1" is not proved there | audit | OPEN (downgraded) | – |
| 5 | **Relativized twins.** For every oracle O: BEX dichotomy^O ⇔ P^O = NP^O ⇔ every P^O-computable complete invariant has a P^O-computable canonical form | C | PROVED (with Hexagon 2612.00981, which holds relative to every oracle) | 3.5 |
| 6 | **Barrier.** Neither the BEX dichotomy nor its negation, nor the canonical-form statement nor its negation, has a relativizing proof | A | PROVED (Baker–Gill–Solovay + 5) | 3 |
| 7 | Pair world (dichotomy) ∧ (some complete invariant without canonical form) is inconsistent; so is its mirror | B | PROVED (from 2 and 2612.00981) | 3 |

Status of the package: **written proof, not independently audited.**

## What changes in the earlier package
- Theorem A of 4bd2f9a ("for every language A") is correct as a statement about structures whose relations may be oracle sets, but in the polynomially coded setting every BEX problem lies in NP, so universality can only be, and now is, for A ∈ NP.
- Theorems B and E stand again, with the structure of Result 1 in place of M_A.
- Theorem C needs a different construction; we leave it open (question 1).

## Open questions
1. Small slices: is there, under P ≠ NP (or under the hypothesis H_EE of 4bd2f9a), a structure with **polynomial-time** relations, |M_N| ≤ poly(N), whose BEX problem is NP-intermediate?
2. Can universality be achieved with a structure whose relations are in AC⁰ or are graphs of unary functions (an algebra)?
3. Does every Turing degree of a conjunction-closed NP set occur as BEX of a structure with a single polynomial-time **unary** relation plus a fixed finite algebraic skeleton?

## Credits
R. E. Ladner (intermediate degrees, J. ACM 1975); T. Baker, J. Gill, R. Solovay (relativizations, SIAM J. Comput. 1975); L. Fortnow and J. A. Grochow (canonical-form question); D. Ganz, Hexagon 2612.00981 (invariants versus canonical forms). The original package 4bd2f9a supplies the unification lemma idea reused here.
