# AlgebraicMatroidLineSchemeBoundary

**Status:** written proof, not independently audited. No AI-generated input is relied upon.

Recognition of algebraic matroids is undecidable when the characteristic is a fixed prime or left
unspecified, and decidable in characteristic zero (Boege–Yashfe). A companion result in this series
shows line-schemes of point-degree `≤ 2` are realisable over every infinite field in linear time,
with the first hardness appearing exactly at point-degree `3` (first concurrence). This note
reconciles the two: we prove the point-degree-`≤ 2` island is realisable over **every field in all
characteristics simultaneously** with prime-field-rational coordinates, so its realisation space is
a nonempty rational variety over the prime field and can carry **no** characteristic-dependent
phenomenon. Therefore the characteristic-sensitive undecidable core of algebraic-matroid recognition
lies strictly above point-degree `2`; point-degree `3` (the first concurrence, a `det = 0` equation,
the von Staudt coordinatization threshold) is the exact floor. On the island linear and algebraic
realisability coincide; the gap between them opens only above it.

See `Proof.md`.

## Credits / inputs
- **arXiv:2607.14907**, Tobias Boege, Geva Yashfe, *Recognition of algebraic matroids is undecidable*
  — characteristic-sensitivity (decidable in char 0; undecidable char `p` / unspecified), reduction
  from Diophantine solvability over `𝔽_p(x)` (Pheidas/Videla), via the Group/Field Configuration
  Theorem. Cited as input.
- A companion line-scheme recognition dichotomy in this project (point-degree `≤ 2` polynomial
  island over infinite fields; hardness threshold at point-degree `3`). Cited as the island input;
  the characteristic-uniform strengthening and the matroid reconciliation are proved here.
- von Staudt's algebra of throws; Lindström's results on algebraic matroids of rank `≤ 3`; classical
  projective geometry.

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
