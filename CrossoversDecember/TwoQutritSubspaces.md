# The 192 nonextendible three-dimensional subspaces for two qutrits

Use the [order-one-half entropy comparison](SignEntropyRank.md) and the [largest-subspace characterization](SignEntropyRigidity.md). A minimizing subspace is one on which all density operators minimize the difference between the sign and coordinate measurement entropies. For two qutrits the largest such spaces have dimension four and are tensor products of signed planes. Here we classify the next dimension.

**Theorem.** There are exactly 192 three-dimensional minimizing subspaces of $\mathbb C^3\otimes\mathbb C^3$ that are maximal under inclusion. Every other three-dimensional minimizing subspace lies in a four-dimensional one.

Identify a tensor with a three by three matrix. Up to exchanging the two factors the 192 spaces have the following form. Choose one sign class $s$ and an ordered triple of distinct sign classes $t_1,t_2,t_3$, each class taken modulo overall sign. For columns $c_j\in\mathbb C^3$ impose

$$
 c_j\in P_{t_j},\qquad s_1c_1+s_2c_2+s_3c_3=0,
 \qquad P_t=\{z:t^Tz=0\}.
$$

## Construction

The weighted addition map from the three planes to $\mathbb C^3$ is onto because two distinct planes already span the ambient space. Hence the displayed kernel has dimension $6-3=3$. Its projection to each column is the whole prescribed plane, since the other two can sum to any required vector. Consequently there is no single signed plane containing all columns. By the largest-subspace characterization it cannot lie inside a four-dimensional minimizing subspace.

For any state supported there, use the columns of its positive square root as Gram vectors indexed by the two symbols. The displayed real linear relations hold entrywise for these vectors. Process the second axis first in the sign transformation. The common relation $s$ gives equality on that axis. At each output, the resulting column is either zero or a signed multiple of one original column, with the same column index at every row. It therefore satisfies a signed relation as well. The equality test in the companion rank proof shows that the state minimizes.

## Exhaustion

Let $W$ have dimension three and be minimizing. Take the Gram array of the maximally mixed state on $W$ as above. Its entries are vectors with complex span of dimension three. A common signed relation along one axis means the same relation on all parallel lines. For these Gram vectors this is equivalent to the corresponding coordinate constraint on $W$, since the relation has real coefficients and the positive square root has range $W$.

If both axes have a common relation then $W$ lies in the corresponding tensor product of planes. Otherwise exchange axes if needed so the columns have no common signed relation. The one-coordinate equality test implies that each column has complex span of dimension at most two. Whenever the span has dimension two, its signed relation exists and is unique up to overall sign.

Transform the first axis, suppressing the common normalization factor. Represent the four sign classes by the rows

$$
 (+++),\quad (+--),\quad (-+-),\quad (--+).
$$

Their sum is zero, and the transform has rank three. Every transformed row is a vector triple satisfying the equality test. If two columns had a common signed relation, the corresponding transformed row would have at least two zeros and hence be zero throughout. This would give a common relation on all columns. Thus each transformed row has at most one zero, and in the one-zero case the other two entries agree up to sign. Also in any equality triple each entry belongs to the complex span of the other two, by the signed relation or by collinearity.

Suppose one column has span of dimension at most one. If neither of the other two has dimension two, all three must be nonzero independent lines to reach total dimension three. Every transformed row would then have nonzero entries on independent lines, contradicting the equality test. If just one other column has dimension two, the row at its relation class makes the two smaller columns produce nonzero collinear entries. Both smaller columns therefore have the same line as span. Every transformed entry of the larger column belongs to that line as well, a contradiction by injectivity of the transform.

It remains in this supposition to consider two columns of dimension two and one smaller column. The larger columns have distinct relation classes. Each of the corresponding transformed rows shows that the smaller column is nonzero and its line lies in both larger spans. Those two planes must be distinct to reach total dimension three, so their intersection is exactly that line. In every transformed row the first larger column lies in the span of the other larger column and the small one. This puts all its transformed entries in the intersection line, again a contradiction.

Thus all three columns have dimension two and distinct relation classes. The three corresponding transformed rows each have one zero and span one line apiece. The fourth row is minus their sum. The three lines must be independent since the whole transformed array spans three dimensions. In the fourth row each entry is a combination with nonzero coefficients of the two lines that have nonzero entries in its column. In particular the row is noncollinear and admits a signed relation $s$. Apply $s$ across the columns of the sum of the four rows. The fourth row contributes zero and the other three contributions lie on independent lines, so each vanishes. Injectivity transfers the common relation $s$ to the original rows.

The subspace $W$ therefore satisfies the construction's equations, and dimension gives equality. The orientation is determined because precisely one axis has a common relation. The three planes are determined by the column projections in that orientation. The common relation is unique, since the fourth transformed row is noncollinear. There are consequently $2\cdot4\cdot(4\cdot3\cdot2)=192$ distinct spaces, as asserted.
