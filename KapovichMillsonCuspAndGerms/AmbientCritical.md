# Arbitrary nilpotent orders in closed orientable hyperbolic character schemes

For every finite list \(m_1,\ldots,m_r\ge 2\), the full natural complex \(\mathrm{SL}_2\)-character scheme of some closed orientable hyperbolic rational homology three-sphere has, at a character with dense \(\mathrm{SU}_2\) image, an analytic germ isomorphic to
\[
\operatorname{Spec}\bigl(\mathbb C[s_1,\dots,s_r]/(s_1^{m_1},\dots,s_r^{m_r})\bigr)\times \mathbb C^d
\]
at the origin for an explicit \(d\). In particular, every integer nilpotence order \(m\ge2\) occurs transverse to a smooth reduced character germ. These are unmarked ambient germs. The critical potential in the displayed model is \(\sum_j s_j^{m_j+1}/(m_j+1)\), constant in the \(d\) smooth directions. The method uses the same classical figure-eight peripheral branch for every order.

## 1. The input holonomy branch

Let \(E\) be the exterior of the figure-eight knot, with meridian \(\mu\) and preferred longitude \(\lambda\). Let \(x=\operatorname{tr}\rho(\mu)\). In Heusener–Porti's two-meridian coordinates \(x=\operatorname{tr}\rho(a)=\operatorname{tr}\rho(b)\) and \(y=\operatorname{tr}\rho(ab)\), the point \((x,y)=(-1,1)\) is the character of an irreducible \(\mathrm{SU}_2\) representation. Twist by the central character taking a meridian to \(-I\), which gives the point \((1,1)\), fixing the longitude. The irreducible component has equation
\[
 x^2(y-2)-y^2+y+1=0.
\]
The other component meets the line \(x=1\) at \(y=-1\), so it is absent at this point. The character scheme of a two-bridge knot is reduced. Since the derivative of the displayed equation with respect to \(x\) is \(-2\) at \((1,1)\), the actual local character ring of \(E\) is smooth of dimension one. If \(u=y-1\), the relation is \((x^2-1)(u-1)=u^2\). Thus \(x-1\) has exactly order two in \(u\). [Heusener–Porti, Example 51](https://arxiv.org/pdf/2210.13888#page=21) · [Przytycki–Sikora, reduced character schemes of two-bridge knots](https://arxiv.org/abs/q-alg/9705011) · [Côté–Manolescu](https://web.stanford.edu/~cm5/sl2c_knots.pdf)

Choose the peripheral eigenline with meridian eigenvalue \(M_0=\exp(i\pi/3)\). The nearby character germ has analytic eigenvalue functions \(M,L\) for \(\mu,\lambda\) on this same line. Indeed \(\mu\) has distinct eigenvalues at the point, and \(\lambda\) commutes with \(\mu\). The nonabelian figure-eight \(A\)-polynomial gives
\[
 L+L^{-1}=M^4-M^2-2-M^{-2}+M^{-4}=x^4-5x^2+2 .
\]
It follows that \(L_0=-1\) and that \(L+L^{-1}+2=(x^2-1)(x^2-4)\) has exactly order two in \(u\). Hence \(L+1\) has order one, by \(L+L^{-1}+2=(L+1)^2/L\). Set \(w=\log(L/L_0)\), an analytic coordinate of the character germ. The meridian trace has a nonzero derivative with respect to \(M\) at \(M_0\), so
\[
 M=M_0\exp(f(w)),\qquad L=-\exp(w),\qquad
 f(w)=\gamma w^2+O(w^3),\quad \gamma\ne0 .
\]
These equations apply to the entire germ because the character ring is smooth there. [Côté–Manolescu, figure-eight \(A\)-polynomial, p. 29](https://web.stanford.edu/~cm5/sl2c_knots.pdf#page=29)

## 2. Taking differences of the peripheral functions

Fix \(m\ge2\), and put \(n=m-2\). For \(0\le j\le n\) set
\[
 k_j=1+6j,\qquad a_j=(-1)^{n-j}\binom nj .
\]
The primitive boundary slope \(\mu^{k_j}\lambda\) has eigenvalue \(-M_0\) at the base point for every \(j\). As \(-M_0\ne\pm1\), this slope is regular semisimple. Its eigenvalue relative to its base value is \(\exp(w+k_j f(w))\). The derivative of \(w+k_j f(w)\) at zero is one, so this is an analytic coordinate. For an integer \(k\), let \(w_k(s)\) be the inverse of \(w\mapsto w+k f(w)\), and put \(h_k(s)=f(w_k(s))\).

For each \(\ell\ge2\), the coefficient \([s^\ell]h_k(s)\) is a polynomial in \(k\) of degree exactly \(\ell-2\). Indeed the Lagrange inversion formula gives
\[
 [s^\ell]h_k(s)=\frac1\ell[w^{\ell-1}]f'(w)\bigl(1+kf(w)/w\bigr)^{-\ell}.
\]
Since \(f'(w)\) and \(f(w)/w\) both start in degree one, the degree in \(k\) is at most \(\ell-2\). The coefficient of \(k^{\ell-2}\) is
\[
 \frac{2\gamma^{\ell-1}}{\ell}(-1)^{\ell-2}
 \binom{2\ell-3}{\ell-2},
\]
which is nonzero. The \(n\)-th forward difference with step \(6\) annihilates polynomials of degree less than \(n\), and takes \(k^n\) to \(6^n n!\). Consequently
\[
 A(s)=\sum_{j=0}^n a_j h_{k_j}(s)
\]
has order exactly \(n+2=m\). Its germ ideal equals \((s^m)\).

## 3. A closed three-manifold imposes the difference equation

Use \(B=\sum_j |a_j|=2^n\) copies of \(E\), with \(|a_j|\) copies labeled by \(j\) and sign \(\epsilon_j=\operatorname{sgn}(a_j)\). Let \(F\) be an oriented planar surface with \(B+3\) boundary components, and start with \(F\times S^1\). Denote the common fibre by \(h\) and denote the based oriented boundary loops of \(F\) by \(d_i\). They satisfy \(\prod_i d_i=1\) in boundary order, and \(h\) commutes with every \(d_i\). To each of the \(B\) torus boundaries glue its labeled copy of \(E\) by matching
\[
 h\ \longleftrightarrow\ \mu^{k_j}\lambda,\qquad
 d_i\ \longleftrightarrow\ \mu^{\epsilon_j}.
\]
These two slopes are a basis, as their matrix has determinant \(\pm1\). Orient each exterior so that its gluing map is orientation reversing. On the three remaining tori use solid-torus fillings of slopes \(d_0\), \(d_+^6 h\), and \(d_-^6 h^{-1}\), respectively. All three slopes are primitive. The result \(N_m\) is a closed connected orientable three-manifold.

At the base representation, arrange in each exterior that the chosen peripheral eigenline is the first coordinate axis and that the matrices on the two gluing generators are diagonal. Their common value for \(h\) is \(H_0=\operatorname{diag}(-M_0,(-M_0)^{-1})\). They are conjugate into \(\mathrm{SU}_2\) using unitary eigenbases. Write \(D_i\) for the first eigenvalue of the matrix on \(d_i\). Use \(D_0=1\) and choose unitary sixth roots \(D_+,D_-\) with \(D_+^6=(-M_0)^{-1}\), \(D_-^6=-M_0\), and \(D_+D_-=M_0^{-\sum_j a_j}\). This is possible because \(M_0^6=1\). These choices satisfy the product relation. Thus the full based representation is \(\mathrm{SU}_2\)-valued. It is irreducible since its restriction to any exterior is irreducible.

We compute the natural character germ, retaining the scheme structure. Near the specified representation the image of \(h\) has distinct eigenvalues. Diagonalize it analytically, and write its first eigenvalue as \((-M_0)e^s\). There are two smooth conjugation directions for its eigenlines. Since the diagonal difference is a unit, each relation \([h,d_i]=1\) forces the matrix on \(d_i\) to be diagonal over each local analytic or local Artinian test ring. The two exceptional cap equations determine \(D_+,D_-\) uniquely as analytic functions of \(s\) by the inverse function theorem for the sixth power map. Their product is exactly its designated constant, since its sixth power is one and the chosen branch has simple root. The first cap imposes \(D_0=1\).

Each irreducible exterior representation is analytically a character curve with a conjugation frame. In this chart the relative eigenvalue relation on \(h\) fixes the curve coordinate to \(w_{k_j}(s)\). Once \(h\) is diagonal, the remaining possible conjugations in that exterior are precisely one free diagonal conjugation in \(\mathrm{PGL}_2\). Its meridian, and hence \(D_i\), is independent of this conjugation. Thus \(D_i=M_0^{\epsilon_j}\exp(\epsilon_j h_{k_j}(s))\). The last relation \(\prod_i D_i=1\) is \(\exp(A(s))=1\), with the constants already canceled. The analytic ideal of this equation is \((A(s))=(s^m)\).

For completeness, the frame statements apply beyond closed points. A simple-eigenvalue matrix has analytic eigenprojections, giving a local diagonalizing chart up to its diagonal centralizer. At each exterior point choose a group element with a nonzero off-diagonal entry, which exists by irreducibility. Fix that entry in the diagonal frame to remove the residual diagonal conjugation. Its value is a unit over the local test rings, so this frame is a slice on the full representation scheme. Equivalently the irreducible representation-to-character map is locally a \(\mathrm{PGL}_2\)-torsor. Apply van Kampen to the gluing tori: representation points of the glued group are precisely tuples with equal boundary matrices, functorially over every coefficient ring. No conjugacy-class or peripheral equation beyond those of the actual manifold is imposed. Before the final conjugation quotient there are \(B\) independent diagonal frame parameters, and the two smooth parameters for the eigenlines of \(h\). Quotienting removes the two eigenline directions and the common free diagonal parameter. For example normalize the chosen nonzero entry in the first exterior to remove that last parameter. The resulting analytic character germ is exactly
\[
\operatorname{Spec}\bigl(\mathbb C[s]/(s^m)\bigr)\times \mathbb C^{B-1}.
\]
The same isomorphism holds on completed local rings. [Heusener–Porti, scheme-theoretic slices on the irreducible locus](https://arxiv.org/abs/2210.13888)

## 4. Rational homology, density, and hyperbolicity

The chart above has counterpart equations with a different dependence on \(k_j\) in ordinary homology. Over \(\mathbb Q\), the exterior's longitude is zero and its meridian generates. Thus each gluing relation gives \(h=k_j\mu_i\), \(d_i=\epsilon_j\mu_i\). The two exceptional cap relations give \(d_++d_-=0\) and the first gives \(d_0=0\). There is no graph-cycle class, since every gluing edge joins the central piece to a distinct exterior or filling. The only possible remaining rational homology generator \(h\) is killed by the coefficient
\[
 \sum_{j=0}^n\frac{a_j}{k_j}
 =\int_0^1\sum_{j=0}^n a_j x^{6j}\,dx
 =\int_0^1(x^6-1)^n\,dx\ne0 .
\]
The integrand has a fixed nonzero sign on \((0,1)\). Hence \(N_m\) is a rational homology sphere by orientability and Poincaré duality.

For \(r\) prescribed orders take the oriented connected sum of the \(N_{m_j}\), and then connect sum with two copies of \(L(3,1)\). This is again a rational homology sphere. Specify the two cyclic lens-space representations by unit quaternions with real part \(-1/2\), imaginary length \(\sqrt3/2\), and axes having scalar product \(1/2\). Both elements have order three and their product has trace \(-1/4\). A rational trace of a finite-order matrix is an integer, so the product has infinite order. A proper infinite closed subgroup of \(\mathrm{SU}_2\) is contained in the normalizer of a circle, and every odd-order element of that normalizer belongs to the circle. The two chosen noncommuting elements therefore generate a dense subgroup. Each lens-space representation germ is a smooth two-dimensional conjugacy class. The representation scheme of the connected sum is the product of those of its factors. Since every \(N_{m_j}\) character used here is irreducible, each of its representation germs has an additional smooth \(\mathrm{PGL}_2\) frame. Quotient by the diagonal action using the frame of the first factor. The resulting smooth dimension is
\[
d = \sum_{j=1}^r \bigl(2^{m_j-2}-1\bigr)+3(r-1)+4
  = \sum_{j=1}^r 2^{m_j-2}+2r+1 .
\]

Finally apply orientable hyperbolic replacement with perfect kernel to the closed source. Its epimorphism preserves the abelianization since its kernel is perfect. Pullback identifies the full natural representation scheme of the source with an invariant open-and-closed factor of the hyperbolic representation scheme, and therefore identifies the character germs, with nilpotents. Surjectivity preserves the represented image and hence density. This proves the result. [Perfect-kernel hyperbolic replacement and scheme transfer](https://github.com/Dugongue/MathProofs/blob/main/KapovichMillsonQuestion82/KapovichMillsonQuestion82.md)

## 5. Arbitrary ramification of a noncentral peripheral trace

**Corollary.** For each \(m\ge2\) there is a one-cusped orientable hyperbolic rational homology solid torus, a primitive slope \(\delta\), and a dense \(\mathrm{SU}_2\) character with \(\operatorname{tr}\rho(\delta)=1\), at which the full character germ is smooth. In suitable smooth coordinates its trace function is exactly
\[
\operatorname{tr}\rho(\delta)=1+z^m .
\]

Leave the \(d_0\)-torus unfilled and take \(\delta=d_0\). In the choice of sixth roots for the other two solid tori, replace the constant \(D_+D_-=M_0^{-\sum a_j}\) by \(M_0^{-1-\sum a_j}\). The product relation now determines \(D_0=M_0\exp(-A(s))\) instead of imposing \(A(s)=0\). It is an exact determination in the local scheme. Thus the character germ from §3 has the same smooth coordinates and no final equation. Since \(M_0\ne M_0^{-1}\), its trace has the expansion
\[
 D_0+D_0^{-1}=1+(M_0^{-1}-M_0)A(s)+O(A(s)^2).
\]
The difference from one has exact order \(m\) in \(s\). Absorb the nonzero analytic unit into an \(m\)-th root and change \(s\) to \(z\).

In ordinary rational homology the unfilled exterior has precisely one free generator \(h\), with \(d_0=-(\sum_j a_j/k_j)h\). Filling along \(d_0\) gives a rational homology sphere, so \(d_0\) is a meridian for the filling core in such a sphere. Add the two lens-space factors for density, and apply the relative perfect-kernel replacement preserving the torus and its marked slopes. Pullback preserves the abelianization and the full analytic germ over the peripheral trace. The resulting compact orientable manifold has first Betti number one, and Euler characteristic zero because its boundary is a torus. It is therefore a rational homology solid torus with a one-cusped complete hyperbolic interior. [Relative hyperbolic replacement](https://github.com/Dugongue/MathProofs/blob/main/KapovichMillsonFrontier/PeripheralTransfer.md)

**Corollary.** For each finite list \(m_1,\ldots,m_r\ge2\), the natural character scheme of a one-cusped orientable hyperbolic rational homology solid torus has, at a dense \(\mathrm{SU}_2\) character, the germ
\[
\left(\mathbb C[[t,z_1,\ldots,z_r]]/(z_i^{m_i}-t\mid 1\le i\le r)\right)
 [[b_1,\ldots,b_D]]
\]
as a completed local ring, with the corresponding analytic equations. Here \(\operatorname{tr}(\delta)=1+t\) for an actual primitive meridian. The curve factor is reduced, with \(\prod_i m_i/\operatorname{lcm}(m_1,\ldots,m_r)\) branches. When \(r\ge2\), these singular reduced complete intersection germs require exactly one cusp at an irreducible character of an orientable hyperbolic three-manifold.

Take the connected sum of the filling cores on the preceding construction, with the core in each rational homology sphere obtained by filling along \(\delta_i\). The exterior is the annular sum of their exteriors, with the meridians identified. This follows by cutting the separating connected-sum spheres along their two intersections with the knot. The resulting meridional annuli give the amalgamation of all the group presentations over a cyclic group. Choose the meridian matrices equal by conjugation in \(\mathrm{SU}_2\) and use an analytic eigenline frame for the single common regular element. Since the meridian trace at the base is 1, equality of its selected eigenvalues is equivalent to equality of its traces on the chosen branch. The character of each summand thus gives the equation \(z_i^{m_i}=t\) on the smooth character chart already constructed. Each summand contributes one diagonal frame, and the residual common diagonal conjugation removes one such parameter. This is an isomorphism of the full analytic schemes by the same functor-of-points and frame argument as in §3. The meridian classes generate rational first homology of the exteriors, and the amalgamation identifies them, so the exterior has rational first Betti number one. Relative hyperbolic replacement retains its one torus boundary and the character germ with the actual meridian function.

The displayed curve algebra is finite free over \(\mathbb C[[t]]\), by successively reducing each exponent using its monic equation. Its generic fibre becomes a product of \(\prod_i m_i\) fields after adjoining \(t^{1/L}\), with \(L=\operatorname{lcm}(m_1,\ldots,m_r)\). This proves reducedness, since the ring injects into its generic fibre by freeness. The Galois generator acts on the tuple of chosen roots with orbit size \(L\), since the tuple returns to itself only at a multiple of every \(m_i\). There are exactly \(\prod_i m_i/L\) generic components over \(\mathbb C((t))\); every minimal component meets this fibre because \(t\) is a nonzero divisor. This proves the asserted branch count. After eliminating \(t\), there are \(r\) generators and \(r-1\) relations of order at least two. The curve has dimension one and embedding dimension \(r\), so it is a complete intersection and is singular when \(r\ge2\).

A reduced local complete intersection which is a holomorphic critical locus is smooth. Indeed, if the gradient ideal in \(e\) smooth variables has codimension \(a\) and is a complete intersection, select \(a\) partial derivatives generating it by Nakayama's lemma. Express each remaining derivative as a linear combination of these \(a\). This gives \(e-a\) holomorphic vector fields annihilating the potential whose values are independent at the base point. Successively flow along these fields from a common transverse smooth slice. The inverse function theorem gives a chart in which the potential is pulled back from the slice, because each flow preserves it. The critical locus therefore splits as a smooth factor of dimension \(e-a\) times a zero-dimensional germ. Reducedness makes that germ a single reduced point. The same conclusion holds after smooth stabilization. At an irreducible character of a closed orientable three-manifold the natural character germ is a holomorphic critical locus, by its local Lagrangian-intersection description. Hence none of these singular stabilized reduced complete intersections can occur with zero cusps. [Abouzaid–Manolescu, the closed character-scheme critical-locus structure](https://web.stanford.edu/~cm5/SL2.pdf)

## Prior work and scope

The figure-eight branch and its quadratic tangency are classical. Nonquadratic orientable hyperbolic character singularities occur in early work of Kapovich–Millson, and nonreduced examples for closed orientable manifolds are known. Detcherry gives precise multiplicity-two examples for small Seifert manifolds. The construction above combines signed peripheral slopes to create arbitrary orders and identifies the *entire* natural germ along a smooth reduced component at a dense-unitary character. The topological construction gives rational homology spheres. The proof is informal and awaits external review. [Kapovich–Millson, 1996](https://www.math.ucdavis.edu/~kapovich/EPR/KM_1996.pdf) · [Abouzaid–Manolescu, §2.3](https://web.stanford.edu/~cm5/SL2.pdf) · [Detcherry](https://arxiv.org/abs/2602.08760)
