# HilbertTenthIndexSetsAndDegreeSpectra

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.** Standalone paper: [Paper.md](Paper.md).

Hilbert's tenth problem over a computable field K, H10(K) (integer coefficients, no parameters), is computably enumerable. This paper determines which degrees it can have and how hard it is to recognise them from an index.

## Main results

| # | Statement | Verdict |
|---|---|---|
| A | The Turing (and tt) degrees of H10 over computable fields are exactly the c.e. degrees; the 1-degrees are exactly those of PB(A), A c.e., order-isomorphic to the c.e. ptt-degrees; all are realised by algebraic extensions of F_p (pseudo-finite) and by algebraic PAC fields of characteristic 0 | VERIFIED-MODULO [Lang–Weil with explicit constant; Fried–Jarden Cor. 12.2.3, Thm 11.2.3, Cor. 11.2.5] |
| B | Index sets over all computable fields: uniform H10 Π⁰₂-complete; "H10 decidable" Σ⁰₃-complete; "H10 1-complete" Σ⁰₃-complete (new); "H10 Turing complete" Σ⁰₄-complete; existential equivalence Π⁰₂-complete | VERIFIED-MODULO [Soare XII: REC Σ⁰₃-complete, COMP Σ⁰₄-complete] |
| C | Post's problem for H10; no Diophantine model of Z, even with parameters, for algebraic fields with incomplete H10; a computable pseudo-finite field with H10 computably isomorphic to H10(Z), all fragments decidable, and no first-order interpretation of Z with parameters | VERIFIED-MODULO [simplicity of pseudo-finite fields; Shelah] |

## What is known and what is new

The ingredients are classical (Myhill, Post, Friedberg–Muchnik, Lang–Weil, Ax, Fried–Jarden, Chatzidakis–van den Dries–Macintyre, Soare's index-set computations). Jarden–Shlapentokh construct decidable recursive e-free PAC algebraic fields; our fields go the other way. We did not find Theorems A, B or Corollary C(c) in the literature we read; parts may be folklore. The Σ⁰₃-completeness of "1-complete" was left open in the source this paper is extracted from and is proved here by a finite-injury argument (positive truth-table conditions are monotone).

## Open problems

A computable bounded PAC field of characteristic 0 with 1-complete H10; the decidable-or-complete dichotomy for finitely generated rings; a natural computable field of intermediate H10 degree; the levels of "tt-complete" and "≡_T X" for fixed incomplete X.

## Credits

J. Ax; M. Fried and M. Jarden; S. Lang and A. Weil; A. Cafure and G. Matera; Z. Chatzidakis, L. van den Dries, A. Macintyre; E. Hrushovski; S. Shelah; J. Myhill; E. Post; R. Friedberg and A. Muchnik; R. Soare; M. Jarden and A. Shlapentokh; K. Eisenträger, R. Miller, J. Park, A. Shlapentokh; J. Denef.
