# Closed tensor orbits from matching block dimensions

Let \(V_j=\bigoplus_{i=1}^sV_{ji}\) for \(j=1,2,3\), with \(n_{ji}=\dim V_{ji}>0\). Let \(T_i\ne0\) lie in \(V_{1i}\otimes V_{2i}\otimes V_{3i}\), and let \(T=\sum_iT_i\). Work first over an algebraically closed field of arbitrary characteristic. A tensor is polystable here if its orbit under the product of the three special-linear groups is closed in affine tensor space.

**Theorem.** Suppose each block \(T_i\) is polystable in its own three factor spaces. If the three rows \((n_{ji})_{i=1}^s\) are proportional, then \(T\) is polystable in the full factor spaces. If the rows are not proportional, an explicit block-scalar special-linear one-parameter subgroup sends \(T\) to zero in the limit, regardless of the block orbits.

## Proof of the block theorem

Suppose \(n_{ji}=r_jw_i\) for positive rational numbers \(r_j,w_i\). Let \(B\) be the identity component of the reduced kernel of the character \((z_i)_i\mapsto\prod_i z_i^{w_i'}\) on the split torus \(\mathbb G_m^s\), where \((w_i')_i\) is a primitive positive integer multiple of \((w_i)_i\). The block-scalar action of
\[
 Z=\{(z_i I_{V_{1i}},u_i I_{V_{2i}},(z_i u_i)^{-1}I_{V_{3i}})_{i=1}^s:z,u\in B\}
\]
is in the product of the special-linear groups and fixes \(T\). If \(s>1\) its characters on distinct blocks of any one mode are different. Indeed the quotient of the two scalar coordinate characters on \(B\) has exponent vector \(\mathbf e_i-\mathbf e_{i'}\), which is not a multiple of the strictly positive vector \((w_i')_i\). The one-block case already follows by hypothesis.

If the orbit of \(T\) is not closed, let \(S\) be its nonempty boundary, a closed invariant subset of the ambient representation. The optimal destabilizing subgroup theorem for \(S\) supplies a parabolic \(P\) containing the stabilizer of \(T\), and hence \(Z\), such that every maximal torus of \(P\) contains an optimal one-parameter subgroup \(\lambda\) whose limit on \(T\) lies in \(S\). Choose a maximal torus of \(P\) containing \(Z\). Then \(\lambda\) commutes with \(Z\), so its component in each mode preserves every \(V_{ji}\). [Bate, Martin, Röhrle and Tange, Theorem 4.5](https://doi.org/10.1090/S0002-9947-2012-05739-4)

On \(V_{ji}\) let \(d_{ji}\in\mathbb Z\) be the determinant exponent of \(\lambda\). Choose a common multiple \(M\) of the \(n_{ji}\), replace the parameter by \(z^M\), and on each block divide the mode cocharacter by \(z^{M d_{ji}/n_{ji}}I\). The resulting block cocharacters \(\lambda_i^0\) lie in the special-linear groups of \(T_i\). The action on \(T_i\) before this normalization is \(z^{c_i}\lambda_i^0(z)T_i\), with
\[
 c_i=M\sum_j\frac{d_{ji}}{n_{ji}}.
\]
The least exponent in \(\lambda_i^0(z)T_i\) is at most zero. A strictly positive least exponent would give zero in the orbit closure of the nonzero polystable \(T_i\). The existence of the full limit and disjoint tensor supports now give \(c_i\ge0\) for each \(i\). Since \(\sum_i d_{ji}=0\) on every full mode,
\[
 \sum_i w_i c_i=M\sum_j r_j^{-1}\sum_i d_{ji}=0.
\]
Thus every \(c_i=0\). The block limits under the normalized special-linear cocharacters therefore exist and, by polystability, lie in their original block orbits. Their direct sum lies in the full orbit, contradicting its membership in \(S\).

For the other direction, choose two nonproportional dimension rows \(n_j,n_{j'}\). Their rational hyperplanes \(\ker(n_j),\ker(n_{j'})\) sum to \(\mathbb Q^s\), because distinct codimension-one subspaces together span. Write the all-ones vector as a sum of vectors in those two kernels and clear denominators by a positive common multiple. Use the resulting entries as scalar weights on each block of the two modes. The weight sums with multiplicities \(n_{ji},n_{j'i}\) are zero, so both mode determinants are one. Every tensor block has the same strictly positive weight, giving the asserted limit zero.

## Matrix multiplication and separable coefficient fields

For a rectangular matrix multiplication block, in cyclic coordinates use
\[
 (X,Y,Z)\longmapsto \operatorname{tr}(XYZ),
 \quad
 X\in\operatorname{Mat}_{a\times b},\
 Y\in\operatorname{Mat}_{b\times c},\
 Z\in\operatorname{Mat}_{c\times a}.
\]
The sandwiching action of \(\operatorname{SL}_a\times\operatorname{SL}_b\times\operatorname{SL}_c\) fixes the form and is irreducible on each of the three factor representations, including a one-dimensional trivial factor. To see irreducibility in the general rectangular mode, the span of elementary transvections and the identity contains the off-diagonal matrix units, and the algebra they generate contains the diagonal units. Left and right multiplication therefore generate a full matrix algebra acting on that mode. The irreducible-stabilizer version of Kempf's test gives polystability of the block. For \(s\) such blocks the row-proportional condition is precisely that their triples \((a_i,b_i,c_i)\) are positive multiples of a common triple. Indeed the block dimensions are \(a_ib_i,b_ic_i,c_ia_i\), and their ratios recover the ratios of \(a_i,b_i,c_i\). [Christandl, Lysikov and Zuiddam, Lemma 63](https://arxiv.org/abs/2012.14412)

For a finite separable extension \(E/k\) one may take \(\operatorname{Tr}_{E/k}\operatorname{tr}(XYZ)\) with these matrix spaces over \(E\) viewed over \(k\). Over an algebraic closure the coefficient field splits, and the trace becomes the sum of the coordinate projections. Thus the resulting tensor is geometrically a direct sum of identical-format blocks. The criterion covers any mixture of such coefficient fields with proportional shapes. It includes multiplication of arbitrary finite-dimensional semisimple algebras over finite fields, since each simple factor has square shape and the trace pairing identifies the third bilinear mode with the third trilinear mode.

## Exact finite-residue phase recovery

Let \(k\) be finite, and let \(T/k\) have geometrically closed special-linear orbit, for instance any of the balanced sums above. Let \(O\) be a henselian DVR containing \(k\) with residue field \(k\) and fraction field \(K\). Over \(k((t))\) one can use the valuation ring of any finite extension with unchanged residue field, without restricting its ramification or separability. For any \(g=(g_1,g_2,g_3)\) over \(K\) such that \(gT\) is integral and \(d_j=\det g_j\) are units in \(O\), there exists an *integral invertible* transporter to the exact tensor \(gT\) with the same determinants \(d_j\). In particular the reductions \(\bar d_j\) are attained by an exact transporter from \(T\) to the arbitrary raw tensor \(\overline{gT}\).

Here is the torsor argument, including nonsmooth stabilizers. Multiply \(g\) on the left by the diagonal correction \(\operatorname{diag}(d_j^{-1},1,\ldots,1)\) on each mode. This reduces the problem to a determinant-one transporter over \(K\) to an integral tensor \(x\), and at the end the invertible integral correction is reversed. Write \(G=\prod_j\operatorname{SL}(V_j)\) and \(H=\operatorname{Stab}_G(T)\) as a group scheme over \(k\). The closed orbit is \(G/H\). Since its equations hold for \(x\) over \(K\) and \(O\hookrightarrow K\), the map \(\operatorname{Spec}O\to V_1\otimes V_2\otimes V_3\) given by \(x\) factors through \(G/H\).

Over the perfect field \(k\), \(H_{\mathrm{red}}\) is a smooth subgroup. The map \(G/H_{\mathrm{red}}\to G/H\) is finite radicial and surjective. This can be checked after the faithfully flat cover \(G\to G/H\), where the fibre is \(H/H_{\mathrm{red}}\), finite with a single geometric point. The given generic transporter lifts the generic point to \(G/H_{\mathrm{red}}\), so properness gives a lift over \(O\). Pull back the \(H_{\mathrm{red}}\)-torsor \(G\to G/H_{\mathrm{red}}\). Quotienting it by the identity component gives a finite étale torsor, whose generic point again has a lift by the given transporter. Its generic section extends by properness, leaving a torsor under the smooth connected identity component. Lang's theorem gives a section of its special fibre and the Henselian lifting property for smooth schemes lifts that section over \(O\). This gives the desired integral special-linear transporter before reversing the diagonal correction. [Lang's theorem](https://doi.org/10.2307/2372673)

As an immediate finite-precision consequence, a candidate over such a fraction field with unit determinants already suffices at precision one. If its output differs from an integral lift of \(S\in(V_1\otimes V_2\otimes V_3)(k)\) by elements of the valuation ideal and its determinant residues are prescribed, then those phases are attained by an exact transporter over \(k\) from \(T\) to \(S\). This is an unconditional written proof for the stated source class. Its use does not require constructing a resolving model or searching the fraction field for a candidate.
