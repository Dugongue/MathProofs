# Prescribing the absolute order of all minors

Let \(K\) be an ordered field, let \(1\le r\le \min(m,n)\), and index the \(r\)-minors of an \(m\times n\) matrix by their row and column subsets. Every strict order of the absolute values of these minors is realizable over \(K\) exactly in the following cases.

- \(r=1\).
- \(\max(m,n)\le r+1\).
- \(r=2\) and \(\{m,n\}=\{2,4\}\).

In every affirmative case, a rational matrix suffices. This answers the arbitrary-order question about real matrices posed by [Radulichnus on MathOverflow](https://mathoverflow.net/questions/409070/can-the-absolute-value-of-fixed-sized-minors-be-arbitrarily-ordered). The \(2\times5\) obstruction uses the same Plücker sign principle as these two independent Left to Solve proofs. [PR 50359](https://github.com/lefttosolve2/open-math-agents/pull/50359), [PR 50383](https://github.com/lefttosolve2/open-math-agents/pull/50383)

## The \(3\times4\) obstruction

Number the rows \(0,1,2\) and the columns \(0,1,2,3\). Write \(a_{ij},b_{ij},c_{ij}\) for the signed two-column minors on the row pairs \(01,02,12\), respectively, and use uppercase for their absolute values. Prescribe the following strict order.

First place the five \(A_{ij}\) other than \(A_{02}\) and all six \(B_{ij}\), in any strict order among those eleven entries. Follow them by
\[
 C_{01}<C_{03}<C_{12}<C_{23}<C_{02}<C_{13}<A_{02}.
\]
In particular \(A_{02}>C_{02}\) and \(C_{ij}>A_{ij}\) for \(ij=01,03,12,23\). All six \(C\)'s are positive.

The Plücker identity on rows \(12\) reads
\[
 c_{02}c_{13}=c_{01}c_{23}+c_{03}c_{12}.
\]
The prescribed order makes \(C_{02}C_{13}\) strictly larger than both \(C_{01}C_{23}\) and \(C_{03}C_{12}\). The two summands on the right therefore have the same sign, since the magnitude of a sum of two reals of opposite sign is at most the larger summand magnitude. The same argument holds in any ordered field. In particular,
\[
 \operatorname{sgn}(c_{01}c_{12})=\operatorname{sgn}(c_{03}c_{23}).
\]

Let \(D_{ijk}\) be the determinant on all three rows and columns \(i<j<k\), in that order, and write \(x_{ui}\) for the entry in row \(u\) and column \(i\). The following four identities follow by expanding the two-column minors.
\[
\begin{aligned}
D_{012}x_{10}&=a_{01}c_{02}-a_{02}c_{01},\\
D_{012}x_{12}&=a_{02}c_{12}-a_{12}c_{02},\\
D_{023}x_{10}&=a_{02}c_{03}-a_{03}c_{02},\\
D_{023}x_{12}&=a_{02}c_{23}-a_{23}c_{02}.
\end{aligned}
\]
For example, for \(i<j<k\), expanding around the middle row gives
\[
\begin{aligned}
D_{ijk}x_{1i}&=a_{ij}c_{ik}-a_{ik}c_{ij},\\
D_{ijk}x_{1j}&=a_{ij}c_{jk}-a_{jk}c_{ij},\\
D_{ijk}x_{1k}&=a_{ik}c_{jk}-a_{jk}c_{ik}.
\end{aligned}
\]
The term containing \(a_{02}\) strictly dominates in magnitude in each of the four identities. This follows by comparing the two factors separately using \(A_{02}>C_{02}\) and \(C_{ij}>A_{ij}\). Each difference is nonzero and has the sign of its dominant signed term. In particular both \(D\)'s and both entries \(x_{10},x_{12}\) are nonzero. The first two identities imply
\[
 \operatorname{sgn}(x_{10}x_{12})=-\operatorname{sgn}(c_{01}c_{12}),
\]
because the common determinant appears squared when the identities are multiplied. The last two give
\[
 \operatorname{sgn}(x_{10}x_{12})=\operatorname{sgn}(c_{03}c_{23}).
\]
These two equations contradict the sign equality from Plücker. Thus this strict order cannot occur in a \(3\times4\) matrix.

## The two-row boundary

For two rows and five columns, denote the signed minors by \(p_{ij}\), using the alternating convention \(p_{ji}=-p_{ij}\), and put \(P_{ij}=|p_{ij}|\). A forbidden increasing order is
\[
 P_{23}<P_{01}<P_{03}<P_{04}<P_{12}
 <P_{13}<P_{14}<P_{34}<P_{24}<P_{02}.
\]
For each distinct \(i,j\in\{1,3,4\}\), the two factors of \(P_{02}P_{ij}\) can be paired with strictly smaller factors in each of \(P_{0i}P_{2j}\) and \(P_{0j}P_{2i}\). Indeed \(P_{02}\) exceeds every \(P_{2\ell}\) with \(\ell\in\{1,3,4\}\), and each \(P_{ij}\) exceeds every \(P_{0\ell}\) with \(\ell\) in that same set. By
\[
 p_{02}p_{ij}=p_{0i}p_{2j}-p_{0j}p_{2i},
\]
the two products on the right must have opposite signs. If either product were zero, or they had the same weak sign, the magnitude of their difference could not strictly exceed both magnitudes. Consequently the three real numbers \(p_{0i}p_{2i}\), for \(i=1,3,4\), have pairwise opposite signs. This is impossible in any ordered field.

For two rows and four columns, there are three products of complementary minors:
\[
 p_{01}p_{23},\qquad p_{02}p_{13},\qquad p_{03}p_{12}.
\]
Given any strict order on the six labels, choose distinct rational magnitudes between \(1\) and \(11/10\) for the five labels below the top. Set the top magnitude to the sum of the two products not involving its label divided by its partner magnitude. This is at least \(20/11>11/10\), so it lands strictly at the top. Its product equals the sum of the other two products. Starting with all signs positive, negate \(p_{03}\) if \(01\cdot23\) is the winning product, change no sign if \(02\cdot13\) wins, and negate \(p_{01}\) if \(03\cdot12\) wins. The signed data then satisfy
\[
 p_{01}p_{23}=p_{02}p_{13}-p_{03}p_{12}.
\]
They are realized by the four columns
\[
 (1,0),\qquad (0,p_{01}),\qquad
 (-p_{12}/p_{01},p_{02}),\qquad (-p_{13}/p_{01},p_{03}).
\]
The entries are rational and their six minors have the prescribed strict order.

## Reductions to the obstructions

Transposition preserves the absolute minors after swapping their row and column labels. Also, a forbidden order on a selected subset of the minor labels can be extended to a full strict order. List those labels first in their forbidden order, then the other labels in any order. A matrix realizing this full order would realize the forbidden restriction.

Assume \(m\le n\) and \(r\ge2\).

If \(n\ge r+3\), fix \(r\) rows. Among the columns select a common set of \(r-2\) columns and five additional columns. Prescribe the forbidden \(2\times5\) order on the ten \(r\)-minors that use the common columns and two of the five. Independence of the common columns follows from strictness of the ten magnitudes. If the common columns were dependent, all ten determinants would vanish. Choose a basis of \(K^r\) extending those common columns and write the five additional columns in that basis. For each of the ten submatrices, put the common columns first and expand its determinant along them. Up to sign and the common nonzero determinant of the basis change, the result is the corresponding \(2\)-minor of the bottom two coordinates of the five columns. This contradicts the forbidden \(2\times5\) order.

If \(n=r+2\) and \(r\ge3\), again fix \(r\) rows. Choose five of the \(n\ge5\) column labels, and impose the forbidden \(2\times5\) order on the ten complementary \(r\)-subsets of columns. Strictness of those ten minors guarantees at least one nonzero \(r\)-minor and hence full row rank. For this full rank submatrix \(U\), permute the columns and change the row basis to get \(U'=[I_r\mid B]\). The new minors differ from the old ones by one common nonzero factor and permutation signs. In the same column coordinates let \(V=[-B^\top\mid I_2]\). For any \(r\)-subset \(J\), let \(T\) be the right-block columns of \(U'\) selected by \(J\), and \(L\) the left-block column indices missing from \(J\). Then \(|L|=|T|\). Expansion along identity columns shows that the \(J\)-minor of \(U'\) equals \(\det B_{L,T}\) up to sign. The complementary \(2\)-minor of \(V\) equals \(\det(-B^\top)_{T,L}\) up to sign by the same expansion. Thus the absolute values are equal, including the case \(L=T=\varnothing\) where both expanded determinants are \(1\). Undo the column permutation. The five prescribed labels in \(V\) now realize the forbidden order, a contradiction.

The remaining case with \(n=r+2\) is \(r=2,n=4\). If \(m\ge3\), restrict to three rows and apply the \(3\times4\) obstruction. If \(m=2\), the construction above realizes every order.

## The affirmative cases with \(\max(m,n)\le r+1\)

For \(r=1\), assign strictly ordered positive rational entries directly. When \(m=n=r\), there is just one minor. For \(m=r,n=r+1\), use a matrix \([I_r\mid u]\). The minor omitting the last column has magnitude \(1\). The other maximal minors have magnitudes \(|u_i|\), one for each omitted identity column. Choose the entries of \(u\) as distinct positive rational numbers with the desired order and lying on the appropriate sides of \(1\). Transposition covers \(m=r+1,n=r\).

For \(m=n=r+1=N\), the \(r\)-minors are the cofactors of an \(N\times N\) matrix, up to signs and transposition. Choose an \(N\times N\) rational matrix \(B\) with positive entries ordered as prescribed for the corresponding adjugate entries, and with \(\det B\ne0\). Assign distinct positive integers in the desired order to obtain a preliminary matrix \(B_0\). The polynomial \(\det(B_0+tI_N)\) is monic of degree \(N\), so choose a rational \(0<t<1/2\) outside its finite root set. Set \(B=B_0+tI_N\). The perturbation preserves all entry inequalities, since the original gaps are at least \(1\), and makes \(B\) invertible. For \(X=B^{-1}\), one has \(\operatorname{adj}(X)=B/\det B\), so all cofactor magnitudes have the desired order. This exhausts the dimensions.
