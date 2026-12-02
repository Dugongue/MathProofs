# The coordinate supports of Smirnov’s degeneration require twenty terms

For each rank-one term in Smirnov’s \(20\)-term degeneration of \(3\times3\) matrix multiplication, retain only the nonzero coordinate positions of its three factors. This gives twenty allowed support patterns. Discard the coefficient values and the Laurent exponents. [Smirnov, 2013, Table 6](https://www.mathnet.ru/eng/zvmmf9955)

**Theorem.** The minimum length of a degeneration using these support patterns is twenty. A candidate can reuse any pattern, and each of its factor coordinates can be an arbitrary function of the parameter, subject only to the prescribed zeros. Over every field the same exclusion holds for membership in the Zariski closure of the supported sums.

Use one-based row-major coordinates in output, left-input and right-input order. Write \(T_{ijk}\) for a tensor coordinate in that order. A required coordinate is one at the matrix-multiplication tensor. The following table lists seventeen labels, each with a required coordinate that no other pattern can contribute to.

| Label | Coordinate | Label | Coordinate |
|---:|---|---:|---|
| 1 | \(2,1,2\) | 11 | \(6,4,3\) |
| 2 | \(3,3,9\) | 12 | \(3,2,6\) |
| 3 | \(9,8,6\) | 14 | \(1,3,7\) |
| 5 | \(2,3,8\) | 15 | \(8,9,8\) |
| 6 | \(9,7,3\) | 16 | \(2,2,5\) |
| 8 | \(3,1,3\) | 17 | \(8,7,2\) |
| 9 | \(5,5,5\) | 18 | \(6,6,9\) |
| 10 | \(8,8,5\) | 19 | \(5,6,8\) |
| | | 20 | \(5,4,2\) |

The target also has the identity matrix in the slice with output coordinate 1, left coordinates \(1,2\) and right coordinates \(1,4\). Only patterns 4 and 7 contribute to the four entries of this slice. Each individual supported summand contributes a matrix of rank at most one. Since the target has rank two on the slice, at least two summands must have a label in \(\{4,7\}\), whether or not their labels are distinct.

Thus a length-\(19\) candidate must use each of the seventeen compulsory labels once and use two labels from \(\{4,7\}\). Pattern 13 is absent. Denote the individual pure tensors of patterns 3 and 12 by \(p\) and \(q\), respectively. The following eight tensor coordinates then involve only \(p\), only \(q\), or their sum.

| Source | Coordinates and notation | Values at the target |
|---|---|---|
| \(p\) | \(T_{354}=\alpha,\ T_{454}=\beta,\ T_{954}=\tau,\ T_{986}=\eta\) | \(0,1,0,1\) |
| \(q\) | \(T_{426}=\gamma,\ T_{326}=\delta\) | \(0,1\) |
| \(p+q\) | \(T_{486}=x,\ T_{386}=y\) | \(0,0\) |

The three rank-one identities
\[
\beta p_{386}=\alpha p_{486},\qquad
\gamma q_{386}=\delta q_{486},\qquad
\tau p_{486}=\beta\eta
\]
follow by swapping a coordinate between factors of the corresponding pure tensor. Consequently
\[
\beta\gamma y
=\alpha\gamma p_{486}+\beta\delta q_{486}
=\beta\delta x+(\alpha\gamma-\beta\delta)p_{486}.
\]
Multiplying by \(\tau\) and eliminating \(p_{486}\) gives the polynomial equation
\[
(\alpha\gamma-\beta\delta)\beta\eta
=\tau(\beta\gamma y-\beta\delta x).
\]
The target violates this equation since the left side is \(-1\) and the right side is zero. This excludes every remaining label choice. Equations requiring a label, the rank bound on the slice, and this last equation all define closed conditions. The argument covers parameter-dependent label choices as well, since a finite union of these closed loci is closed. The upper bound twenty is Smirnov’s identity, whose integer coefficients are checked by [check_smirnov_table6.py](check_smirnov_table6.py).

The [coordinate checker](check_smirnov_coordinates.py) verifies each finite support assertion and the target values. No Laurent exponent enters this obstruction.
