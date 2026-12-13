# Short certificates for three lines and no computable bound for two

Let $H(p)$ be the maximum absolute value of primitive integral coordinates of a rational projective point. For $p,q$ put $H=\max(2,H(p),H(q))$.

**Theorem.** The cubic in *A smooth cubic of global rational line diameter three realizing every computably enumerable graph* has the following quantitative properties.

* There is a constant $C$ such that every two rational points are joined by at most three lines with intermediate point heights at most $H^C$. Their total binary encoding length is at most linear in that of the input. The same height bound holds for the Plücker coordinates after enlarging $C$.
* Assuming [the Diophantine definition of the integers by Bhargava and Burungale](https://arxiv.org/abs/2611.16130), no total computable function of $H$ bounds the least possible intermediate height for pairs at distance two. This already holds on the marked rational normal quartic, where every pair of distinct marks has distance two locally.

## 1. Open inequalities

For fixed numbers of variables, inequalities and degrees, a nonempty open set defined by simultaneous strict polynomial inequalities over the rationals with coefficient bit lengths at most $B$ contains a rational point of bit length $O(B+1)$.

Treat the coefficients as extra variables. Project to the first coordinate by real quantifier elimination before specializing the coefficients. The resulting finite list of univariate sign tests has bounded degrees and coefficients of bit length $O(B+1)$ after specialization and clearing denominators. The projection is open and nonempty, so contains an interval of the induced decomposition. Ignore identically zero polynomials. Finite endpoints have absolute value at most $2^{O(B+1)}$, and distinct endpoints are separated by at least $2^{-O(B+1)}$. Indeed take the squarefree part of the product by the fixed-degree Euclidean algorithm, clear denominators and use the nonzero integer discriminant and the root bound. An interval therefore contains a dyadic rational of the required size, also when an endpoint is infinite. Substitute it and repeat on the remaining open fibre. Only a fixed number of stages is required.

## 2. Heights in the pencil lemma

In fixed dimension, rational matrix operations, restriction to a kernel and selection of a nondegenerate complement by Gaussian elimination preserve the bound $O(B+1)$ on bit length. For a rational indefinite form of nondegenerate rank at least five, a nonzero rational isotropic vector exists with this same bound. Apply Meyer's theorem on a rational nondegenerate complement and then [Cassels' small-zero theorem](https://www1.cmc.edu/pages/faculty/lenny/papers/CIMPA_2024-lecture_notes.pdf#page=8) to its integral form after clearing denominators.

Suppose the sign step in the pencil lemma requires $C(v)=0$ and $D(v)>0$. The lemma gives a real smooth point of the quadric with this strict sign. Use the small nonsingular rational zero above to split off a hyperbolic plane. Choose a coordinate vector pairing nontrivially with the zero, normalize the pairing, and add a multiple of the zero to make the second vector isotropic. Take the orthogonal complement of the resulting plane. All coefficients retain the same bit bound. In coordinates $C=uv+C'(w)$ use the dense chart $u\ne0$ from the lemma. Normalize $u=1$, put $v=-C'(w)$ and substitute in $D>0$. This gives a nonempty open inequality of degree at most four. Section 1 gives a small rational solution. For the negative sign replace $D$ by $-D$.

The two sign steps, extension to a five-dimensional totally isotropic space, and final application of Meyer in the pencil lemma now preserve the bit bound up to fixed factors. A radical vector, when used, is obtained directly by elimination. Thus in fixed dimension every pair of forms satisfying that lemma admits a nonzero rational common zero of height polynomial in the coefficient height.

## 3. Applying the bounds

In the diameter proof the first auxiliary point is obtained by at most two linear conditions and one high-index quadratic equation. The coefficients have bit length $O(\log H)$ since the cubic is fixed. Section 2 gives the same bound for this first point. When the endpoints use different auxiliary spaces, the second point is obtained from two further linear conditions and the pencil lemma. Its coefficients, and hence its resulting coordinates, have bit length $O(\log H)$ as well. The same-space case uses the single-quadric argument twice. Exceptional points can use arbitrary coordinate points of the indicated spaces. Deleting repetitions and taking the two-by-two minors giving each joining line preserves the bound.

If there were a computable height bound for all distance-two instances, then for two distinct marks one would first test direct adjacency and then enumerate the finitely many primitive vectors within the bound. Each proposed junction is checked by restricting the cubic to its two spans. This would decide the distance-two relation, contradicting the computably enumerable complete graph realized on the marked sequence. The same reasoning excludes a computable bound for the Plücker heights of both lines, since their rational intersection can be computed by linear algebra.
