# The Bombieri–Lang union form holds for every surface except K3 and Enriques surfaces without genus-one pencils

**Status: written proof, not independently audited.**

## Summary

ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971). This makes the witness varieties of such definitions the natural test cases for two conjectures on rational points:
- the Hindry–Silverman union form of Bombieri–Lang (BL-union): if X(K) is dense, the images of K-points of abelian varieties under rational maps are dense;
- Mazur's topology conjecture.

Earlier packages proved BL-union only for curves, unirational varieties and ℙ^m × A. They confined surface counterexamples to four types: (R) geometrically rational, (E) ruled over an elliptic curve, (K0) K3/Enriques/bielliptic, and (K1) properly elliptic. The one-map and finite-union forms of BL-union are false over every K.

This package settles BL-union for all surfaces except one residual class. For Mazur's conjecture, it removes the bielliptic surfaces and the smooth conic bundles over elliptic curves.

## Main theorems

**Theorem A (BL-union for surfaces).** Let S be a smooth projective surface over a number field K with S(K) Zariski dense. Then BL-union holds for S, unless S is a K3 or Enriques surface with no genus-one fibration defined over K. For Enriques surfaces, BL-union follows from BL-union for finitely many K3 twists of the canonical double cover.

The theorem covers:
- every geometrically rational surface, including non-K-rational ones and del Pezzo surfaces of degree 1 and 2, via anticanonical genus-one curves through the points;
- every surface ruled over an elliptic curve, degenerate fibres included;
- every properly elliptic surface, via the Iitaka fibration;
- abelian and bielliptic surfaces;
- K3 and Enriques surfaces with a genus-one pencil over K.

**Theorem B (Mazur).** Mazur's conjecture holds at every archimedean place for:
- (i) bielliptic surfaces. The maximal abelian cover is canonical, it descends, and Chevalley–Weil applies.
- (ii) smooth conic bundles over elliptic curves. The Brauer class evaluates as an affine homomorphism on E(K), so the soluble fibres form a coset of a finite-index subgroup.

For Enriques surfaces, Mazur follows from Mazur for their K3 twists.

**Corollary (confinement).** A surface counterexample to BL-union is a K3 or Enriques surface without a genus-one pencil over K. A surface counterexample to Mazur is of type:
- (R);
- (E°), ruled over E with degenerate fibres;
- K3 (Enriques only through a K3 twist);
- (K1).

## What changed

- **DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined (de6068c):**
  - its open question 2 (BL-union for K3 and elliptic surfaces) is answered for elliptic surfaces and for K3 surfaces with a genus-one pencil over K;
  - types (R), (E), (K1) and bielliptic are removed from the BL-union list;
  - bielliptic surfaces and smooth (E) are removed from the Mazur list.
- **AbelianImagesAndDiophantineIntegersOverEveryNumberField (9ebee44):** the union form, open in general, now has only one residual surface class.

## Open questions

1. BL-union for K3 surfaces with dense points and no genus-one fibration over K.
2. Mazur for (R), (E°), K3 and (K1).
3. BL-union for threefolds.

## Credits

M. Hindry and J. Silverman; J. Koenigsmann; B. Mazur; V. A. Iskovskikh; Yu. I. Manin; J. Kollár; L. Bieberbach; C. Chevalley and A. Weil; L. Alpöge et al. (statement 25); M. Bhargava and A. Burungale. Files: [Proof.md](Proof.md).
