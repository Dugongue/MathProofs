# Four problems taken into geometry and back

Research notes for review, 13 December 2026. These are written arguments and exact computations. They have not undergone external peer review or formal verification. No claim of priority is made.

## Start with one tensor

[One integer tensor that defeats every congruence test](LocalGlobal.md) is the shortest route into the project. The same tensor has rank 327 over the integers and rationals, and 326 over the reals, all p-adic integers, every finite residue ring modulo an integer greater than one, and seven independent cyclic cubic fields. All its coefficients are in the [sparse table](SelmerTensor.csv) with zero-based indices. Missing entries are zero.

The reason is geometric. An optimal decomposition would supply a point on Selmer's cubic. Conversely such a point over a field gives an optimal decomposition there. We have an explicit rule going in each direction. Local solutions therefore coexist with a global obstruction even when a full set of 325 independent decomposable slices out of 326 has been supplied.

## Where the four problems stand

| Original question | Geometric step | Result returned |
|---|---|---|
| Can one decide whether a matrix space has a rank-one basis? What if one mode of tensor restriction must be invertible? | Put the equations on an affine chart of a linear section of the Segre variety. Span its complementary hyperplane by prescribed outer products. | [Tensor proof](Tensor.md). Over fields the decision problems are equivalent to polynomial feasibility, even at the flattening bound with a one-term gap. Over the integers, restriction with one invertible mode is undecidable for a fixed source and an affine pencil of targets. The rational undecidability corollary depends on the cited arithmetic preprint. |
| Which cyclic cubic fields give a point on Selmer's curve? | Search the double plane of line sections using norms in the Eisenstein integers. | [Selmer proof](Selmer/Selmer.md). Seven independent fields, compositum degree 2187, Jacobian rank at least 14 there. Three lines and existence were already known to van Luijk. The computation exhausts primitive line height at most one million. Infinitely many distinct fields remain unproved here. |
| Can an optimal embedding of the matrix orbit space use fewer coordinates than the symmetric matrix map? | Restrict to projective circles in the rank-one cone. Equality in a Fourier bound determines the metric on each sphere. | [Orbit proof](Orbits/Proof.md) and [products](Orbits/Products.md). Exactly \(n(n+1)/2\) real coordinates are necessary for real matrices with \(n\ge2\) columns modulo left orthogonal transformations. There are complex and quaternionic extensions, a finite obstruction and an additive formula. General attainment for arbitrary orbit spaces remains open here. |
| Does a random integer plane curve of fixed degree at least three have an integral point with probability tending to zero? | Study the lattice perpendicular to a Veronese vector, restrict the associated linear system to moving lines, then count lattice points near asymptotes at infinity. | [Curve proof](Curves.md). Section 11.5 covers every height bound with \(\log Y=o(H^{(d-1)(d-2)/2}\log H)\). Section 10 removes the bound assuming the stated truncated Vojta inequality. The unconditional all-height question remains open. |

The realization in the tensor proof works over the actual coefficient ring. Merely realizing the complex points would have lost the rational obstruction. The curve and orbit arguments use different geometric tools. Neither requires a single universal realization theorem.

## Reproducing the checks

From the extracted directory with Python 3.9 or later, without optimization, run

~~~text
python TensorChecks.py
python LocalGlobal.py
python Selmer/verify.py
~~~

The first script tests small fields, two coprime denominators and a fixed source. The second checks the explicit tensor, all seven fields and sample prime powers. Pass the optional flag `--write` to regenerate the table in the current directory. The third checks the seven arithmetic certificates on their own. For completeness of the bounded search, compile and run the separate C++17 enumeration as described in the Selmer note. The full rerun examined 48,895,169,751 pairs and returned seven hits.

The highest-value independent checks are the integral constructions in Sections 4 and 5 of the tensor note, the nearly tangent lines in Section 11.3 of the curve note, and the finite distortion constants in Section 4 of the orbit note. Reproducing a finite computation does not certify a general theorem.
