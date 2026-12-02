# The degree-\((1,1,0)\) border-apolarity screen for \(3\times3\) multiplication

Let \(U,V,W\) be three-dimensional complex vector spaces. Put \(A=U^*\otimes V\), \(B=V^*\otimes W\), \(C=W^*\otimes U\). Let \(T=M_{\langle3,3,3\rangle}\) and let the upper triangular subgroups in the three factors act on the tensor and its multigraded coordinate ring. Conner, Harper and Landsberg's border-apolarity method shows that \(\underline{\mathrm R}(T)\le r\) implies the existence of a rank-\(r\) apolar ideal fixed by these subgroups in the component of limits of \(r\) points. Its degree-\((1,1,0)\) annihilator subspace \(E=I_{110}^{\perp}\subset A\otimes B\) has dimension \(r\) and contains \(T(C^*)\). The rank bounds in this note test that degree alone. [Conner–Harper–Landsberg, §§2–3 and 7](https://arxiv.org/abs/1911.07981)

**Exact classification at \(r=17\).** Among all Borel-fixed \(17\)-dimensional subspaces \(E\subset A\otimes B\) containing \(T(C^*)\), exactly 55 pass both usual degree-three pair tests and the partial degree-\((2,2,0)\) square test. The count includes all complex Cartan parameters. Forty-nine are fixed points of the discrete pattern enumeration, and the other six are isolated points of parameter families. This classifies the stated tests on the pair space. Whether any of the 55 spaces extends to a smoothable rank-\(17\) apolar ideal remains a separate question.

## A small parameter space for every rank up to 19

Regroup tensor factors as \(A\otimes B=U^*\otimes\mathrm{End}(V)\otimes W\). The contained subspace \(T(C^*)\) is \(U^*\otimes\mathbf C\,\mathrm{id}_V\otimes W\). The invariant trace splitting gives
\[
E=T(C^*)\oplus E',\qquad E'\subseteq U^*\otimes\mathfrak{sl}(V)\otimes W.
\]
On \(U^*\) use the basis order \(u_3^*,u_2^*,u_1^*\), and on \(W\) use \(w_1,w_2,w_3\). The diagonal outer tori distinguish the nine resulting weight sites, so \(E'\) is the direct sum of nine fibers \(L_{ij}\subseteq\mathfrak{sl}(V)\). In this order a neighboring weight farther from the top-left corner has its fiber contained in the neighboring fiber closer to the corner. These containment conditions are exact. Each elementary upper triangular raising operator in \(U\) or \(W\) carries the corresponding outer basis weight to its neighbor with a nonzero scalar and acts trivially on the inner fiber.

Each fiber is given by a subset of the six nonzero matrix-unit root vectors and a diagonal trace-zero subspace of dimension \(0\), \(1\), or \(2\). Closure under commutators with \(e_{12}\) and \(e_{23}\) determines which root masks are allowed. More explicitly,
\[
[e_{s,s+1},e_{jk}]=\delta_{s+1,j}e_{sk}-\delta_{k,s}e_{j,s+1}.
\]
When \((j,k)=(s+1,s)\) this forces \(e_{ss}-e_{s+1,s+1}\) into the diagonal subspace. For a diagonal matrix its commutator with \(e_{s,s+1}\) is a scalar times \(e_{s,s+1}\), with scalar the difference of its two indicated entries. If that positive root is absent, the scalar must vanish on the chosen diagonal subspace. These rules are necessary and sufficient because the diagonal torus and these two raising operators generate the required invariance over \(\mathbb C\).

Write a diagonal line in the finite chart as \(\mathbf C\operatorname{diag}(1,t,-1-t)\), with the omitted direction \(\mathbf C\operatorname{diag}(0,1,-1)\). A line forced by a negative simple root has \(t=-1\) or is the omitted direction. A line pinned by an absent positive simple root has \(t=1\) or \(t=-1/2\). If there is no such constraint the line is free. When adjacent fibers both have a diagonal line, their lines coincide by containment. Connections between such locations therefore propagate the same pin or the same free line.

There is at most one connected free-line component when \(r\le19\). Any free-line fiber contains both positive simple roots and their commutator, so has dimension at least four. Two free components cannot have comparable free sites. A monotone grid path between comparable sites would have diagonal dimension one throughout, joining the components. Incomparable sites have a common predecessor at the coordinatewise minimum. If its diagonal dimension were one, its paths to the sites would again connect them. Its diagonal dimension is therefore two and it contains the same three positive roots, so its dimension is at least five. Two different components would use \(4+4+5=13\) dimensions of \(E'\), exceeding \(r-9\le10\). Thus the enumeration by root masks, diagonal dimensions and adjacency yields only points and projective lines. For \(r=17\) it gives 227 patterns, of which 29 are parameter families.

## The three exact rank tests

For \(e=\sum_i a_i\otimes b_i\), use the maps
\[
\begin{aligned}
f_A(e\otimes a)&=\sum_i(a_i\wedge a)\otimes b_i,\\
f_B(e\otimes b)&=\sum_i a_i\otimes(b_i\wedge b),\\
f_{AB}(e\otimes(a\otimes b))&=\sum_i(a_i\wedge a)\otimes(b_i\wedge b).
\end{aligned}
\]
The pair tests are \(\operatorname{rank}f_A,\operatorname{rank}f_B\le8r\). For example \(E\otimes A\) has dimension \(9r\), and the degree-\((2,1,0)\) inverse system is a dimension-\(r\) subspace of its intersection with \(S^2 A\otimes B\), the kernel of \(f_A\).

For the partial square test use Mańdziuk's Corollary 4.2 and Lemma 4.6. They give \(\dim\ker f_{AB}-\binom r2\ge17r\), or \(\operatorname{rank}f_{AB}\le64r-\binom r2\), for these values of \(r\). At \(r=17\) the three cutoffs are \(136,136,952\). The square test for the sum of all ideal products in degree \((2,2,0)\) can impose further conditions. This note uses the test from \(I_{110}I_{110}\) alone. [Mańdziuk, Corollary 4.2, Lemma 4.6 and §6](https://arxiv.org/html/2609.12121)

## Exact finite certificate

The standalone checker [borel_pair_search.py](borel_pair_search.py) enumerates the patterns with row-major order for the nine sites and a fixed order for the six root bits. The calculation uses Python's standard library. Run \(\texttt{python borel_pair_search.py 17 --certify-r17}\) with Python 3.10 or later. The full exact run takes under a few minutes on a desktop.

For any candidate affine parameter \(t\), a determinant of size one above a cutoff excludes \(t\) whenever the determinant is nonzero. The checker selects such minors at sampled integers modulo the prime 1009. This step only locates witnesses. A modular nonzero determinant gives an integral nonzero determinant at that integer. The matrices are block diagonal by output torus weight. Each selected minor is a product of minors within weight blocks. For a block with \(d\) nonconstant columns, its determinant is a polynomial of degree at most \(d\). The checker obtains its exact coefficients from \(d+1\) integral determinant evaluations by fraction-free Bareiss elimination and forward-difference interpolation over \(\mathbf Q\). Constants can be replaced by one because their nonzeroness has already been verified.

Each surviving affine parameter is a root of every selected witness polynomial. The checker forms their gcd over \(\mathbf Q[t]\), takes its square-free part, and divides out its rational roots by exact polynomial arithmetic. The residual polynomial is a unit for each family, so the factorization excludes additional complex roots. The infinity direction is excluded separately by a nonzero minor modulo 1009. Of the 29 affine gcds, 26 have one distinct root and three have two. The only distinct roots appearing are \(1\) and \(-1/2\), over all families. The surviving point matrices are checked over \(\mathbf Q\) to verify they actually meet the three rank limits.

The exact output has 49 survivors among fixed templates. The six additional points, shown by the zero-based template indices printed by the checker, are
\[
(89,1),\ (99,-1/2),\ (106,-1/2),\ (110,-1/2),\ (110,1),\ (111,1).
\]
The checker prints the exact three ranks for each of the 55 points. For a consistency check on the lower rank, the separate sampled command \(\texttt{python borel_pair_search.py 16}\) examines all 132 rank-\(16\) templates at seven parameters for each free line and finds no sample surviving all three tests. The published rank-\(16\) exclusion is by Mańdziuk.
