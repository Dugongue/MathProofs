# The balanced quartic permanent has rank six and border rank five

Let \(P=\operatorname{per}_4\) with its four rows as tensor modes. A balanced product uses one of \(12\mid34,\ 13\mid24,\ 14\mid23\). The balanced partition rank is the minimum number of such products. For geometric border rank, take the Zariski closure over an algebraic closure, with these same allowed cuts.

**Theorem.** Over every field of characteristic different from two, \(P\) has ordinary balanced partition rank six and geometric border balanced partition rank five.

The three-cut example gives an explicit rank jump in format \(4\times4\times4\times4\) for the balanced rank. Nonclosedness phenomena for unrestricted partition rank have been established by Baily and Danelon. [Closedness of bounded strength and partition rank loci](https://arxiv.org/abs/2610.28792)

## Five terms in a degeneration

Choose a partition of the columns into two pairs, denoted \(A,B\). For \(E=\{a,b\}\) write \(S^E_{ij}=x_{ia}x_{jb}+x_{ib}x_{ja}\) and \(K^E_{ij}=x_{ia}x_{jb}-x_{ib}x_{ja}\). Set \(Q^\pm_{ij}=S^B_{ij}\pm tS^A_{ij}\). The following identity is integral:

\[
 S^A_{12}S^B_{34}+S^B_{12}S^A_{34}
 +\frac{Q^+_{14}Q^+_{23}-Q^-_{13}Q^-_{24}-K^B_{12}K^B_{34}}{t}
 =P+tK^A_{12}K^A_{34}.
\]

At degree zero in the numerator the \(2\times2\) determinant identity
\(S^E_{14}S^E_{23}-S^E_{13}S^E_{24}=K^E_{12}K^E_{34}\)
cancels the pole. At degree one the six mixed products over the three cuts, including the first two summands, list every permutation once. At degree two the same determinant identity gives the stated remainder. Over \(K(t)\) the left side has three terms of cut \(12\mid34\) and one term of each other cut. Its limit is \(P\).

## Contractions and the lower bound in the border

Write \(x,y,z,w\) for the rows. When all entries of \(x\) are nonzero, scale each of the remaining three rows coordinatewise by \(x\). Up to the factor \(\prod_i x_i\), the contraction is then the trilinear distinctness form on four labels. Its contraction at \(s\) has symmetric matrix \(N(s)\), with diagonal zero and off-diagonal entry \(N(s)_{ij}=s_k+s_\ell\) for the complementary pair \(\{k,\ell\}\). Thus for fixed \(x\) the matrix of \(P(x,y,-,-)\) is diagonally congruent, up to a scalar, to \(N(y/x)\).

Over an algebraically closed field of characteristic different from two the projective rank-at-most-two locus of \(N(s)\) consists of the permutations of \((1,-1,0,0)\) and \((1,1,1,-1)\). Indeed, a rank-two symmetric zero-diagonal matrix is \(uv^{\mathsf T}+vu^{\mathsf T}\) for two vectors with disjoint supports. Its support graph has no triangle. In the triangle opposite vertex \(i\) this forces \(s_i+s_j=0\) for at least one \(j\ne i\). The four coordinates therefore have the form \((a,-a,b,-b)\) or, up to scaling and permutation, \((1,1,1,-1)\). In the first case the cross block has determinant \(-4ab\), so one of \(a,b\) must be zero. The listed matrices have rank two. A nonzero rank-one symmetric matrix has a nonzero diagonal entry, and \(N(s)=0\) implies \(s=0\).

Fix \(x=(1,1,1,1)\). After contraction the three possible balanced cuts become the three singleton slice cuts in \(y,z,w\). For prescribed numbers of slices in those modes, the resulting tensor locus is closed. In fact the tensor must vanish on the product of three subspaces of the indicated codimensions, an incidence over projective Grassmannians. If a four-term layout uses two or three cuts, its multiplicities are, up to permutation, \((3,1,0),(2,2,0),(2,1,1)\). On the residual subspace in \(y\) the rank of \(N(y)\) is bounded by the sum of the other two multiplicities. That bound is one in the first case and two in the last two. In the first case the residual \(y\)-space contains a nonzero vector, and in the last two it has dimension at least two. Both are impossible by the rank-locus calculation. A four-term layout on a single cut is impossible even in the border because the corresponding flattening of \(P\) has rank six. Its six nonzero blocks correspond to the two-element subsets of columns allocated to one side, each block having rank one. Since there are finitely many layouts, this proves the lower bound five.

## Ordinary layouts with three or more terms on a cut

The six-block flattening gives an ordinary upper bound of six. A five-term layout supported on a single cut is impossible. For a layout of type \((4,1,0)\), take \(12\mid34\) with four terms. For a pair of nonzero rows \(x,y\) where the four left factors vanish, the remaining matrix in \(z,w\) has rank at most one. The locus of these pairs in \(\mathbb P^3\times\mathbb P^3\) has dimension at least two. Indeed the coefficient matrix of the four equations in \(y\) has a homogeneous determinant of degree four in \(x\), and every projective zero has a nonempty kernel in \(y\). For the permanent, the matrix in \(z,w\) is symmetric and zero-diagonal, so rank at most one forces it to be zero. This requires \(x_i y_j+x_j y_i=0\) for each \(i\ne j\). If \(x\) has at least three nonzero coordinates, the equations force \(y=0\), since the corresponding ratios must be pairwise opposite. If \(x\) has one or two nonzero coordinates, \(y\) has the same support and is determined projectively. The resulting locus has dimension at most one, a contradiction. This also excludes the \((4,1,0)\) border layout by upper semicontinuity of the dimension of the rank-at-most-one locus in the product of the two projective spaces.

In a \((3,2,0)\) or \((3,1,1)\) ordinary layout, put three terms on \(12\mid34\). For every generic \(x\), their three left factors have a common nonzero zero in \(y\). The residual matrix in \(z,w\) then has rank at most two. By the rank-locus calculation the admissible \(y\) are finitely many projective points \(y=Dx\), with fixed diagonal \(D\) given by the permutations of the two listed vectors. At least one \(D\) annihilates the three left factors identically, since the corresponding finitely many closed conditions cover the \(x\)-torus. On this graph the matrix in \(z,w\) has rank two and must equal the sum of the two off-cut terms.

If \(D\) has type \((1,1,1,-1)\), the matrix is supported on the star centered at the exceptional coordinate. Its column and row spans both consist of the center coordinate vector and a vector on the other coordinates whose entries are the three pairwise products on those coordinates. The two vectors in either side of the two rank-one off-cut terms are linear in \(x\). Any polynomial vector linear in \(x\) in the star span is supported at the center. The three quadratic products have greatest common divisor one, so any polynomial vector proportional to them has polynomial proportionality factor and cannot be nonzero of degree at most one. The two off-cut terms therefore cannot furnish a rank-two matrix in this case.

Normalize the remaining type to \(D=\operatorname{diag}(1,-1,0,0)\), and denote the first and last two coordinates by \(U\) and \(V\). Put

\[
 u(x)=(-x_2,x_1,0,0),\qquad v(x)=(0,0,x_4,x_3).
\]

On \(y=Dx\) the remaining matrix is \(u\otimes v+v\otimes u\). Any linear vector obtained solely from \(y=Dx\) and lying in its row or column span is a constant multiple of \(u(x)\). Indeed its \(V\)-projection depends only on \(x_U\) whereas the direction \(v(x)\) there varies with \(x_V\). The \(U\)-projection is a linear vector proportional to \(u(x)\), whose two entries are relatively prime. This rules out \((3,2,0)\), where both vectors on one side are obtained from \(y\).

For \((3,1,1)\), rescale the two off-cut products and write their coefficient matrices in \(z,w\) as

\[
 (v(x)+\alpha u(x))\otimes(\ell(y_U)+B y_V)
 +(\ell(y_U)+C y_V)\otimes(v(x)-\alpha u(x)),
 \qquad \ell(y_U)=(y_2,y_1,0,0).
\]

Indeed the two \(y\)-vectors restrict to \(u(x)\) after rescaling. The two \(x\)-vectors lie in \(\langle u,v\rangle\) on the graph and thus are constant combinations by the same polynomial argument on the two supports. Comparing coefficients of \(u\otimes v,v\otimes u,u\otimes u\) gives the displayed form.

Subtract these terms from \(P\) and call the residual \(R\). Its flattening in \(xy\mid zw\) must have rank at most three. For \(x,y\in U\) at least one matrix \(R(x,y,-,-)\) has nonzero symmetric \(VV\)-projection and zero mixed \(UV,VU\)-projection. For \(x=e_1,e_2\) and \(y\in V\), write \(J(y_3,y_4)=(y_4,y_3)\). The two mixed projections, in the distinct blocks associated to \(x=e_1,e_2\), are the images of

\[
 f_1=(J-\alpha B_V,\ J+\alpha C_V),\qquad
 f_2=(J+\alpha B_V,\ J-\alpha C_V)
\]

in \(V\oplus V\), where \(B_V,C_V\) project the indicated maps to \(V\). Their ranks sum to at least two since their sum is \(2(J,J)\). Rank at most three of the full residual forces this sum of ranks to be two. Hence their images, viewed in the same \(V\oplus V\), span the diagonal subspace. In particular \(\alpha\ne0\) and \(C_V=-B_V\). The residual image is spanned by the chosen \(R(x,y)\) with \(x,y\in U\) and images with \(x\in U,y\in V\), because these already give dimension three. The latter images have zero \(VV\)-projection, so the full \(VV\)-projection is symmetric. But for \(x,y\in V\) it equals the skew matrix \(-v(x)\otimes B_V y+B_V y\otimes v(x)\). It must vanish, forcing \(B_V=0\) as \(v(x)\) ranges over \(V\). Then \(C_V=0\) too and the mixed ranks sum to four, a contradiction.

## The ordinary layout with counts two, two, and one

Put two terms on each of \(12\mid34,13\mid24\). For generic \(x\), let \(Y,Z\) be the kernels of the two left factors in \(y,z\), expressed in the coordinates \(s=y/x\) and \(s=z/x\), respectively. They have dimensions at least two. For each \(s\in Y\) the matrix \(N(s)\) has rank at most three, and the same holds for \(s\in Z\). This follows from annihilating one pair of slices and leaving just the other two slices and the single slice in \(w\).

The projective lines on \(\det N=0\) have the following three types up to coordinate permutations, with a fourth type in characteristic three:

| Type | Linear conditions |
| --- | --- |
| A | \(s_3=s_4=0\) |
| B | \(s_4=0,\ s_1+s_2+s_3=0\) |
| C | \(s_3=s_1,\ s_4=-s_2\) |
| D, characteristic three | \(s_1=s_2=s_3\) |

To verify completeness, put \(X=(s_1+s_2)(s_3+s_4)\), \(Y'=(s_1+s_3)(s_2+s_4)\), \(Z'=(s_1+s_4)(s_2+s_3)\). The determinant is \(X^2+Y'^2+Z'^2-2(XY'+XZ'+Y'Z')\). On \(s_4=0\) it is \(-4s_1s_2s_3(s_1+s_2+s_3)\), and on \(\sum s_i=0\) it is \(16\prod s_i\). If a line lies in no coordinate plane, the coordinate linear forms on it are nonzero. A coordinate form proportional to none of the others has a zero where the sum of the coordinates must vanish. Two such distinct zeros would force that sum to vanish on the line, which is impossible. The proportionality classes of the four forms on the line must therefore have sizes \(3,1\) or \(2,2\).

For \(3,1\) write the coordinates \((au,bu,-(a+b)u,v)\) with \(a,b,a+b\) nonzero. The determinant equals
\[
 -12ab(a+b)u^3v+4(a^2+ab+b^2)u^2v^2.
\]
It vanishes identically only in characteristic three with \(a=b\), giving D. For \(2,2\) write them \((u,au,v,bv)\). The coefficients of \(u^3v,u^2v^2,uv^3\), divided by \(-4\), are \(a(a+1)(b+1),(a+b)(ab+1),b(b+1)(a+1)\). This forces \(a,b\) to be \(1,-1\) in either order. This proves the list. In particular \(Y,Z\) are two-dimensional and fixed on the generic \(x\)-torus, since a rational map from an irreducible variety into a finite set is constant.

Let \(q(s,t)=N(s)t\), using the coefficient vector in the last mode. The image \(q(Y,Z)\) spans at most a line, annihilating the kernel of the \(w\)-factor. The short calculation below gives all possible support sizes of a generator under that condition. There is no zero image among the pairs examined.

| Pair of types | Support size if the image spans at most one dimension |
| --- | --- |
| A and A | Two, and the two coordinate planes are identical |
| B and C | Four |
| C and C | Four |
| D and D in characteristic three | Three |
| Other pairs | No such image |

For an explicit enumeration, take the bases \((e_1,e_2)\), \((e_1-e_3,e_2-e_3)\), \((e_1+e_3,e_2-e_4)\), \((e_1+e_2+e_3,e_4)\) for A through D. Fix the first basis at its representative and permute the columns of the second in all 24 ways. Form the four rows \(q(s_i,t_j)\) from the two basis vectors on each side. For types A through C the gcd of their \(2\times2\) minors has values \(0,1,2,4\). For gcd zero the nonzero rows have the supports in the table. For the pairs involving D reduce the minors modulo three and inspect the nonzero rows modulo three. This test uses integer coefficients and covers every odd characteristic as well as characteristic zero.

If \(c\) generates the nonzero image, the \(w\)-factor has coefficients proportional to \((c_i/x_i)_i\) as a vector in \(w\). Its coefficients are linear polynomials in \(x\). Multiplying by \(x_i\) for each \(c_i\ne0\) shows these products are proportional to a common quadratic polynomial divisible by \(\prod_{i:c_i\ne0}x_i\). Thus at most two coordinates of \(c\) are nonzero. The table forces A and A with identical coordinate plane, say \(U=\langle e_1,e_2\rangle\). The \(xw\)-factor is proportional to \(x_3w_4+x_4w_3\). All \(xy\)-factors on the first cut annihilate \(y\in U\), and all \(xz\)-factors on the second cut annihilate \(z\in U\). Run the same argument with \(w\) as the fixed generic row. The known \(wx\)-factor forces the same \(U\), so the \(wz\)-factors on the first cut annihilate \(z\in U\) and the \(wy\)-factors on the second cut annihilate \(y\in U\). Every term on the first two cuts thus has both \(y,z\) in the complement in its coordinate support. The single remaining term requires both \(x,w\) in the complement. Evaluate on a coordinate permutation with \(x,y\) in \(U\) and \(z,w\) in the complement. All five terms vanish and \(P=1\). This completes the proof.
