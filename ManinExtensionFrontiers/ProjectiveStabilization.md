# Map extension after one product-of-spheres connected sum

Fix \(n\ge 2\). Let \(P_n=\mathbb CP^{n-1}\), let \(V_n=(S^2)^n\), and take the generator \(\eta_n\in\pi_{2n-1}(P_n)\) that attaches the top cell of \(\mathbb CP^n\). Put
\[
Y_n=P_n\cup_{n!\eta_n}e^{2n}.
\]
The target \(Y_n\) admits a fixed finite simplicial model with a specified \(P_n\) subspace. As input, consider a connected compact triangulated PL \(2n\)-manifold \(M\) and a simplicial map \(f\colon\partial M\to P_n\). Every connected sum below uses an interior ball.

**Theorem 1.** Suppose \(M\) is oriented. For every \(k\ge 1\), the following three conditions are equivalent.

1. \(f\) extends to \(M\#\,kV_n\) with values in \(P_n\).
2. \(f\) extends to \(M\) with values in \(Y_n\).
3. The integral degree-two primary cocycle of \(f\) extends to a cocycle \(z\) on \(M\) such that
   \[
       \big\langle z^{\smile n},[M,\partial M]\big\rangle\equiv 0 \pmod {n!}.
   \]

For fixed \(n\), these conditions admit a deterministic polynomial-bit algorithm in the explicit triangulation and \(f\). On a positive instance the algorithm constructs integral cocycle and obstruction primitive data for a genuine extension over \(M\# V_n\). This is a compressed witness in a fixed Postnikov model. For \(n=2\) the modular step is affine linear over \(\mathbb F_2\). For \(n=3\) the modular step is affine linear over \(\mathbb F_3\) and one quadratic equation over \(\mathbb F_2\).

If \(M\) is nonorientable, the same decision and construction are polynomial already for extension over \(M\) into \(P_n\). They use one mod-two top obstruction. Extension into \(Y_n\) and stabilization by any number of copies of \(V_n\) have the same answer in this case.

**Theorem 2.** For every fixed \(n\ge 3\), extension into that same \(Y_n\) from arbitrary finite simplicial pairs of dimension at most \(2n\) is NP-complete. Hardness holds with the prescribed map on a single copy of \(S^2\), using one fixed map which represents the positive generator of \(\pi_2(P_n)\). Thus the polynomial algorithm in Theorem 1 applies to a source restriction for targets that are already NP-complete in the same dimension on general complexes.

## Relative obstruction model

The standard Hopf fibration gives a homotopy-fibration model
\[
   S^{2n-1}\ \longrightarrow\ P_n\ \longrightarrow\ K(\mathbb Z,2).
\]
Concretely, \(P_n\) is the Borel construction for the free circle action on the unit sphere in \(\mathbb C^n\). The sphere bundle over \(\mathbb CP^\infty\) comes from \(n\) copies of the universal complex line bundle. Its Euler class is \(x^n\) for \(x=c_1\), up to the choice of sign on the fibre generator. The \((2n-1)\)-st Postnikov stage is the homotopy fibre of the induced map \(x^n:K(\mathbb Z,2)\to K(\mathbb Z,2n)\). The inclusion \(P_n\to Y_n\) preserves the \(\pi_2=\mathbb Z\) and replaces \(\pi_{2n-1}=\mathbb Z\) by \(\mathbb Z/(n!)\), by the relative Hurewicz theorem and the homotopy exact sequence of the cell attachment. The intermediate homotopy groups remain zero. Naturality gives its last Postnikov invariant as the same \(x^n\) with coefficients in \(\mathbb Z/(n!)\). Both stage projections are \(2n\)-connected. For a relative extension of dimension at most \(2n\), ordinary obstruction theory and the homotopy extension property therefore identify extendability into the target with extendability into the indicated stage.

Use the simplicial cocycle model of \(K(\mathbb Z,2)\). An explicit stage model has pairs \(z\in Z^2\) and \(b\in C^{2n-1}(-;R)\) satisfying
\[
   \delta b=(\overline z)^{\smile n},
\]
where \(R=\mathbb Z\) for \(P_n\) and \(R=\mathbb Z/(n!)\) for \(Y_n\). Here \(\overline z\) denotes coefficient change. This is the pullback of the contractible cochain fibration \(C^{2n-1}\to Z^{2n}\) along the universal cup power. Choose a fixed integral 2-cocycle \(a\) on a triangulation of \(P_n\) representing \(x\). The pair \((a,0)\) supplies the map from \(P_n\) to the stage, since \(P_n\) has triangulation dimension \(2n-2\). The lift agrees up to homotopy with the stage map over the primary class because \(H^{2n-1}(P_n;R)=0\). With barycentric subdivision, simplicial maps become order-preserving along each simplex, so the Alexander–Whitney cup formula commutes with simplicial pullback. Boundary conditions for a map into \(P_n\) thus become \(z|_{\partial M}=f^*a\) and \(b|_{\partial M}=0\).

For the general \(Y_n\)-extension decision problem one can instead precompute a compatible pair \((a_Y,b_Y)\) on its fixed triangulation. The primary generator has reduction whose \(n\)-th cup power vanishes as a cohomology class by its Postnikov invariant. One can find \(b_Y\) by finite linear algebra. The resulting map to the stage agrees over the primary class with the stage map, since the triangulated CW type has \(H^{2n-1}(Y_n;R)=0\). Both classes agree up to homotopy upon restriction to \(P_n\), which is enough for extension on a subcomplex via the homotopy extension property. In the decision algorithm on an arbitrary pair \((X,A)\), the given \(b_A\) is pulled back from \(b_Y\), extended as a cochain \(b_0\) by zero off \(A\), and the residual obstruction is \([(\overline z)^n-\delta b_0]\) in \(H^{2n}(X,A;R)\). In the manifold problem \(b_0=0\).

For oriented connected \(M\), \(H^{2n}(M,\partial M;R)\cong R\) by evaluation on the fundamental class. This proves equivalence of conditions 2 and 3 and also gives the criterion for extension into \(P_n\) before stabilization, with zero as an integer in place of zero modulo \(n!\).

## Effect of the connected sum

Use the pinch of the neck of the connected sum to a point, giving a map \(M\# V_n\to M\vee V_n\), which is the identity on the original boundary. With integral coefficients it identifies the relative degree-two cohomology of \(M\# V_n\) with the direct sum of the relative degree-two cohomology of \(M\) and the degree-two cohomology of \(V_n\). The gluing sphere has dimension \(2n-1\ge 3\) and no cohomology in degrees one or two, so the assertion follows from the relative Mayer–Vietoris sequence. Cohomology in positive degrees from the two wedge summands has product zero, and the relative fundamental class pinches to the sum of the two fundamental classes with their chosen orientations. These assertions also describe the obstruction for nonzero boundary \(f\): choose a primary extension on \(M\) and the zero primary cocycle on \(V_n\) as the origin. Relative variations are the direct sum just described, and the stage obstruction is natural for maps of pairs. Equivalently the cup power on the wedge splits into the relative top obstruction for its \(M\) summand and the ordinary cup power on \(V_n\).

Let \(u_i\) denote the positive degree-two generator of the \(i\)-th sphere factor. Each \(u_i^2=0\), and the evaluation of \(u_1\cdots u_n\) is one. Hence the correction made by \(V_n\) is
\[
   \big\langle (t_1u_1+\cdots+t_nu_n)^n,[V_n]\big\rangle
      = n!t_1\cdots t_n .
\]
Its image equals \(n!\mathbb Z\), since \(t_2=\cdots=t_n=1\) gives every multiple. Several summands have the same total image. Consequently the stabilized extension equation is exactly condition 3. When the congruence holds, take
\(t_1=-\langle z^n,[M,\partial M]\rangle/n!\) and \(t_i=1\) for the other factors.

When \(M\) is nonorientable, \(H^{2n}(M,\partial M;\mathbb Z)\cong\mathbb Z/2\) by duality with the orientation system. Coefficient change to \(\mathbb F_2\) is an isomorphism in that degree. Coefficient change to \(\mathbb Z/(n!)\) is also an isomorphism, since \(n!\) is even and \(H^{2n}(M,\partial M;\mathbb Z/(n!))\) is the quotient of \(\mathbb Z/(n!)\) by the doubling subgroup. The same neck pinch has sum formula for the evaluation on the mod-two fundamental class. Each \(V_n\) contributes zero modulo two. This proves the asserted nonorientable equivalences.

For \(n=2\), the distinction between zero and one stabilization can occur even for \(M=D^4\). A boundary map representing two times the Hopf generator has nonzero top obstruction over \(D^4\) and has even obstruction, so it extends after one \(S^2\times S^2\) sum. A boundary Hopf generator has odd obstruction and stays obstructed under any number of such sums. More generally on \(D^{2n}\), a boundary degree \(n!\) in the attaching generator needs one sum and a degree one boundary map stays obstructed after any number of sums.

## Polynomial algorithm and witness

Sparse integer boundary matrices give the cocycle equations
\(\delta z=0,\ z|_{\partial M}=f^*a\). Integer normal-form algorithms compute a particular solution \(z_0\) and an integral basis \(v_1,\ldots,v_r\) of the associated homogeneous lattice in polynomial bit time. If no solution exists, the answer is negative. All solutions are \(z_0+\sum x_i v_i\) for integer arguments \(x_i\). Expanding the fixed-degree cup power and evaluating on the relative fundamental chain gives a polynomial \(F(x)\) of total degree at most \(n\). There are at most \(\binom{r+n}{n}\) monomials, and all coefficients have polynomial bit length. Mod two the same formula uses the sum of the top simplices as the mod-two fundamental class if the source is nonorientable.

The following elementary sparse-witness estimate gives a direct deterministic search with an explicit exponent. Let \(G\) be an integer polynomial of total degree at most \(D\) and fix a prime power \(q=p^a\). If \(G=0\bmod q\) is soluble, then it has a solution with at most \(D(q-1)\) nonzero coordinates. To prove it, choose a solution of minimum support size \(s\), with the chosen supported values denoted \(h_i\). Substitute \(x_i=h_i e_i\) on this support, where each \(e_i\) takes values in \(\{0,1\}\), and set the other arguments to zero. Write the resulting polynomial on that cube as \(\sum_S c_S e_S\), with \(e_S=\prod_{i\in S}e_i\), after reducing repeated powers. Each \(|S|\le D\). In the Boolean coordinate algebra over \(\mathbb F_p\) and in formal power series in \(T\), the function
\((1+T)^{G(he)}\) is represented by
\[
    \prod_S \left(1+\big((1+T)^{c_S}-1\big)e_S\right).
\]
Negative exponents use the formal inverse and cause no truncation problem. The coefficient of \(T^{p^j}\) has degree at most \(Dp^j\) in the Boolean coordinate algebra, since every nonconstant-in-\(T\) factor starts in degree at least one. Pointwise, the coefficient is the \(j\)-th base-\(p\) digit of \(G(he)\) modulo \(p\): modulo \(T^{p^{j+1}}\) the series depends only on the exponent modulo \(p^{j+1}\), and the characteristic-\(p\) binomial identity factors the reduced exponent into its digits. Multiply the factors \(1-d_j^{p-1}\) for the \(a\) digit functions \(d_j\). This is the indicator of \(G=0\bmod q\) and has Boolean polynomial degree at most
\[
      D(p-1)\sum_{j=0}^{a-1}p^j=D(q-1).
\]
Minimality of the chosen support means the indicator is one only at the all-ones point of this cube. Its unique multilinear representative is \(e_1\cdots e_s\), with degree \(s\). This proves the estimate, including cases with no nonzero arguments.

For every prime power \(q\) in the fixed factorization of \(n!\), enumerate the supports of size at most \(n(q-1)\) and the assignments of nonzero values modulo \(q\) to them. Evaluate \(F\) modulo \(q\) and stop that search at the first root. If at least one such prime power has no root, the answer is negative. Otherwise combine those roots coordinatewise by the Chinese remainder theorem. The exponent in the runtime depends only on the fixed \(n\), and enumeration is directly constructive. The proof of polynomial solvability of a single explicit congruence is in line with the more general finite-ring results of Horváth, Lawrence and Willard. The bounded-degree argument here also supplies a support cap that can be used directly. [Finite-ring equation solvability, Theorem 6](https://www.math.uwaterloo.ca/~rdwillar/documents/Publications/SMsat.pdf) · [Aichinger’s small-witness method for supernilpotent algebras](https://arxiv.org/abs/1901.07862)

For \(n=2\), graded commutativity with one relative factor shows the square of a primary variation is additive modulo two, including the mixed term with \(z_0\). The resulting mod-two function is affine linear. For \(n=3\), the coefficients of distinct triple products are multiples of six, and those of every two-variable mixed cubic are multiples of three. Thus modulo three, the function on \(\mathbb F_3^r\) is affine linear, since the only varying powers are cubes. Modulo two its multilinear representative on \(\mathbb F_2^r\) has degree at most two. The last test checks the zero vector and all vectors of weights one or two: if the reduced polynomial is identically one on that set it is identically one everywhere, by direct coefficient recovery from those evaluations. For \(n=3\) these procedures give a cubic cup expansion followed by explicit linear work and only quadratically many binary argument choices.

The found coordinates specify \(z\) and the stabilizing coordinates above. The cochains for their combined class can be built without an explicit pinch map. Remove the interiors of small triangulated balls, adjust the representative \(z\) by an integral coboundary on the removed ball to make its restriction to the boundary sphere zero, and arrange the same for the class on \(V_n\). Such modifications preserve each fixed boundary because the ball lies in the interior. The restrictions then glue as cocycles. A sufficiently fine fixed-depth subdivision of a chosen top simplex supplies the interior ball and the new triangulation, with polynomial overhead for fixed dimension. Once the top obstruction is zero, solve \(\delta b=z^n\), with \(b=0\) on the original boundary, by integral normal form. Thus the procedure outputs fully checkable cochain data of polynomial bit length. A genuine continuous extension exists by the connectivity argument, and a simplicial representative can be obtained by separate relative enumeration if desired.


## Arbitrary pairs with a bounded number of top obstruction coordinates

The polynomial algorithm also applies to general finite simplicial pairs \((X,A)\) of dimension at most \(2n\), with an arbitrary given \(A\to Y_n\), if the finite abelian group \(H^{2n}(X,A;\mathbb Z/(n!))\) has at most \(s\) nontrivial invariant factors, for fixed \(n,s\). The assertion holds with any fixed modulus \(m\ge1\) in place of \(n!\), using the corresponding target \(P_n\cup_{m\eta_n}e^{2n}\). There is no manifold or orientability requirement for this version.

Indeed, the top group is the cokernel of the relative coboundary matrix in degree \(2n-1\), taken over \(\mathbb Z/m\). Taking that integer matrix together with \(mI\), Smith normal form computes the invariant factors \(e_i\mid m\) and maps each residual cocycle to its coordinates in \(\prod_i\mathbb Z/e_i\). Each coordinate of the obstruction is then an explicit polynomial \(G_i(x)\) of degree at most \(n\) in the integral free parameters of the primary cocycle. For each prime dividing \(m\), the \(i\)-th constraint either disappears or has modulus \(p^{a_i}\) with \(a_i\ge1\). If the system at this prime has a solution, apply the minimal-support argument above to the product of its equation indicators. The degree of that product is at most
\[
          n\sum_{i\colon\,a_i\ge1}(p^{a_i}-1).
\]
This bounds the number of nonzero coordinates needed at that prime. Enumerate supports up to the bound and nonzero residues modulo the largest \(p^{a_i}\); then combine the per-prime solutions by the Chinese remainder theorem. Every bound is constant for fixed \(n,m,s\). The resulting primary vector and the linear equation for the last cochain give the same checkable polynomial-bit witness. Polynomial running time here depends on a bound on the number of invariants, not on any bound on the number of cells.

## NP-completeness for arbitrary sources

The same integral linear preprocessing works for a general pair, with boundary cochain \(b_A\) as in the model. For membership in NP, a certificate need specify only a value modulo \(n!\) for each integral free coordinate \(x_i\). These recover an integral lift \(z\) of polynomial bit length, and testing whether
\((\overline z)^n-\delta b_0\) is a relative coboundary is polynomial over the fixed finite ring by integer linear algebra with slack variables for the modulus. This verifies membership for every boundary map into \(Y_n\).

For hardness use Boolean circuits with AND and NOT gates, starting with a wedge with one sphere per wire and a distinguished pinned sphere of degree one. Use copies of
\[
       N=\mathbb CP^{n-1}\times S^2 .
\]
Its CW structure has one top \(2n\)-cell, whose boundary is a map \(S^{2n-1}\to N^{(2n-1)}\). In the skeleton identify the two coordinate spheres with the desired wire or pinned spheres, by mapping cylinders attached on the wedge if two roles refer to the same sphere. Below the top term, maps to \(Y_n\) are determined up to the evaluation needed here by their degree-two cohomology: the only nonzero homotopy group below \(2n-1\) is \(\pi_2=\mathbb Z\). In detail, the skeleton of \(N\) has dimension \(2n-2\), since its CW cells have even dimensions. Its two coordinate sphere degrees give an integral degree-two class \(x u+y v\), where \(u\) and \(v\) come from the projective-space and sphere factors. Every such choice extends over the skeleton. The attaching map's value in \(\pi_{2n-1}(Y_n)\) is exactly the residue of its cup obstruction
\[
      \big\langle (x u+y v)^n,[N]\big\rangle=n x^{n-1}y ,
\]
since \(u^n=0\), \(v^2=0\) and \(u^{n-1}v\) evaluates to one. The top obstruction is well defined independent of choices of the skeleton map relative to its designated coordinate spheres. This also follows by agreement of the prescribed primary class and by the absence of any \((2n-1)\)-cells before the top cell.

For an AND gate with inputs \(x,y\) and output \(z\), use two copies whose top obstruction values are \(nx^{n-1}y\) and \(n\,1^{n-1}z\). Attach a single top cell by the difference of their attaching maps in the common skeleton. Such addition is realized by pinching the attaching sphere, so its obstruction is \(n(x^{n-1}y-z)\). For a NOT gate use three template copies with second coordinates choosing \(1,x,z\) and first coordinate pinned in all three. The signed attaching sum has obstruction \(n(1-x-z)\). Pin the circuit output to one using the same signed linear template. Triangulate copies of the skeleton, mapping cylinders for marked sphere inclusions, and mapping cylinders and cones of the fixed composite attaching templates. The number of simplices per gate is bounded in terms of \(n\), because each gate only uses two or three fixed templates with finitely many patterns of shared sphere roles. The lower skeleton includes the fixed pinned sphere as a subcomplex, and the entire input has dimension at most \(2n\).

A satisfying Boolean assignment makes every displayed obstruction zero integrally and hence gives an extension. Conversely, extensibility forces all displayed obstructions to vanish modulo \(n!\). Dividing the respective congruences by \(n\) leaves modulus \((n-1)!\), which is even when \(n\ge3\). Reducing modulo two gives \(xy=z\), \(1-x=z\), and the required output, since every binary element equals its positive powers. Thus the recovered Boolean assignment satisfies the circuit. This is a polynomial-time many-one reduction.

The published Hopf-cell example concerns the \(n=2\) target \(S^2\cup_{m\eta}e^4\) for variable fixed \(m\); for \(m=2\) it gives a polynomial algorithm on all four-complexes. The factorial choices in higher dimension give the new same-target contrast between manifold sources and arbitrary sources. The full topology and complexity proofs here are written mathematics. [Manin conjecture paper, four-dimensional example](https://hexagonmath.org/2612.00484v2) · [Prior dimension-dependent extension complexity](https://arxiv.org/abs/1302.2370)

