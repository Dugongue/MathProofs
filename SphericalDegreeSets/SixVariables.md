# Integral singular vectors of a cubic in at most six variables

## The theorem

Given an integral homogeneous cubic $F$ in $b\le6$ variables, integral linear forms $l_i$, prescribed integers $a_i$ with at least one nonzero, and a list of permitted residues of the vector modulo a positive integer, it is decidable whether
$$
 x\in\mathbb Z^b,\qquad \nabla F(x)=0,\qquad l_i(x)=a_i
 \quad\text{for every }i
$$
has a solution with permitted residue. The decision is uniform, including in the cubic. The proof uses effective results about integer points and gives no useful bound on running time.

**Consequence for six-manifolds.** With the finite topological data of [D. Ganz, *Arithmetic and universality in six-dimensional topology*, §§5–6](https://hexagonmath.org/pdf/2612.01531v1#page=23), the simultaneous sphere degree problem for closed simply connected smooth six-manifolds of second Betti number at most six is decidable. In particular the least second Betti number in Question 30.1 of that preprint is **at least seven**, both with and without the additional stable parallelizability and third homology requirements. The exact minimum remains undetermined. The earlier direct bound in Theorem 6.3 is four for decidability of retraction.

Indeed $H^2(M;\mathbb Z)$ is free. Take $F(u)=\langle u^3,[M]\rangle$. Its derivatives give three times the evaluations of $u^2$ on a basis under the Poincaré pairing, detecting exactly the free part. In a splitting of $H^4$, the torsion part of the square is determined modulo the exponent of its torsion group by bilinearity. We use Ganz's Theorems 5.4 and 5.5 as external preprint inputs. For spin sources impose also $\langle p_1(TM)u,[M]\rangle=0\bmod48$. For nonspin sources there is no extra test. These conditions together are equivalent to $u$ being induced by a map to $S^2$. Degrees are integral linear forms in $u$, and the all-zero request has a constant solution. For retraction impose degree one on the given sphere. Homotopy extension adjusts the map to be the identity there. This works for each fixed manifold using its finite constants.

## 1. Curves with a moving hyperplane

Consider a projective geometrically integral curve over $\mathbb Q$ of geometric genus at most one. We seek an integral vector on its affine cone with prescribed residue and $l(x)=a\ne0$. If $l$ vanishes on the curve there is no solution. Otherwise the affine chart normalized by $l(x)=a$ is isomorphic to the corresponding open subset of the curve.

In genus one project this affine chart birationally to a plane by two integral linear functions. Choose a nonconstant first coordinate, then a primitive element over its rational function field by a linear combination of the coordinates. Only finitely many coincidences between distinct embeddings must be avoided, so integer coefficients suffice. Rational inverse identities can be tested by elimination. Integral vectors give integral pairs on the plane image closure. Use the effective genus-one bound of [W. M. Schmidt, Theorem 4](https://www.numdam.org/article/CM_1992__81_1_33_0.pdf#page=4), also [Baker and Coates](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/integer-points-on-curves-of-genus-1/2E2195CEC3D50EA56836A7C0945603B3). Each fiber is finite because the first coordinate is nonconstant on an irreducible curve. Solve the resulting zero-dimensional problems and check all tests.

In genus zero check singular points separately by elimination. The smooth projective normalization is a conic by its anticanonical system, which becomes the complete degree-two system on the projective line after base change. Test the conic for a rational point by Hasse–Minkowski and parametrize from one if possible. One can find this model by enumerating nonsingular rational conics and mutually inverse rational maps on dense opens, testing identities by elimination. Smooth rational points lift to the normalization. After parametrization one obtains integral homogeneous binary forms $P_i(s,t)$ of equal positive degree without common geometric projective zero by removing the common factor. They give the normalization map since maps from smooth projective curves extend uniquely across omitted points.

For any tuple $P$ of integral forms of common degree without common projective zero a computable $D>0$ satisfies
$$
 \gcd(P_1(v),\ldots,P_b(v))\mid D\qquad\text{if }v\text{ is primitive}.
$$
Indeed the ideal over the rationals contains a power of each variable by the Nullstellensatz. Clear denominators in these identities and take a common multiple. Consequently every integral vector above a parametrized rational point has the form $mP(v)/D$ with $m$ integral. Conversely one may allow all nonzero integer tuples $v$, checking integrality directly.

Thus $m\,l(P(v))=Da$. Enumerate the signed divisors $m$ and solve a binary form equation with nonzero right hand side. The residue and integrality tests are finite residue conditions on $v$ modulo $D$ times the requested modulus. Factor the binary form over the rationals into primitive integral irreducibles and a scalar, and enumerate possible signed factor values by divisibility. An irreducible factor of degree at least three gives a finite effective list by [effective Thue theory](https://math.deweger.net/papers/%5B6%5DTzdW-Thue-JNumTh%5B1989%5D.pdf). Two distinct irreducibles at prescribed nonzero values give finitely many solutions since their leading forms have no common projective zero. With a single linear or quadratic factor solve its prescribed value on each residue class by substitution and linear algebra or the [Grunewald–Segal algorithm for one quadratic equation](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/how-to-solve-a-quadratic-equation-in-integers/8A32C96D9C99FD9389B240556129893C). This includes powers of a quadratic and indefinite equations with infinitely many solutions.

## 2. Cutting down to a spanning component

Work projectively over the algebraic closure. Use standard effective polynomial elimination, absolute irreducible decomposition over algebraic numbers, and normalization of curves to compute geometric genus. All decompositions are of reduced zero sets. Rational linear restrictions are implemented by lattice bases for the integer kernels after clearing denominators. Congruences pull back to finite residue lists.

Retain $l(x)=a\ne0$ and impose $a l_i-a_i l=0$ as homogeneous restrictions. On any resulting rational subspace $W$ of vector dimension $r$, keep **all** original derivatives restricted to $W$. Let $P=F|_W$. The tangential equations are its derivatives, and there are at most $b-r$ further quadratics from complementary directions.

If a geometric component spans a proper subspace, choose a nonzero algebraic linear form annihilating it. Expand its coefficients in a rational basis of a number field and take any nonzero rational coefficient form. All rational points of that component satisfy this new equation. Recurse on the resulting proper rational subspace with all original tests. Enlarging a component in this way cannot give false positives and dimension drops. Zero-dimensional sets are tested directly, since each rational projective point has at most one representative with $l(x)=a$. For a curve not defined over $\mathbb Q$ intersect it with a distinct conjugate and check the finite intersection for rational points.

If $P=0$ and $r\ge5$, there is at most one quadratic, decided after the linear and residue conditions by Grunewald–Segal. For $r=4$ there are at most two. If there is just one independent equation the same method applies. Two independent quadrics sharing a linear factor give only components of proper span, by factoring out the linear form. Without a common factor, any spanning curve component has degree at most four by Bézout and hence genus at most one by the Castelnuovo bound in projective three-space. For $r\le3$ the only positive-dimensional proper components are lines or plane conics. These cases use §1 or linear and quadratic equations.

## 3. Projecting from a singular secant

Assume $P\ne0$. We first study the singular locus of $P$ itself. Euler's identity gives $P=0$ on it. If a component $Z$ spans the ambient projective space then $P$ is irreducible over the algebraic closure, since the singular locus of a linear times a quadratic lies in the union of the linear hyperplane and the singular linear space of the quadratic.

For $r\le3$ an irreducible cubic has no positive-dimensional singular component. For $r\ge4$ take two points of $Z$ as the first coordinate points, writing the remaining coordinates as $y$. Singularity at both eliminates all terms with a squared first or second variable. Thus
$$
 P=x_0x_1 L(y)+x_0 Q_0(y)+x_1 Q_1(y)+C(y).
$$
We can choose the points so that $L\ne0$. Otherwise the trilinear polarization would vanish on any pair from $Z$ and any third vector, contradicting spanning. The chart $L\ne0$ meets $Z$. There the first two derivatives recover $x_0=-Q_1/L$ and $x_1=-Q_0/L$. In fact
$$
 LP=(Lx_0+Q_1)(Lx_1+Q_0)+G,\qquad G=LC-Q_0Q_1.
$$
The quartic $G$ cannot vanish identically by irreducibility. In the chart $L=1$ this is an invertible change of coordinates followed by a product of two new variables plus $G$. Hence the singular locus there projects isomorphically to the singular locus of the projective quartic in $\mathbb P^{r-3}$ on the same chart. The closure of the image of $Z$ is a component and spans this projective space. A projected linear relation would lift to one on $Z$.

For $r=4$ this is impossible, since a binary quartic has only finitely many roots. For $r=5$ the only possible positive-dimensional spanning singular component of a plane quartic is a repeated irreducible conic. Thus the original component is a rational curve geometrically. Imposing any additional complementary derivative either preserves it or cuts it down to finitely many points.

For $r=6$ the projected space is $\mathbb P^3$. Suppose the image is a spanning curve. Within a single reduced irreducible factor of degree $d\le4$, a curve along which that factor is singular has degree at most $(d-1)(d-2)/2$. Indeed a general plane section is integral by Bertini and has at least the degree of the curve many distinct singular points, each consuming at least one unit of arithmetic genus. So a spanning curve here has degree three and genus zero. If it lies on two distinct factors, both have degree at least two by spanning. They are quadrics, and §2 gives genus at most one. A repeated factor containing the curve would give a surface of singular points and the curve would not be a component. This accounts for all curve components and proves the required geometric genus bound by birationality.

The only remaining possibility is a spanning surface projecting onto a repeated irreducible quadric.

## 4. The two surface cases

First suppose the cubic has a vertex direction, meaning a nonzero vector whose directional derivative vanishes identically. The space of these directions is rational by linear algebra. Choose a primitive integral one and extend it to an integral basis. In those coordinates $P$ is independent of the last coordinate $z$. Its singular cone is the product of the five-variable singular cone with the free line. A spanning surface component therefore comes from a spanning curve in five variables. By §3 that curve has genus zero. It is unique, since the same projection chart meets every spanning component and the plane quartic has just one repeated conic. It is therefore defined over $\mathbb Q$.

Test the line above the origin separately. For the curve use the parametrization of §1, checking its singular points separately by linear equations on the plane over each rational point. The distinguished degree equation reads
$$
 m l_0(P_*(s,t))+D c z=Da
$$
where $P_*$ denotes the binary parametrization, $l_0$ is the form on the five base variables and $c$ its coefficient on the free coordinate. If $c=0$, apply §1 for each permitted residue of $z$. Otherwise eliminate $z$. Its integrality and residue, and all base integrality and residue conditions, are congruences on $m,s,t$ modulo a common computable modulus, for instance $D|c|$ times the original modulus. Enumerate residues. Any admitted residue has lifts with $m\ne0$ and $(s,t)\ne(0,0)$, and no coprimality condition is needed. At dimension six all other linear conditions have already been absorbed in §2.

Suppose finally there is no vertex direction. Work first over the algebraic closure. Write $G=-R^2$ for an irreducible quadratic $R$. Modulo $L$ we have $\bar Q_0\bar Q_1=\bar R^2\ne0$. The two reduced quadratics cannot be proportional. Otherwise the formulas for $x_0,x_1$ would give a linear relation on the spanning surface. By unique factorization they are squares of independent linear forms up to constants. Indeed any shared linear factor would leave two proportional linear factors, and a common quadratic would already give proportionality. Absorb constants and translate $x_0,x_1$ by linear forms to remove multiples of $L$ in $Q_1,Q_0$. Such translations preserve $G$ by the displayed product identity. We have
$$
 Q_0=-A^2,\qquad Q_1=-B^2,\qquad R=AB-LM
$$
after choosing the sign of $R$. Substitution gives
$$
 P=\det\begin{pmatrix}x_0&M&B\\M&x_1&A\\B&A&L\end{pmatrix}.
$$
The six entries are independent since dependence would leave a vertex direction. The singular locus is exactly the rank-one symmetric matrices projectively, since derivatives are the cofactors with the off-diagonal ones doubled. It is a Veronese surface.

This surface is split over $\mathbb Q$ in the given embedding. Indeed the line bundle $K_Z^{-1}\otimes\mathcal O_Z(-1)$ is rationally defined and becomes $\mathcal O_{\mathbb P^2}(1)$ over the algebraic closure. Global sections commute with field extension, so its complete system identifies the surface with the rational projective plane. The original embedding is the complete quadratic one, as can again be checked after base change. An integral tuple of six quadratic forms giving the isomorphism can be found by enumerating invertible rational changes of the six Veronese coordinates and testing the defining equations. Inclusion suffices by dimension and irreducibility. There is no need to find rational singular points in advance.

Apply the denominator observation in §1 with three parameters. The scalar $m$ again divides $Da$, and for each choice there is just one ternary quadratic equation with finite residue restrictions, decided by Grunewald–Segal.

All geometric case distinctions can be made on the original components by dimension, span and the linear vertex test. The projection arguments prove bounds over the algebraic closure without requiring a rational secant. A spanning component of the full system lies in a spanning singular component of the restricted cubic, so the extra derivatives in smaller dimensions were all accounted for. This completes the decision proof. $\square$
