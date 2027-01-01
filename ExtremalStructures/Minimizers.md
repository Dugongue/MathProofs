# Prescribed spaces of mass minimizers in compact simple Lie groups

A space of minimizing cycles can have arbitrary finite-dimensional compact topology even when each minimizing cycle in the primitive class is an embedded, totally geodesic round three-sphere. The construction also describes the minimizing real currents and the distances between them.

Write $G=\operatorname{Sp}(m)$ for the compact quaternionic unitary group, $m\ge2$, with the bi-invariant metric $g_0$ from the real Frobenius inner product. Identify $\mathbb H\mathbb P^{m-1}$ with the rank-one quaternionic orthogonal projections and use their Euclidean chordal distance $d(P,Q)=\|P-Q\|_F$. For a unit quaternionic column $q$ with $P=qq^*$ write

$$
H_P=\{I+q(z-1)q^*:z\in\mathbb H,\ |z|=1\}.
$$

These subgroups are independent of the choice of $q$. Give them the orientations induced by the unit quaternions with positive tangent frame $i,j,k$ at $1$. Denote their integration currents by $[H_P]$ and their common homology class by $a$.

## Results

**Theorem 1.** For every nonempty compact $K\subset\mathbb H\mathbb P^{m-1}$ there are positive-Ricci metrics conformal to $g_0$ and arbitrarily close to it in $C^\infty$ with all of the following properties.

1. The entire space of mass-minimizing integral cycles in the generator $a\in H_3(G;\mathbb Z)\simeq\mathbb Z$ is $\{[H_P]:P\in K\}$. These are totally geodesic unit round three-spheres, any two distinct ones meeting exactly at the identity. There is no incidence constraint on the competitors.
2. Simultaneously for every integer $k\ge1$ the integral minimizers in $ka$ are precisely the unordered sums of $k$ of these cycles, allowing repetitions. Their space with the flat topology is homeomorphic to the symmetric product $\operatorname{Sym}^k K$.
3. The mass-minimizing real normal cycles in $a$ are precisely
$$
T_\mu=\int_K [H_P]\,d\mu(P),\qquad \mu\in\mathcal P(K),
$$
where $\mathcal P(K)$ consists of all Borel probability measures. This is an affine bijection, bi-Lipschitz from the Wasserstein distance $W_1$ for $d$ to the real flat norm distance. In particular every minimizer has a unique representing probability measure. For $ka$ replace probabilities by positive measures of mass $k$.
4. The metric can belong simultaneously to all Gevrey classes of orders greater than one. When $K$ is a real algebraic subset in projector coordinates, the metric can be real analytic.

Thus **every nonempty compact metric space of finite covering dimension $n$** occurs as the full space in part 1, with the other conclusions for its chosen embedding, whenever $4(m-1)\ge2n+1$. Indeed the Menger–Nöbeling embedding theorem puts it into $\mathbb R^{2n+1}$, hence into one affine chart. In particular a single underlying group $\operatorname{Sp}(2)$ suffices for all compacta of dimension at most one. Every real projective algebraic set can be used in the analytic assertion by taking its real rank-one projectors, as explained below.

**Theorem 2.** For any nonempty real projective algebraic set, possibly after increasing $m$, there are also **left-invariant** analytic metrics of positive Ricci curvature arbitrarily close to $g_0$ for which the full primitive integral minimizing family consists of all left cosets of the subgroups indexed by a copy of that set. Its subfamily through the identity, or equivalently its quotient by left translations, is homeomorphic to the prescribed set. All higher positive classes again have just the sums of the prescribed cosets.

The two theorems differ in their metric constraints. The homogeneous version retains left translations, while the conformal version selects the actual spheres. We use the classical Cartan calibration, whose contact orbit was identified by Tasaki, as discussed in [Robles, *Parallel calibrations and minimal submanifolds*, §3](https://projecteuclid.org/journals/illinois-journal-of-mathematics/volume-56/issue-2/Parallel-calibrations-and-minimal-submanifolds/10.1215/ijm/1385129954.pdf#page=8). For related constructions of conformal metrics making a prescribed submanifold minimizing see [Zhang, *On extending calibration pairs*](https://www.sciencedirect.com/science/article/pii/S000187081530476X). The contact calculation and the linear sections used for Theorem 2 are related to [*Universal faces of the Grassmannian of three-planes*](../RealizationAndRigidity/CalibrationFaces.md). We include the arguments needed here.

## 1. The calibration and the homology generator

The fibration $\operatorname{Sp}(j-1)\to\operatorname{Sp}(j)\to S^{4j-1}$ is obtained by taking the last column. Starting with $\operatorname{Sp}(1)=S^3$, its homotopy sequence shows that $G$ is simply connected, $\pi_2(G)=0$ and the upper-left $\operatorname{Sp}(1)$ includes by an isomorphism on $\pi_3$. Hurewicz gives the claimed generator in degree three. Every $H_P$ is conjugate to this subgroup, preserving the indicated orientation. Conjugations are isotopic to the identity by connectedness. The orientation is well defined since changing $q$ by a right unit scalar acts by conjugation on the quaternions. We use homology of cycles in the usual current sense, with the standard identification with manifold homology for integral currents and evaluation against closed forms for real cycles. The comparisons between our real candidates will also have explicit real normal fillings.

On the Lie algebra of skew-Hermitian quaternionic matrices use

$$
\langle A,B\rangle=\operatorname{Re}\operatorname{tr}(A^*B),\qquad
\Phi(A,B,C)=\tfrac12\langle[A,B],C\rangle .
$$

Ad-invariance of the inner product follows from cyclicity of real trace. Hence the left-invariant extension of $\Phi$ is alternating and closed. In the exterior derivative on four left-invariant vectors the paired terms reduce by invariance to the Jacobi identity. For unit matrices,

$$
\Phi(A,B,C)=\langle AB,C\rangle
\le\|AB\|_F\le\|A\|_{\rm op}\|B\|_F\le1,
$$

using $(AB)^*=BA$. Equality implies $A$ has quaternionic rank one by equality of its operator and Frobenius norms. Cyclically the same holds for $B,C$. Each such matrix has kernel orthogonal to its image and is of the form $q b q^*$ for a unit imaginary quaternion $b$. Equality of the product norm forces the image line of $B$ to be the image line of $A$, and likewise for $C$. The frames $q i q^*,q j q^*,q k q^*$ are orthonormal with value one. Thus the complete contact list at the identity consists of the oriented tangent spaces of $H_P$.

Write $w(P)$ for their unit three-vectors. For $P=qq^*$ and $Q=rr^*$ we have

$$
\langle w(P),w(Q)\rangle=|q^*r|^6 .
$$

The cross Gram matrix represents, up to transpose, the map on imaginary quaternions $b\mapsto(q^*r)b\overline{(q^*r)}$. This is a rotation times $|q^*r|^2$ or the zero map. The determinant gives the formula. The nonnegative sign will control currents whose mass vectors need not be simple.

Each $H_P$ is a totally geodesic subgroup for $g_0$, since one-parameter subgroups are geodesics. Its metric is the unit round metric by the frame calculation and left invariance. Write $V$ for its volume. In particular $\int_{H_P}\Phi=V$. Both metrics below dominate $g_0$ and agree with it on the desired tangent planes. Therefore $\Phi$ has comass at most one for them and each candidate sphere still has volume $V$. The pairing with $\Phi$ bounds the mass below by $kV$ in class $ka$. Equality forces calibration almost everywhere. More explicitly, a finite-mass real current is a vector-valued measure, written as a unit mass vector times its mass measure. The mass unit ball is the convex hull of oriented unit simple vectors, by duality with comass. Thus equality puts the unit mass vector in the convex hull of the calibrated simple vectors almost everywhere. Integral currents have simple oriented unit vectors almost everywhere.

Finally $g_0$ has positive Ricci curvature. For an orthonormal Lie algebra basis $E_j$ the bi-invariant curvature formula gives $\operatorname{Ric}(A,A)=\frac14\sum_j\|[A,E_j]\|^2$, positive for $A\ne0$ since the Lie algebra has zero center. Positivity persists under sufficiently small $C^2$ changes on the compact group.

## 2. A conformal metric selecting the desired union

Let $Y_K=\bigcup_{P\in K} H_P$, a compact set by local unit sections of the quaternionic lines and compactness. For $g\ne I$ put

$$
D(g)=\|g-I\|_F^2,\qquad R(g)=\frac{(g-I)(g-I)^*}{D(g)} .
$$

For $g\in H_P\setminus\{I\}$ this recovers $P$, and $D(g)=|z-1|^2$. In particular distinct spheres meet exactly at $I$. Conversely, if $g-I$ has quaternionic rank one then $g$ acts trivially on a hyperplane and preserves its orthogonal line, so $g\in H_{R(g)}$.

Choose a nonnegative smooth $F$ on $G$ vanishing precisely on $Y_K$ and put

$$
g_\eta=(1+\eta F)^2g_0,\qquad \eta>0 .
$$

We detail the regularity choices at the end. These metrics converge smoothly to $g_0$. On $Y_K$ we have $F=dF=0$ by nonnegativity. Thus the connections coincide there and the selected spheres remain totally geodesic. The comass is strictly below one outside $Y_K$. Every minimizing real or integral cycle in a positive multiple of $a$ must therefore be supported on $Y_K$.

## 3. Why all real minimizers are mixtures

Let $Y$ be the union of **all** these subgroups with $I$ removed. This is an embedded smooth manifold in $G\setminus\{I\}$. In local coordinates it is the bundle over $\mathbb H\mathbb P^{m-1}$ with coordinates $(P,z)$, $z\in S^3\setminus\{1\}$, parametrized by $g=I+q(P)(z-1)q(P)^*$ for a smooth local unit section. The inverse is $P=R(g)$, $z=q(P)^*gq(P)$. Transitions on the punctured spheres are conjugations.

Take a minimizing real cycle $T$. Its vector measure on $G\setminus\{I\}$ is tangent to $Y$. Indeed if a local defining function $b$ vanishes on $Y$, the boundary equation applied to $b\alpha$ gives $T(db\wedge\alpha)=0$ for all compactly supported two-forms $\alpha$ there. The conormals given by such functions span the conormal space. This proves the tangency assertion by testing the coefficients of the measure.

At $g\in H_P\setminus\{I\}$, every tangent vector $\dot g$ to $Y$ satisfies

$$
(I-P)g^{-1}\dot g(I-P)=0 .
$$

Differentiate the displayed parametrization. Each term has a factor $q$ on the left or $q^*$ on the right, and $g$ acts trivially on the complementary space. Consequently the left-translated tangent three-vector of $T$ is orthogonal to $w(rr^*)$ for every unit $r\perp q$, since every matrix of that three-plane is supported on the complementary block. By calibration at a point of $Y_K$ the same mass vector is a convex combination of $w(q' q'^*)$. Pairing with $w(rr^*)$ gives a sum of nonnegative terms $|r^*q'|^6$. Testing a quaternionic orthonormal basis of $q^\perp$ forces every positive-weight line to equal $P$. Thus the mass vector is exactly the oriented unit volume vector of the punctured sphere fiber.

We record the measure argument to avoid a rectifiability assumption. In a local bundle chart with oriented fiber coordinates $z_1,z_2,z_3$, the current acts on the vertical coefficient of a three-form by a positive measure $\xi$ in the product coordinates. Testing the boundary against two-forms missing each of the three differentials in turn gives $\partial_{z_j}\xi=0$ in distributions. Such tests on $Y$ extend locally to the ambient manifold by smooth charts. On product boxes this means $\xi=\mu\otimes dz_1 dz_2 dz_3$. Indeed testing first against a smooth function of the base gives a distribution of zero gradient on the fiber box, hence a constant times Lebesgue measure by local convolution. Integrating against one fixed compactly supported fiber test of integral one gives the positive base measure $\mu$. Product tests determine the measure.

On overlaps the oriented fiber Jacobian cancels the change of the vertical coefficient, so the base measures agree, first along a connected punctured sphere and then on overlapping base charts. Thus away from $I$ we have integration over the punctured fibers with one positive measure $\mu$ supported on $K$. The mass there is $V\mu(K)$ by the fiber volume, so $\mu$ is finite. Completing the spheres gives a normal cycle $T_\mu$ by integration of their currents and Stokes' theorem. The difference $T-T_\mu$ is a finite-mass cycle supported at one point and is zero. In fact it is a single three-vector at that point and exact test forms realize every three-covector there. Evaluation on $\Phi$ gives $\mu(K)=k$. Uniqueness follows from the local product description.

Conversely each such positive measure gives a cycle in the required real class, since all spheres are homologous and integration against closed forms commutes with averaging. Its mass is at most $kV$ by the triangle inequality and at least that by calibration.

For integral cycles the measure must be an integer sum of point masses. One way to see this is to use a countably three-rectifiable carrier of finite three-dimensional measure, available because the multiplicity is a positive integer almost everywhere. In the punctured bundle this carrier has full fiber volume for $\mu$-almost every $P$ by the product description. Only finitely many pairwise disjoint punctured spheres can contribute their full common positive volume to such a carrier. Thus $\mu$ is finitely atomic and each weight is the integer multiplicity on its sphere. Conversely every such sum is integral, proving the classifications.

## 4. Flat norm and optimal transport

Use the real flat norm

$$
\mathcal F(T)=\inf_{T=A+\partial B}\big(\mathbf M(A)+\mathbf M(B)\big)
$$

with finite-mass real currents on the compact manifold. We show that for equal-mass finite positive measures on $K$ there are constants $0<c\le C<\infty$, independent of the measures, such that

$$
cW_1(\mu,\nu)\le\mathcal F(T_\mu-T_\nu)\le C W_1(\mu,\nu).
$$

Here $W_1$ is the infimum of $\int d(P,Q)$ against couplings with the indicated marginals, without renormalizing their mass.

For a pair $P,Q$, choose unit representatives $q,r$ with $q^*r=\alpha\in[0,1]$. Then $|q-r|^2=2(1-\alpha)\le 2(1-\alpha^2)=d(P,Q)^2$. Normalize the straight segment between $q,r$ to obtain $q_t$ with speed at most $\sqrt2 d(P,Q)$, since the unnormalized segment has length at least $1/\sqrt2$ at every point. The map

$$
(t,z)\longmapsto I+q_t(z-1)q_t^*,\qquad (t,z)\in[0,1]\times S^3,
$$

gives an integral filling of $[H_Q]-[H_P]$ of mass at most $C d(P,Q)$ by the derivative bound and compactness. Representatives can be chosen Borel measurably by normalizing the first nonzero column of each projector and then adjusting the second phase whenever the inner product is nonzero. The filling evaluated on any smooth test form is therefore Borel in the pair. Integrate these fillings against a coupling to get a real normal filling with the integrated mass bound. This proves the upper inequality.

For the reverse inequality use the [Kantorovich–Rubinstein formula](https://www.math.ucla.edu/~wgangbo/Cedric-Villani.pdf#page=48) for $W_1$ on compact spaces. Normalize the testing $1$-Lipschitz function $f$ on $K$ to vanish at one point. Extend it to the Euclidean space of Hermitian matrices by $\inf_{P\in K}(f(P)+\|\cdot-P\|_F)$ and approximate by smooth convolutions $f_j$ with Lipschitz constant at most one. They converge uniformly on compact sets and are uniformly bounded on bounded sets. Choose a fixed smooth nonnegative cutoff $\chi$ supported in $(1,3)$ and positive somewhere there. Use the smooth three-forms

$$
\omega_j=\chi(D(g))f_j(R(g))\Phi,
$$

extended by zero near $I$. Their comasses and those of $d\omega_j$ are uniformly bounded independently of $f,j$, since $R$ has bounded derivatives on the cutoff region. Their integrals on $H_P$ equal $c_0 f_j(P)$ with

$$
c_0=\int_{S^3}\chi(|z-1|^2)\,d\operatorname{vol}_{S^3}>0 .
$$

Testing $A+\partial B$ and passing to the limit bounds $c_0|\int f\,d(\mu-\nu)|$ by a fixed multiple of the flat norm. Taking the supremum proves the lower bound.

In the integral case the same comparison holds even when requiring integral decompositions in the flat norm. Indeed for equal finite lists the minimum transport cost is the minimum matching cost by the doubly stochastic matrix theorem, splitting repeated atoms into copies. Sum the corresponding integral fillings. The lower bound already holds for real decompositions. In particular this metric induces the symmetric product topology, since the matching metric is the quotient of the sum metric by a finite permutation group. For probabilities $W_1$ induces weak convergence on compact $K$, so the minimizing simplex has extreme boundary homeomorphic to $K$.

## 5. Regularity of the metric

For algebraic $K$ in the projector space use the polynomial matrix $M=(g-I)(g-I)^*$ and its trace $D$. A nonidentity $g$ lies in $Y_K$ exactly when

$$
D^2-\operatorname{Re}\operatorname{tr}(M^2)=0,\qquad R(g)=M/D\in K .
$$

The first equation says $M$ has rank one, since its eigenvalues are nonnegative. Clear denominators in the finitely many polynomial equations for $K$, multiplying by an extra $D$ so all vanish at $I$. The sum of the squares of these real polynomials together with the square of the rank equation gives an analytic $F$. To treat a real projective set in $\mathbb R\mathbb P^{m-1}$ require the projector to have real entries and impose the original homogeneous equations on every column. The nonzero columns recover the point. This realizes the projective set as an algebraic $K$.

For arbitrary closed $Y_K$ in the ambient real matrix space, cover its complement near $G$ by countably many open balls of radii at most one, disjoint from $Y_K$, with bounded centers. For the $j$-th ball with center $c_j$ and radius $r_j$ use

$$
F(g)=\sum_{j\ge1}2^{-j} h(r_j^2-|g-c_j|^2),\qquad
h(t)=\begin{cases}\exp(-\exp(1/t))&t>0,\\0&t\le0.\end{cases}
$$

For clarity, on $0<t\le1$ the complex disk of radius $t^2/10$ about $t$ satisfies $|1/z-1/t|\le1/9$. Cauchy's estimate gives $|h^{(n)}(t)|\le n!(10/t^2)^n\exp(-c\exp(1/t))$. Every derivative tends to zero at the endpoint. For any $p>0$ bound $c\exp(1/t)$ below by $c_p t^{-p}$, maximize $y^{2n/p}\exp(-c_p y)$, and use $n!\ge(n/e)^n$. The resulting bound is $C_p^{n+1}(n!)^{1+2/p}$. Composition with the ball polynomials preserves it uniformly near $G$. In fact if the sums of absolute Taylor coefficients of their increments in each degree $j$ are at most $L^j$, the degree $n$ coefficient sum in the composite jet is bounded by

$$
L^n\sum_{i=1}^n C_p^{i+1}(i!)^{2/p}\binom{n-1}{i-1}.
$$

The binomial counts compositions into positive degrees. Recovering derivatives costs at most $n!$. The bounded centers give a common $L$, so the series converges with the stated bounds. The same argument in analytic charts and the product rule give all Gevrey orders greater than one for the metric. The function vanishes exactly on the requested union when restricted to $G$.

## 6. Left-invariant metrics for projective sets

For a nonempty real projective algebraic set take a presentation by homogeneous quadrics in some real projective space. To recall why this suffices, use the degree $e$ Veronese embedding with $e\ge1$ at least the degrees of the defining forms. Multiply each by all monomials reaching degree $e$ to obtain linear equations on Veronese coordinates, then multiply these by every coordinate to get quadrics. The Veronese locus is defined by quadratic exchanges of factors because all groupings of any monomial into blocks of size $e$ are related by such exchanges. Equivalently, with ordered tensor coordinates impose symmetry and the two-by-two minors of the first flattening. A nonzero solution then factors off a real vector, and symmetry makes every factor proportional to that vector. Thus the resulting projective locus is precisely the image. Add a zero coordinate if necessary to ensure $m\ge2$.

Write the quadratic conditions as $xx^t\in L$ for a linear subspace $L$ of the real symmetric matrices of order $m$. In the Lie algebra put

$$
V_L=iL\oplus jL\oplus kL .
$$

Keep the metric on $V_L$ and multiply the metric on its orthogonal complement by $1+\eta$, extending by left translations. This is analytic, and $\eta>0$ can be arbitrarily small. A calibrated plane must lie in $V_L$ in left coordinates, by strict increase of three-volume on every other plane. Conversely any original contact plane in $V_L$ remains calibrated. For such a plane $q b q^*$ has purely imaginary entries for every imaginary $b$. Make one nonzero coordinate of $q$ positive real by right multiplication. In its matrix column this forces $\operatorname{Re}(q_j b)=0$ for every $j,b$, so $q$ is real. Hence the contact planes are exactly the Lie algebras of $H_P$ for $P=xx^t\in L$, $|x|=1$.

The associated cosets are totally geodesic. In the Koszul formula for $A,B$ in such a Lie algebra and arbitrary $C$, every bracket pairing with $A$ or $B$ is unchanged from $g_0$, and $[A,B]$ is in that same subalgebra. Thus the covariant derivative of the left-invariant fields is $[A,B]/2$ as before. These cosets have class $a$ and volume $V$.

Any minimizing integral cycle in a positive multiple of $a$ is calibrated, hence locally area minimizing. By the interior regularity theorem of Almgren, as in [De Lellis and Spadaro, *Regularity of area minimizing currents III*](https://arxiv.org/abs/1306.1194), the singular set in its support is relatively closed of Hausdorff dimension at most one. On a regular patch the left Maurer–Cartan form restricts to

$$
\omega=P(i\theta_1+j\theta_2+k\theta_3)
$$

for a smooth real rank-one projector $P$ and a coframe of real one-forms. Indeed calibration extends to the entire patch by continuity, and taking the three imaginary components of the trace recovers the coframe because $\operatorname{tr}P=1$. Evaluating on the dual frame recovers $P$ smoothly. In $d\omega+\omega\wedge\omega=0$ all matrix coefficients of the quadratic term are proportional to $P$ because $P^2=P$. Taking the trace and subtracting its product with $P$ leaves $dP\wedge\theta_j=0$ for each $j$, as $\operatorname{tr}dP=0$. Hence $P$ is constant. A patch with this fixed left tangent algebra lies in a single left coset, by projection to the homogeneous quotient.

Each such patch fills its whole coset up to the singular set. Indeed a closed set of Hausdorff dimension at most one cannot disconnect a three-sphere. In coordinate balls one may join two points through a third point off the rays from either point through the exceptional set. Those rays have volume zero by the dimension bound, and overlapping balls give the global assertion. The regular portion having the specified coset as local patch is open and closed in the coset minus the singular set, by closedness of the support and local planarity in cosets at every regular limit. Local uniqueness here also follows from distinct tangent algebras or disjoint cosets for the same algebra. The multiplicity is constant there by the boundary equation. Distinct cosets of possibly different chosen subgroups meet in at most one point, by translating a common point to the identity. Each full coset thus contributes at least $V$ to mass, leaving finitely many with total multiplicity equal to the class coefficient. The singular set carries no three-dimensional mass.

For the primitive class this gives single cosets. Translation moves each to a unique subgroup through the identity. The subgroup parameter map is continuous for the flat topology by the sweeping argument of Section 4, and translating a smooth cycle varies it flat continuously by the same homotopy estimate. Thus the subfamily through the identity is homeomorphic to the prescribed compact projective set, and the orbit quotient is also homeomorphic to it, since the acting group is compact and the cycle family is Hausdorff. This proves Theorem 2.
