# Fallout of resolution of singularities in positive and mixed characteristic

**Status: informal, for review. Written proofs, not independently audited. Every result marked PROVED-MOD-RES is
conditional on the source described below.**

## Source and what the label means

On 6 December 2026 Bhargav Bhatt and János Kollár posted a Lean 4 project, sent to them by an anonymous author, that
proves resolution of singularities and semistable reduction in positive and mixed characteristic
(https://www.math.ias.edu/~bhatt/resolutions/). They report that the code, about 4.5 million lines, compiled. The page
also carries five PDF expositions written by an LLM from the Lean code, which they do not vouch for.

We did not have the Lean code. Every statement of that project used here is taken from the PDF expositions. The four
detailed PDFs print their main theorems as conditional on internal theorems (called PF, SC, LU and F-finite variants);
only the overview PDF says the Lean closes them.

- **PROVED**: unconditional, proof written out here.
- **PROVED-MOD-RES**: proof written out here, using a named statement of the Resolution project in the form the PDFs
  give it (Lean name and PDF location cited). It is a theorem exactly when that statement is what the Lean proves.
- **CONDITIONAL**: depends on another named hypothesis.

`StatementAudit.md` lists the statements with their hypotheses and, importantly, what they do not assert: outside
characteristic 0 no regular centres (except in weak factorization), F-finite residue fields required, semistable
reduction over one-dimensional bases only, nothing for non-reduced schemes.

## Results

| Result | Status | File |
|---|---|---|
| Hypothesis (R4) of Anscombe–Dittmann–Fehm holds for every large F-finite field (Kuhlmann 2025 survey, Open Problem 14) | PROVED-MOD-RES | Decidability.md, Thm 1 |
| Denef–Schoutens for every henselian equicharacteristic DVR with arbitrary residue field, from resolution over F_p(t) alone | PROVED-MOD-RES | Decidability.md, Thm 2 |
| The Anscombe–Dittmann–Fehm axiomatization with parameters for finite imperfection degree; completions of F_q(t) decidable uniformly in the place | PROVED-MOD-RES | Decidability.md, Thm 3 |
| Kartas's Conjecture R for excellent DVRs with F-finite residue field; existential decidability of Q_p^tr, F_p((t))^tr | PROVED-MOD-RES | Decidability.md, Thm 4 |
| For p ≥ p₀(n), the n-variable fragment of (R4) for every field of characteristic p | PROVED-MOD-RES | Decidability.md, Thm 5 |
| Bilinear Diophantine systems over F_q[[t]], F_q[t]^h, F_q[[x_1..x_n]] are decidable (no resolution needed) | PROVED | Decidability.md, Thm 6 |
| Bilinear systems with r left unknowns over the field F_q((t)): decidable for r ≤ 4 | PROVED | Decidability.md, Thm 7.2(a) |
| The same for all r, and over every completion of F_q(t): the analogue of Manin's Conjecture 7.2 fails locally, while F_q(t) and F_q[t] stay undecidable | PROVED-MOD-RES | Decidability.md, Thm 7.2(b,c), Prop 8 |
| Esnault–Levine–Wittenberg in every residue characteristic: ind(X) divides χ(X, E); rationally connected varieties over Q_p^nr have index 1 for all p; hypersurface zero-cycle threshold for all p | PROVED-MOD-RES | ArithmeticGeometry.md, R1 |
| Poonen (JEMS 2009, §11): "regular" added to undecidability of rational points over global function fields | CONDITIONAL (on the Colliot-Thélène–Sansuc–Swinnerton-Dyer theorem over function fields) | ArithmeticGeometry.md, R2 |
| Regular proper snc models in all dimensions; unramified Brauer group with p-torsion via regular models; birational invariance of R-equivalence over perfect fields of characteristic p | PROVED-MOD-RES | ArithmeticGeometry.md, R3–R6 |
| Local solubility of smooth hypersurfaces over global function fields is decidable | PROVED | ArithmeticGeometry.md, R7 |
| Bittner's presentation of K₀(Var_k) and Larsen–Lunts K₀(Var_k)/(L) ≅ Z[SB] over perfect fields of characteristic p | PROVED-MOD-RES | MotivicFallout.md |
| K₀(Var_k) has nonzero nilpotents for k ⊇ F̄_p, p = 11 or p ≥ 17 (difference of two supersingular elliptic curves) | PROVED-MOD-RES | MotivicFallout.md |
| Igusa's local zeta function over F_q((t)) is rational | PROVED-MOD-RES | MotivicFallout.md |
| p-part of Kato's conjecture for projective X (Kerz–Saito Thm 8.1) | PROVED-MOD-RES | MotivicFallout.md |
| Resolution, principalization, embedded resolution and weak factorization over F_q are computable by certificate search (no complexity bound) | PROVED-MOD-RES | Effectivity.md |
| Resolution does not change integral-point problems over a Dedekind base | PROVED | Effectivity.md |

Note on Effectivity.md: it leaves computability over F_q(t) conditional on deciding regularity there. That point is
settled by spreading out: a finite-type F_q(t)-algebra is a localization of a finite-type F_q-algebra, so regularity
reduces to the Jacobian criterion over the perfect field F_q (used in Decidability.md, Thm 2, and
ArithmeticGeometry.md, Lemma R2.2). Over Z and rings of integers it remains conditional.

## What does not follow

- Anything needing a tower of blowups in smooth centres in characteristic p: Friedlander–Voevodsky integral motives,
  cdh-based results, the p-part of Geisser–Schmidt. The project gives one blowup with a possibly non-regular centre,
  or weak factorization with blowdowns interleaved.
- The open range 3 ≤ r ≤ 11 of left unknowns over Z, hypersurface étale-Brauer–Manin over Q, non-reducedness of the
  scheme of lines: untouched, with reasons recorded in each file.
- "Resolve, then decide" as a decision method; undecidability from toric weak factorization; functorial resolution
  by search.

## Open questions

- Adèles of F_q(t) with t as a constant.
- The Colliot-Thélène–Sansuc–Swinnerton-Dyer theorem over global function fields.
- A decision procedure for regularity of finite-type Z-schemes.
- An unconditional proof that the supersingular class [E₁] − [E₂] is nonzero in K₀(Var).
- Principalization with regular centres in characteristic p.
- Checking the used statements against the Lean source.

## Credits

The Resolution Lean project is by its anonymous author, hosted by Bhargav Bhatt and János Kollár. The arguments here
adapt published proofs of Anscombe–Dittmann–Fehm, Anscombe–Fehm, Denef–Schoutens, Kartas, Kuhlmann,
Esnault–Levine–Wittenberg, Poonen, Bittner, Larsen–Lunts, Igusa, Kerz–Saito and others, cited in each file.
