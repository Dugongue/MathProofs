# AbcMordellLeftToSolveFidelityAudit

**Summary.** We audited ten Left to Solve items on abc, Mordell and Manin that are marked solved but whose statements are still "being verified". Each Lean statement was checked against its source:
- **3 are mistranslated or trivialised:** mo-414431, mo-331354 and the Manin refutation;
- **1 is vacuous** relative to its source: arXiv 2312.13914;
- **5 are faithful but already known;**
- **1 is faithful and admits a new strengthening:** mo-112662.

None of the ten settles an open problem. Arguments are in Proof.md.

## Main findings

- **mo-414431:** the question is about a "variety attack" on abc. The Lean statement is one-variable Mason–Stothers, a single Mathlib call that the question already takes as known.
- **mo-331354:** the "special case of abc on a variety" is shown equivalent to abc only because the variety may be F = 0, or may involve a dummy variable. By Siegel, the intended curve case reduces to abc along one-variable polynomial families, and that case is open.
- **arxiv-2312.13914:** formalises the parametrisation of xy = z^2, taken from a worked example, instead of the paper's theorem.
- **wp-manin-conjecture:** the refutation is a point of P^1 (package ManinLeanDisproofIsDimensionZero).

## Comparison

| item | Left to Solve claim | fidelity | our result | status |
|---|---|---|---|---|
| wp-manin-conjecture (#168860) | Manin refuted | mistranslated (n = 1 allowed; infinite Gs) | refutation is dimension 0; formal statement holds for the Fermat cubic surface | separate package |
| arxiv-2312.13914 (#207142) | Manin for integral points on toric varieties | vacuous (example remark only) | classical parametrisation | known |
| mo-450737 (#124051) | smooth ⇒ standard Schanuel | faithful (conditional) | standard squeeze | known |
| mo-331354 (#111357) | abc on a variety ⇔ abc | trivialised (F = 0 allowed) | intended curve case reduces by Siegel to polynomial-value abc, which is open | open |
| mo-414431 (#196187) | abc cannot fail on a variety | mistranslated (Mason–Stothers) | question splits: Siegel / Faltings / genus-1 Vojta case open | open |
| mo-112662 (#212212) | forbidden identities (3 parts) | faithful | rank hypothesis unused; equality-case rigidity | separate package |
| mo-106989 (#205541) | abc ⇒ Fermat–Catalan | faithful | folklore | known |
| mo-215764 (#252969) | Bombieri–Lang ⇒ twist relations | probably faithful | general-type encoding not fully checked | known (conditional) |
| mo-185349 (#207218) | effective-Mordell bound refuted | faithful to the comment's version | trivial | known |
| mo-333407 | Mordell over f.g. fields of char 3 refuted | faithful (partial answer) | isotrivial exception | known |

**Status:** written proof, not independently audited. Score 3/10.

## Open questions

1. mo-331354 as intended: for a fixed bivariate identity a + b = c + f with f = 0 a curve with infinitely many integer points, are there unconditionally only finitely many triples of quality greater than 1 + ε? Siegel reduces this to integer specialisations of one-variable families.
2. mo-414431 for genus-1 curves of positive rank: can the variety attack be excluded unconditionally for one explicit identity, such as the degree-5 identity in the question?

## Credits

Left to Solve contributors: @fisherTURBOSACADO (#168860), @whiteblueman (Manin statement), @faddat (#207142, #205541), @Volkopat (#124051), @JinhyeokYun (#111357), @Interne52105110 (#196187), @AndrewG179 (#212212, mo-333407), @evnsnclr (#252969), @kent234535 (#207218), @coulterj and @yhay81 (statement credits). Sources: MathOverflow 414431, 331354, 112662, 106989, 215764, 185349, 333407, 450737; arXiv 2312.13914 (T. Santens). Mathematics: Siegel, Faltings, Vojta, Mason, Stothers, Caporaso–Harris–Mazur, Schanuel, Peyre.
