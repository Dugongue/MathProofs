# Entire quiver orbit closures inside special-linear three-slice tensors

Let \(Q\) be a finite quiver, including loops, and fix a dimension vector \(\mathbf d\). There is a polynomial-size affine-linear encoding \(F\) over \(\mathbb Q\) from its representations into \(D\times D\times 3\) tensors. Write \(G=\mathrm{SL}_D(\mathbb C)^2\times\mathrm{SL}_3(\mathbb C)\) for the target group. The \(G\)-orbits in the **entire** reduced orbit closure of \(F(M)\) correspond bijectively to the quiver orbits in the reduced orbit closure of \(M\). The correspondence preserves and reflects the orbit order and one-parameter-subgroup degenerations, and hence the minimum number of successive such steps. Locally over the source closure the construction adds explicit smooth frame factors. Orbit-closure intersection for two encoded tensors is exactly isomorphism of the quiver semisimplifications. These assertions include geometric complex transporters and the reduced closure schemes.

This construction uses the recoverable-anchor method of the previous ordinary three-slice transfer. Bidirectional bridges keep the original vertex spaces identified along the entire closure. A stable determinant form keeps the third-mode normalization available at every point. The exact transporter also has an explicit factorization over every characteristic-zero coefficient field. [Ordinary three-slice transfer](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/GrochowLatticeTopTen/Quivers.md) · [Deterministic fixed-slice orbit-closure intersection](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/TensorIsomorphismFrontiers/OrbitClosure.md)

## Encoding

Use a base block \(V_v\) for each vertex \(v\). For an arrow \(e:v\to w\), include two dedicated copies \(V_{e,-}\cong V_v\) and \(V_{e,+}\cong V_w\). The arrow-end copies are distinct even for a loop. Let \(d\) be the total dimension of these data blocks. There are also four marker blocks \(H_1,\ldots,H_4\) with dimensions specified below. Zero-dimensional data blocks can be omitted.

The tensor is the triple \((I,A,C_M)\). On the four markers set \(A=\alpha_i I\) and \(C_M=\alpha_i^2 I\), where \(\alpha_i=i-1\). On every data block, \(A\) is a distinct scalar integer at least four. The remaining nonzero blocks permitted for \(C_M\) are as follows.

- For each arrow-end copy, put identity maps in both directions between it and its vertex base block.
- Put the source arrow map \(M_e\) in the block from \(V_{e,-}\) to \(V_{e,+}\).

The determinant of \(xI+yA+zC_M\) has form
\[
 f_M(x,y,z)=p_M(x,y,z)\prod_{i=1}^4 \ell_i(x,y,z)^{u_i},
 \qquad
 \ell_i=x+\alpha_i y+\alpha_i^2z ,
\]
where \(p_M\) is a monic-in-\(x\) form of degree \(d\). The four linear forms are a projective frame because any three have a nonzero Vandermonde determinant. Set \(u_i=L+i(d+1)\) and further increase \(u_4\) by \(r\in\{0,1,2\}\) so that the final side \(D=d+\sum_i u_i\) is coprime to three. Choose \(L>2(11d+12)\). The construction uses \(D=O(d+1)\), polynomial-size dense arrays and polynomial-bit rational entries.

## The determinant orbit is closed and has trivial stabilizer

Put \(F_0=\prod_i\ell_i\). Write \(f_M=F_0^L p'_M\), where the second factor has degree \(d+10(d+1)+r\le 11d+12\). Consider any nontrivial third-mode one-parameter subgroup. In a basis of eigenvectors for the induced action on linear forms, order its weights as \(w_1\le w_2\le w_3\), with sum zero and \(w_1<0\). At most one frame form lies in the line of the third eigenvector and at most two lie in the span of the last two eigenvectors. The sum of the minimum weights of the four forms is therefore at most \(2w_1+w_2+w_3=w_1\). This continues to hold when weights are repeated. Minimum weights add under multiplication because the ring of polynomials is a domain. Meanwhile the minimum weight of \(p'_M\) is at most \((11d+12)w_3\le -2(11d+12)w_1\). Consequently the minimum weight of \(f_M\) is strictly negative for every such subgroup. The Hilbert–Mumford criterion for a limit to a closed orbit gives that the nonzero affine \(\mathrm{SL}_3\)-orbit of \(f_M\) is closed. [Kempf, Instability in invariant theory](https://arxiv.org/abs/1807.02890)

The multiplicity of \(\ell_i\) in \(f_M\) lies between \(u_i\) and \(u_i+d\). These four intervals are disjoint and strictly above \(d\), the bound on any other linear-factor multiplicity. Within the fixed encoding shape, any slice change sending one of the determinant forms to another, up to scalar, must fix all four frame points. Thus its projective class is trivial. A scalar slice change in \(\mathrm{SL}_3\) acts by \(\mu^D\) on forms and satisfies \(\mu^3=1\). Since \(\gcd(D,3)=1\), preserving the form requires \(\mu=1\). In characteristic zero the stabilizer is smooth, so its identity point is the whole stabilizer scheme. The determinant orbit map from \(\mathrm{SL}_3\) is an isomorphism onto the closed orbit.

## Global normalization and exact orbit recovery

The slice determinant is a regular equivariant map for the target action, with trivial action by the first two groups. At every point of \(\overline{G F(M)}\) its value belongs to the affine orbit of \(f_M\), by closedness. The inverse determinant orbit map therefore specifies a regular unique slice normalization. After this normalization the determinant of the first slice is \(f_M(1,0,0)=1\). Multiplying on the left by the inverse first slice is an allowed \(\mathrm{SL}_D\) normalization. The remaining two slices belong to the closure of the simultaneous conjugation orbit of \((A,C_M)\). In fact the two normalizations split off factors \(\mathrm{SL}_3\) and \(\mathrm{SL}_D\) as scheme isomorphisms. On the normalized fiber the original orbit is precisely the simultaneous \(\mathrm{SL}_D\) conjugation orbit. This has the same geometric points as the \(\mathrm{GL}_D\) orbit, since a GL conjugator can be scaled to determinant one over \(\mathbb C\). Density of the original orbit after the two product splittings identifies the reduced fiber with the reduced simultaneous-conjugation closure.

For the normalized pair \((A',C')\), recover the colored block projectors by Lagrange interpolation at the distinct fixed eigenvalues of \(A\). The idempotent and orthogonality relations, the expressions for \(A'\) and the allowed block support of \(C'\), the marker scalar relations, and the two compositions equal to the identity on each bridge are polynomial identities on the dense orbit. Thus they hold on the reduced closure scheme. The ranks of the projectors are constant there, since their traces equal the original ranks. In particular, each bridge is an actual isomorphism between its recovered blocks at every point of the closure.

Choose a frame in each vertex base block and each marker block. Use the bridges to carry the vertex frames to the arrow-end copies. The resulting ambient frame conjugates the normalized pair to \((A,C_N)\) for a unique array \(N\) in these frames. Changing the vertex frames has exactly the usual quiver basis action on \(N\). Marker frames have no effect on \(N\).

For the scheme statement, the group
\[
H=\prod_{v\in Q_0}\mathrm{GL}_{d_v}\times\prod_{i=1}^4\mathrm{GL}_{u_i}
\]
embeds on the ambient blocks by repeating each vertex factor on its arrow-end copies. The simultaneous-conjugation closure is \(\mathrm{GL}_D\times^H\overline{G_Q M}\), where \(G_Q=\prod_v\mathrm{GL}_{d_v}\). Here the associated-bundle description can be checked directly in local frame charts. Project standard reference vectors onto the vertex and marker blocks, choosing coordinate minors that give bases, and then carry the vertex vectors through their bridges. The data readout is regular in such a chart. On the dense orbit its readout belongs to the source orbit of \(M\), so geometric reducedness gives that it belongs to the reduced source closure throughout the chart. Conversely the original affine embedding carries the source closure to the target closure, and arbitrary ambient frames preserve the normalized conjugation closure. These two constructions are inverse after identifying their common changes of frame by \(H\). The frame choices exist on Zariski-open charts even over test schemes, since the recovered block bundles are projective summands and the bridges are actual inverses in both directions.

Combining the normalizations, the full reduced closure is
\[
\mathrm{SL}_3\times \mathrm{SL}_D\times
 (\mathrm{GL}_D\times^H\overline{G_Q M}).
\]
In a local frame chart, the total smooth dimension added is
\[
8+(D^2-1)+D^2-\sum_v d_v^2-\sum_i u_i^2.
\]
All target orbits of the closure thus decode to source orbits. The correspondence is injective because between normalized encoded endpoints a transporter is simultaneous conjugation preserving the colored blocks and the identity bridges. It reflects the orbit order by the same full-closure result applied at any intermediate decoded endpoint.

## Exact transporter schemes over the coefficient field

Let \(E\) be any field of characteristic zero and let \(M,N\) be defined over \(E\) in the same encoding shape. There is a natural isomorphism of \(E\)-schemes
\[
\operatorname{Trans}_{G}(F(M),F(N))
\;cong\;
\operatorname{Trans}_{G_Q}(M,N)\times
\mathrm{SL}_{u_1}\times\prod_{i=2}^4\mathrm{GL}_{u_i}.
\]
Over an algebraic closure of \(E\), the frame argument shows that every third-mode determinant-form transporter between \(f_M\) and \(f_N\) is scalar. Both forms take value one at \((1,0,0)\), so there is a determinant-form transporter only when the forms are equal. In that case the determinant-form transporter scheme is trivial by the characteristic-zero smoothness of its stabilizer and \(\gcd(D,3)=1\). These scheme conclusions descend along the field extension. Hence they also hold on nonreduced test algebras. If the forms are unequal, the source transporter is empty too, since any source isomorphism extends to an ambient block conjugation and therefore preserves the determinant form.

When the forms are equal, the third-mode map is the identity on every test algebra. The first-slice identity ties the two endpoint maps to one block matrix. The projectors and the bridges force its components to be source maps \(g_v\) repeated on their copies, and independent marker maps \(\eta_i\). If vertex \(v\) appears on \(c_v\) blocks, the determinant-one equation is
\[
\left(\prod_v(\det g_v)^{c_v}\right)\left(\prod_i\det\eta_i\right)=1 .
\]
For arbitrary \(g_v\) and \(\eta_2,\eta_3,\eta_4\), let \(d_1\) be the unique required determinant of \(\eta_1\), given by the inverse of the product of their indicated determinant factors. Writing \(\eta_1=\operatorname{diag}(d_1,1,\ldots,1)s\) for \(s\in\mathrm{SL}_{u_1}\) gives the displayed scheme isomorphism, with regular inverse. The parameterization applies to the transporter scheme and does not assert a direct-product law on the stabilizer.

## One-parameter subgroups and intersection

Suppose a target one-parameter subgroup has a limit in the orbit of an encoded tensor. Since its limit is fixed by the subgroup, the third-mode subgroup fixes the limit determinant. This determinant belongs to the closed orbit of \(f_M\) with trivial stabilizer. Thus the third-mode subgroup is trivial. The first-slice identity, with invertible limit in the remaining left–right action, identifies the two filtrations on the two ambient spaces. Indeed, in the two weight filtrations the first-slice identity is filtered and its associated graded is invertible, so the filtered subspaces agree in every stage. The two other slices preserve the common filtration. Their recovered block projectors split it, and the two inverse bridge maps identify each arrow-copy filtration with the corresponding vertex filtration. The original arrow data then gives a source representation filtration. Its associated graded is exactly the quiver representation decoded from the limit.

Conversely, from a filtration of the source representation, choose a splitting and the corresponding cocharacters on the vertex spaces. Repeat each on its arrow-end copies and leave the markers constant. Let the resulting ambient cocharacter be \(P(t)\), with determinant \(t^s\). Use the common endpoint cocharacter \(t^{-s}P(t^D)\), whose determinant is one. The scalar cancels in the two-sided action and the reparametrization preserves the limit. This yields the encoding of the source associated graded, up to choice of frames. Since the whole orbit order is reflected, iterating the statement gives equality of the minimum numbers of finite one-parameter steps.

If two target orbit closures intersect, their determinant orbits agree. Slice normalization and frame decoding at a common point then yield a common source orbit-closure point. Conversely any common source point encodes to one in both target closures. For complex quiver representations, the unique closed orbit in a representation orbit closure is its semisimplification. A composition series gives the associated-graded limit, and the closed orbit theorem follows from the usual path-algebra invariant theory. Thus the fixed-slice OCI algorithm decides semisimplification equivalence on the encoded family. Directional membership on the same family retains the original quiver degeneration relation. [Le Bruyn and Procesi, semisimple representations of quivers](https://doi.org/10.1090/S0002-9947-1990-0958897-0)

This is a written proof. The input format allows an arbitrary number of arrows and vertices. The target always has three slices.
