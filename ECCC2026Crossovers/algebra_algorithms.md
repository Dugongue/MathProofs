# Determinant borders and binary rank-two completion

## 1. Exact border partition rank of the determinant

**Theorem.** In every characteristic, the absolute Zariski border partition rank of the column-separated determinant of size \(n\ge 2\) is \(n-1\) for even \(n\ge 4\), and \(n\) for odd \(n\) and for \(n=2\). Over \(\mathbb C\) the injective-norm distance from the determinant to the locus of strictly smaller border partition rank is exactly \(1\), using the standard Euclidean norm on each column space.

Partition border rank at most \(r\) means membership over the algebraic closure in the Zariski closure of the sum of \(r\) tensors each factoring across some proper bipartition of the column indices. We use the notation \(I_j\) for one side of the bipartition of term \(j\).

**A Chow specialization test.** Let \(T\) be any multilinear form on \(V_1\times\cdots\times V_n\), and put \(U_T=\{T\ne 0\}\subseteq\prod_i\mathbb P(V_i)\). Write \(M_i\) for the tautological line of the \(i\)-th factor and \(x_i=c_1(M_i^*)\). If \(T\) is in the closure of the decompositions with a specified list of bipartitions \(I_1,\ldots,I_r\), then
\[
\prod_{j=1}^r\Big(\sum_{i\in I_j} x_i\Big)=0\quad\hbox{in }\mathrm{CH}^r(U_T).
\]

To prove this, work over an algebraically closed coefficient field. The fixed-pattern decompositions form the image of a polynomial map from an affine parameter space. For a point in its closure, take the closure of the graph in the product of projective parameter space with the affine tensor space. The projection from the graph closure is proper and its image is the image closure. Choose a point above \(T\) and an integral curve through that point meeting the dense graph. The local ring at a point of its normalization over the chosen point is a DVR \(R\) with residue field the algebraically closed base field. This yields a tensor \(T_R\) specializing to \(T\) with a fixed-pattern decomposition over the fraction field \(K\). If the graph closure has dimension zero, the decomposition already exists over the base field.

Take \(U=\{T_R\ne 0\}\) in the product of the projective spaces over \(R\), so \(U\) is smooth over \(R\) and \(U_k=U_T\). On \(U_K\) the first factors of the generic decomposition form a nowhere-zero section of
\(\bigoplus_j\bigotimes_{i\in I_j}M_i^*\).
Their top Chern class is zero by the resulting trivial line subbundle. Chow specialization for a smooth scheme over a DVR sends that class to the same product on \(U_k\). The construction commutes with first Chern operations and allows this nonproper open scheme. This proves the test. [Fulton, *Intersection Theory*, §20.3](https://doi.org/10.1007/978-1-4612-1700-8)

For \(T=\det_n\), \(U_T\) is the space of ordered independent lines. The cumulative-span map to the complete flag variety is an affine bundle, obtained by choosing splittings of the successive tautological line quotients. Thus
\[
\mathrm{CH}^*(U_T)=\mathbb Z[x_1,\ldots,x_n]/(e_1,\ldots,e_n).
\]
The \(e_i\) are elementary symmetric polynomials. Here is the nonvanishing calculation in this ring. Label the \(n\)-th complex roots of unity by \(\zeta_i\) and substitute \(x_i=\zeta_i t\) into \(\mathbb C[t]/(t^n)\). This is a well-defined ring map. A random \(s\)-subset of the roots sums to zero with probability zero for \(s\in\{1,n-1\}\), and with probability at most \(c/(s(n-s)+c)\) in the other cases, where \(c=2\) for even \(n\) and \(c=1\) for odd \(n\). Indeed a zero-sum set has \(s(n-s)\) neighbors by single swaps, all with nonzero sum. Each nonzero-sum neighbor has at most \(c\) zero-sum neighbors, since the difference of the swapped roots is prescribed. The intersection of the unit circle with its translate gives at most two ordered pairs. The two pairs, when distinct, are related by antipodes, which excludes one for odd \(n\). The union bound gives a labeling where all \(\sum_{i\in I_j}\zeta_i\) are nonzero when \(r\le n-2\) for even \(n\ge 4\) or \(r\le n-1\) for odd \(n\). The image of the Chern product is then nonzero. Since there are finitely many lists of \(r\) bipartitions, closure of their union is the union of their closures, so the test gives the required border lower bound. The size-two case is matrix rank, whose bounded-rank loci are already closed. Laplace expansion gives the bound \(n\), and the Pfaffian of \(X^\mathsf{T}JX\), expanded along its first row for a standard unimodular alternating \(J\), gives \(n-1\) in even sizes \(n\ge 4\). The Pfaffian identity is integral and remains valid in characteristic two. [MathProof #4](https://github.com/Dugongue/MathProofs/blob/97cab48ab2ca92c0ba830a5573041cde985fef27/GrochowOpenProblemSolutions2/DETERMINANT-PARTITION-RANK.md)

For the metric statement, choose the compact manifold of ordered orthogonal complex lines. Sending the lines to their cumulative flag identifies it smoothly with the complex flag variety by orthogonal splitting. Its integral cohomology has the same presentation, and the same Chern-class test forces a common zero of the first factors on this compact manifold for every strictly lower-partition-rank tensor. At the corresponding orthonormal frame, the determinant has absolute value \(1\) and the other tensor vanishes. This gives injective-norm distance at least \(1\). The polynomial-image rank locus is constructible and has equal complex Euclidean and Zariski closures, so the lower bound extends to the corresponding border locus. The zero tensor realizes distance \(1\) by the Hadamard determinant inequality.

**Algorithmic consequence of ECCC TR26-299.** For a full-coordinate tensor and a specified list of bipartitions, write down the polynomial map sending the factor coordinates to the sum of the corresponding outer products. Subtract the target tensor entrywise and apply Theorem 1.3 of TR26-299. The circuit has \(O(rN)\) arithmetic gates for \(N\) input tensor coordinates and \(r\) terms. For unrestricted partition border rank with all mode dimensions at least two, there are at most \(N\) possible bipartitions and ordinary slice expansion caps the rank at the smallest mode dimension. Guess a list of at most that length and use the APS decision oracle. The counting hierarchy is closed under nondeterministic polynomial-time queries to any fixed level by using \(\mathrm{NP}\subseteq\mathrm{PP}\) relative to that oracle. A mode of dimension one makes each nonzero tensor partition rank one when there are at least two modes. This gives the unrestricted decision problem in CH, with the coefficient fields of Theorem 1.3 and Remark 6.7. The all-characteristic determinant computation above gives an exact result for the explicit family without this decision oracle. [Agarwal, Hari, Pandey and Shukla, TR26-299, Theorem 1.3 and Remark 6.7](https://eccc.weizmann.ac.il/report/2026/299/download/)

## 2. Exact constraints in approximate polynomial satisfiability

**Theorem.** Given division-free circuits over a coefficient field \(k\) for \(g=(g_1,\ldots,g_s)\) and \(f=(f_1,\ldots,f_m)\) in \(n\) variables and \(a\in k^m\), deciding whether \(a\) lies in the Zariski closure of \(f(V(g))\) over an algebraic closure of \(k\) reduces by deterministic polynomial-time many-one reduction to ordinary APS. Thus it is equivalent to APS under these reductions, and is in CH in the coefficient settings of TR26-299 Theorem 1.3 and Remark 6.7. The domain \(V(g)\) can be reducible, mixed-dimensional, or empty.

**Proof.** Fix an algebraic closure. Choose a circuit-computable binary bound \(d\ge 3\) on the degrees of all \(f_j,g_i\). For instance twice the trivial repeated-squaring degree bound suffices. Let
\[
H=1+d^{n+m+1},\qquad B=H^{n+1},\qquad E=B(H+1).
\]
Define a polynomial map \(G(x,u,v)\) with outputs
\[
\left(f(x)-a,\ v,\ uv-1,\ (vx_j)_{j=1}^n,\ (u^E g_i(x))_{i=1}^s\right).
\]
The bit length of \(E\) is polynomial in the circuit input length, so repeated squaring implements this map in polynomial time.

For each \(x\in V(g)\), substitute \(u=v^{-1}\) along \(v\ne 0\) and specialize the output at \(v=0\). This places \((f(x)-a,0,\ldots,0)\) in the closure of the image of \(G\). Taking closure over \(x\) proves the forward implication.

For the converse, put \(W=\overline{f(V(g))}\) and suppose \(a\notin W\). The affine graph of the restricted map is cut out by equations of degree at most \(d\) in \(n+m\) coordinates. The affine Bézout bound for the sum of degrees of all components and the degree bound under linear projection give \(\deg W\le d^{n+m}\). A separating equation \(h\) of degree at most \(d^{n+m}\) vanishes on \(W\) and has \(h(a)\ne0\). Here the bounded defining equations for an affine variety can be taken of degree at most its geometric degree. For \(W=\varnothing\), use \(h=1\). [Heintz, Lemma 2 and Proposition 3](https://doi.org/10.1016/0304-3975(83)90002-6)

In variables \(x,z\), the equations \(g_i=0\) and \(1-z h(f(x))=0\) have no common point and all have degree at most \(H\). The effective Nullstellensatz provides
\[
1=\sum_i b_i(x,z)g_i(x)+b_0(x,z)(1-zh(f(x)))
\]
with coefficients of degree at most \(B\). Kollár's degree bound can be applied with all input degrees bounded by \(H\ge 3\). If \(h(f(x))\) is the zero polynomial, \(h(f(x))=0\) itself separates the target from the image of \(G\). Otherwise substitute \(z=1/h(f(x))\) and multiply by \(h(f(x))^B\) to get
\[
h(f(x))^B=\sum_i a_i(x)g_i(x),\qquad \deg a_i\le E.
\]
[Kollár, *Sharp Effective Nullstellensatz*](https://doi.org/10.1090/S0894-0347-1988-0949909-6)

For each \(i\), degree-\(E\) homogenization gives a polynomial \(A_i\) with \(v^E a_i(x)=A_i(vx,v)\). Hence
\[
h(f(x))^B(uv)^E=\sum_i A_i(vx,v)u^E g_i(x).
\]
This is a relation entirely in the outputs of \(G\). At the zero output, its left side is \(h(a)^B\), while its right side is zero. Therefore the origin is outside the image closure. Ordinary APS is already the case \(s=0,a=0\), which supplies the reverse reduction. [Agarwal, Hari, Pandey and Shukla, TR26-299](https://eccc.weizmann.ac.il/report/2026/299/download/)

Andrews, Garg, de Oliveira and Schost's Theorem 1.6 gives a CH decision bound over \(\mathbb Q\) for image closure from an irreducible domain with the supplied dimension equal to one less than the output dimension. Proposition 5.2 gives an equidimensional version when every component image has that same codimension one. The reduction above works directly for unrestricted domains and output dimensions. [TR26-294, Theorem 1.6 and §5](https://eccc.weizmann.ac.il/report/2026/294/download/)

## 3. Approximate completion with an exact binary scaffold

**Theorem.** The following rational input problem is polynomial-time many-one equivalent to APS over \(\mathbb Q\). A matrix has an exactly specified \(2\times 2\) identity anchor and additional exactly specified entries in \(\{0,1\}\). A list of blank entries is designated for observation. Decide whether the all-ones vector lies in the Zariski closure of the values of these observations among rank-two completions over \(\mathbb C\). In particular the problem is in CH.

**Proof.** The anchor gives the factor chart
\[
\begin{pmatrix} I_2&B\\A&AB \end{pmatrix}.
\]
Every exactly specified entry outside the anchor becomes one polynomial equality of degree at most two in \(A,B\), and the observation map has degree at most two. Section 2 reduces this to ordinary APS.

Conversely take arbitrary APS circuits \(F\) over \(\mathbb Q\). Apply the explicit construction in MathProof #12 to the equations of the graph \(y=F(x)\). At the output representatives, its free splitting parameter is specialized to \(y_i^-=1\), so \(y_i^+=1+y_i\). The representative \(y_i^-\) is pinned to \(1\) through its scalar row first coordinate using the anchor. All exact prescribed entries remain binary. Choose the first coordinate of a fresh positive output representative row as the \(i\)-th observation. If the circuit outputs repeat a wire, use a distinct graph variable and equality for each output. The construction proves that the observed image is exactly
\[
(1+F(\mathbb C^n))\ \cap\ (\mathbb C^*)^m.
\]
Every graph point with these outputs nonzero lifts by choosing the remaining shifts outside finitely many forbidden values. Every exact matrix completion recovers a graph point with those outputs by the coordinate-ring eliminations. Because the torus is an open neighborhood of the target \(\mathbf 1\), the torus restriction preserves whether the target is in the closure. This completes both reductions. [MathProof #12, §§1–4](https://github.com/Dugongue/MathProofs/blob/97cab48ab2ca92c0ba830a5573041cde985fef27/RankTwoGeometricUniversality/PROOF.md) · [Agarwal, Hari, Pandey and Shukla, TR26-299, Theorem 1.3](https://eccc.weizmann.ac.il/report/2026/299/download/)

The closure here is taken in the observed entries while the binary anchor and the scaffold are imposed exactly. This is the fiber-first model. Taking a joint closure over scaffold and observed entries can introduce additional limits.

## Evidence and ranking

Written proofs. The determinant theorem is a plausible top-10 addition and strengthens the existing #4 to arbitrary algebraic degeneration with a sharp complex metric gap. The general constrained APS reduction and its binary rank-two equivalence are a second plausible top-10 addition, with the matrix equivalence naturally a separate corollary or a section of that same result. The federated DAG and literature checks found related tensor border-rank material and constrained image-closure precedents. Public priority remains provisional.

The algebra and algorithms routes screened TR26-294, 298, 299, 301, 309, 310, 314, 323 and 331. TR26-299 and TR26-294 supplied theorem-level results used above.

