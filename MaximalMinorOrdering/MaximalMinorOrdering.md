# When can maximal minors occur in any prescribed absolute order?

Let \(1\le r\le n\). Every strict ordering of the absolute maximal minors of a real \(r\times n\) matrix is realizable if and only if \(\min(r,n-r)\le 1\) or \((r,n)=(2,4)\).

This answers and sharpens the maximal-minor case of [Radulichnus's MathOverflow question](https://mathoverflow.net/questions/409070/can-the-absolute-value-of-fixed-sized-minors-be-arbitrarily-ordered). The [first Left to Solve disproof](https://github.com/lefttosolve2/open-math-agents/pull/50359) and [second disproof](https://github.com/lefttosolve2/open-math-agents/pull/50383) independently use Plücker sign inequalities in the \(2\times 5\) case. The obstruction below gives a specific order and the proof also determines the exact boundary for maximal minors. [Farber and Postnikov](https://arxiv.org/abs/1502.01434) study order restrictions for minors in the positive Grassmannian.

## All orders occur for two rows and four columns

Write \(p_{ij}\) for the signed minor in columns \(i<j\), with column indices \(0,1,2,3\). Its Plücker relation is
\[
p_{01}p_{23}-p_{02}p_{13}+p_{03}p_{12}=0.
\]
Assign the five magnitudes below the highest rank any increasing distinct values in \([1,1.1]\). Each pair of complementary labels occurs in one of the three products in the displayed relation. Set the highest magnitude to the sum of the two products not containing it divided by its partner magnitude. The resulting value is at least \(2/1.1>1.1\), and its product is the sum of the others. The signs of the six coordinates can then be chosen so the displayed signed relation holds. Explicitly, when the winning product is \(01\cdot23\), negate \(p_{03}\). When it is \(02\cdot13\), keep all signs positive. When it is \(03\cdot12\), negate \(p_{01}\).

Every signed assignment with this relation and \(p_{01}\ne0\) is realized by the columns
\[
(1,0),\qquad (0,p_{01}),\qquad
(-p_{12}/p_{01},p_{02}),\qquad (-p_{13}/p_{01},p_{03}).
\]
The first five coordinates follow by taking the corresponding determinants. The last coordinate is forced by the displayed relation.

## An obstruction for two rows and five columns

Write \(P_{ij}=|p_{ij}|\), with the same determinant convention. Prescribe the strictly increasing order
\[
P_{23}<P_{01}<P_{03}<P_{04}<P_{12}
<P_{13}<P_{14}<P_{34}<P_{24}<P_{02}.
\]
For \(i<j\) in \(\{1,3,4\}\), the order makes \(P_{02}P_{ij}\) strictly larger than each of \(P_{0i}P_{2j}\) and \(P_{0j}P_{2i}\). Here \(P_{ji}=P_{ij}\). The comparison follows by pairing the larger and smaller factors separately. The signed Plücker identity is
\[
p_{02}p_{ij}=p_{0i}p_{2j}-p_{0j}p_{2i}.
\]
If two reals \(x,y\) have the same weak sign then \(|x-y|\le\max(|x|,|y|)\). Thus the identity and the strict inequalities force \((p_{0i}p_{2j})(p_{0j}p_{2i})<0\). The three real numbers \(p_{0i}p_{2i}\) for \(i\in\{1,3,4\}\) would consequently be pairwise of opposite sign, a contradiction.

## Other ranks and column counts

For \(r=1\), assign the coordinates directly. For \(r=n\), there is one minor. For \(r=n-1\), the maximal minors are the coordinates, up to the usual cofactor signs, of a nonzero vector normal to the row space. Choose that vector with positive coordinates strictly respecting the desired order and take an orthonormal basis of its orthogonal complement as the rows. The resulting absolute minors equal the normalized coordinates.

For \(r\ge2\) and \(n-r\ge3\), choose \(r-2\) fixed columns and five additional columns. Extend the forbidden \(2\times5\) order to an order on all maximal minors by imposing it on these ten minors and ordering the others arbitrarily. If the fixed columns are dependent, all ten minors vanish. If they are independent, pass to the quotient of \(\mathbb R^r\) by their span and choose coordinates in the resulting two-dimensional space. The ten maximal minors equal, up to sign and one nonzero common factor, the corresponding minors of the five quotient columns. Their forbidden order gives a contradiction.

If \(n-r=2\) and \(r\ge3\), an alleged realization has full row rank, since a strict ordering of at least two minors prevents all of them from vanishing. Pass from its row space to the orthogonal complement. The exterior product for an orthonormal basis of the complement is the Hodge dual of that for an oriented orthonormal basis of the row space, up to a global sign. Hence complementary minors have equal absolute values up to a common positive scale. The question becomes the two-row question with \(n\ge5\), for which the five-column obstruction applies.
