# One integer tensor that defeats every congruence test for its rank

This combines the [rank construction](Tensor.md) with the [seven cubic fields](Selmer/Selmer.md). The argument is unconditional. It uses Selmer's classical local-global counterexample and does not use a conjecture about decidability.

**Result.** There is an explicitly specified \(19\times19\times326\) integer tensor \(T\) of flattening rank 326, supplied with 325 rank-one slices and one rank-two slice, with these tensor ranks.

| Coefficients | Rank |
|---|---:|
| \(\mathbb Z,\mathbb Q\) | 327 |
| \(\mathbb R\), every \(\mathbb Q_p\), every \(\mathbb Z_p\) | 326 |
| \(\mathbb Z/m\mathbb Z\) for every \(m\ge2\) | 326 |
| Each of the seven jointly linearly disjoint cyclic cubic fields in the companion note | 326 |

More generally, over **every field** \(k\) the rank is 326 exactly when the projective equation \(3x^3+4y^3+5z^3=0\) has a \(k\)-point. Here the rank over a ring counts decompositions into pure tensors over that ring. The flattening contains a split set of 326 columns over the integers.

## Specification and proof

Use the six variables \(x,y,z,a,b,c\), in this order. Use these five equations with the factor order displayed.
\[
 x x-a=0,\qquad y y-b=0,\qquad z z-c=0,\qquad
 3a x+4b y+5c z=0,\qquad y z-y-z+1=0.
\]
The final equation is \((y-1)(z-1)=0\). It implements two affine charts in one system. A point in either chart is a nonzero projective solution. Conversely in characteristic other than 3, a projective solution cannot have both \(y,z\) zero, so one may scale to a chart. In characteristic 3 one can always take \((0,1,1)\).

Apply §2 of the tensor note, with the six tie equations first. Take the free edge units in order \(E_{i0},E_{0i}\) for increasing \(i\), then the slack units in row-major order, then the products \(P_{ij}\) in row-major order, then \(D\). The indices on each side are the distinguished coordinate, the unit, the six variables and the eleven slacks. There are
\[
 1+2\cdot6+(1+6+11)^2-11=326
\]
slices. Theorem A proves the assertion for fields.

Selmer proved that the curve has no rational point but is everywhere locally soluble. See [Selmer, Acta Mathematica 85 (1951)](https://doi.org/10.1007/BF02395746) and [van Luijk, introduction](https://pub.math.leidenuniv.nl/~luijkrmvan/cubics/cubics.pdf). A rational decomposition of length 326 is therefore impossible, and so is an integral one. The explicit decomposition of \(D\) gives the integral upper bound 327. The seven fields supply projective points by the displayed cubic cuts in the companion note.

For the integral local claim, scale a \(p\)-adic point to primitive coordinates in \(\mathbb Z_p\). If both \(y,z\) were divisible by \(p\), then \(x\) would be a unit and \(p^3\mid 3x^3\), which is impossible even at 3. Thus \(y\) or \(z\) is a unit and the normalization works integrally. The solution replaces \(D\) by a single outer product via an invertible triangular basis change over \(\mathbb Z_p\). Reducing modulo any prime power and combining the factors by the Chinese remainder theorem gives decompositions of length 326 modulo every \(m\ge2\). Reduction to any residue field supplies the lower bound for these rings and for \(\mathbb Z_p\).

Thus even a compatible family of optimal decompositions at every prime, accompanied by a real optimal decomposition, can miss one unit of rational rank. The same example gives a split matrix lattice that has a basis of outer products everywhere locally and fails even to be spanned by them over \(\mathbb Q\). Its rank-one hyperplane has an explicit integral basis throughout.

## Reproduction

Run `python LocalGlobal.py` for exact checks or add `--write` to produce the integer tensor in sparse coordinate form. The script checks the 325 products and the split flattening, constructs and verifies the seven solutions by arithmetic in cubic quotient algebras, and tests small prime powers. The proof for all moduli uses local solubility and reduction, independently of the finite tests.
