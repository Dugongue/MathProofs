# Ordinary tensor comparison with all dimensions growing

These manuscripts extend the deterministic fixed-slice argument over finite fields. They leave unrestricted polynomial-time decision open. All changes act on labeled modes.

* [Local centroids](LocalCentroids.md) gives a unique lifting test for independent first-order deformations. The class includes geometrically indecomposable cubes of side $8d$ over every finite field. Neither the local multiplication table nor the free module bases need to be supplied.
* [Recursive comparison](RecursiveComparison.md) combines that test with support reduction, castling and geometric direct sums. It handles repeated nonsplit summands and extension queries in binary without factoring.
* [Orbit codimension](OrbitCodimension.md) proves a polynomial bound at bounded geometric orbit codimension even for varying order. It also embeds the concise cube problem in a constant numerical format invariant.
* [Complementary formats](ComplementaryAverage.md) gives an always-correct decision algorithm of polynomial average cost for $a\times b\times(ab-k)$ with fixed $k$. Its worst-case cost can be larger.
* [Extension spectra](ExtensionSpectra.md) determines the sharp growth of minimal extension lists for geometric diagonal forms. Even these lists can be too large for explicit polynomial-time output.

## What remains

A concise balanced cube with scalar centroid and no small side need not admit any reduction here. In particular the local test needs a small residue side. The spectrum obstruction concerns explicit output and does not rule out fast decision.

The fixed-slice inputs are *Deterministic ordinary equivalence for a fixed number of slices*, *Computing the geometric component algebra without factoring*, and the projective charts in *Fixed numbers of matrix slices over every finite field*. The comparison distinguishes intrinsic filtrations from supplied flags and counts actual summands over each return field before descending a permutation of them. No priority claim is made.
