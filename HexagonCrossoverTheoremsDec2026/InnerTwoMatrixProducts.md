# Sharp scalar multiplication counts for matrices with inner dimension two

For all positive integers \(m,n\) and all fields \(F\), the minimum cost of computing the formal matrix product \(AB\), with \(A\) of size \(m\times2\) and \(B\) of size \(2\times n\), is
\[
  mn+m+n-1.
\]
A scalar straight-line program has free affine operations over \(F\) and pays one unit for each nonscalar multiplication or division. In the division-free model the same optimum holds for formal identities over every nonzero commutative ring. Over a finite field the required outputs are polynomials or rational functions in indeterminates. In particular the exact counts for \(4\times2\) by \(2\times4\), \(5\times2\) by \(2\times5\), and \(6\times2\) by \(2\times6\) are 23, 34, and 47, respectively.

Rosowski's Theorem 2 already gives the upper count for every rectangle in a division-free program. The lower bound uses the same Sylvester rank inequality that Wu and Peng's Hexagon paper applies to active coefficient spans of bilinear algorithms. Here the spans come from factors of split quadratics in a dependence among gates. Their projections retain the information needed to deal with general scalar programs. [Rosowski, Theorem 2](https://arxiv.org/pdf/1904.07683#page=4) · [Wu–Peng, Section 2](https://hexagonmath.org/pdf/2612.00461v1#page=4)

For \(m,n\ge2\), Bläser's general multiplicative-complexity bound specializes at inner dimension two to \(3(m+n)-5\). The exact formula exceeds that bound by \((m-2)(n-2)\). For example, when \((m,n)=(6,6)\) the classical formula gives 31 and the output dimension gives 36, while the exact cost is 47. At \((3,3)\), the commutative cost of 14 compares with Burichenko's 15 for bilinear algorithms. [Bläser, journal paper](https://doi.org/10.1007/S000370050028) · [Bläser's conference abstract](https://www.wisdom.weizmann.ac.il/~oded/PSX/owr-cc98.pdf#page=17) · [Burichenko](https://www.mathnet.ru/eng/dm1804)

## 1. Reduction to a space of split quadratics

Work over an algebraic closure of \(F\), which is infinite. A formal program over \(F\) remains a formal program after scalar extension. A finite list of nonzero rational functions admits a common point of definition at which all designated divisors are nonzero. Translate that point to the origin. The homogeneous quadratic parts of the translated outputs are again the entries of \(AB\). Write \(U_d\) for the degree-\(d\) part of a gate value in its expansion at the origin. For a product \(UV\), its quadratic part is
\[
 U_0V_2+U_1V_1+U_2V_0.
\]
For a quotient \(W=U/V\) it is
\[
 W_2=(U_2-V_2W_0-V_1W_1)/V_0.
\]
Each paid gate therefore contributes at most one product of two linear forms to the span of quadratic parts. Affine operations and scalar multiplications and divisions add no products.

Let \(Y=\operatorname{span}\{(AB)_{ij}\}\), of dimension \(mn\) by the disjoint monomial supports of its generators. Choose a minimal subset \(P_1,\ldots,P_N\) of the contributed products whose span \(W\) contains \(Y\). These products are independent, since removing a dependent product leaves their span unchanged. Write \(P_j=L_jM_j\) and \(v_j=P_j+Y\in W/Y\). Put \(k=\dim(W/Y)\). To prove the bound it suffices to derive a contradiction when
\[
  k\le m+n-2.
  \tag{1}
\]
The polar form of a quadratic \(q\) is the symmetric bilinear form \(q(z+z')-q(z)-q(z')\). For
\[
  Y_C=\sum_{i,j}C_{ij}(AB)_{ij}
\]
its matrix has rank \(4\rho\), where \(\rho=\operatorname{rank}C\). Indeed, relative to the two input blocks its off-diagonal blocks are two copies of \(C\) and the transpose of those copies. A split product has polar rank at most 2. Thus each \(v_j\ne0\).

## 2. Coordinating all choices of gate factors

Make a stacked \((m+n)\times2\) matrix with rows \((A_{i1},A_{i2})\) followed by \((B_{2j},-B_{1j})\). The common zero locus of \(Y\) is the union of the pure input blocks and the rank-at-most-one stacked matrices. To see this, when both blocks have a nonzero row, vanishing of all cross minors first forces all rows of the right block to share the line of one left row, then forces all rows of the left block to share the resulting line.

Every choice of one factor per \(P_j\) defines a common linear kernel contained in this union. There are finitely many such linear kernels, and each lies in one of the three components by irreducibility. A linear space of rank-at-most-one matrices has a fixed common left line or a fixed common right line. For this, the sum of two nonzero rank-one matrices with independent left factors and independent right factors has rank two. If there are two different left lines, their common right line must then be the right line of every nonzero matrix in the space.

Choose a line \(K(1,\theta)\) avoiding the finitely many fixed right lines of the kernels lying in the rank-one component. Here \(K\) is the infinite algebraically closed field under consideration. Let \(S\) be the stacked matrices with all rows on this line. Its two input subspaces have dimensions \(m\) and \(n\). Any of the kernels which lies in the rank-one component intersects \(S\) in dimension at most one: the intersection is zero for an avoided right line, and has dimension at most one for a fixed left line.

We also choose \(\theta\) to maximize, on each input side, the projected rank of every subset of the labeled gate factors. Each such rank is maximal outside a finite set of parameters, because the factor restrictions are linear in the parameter and a nonzero minor suffices to attain the maximal rank. There are finitely many subsets of factors and two sides. Thus the necessary rank maxima hold simultaneously for infinitely many parameters, among which we can choose \(\theta\) avoiding the exceptional right lines. Any distinct parameter in this common set of rank maxima can be used as a second slice. On either input block, the two slices are complementary, since the two distinct lines in the stacked row coordinates span \(K^2\).

Choose a basis of \(W/Y\) from the quotient vectors \(v_j\), and one linear factor from each of those \(k\) gates. The common kernel of their restrictions to \(S\) has dimension at least \(m+n-k\ge2\). The elements of \(Y\) vanish on \(S\), so on this kernel every \(P_j\) vanishes. Every point of the kernel thus lies in one of the finite family of full factor-choice kernels. A linear space over an infinite field contained in a finite union of linear spaces lies entirely in one of them. By the choice of \(S\), the selected factor restrictions must span all coordinate functionals of at least one of the input blocks of \(S\). The alternatives are exclusive since \(k<m+n\).

The same side is spanned for every choice. Indeed, flipping one factor or exchanging a single gate in the quotient basis changes only one vector. The union of the two selections spans at most \(k+1<m+n\), so the side cannot change between adjacent choices. Single flips connect the factor choices within a basis, and single basis exchanges connect all quotient bases.

Call the always-spanned side the first side, of dimension \(a\), and the other side the second side, of dimension \(b\), with \((a,b)\) equal to \((m,n)\) or \((n,m)\). Write \(S_2\) for the second-side subspace of \(S\). For any choice of one factor per gate in a quotient basis, their restrictions to \(S_2\) span at most \(k-a\) dimensions. Every independent subset of quotient gates can be extended to a basis, so the bound applies to the projections of factor choices on all such subsets.

## 3. A rank bound for dependent gates

Let \(J\) be a minimally dependent set of \(s\) quotient gate vectors. Their relation gives a nonzero \(Y_C\), since the products themselves belong to the independent basis of \(W\). All \(s\) coefficients of the relation are nonzero. Let \(D\) be the span of the \(2s\) factor forms on the full input space, of dimension \(h\). Factorizing the polar form through these \(2s\) factors gives a matrix \(UHU^{\mathsf T}\), where \(U\) has rank \(h\) and \(H\) is invertible. The blocks of \(H\) are the two-by-two matrices with the corresponding relation coefficient in both off-diagonal entries. Hence
\[
  4\rho\ \ge\ 2h-2s .
\]
The image \(D_C\) of the polar form of \(Y_C\) lies in \(D\) and has dimension \(4\rho\). Its restriction to any rank-one slice on the second input side has dimension at most \(\rho\). On each such slice the stacked rows use one fixed line in their two inner coordinates. The two copies of the appropriate row or column space of \(C\) therefore restrict to multiples of a single copy. It follows that the factors of the gates in \(J\), restricted to such a slice, span at most
\[
    \dim D-\dim D_C+\rho\ \le\ s-\rho\ \le\ s-1 .
    \tag{2}
\]

## 4. Completing the lower bound by matroid intersection

We first record a consequence of (2). Let \(J\) be any subset of the gates, and write \(u=\dim\operatorname{span}\{v_j:j\in J\}\). Fix any rank-one slice for the second input block. If the two factors of every gate in \(J\) restrict to a space of dimension at most one on the slice, then all those restrictions together span at most \(u\) dimensions.

To prove this claim, choose a quotient basis \(I\subseteq J\) maximizing the span of its projected factor forms. Write \(V_j\) for the span of the two projected factors of gate \(j\). If some gate \(j\) has a projected factor direction outside \(\sum_{i\in I}V_i\), let \(I_j\) be the support of \(v_j\) in this quotient basis. For each \(i\in I_j\), removing \(i\) must decrease the span. Otherwise exchanging it for \(j\) would enlarge the span. Choose a vector of \(V_i\) outside the sum of the other basis spaces. The vectors chosen for the indices of \(I_j\) are independent: a nontrivial dependence would express one of them in the sum of the others. Together with the new direction from \(j\), they give projected span dimension at least \(|I_j|+1\) for the minimally dependent set \(I_j\cup\{j\}\). This contradicts (2). Thus all projected factors in \(J\) are spanned by those of \(I\), giving the claimed bound because each basis gate contributes at most one dimension.

Apply Edmonds's matroid intersection theorem to the two labeled factors per gate. The first linear matroid represents both factors of gate \(j\) by \(v_j\). The second represents each factor by its restriction to \(S_2\). By the coherent-side argument every common independent set has size at most \(k-a\). Hence some subset of the ground set has first-matroid rank \(t\), with the complement having second-matroid rank \(r\), and
\[
       t+r\le k-a\le b-2 .
       \tag{3}
\]
Let \(Q_0\subseteq W/Y\) be the span of the quotient vectors from the subset. Gates outside this quotient subspace have both factor labels in the complement. [Schrijver, Chapter 41](https://page.math.tu-berlin.de/~felsner/Lehre/SemMatS/Literatur/1-A.3.b.pdf#page=1)

By the choice of the slice parameter, the same set of factor labels has projection rank \(r\) on a second rank-one slice at a distinct parameter. These two second-input subspaces are complementary in the full second input block. Restricting linear forms to both subspaces is therefore injective. The second-input components of the factors of gates outside \(Q_0\) span at most \(2r\) dimensions in the full second-input dual.

For gates in \(Q_0\), consider the restriction map
\[
       q\colon Q_0\longrightarrow \operatorname{Sym}^2(B_{\rm side}^*) ,
\]
where \(B_{\rm side}\) denotes the full second input block after the sides have been named. This map keeps the pure-second-input quadratic part. It is well-defined on quotient vectors because the outputs vanish on pure input blocks. Write \(s=\operatorname{rank}q\). Choose \(s\) gates whose pure quadratics form a basis of its image. Their second-input factors span a space \(U\) of dimension at most \(2s\). Every nonzero pure quadratic of any gate in \(Q_0\) lies in \(\operatorname{Sym}^2(U)\). If a nonzero product of two linear forms lies in this polynomial subring, both factors belong to \(U\). Indeed, extend a basis of \(U\) to one of the full dual and grade by total degree in the added variables. The degree of a nonzero product is the sum of the degrees of the factors. Thus every gate in \(Q_0\) with nonzero pure quadratic uses only second-input factor components from \(U\).

The remaining gates in \(Q_0\) have quotient vectors in \(\ker q\), whose dimension is \(t-s\). Each has at most one nonzero second-input factor component, because its restricted product is zero in an integral domain. The consequence of (2) now shows that their projections onto either rank-one slice span at most \(t-s\) dimensions. Using the two distinct slices again, the full second-input factor components of these gates span at most \(2(t-s)\) dimensions.

All second-input factor components consequently span at most \(2r+2s+2(t-s)=2(t+r)<2b\) dimensions by (3). Take a nonzero second-input vector annihilated by all of them. Every gate has zero polar contraction against this vector. For the actual output quadratics, such a contraction returns its matrix product with an arbitrary first-input matrix. A nonzero second input always admits a first input giving a nonzero product, as can be seen by selecting one nonzero row or column with a coordinate matrix. This contradiction proves the lower bound.

## 5. Attaining the count

Write \(A\)'s row \(i\) as \((a_i,b_i)\) and \(B\)'s rows as \((e_j)\) and \((g_j)\). Precompute the \(n-1\) shared products \(Q_j=g_j(e_1+e_j)\) for \(2\le j\le n\). In row \(i\) form \(P_i=a_i(e_1+b_i)\). Emit
\[
\begin{aligned}
 (AB)_{i1}&=P_i+b_i(g_1-a_i),\\
 (AB)_{ij}&=(a_i+g_j)(b_i+e_1+e_j)-P_i-Q_j \qquad (2\le j\le n).
\end{aligned}
\]
Expansion proves the identities over any commutative ring. The schedule uses \(m(n+1)+(n-1)\) products. For \(4\times2\) by \(2\times4\) it uses three shared products and five per row. For \(5\times2\) by \(2\times5\) it uses four shared products and six per row. For \(6\times2\) by \(2\times6\) it uses five shared products and seven per row. If a formal division-free program over a nonzero commutative ring used fewer nonscalar products, reduction modulo a maximal ideal would yield a forbidden program over its residue field.
