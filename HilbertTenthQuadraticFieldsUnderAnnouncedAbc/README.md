# HilbertTenthQuadraticFieldsUnderAnnouncedAbc

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

Pasten and Vidaux (arXiv 2611.24748, November 2026) proved that the abc conjecture over a quadratic field K implies
that Z is Diophantine in K, using the Diophantine definition of Z in Q of Bhargava–Burungale. The announced explicit
abc inequality over all number fields of L. Alpöge and coauthor (December 2026, Lean statements without proofs)
contains abc over every number field. This package checks that the announced statement is exactly the input Pasten and
Vidaux need, and records the resulting conditional landscape for Hilbert's tenth problem over number fields and
finitely generated fields.

## Results

| # | Statement | Status |
|---|---|---|
| 0.1 | The announced `SharpInequalityAllDegrees` (AbcInequalityFields.lean) is, for each fixed K, Vojta's conjecture for P¹ with truncated counting function and divisor [0]+[1]+[∞] (the abc conjecture over K) with explicit constants | PROVED (reading of the Lean statement) |
| 1.2 | For every quadratic field K: Z is Diophantine in K, and H10(K) is 1-complete (computably isomorphic to the halting set) | CONDITIONAL on AbcInequalityFields.lean (d = 2) and assuming Bhargava–Burungale; via Pasten–Vidaux and Zywina |
| 2.1 | The same for every number field K admitting an elliptic curve E/Q with 0 < rank E(Q) = rank E(K), and for all subfields of such K | CONDITIONAL, same statement at d = [K : Q], assuming Bhargava–Burungale |
| 2.2 | The same for infinitely many cyclic fields of degree ℓ^n, for every n and a set of primes ℓ of positive density | CONDITIONAL, as 2.1, with the Mazur–Rubin Diophantine stability theorem (cited) |
| 2.3 | Diophantine subsets of K that are Diophantine over a finite extension L are Diophantine over K | PROVED (Weil restriction; classical) |
| 3.1 | H10(F(V)) is Σ₁-complete for finitely generated fields F(V) of characteristic 0 such that V has a smooth point over a real quadratic field (or over an imaginary quadratic F′ with V(F′) dense) | CONDITIONAL on the announced statement and Bhargava–Burungale, combined with the repository package HilbertTenthResidueCores |
| 4 | Not reached: degree ≥ 3 fields with no known rank-stable curve over Q; infinite algebraic extensions such as Q^ab; uniformity of the definition in K | OPEN (exact obstruction stated in the proof) |

## Known versus new

Known: Pasten–Vidaux's theorem (abc over K plus a rank-stable curve over Q gives Z Diophantine in K); Zywina's rank
stability for quadratic fields; Mazur–Rubin Diophantine stability; Myhill's theorem; descent of Diophantine sets.
New here: the verification that the announced Lean statement supplies abc over every number field in exactly the form
needed (no ramification weights, no error term in the counting function), the resulting conditional list, and the
combination with the repository's finitely-generated-field reductions. The new content is bookkeeping; the
mathematics is Pasten–Vidaux's.

Reverse direction: only the ineffective content of the announced inequality is used. No project result is in tension:
the repository's open item "number fields other than Q" becomes conditional for quadratic fields, and these fields
join the Diophantine class of Z.

## Weakest step

The unaudited inputs: the Pasten–Vidaux preprint and the Bhargava–Burungale definition of Z in Q (both 2026). The
Belyi-map step from abc to Vojta's inequality for a general divisor on P¹ is classical and was not re-derived.

## Open questions

1. Number fields of degree ≥ 3 without a rank-stable elliptic curve over Q (for example, fields where every curve over
   Q of positive rank gains rank): is Z Diophantine there under abc?
2. A Pheidas-type predicate over number fields with property (Ph1) for elements of a subfield, which would let
   rank-stable curves over intermediate fields be used.
3. Is the Diophantine definition of Z in a quadratic field computable from the field, given the explicit announced
   constants?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityFields).
H. Pasten and X. Vidaux (arXiv 2611.24748); M. Bhargava and A. Burungale (arXiv 2611.16130); E. Glazer; D. Zywina
(arXiv 2505.16960); B. Mazur and K. Rubin; N. Elkies; A. Granville; P. Vojta; T. Pheidas; P. Koymans and C. Pagano;
L. Alpöge, M. Bhargava, W. Ho and A. Shnidman; J. Myhill; Y. Matiyasevich, M. Davis, H. Putnam, J. Robinson.

Proofs: [Proof.md](Proof.md).
