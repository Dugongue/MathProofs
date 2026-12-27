# Safe extensions and hidden tori in tensor orientation

These five research notes address fixed-sign comparison over the ternary field. An ordinary comparison first decides existence. If every source automorphism acts with positive determinant on the designated vertex, one must still read the common sign of all comparisons. A product of vertex signs can be represented by their direct sum.

## Results

* [One safe extension](sixteen-arithmetic.md) proves that a single prime chosen from the ambient vertex bound preserves the entire prescribed ground-field determinant relation and recovers it by corrected norms. The counting argument works over every finite field. It replaces the earlier majority over prime degrees.
* [Open comparison families](sixteen-geometry.md) recovers the complete rational sign set by factoring a single Jacobian minor for separable open orbits with connected stabilizer, or with the stated component hypotheses after an ordinary comparison. The algorithm has bounded error. Open projections still give valid equations on coupled problems.
* [Matching split tori](sixteen-algebra.md) shows why choosing compatible maximal split tori preserves all signs. A test in given coordinates and a one-sided version can make the result effective.
* [Finding hidden weight spaces](sixteen-cartans.md) constructs compatible decompositions for smooth stabilizers whose identity component is a torus times split general and special linear factors of degrees prime to three. Successive scalar quotients separate weights even when their differentials coincide. For logarithmic weight multiplicities the entire sign set reduces to ordinary TI in expected polynomial time.
* [Matching rational tori](sixteen-reductive.md) treats fixed signs for smooth stabilizers with reductive identity component. Expected polynomial cost holds for logarithmic maximal weight multiplicity and boundedly many Frobenius orbits of simple root components. The proof samples Lie centralizers and needs no supplied root data.

## Remaining problem

The safe prime removes the field-size obstruction without computing any transporter. It does not by itself answer a signed query. The geometric and torus methods address different cases. In particular a large vertex with trivial stabilizer satisfies the fixed-sign promise, while the torus decomposition then consists of one block. Outside open or otherwise tractable families the present methods give no polynomial bound in this case. Neither the unrestricted fixed-sign reduction nor the unrestricted special-linear reduction follows.
