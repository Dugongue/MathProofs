# Rigidity of optimal permanent partition layouts

Write \(P_n\) for the permanent with rows as its variable blocks. A layout records the bipartition of the rows in each product. A border layout means membership in the Zariski closure of the tensors with that fixed layout, over an algebraic closure. A singleton cut isolates one row.

**Theorem.** Over every field of characteristic different from two, the optimal ordinary and geometric border layouts of \(P_4\) are exactly four copies of one singleton cut, or one copy of each of the four singleton cuts. In the second layout the four singleton factors are proportional to coordinate entries in the same column. For any \(n\ge3\) in these characteristics, the analogous description holds for every layout of \(P_n\) consisting of at most \(n\) singleton cuts. Across the three balanced cuts of \(P_4\), the ordinary and geometric border ranks are between five and six.

## The fixed-row critical locus

Work over an algebraic closure. Fix one row of \(P_4\) at \((1,1,1,1)\). Write the other rows as \(x,y,z\) and put

\[
 q(x,y)_k=\sum_{\substack{i\ne j\\i,j\ne k}}x_i y_j.
\]

The three sets of derivative equations in the unfixed rows are \(q(x,y)=q(x,z)=q(y,z)=0\). Their locus in \((\mathbb P^3)^3\) is finite. To see this, the \(4\times4\) matrix \(M(x)\) with \(q(x,y)=M(x)y\) is symmetric with zero diagonal and off-diagonal entry \(M(x)_{ij}\) equal to the sum of the two complementary coordinates of \(x\).

If \(M(x)\) has rank three, \(y\) and \(z\) are on the same line, so \(q(y,y)=0\). With \(S=\sum_i y_i\), the equations are \(e_2(y)=y_i(S-y_i)\). Thus the coordinates take at most two values. If distinct values \(a,b\) occur, \(a+b=S\). For multiplicities one and three, the repeated value is zero. For multiplicities two and two, \(a=-b\), and \(e_2\) on the three coordinates excluding one \(a\) equals \(-a^2\), which is nonzero. If all four coordinates agree, \(q(y,y)=0\) is possible exactly in characteristic three. The coordinate lines, and in characteristic three the all-ones line, each have \(\ker M(y)=\langle y\rangle\). Consequently \(x,y,z\) are all on that line.

Rank one is impossible for a nonzero symmetric zero-diagonal matrix, and \(M(x)=0\) would force \(x=0\). At rank two, over the algebraic closure \(M(x)\) has the form \(uv^{\mathsf T}+vu^{\mathsf T}\). Its zero diagonal makes the supports of \(u,v\) disjoint, so the support of \(M(x)\) is triangle-free. Applied to the triangle opposite each vertex, this shows each coordinate \(x_i\) has an opposite coordinate \(x_j=-x_i\). Up to scale and permutation this gives either \((a,-a,b,-b)\) or \((1,1,1,-1)\). In the first case the crossing block of \(M(x)\) has determinant \(-4ab\), so rank two requires \(ab=0\). Normalize to \(x=(1,-1,0,0)\). The kernel vectors have the forms \(y=(s,s,t,-t)\) and \(z=(u,u,w,-w)\). The entries of \(q(y,z)\) are

\[
 (-2tw,\ -2tw,\ 2su-2(sw+tu),\ 2su+2(sw+tu)).
\]

They cannot vanish for two nonzero kernel vectors. In the remaining type \((1,1,1,-1)\) the kernel is supported on the first three coordinates, with sum zero. As \(y\ne0\), choose \(i\) with \(y_i\ne0\). The three pair equations \(y_i z_j+y_j z_i=0\) imply \(z_j=-y_jz_i/y_i\) for \(j\ne i\) among the first three coordinates. The coordinate sum then gives \(2z_i=0\), so \(z=0\). This rules out rank two and proves finiteness.

## The obstruction for four products

Suppose \(P_4\) has a border layout of length four and that row \(i\) is absent from its singleton cuts. Specialize row \(i\) to \((1,1,1,1)\). Each cut becomes a singleton cut of the three remaining rows. Let \(m_j\) count the terms with residual singleton row \(j\). On \((\mathbb P^3)^3\), the common zero locus of all eight factors of a generic decomposition is contained in the critical locus of the specialized tensor, by the product rule.

This remains an obstruction under degeneration. Represent fixed-layout membership by a family over a discrete valuation ring, after taking a curve through the target and extending its function field to obtain the generic factors. The eight factors are sections of line bundles of fixed multidegrees. Off the generic critical locus their joint section is nowhere zero. The top Chern class vanishes there, hence is represented by a cycle supported on that critical locus by Chow localization. Closures and specialization of the supporting cycles preserve the class in the hyperplane basis and give a representative supported on the special critical locus. The latter is finite by the preceding calculation. It cannot support a nonzero class of cycles of dimension one. [Fulton, Intersection Theory, §20.3](https://link.springer.com/book/10.1007/978-1-4612-1700-8)

The class in question is

\[
 \prod_j [h_j(h_k+h_\ell)]^{m_j}
 \quad\text{in }\mathbb Z[h_1,h_2,h_3]/(h_1^4,h_2^4,h_3^4),
\]

with \(\{j,k,\ell\}\) the three remaining rows. The mixed multiplicity patterns, up to permutation, are \((3,1,0),(2,2,0),(2,1,1)\). Their products have positive coefficients at the respective exponent vectors \((3,2,3),(2,3,3),(3,3,2)\). Therefore for any missing row \(i\), all four cuts must have the same residual singleton.

If two or three distinct singleton rows occur, choose a missing row. The distinct singleton rows stay distinct under contraction, a contradiction. If exactly one singleton row \(j\) occurs and a balanced cut occurs, choose a missing row \(i\) whose partner under that balanced cut differs from \(j\). The balanced cut induces singleton equal to that partner, again a contradiction. If there are no singleton cuts, any missing row distinguishes the three balanced cuts, so all four cuts must be the same. A balanced flattening of \(P_4\) has rank six. In fact grouping monomials by the two columns on one side of the cut gives six rank-one coefficient blocks with disjoint row and column supports. The rank-at-most-four flattening locus is closed, excluding this case. This also gives the upper bound six for balanced layouts. A decomposition of smaller length across balanced cuts can be padded to length four by zero terms.

The lower bound four for unrestricted layouts follows from critical codimension eight for \(P_4\), by Xie's theorem. The common zero locus of all factors in a length-three decomposition has codimension at most six, and critical codimension at most six is closed by projectivization and upper semicontinuity. Row and column Laplace expansions realize the two stated layouts. [Xie, Dimensions of permanental varieties in arbitrary size](https://arxiv.org/abs/2609.27320)

## Singleton layouts in every order

For a layout using only singleton cuts, let \(r_i\) be the number of factors isolated in row \(i\). Such a decomposition implies that \(P_n\) vanishes on a product of row subspaces \(U_i\) of codimension \(r_i\). Conversely, vanishing on the product implies such a decomposition, since the kernel of restriction is the sum of the subspaces with a factor in the annihilators \(L_i=U_i^\perp\). Incidence over the product of Grassmannians followed by proper projection shows this property is closed. It suffices to consider \(r_i\le n\).

A common diagonal one-parameter change of the column coordinates sends every \(U_i\) in the limit to a coordinate subspace. Choose weights with all subset sums distinct, so there is a unique lowest nonzero Plücker coordinate for each subspace. The permanent scales by the product of the column scalars. Thus the incidence of vanishing persists at the limit. For the limiting coordinate subspaces, Hall's theorem applied to the allowed columns yields a subset of \(t\) rows whose union of allowed columns has size at most \(t-1\). It follows that \(\sum_i r_i\ge t(n-t+1)\). With \(\sum_i r_i\le n\), equality requires \(t=1\) or \(t=n\). In the first case one row accounts for all \(n\) terms. In the second case \(r_i=1\) for each row.

Assume \(r_i=1\) for every row. Fix any two rows \(a,b\) and contract across the other \(n-2\) hyperplanes. The resulting bilinear matrices are symmetric with zero diagonal. They lie in \(L_a\otimes V^*+V^*\otimes L_b\), with \(V=K^n\). Their span has dimension at least \(n-1\). Indeed the contraction map is, up to identifying each subset with its complementary pair, multiplication in the commutative squarefree algebra in \(n\) variables. Its image dimension cannot increase under the common diagonal degeneration of the input hyperplanes. For coordinate hyperplanes, every subset of \(n-2\) columns can be assigned to the \(n-2\) rows unless all rows forbid a common column in that subset. This is Hall's theorem again, since each row forbids one column. Hence all subsets avoiding one fixed column are in the image, giving dimension at least \(n-1\).

If \(L_a\ne L_b\), the symmetric part of \(L_a\otimes V^*+V^*\otimes L_b\) is spanned by the two squares of generators of \(L_a,L_b\), as is seen by extending those generators to a basis. Its intersection with zero-diagonal matrices has dimension at most one, because any nonzero square has a nonzero diagonal entry. This is impossible. Consequently all \(L_i\) equal a line \(\langle\ell\rangle\). The symmetric matrices in \(\langle\ell\rangle\otimes V^*+ V^*\otimes\langle\ell\rangle\) have the form \(\ell\otimes u+u\otimes\ell\). In characteristic different from two the zero-diagonal condition forces \(u\) to vanish on the support of \(\ell\). Thus \(n-1\le n-|\operatorname{supp}\ell|\), and \(\ell\) is a coordinate covector. This establishes the claimed factor rigidity.
