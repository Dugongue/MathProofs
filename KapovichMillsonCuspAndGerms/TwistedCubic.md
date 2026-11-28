# The twisted cubic cannot occur with one torus boundary

**Theorem.** Let \(M\) be a compact connected orientable three-manifold whose boundary is empty or a single torus. At an irreducible complex \(\mathrm{SL}_2\)-character, the completed local ring of its natural character scheme cannot be the completed local ring of the affine cone over the twisted cubic, even times an arbitrary smooth germ. In particular no one-cusped orientable hyperbolic three-manifold realizes this cone at an irreducible character. This excludes both central and noncentral peripheral images.

The same conclusion holds for every rational normal curve cone of embedding dimension at least four, and every cone over a smooth projective curve of genus \(g\) embedded by a line bundle of degree at least \(3g+5\). A linear cut of the twisted cubic cone can be a critical locus. A single torus boundary imposes a further compatibility on the quadratic equations of the *entire* character germ.

With any number of boundary tori, if the peripheral image on each is noncentral, a rational normal cone of embedding dimension \(r\ge4\) requires at least \(r\) tori. More precisely the kernel of the first-order boundary restriction must lie entirely in the smooth-factor directions. For a knot in \(S^3\), the twisted cubic cone is excluded at every character, including reducible ones.

## 1. Quadratic equations from the primary obstruction

Fix an irreducible representation \(\rho\) and put \(E=\mathfrak{sl}_2(\mathbb C)_{\operatorname{Ad}\rho}\), viewed as a flat local system on \(M\). Its pairing \(\kappa(A,B)=\operatorname{tr}(AB)\) is nondegenerate. Put
\[
 V=H^1(M;E),\qquad B=\ker\bigl(H^2(M;E)\longrightarrow H^2(\partial M;E)\bigr),
 \qquad K=\ker\bigl(V\longrightarrow H^1(\partial M;E)\bigr).
\]
At an irreducible point the effective conjugation group \(\mathrm{PGL}_2\) acts freely and the character scheme has an étale slice of the full representation scheme. This identifies \(V\) with the tangent space and identifies the character deformation functor over local Artinian complex rings with representations modulo conjugation near \(\rho\). [Heusener–Porti, *The scheme of characters in \(\mathrm{SL}_2\)*](https://arxiv.org/abs/2210.13888)

Write the minimal completed local presentation as \(\widehat{\operatorname{Sym}}(V^*)/I\), and \(I_2\) for the space of quadratic terms of elements of \(I\). Then \(I_2\) is precisely the span of the components of the primary obstruction
\[
 V\longrightarrow H^2(M;E),\qquad v\longmapsto \tfrac12[v,v].
 \tag{1}
\]
Here \([\ ,\ ]\) is the Lie bracket combined with the cohomological cup product. To see the equality of quadratic spaces, for every subspace \(L\subseteq\operatorname{Sym}^2(V^*)\) use the local algebra with maximal ideal cube zero, degree-one part \(V^*\), and degree-two part \(\operatorname{Sym}^2(V^*)/L\). The universal first-order character lifts to this algebra exactly when \(I_2\subseteq L\), by the minimal presentation. It lifts exactly when the coefficient quadrics of (1) lie in \(L\), by the second-order group deformation computation. In that computation write a deformed matrix as \(\exp(u(g)+w(g))\rho(g)\), with \(u\) of degree one and \(w\) of degree two. The first relation is the cocycle equation for \(u\). The second asks for a coboundary cancelling \(\frac12[u(g),\operatorname{Ad}\rho(g)u(h)]\), by the Baker–Campbell–Hausdorff formula modulo degree three. The obstruction computed on the group can be tested on \(M\), since attaching cells of dimensions at least three gives \(M\to K(\pi_1(M),1)\) and induces an injection on degree-two cohomology with these coefficients. Representatives may be chosen over the test algebras in the étale slice, since each is strictly Henselian. Varying \(L\) proves the claimed equality of subspaces. The same argument applies to the boundary group and is natural under restriction.

## 2. Boundary obstruction and a partial gradient

Suppose first that \(\partial M=T^2\). The image \(\Lambda\) of \(V\) in \(H^1(T;E)\) is Lagrangian for the skew pairing induced by \(\kappa\) and the orientation of \(T\). Indeed, in the long exact sequence of the pair, the connecting map after that restriction is its dual under Poincaré–Lefschetz duality and the boundary pairing. Thus the image equals its own orthogonal complement. Also, the dual of \(H^2(M;E)\to H^2(T;E)\) is the connecting map \(H^0(T;E)\to H^1(M,T;E)\). Exactness therefore gives a perfect pairing
\[
 B\times K\longrightarrow\mathbb C
\]
by pairing the first factor with a lift of the second to \(H^1(M,T;E)\). Its value is independent of the lift. These statements follow from naturality of the relative cup pairing and the boundary orientation formula. When \(\partial M\) is empty, take \(\Lambda=0\), \(K=V\), and the ordinary Poincaré pairing instead.

**Noncentral boundary.** If a boundary generator has noncentral image \(A\), then a commuting matrix near the second image \(D\) is uniquely \(uI+vA\) with determinant one. The centralizer in the full matrix algebra is precisely this two-dimensional space, since a nonscalar \(2\times2\) matrix has a cyclic vector. It varies as a vector bundle near \(A\). The determinant equation in its fibres has nonzero derivative in the direction of the invertible matrix \(D\), where the derivative is \(2\det D\). So the torus representation scheme is smooth there. Every first-order boundary deformation therefore lifts to second order, and restriction of (1) to the boundary is zero. The common centralizer in \(\mathfrak{sl}_2\) has dimension one. By duality and Euler characteristic on \(T\), \(\dim H^1(T;E)=2\), so \(\operatorname{codim}_V K=1\). If the two standard generators both have central image then so does the peripheral group, so this argument treats every noncentral peripheral image.

**Central boundary.** Here \(H^1(T;E)=\mathfrak{sl}_2\oplus\mathfrak{sl}_2\) and \(\dim\Lambda=3\). Choose an oriented basis of the two torus generators. Their commuting relation, expanded at scalar matrices, has leading equation
\[
 [A(v),D(v)]=0,
\]
where \((A(v),D(v))\) is the linear restriction of \(v\) to the boundary. This leading equation vanishes on the tangent cone of the character germ. It follows either by expanding the boundary matrices in a slice or by restricting (1), whose boundary value on the torus is the bracket of the two infinitesimal holonomies up to a fixed nonzero factor. In \(\mathfrak{sl}_2\) commutation is equivalent to linear dependence of the two vectors, since the bracket gives an isomorphism \(\bigwedge^2\mathfrak{sl}_2\to\mathfrak{sl}_2\).

Assume now that the tangent cone is irreducible and spans \(V\), as it does for the cones in the theorem with any smooth stabilization. The Zariski closure of its linear image spans \(\Lambda\) and consists of dependent pairs. We claim that **all** pairs in \(\Lambda\) are dependent. Identify the projectivized locus of dependent pairs with the Segre \(\mathbb P^2\times\mathbb P^1\) in \(\mathbb P^5\). If the projective plane \(\mathbb P\Lambda\) is not contained in it, some defining Segre quadric restricts nontrivially to that plane. An irreducible subvariety spanning the plane and contained in this quadric must be an irreducible conic. For that conic, the degrees of its two projections to the Segre factors sum to two. If either projection is constant, its span lies in a linear fibre of the Segre, which contradicts the assumption on the plane. Otherwise both projection degrees are one. Its parametrization then has the form
\[
 [s:t]\longmapsto [(s e_1+t e_2)\otimes(s f_1+t f_2)]
\]
for independent vectors \(e_1,e_2\in\mathfrak{sl}_2\) and a basis \(f_1,f_2\) of the two-dimensional factor. Changing that basis scales the boundary skew pairing by its determinant. In the resulting coordinates the plane is spanned by \((e_1,0),(e_2,e_1),(0,e_2)\). The boundary skew pairing on the three pairs of these vectors is, up to sign, \(\kappa(e_1,e_1),\kappa(e_1,e_2),\kappa(e_2,e_2)\). Their vanishing would give a totally isotropic two-dimensional subspace for a nondegenerate form in dimension three. Such a subspace cannot be contained in its own one-dimensional orthogonal complement. This proves the claim. In particular (1) restricts to zero on the boundary also in the central case, and now \(\operatorname{codim}_V K=3\).

**The partial gradient.** In all three cases the primary obstruction has values in \(B\). The pairing above shows that its coefficient quadrics are
\[
 v\longmapsto \tfrac12\int_M\kappa\bigl(\widetilde k\wedge[v,v]\bigr),\qquad k\in K,
 \tag{2}
\]
where \(\widetilde k\) is a relative lift, and notation for cohomology classes can be interpreted using flat de Rham representatives. Polarization gives a tensor on \(K\times V\times V\) symmetric in the last two slots. It is also symmetric under interchanging the first two slots when both belong to \(K\): use relative representatives for both, and use invariance of the trace pairing and the cyclic permutation rule for three degree-one forms. Consequently this tensor extends to a symmetric trilinear form on \(V\), by choosing a complement of \(K\) and defining its values on three complement arguments arbitrarily. If \(F\) is one sixth of its diagonal cubic, (2) is \(D_k F\). Thus the tangent quadratic ideal satisfies the compatibility
\[
 I_2=\operatorname{span}\{D_kF:k\in K\}
 \quad\text{for one homogeneous cubic }F,\qquad
 \operatorname{codim}_V K\le3.
 \tag{3}
\]
Only primary obstruction and duality are needed for (3). No description of the higher-order Kuranishi equations is required.

## 3. The twisted cubic has no such partial gradient

Write \(V=N\oplus S\), where \(N\) is the four-dimensional cone coordinate space and \(S\) is the space of smooth factor directions. Then \(I_2\) is independent of \(S\). Let \(H\) be the image of \(K\) in \(N\) and put \(d=\dim H\). We have \(d\ge1\). For each \(w\in K\cap S\), the quadric \(Q_w=D_w F\) is independent of \(S\), and for all \(k\in K\),
\[
 D_k Q_w=D_w D_k F=0.
\]
Thus \(Q_w\) is a quadric on \(N/H\) lying in \(I_2\). The cone is irreducible and has no linear equations, so \(I_2\) contains no nonzero reducible quadric. In particular \(Q_w=0\) if \(d\ge2\), because it then depends on at most two variables. If \(d=1\), the subspace of \(I_2\) killed by differentiating along \(H\) has dimension at most one. To check this, use coordinates \(a,b,c,d_0\) with
\[
 q_1=ac-b^2,\qquad q_2=ad_0-bc,\qquad q_3=bd_0-c^2.
\]
For a nonzero vector \((a,b,c,d_0)\) the gradients of these quadrics at that vector have rank at least two. If \(a\ne0\), use \(q_1,q_2\) and their third and fourth entries. If \(d_0\ne0\), use \(q_2,q_3\) and their first and second entries. If \(a=d_0=0\), use \(q_1,q_2\), which are independent since \((b,c)\ne(0,0)\). The kernel of directional differentiation on their span has therefore dimension at most one.

For \(d=1\), the span in (3) now has dimension at most two. For \(d=2\), it has dimension at most two since the smooth kernel contributes zero. Both contradict \(\dim I_2=3\). For \(d\ge3\) choose the splitting \(V=N\oplus S\) so that \(H\) lifts into \(K\) as pure normal directions. This does not change \(I_2\), since it depends on the quotient by \(S\). The cubic \(P=F|_N\) therefore satisfies \(D_hP\in I_2\) for \(h\in H\). The following calculation shows that for every hyperplane \(J\subset N\), the only such derivatives along \(J\) are zero.

Under the natural \(\mathrm{GL}_2\)-action on the twisted cubic cone, a hyperplane functional corresponds to a binary cubic. Over \(\mathbb C\) its root multiplicities give exactly three possibilities, with representatives \(d_0\), \(b\) and \(d_0-a\). Use the ordered bases of the corresponding hyperplanes given by directional derivatives \((\partial_a,\partial_b,\partial_c)\), \((\partial_a,\partial_c,\partial_{d_0})\) and \((\partial_a+\partial_{d_0},\partial_b,\partial_c)\), respectively. In each case denote the coefficients of the three derivatives of \(P\), in the fixed basis \((q_1,q_2,q_3)\), by the three rows \(A_i,B_i,C_i\). Symmetry of mixed derivatives gives the following eliminations.

| Hyperplane functional | Comparing derivatives \(1,2\) | Comparing derivatives \(1,3\) | Comparing derivatives \(2,3\) |
| --- | --- | --- | --- |
| \(d_0\) | \(A_1=0,\ B_1=-A_2,\ B_2=A_3\) | \(A_2=0,\ C_1=-2A_3,\ C_2=0\) | \(-A_3b-2B_3c=4A_3b+C_3d_0\) |
| \(b\) | \(A_1=A_2=B_2=0,\ B_1=-2A_3\) | \(A_3=C_1=C_2=0\) | \(B_3b=-2C_3c\) |
| \(d_0-a\) | \(A_3=B_2=0,\ B_1=-A_2,\ B_3=-2A_1\) | \(A_1=C_1=C_2=0,\ C_3=-A_2\) | \(-A_2a=-A_2d_0\) |

Comparing coefficients in the last column gives zero for every remaining coefficient. This proves the hyperplane claim. If \(d=3\), apply it to \(H\). If \(d=4\), apply it to any three-dimensional subspace to see that the derivative span has dimension at most one. In either case (3) is impossible, since the derivatives in \(K\cap S\) already vanish. This proves the twisted cubic obstruction.

One linear cut still suffices in the purely algebraic slicing problem. Cutting by \(d_0-a=0\) gives a projective section consisting of the three points for which the cube of the affine parameter is one. These three points are noncollinear in the section plane, by the independence of the evaluations of \(1,z,z^2\) at the three parameters. The restricted quadrics \(ac-b^2,a^2-bc,ab-c^2\) are independent and vanish at those points. After projectively moving the points to the three coordinate points, they span the products of pairs of distinct coordinates and generate the entire restricted ideal. The affine section is the three coordinate axes, the critical locus of the product of the three coordinates. This accounts for the difference between the single-cut algebraic bound and the single-torus realization problem.

## 4. Higher-degree curve cones

For the higher curve cones the same argument up to (3) applies, since the tangent cone is again irreducible and spans \(V\). Let \(r=\dim N\ge5\). Keep \(H\) and the splitting notation above. Now \(\dim(N/H)\le3\). The quadrics arising from \(K\cap S\) are again in \(I_2\) and on \(N/H\). When \(\dim(N/H)\le2\) they vanish. When \(\dim(N/H)=3\) they span a space of dimension at most one, since any two-dimensional linear system of ternary quadrics over \(\mathbb C\) has a degenerate member. To verify this, restrict the determinant of the symmetric coefficient matrix to its projective parameter line. It is either identically zero or a homogeneous cubic on the line with a zero. A degenerate ternary quadric over \(\mathbb C\) factors, which would contradict primeness of the cone ideal and absence of linear forms. Thus \(\dim I_2\le r+1\) in (3).

For the degree-\((r-1)\) rational normal cone, \(\dim I_2=\binom{r-1}{2}\), which exceeds \(r+1\) for \(r\ge6\). For \(r=5\) this dimension is six. If \(\dim(N/H)\le2\), (3) could contribute at most \(\dim H\le5\). Otherwise \(\dim H=2\) and the one possible smooth contribution gives at most three. Both cases are impossible. For the stated higher-degree embeddings of curves, the quadratic multiplication map for the line bundle is surjective by Green's \(H^0\) lemma. Riemann–Roch gives
\[
 \dim I_2=\binom{r+1}{2}-(2r+g-1),\qquad r\ge2g+6.
\]
This exceeds \(r+1\), since \(\binom{r+1}{2}-3r-g\) is positive at \(r=2g+6\) and increasing thereafter. This completes the proof for all the stated cones. [Green's multiplication lemma](https://doi.org/10.4310/jdg/1214438426)

## 5. At least \(r\) noncentral cusps for a rational normal cone

Suppose there are \(c\) boundary tori and every peripheral image is noncentral. The noncentral proof of §2 gives vanishing of the boundary primary obstruction at each torus, without a bound on \(c\). In the sum of the boundary cohomologies the global image is Lagrangian and has dimension \(c\). The partial gradient representation in (3) therefore holds with \(\operatorname{codim}_V K=c\). The twisted-cubic calculation of §3 rules out every case with \(d\ge1\). Hence \(K\subseteq S\), so \(c\ge4\) in the twisted-cubic case.

For every rational normal cone of embedding dimension \(r\ge5\), we show again that \(H=0\). For a nonzero direction \(h\in N\), the linear map
\[
 I_2\longrightarrow N^*,\qquad Q\longmapsto D_hQ
\]
has rank at least \(r-2\). In fact let \(x_0,\ldots,x_{r-1}\) denote the successive binary monomials of degree \(r-1\), used as the coordinates of the cone. The coordinate expressions \(h_iw_j+w_ih_j\) for a vector \(w\) annihilating \(D_hI_2\) must be equal whenever the index sum \(i+j\) is equal, since \(I_2\) contains the differences of such quadratic monomials. Using the \(\mathrm{GL}_2\)-action, arrange \(h_0\ne0\). This is possible because the pure powers of binary linear forms span the degree-\((r-1)\) forms. Comparing index pairs \((0,j)\) and \((1,j-1)\), successively for \(j=2,\ldots,r-1\), determines \(w_j\) from earlier \(w_i\) and \(w_0,w_1\). The annihilator therefore has dimension at most two.

If \(1\le d< r-2\), choose \(0\ne h\in H\). The derivatives in \(K\cap S\) contribute quadrics killed by \(D_h\), by the mixed derivative identity in §3. The other \(d\) directions in \(K\) could give rank at most \(d\) under \(D_h\), in contradiction to the rank bound just shown. If \(d\ge r-2\), then the derivatives from \(K\cap S\) are quadrics in at most two variables, hence zero as before. The remaining \(d\le r\) derivatives cannot span the \(\binom{r-1}{2}>r\) cone quadrics. This again forces \(H=0\). In particular boundary restriction induces an injection
\[
 V/S\ \hookrightarrow\ H^1(\partial M;E)/r_1(S),
\]
where \(r_1\) denotes that restriction. Since its rank on \(V\) is \(c\), this gives \(c\ge r\). The statement concerns actual regular peripheral equations and is strictly stronger than the algebraic count \(r-3\) of arbitrary critical-slice equations.

For the quadratic rational normal cone (\(r=3\)), the same method gives \(c\ge2\) when all peripheries are noncentral. Indeed, if \(c\le1\), then \(\dim H\ge2\). Smooth derivatives in \(I_2\) vanish because they would depend on at most one variable. The remaining derivative map \(H\to I_2=\mathbb C Q\), where \(Q\) is the nondegenerate quadric, must be onto. Choose two directions in \(H\), one nonzero direction \(h'\) in its kernel and one direction \(h\) whose derivative is \(Q\). Mixed derivatives give \(D_{h'}Q=0\), which contradicts nondegeneracy.

## 6. Reducible characters of knots in \(S^3\)

Let \(M\) be a knot exterior in \(S^3\). It has the integral homology of a circle, and the meridian generates its abelianization. Every reducible character is represented by a diagonal representation \(\rho=\lambda\oplus\lambda^{-1}\), with \(\lambda\) an abelian character. Thus the reducible characters constitute a line with meridian trace as coordinate.

At a central representation, twisting by that central character moves the point to the trivial representation. The tangent space to the entire representation scheme at the trivial representation is \(H^1(M;\mathbb C)\otimes\mathfrak{sl}_2\), of dimension three. The closed abelian representation subscheme is a copy of \(\mathrm{SL}_2\) by the abelianization. Hence the full local ring has dimension at least three and embedding dimension three, so it is regular. The abelian subscheme has the same dimension and must be the whole germ, since a nonzero ideal in the resulting regular local domain lowers the dimension. Its character germ is just the smooth trace line. The passage to the character germ follows from the quotient slice at the closed orbit.

At a noncentral diagonal representation, the effective stabilizer is a torus. Its slice tangent space is the sum of one weight-zero direction \(t\) and the two opposite weight spaces
\[
 U=H^1(M;\mathbb C_{\lambda^2}),\qquad W=H^1(M;\mathbb C_{\lambda^{-2}}).
\]
The two nontrivial local systems are acyclic on the boundary, because \(\lambda^2\) is nontrivial on the meridian. Poincaré–Lefschetz duality, boundary acyclicity, and the Euler characteristic give \(\dim U=\dim W=p\). Indeed \(H^1(M;\mathbb C_{\lambda^2})\) equals its relative counterpart and is dual to \(H^2(M;\mathbb C_{\lambda^{-2}})\). The latter has the same dimension as \(W\) because degrees zero and three vanish. Normalize the weights of the effective torus on \(U,W\) to \(+1,-1\).

Choose equivariant minimal formal coordinates \(t,u_i,w_j\) on the slice. Such coordinates can be found by lifting a weight basis of the cotangent space to eigenfunctions, since the torus is linearly reductive. The weight-zero quadratic part of the ideal is zero. The primary obstruction computation of §1 applies equivariantly on this representation slice: the differential removes conjugation directions and the degree-two obstruction lies in \(H^2(M;E)\). Its weight-zero subspace is \(H^2(M;\mathbb C)=0\). Thus the degree-two weight-zero relation space vanishes. The invariant formal ambient ring is generated topologically by \(t\) and \(u_iw_j\). These monomials generate the invariants since every monomial of weight zero pairs the positive and negative factors. All of these \(1+p^2\) generators remain independent in the quotient cotangent space. To see this, a relation on them up to products of invariants would have either a nonzero degree-one term \(t\), or a nonzero term \(\sum c_{ij}u_iw_j\) in degree two. Products of invariants can change only the term in \(t^2\) in degree two, and the ideal has no weight-zero relation in either of those degrees. Exactness of invariants for the torus and the quotient slice identify this invariant germ with the natural character germ. Therefore its embedding dimension is exactly \(1+p^2\), which is never four. [Heusener–Porti, *The scheme of characters in \(\mathrm{SL}_2\)*](https://arxiv.org/abs/2210.13888) · [Heusener–Porti, reducible deformations and Alexander modules](https://arxiv.org/abs/math/0411365)

This excludes the unstabilized twisted cone. Suppose that instead the character germ were the cone times a positive-dimensional smooth factor. The local singular stratum is then the vertex times that smooth factor, and every point on it has the same analytic germ. It cannot contain an irreducible point by the theorem. It would therefore be contained in the reducible trace line. The noncentral reducible points are smooth outside the finitely many roots of the Alexander polynomial, since the twisted \(H^1\) groups vanish there, yielding embedding dimension one, and the abelian trace line gives local dimension at least one. Central points are smooth by the preceding argument. There is consequently no positive-dimensional singular stratum in the reducible line near the proposed point. If only a completed isomorphism of the proposed algebraic germs is given, a common pointed étale neighborhood gives the same analytic germ by Artin approximation. This proves the exclusion at all knot characters. [Artin approximation for pointed étale neighborhoods](https://stacks.math.columbia.edu/tag/0CB1)

**Scope.** The general one-torus theorem covers every irreducible character, including central peripheral images. Its reducible extension here is for knots in \(S^3\). These are informal proofs. The geometric minimum for the twisted cubic is at least two cusps in general and at least four when every peripheral image is noncentral. The attainment of either bound remains open.
