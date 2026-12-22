# Prescribed elementary divisors of a linear-form power on smoothable complete intersections

**Theorem.** Let an integer symmetric matrix with even diagonal be specified as in [Integral universality](Smith.md). Its nonunit, nonzero Smith factors occur exactly as those of multiplication by a power of a single coordinate between two complementary graded pieces of a finite free graded complete intersection over the integers. All geometric fibres are smoothable. The defining equations are variable squares and one monic equation. All other source degrees for the same power give torsion-free cokernels.

More precisely let $P$ be the degree-$2k$ form supplied there on $n_0$ variables. Choose $d>n_0$, set $n=2k+d$ and use the algebra from [Linear forms](LinearCI.md), now over $\mathbb Z$,
$$
 B=\mathbb Z[t_1,\ldots,t_n]/(t_i^2),\quad
 L=\sum_{S\in\operatorname{supp}P}t_{[n]\setminus S},\qquad
 A=B[z]/(z^d-L).
$$
The monic basis works over the integers. In particular there is no torsion in the underlying algebra. In each degree $j$ consider
$$
 z^{2d-1}: A_j\longrightarrow A_{j+2d-1}.
$$
The socle degree of every field fibre is $n+d-1$, so the pieces are complementary for $j=k$. Since $L^2=0$, all basis vectors with positive $z$ exponent are killed. For $t_I$ with $|I|=j$ the image is $z^{d-1}L t_I$. Index the target summand with $z$ exponent $d-1$ by complements $J$ of its $t$-subsets. The coefficient is one precisely when $I,J$ are disjoint and $I\cup J$ is a monomial of $P$. Thus up to zeros and permutations the integer matrix is exactly the order-$j$ derivative matrix. The other orders are totally unimodular or zero, as required. The fibrewise deformation in Linear forms proves the smoothability assertion.

In particular the Hilbert series of every fibre is identical, while the rank drops of this single graded map can be prescribed independently at any polynomial list of distinct primes with polynomial-space multiplicities as in Smith. In a fixed characteristic $p$ one can choose $d$ a power of $p$ so that the rank at that prime also equals the geometric generic rank for linear forms. The comparison with characteristic zero here uses the coordinate $z$ there. It does not require a common Frobenius power for different primes.

## Generic comparison on two nearly identical inputs

For a fixed positive characteristic, take the two degree-$2k$ inverse systems in [the one-variable comparison](Calibration.md) and the same power $d$ of that characteristic greater than their variable count. They give smoothable complete intersections with identical Hilbert series and the same number of variables. The monic equations differ by one variable substitution in one term, since complementation exchanges the two differing variables. The generic ranks of the maps
$$
 \ell^{2d-1}: A_k\longrightarrow A_{k+2d-1}
$$
are equal or differ by two. Deciding equality is PSPACE-complete. Indeed they are exactly the two middle dimensions by the chart theorem in Linear forms, and on this family one recovers the original forms by complementary supports. The same holds for equality of generic Jordan partitions since their longest-block counts are the total dimensions, also equal or different by two. In characteristic zero the same proof works for the distinguished coordinate.

For the generic rank decision all inputs here are restricted to the indicated presentations. This conclusion does not assert failure of a general Lefschetz conjecture. The dimensions tested need not be maximal ranks.
