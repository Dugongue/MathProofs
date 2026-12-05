# Exact homogeneous border strength of modular distinctness forms

Let \(K\) have prime characteristic \(p\). Let \(D_{m,d}\) be the \(d\)-linear form on \(d\) copies of \(K^m\) with coefficient one on tuples of distinct labels and zero on all other tuples. Homogeneous strength is the least number of products of homogeneous positive-degree factors whose sum is the form. Geometric border strength uses Zariski closure over an algebraic closure.

**Theorem.** Put \(d=p+1\) and \(r=2^p-1\). For \(m\ge3r-2\), the homogeneous strength and the geometric border strength of \(D_{m,d}\) are both \(r\). In particular the rectangular quartic has strength and border strength seven in characteristic three for width at least 19. The factors in a strength decomposition may use variables from every row.

For a nonempty proper subset \(B\subset[d]\), let \(M_B=\sum_{j=1}^m\prod_{i\in B}x_{ij}\) and \(c_B=(-1)^{|B|-1}(|B|-1)!\in K^\times\). Let \(q=2r\), the number of proper nonempty subsets. The distinctness form is the pullback by the moment map \(M=(M_B)\) of

\[
 F(z)=\sum_{\substack{\pi\text{ a partition of }[d]\\|\pi|\ge2}}
              \prod_{B\in\pi}c_Bz_B.
\]

Indeed the equality-partition Möbius inversion has these coefficients and the omitted one-block coefficient is \((-1)^p p!=0\). To see the inversion directly, on a tuple with given equality classes, the coefficient factors into the sign sums of the symmetric groups on the classes, by grouping permutations by their cycles. It is one exactly when each class is a singleton. In every surviving partition choose a block that omits mode \(d\). Group terms by the chosen block. Each group has the factor \(M_B\) on the chosen modes and a multilinear factor on their complement. There are \(r\) possible chosen blocks. This gives partition rank and homogeneous strength at most \(r\) over \(K\). [Omar, Partition Rank and Partition Lattices](https://arxiv.org/abs/2208.06932)

The critical locus of \(F\) is the origin. For each nonempty proper \(B\), the derivative in \(z_B\) is \(c_B c_{B^c}z_{B^c}\) plus terms which are products of variables indexed by strictly smaller subsets of \(B^c\). As \(B\) ranges over the proper subsets, induction on \(|B^c|\) forces all \(z_B=0\). All coefficients \(c_B c_{B^c}\) are units by \(d=p+1\).

Work over an algebraic closure. At any point where \(dM\) does not have full rank \(q\), there is a nonzero vector \((\lambda_B)\) annihilating its image. For every column \(j\) and every row \(i\), one then has

\[
 \sum_{B\ni i}\lambda_B\prod_{a\in B\setminus\{i\}}x_{aj}=0.
\]

For some \(i\) the polynomial on the left is nonzero, since a nonzero \(\lambda_B\) can be detected by any \(i\in B\) and the monomials are distinct. Its monomials are indexed by the proper subsets of \([d]\setminus\{i\}\), including the empty set. There are \(r\) possibilities. For a fixed nonzero polynomial in this span, the condition at all \(m\) columns has codimension at least \(m\) in the product of independent column spaces, with an empty fiber allowed. The projective parameter space of such polynomials has dimension \(r-1\). Thus the rank-deficient locus has codimension at least \(m-r+1\), after taking the union over the finitely many \(i\).

On the full-rank locus of \(dM\), the chain rule says that \(d(F\circ M)=0\) exactly when \(M=0\). There the Jacobian criterion gives codimension \(q\) for this zero fiber. The critical locus of \(D_{m,d}\) therefore has codimension at least \(\min(q,m-r+1)\), which is at least \(2r-1\) under the hypothesis. For a homogeneous form of strength \(s\), the common zero locus of the \(2s\) factors is contained in its critical locus and has codimension at most \(2s\). The same bound holds in the border by projectivizing the critical locus and using upper semicontinuity of fiber dimension. With \(s\le r-1\) the dimension threshold is positive here, so the affine cone and projective dimension tests agree. Hence the geometric border strength is at least \(r\), completing the proof.
