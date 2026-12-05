# Cubic certificate lower bounds for an irreducible coupled matrix pencil

Let \(\Gamma=(V,E)\) be a connected simple \(3\)-regular graph on \(n\) vertices with \(M=3n/2\) edges. Suppose \(|\partial U|\ge\eta |U|\) whenever \(|U|\le n/2\), where \(\eta>0\). Number the edges \(1,\ldots,M\). For the resulting size \(d=2M+1\) we construct a compact spectrahedron in \(\mathbb R^M\) using a single rational \(d\times d\) pencil \(G(z)\).

**Theorem.** The feasible set contains the whole cube \([-1,1]^M\) in its feasible set. Its variable coefficient matrices do not commute pairwise. The coefficient matrices admit no simultaneous nontrivial block diagonalization by congruence. There is no affine real \(d\times d\) matrix \(S(z)\) with \(S(z)^2=G(z)\) on all Boolean vertices. For every output size \(m\), there are explicit symmetric cubic matrices \(F(z)\) with \(F(z)\succeq 2I_m\) on the spectrahedron. Every certificate of \(F(z)\succeq I_m\) in Matrix-Putinar or Full Matrix-Schmüdgen has degree \(\Omega(\eta d)\), and the Full Matrix-Schmüdgen minimum is \(\Theta(d)\) on a fixed-expansion family. The Matrix-Putinar module is Archimedean, so the strict positivity of \(F-I_m\) implies existence of a Matrix-Putinar certificate.

Here the degree of a term \(W^{\mathsf T}(G^{\otimes k}\otimes I_r)W\) is bounded in the hierarchy by \(2\deg W+k\), with \(k=0\) for an ordinary square. Matrix-Putinar uses \(k\le1\), and Full Matrix-Schmüdgen allows all \(k\). This is the degree convention of Goel. The family realizes the coupled regime of his Conjecture 5.3. The proof establishes a sufficient condition using rectangular polynomial factors for a Boolean restriction and verifies it on this particular family. [Goel, Lemma 4.1 and Conjecture 5.3](https://hexagonmath.org/pdf/2612.00320v2)

## A transfer criterion with rectangular factors

Let \(\mathcal B\) be the real Boolean quotient \(\mathbb R[z_1,\ldots,z_M]/(z_i^2-1)_i\), and let \(\mathcal B_{\le D}\) consist of elements with multilinear representatives of degree at most \(D\). Let \(L\colon\mathcal B_{\le D}\to\mathbb R\) be linear, with \(L(1)=1\) and \(L(h^2)\ge0\) for each \(h\in\mathcal B_{\le\lfloor D/2\rfloor}\). Suppose a spectrahedral pencil is restricted to an affine copy of the Boolean cube via a map \(\Phi\). Assume on the cube
\[
G(\Phi(z))=B(z)^{\mathsf T}B(z)
\]
for a rectangular polynomial matrix \(B\) of degree at most \(b\), \(b\ge1\). Suppose also that \(\operatorname{Tr}(F\circ\Phi)\) has degree at most \(D\) and is annihilated by \(L\).

No certificate of \(F\succeq\varepsilon I_m\) with \(\varepsilon>0\) can have each pulled-back square entry of degree at most \(\lfloor D/2\rfloor\) after factoring. In fact, a term with \(k\) pencil factors is, on the Boolean cube, the Gram square of \((B^{\otimes k}\otimes I_r)(W\circ\Phi)\). Its entries have degree at most \(\deg W+bk\). Taking traces and applying \(L\) would make the left side \(-m\varepsilon\) and every term on the right nonnegative. In particular, a Full Matrix-Schmüdgen certificate of degree \(s\) is ruled out if \(2bs\le D\), since \(2(\deg W+bk)\le 2b(2\deg W+k)\). For \(b=1\), a Matrix-Putinar certificate of degree \(s\) is ruled out if \(s+1\le D\). All these statements use equality in the Boolean quotient, which follows from pointwise equality on its vertices. Reduction by the Boolean relations cannot increase degree.

## The rational pencil and its coupling

Set \(\delta=(100M)^{-1}\), \(\rho=\delta/8\), \(\tau=\delta/(8M)\). Let \(H\) have zero diagonal and every off-diagonal entry equal to \(1\), in dimension \(d\). Index the coordinates by \(0\) and \((i,+),(i,-)\) for \(1\le i\le M\). Let \(D(z)\) be diagonal with entries
\[
D_0=10+z_1+2z_2,\qquad
D_{i,\pm}=1+\delta\pm z_i
\quad\text{except}\quad
D_{3,+}=1+\delta+z_3+\rho z_1 .
\]
The pencil is \(G(z)=D(z)+\tau(1+z_3)H\).

On the cube every diagonal entry is at least \(7\delta/8\), and the norm of the perturbation is at most \(2\tau(d-1)=\delta/2\). Hence the entire cube is feasible with strict positive definiteness. Conversely, if \(G(z)\succeq0\), its diagonal bounds give \(|z_i|\le1+\delta\) for \(i\ne3\), and \(|z_3|\le1+\delta+\rho(1+\delta)\le1+2\delta\). The feasible set is closed, bounded and full-dimensional.

Write \(G=A_0+\sum_i z_i A_i\). The positive diagonal matrix \(P=A_0-A_3\) has entries \(10\) at coordinate \(0\), \(\delta\) and \(2+\delta\) at \((3,+),(3,-)\), and \(1+\delta\) elsewhere. Consider the normalized matrices \(P^{-1/2}A_iP^{-1/2}\). For \(i\ne3\) these are diagonal. Their joint diagonal tuples distinguish all coordinate axes. The ordinary pairs have tuple \(\pm(1+\delta)^{-1}\mathbf e_i\) for \(i\ne3\). Coordinate \(0\) has tuple \((1/10)\mathbf e_1+(1/5)\mathbf e_2\). Coordinate \((3,+)\) has tuple \((1/8)\mathbf e_1\), and \((3,-)\) has the zero tuple. Thus a linear combination has simple spectrum, obtained by avoiding the finitely many hyperplanes of equal pairs. A common reducing subspace must be spanned by a subset of the coordinate axes. The normalized \(A_3\) has every off-diagonal entry nonzero, so no nontrivial such subspace exists. Any simultaneous block diagonalization by congruence of the original coefficient matrices would block diagonalize \(P\), and normalizing \(P\) within each resulting block would yield a simultaneous orthogonal block diagonalization of the normalized matrices. This proves the stated congruence claim. The original \(A_1\) is nonscalar diagonal and \(A_3\) is dense off the diagonal, so these two matrices do not commute.

Suppose that \(S(z)^2=G(z)\) at all Boolean vertices and that \(S\) is affine. Restrict to \(z_3=-1\), with all other coordinates besides \(z_1,z_2\) fixed arbitrarily at signs. At these four vertices \(G\) is diagonal. Its zeroth diagonal entry lies in \([7,13]\) and all other diagonal entries are below \(3\), so its zeroth eigenspace is simple. At each vertex \(S\) commutes with its square and therefore preserves that eigenspace. Its zeroth diagonal entry then gives an affine scalar \(a+b z_1+c z_2\) whose square equals \(10+z_1+2z_2\) at the four vertices. Comparing Fourier coefficients gives \(2ab=1,\ 2ac=2,\ 2bc=0\), a contradiction.

In contrast, \(G\) does have a rectangular affine Gram factor modulo the Boolean relations. Put \(\mu=\delta/2\). Each diagonal entry of \(D-\mu I_d\) is a nonnegative constant plus a nonnegative linear combination of \(1\pm z_i\). For \((3,+)\), use constant \(\delta-\mu-\rho\) and terms \(1+z_3,\rho(1+z_1)\). For \(0\) use constant \(7-\mu\) and terms \(1+z_1,2(1+z_2)\). Each ordinary diagonal entry has constant \(\delta-\mu\). At a Boolean vertex, \(1\pm z_i\) is the square of \((1\pm z_i)/\sqrt2\). Put these scalar squares into their respective coordinates and stack the rows to factor \(D-\mu I_d\). The remaining matrix \(\mu I_d+\tau(1+z_3)H\) is affine in \(z_3\) and positive semidefinite at its two endpoints. If \(Q_\pm\) are the symmetric positive semidefinite square roots of its endpoint matrices, then
\[
\frac{1+z_3}{2}Q_+ +\frac{1-z_3}{2}Q_-
\]
has Gram square equal to the remaining matrix at both signs. Stack this matrix with the factor for \(D-\mu I_d\). The resulting rectangular affine factor satisfies the transfer criterion with \(b=1\) and \(\Phi\) the identity.

## Strictly positive cubics and their certificate degrees

Choose signs \(\chi_v\in\{-1,1\}\) with product \(-1\). Let \(C_v\) be arbitrary real symmetric \(m\times m\) matrices with \(I_m\preceq C_v\preceq 2I_m\), and set
\[
F(z)=2\sum_{v\in V}\left(1-\chi_v\prod_{i\ni v}z_i\right)C_v .
\]
At every Boolean vertex the product over vertices of \(\chi_v\prod_{i\ni v}z_i\) is \(-1\), since each edge appears twice. At least one coefficient \(1-\chi_v\prod_{i\ni v}z_i\) is \(2\) and the others are nonnegative. Multilinear interpolation proves \(F\succeq4I_m\) on the whole cube. Put \(R_0=1+2\delta\). For any \(z\in[-R_0,R_0]^M\), clip its coordinates to \([-1,1]\). Each cubic product changes in absolute value by at most \(R_0^3-1\le8\delta\), by telescoping the three factors. The resulting operator-norm change of \(F\) is at most \(32n\delta<1\). Hence \(F\succeq2I_m\) on the larger box as well.

For the lower bound, choose an integer \(D\ge3\) with \(D<\eta n/3\). Define \(L\) on squarefree monomials \(z^A\) of degree at most \(D\) as follows. Give \(z^A\) the value \(\prod_{v\in U}\chi_v\) if \(A=\partial U\) for a set \(U\) of size at most \(D/\eta\), and zero otherwise. Here \(\partial U\) is the set of cut edges. Connectedness implies that two vertex sets with the same cut are equal or complementary, so there is at most one such small set. In particular \(L(1)=1\), and \(L(\prod_{i\ni v}z_i)=\chi_v\), using the single-vertex cut. Thus \(L(\operatorname{Tr}F)=0\).

For edge sets \(A,B\) of size at most \(\lfloor D/2\rfloor\), declare them equivalent when \(A\triangle B\) is a cut with a small side. This is transitive. The symmetric difference of two small sides has size at most \(2D/\eta\), and its cut is still of size at most \(D\) because it is the difference of the first and third edge sets. Expansion forces a side of size at most \(D/\eta\), and the complement of the displayed symmetric difference has size greater than \(D/\eta\). The symmetric difference is therefore itself small. Each equivalence class gives a rank-one sign block in the moment matrix \((L(z^{A\triangle B}))_{A,B}\): choose a representative and use the sign of its unique small-side difference from each member of the class. The entry for two members is the product of these signs by the same transitivity calculation. Distinct classes have entry zero. The matrix is positive semidefinite, which proves \(L(h^2)\ge0\) in the required range. This is the cut pseudoexpectation used in Grigoriev's parity argument. [Grigoriev, *Linear Lower Bound on Degrees of Positivstellensatz Calculus Proofs for the Parity*](https://logic.pdmi.ras.ru/~grigorev/pub/square_journal.pdf)

Take \(D=\lfloor\eta n/4\rfloor\) for sufficiently large graphs. The transfer criterion gives the claimed linear degree lower bounds for both systems, since \(d=3n+1\). For an infinite explicit family one can take cubic Ramanujan graphs. The spectral gap \(3-2\sqrt2\) implies edge expansion at least \((3-2\sqrt2)/2\) by applying the Laplacian quadratic form to the indicator of a set of size at most \(n/2\), centered by its mean. [Chiu, *Cubic Ramanujan graphs*](https://doi.org/10.1007/BF01285816)

For the upper bound in Full Matrix-Schmüdgen, each scalar \(R_0\pm z_i\) is a nonnegative linear combination of a constant and diagonal entries of \(G\). For \(i\ne3\) use the direct diagonal entries, and for the lower bound for \(z_3\) use \(D_{3,+}+\rho D_{1,-}=(1+\delta)(1+\rho)+z_3\), with \((1+\delta)(1+\rho)\le R_0\). The upper bound for \(z_3\) again uses its corresponding diagonal. Multilinear interpolation for \(F-I_m\) on \([-R_0,R_0]^M\) uses the positive semidefinite vertex matrices \(F(v)-I_m\) times products of the weights \((R_0\pm z_i)/(2R_0)\). Expanding each weight into the indicated nonnegative linear combination yields only products of diagonal entries and positive matrix constants. Such a term is a compression of \(G^{\otimes k}\otimes I_m\) by the tensor product of the selected coordinate vectors and the constant matrix square root, with \(k\le M\). This is a certificate of degree at most \(M\).

The same scalar linear combinations imply the Archimedean property already for the Matrix-Putinar module. The identity
\[
R_0^2-z_i^2=\frac{(R_0-z_i)^2(R_0+z_i)+(R_0+z_i)^2(R_0-z_i)}{2R_0}
\]
puts \(\sum_i(R_0^2-z_i^2)\) in the scalar quadratic module generated by the diagonal entries. This module is contained in the scalar pencil module by constant coordinate compressions. The matrix Positivstellensatz on an Archimedean module therefore supplies a finite certificate for \(F-I_m\). [Scherer and Hol, *Matrix sum-of-squares relaxations for robust semi-definite programs*](https://research.tudelft.nl/en/publications/matrix-sum-of-squares-relaxations-for-robust-semi-definite-progra/)
