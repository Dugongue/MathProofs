# Hilbert's tenth problem over finitely generated rings and fields: the complete picture

**Status: written proof, not independently audited.** "Assuming BB" means assuming Bhargava–Burungale (arXiv 2611.16130): Z is Diophantine in Q.

This package assembles, from the actual statements in the literature, the strongest form of "H10 is undecidable for every infinite finitely generated ring". It also lists exactly which finitely generated fields remain open, and separates two conventions: coefficients from the ring versus integer coefficients only. Proofs are in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | For every infinite finitely generated commutative ring R, H10(R) (coefficients in R) is **1-complete**, hence computably isomorphic to H10(Z). | Undecidability KNOWN (Koymans–Pagano; Eisenträger's reduction; also Alpöge–Bhargava–Ho–Shnidman, Zywina). 1-completeness PROVED here from cited inputs |
| 1.3 | In an infinite finitely generated domain of dimension 1, "x ≠ 0" is Diophantine: x ≠ 0 ⟺ ∃y,u,v xy = (au − 1)(bv − 1) for suitable comaximal non-units a, b. | PROVED (elementary) |
| 2.1 | Finitely generated fields, with coefficients: H10 is undecidable in all positive-characteristic cases and in all characteristic-0 cases of transcendence degree ≥ 1. **The only open finitely generated fields are the number fields** (all of them unconditionally; all except Q assuming BB). | KNOWN, assembled (Pheidas, Videla, Shlapentokh, Eisenträger, Eisenträger–Shlapentokh, Daans; Denef, Moret-Bailly, Eisenträger); 1-completeness VERIFIED-MODULO the cited proofs giving positive-existential models |
| 3.1(a) | Integer coefficients only: for a finitely generated domain with fraction field a number field, H10_Z(R) is 1-complete. Proof by a rigid-root lemma: a root of the parameter's minimal polynomial whose existential type contains that of the parameter comes from an automorphism of R. | PROVED |
| 3.1(c) | Integer coefficients only, characteristic p: H10_Z(F_p[t]) = H10(F_p) is **decidable**, while H10(F_p[t]) with coefficients is 1-complete. The same holds for any finitely generated ring that retracts onto a finite subfield. | PROVED (elementary) |
| 4.1 | No-intermediate-degrees conjecture: true with coefficients for all commutative finitely generated rings, and for all finitely generated fields except number fields ≠ Q (and Q unconditionally). Fragment level: one-unknown and linear fragments decidable, some bounded fragment 1-complete, intermediate shapes open (already over Z). | PROVED parts / OPEN rest |
| 4.x | Non-commutative: 1-complete when module-finite over an infinite center, and for F_p⟨x,y⟩. Finitely generated but not finitely presented rings can have non-c.e. H10, so the conjecture must be restricted to finitely presented rings. | PROVED (remarks) |

## Known versus new

Known: Koymans–Pagano (arXiv 2412.01768, Thms 1.1, 1.2; expository arXiv 2602.04468), Alpöge–Bhargava–Ho–Shnidman (arXiv 2501.18774), Zywina (arXiv 2505.16960), Eisenträger's thesis (reduction to maximal orders), Mazur–Rubin (conditional), Pheidas (1987: multiplication from + and |_p; 1991: F_q(t)), Videla, Shlapentokh, Eisenträger, Eisenträger–Shlapentokh (arXiv 1306.2669), Daans (arXiv 2509.02290), Denef, Moret-Bailly, Eisenträger (arXiv math/0610132), Kim–Roush and Robinson (valuation rings Diophantine), Artin–Tate, Bergman.

Not found stated: 1-completeness for all infinite finitely generated rings (the sources state undecidability); the parameter-free Theorem 3.1; the exact open list in the form "with coefficients, only number fields remain".

## Weakest step

Theorem 1.1 in characteristic p, and Theorem 2.1(a), (b) as 1-completeness statements: we rely on secondary descriptions (Daans §5) of the cited proofs as positive-existential interpretations of (N, +, |_p), or of Z. Undecidability itself is as stated in the sources.

## Open questions

1. Parameter-free H10 of Z[x, y]/(x² + y² + 1), and in general of characteristic-0 finitely generated rings of positive transcendence degree without a retraction onto a ring of algebraic numbers.
2. Parameter-free H10 of the coordinate ring of an affine curve over F_p without F_p-points (the ring analogue of Daans' question for F_p(t)).
3. Number fields other than Q (and Q unconditionally).
4. The fragment dichotomy at intermediate shapes.

## Credits

P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman; D. Zywina; K. Eisenträger; B. Mazur and K. Rubin; T. Pheidas; C. Videla; A. Shlapentokh; N. Daans; J. Denef; L. Moret-Bailly; K. H. Kim and F. Roush; J. Robinson; B. Poonen (survey notes); M. Artin and J. Tate; G. Bergman; J. Myhill; M. Bhargava and A. Burungale (where stated).
