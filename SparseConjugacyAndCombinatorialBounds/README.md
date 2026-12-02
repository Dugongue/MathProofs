# Sparse conjugacy, determinant cuts, polar decoding, and matching projections

## 13. Sparse conjugacy in original coordinates

Polynomial arithmetic circuits give a sparse way to derive intertwining equations for matrix powers. In characteristic zero this yields size \(O(n^4\log^2(2n))\) for dense single-primary inputs with different nilpotence indices or a rank-discrepant power whose smaller rank is bounded. The general bound is parameterized by the smaller rank, and a separate low-rank proof works even if the rank difference vanishes in the field. The worst-case exponent for dense conjugacy remains open. [Proof](SparseConjugacy.md) · [Exact replay](check_conjugacy.py) · [Lean identities](SparsePowerGate.lean)

## 14. All optimal \(\det_5\) cut layouts

Exactly three layouts occur up to column permutation over every field. They are five copies of a singleton, five distinct singletons, and a singleton with the four pairs through that singleton. The proof determines all coefficients in each layout. The mixed-star coefficient scheme is smooth over \(\mathbb Z\), and the parametrization extends to arbitrary odd size. Some shears give full-rank bilinear factors, including rank five for \(\det_5\). The classification of all layouts in higher odd sizes remains open. [Proof](DetCuts.md) · [Exact replay](check_det_cuts.py)

## 15. Labeled ternary affine polar graph decoding

For \(M=3^d\) vertices, a polynomial-time decoder corrects fewer than \(4M/81-(14/27)\sqrt M\) incident flips per vertex. The minimum labeled distance is at least \(8M/81-(28/27)\sqrt M\). An explicit balanced reflection gives distance at most \((2/9+o(1))M\) and observations ambiguous at half that scale. With the same supplied affine chart, the sharp asymptotic distance is \((8/27+o(1))M\). The unrestricted leading constant remains open. [Proof](TernaryPolar.md) · [Exact replay](check_polar.py)

## 16. Boolean matching projections with repeated labels

The presence of a label in every source matching is sometimes an affine function of all source edge variables. That property is decidable in polynomial time. A support-polytope construction yields an exponential lower bound when every label has such a readout and excludes polynomial size when \(o(n/\log n)\) labels fail the test. A separate extension bound uses treewidth with label vertices. Hall certificates give a component-size and label-coverage tradeoff even with arbitrary repetitions. Grochow's general question remains open. [Proof](BooleanMatching.md) · [Exact replay](check_matching.py)

The main results have written proofs. Lean checked the conjugacy product-gate and reverse-intertwining identities. The exact replays check algebraic identities, the complete \(\det_5\) enumeration, ternary neighborhood counts, and labeled matching certificates.
