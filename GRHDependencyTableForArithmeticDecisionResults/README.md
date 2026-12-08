# GRH dependency table for this repository's arithmetic decision and complexity results

Status: written proof, not independently audited; conditional results depend on the cited GRH statements.

Inputs, never conflated:
- **(a) DGRH-Lean**: L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026 (Lean-verified, not human-checked); covers abelian-over-Q fields by Kronecker–Weber (on paper).
- **(b) ERH-ann**: L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz, `ExtendedRiemannHypothesis.lean` (statement released without proof). Results in (b) are CONDITIONAL on that announced statement.
- **(c)** GRH for L(E,s) / automorphic L-functions / infinite-type Grössencharacters: given by neither.

The transfer lemmas used (ERH-ann ⇒ finite-order Hecke GRH and Artin zero/pole location; effective Chebotarev from ERH alone) are in the package ArtinAndHeckeGRHFromAnnouncedERH.

## Results

| Statement | Status |
|---|---|
| Table (Proof.md §2): about 45 conditional results (repository packages and cited literature) sorted into (a), (b), (b+), (c) by reading which L-functions enter each argument | PROVED classification, list complete only up to the full-text search described |
| Theorem 1: every GRH-type hypothesis found is implied by DGRH-Lean or by ERH-ann alone; the announced Artin holomorphy statement is never needed; no result depends on GRH for L(E,s) or automorphic L-functions | PROVED (for the list) |
| Corollary 2: a (b) result moves to (a) exactly when the fields involved are abelian over Q; for Koiran's HN ∈ AM, quadratic class groups and Artin/Hooley-type hypotheses the obstruction is structural (generic S_n fields, dihedral class fields, Kummer fields) | PROVED (structural reading) |
| Corollary 3: under ERH-ann, HN_C ∈ AM ⊆ Π₂^p, so tensor rank over C, submodule varieties, orbit-closure intersection and complex tensor isomorphism are in AM and not coNP-hard unless PH collapses | KNOWN-IMPLICATION, CONDITIONAL on ERH-ann |
| Exact algebraic ranks from 2-descent certificates whose only analytic input is a class-group generation test extend from positive-discriminant curves (previous totally real input) to every curve carrying such a certificate | CONDITIONAL on ERH-ann |
| Weinberger: imaginary quadratic fields with class group of exponent dividing e are finite and explicit | CONDITIONAL on DGRH-Lean only (KNOWN-IMPLICATION) |

## Known vs new

All individual implications are classical (Koiran, Bürgisser, Lagarias–Odlyzko, Bach, Buchmann, Hafner–McCurley, Hooley, Lenstra, Weinberger, Adleman–Manders–Miller, Evdokimov). New: the sorting of this repository's conditional results by the input actually used, the finding that the announced Artin holomorphy and every L(E,s)-type hypothesis are unused, the exact structural gap between the two inputs, and the extension of the rank certificates.

## Weakest step

Completeness of the full-text search; for several literature rows the hypothesis is read from secondary sources.

## Open questions

- An unconditional or DGRH-Lean-only route to HN ∈ AM for any class of instances with non-solvable component Galois groups.
- A class-group generation bound for quadratic fields using only Dirichlet L-functions (genus part is free; the odd part is the obstruction).
- An arithmetic decision problem whose GRH-conditional algorithm genuinely needs Artin holomorphy.

## Credits

L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026. L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. P. Koiran (1996); P. Bürgisser (2000); J. C. Lagarias and A. M. Odlyzko (1977); E. Bach (1990); J. Buchmann; J. Hafner and K. McCurley (1989); K. Belabas, F. Diaz y Diaz and E. Friedman (2008); J. Buchmann and V. Shoup (1996); L. Rónyai; L. Adleman and H. W. Lenstra Jr. (1986); L. Adleman, K. Manders and G. Miller (1977); G. Miller (1976); S. Evdokimov (1994); C. Hooley (1967); H. W. Lenstra Jr. (1977); P. Moree and P. Stevenhagen; P. J. Weinberger (1973); J.-P. Serre (1981); M. R. Murty, V. K. Murty and N. Saradha (1988); J. A. Grochow and Y. Qiao; Y. Shitov; P. Chatterjee and A. Tengse; Axiom's November 2026 release on ERH for totally real and CM fields (for comparison).
