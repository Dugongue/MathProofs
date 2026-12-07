# UniformVersusFixedShapeHilbertTenth

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.** Standalone paper: [Paper.md](Paper.md).

Can Hilbert's tenth problem be undecidable, even Σ⁰₁-complete, while every fixed-shape fragment (bounded number of unknowns and degree) is decidable? What governs the fragments? This paper answers both over PAC fields and gives counterexamples to the expected dichotomies.

## Main results

| # | Statement | Verdict |
|---|---|---|
| 2.1 | Over every commutative ring, each fragment H10_{v,d} is many-one equivalent to one generic template | VERIFIED |
| 3.2, 3.3 | PAC fields of characteristic 0: Root_{≤dv} ≤_m H10_{v,d} ≤_m Root_{≤B(v,d)}; fragments depend only on bounded Galois quotients; non-uniform undecidability iff bounded root sets are decidable but not uniformly | VERIFIED-MODULO [effective Bezout bounds, Heintz] |
| 3.4 | A linked Diophantine model of Z (algebraic parameters) forces a Σ⁰₁-hard fragment | VERIFIED-MODULO [DPRM] |
| 4.3 | A computable PAC field with 1-complete H10 (computably isomorphic to H10(Z)) and every fragment decidable; no linked model of Z; unbounded | VERIFIED-MODULO [Pop: Q^tr(√−1) is PAC] |
| 5.1, 5.2 | Galois-type uniformity of radicands; realisation of bounded root data by computable PAC fields (with the corrected hypothesis: computable range of the coding injection) | VERIFIED |
| 6.1 | A pseudo-finite field with a Σ⁰₁-hard fragment and no interpretation of Z | VERIFIED-MODULO [Ax, Chebotarev, simplicity of pseudo-finite fields] |
| 6.2 | K_Y[T]: 1-complete H10, linked model of Z, fragment (1 unknown, degree 2) of intermediate degree | VERIFIED-MODULO [Miller–Shlapentokh Thm 4.3, read] |

## What is known and what is new

Known: Fried–Jarden (H10 of PAC fields relative to roots), Pop, Ax, Chebotarev, Kummer theory, Chatzidakis, Miller–Shlapentokh / Denef, DPRM and Sun. Compared with Jarden–Shlapentokh, On decidable algebraic fields (arXiv 1502.03885): no overlap with Lemma 5.1 or Theorem 5.2. Not found in the literature we read: the template equivalence over all rings, the bounded-Galois invariant, the non-uniformity criterion, Theorems 4.3, 5.2, 6.2.

The fine-grained extension (which sequences of fragment degrees occur) is the package FragmentDegreeSequencesOfComputablePACFields.

## Credits

M. Fried and M. Jarden; F. Pop; J. Ax; N. Chebotarev; Z. Chatzidakis; L. van den Dries, A. Macintyre; E. Hrushovski; S. Shelah; J. Heintz; J. Denef; R. Miller and A. Shlapentokh; M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich; Z.-W. Sun; J. P. Jones; R. Friedberg and A. Muchnik; C. L. Siegel; F. Grunewald and D. Segal.
