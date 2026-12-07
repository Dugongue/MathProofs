# Logical form of decidability questions

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. See "Audit (2026-12-07)" in README.md.

What kind of statement is "problem P is decidable", for the problems of this repository whose classification is
open or conditional (three-product systems H_3, integer points on plane curves through polynomial rings, smooth and
continuous germs, entire functions, mapping degree sets)? Can such a statement be unprovable, and in what way?

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | "W_e decidable" and "W_e creative" are Σ3-complete | KNOWN (Rogers, Soare) |
| Cor 2 | Table of logical forms: H_3 decidable Σ3; threshold "n* ≤ N" Π3; dichotomy for all H_n Π4; plane-curve integer points decidable Σ3; Z_{≤1} a degree set Σ3; Sun's statement and the Bhargava–Burungale definition Π2; Artin-type (H) Π2 with Σ1 instances; GRH Π1 | PROVED (quantifier counts) |
| Thm 3 | EA proves that Hilbert's tenth problem is undecidable, but T does not prove that "the equations T proves solvable" form an undecidable set, though it is the same set | PROVED |
| Thm 4 | For every Σ1-complete problem and theory T there are infinite computable families of no-instances on which the problem is trivially decidable but no algorithm is T-provably correct (on any non-empty subfamily) | PROVED |
| Lem 5 | Solvability over continuous, C^k, C^∞, C^ω, Nash functions on semialgebraic sets, their germs, entire functions and C[z] is Σ¹₁ | PROVED (coding; routine except intrinsic C^∞ on singular sets) |
| Thm 6 | "H10 over R is decidable" and "… is Σ1-complete" are Mostowski-absolute for all these rings; the hypothesis "E = {(c, e^{cz})} is Diophantine over entire functions" is Π¹₂, hence Shoenfield-absolute. None of these questions can be made independent of ZFC by forcing or inner models | PROVED |

## The strongest new statement

Every open classification question of the stock is either arithmetical of level Σ3/Π3 (Π4 for the dichotomy over all n of the H_n; corrected) or (for function rings) a
Mostowski- or Shoenfield-absolute projective statement; so set-theoretic independence (forcing, L) is excluded for all
of them, and the only possible source of unprovability is Gödel-type incompleteness. Gödel-type unprovability of
undecidability does occur naturally: for the same undecidable set, the undecidability is EA-provable under the
definition "has a solution" and T-unprovable under "T proves it has a solution".

## Known vs new

Known: Theorem 1; RH (and the same method for GRH) is Π1 (Davis–Matiyasevich–Robinson); Mostowski and Shoenfield
absoluteness; MRDP in IΔ0 + exp (Gaifman–Dimitracopoulos). New here, as far as our search went: the table for these
specific problems, Theorems 3 and 4 in this form, and the absoluteness statements for the function-ring questions.

## Audit (2026-12-07)

Internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.

| Statement | Verdict | Literature |
|---|---|---|
| Thm 1 | VERIFIED-MODULO-UNREAD [Rogers: Rec Σ3-complete; Soare: creative (= m-complete) c.e. sets Σ3-complete]; upper bounds re-derived | CLASSICAL |
| Cor 2 | VERIFIED (quantifier counts re-done). Corrected: plane-curve row "equivalent" → "at least as hard as" (the source proves one direction only) | — |
| Consequence (iii) | FALSE as written ("all open questions Σ3 or Π3"; the table contains a Π4 question). Corrected statement: every question about one problem is Σ3 or Π3; the H_n dichotomy is Π4 | — |
| Consequences (i), (ii) | VERIFIED | standard |
| Thm 3 | VERIFIED-MODULO [Gödel II; formalised MRDP] | KNOWN in spirit (Feferman 1960 on intensional dependence of provability) |
| Thm 4 | VERIFIED | FOLKLORE-LIKELY |
| Lem 5 | GAP-REPAIRED for C^k (k ≥ 1) on singular X (code ambient functions); others VERIFIED | standard reverse-mathematics codings |
| Thm 6(a) | VERIFIED-MODULO [Mostowski absoluteness] | CLASSICAL inputs |
| Thm 6(b) | VERIFIED (formula corrected: u ranges over entire functions) MODULO [Shoenfield] | CLASSICAL inputs |

## Open questions

1. Is "H10(O(C)) is undecidable" itself (not only the hypothesis E) of bounded projective complexity in a way that
   is ZFC-provably equivalent to an arithmetical statement? (It would be, if solvability over O(C) is ZFC-provably
   equivalent to a Σ1 condition.)
2. Do the intrinsic definitions of C^∞ and C^ω on singular semialgebraic sets admit the coding of Lemma 5 without
   change? (Needed only for those rings.)

## Credits

H. Rogers; R. Soare; M. Davis, Y. Matiyasevich, J. Robinson; A. Mostowski; J. Shoenfield; H. Gaifman and
C. Dimitracopoulos; K. Gödel; Z.-W. Sun; M. Bhargava and A. Burungale; H. W. Lenstra; P. Moree and P. Stevenhagen.
