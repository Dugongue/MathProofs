import Mathlib.Data.Nat.Basic

/-!
# Exact first distinguishing dimensions for marked extensions

## Statement

For a map \(f:A\to Y\) of finite complexes, write \(L_D(f)\) for the decision problem with input a finite simplicial pair \((X,A)\), of total dimension \(\dim X\le D\), asking whether \(f\) extends continuously to \(X\). The marked subcomplex \(A\) and its map are fixed. The restriction to total dimension at most \(D\) also defines a truth table. Two marks on the same \(A\) have first distinguishing dimension \(d\) if these truth tables agree for \(D<d\) and differ at \(D=d\).

Fix integers \(4\le s<r_1<\cdots<r_k\) and any finite ceiling \(B\ge r_k\). There exist a fixed finite simply connected target \(Y\), a common fixed \(A\) of dimension at most \(\max\{s-2,3\}\), and marks \(f_{\epsilon}:A\to Y\) for \(\epsilon\in\{0,1\}^k\) with the following properties.

1. Distinct marks have first distinguishing dimension \(\min\{r_i: \epsilon_i\ne\epsilon'_i\}\). There are exactly \(2^{|\{i:r_i\le D\}|}\) different truth tables through dimension \(D\) among these marks.
2. All \(L_D(f_\epsilon)\) are in P for \(D<s\). If \(d_\epsilon=\min\{r_i: \epsilon_i=1\}\), with the empty minimum \(+\infty\), then \(L_D(f_\epsilon)\) is NP-complete for \(s\le D<d_\epsilon\) and \(D\le B\).
3. If \(d_\epsilon<\infty\), then \(L_D(f_\epsilon)\) is c.e.-complete for every \(D\ge d_\epsilon\), under computable many-one reductions.

For \(k=1\), the two marks agree on every input below \(r_1\), both become NP-complete at \(s\), and differ at \(r_1\), where one is c.e.-complete and the other remains NP-complete through the prescribed ceiling \(B\). The finite target depends on \(s,r_1,\ldots,r_k,B\). The marks and the target are independent of \(X\). One can also require \(A\) and the inputs used for hardness and separation to be connected. NP-completeness and membership in P are the usual unconditional hardness and algorithm conclusions.

## Extension criterion and finite targets

Use \(K(M,n)\) for the Eilenberg–Mac Lane space that represents \(H^n(-;M)\). Let \(V\) be a finite product of these spaces and let \(E\) be the homotopy fibre of a map \(\kappa:V\to K(M,t)\) represented by a natural cup expression. Suppose the fixed mark \(A\to E\) has \(\dim A\le t-2\). Then extension over \(X\) is equivalent to finding lower classes on \(X\) restricting to the marked classes on \(A\) such that \(\kappa\) vanishes in \(H^t(X;M)\).

Indeed, extend the marked projection to \(V\) up to homotopy using representability, and make its restriction exact by homotopy extension. Lifting it to \(E\) is choosing a nullhomotopy of its composite with \(\kappa\), prescribed on \(A\). The relative obstruction lies in \(H^t(X,A;M)\). The map \(H^t(X,A;M)\to H^t(X;M)\) is an isomorphism because \(H^{t-1}(A;M)=H^t(A;M)=0\). Equivalently, an absolute nullhomotopy exists when the cup expression vanishes, and its restriction can be adjusted to the marked one because \(H^{t-1}(A;M)=0\). When \(\dim X<t\), the cup test is automatic. Realizing an exact representative of an extension up to homotopy again uses the homotopy extension property.

The groups used below are \(\mathbb Z\) and \(\mathbb F_3\). Their Eilenberg–Mac Lane spaces have CW models with finite skeleta. The homotopy fibres used below also have finite-type CW models: each is a fibration over a finite-type simply connected base with fibre \(K(M,t-1)\), and the CW construction over each base cell uses the corresponding shifted cells from a finite-type model of that fibre. All these spaces are simply connected. For each such model take a \((B+2)\)-skeleton. The inclusion into the full model is \((B+2)\)-connected. Consequently it preserves relative extension existence for every pair of dimension at most \(B\) and every mark already represented in the skeleton, by cellular approximation relative to the marked subcomplex. The marks are fixed and can be represented there by the same connectivity. Replace the finite CW skeleta by homotopy-equivalent finite polyhedra and fix simplicial representatives of the marks after finite subdivision. Homotopy equivalence and homotopy extension preserve the marked decision problems under these changes. We use the full models in the proofs and these finite approximations in the statement.

The additive class-restriction equations are polynomial-time solvable for fixed coefficient fields by Gaussian elimination, and over \(\mathbb Z\) by integer linear-system solvability in polynomial bit time. Explicitly, for a prescribed cocycle \(a\) on \(A\), the conditions on a cocycle \(u\) on \(X\) are \(du=0\) and \(u|_A=a+db\) for a cochain \(b\) on \(A\). In a fixed dimension, Alexander–Whitney cup expressions over \(\mathbb F_3\) can be computed on the input simplicial cochains in polynomial time. Their being coboundaries can be tested by a second linear solve.

## A common NP threshold in dimension \(s\)

Let \(Z_s\) be the finite approximation to the homotopy fibre of
\[
K(\mathbb F_3,2)\times K(\mathbb F_3,s-2)
\xrightarrow{\,xy\,}K(\mathbb F_3,s).
\]
Use a mark \(A_s=S^2\vee S^{s-2}\) with \(x\) equal to 1 on the first sphere and \(y\) equal to 1 on the second, and both cross-values zero when \(s=4\). The lift exists by the extension criterion. Below dimension \(s\) there are only additive conditions, so this marked problem is in P. Through dimension \(B\) it is in NP: guess the two lower cocycles over \(\mathbb F_3\), check their restrictions, and check the cup expression.

For hardness, take an AND/NOT circuit, duplicate each Boolean wire into degree-2 and degree-\((s-2)\) variables, and write its constraints as homogeneous bilinear equations over \(\mathbb F_3\) with marked anchors \(x_0=y_0=1\). For every wire use \(x_i y_0=x_0y_i\) and \(x_i y_i=x_i y_0\). These require the two values to agree and to be Boolean. Use \(x_i y_j=x_o y_0\) for an AND gate, \(x_o y_0+x_i y_0=x_0y_0\) for a NOT gate, and \(x_o y_0=x_0 y_0\) to require acceptance.

Take a wedge containing an \(S^2\) for each \(x_i\) and an \(S^{s-2}\) for each \(y_j\), including the anchored pair. For each equation \(\sum a_{ij}x_i y_j=0\) attach one \(s\)-cell along the signed sum of the product attaching maps for \(S^2_i\times S^{s-2}_j\). The cell is a cycle and \(xy\) evaluates on it as \(\sum a_{ij}x_i y_j\). To see the evaluation, first form a comparison complex with a separate product top cell for each monomial. The map of the equation cell to that complex, relative to the lower wedge, represents the sum of its product cells with coefficients \(a_{ij}\). This follows by adding their classes in the relative homotopy group and applying the relative Hurewicz map. Relative and absolute degree-\(s\) homology agree here, since the lower wedge has no homology in degrees \(s\) and \(s-1\). Each individual product cell evaluates by the cross-product formula. For \(s=4\), the two sphere species still carry distinct cohomology coordinates, and the two cross-values are zero. Thus this class vanishes exactly when the equations hold.

This is a polynomial reduction to the fixed-mark problem on finite simplicial pairs of dimension \(s\). Each gate, wire equation, and output equation uses a bounded number of sphere inclusions and product attaching maps with coefficients of bounded size. Choose a finite triangulated mapping cylinder and cone for each bounded attachment template in advance. Glue its target wedge of sphere copies to the corresponding already triangulated wire spheres. Coincident wire indices may be combined or covered by the finite list of identification patterns. Each gluing adds a bounded number of simplices, preserves the marked spheres as a fixed subcomplex, and preserves the dimension bound because the mapping cylinder of an attaching map from dimension \(s-1\) has dimension at most \(s\). The extension criterion yields the reduction.

## One independent first distinguishing dimension

For \(r>s\) put
\[
V_r=K(\mathbb Z,2)_x\times K(\mathbb Z,2)_{x'}\quad(r=2h),
\qquad
V_r=K(\mathbb Z,2)_x\times K(\mathbb Z,2)_{x'}\times K(\mathbb Z,3)_y
\quad(r=2h+3).
\]
Let \(W_r\) be the finite approximation to the homotopy fibre of \(\kappa_r:V_r\to K(\mathbb Z,r)\) with \(\kappa_r=x^h\) in the even case and \(\kappa_r=x^h y\) in the odd case. Let \(A_r=S^2\) in the even case and \(A_r=S^2\vee S^3\) in the odd case. Write \(\alpha_r\) for the mark with \((x,x')=(1,0)\) on \(S^2\), and \(\beta_r\) for the mark with \((x,x')=(0,1)\). In the odd case both prescribe \(y=1\) on \(S^3\). These projections lift because \(\dim A_r\le r-2\).

On every pair of dimension below \(r\), swapping \(x\) and \(x'\) exchanges the additive extension problems. These are the whole extension problems in that range. For \(\beta_r\), additive feasibility suffices through dimension \(B\) because one can always choose \(x=0\); then the top expression vanishes. For \(\alpha_r\), one must test the cup expression at \(r\).

An exact distinguishing input at \(r=2h\) is \(X=\mathbb{CP}^{h}\) with its \(\mathbb{CP}^1\) as \(A_r\). At \(r=2h+3\), take \(X=\mathbb{CP}^h\times S^3\) with \(A_r\) the wedge of \(\mathbb{CP}^1\) and the \(S^3\) axis. The restriction fixes the lower cohomology classes in the relevant degrees. In the first mark, \(x^h\), respectively \(x^h y\), generates \(H^r(X;\mathbb Z)\); in the second mark the cup expression is zero. Subcomplex-compatible triangulations give the required finite pairs.

## The first mark is c.e.-complete at \(r\)

Hilbert's tenth problem over the integers reduces to solvability of a finite list of homogeneous quadratic equations in integer variables \(v_0,v_1,\ldots,v_m\) with \(v_0=1\). Introduce a variable for every wire of an arithmetic circuit and write its addition and multiplication equations, its constants, and the requirement that the output vanish, multiplying linear terms by the anchor to homogenize.

For even \(r=2h\), start with a wedge \(Q_0\) of 2-spheres for the variables. If an equation is \(\sum c_{ij}v_i v_j=0\), add one 4-cell along the signed sum with coefficients \(c_{ij}\) of the \(S^2\times S^2\) top attaching maps into the indicated spheres. The two sphere inclusions can be folded onto the same sphere when \(i=j\). Call the resulting complex \(Q\). The square of the lower class \(v\) evaluates on that cell as \(2\sum c_{ij}v_i v_j\): on each product cell it is the square of \(v_i a+v_j b\), where \(a^2=b^2=0\) and \(ab=ba\) is a generator. The earlier relative cell-sum argument gives the same evaluation on the combined attachment. The equation cells freely generate \(H_4(Q;\mathbb Z)\), and \(H^4(Q;\mathbb Z)\) is their integral dual since \(H_3(Q;\mathbb Z)=0\).

Put \(P=(S^2)^{h-2}\) and start with \(M=P\times Q\). Mark the original anchor sphere. For each padding sphere in \(P\), attach a 3-cell along its based axis inclusion minus the anchor sphere inclusion. A class in \(H^2(M;\mathbb Z)\) extends over these cells precisely when every padding coefficient equals the anchor coefficient 1. Call the enlarged pair \(X\). Its relative cohomology with respect to \(M\) is concentrated in degree 3, so \(H^r(X;\mathbb Z)\to H^r(M;\mathbb Z)\) is an isomorphism. Restriction of \(x\) to \(M\) is \(\sum z_i+v\), where the \(z_i\) are the padding generators. In degree \(r\), the only surviving cup terms use every padding generator once and \(v\) twice. Hence
\[
x^h|_M=\frac{h!}{2}\left(\prod_i z_i\right)v^2.
\]
The product with \(\prod_i z_i\) identifies \(H^4(Q;\mathbb Z)\) with \(H^r(M;\mathbb Z)\). Thus \(x^h=0\) exactly when all original equations hold. The spare coordinate \(x'\) can be chosen zero.

For odd \(r=2h+3\), duplicate the integer variables as \(v_i,w_i\) with \(v_0=w_0=1\). Impose \(v_iw_0=v_0w_i\) and replace each \(v_i v_j\) by \(v_i w_j\). Form \(Q\) with the two variable species represented by 2-spheres and 3-spheres, and with 5-cells attached by sums of the \(S^2\times S^3\) product attaching maps. The evaluations of \(vw\) are exactly the left sides of the bilinear equations, by the same relative cell-sum argument. The 5-cells freely generate \(H_5(Q;\mathbb Z)\), and \(H_4(Q;\mathbb Z)=0\), so these are all the tests for \(vw=0\).

Take \(P=(S^2)^{h-1}\), start with \(M=P\times Q\), and force the padding coefficients by the same 3-cell attachments to the single 2-sphere anchor. Mark the wedge of the two original anchor spheres. The class \(y\) can be extended from \(M\) since \(H^4(X,M;\mathbb Z)=0\); on \(M\) it comes from the degree-3 class \(w\) on \(Q\). Again restriction \(H^r(X;\mathbb Z)\to H^r(M;\mathbb Z)\) is an isomorphism. Any nonzero top term must use every \(z_i\) once and one degree-2 class from \(Q\), by the dimension-5 bound on \(Q\). Therefore
\[
(x^h y)|_M=h!\left(\prod_i z_i\right)vw.
\]
The integral top group of \(M\) is freely generated by the product of the padding top cycle with the equation cycles. Vanishing of this expression is precisely the original integer solvability. The argument includes \(h=1\), when \(P\) is a point. In both parity cases, the new 3-cells only equate the padding coordinates and the existing marked degree-2 coordinate. The marked subcomplex stays fixed.

In each construction the attachment maps, products and marked subcomplexes admit an effective, dimension-preserving conversion to finite simplicial pairs. The relative extension criterion now proves the reduction. For c.e. membership of extension into a finite target, enumerate subdivisions and relative simplicial maps extending the fixed marking. The relative simplicial approximation theorem guarantees a witness for every continuous extension. The same membership proof applies to every larger dimension bound.

## Combining the thresholds

Take \(Y=Z_s\times\prod_i W_{r_i}\) and
\[
A=A_s\amalg\coprod_i A_{r_i}.
\]
On \(A_s\), use the NP mark in the \(Z_s\)-coordinate and constant marks in every other coordinate. On \(A_{r_i}\), use \(\beta_{r_i}\) when \(\epsilon_i=0\) or \(\alpha_{r_i}\) when \(\epsilon_i=1\), and constant marks in all other coordinates. Extension is equivalent to simultaneous extension of the coordinate maps.

For any one factor with obstruction degree \(t\), let \(A_*\) be its own marked block and let \(A_{\mathrm{other}}=A\setminus A_*\). The coordinate mark is constant on \(A_{\mathrm{other}}\). Work with based maps from \(X/A_{\mathrm{other}}\) and the remaining disjoint mark \(A_*\), or use relative classes in \(H^*(X,A_{\mathrm{other}})\). The class restriction conditions are still additive. The relative cup expression takes values in \(H^t(X,A_{\mathrm{other}})\). The map \(H^t(X,A)\to H^t(X,A_{\mathrm{other}})\) is an isomorphism by the exact sequence of the triple since \(H^{t-1}(A,A_{\mathrm{other}})=H^t(A,A_{\mathrm{other}})=0\). The extension criterion now applies with this relative cup expression. Relative cochains vanish on \(A_{\mathrm{other}}\), so the same polynomial checks and certificate lengths apply. This also covers \(s=4\) with extra 3-spheres, where an absolute degree-4 calculation alone need not check all marked data.

For distinct vectors, every differing coordinate agrees on every input below the least \(r_i\) where the vectors differ, by the swap argument and the constant prescriptions on the extra blocks. For that least index, take its projective witness together with all other marked blocks as isolated components. On the witness component, other coordinate maps can be constant, and each other marked block already has its prescribed map. Exactly the indicated coordinate makes the two answers differ. This gives the truth-table count.

For \(D<s\) all tests are additive. In the range \(s\le D<d_\epsilon\) and \(D\le B\), every integral factor is additive, and the finite-field factor has the NP certificate described above. Its NP-hard instances are augmented by the isolated marked blocks. At \(D=d_\epsilon<\infty\), use the corresponding integral hard instances with all other marked blocks isolated. The same reduction works at larger \(D\), and the finite-target c.e. enumeration still applies. This proves the stated complexity classification.

For a connected mark, replace the disjoint union of the \(A_i\) and \(A_s\) by their wedge at their distinguished vertices, and wedge the auxiliary blocks onto each test source at its marked vertex. All factors are pointed. In the extension criterion for any one factor, collapse the wedge of the other blocks. The quotient of \(A\) by that wedge is its own block, so the triple argument is unchanged. On a hardness or distinguishing source the chosen extension on its active component and the prescribed maps on the other blocks agree at the common vertex. All such sources are connected, and their dimensions and polynomial size bounds are preserved.

## One marked sphere when both thresholds are even

Let \(k=1\), \(s=2a\ge4\), and \(r=2h>s\). The same conclusions hold with common marked subcomplex exactly \(S^2\). Choose an odd prime \(p>a\). Replace \(Z_s\) by the finite approximation to the fibre of \(u^a:K(\mathbb F_p,2)\to K(\mathbb F_p,2a)\) and mark \(u=1\). Use the same \(A=S^2\) in both factors, with the two choices \(\alpha_r,\beta_r\) in \(W_r\).

For NP-hardness at \(s\), use homogeneous quadratic equations over \(\mathbb F_p\) with one anchor \(v_0=1\). The equations \(v_i^2=v_iv_0\), \(v_iv_j=v_ov_0\) for AND, and \(v_ov_0+v_iv_0=v_0^2\) for NOT express Boolean circuits. The quadratic 4-cell construction above and \(a-2\) padding factors give evaluations of \(u^a\) equal to \(a!\) times the quadratic rows. This scalar is invertible in \(\mathbb F_p\). The padding coefficients equal 1 by the same 3-cell attachments, and only the original anchor is marked. These are still bounded local templates. On these dimension-\(s\) sources both integral marks extend in \(W_r\). Their restrictions are purely additive, and the degree-2 axis coordinates can be chosen integrally with each padding coefficient equal to its required anchor coefficient. In particular \(x'\) extends as one such class or as zero. This gives the common NP threshold.

For c.e. hardness at \(r\), modify the earlier integral reduction by multiplying every quadratic 4-cell attaching map by \(p\), and attach the equality 3-cells along each padding axis minus \(p\) times the anchor. In the \(\alpha_r\) problem the padding coefficients are now \(p\), and the evaluations of \(x^h\) are \(h!p^{h-1}\) times the integer rows. The integral test remains equivalent to their vanishing. Independently choose the low-factor class \(u\) with anchor coefficient 1, other variable coefficients 0, and padding coefficients 0. These choices satisfy the new 3-cell equations modulo \(p\). In \(H^4\) its square vanishes since every quadratic attaching map has been multiplied by \(p\) and its padding coefficients vanish. Restriction through the 3-cell attachments is an isomorphism in degree 4. Thus \(u^a=0\) and the low factor introduces no constraint on this reduction.

To distinguish at \(r\), use \(M=(S^2)^h\), mark its first axis, and attach a 3-cell along each other axis minus \(p\) times the first. In the \(\alpha_r\) problem all other coefficients of \(x\) equal \(p\). Its top power is \(h!p^{h-1}\) times the integral top generator of \(M\), so \(\alpha_r\) fails. In the \(\beta_r\) problem one can take \(x=0\) and take \(x'\) with first coefficient 1 and other coefficients \(p\). The finite-field factor accepts by taking \(u\) to be the first-axis class, whose square is zero. Both coordinates therefore extend for \(\beta_r\). The finite approximation, the agreement below \(r\), and the upper complexity bounds are as above.

## Relation to the graph cutoff

The graph result uses the least visible prime on which two choices differ to recover the smallest distinguishing vertex count. Here the least differing marked coordinate recovers the smallest distinguishing total dimension. The projective pairs are explicit optimal witnesses, and the independent factors give an exact count of truncated truth tables. The finite-field factor adds a common NP cutoff without changing this count. The finite target, the c.e.-hard class, and the upper bounds are all part of the theorem above.

# Independent extension tests on one marked sphere

Let \(B\) be a fixed triangulated \(2\)-sphere. An input is a finite simplicial complex \(X\) equipped with an identified copy of a fixed triangulated \(2\)-sphere \(A\) as a subcomplex. Write \(E_\alpha(X)\) for extension of the fixed map \(\alpha:A\to B\). Homotopic marks have the same extension language by the homotopy extension property. We use continuous extensions, equivalently PL extensions when the mark is PL.

## The identity switch (C3)

Take the same triangulation on \(A\) and \(B\). For \(\dim X\le 4\), \(E_{\mathrm{id}}\) is c.e.-complete under computable many-one reductions, even for connected \(X\). The constant mark always extends. These two marks agree on every input of dimension at most \(2\), first disagree in dimension \(3\), and both have polynomial-time decision procedures through dimension \(3\).

The undecidability theorem for extending the identity of an even sphere is due to Filakovský, Wagner and Zhechev, in the formulation and proof of Skopenkov, Theorem 1.1. The argument below spells out the exact fixed triangulation and many-one completeness and gives an arithmetic construction for combining observations. It uses the Whitehead-product method of Čadek, Krčál, Matoušek, Vokřínek and Wagner. [Skopenkov](https://arxiv.org/abs/2008.00492), [Čadek et al.](https://arxiv.org/abs/1302.2370)

**Quadratic realization.** For any finite system of homogeneous quadratic equations

\[
Q_j(k,z_1,\dots,z_n)=\sum_{0\le i\le \ell\le n}c_{ji\ell}z_i z_\ell=0,\qquad z_0=k,
\]

there is a computable connected simplicial pair \((X,A)\) of dimension at most \(4\) for which a map \(A\to B\) of degree \(k\) extends exactly when the system has an integral solution with that value of \(k\). Start with a wedge of \(2\)-spheres \(S_i^2\), with inclusions \(\iota_i\) and \(S_0^2=A\), and attach one \(4\)-cell for each \(j\) along a representative of \(\sum_{i\le\ell}c_{ji\ell}[\iota_i,\iota_\ell]\). A map on the wedge is specified up to based homotopy by the integral degrees \(z_i\), and one can prescribe its restriction to \(A\) exactly. Write \(\iota\) for the identity class of \(S^2\). On the \(j\)-th attaching sphere, naturality and bilinearity of the Whitehead product give

\[
\sum_{i\le\ell}c_{ji\ell}[z_i\iota,z_\ell\iota]
=Q_j(k,z_1,\dots,z_n)[\iota,\iota].
\]

The Whitehead square has Hopf invariant \(\pm 2\) in \(\pi_3(S^2)\cong\mathbb Z\), hence infinite order. Extension over the cells is precisely the vanishing of all the equations.

Here the cell attachment can be represented effectively with a fixed triangulation on the bottom sphere. Use fixed triangulated spheres for the wedge, then build attaching maps from the Whitehead map, pinch and orientation reversal, taking simplicial approximations by subdividing their domains. For a simplicial attaching map \(f:P\to W\), form the order complex of the disjoint union of the two face posets by adding the relations \(q\le p\) exactly when \(q\) is a face of \(f(p)\), for \(q\) a face of \(W\) and \(p\) a face of \(P\). The two ends are \(\operatorname{sd}W\) and \(\operatorname{sd}P\). Sending \(p\) to \(f(p)\) and fixing \(q\) gives a retraction to the bottom, whose composite with inclusion is pointwise below the identity. The corresponding homotopy fixes the bottom and homotopes the inclusion of the top to the subdivided attaching map. A mixed chain entering the \(P\)-side at a face \(p\) has length at most \((\dim p+1)+(\dim P-\dim p+1)\), so the dimension is at most \(\max(\dim W,\dim P+1)\). Coning the top tests exactly the required nullhomotopy. Glue the pieces at their common bottom. The marked sphere thus has one fixed triangulation independent of the attaching maps. One may start with any fixed subdivision of the wedge spheres if a finer fixed marked triangulation is needed.

**Hardness and membership.** By the Davis–Putnam–Robinson–Matiyasevich theorem, any c.e. language reduces computably to solvability of an integer polynomial equation. The natural-number version converts to the integer version by replacing each nonnegative variable by a sum of four squares. Introduce variables for the intermediate values of addition, subtraction, and multiplication, and homogenize each resulting equation to degree two using \(k\). A constant \(a\) becomes \(a k^2\), and a linear term \(a z_i\) becomes \(a k z_i\). With \(k=1\) the systems are equivalent. Apply quadratic realization. For membership, enumerate the simplicial maps from successive barycentric subdivisions of \(X\) to \(B\), and test the degree of the restriction to the subdivided \(A\). An extension has a simplicial approximation of the same degree on \(A\), and a simplicial map passing this test can be made to agree with the fixed prescription by the homotopy extension property.

The hardness reduction can run in deterministic logspace and produce a complex with a linear number of simplices. For a fixed c.e. language of binary strings, choose a single Diophantine polynomial with an input parameter \(N\). Encode the string \(b_1\ldots b_n\) by the integer whose binary expansion is \(1b_1\ldots b_n\). Keep the input parameter symbolic and constrain it by register equations \(t_0=1\), \(t_i=2t_{i-1}+b_i\), and \(N=t_n\) before homogenizing. The fixed polynomial uses a fixed block of attachments, and each register update uses one of two constant-size attaching templates. Sphere indices and a disjoint block of vertices for each attachment can be generated by counters of logarithmic size. Thus the transducer writes a linear number of simplices with binary vertex labels without expanding the input integer into a long attaching map.

Every fixed nonzero degree \(c\) gives the same completeness result. Include a variable \(u\) for the Diophantine unit and add the quadratic equation \(k(cu-k)=0\). At \(k=c\) it forces \(u=1\), so the original system applies. The mark can be fixed on any one triangulation supporting the chosen degree map.

**Optimal source dimension.** For every fixed finite simply connected \(Y\), the map \(Y\to K(\pi_2Y,2)\) to its second Postnikov section is \(3\)-connected. In source dimension at most \(3\) a prescribed map on a subcomplex extends if and only if its image in this section extends. The relative lifting obstruction groups vanish in these dimensions. The resulting test is solvability of a restriction equation in degree-two cohomology over the fixed finitely generated abelian coefficient group \(\pi_2Y\). At the cochain level this is an integer linear system, with congruences for the finite summands, and can be solved in polynomial time. For \(A=S^2\) and \(\dim X\le 2\) the restriction is surjective since \(H^3(X,A;\pi_2Y)=0\). For the identity into \(S^2\), the cone on \(A\) is a dimension-three no-instance and the constant mark extends across it. Thus detecting the mark and detecting an undecidable language occur in successive dimensions. [Polynomial-time extension in the stable range](https://arxiv.org/abs/1211.3093)

## A difference of c.e. observations on the same sphere

Fix simplicial maps \(\alpha_2,\alpha_3:A\to B\) of degrees \(2\) and \(3\), with one common triangulation on \(A\) chosen sufficiently fine once. On connected inputs of dimension at most \(4\), the language

\[
E_{\alpha_2}(X)\ \land\ \neg E_{\alpha_3}(X)
\]

is complete under computable many-one reductions for differences of two c.e. languages. Both tests use the same source \(X\), target \(B\), and single marked subcomplex \(A\).

To reduce \(U\setminus V\), write \(Q_U(u;z)=0\) and \(Q_V(u';z')=0\) for the corresponding homogeneous quadratic systems with units \(u=1\) and \(u'=1\), as above. Use \(k\) as the degree of the only marked sphere. For \(Q_U\), add fresh variables \(b,u,v\) and equations

\[
b(b-k)=0,\qquad k(2u-b)=0,\qquad k(3v-k+b)=0.
\]

At \(k=2\), divisibility forces \(b=2\) and hence \(u=1\). At \(k=3\), it forces \(b=0\) and \(u=0\), so assigning zero to all \(z\) solves \(Q_U\). For \(Q_V\) use fresh variables and exchange \(2\) and \(3\) in its gate. Realize the joint system once by the quadratic construction. On this \(X\), degree \(2\) extends exactly when the input lies in \(U\), and degree \(3\) extends exactly when it lies in \(V\). Each map's extension language is c.e. by the same enumeration, proving the upper bound for the Boolean query. The dimension-three algorithm applies to both observations.

More generally let \(p_1,\ldots,p_t\) be distinct primes and fix maps of their degrees on one marked sphere. Any \(t\) c.e. predicates reduce simultaneously to the resulting \(t\) observations of the same connected \(4\)-dimensional source. In the block for predicate \(i\), introduce one selector \(b_j\) for each \(j\) with

\[
b_j(b_j-k)=0,\qquad k\Big(\sum_{j=1}^t b_j-k\Big)=0,\qquad k(p_jv_j-b_j)=0.
\]

At \(k=p_\ell\), the unique nonzero selector is \(b_\ell\), and \(v_i\) equals \(1\) if \(i=\ell\) and \(0\) otherwise. Use \(v_i\) as the unit in the homogeneous system for predicate \(i\). All bypassed blocks admit the zero assignment on their remaining variables. This realizes any fixed Boolean combination of finitely many c.e. predicates through those fixed maps.

## Allowing the nonzero degree to vary gives rational Diophantine feasibility

Keep the same fixed domain sphere, target sphere and source dimension bound \(4\). Change the query to whether *some* nonzero degree on the marked sphere extends. This language is polynomial-time many-one equivalent to Hilbert's tenth problem over \(\mathbb Q\), with integer polynomials encoded as lists of monomials and their binary coefficients and exponents. The equivalence also holds on connected sources. This is a different observation on the same finite object.

To see the upper reduction, a degree \(k\) mark extends exactly when there is an integral class \(a\in H^2(X;\mathbb Z)\) with \(a|_A=k\) and \(a^2=0\). The necessity follows by pulling back the generator of \(H^2(S^2;\mathbb Z)\). For sufficiency, the third Postnikov section of \(S^2\) is the homotopy fibre of the map \(K(\mathbb Z,2)\to K(\mathbb Z,4)\) representing the cup square of the universal class, up to a choice of sign. One way to check the normalization is to attach the Hopf \(4\)-cell to \(S^2\) to form \(\mathbb{CP}^2\). The square of the generator evaluates as \(1\) on that cell. The lift of \(S^2\to K(\mathbb Z,2)\) into the fibre therefore induces an isomorphism on \(\pi_3\), as well as on \(\pi_2\), and is \(4\)-connected. Thus \(a^2=0\) supplies the map on the third section, and relative lifting in dimension at most \(4\) supplies the desired map to \(S^2\). The lift on the boundary sphere represents the prescribed degree, and its boundary can be made exact by homotopy extension. [The cup-square criterion for a four-complex](https://msp.org/gtm/2012/18/gtm-2012-18-012s.pdf)

Some nonzero degree then extends exactly when there is \(b\in H^2(X;\mathbb Q)\) with \(b|_A=1\) and \(b^2=0\). In one direction, normalize the integral class rationally by its nonzero restriction. In the other direction, clear denominators to lift a nonzero integer multiple of \(b\) to an integral class. The square of that class is torsion, so scaling by the order of its square yields square zero integrally while preserving nonzero restriction. The rational condition is a linear equation and a collection of quadratic equations. Rational cohomology bases and the cup-product coefficients are computable in polynomial time by exact linear algebra on the bounded-dimensional simplicial cochains. Clear denominators and take the sum of squares of the resulting equations to obtain one integer polynomial. Over \(\mathbb Q\) its zero set is the common zero set.

For the lower reduction, compile an input polynomial into a quadratic system with unit \(k=1\) as in the proof above, now interpreted over \(\mathbb Q\). A rational solution at \(k=1\) scales to an integral solution at some nonzero integer \(k\) because the equations are homogeneous. An integral solution at nonzero \(k\) scales back to a rational solution at \(k=1\). For the polynomial size bound, use repeated squaring for binary exponents and binary doubling and addition for coefficients. Each gate equation then has boundedly many terms of bounded coefficients and is realized by one of finitely many attaching templates up to relabeling the involved spheres. Each template is triangulated once. This bounds the size and construction time of the marked complex by a polynomial in the input length.

**Completeness from a Diophantine definition of the integers.** Theorem A of the November 2026 preprint by Bhargava and Burungale states that \(\mathbb Z\) is Diophantine in \(\mathbb Q\). Using that theorem, take an integer Diophantine system and add the fixed existential definition to each variable required to be integral. Pack the rational equations into one polynomial by summing their squares. This gives a computable many-one reduction from integer solvability to \(\mathrm{HTP}(\mathbb Q)\), and therefore to the extension query with varying nonzero degree. Membership is c.e. by enumerating simplicial maps and accepting any nonzero restriction degree. The resulting c.e.-completeness uses the Diophantine definition in the November preprint. [Bhargava and Burungale, Theorem A and Corollary 1.2](https://arxiv.org/abs/2611.16130v2)

The same preprint theorem gives logspace hardness with linear-size complexes. In the register construction the equations already force all input register values to be integers even over \(\mathbb Q\). The fixed MRDP polynomial has a fixed number of integer witness variables, so adding their rational Diophantine definitions changes only the fixed block of attachments. The rest is the same linear binary register followed by homogenization.

# Counting detects a fixed marking one dimension before existence does

For every \(r\ge4\), there are a fixed finite simply connected target \(Y\), a fixed boundary \(A=S^2\vee S^{r-2}\), and two fixed prescriptions on \(A\). Their existence answers agree on every source of dimension below \(r\) and differ on one source of dimension \(r\). Their counts of relative homotopy classes agree on every source of dimension below \(r-1\) and differ on one source of dimension \(r-1\), with counts \(1\) and \(2\). All counts through dimension \(r\) are finite. A relative multiplicative error \(1\pm\varepsilon\) with \(\varepsilon<1/3\) also distinguishes the two counts on that witness.

Use \(\mathbb F_2\) coefficients, put \(n=r-2\), and let \(W\) be the homotopy fibre of
\[
xy:\ G=K(\mathbb F_2,2)_x\times K(\mathbb F_2,n)_y\times K(\mathbb F_2,n)_{y'}
\longrightarrow K(\mathbb F_2,r).
\]
On the first sphere of \(A\), fix \(x=1\) and the other coordinates zero. On the second sphere choose \((y,y')=(1,0)\) or \((0,1)\) and fix \(x=0\). The prescriptions apply separately to the two spheres even when \(n=2\). These maps to \(G\) lift to \(W\) because \(\dim A=n<r-1\) and the fibre of \(W\to G\) is \(K(\mathbb F_2,r-1)\). The lifts are unique up to homotopy over the chosen maps to \(G\).

Choose a simply connected finite CW approximation to \(W\) inducing an isomorphism of homotopy groups through \(r+1\). One may take the \((r+2)\)-skeleton of a finite-type CW model. Such a model exists by constructing the fibration over the cells of the finite-type base with a finite-type Eilenberg–Mac Lane fibre. Take a homotopy-equivalent finite simplicial model \(Y\) and choose fixed simplicial representatives of the two lifted marks on a common triangulation of \(A\). Relative obstruction theory on sources and their cylinders identifies existence and relative homotopy classes through dimension \(r\) with those for \(W\). Homotopy extension transports the chosen representatives.

For dimension \(D<r\), projection \(W\to G\) detects existence because the obstruction lies in \(H^r(X,A;\mathbb F_2)=0\). Swapping \(y,y'\) matches the projected marks. When \(D<r-1\), the projection gives a bijection on relative homotopy classes by the same argument on the cylinder. Through dimension \(r\), there are finitely many lower classes by representability over the finite field. The upper classes over each lower class form the orbit set of a torsor on \(H^{r-1}(X,A;\mathbb F_2)\) when a lift exists, so the total number is finite.

For the first differing existence answer, take \(S^2\times S^n\) with its axes marked. The lower cohomology classes are forced by their restrictions to the axes. The first mark makes \(xy\) the top generator. The second gives \(y=0\). Since \(A\) has dimension \(r-2\), vanishing of the absolute obstruction is equivalent to vanishing of the relative obstruction.

For the counting witness, take \(X=(S^n\times S^1)\vee S^2\) with the marked spheres \(S^n\times\{*\}\) and the wedge summand \(S^2\). Restriction to \(A\) is an isomorphism on cohomology in degrees 2 and \(n\), and \(H^2(X,A)=H^n(X,A)=0\). Thus either mark has exactly one lower relative homotopy class. The lifts over a fixed representative, up to homotopy over that representative, form an \(H^{r-1}(X,A)=\mathbb F_2\) torsor. For relative \(W\)-homotopy classes take orbits of this torsor under loops of the lower mapping space. Such loops have relative cohomology classes \((a,b,b')\) in degrees \(1,n-1,n-1\).

The translation of the torsor along the loop is \(ay+xb\), obtained by evaluating the obstruction along the loop circle. Its lower coordinates on \(X\times S^1_{\mathrm{loop}}\) have the form \(x+at,y+bt,y'+b't\) with \(t\) the circle generator. Taking the coefficient of \(t\) in the product gives the formula. Here \(H^{r-1}(X,A)\to H^{r-1}(X)\) is an isomorphism because restriction \(H^n(X)\to H^n(A)\) is onto and \(H^{r-1}(A)=0\). This verifies the relative translation from its absolute image. The term \(xb\) vanishes because \(x\) is supported on the wedge sphere and has zero product with positive-degree classes. For the first mark, \(ay\) is the top generator when \(a\) is the circle class. For the second mark \(y=0\). The actions therefore have one orbit and two orbits, respectively.


## Independent counting and decision observations on one target

Let \(r_1<\cdots<r_k\) be any nonempty finite list of integers at least \(4\). Build one factor as above at every \(r_i\), approximating every factor through a common finite ceiling at least \(\max_i r_i+1\). Take the product target and the disjoint union of the boundaries. On block \(i\), choose one of the two marks into factor \(i\), with all remaining factors constant. The target and boundary are fixed. There are \(2^k\) markings.

Two different markings first give unequal existence answers in dimension \(\min\{r_i: \text{their bits differ at }i\}\) and first give unequal finite relative counts one dimension earlier. For lower agreement, work factorwise. Whenever a bit differs, the respective projections have a swapping symmetry, which preserves the constant prescriptions on the other blocks. All arbitrary inputs below the relevant dimension therefore have equal answers or equal counts, respectively. For a separating source, use the appropriate witness of the first differing factor with the other marked blocks as isolated components. Each other factor has the same constant marking on the witness component, so it admits the constant extension there and has a common positive finite count. A component that consists of a marked block contributes exactly one extension. The count ratio on the witness is consequently \(2\). Thus the numbers of distinct truncated tables through dimension \(D\) in this family are
\[
2^{|\{i:r_i\le D\}|}\quad\text{for existence},\qquad
2^{|\{i:r_i-1\le D\}|}\quad\text{for finite counts through the ceiling}.
\]
For each individual counting witness one can also take \(m\) copies glued along their entire common \(A\). Fixing \(A\) makes the relative mapping space a product, so the two counts become \(1\) and \(2^m\) in the same source dimension.
-/

namespace ManinObservationSpectrum

/-- Two markings are indistinguishable using all sources through dimension `bound`. -/
def AgreeThrough {Index Source : Type*} (dimension : Source → ℕ)
    (answer : (Index → Bool) → Source → Bool) (bound : ℕ) (a b : Index → Bool) : Prop :=
  ∀ source, dimension source ≤ bound → answer a source = answer b source

/-- If sources use only visible coordinates and each coordinate has a source that
reads it at its level, truncated answer tables recover exactly those coordinates. -/
theorem agreeThrough_iff {Index Source : Type*} (level : Index → ℕ)
    (dimension : Source → ℕ) (answer : (Index → Bool) → Source → Bool)
    (usesVisible : ∀ (a b : Index → Bool) (source : Source),
      (∀ i, level i ≤ dimension source → a i = b i) → answer a source = answer b source)
    (probes : ∀ i, ∃ source, dimension source = level i ∧ ∀ a, answer a source = a i)
    (a b : Index → Bool) (bound : ℕ) :
    AgreeThrough dimension answer bound a b ↔ ∀ i, level i ≤ bound → a i = b i := by
  constructor
  · intro h i visible
    obtain ⟨source, atLevel, reads⟩ := probes i
    have hs : dimension source ≤ bound := by simpa only [atLevel] using visible
    exact (reads a).symm.trans ((h source hs).trans (reads b))
  · intro same source hsource
    exact usesVisible a b source fun i hi => same i (Nat.le_trans hi hsource)

/-- The first differing coordinate gives a witness exactly in its own dimension,
and every source of smaller dimension gives the same answer. -/
theorem first_distinguishing_dimension {Index Source : Type*} (level : Index → ℕ)
    (dimension : Source → ℕ) (answer : (Index → Bool) → Source → Bool)
    (usesVisible : ∀ (a b : Index → Bool) (source : Source),
      (∀ i, level i ≤ dimension source → a i = b i) → answer a source = answer b source)
    (probes : ∀ i, ∃ source, dimension source = level i ∧ ∀ a, answer a source = a i)
    (a b : Index → Bool) (i : Index) (different : a i ≠ b i)
    (sameBelow : ∀ j, level j < level i → a j = b j) :
    (∀ source, dimension source < level i → answer a source = answer b source) ∧
    ∃ source, dimension source = level i ∧ answer a source ≠ answer b source := by
  constructor
  · intro source hsource
    exact usesVisible a b source fun j hj => sameBelow j (Nat.lt_of_le_of_lt hj hsource)
  · obtain ⟨source, atLevel, reads⟩ := probes i
    exact ⟨source, atLevel, fun h => different ((reads a).symm.trans (h.trans (reads b)))⟩

end ManinObservationSpectrum
