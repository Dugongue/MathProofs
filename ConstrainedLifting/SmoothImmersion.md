# Smooth immersibility in codimension two

**Theorem.** Fix \(m=7\) or \(m=6\). On closed simply connected spin smooth \(m\)-manifolds with torsion-free integral cohomology, existence of a smooth immersion in \(\mathbb R^{m+2}\) is computably enumerable complete. The input model is the effective rational piecewise-polynomial \(C^1\) triangulation model of [Manin–Weinberger, §2.2](https://arxiv.org/html/1812.09413#S2.SS2). Both fixed pairs fall in the range left open in their Theorem 3.1.

## The exact characteristic-class condition

For \(M\) as above, the Hirsch–Smale theorem reduces the question to \(TM\oplus L\cong\epsilon^{m+2}\) for an oriented real \(2\)-plane bundle \(L\). The plane bundle must be spin since \(TM\) is spin. Oriented plane bundles are classified by their Euler class \(e\in H^2(M;\mathbb Z)\), and the spin condition is \(e\equiv0\bmod2\). The coefficient exact sequence then gives \(e=2z\) for some \(z\in H^2(M;\mathbb Z)\).

Write \(q_1\) for the spin class \(p_1/2\). The map \(q_1:BSpin\to K(\mathbb Z,4)\) is an isomorphism on homotopy groups through degree \(7\), by Bott periodicity and the quaternionic Hopf line in degree \(4\). Thus zero \(q_1\) implies stable triviality over \(M\). Stabilization \(BSO(m+2)\to BSO\) is \((m+2)\)-connected, as follows from the sphere fibers of the successive stabilizations. It is injective on classes of maps from \(M\). Since \(p_1(L)=e^2\) and \(H^4(M;\mathbb Z)\) is free, the exact criterion is
\[
M\looparrowright\mathbb R^{m+2}
\quad\Longleftrightarrow\quad
\exists z\in H^2(M;\mathbb Z),\qquad 4z^2=-p_1(TM).
\]
This uses the integral cup square, since the stable spin trivialization and the unstable cancellation are both integral. It also shows computable enumerability using the characteristic class algorithm below and enumeration of integral \(z\).

## Quadratic equations over the integers

From a polynomial equation over \(\mathbb Z\), introduce registers for additions, multiplications, and integer constants. Each equation has degree at most \(2\). Introduce \(t\), homogenize each equation to degree \(2\) with respect to \(t\), and add \(t^2=1\). This gives equivalence by dehomogenizing with \(x_i/t\). Multiply equations by \(2\), if necessary, so all coefficients of \(x_i x_j\) for \(i\ne j\) are even. The resulting system has the form \(\mu(z,z)=b\) for an explicitly given symmetric integral bilinear map \(\mu:A\times A\to B\) between finite free abelian groups. The Davis–Putnam–Robinson–Matiyasevich theorem supplies a computable many-one reduction from halting to such systems.

## Realization in dimension seven

Apply [Crowley–Nordström, Proposition 5.6](https://arxiv.org/pdf/1505.04184#page=31) to the truncated cohomology ring with \(H^0=\mathbb Z\), \(H^2=A\), \(H^4=B\), and product \(\mu\) in degree \(4\). The linking form on \(\operatorname{Tor} B=0\) and the Bianchi–Massey tensor may both be taken to be zero, so their compatibility condition holds. The prescribed spin class \(q_1(TM)=-2b\) lies in \(2B\), as required by the realization theorem. The resulting closed simply connected spin \(M^7\) has \(p_1(TM)=-4b\). The vanishing of \(\operatorname{Tor}H^3\) in the realization statement, freeness of \(H^4\), and duality give torsion-free integral cohomology. Its immersion condition is exactly \(\mu(z,z)=b\).

## Realization in dimension six

Write \(\mu_j:A\times A\to\mathbb Z\) and \(b_j\in\mathbb Z\) for the rows of a quadratic system. Let \(U\) be free with basis \(u_j\), one per row, and prescribe \(H^2=A\oplus U\) and \(H^3=0\). Define a symmetric trilinear form \(C\) whose only potentially nonzero components, up to permutation, are
\[
C(a,a',u_j)=6\mu_j(a,a')\qquad(a,a'\in A).
\]
Prescribe the linear functional \(p\) on \(A\oplus U\) by \(p(a)=0\) for \(a\in A\) and \(p(u_j)=-24b_j\). [Wall, Theorem 5](https://eudml.org/doc/141839) realizes this by a closed simply connected spin \(6\)-manifold with torsion-free cohomology, triple cup product \(C\), and \(p(w)=\langle p_1(TM)w,[M]\rangle\). The parity condition on mixed trilinear terms holds because \(C\) is even. The characteristic congruence \(p(w)\equiv4C(w,w,w)\bmod24\) holds because \(p\) is divisible by \(24\) and \(C\) by \(6\).

Write \(z=a+u\) for an Euler half-class. Testing the immersion equation on \(u_j\) gives \(4C(z,z,u_j)=-p(u_j)\), which says \(24\mu_j(a,a)=24b_j\). In the other direction, a solution \(a\) supplies the class \(z=a+0\). The equation holds against \(U\) by the rows and against \(A\) because \(C(A,A,A)=0\). Poincaré duality and freeness of \(H^4\) identify these tests with equality of the classes themselves.

## An effective output manifold

[Manin–Weinberger, §§2.2.1–2.2.2](https://arxiv.org/html/1812.09413#S2.SS2) give an effective enumeration of closed smooth \(m\)-manifolds in the input model and compute the simplicial tangent classifying map and rational Pontryagin classes. Dovetail the search over manifolds, triviality witnesses for all generators of their fundamental groups, and integral bases for the relevant cohomology. Triviality witnesses are null words in the finite presentation. Test torsion freeness, the spin condition, the stated cup data, and the required rational \(p_1\) by exact equality in the marked basis. Freeness of \(H^4\) makes the \(p_1\) check integral. For the spin test, in the oriented Grassmannian model choose the ambient codimension at least \(3\). The tautological \(w_2\) is the unique nonzero class in mod \(2\) degree \(2\), by the homotopy sequence of the orthogonal groups, and is pulled back along the tangent map. The realization theorems guarantee the enumeration eventually returns a manifold for every system, including unsatisfiable systems. This proves a total many-one reduction.

## The dimension cutoff in this class

The characteristic-class criterion above applies in dimensions \(4\) and \(5\). In dimension \(4\), the top cohomology is a single copy of the integers, so the condition is a single quadratic equation and is decidable by the [one-quadratic decision argument](LiftingTheorem.md#exact-compilation-and-certificates). In dimension \(5\), degree-four cohomology is dual to degree-one homology and vanishes. In this dimension every manifold in the class immerses in dimension \(7\). In lower dimensions the stable spin tangent class is zero.

For every fixed \(m\ge8\), replace a hard \(6\)-manifold \(M\) by \(M\times S^{m-6}\). The sphere is stably parallelizable, so the stable tangent of the product is pulled back from \(M\). Existence of a rank-two stable normal complement passes to the product by pullback and back to \(M\) by restriction to a slice. Stable cancellation for rank \(m+2\) gives the immersion criterion on the product. Products of the rational piecewise-polynomial model admit effective triangulations of the same type, using a simplicial subdivision of each product of simplices and the product map. The products stay simply connected and spin with torsion-free cohomology. Thus, within the stated class, the fixed-dimensional decision problem is decidable through \(m=5\) and halting-complete for every \(m\ge6\).
