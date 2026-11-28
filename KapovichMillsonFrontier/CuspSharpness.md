# Sharp critical-section bounds for cones over curves

## Results

Let \(C\) be a smooth connected projective complex curve of genus \(g\), and let \(L\) be a line bundle of degree at least \(3g+5\). Write \(r=h^0(C,L)\). Let \(X\) be the affine cone over the complete embedding by \(L\), pointed at its vertex. This is a reduced irreducible normal surface with an isolated singularity. For every \(s\ge0\), the minimum number of arbitrary local equations on the formal germ \(X\times\mathbb A^s\) needed to obtain a formal critical locus is exactly \(r-3\). The upper bound is realized by linear equations giving three coordinate axes times a smooth factor. The same formula holds for rational normal cones of embedding dimensions \(r=4,5\), and the quadratic cone at \(r=3\) has minimum one.

There is rigidity at the minimum. For the cases with minimum \(r-3\), the linear parts of any minimum cut are independent in the cone directions and vanish in the smooth directions. Their span is \(H^0(C,L(-D))\) for an effective divisor \(D\) of degree three. The only possible types of \(D\) are three distinct points and a triple point. Both types give critical sections using the indicated linear equations.

Consequently, if such a germ occurs at a nonabelian natural complex \(\mathrm{SL}_2\) representation of a compact connected orientable three-manifold with \(c\) torus boundary components, and \(k\) peripheral images are entirely central, then
\[
c+2k\ge r-3.
\]
The same holds at irreducible characters. In particular, for noncentral peripheral images, the number of boundary tori is at least \(r-3\). In the hyperbolic case this counts cusps. A bound of \(c\) on the number of cusps therefore excludes a family of reduced normal surface singularities of arbitrarily large embedding dimension. For an \(S^3\) knot, any rational normal cone with \(r\ge5\) is excluded at every irreducible character and at every nonabelian representation. These are statements about the natural unmarked schemes and remain true after taking any smooth factor.

## 1. A bound on the quadratic equations of a critical section

Use a minimal formal embedding
\[
R=\mathbb C[[x_1,\ldots,x_r,t_1,\ldots,t_s]]/I(x)
\]
for the stabilized cone germ, with \(I\subseteq (x)^2\) and independent of the \(t\)'s. Suppose that imposing \(q\) local equations \(f_j\) gives a formal critical locus. Here all \(f_j\) vanish at the marked point. In the linear parts of the cuts, first solve for \(\ell\) independent \(t\) directions, the rank of their matrix of \(t\)-coefficients. Keep all normal \(x\) variables. This operation preserves \(I(x)\) and leaves residual equations with zero linear \(t\) parts. Indeed, one first takes linear combinations so that all but the chosen \(\ell\) equations have zero \(t\)-linear part. Next solve for \(e\) independent normal directions using the remaining linear equations. The remaining normal dimension is \(n=r-e\), and there are \(p=q-\ell-e\) residual equations, all with zero full linear part. Let \(W\) be the dimension-\(e\) space of normal linear forms eliminated at this step. It is a subspace of the degree-one coordinates of the cone. The resulting presentation is minimal, since its ideal \(J\) is contained in the square of the maximal ideal.

Denote by \(J_{x,2}\) the vector space of quadratic terms after setting the remaining \(t\) variables to zero and discarding terms of \(x\)-degree at least three. If \(I_2\) denotes the original homogeneous quadratic part of \(I\), write \(\bar I_2\) for its projection modulo the linear forms \(W\). The linear part of the substitution of eliminated variables is just this projection, so \(\bar I_2\subseteq J_{x,2}\).

The critical-locus condition implies that \(J\) is the gradient ideal of a power series \(F\) in these minimal coordinates. To see this, start with any critical presentation and split off a nonsingular Hessian block by the formal implicit function theorem applied to the corresponding partial derivatives. Substitute the solution in the potential. Its remaining partials are the remaining equations by the chain rule, and their linear parts vanish. An isomorphism of minimal quotient presentations lifts to an automorphism of the power series ring by choosing images of the coordinates. Its Jacobian is invertible and carries the gradient ideal to a gradient ideal.

Write the quadratic-in-\(x\) part of \(F\) as \(\frac12 x^{\mathsf T}B(t)x\), so \(B(t)\) is symmetric. Each eliminated normal coordinate has \(x\)-constant part in \((t)^2\). Thus modulo \((x)^2\), every element of the image of \(I(x)\) has both constant and linear-in-\(x\) coefficients in \((t)^2\). Express each residual equation modulo \((x)^2\) as
\[
g_a(t)+\sum_j x_j h_{aj}(t),\qquad g_a\in(t)^2,\quad h_{aj}\in(t).
\]
Comparing the \(x_j\) coefficient of \(\partial_{x_i}F\) with its expression in \(J\) gives, modulo \((t)^2\),
\[
B_{ij}(t)=\sum_{a=1}^p \alpha_{ia}(0)h_{aj}(t)
\]
for the constant coefficients of the cut multipliers. Put \(U=\operatorname{im}(\alpha_{ia}(0))\subseteq\mathbb C^n\). For each tangential variable, every column of \(\partial_{t_j}B(0)\) lies in \(U\). Since this matrix is symmetric, the corresponding quadratic tensor lies in \(\operatorname{Sym}^2 U\). The specialized quadratic parts of all tangential gradients therefore span a space of dimension at most \(\binom{p+1}{2}\). At most \(n\) further quadratics come from the normal gradients. A set generating \(J\) must span \(J_{x,2}\) in this specialization, because there are no surviving constant or linear terms. Hence
\[
\dim\bar I_2\le \dim J_{x,2}\le n+\binom{p+1}{2}.
\tag{1}
\]
This count allows arbitrary nonlinear cuts and any number of smooth variables. When \(p=1\), the possible tangential quadratic gradients are all multiples of a single square of a linear form.

## 2. Bounding the quadratic relations after arbitrary linear cuts

Put \(V=H^0(C,L)\), and let \(A=\bigoplus_{m\ge0}H^0(C,L^m)\) be the section ring. We use Green's \(H^0\) lemma in the following form. For a basepoint-free subsystem \(E\subset H^0(C,M)\), multiplication by \(H^0(C,N)\) is onto \(H^0(C,MN)\) whenever \(h^1(C,NM^{-1})\le\dim E-2\). Apply it to \(M=L\), \(E=V\) and \(N=L^m\) for \(m\ge1\). The cohomology is bounded by \(g\) since \(L^{m-1}\) is effective, and \(r=\deg L+1-g\ge2g+6\). Thus the section ring is generated in degree one. It is the affine cone of the complete embedding. [Green, Theorem (4.e.1)](https://doi.org/10.4310/jdg/1214438426)

For completeness the full section ring is normal. Choose a divisor \(D_0\) representing \(L\) and identify it with the graded subring of \(\mathbb C(C)[z]\) whose coefficient of \(z^m\) has valuation at least \(-mD_0(P)\) at every point \(P\in C\). This subring is the intersection of \(\mathbb C(C)[z]\) with \(\mathcal O_{C,P}[u_P^{-D_0(P)}z]\) over all \(P\), for local uniformizers \(u_P\). These rings are integrally closed. The punctured cone is the complement of the zero section in the inverse line bundle over the smooth curve, as seen by localizing in degree-one sections and taking the degree-zero pieces. In particular it is smooth. The vertex is singular since its embedding dimension \(r\) exceeds two.

Given the \(e\)-dimensional space \(W\subset V\) of eliminated normal linear forms, the degree-two quotient \(\operatorname{Sym}^2(V/W)/\bar I_2\) is \(H^0(C,L^2)/(W\cdot V)\). Write its dimension as \(b\). By Riemann–Roch, \(h^0(C,L^2)=2r+g-1\). Suppose \(q\le r-4\), and recall \(p\le n-4\).

* If \(e=0\), then \(n=r\) and \(b=2r+g-1\). In this case
  \[
  \binom{r+1}{2}-(2r+g-1)-r-\binom{r-3}{2}=r-g-5>0.
  \]
* If \(1\le e\le g+1\), then \(\dim W\cdot V\ge e+r-1\). To prove the estimate, fix a point and a local trivialization of \(L\) there, and choose bases \(w_1,\ldots,w_e\) and \(v_1,\ldots,v_r\) in increasing order of vanishing. Each order has one-dimensional leading coefficient space, so the orders in each basis are distinct. The products \(w_1v_1,\ldots,w_1v_r,w_2v_r,\ldots,w_ev_r\) have strictly increasing orders and are independent. It follows that \(b\le n+g\). Now \(n\ge g+5\), and
  \[
  \binom{n+1}{2}-(n+g)-n-\binom{n-3}{2}=2n-g-6>0.
  \]
* If \(e\ge g+2\), remove the common base divisor \(D\) of \(W\). It becomes a basepoint-free subsystem of \(H^0(C,L(-D))\). Since \(h^1(C,\mathcal O_C(D))\le g\le e-2\), Green's lemma gives \(W\cdot V=H^0(C,L^2(-D))\) in \(H^0(C,L^2)\). The bundle \(L(-D)\) is nonspecial. Indeed, if \(H^1(C,L(-D))\ne0\), Serre duality gives a nonzero section of \(K_C\otimes L^{-1}(D)\). Multiplication by that section would inject \(H^0(C,L(-D))\) into \(H^0(C,K_C)\), which has dimension \(g<e\). By Riemann–Roch, \(e\le r-\deg D\). The degree of \(L^2(-D)\) is at least \(\deg L\), because \(L(-D)\) has a nonzero section. Thus \(b=\deg D\le n\). The preceding displayed difference with \(g\) omitted is \(2n-6>0\), since \(n\ge4\).

In every case, \(\dim\bar I_2=\binom{n+1}{2}-b>n+\binom{p+1}{2}\), contradicting (1).

## 3. Sharpness by an explicit linear section

Choose three distinct points of \(C\), with sum \(D\), and take \(W=H^0(C,L(-D))\). It has dimension \(r-3\) and is basepoint free as a system in \(L(-D)\) because \(\deg L-3\ge2g+1\). Green's lemma applied to multiplication by \(H^0(C,L^{m-1})\), for \(m\ge2\), gives
\[
W\cdot H^0(C,L^{m-1})=H^0(C,L^m(-D)).
\]
The lemma's cohomology term is \(h^1(C,L^{m-2}(D))\le g\). In degree one the same identity holds by the definition of \(W\). The restriction map to the three points is onto in every degree \(m\ge1\) by the vanishing of \(H^1(C,L^m(-D))\). Trivialize \(L\) at the three points. Their degree-\(m\) evaluations now give three independent coordinates with multiplication componentwise. Degree zero gives the common scalars. The quotient by the ideal generated by \(W\) is exactly the graded ring of three coordinate axes. Its germ is \(\operatorname{Crit}(y_1y_2y_3)\), and adjoining the smooth \(t\) variables leaves this presentation critical by using the same potential. This proves sharpness for arbitrary algebraic cuts.

## 4. The small rational normal cones

For \(C=\mathbb P^1\) and \(L=\mathcal O(r-1)\), the coordinate ring is the degree-\((r-1)\) Veronese subring in two variables. It is generated in degree one and its ideal is generated by the usual quadrics \(x_i x_j-x_{i+1}x_{j-1}\) for \(j-i\ge2\). Indeed, use those relations to make the indices of each monomial as equal as possible. This gives exactly one surviving monomial in each total index sum, and different sums have different images as binary forms. Its quadratic relation space has dimension \(\binom{r-1}{2}\).

For \(r=4\) or \(5\), the upper bound \(r-3\) again comes from the linear space of degree-\((r-1)\) binary forms divisible by one fixed squarefree cubic. Multiplying all binary forms of given degrees gives all binary forms of their total degree, so quotienting by this linear space cuts out exactly the coordinate ring of three points in projective space, with the same three-axis affine cone as above.

For \(r=4\) and no cuts, the quadratic terms of all \(t\)-derivatives vanish by the argument of §1. The four normal derivatives of the cubic part of \(F(x,0)\) must span the three quadratic relations. Some nonzero constant directional derivative of this cubic vanishes. After a linear change the cubic omits that direction, so all its partials omit it. Since the cone ideal is generated by its quadrics, the cone then splits as a product with a line, contrary to its isolated singularity.

For \(r=5\) there are six quadratic relations. With at most one cut, §2 already rules out a critical section if a normal linear form was eliminated, because the product estimate \(b\le n+g=n\) applies for \(g=0\) and any \(e\ge1\). With no normal forms eliminated, there can be at most six generators after quadratic specialization by (1). Hence the specialized quadratic ideal must equal the six-dimensional original quadratic space. The tangential gradients are in the span of one square by §1. A nonzero square of a linear form cannot lie in the cone's prime ideal, which contains no nonzero linear form. Thus the tangential gradients have zero quadratic specialization. The five normal derivatives cannot span the six quadrics. This proves the required lower bound.

For \(r=3\) the ideal is generated by the irreducible quadratic \(xz-y^2\). With zero cuts, the same cubic argument would leave just one variable in the potential, making its nonzero quadratic derivative a square. This is impossible. The equation \(x=0\) cuts out \(y^2=0\), the critical locus of \(y^3\) with \(z\) free. This proves the stated minimum in this last case.

## 5. Rigidity of a section using exactly \(r-3\) equations

Suppose \(q=r-3\) and the section is critical. We first show that \(e=q\) in the notation of §1. If \(e\ge g+2\), the base divisor calculation of §2 gives \(b\le n\). The derivative bound in (1), compared to \(\dim\bar I_2\), now has deficit at least
\[
\binom n2-n-\binom{n-2}{2}=n-3
\]
since \(p\le n-3\). Thus \(n=3\) and \(e=q\). If \(1\le e\le g+1\), the valuation product bound still gives \(b\le n+g\), and the deficit is at least \(n-3-g>0\), since \(n\ge g+5\). For the rational normal cone of embedding dimension five, the same bound \(b\le n\) works for every \(e\ge1\), so again \(e=q\). For the rational normal cone of embedding dimension four, any \(e>0\) already gives \(e=q=1\).

It remains to exclude \(e=0\). Here \(\bar I_2=I_2\). Write \(a=\dim(J_{x,2}/I_2)\), and let \(u=\dim U\) for the tangential Hessian image from §1. The space of tangential quadratic gradients lies in \(\operatorname{Sym}^2 U\cap J_{x,2}\). If \(u>0\), multiplication of sections maps \(\operatorname{Sym}^2 U\) onto a subspace of dimension at least \(2u-1\) in \(A_2\), by the same valuation product argument used for \(W\cdot V\). Its image in \(J_{x,2}/I_2\) can have dimension at most \(a\). Thus the dimension of \(\operatorname{Sym}^2 U\cap J_{x,2}\) is at most \(\binom{u+1}{2}-(2u-1)+a\). All the gradients must span \(J_{x,2}\). Cancelling \(a\) from the total bound gives
\[
\dim I_2\le r+\binom{u-1}{2}.
\]
For \(u=0\) the bound is simply \(\dim I_2\le r\), and for \(u=1,2\) the displayed binomial is zero. For the high-degree cases \(u\le p\le r-3\) and the difference \(\dim I_2-r-\binom{r-4}{2}\) equals \(2r-9-g>0\). For the rational normal cone of embedding dimension five one has \(u\le2\) and \(\dim I_2=6>5\).

For the remaining \(r=4\) rational normal cone, with \(e=0\) and \(q=1\), let \(P(x)\) be the homogeneous cubic part of \(F(x,0)\). The gradients of \(P\) belong to \(J_{x,2}\), whose image modulo \(I_2\) has dimension at most one because there is at most one residual equation. If their image is zero then \(P\) is singular along the cone, so \(P=0\). Indeed, the restriction of such a cubic to any secant line of the twisted cubic has double zeros at the two endpoints, so is zero. The secants are dense in projective three-space. One direct check is that sums of two cubes of binary linear forms have four independent first variations at \(s^3+t^3\), namely the four cubic monomials. Identify the twisted cubic with the locus of such cubes.

If the gradient image is one-dimensional, write the restrictions of the partials to the cone as \(a_iQ\), with \(a_i\in\mathbb C\) and one quadratic function \(Q\) on the cone. Put \(B=\sum_i a_ix_i\). By Euler's identity, \(P|_X=BQ/3\). By the chain rule, along the cone \(d(P|_X)=Q\,dB\). Therefore \(B\,dQ=2Q\,dB\) and \(Q/B^2\) is constant, as can be checked on the binary-form parametrization using characteristic zero. Now subtract a constant multiple of \(B^3\) from \(P\) to make every partial vanish on the cone. The same secant argument shows that the difference is zero. Thus the normal cubic contributes at most one independent quadratic gradient. The tangential gradients contribute at most one more by §1. The ideal needs at least the three independent original quadrics, a contradiction. This finishes the proof that \(e=q\) in every stated case.

When \(e=q\), necessarily \(\ell=p=0\) and \(n=3\). Hence all original cuts have independent normal linear parts and no tangential linear part. The image of the original ideal accounts for the entire minimal ideal \(J\). When specialized at \(t=0\), its quadratic part is exactly \(\bar I_2\), since nonlinear terms in the substitutions only change degrees three and higher. The base divisor computation now forces \(\deg D=3\). In fact \(b=\deg D\le3\), and \(\dim\bar I_2=6-b\le3\) by (1). In the embedding-dimension-four rational case \(W\) is spanned by a single binary cubic, whose base divisor is already of degree three. In each case \(W=H^0(C,L(-D))\) by dimensions. There are no tangential quadratic gradients, so \(\bar I_2\) must be spanned by the three partials of a homogeneous cubic in the remaining \(x\) variables.

In the quotient by the linear forms \(W\), each degree \(m\ge1\) identifies with \(H^0(D,L^m|_D)\) by the same multiplication and restriction proof as in §3, now allowing a nonreduced divisor \(D\). For the two small rational cases the identical statement follows by multiplying binary forms divisible by the degree-three form of \(D\). In degree zero the quotient still consists of the common scalars. Trivialize \(L|_D\) and use the algebra \(H^0(D,\mathcal O_D)\) to read the graded products.

* For three distinct points the ideal is \((xy,xz,yz)\), the gradient of \(xyz\).
* For \(D=2P+Q\) with \(P\ne Q\) the algebra of \(D\) is \(\mathbb C[\epsilon]/(\epsilon^2)\times\mathbb C\). Let \(x,y,z\) correspond to the value and the nilpotent coordinate at \(P\), and the value at \(Q\). Its quadratic ideal is \((y^2,xz,yz)_2\). To produce an \(xz\) term in a derivative of a cubic, that cubic must contain one of \(x^2z,xyz,xz^2\). The corresponding other derivatives would contain \(x^2,xy,z^2\), respectively. Each is forbidden by the quadratic ideal, and each has a unique contributing monomial in the relevant derivative. Thus this type is impossible.
* For \(D=3P\) the algebra is \(\mathbb C[\epsilon]/(\epsilon^3)\). Take \(x,y,z\) for \(1,\epsilon,\epsilon^2\). The graded ring has ideal \((xz-y^2,yz,z^2)\). These relations leave the three independent degree-\(m\) monomials \(x^m,x^{m-1}y,x^{m-1}z\) for every \(m\ge1\). This is the gradient ideal of \(\tfrac12 xz^2-y^2z\).

The two gradient cases give actual linear critical sections. For arbitrary nonlinear cuts the claim here is the stated necessity for their linear parts.

## 6. Application to natural character schemes

For each torus boundary choose a primitive slope with noncentral image if its peripheral image is noncentral. Such a slope exists since any basis generates the entire peripheral group. If a chosen slope has noncentral holonomy in \(\mathrm{SL}_2\), prescribing its conjugacy class requires one local equation, the trace value. If the peripheral image is central, prescribing the exact central value of a chosen slope requires three local coordinate equations in \(\mathrm{SL}_2\). The total is exactly \(q=c+2k\) allowed cuts.

The prescribed-class germ at a nonabelian representation, or at an irreducible character, is critical. Use the Heegaard splitting of the filled manifold with one bridge for each filling core. On the twice-punctured surface for each core, prescribe the two inverse boundary classes. The quasi-Hamiltonian surface reduction is smooth near the given orbit because the effective infinitesimal centralizer is zero. The two handlebody pieces give smooth Lagrangians in its local symplectic slice, and their scheme-theoretic intersection is the prescribed-class germ. Locally both Lagrangians are graphs of closed one-forms over a common base, so their difference is the gradient of a potential. The representation version includes a smooth orbit factor. This is the multiple-slope critical-section theorem with its central cases, and it applies at traces \(2\) and \(-2\) as well. [Critical-section theorem and proof](https://github.com/Dugongue/MathProofs/blob/main/KapovichMillsonExtensions/KnotUniversality.md#4-an-obstruction-uniform-in-the-number-of-boundary-tori) · [Côté–Manolescu, the noncentral knot case](https://arxiv.org/abs/1811.07000) · [Boalch, complex quasi-Hamiltonian reduction](https://arxiv.org/abs/math/0203161)

Apply the exact critical-section lower bound to this fibre. For an \(S^3\) knot, the meridian normally generates the group, so it is noncentral at every nonabelian representation. There is one torus and \(k=0\), which excludes \(r\ge5\). At closed orientable irreducible characters \(q=0\), which excludes even the embedding-dimension-three quadratic cone. For any such cone defined over \(\mathbb Q\), the vertex is rational, so closed hyperbolic universality gives its stabilized germ at dense unitary representations when orientability is unrestricted. The orientable exclusion forces these closed realizations to be nonorientable. [Kapovich–Millson, Question 8.2](https://www.math.ucdavis.edu/~kapovich/EPR/char.pdf) · [Closed hyperbolic realization](https://github.com/Dugongue/MathProofs/blob/main/KapovichMillsonQuestion82/KapovichMillsonQuestion82.md)

The attained minimum \(r-3\) is for arbitrary algebraic cuts. At equality for noncentral peripheral images, the \(r-3\) trace differentials must span exactly the hyperplanes vanishing on a reduced triple or a triple point of \(C\), in the cone tangent coordinates. In particular a peripheral trace with zero differential precludes equality. Attainment by actual peripheral slopes remains open.

**Verification.** These are informal arguments, using Green's multiplication theorem and the critical-section theorem cited above. A targeted prior-art search found those inputs, and publication priority for the resulting exact minimum and cusp bound remains unverified.
