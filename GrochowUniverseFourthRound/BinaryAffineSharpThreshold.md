# The sharp binary affine polar edge-flip threshold at full order

For an affine polar graph over \(\mathbb F_2\) on \(M=2^d\) vertices, allow arbitrary symmetric edge flips with maximum incident count \(e\), and retain all vertices. The full true labeled adjacency and its affine model can be recovered in deterministic polynomial time for \(e<M/16\), by the earlier binary affine decoder. This uniform bound is sharp for split forms of every even dimension \(d\ge6\) and for nonsplit forms of every even dimension \(d\ge8\). At \(e=M/16\) one observed graph has two different compatible true adjacency matrices on its vertex labels, both of the same quadratic form type. [Binary affine decoder](https://github.com/Dugongue/MathProofs/blob/5409632f9331d39116d1ec6f932b763780d17710/GrochowUniverseThirdRound/AffinePolarDecoding.md) [Grochow–Urisman, Question 1.9](https://arxiv.org/html/2606.26244v2#S1.SS3)

## An explicit nonlinear relabeling

Let \(Q\) have a totally singular three-dimensional subspace \(U\) with basis \(u_1,u_2,u_3\), and polar form \(B\). Such a subspace is supplied by three hyperbolic pairs. For the split form there are \(d/2\) hyperbolic pairs, and for the nonsplit form there are \(d/2-1\). Define
\[
 h(x)=(B(u_1,x),B(u_2,x),B(u_3,x)),\qquad
 f(a,b,c)=(a+b+c+bc,\ ac,\ ab).
\]
The map \(h\) is surjective by nondegeneracy. Its value is constant on a coset of \(U\), since \(U\) is totally singular. Consequently
\[
                  F(x)=x+\sum_{i=1}^3 f_i(h(x))u_i
\]
is an involution. It defines a second true graph on the original label set, by placing the label \(x\) at the point \(F(x)\).

Write \(h(x)=(a,b,c)\), \(h(y)=(a',b',c')\), and \(\delta=(\delta_a,\delta_b,\delta_c)=h(x)+h(y)\). Because every vector of \(U\) has norm zero,
\[
 Q(F(x)+F(y))+Q(x+y)=\delta\cdot(f(h(x))+f(h(y)))
 =\delta_a(1+\delta_b)(1+\delta_c).
\]
For the last equality, write \(bc+b'c'=b\delta_c+c\delta_b+\delta_b\delta_c\), and similarly for \(ac\) and \(ab\). In the dot product the terms with one of \(a,b,c\) and two of the deltas occur twice, and the three copies of \(\delta_a\delta_b\delta_c\) give one copy. The remaining terms are \(\delta_a+\delta_a\delta_b+\delta_a\delta_c\), using \(\delta_a^2=\delta_a\).

Hence the disagreement graph of the two true adjacency matrices is the disjoint union of four complete bipartite graphs \(K_{M/8,M/8}\). Each joins one fiber of \(h\) to the fiber with first bit toggled and other two bits unchanged. Split the edges of every component into two spanning \(M/16\)-regular subgraphs, using a cyclic decomposition into perfect matchings. On the first half retain the first model's entries and on the second half retain the other model's entries. On all agreements retain the common entries. The resulting observed graph differs from each true model in exactly \(M/16\) entries at every vertex. Since the two labeled adjacency matrices differ, their placements cannot be identified by an isometry respecting every input label. This proves the exact threshold for labeled recovery, and works for either fixed adjacency convention.

## When affine coordinates are supplied

A different threshold applies to the simpler problem with the coordinates of the survivors supplied. Put \(r\) for the number erased. A single observed row, translated to its origin, is then an evaluation table for \(Q\) with \(r\) erasures and at most \(e\) erroneous bits. For any two independent basis vectors \(u,v\), sum each surviving complete affine two-flat parallel to \(\langle u,v\rangle\). Its correct sum is \(B(u,v)\), and the parallel flats partition the \(M\) vectors into \(M/4\) groups. At most \(r\) groups are incomplete and at most \(e\) complete groups vote incorrectly. Therefore \(r+2e<M/4\) recovers every cross coefficient by majority. Subtract their quadratic contribution from the table. The remaining linear form is recovered by summing on parallel two-point lines in each basis direction, using the same argument with \(M/2\) groups. This proves unique polynomial-time recovery whenever \(r+2e<M/4\).

At full order the supplied-coordinate bound \(e<M/8\) is sharp even for form type. To see this, choose independent, mutually perpendicular norm-one vectors \(w_1,w_2\) and write \(\ell_i=B(w_i,\cdot)\). Such vectors exist in every split dimension \(d\ge4\), using \(e_1+f_1\) and \(e_2+f_2\) in two hyperbolic pairs. Compare \(Q\) with \(Q'=Q+\ell_1\ell_2\). The latter's polarization is nondegenerate, since relative to \(B\) it is given by \(I+w_1\ell_2+w_2\ell_1\), a square-zero perturbation of the identity. The quadratic character sum of \(Q'\) is opposite to that of \(Q\). Indeed, the sum of \((-1)^{Q(x)}\) over \(\ell_1(x)=\ell_2(x)=1\) equals the full quadratic character sum. Expand the indicator as \((1-(-1)^{\ell_1})(1-(-1)^{\ell_2})/4\); translation shows the two single linear terms change the sign of the sum, while the double term keeps the sign. Reversing the signs on that set therefore reverses the full sum. Finally their disagreement graph comprises two vertex-disjoint \(K_{M/4,M/4}\), since adjacent differences in the disagreement graph have \((\ell_1,\ell_2)=(1,1)\). Split each component into two regular halves as before. This gives identical coordinate-known observations with \(e=M/8\) for the two distinct full quadratic models.

These are written proofs. The unlabelled-input threshold is for recovery of the true placement or survivor adjacency, and the supplied-coordinate problem has its separate larger bound.
