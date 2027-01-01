# The first Laplace eigenvalue on closed orientable surfaces

This note addresses [ProofAtlas entry 462](https://www.proofatlas.ai/open-problems/#problem-maximization-of-the-first-laplace-eigenvalue-on-surfaces-of-genus-at-least-three) in the form of a convergent series and a classification by parameters. The argument is informal and awaits external review.

## Result and form of the answer

Write $\Lambda_g$ for the supremum of $\lambda_1\operatorname{Area}$ over smooth Riemannian metrics on the closed orientable surface of genus $g$. Here $\lambda_1$ is the first positive eigenvalue. We give an exact series and a finite-dimensional parametrization of all extremizers up to isometry and scaling. Throughout $g\ge3$.

**Value.** The terms $A_{g,n}$ defined in §5 are rational numbers specified by finite polynomial inequalities over the rationals and rational arithmetic. The answer is

$$
 \boxed{\displaystyle
 \Lambda_g=A_{g,1}+\sum_{n=1}^\infty(A_{g,n+1}-A_{g,n}),
 \qquad |\Lambda_g-A_{g,n}|\le 2^{-n}.}
$$

The finite tests defining the numbers involve no Laplace eigenvalues on surfaces and require no unknown compactness or convergence bounds.
**Classification.** The classification in §§6–8 is a compact zero set in finitely many real parameters for each member of a finite list of triangulations. The parameters are edge data and vectors in a unit ball. Membership is given by scalar equations and the inertia of a finite real symmetric matrix. The functions in the tests are defined by convergent series, with a contraction factor at most $1/2$ in the reconstruction. A finite equivalence criterion handles all repetitions, including orientation reversal. The output, normalized to area one, is a conformal density in explicit hyperbolic charts.
**Scope.** We include the usual extremizers smooth away from isolated conical points. The smooth extremizers form the relatively open subfamily specified by the positivity test in §7. The parametrization is by equations in finitely many real numbers. It does not assert a count of the solutions, a list of named minimal surfaces, or nonemptiness of the smooth subfamily in each genus.

## 1. Inputs and normalization

Use the positive Laplacian convention. For a background metric $h$ write $dv=dv_h$ and $D(u)=\int|du|_h^2\,dv$, with $D(u,v)$ the corresponding bilinear form. Given a probability measure $\mu=w\,dv$ with bounded nonnegative density, define

$$
 \Theta(h,\mu)=
 \sup_{D(u)>0}\frac{\operatorname{Var}_{\mu}(u)^{1/2}}{D(u)^{1/2}},
 \qquad
 \operatorname{Var}_\mu(u)=\min_{a\in\mathbb R}\int(u-a)^2d\mu,
 \quad u\in H^1.
$$

For positive smooth $w$, $\lambda(h,\mu)=\Theta(h,\mu)^{-2}$ is the normalized first eigenvalue for $wh$, by conformal invariance of Dirichlet energy. More generally this formula defines the weighted eigenvalue, even when $w$ vanishes on a set of positive area. For isolated conical points it gives the Friedrichs eigenvalue after area normalization, since points have zero Dirichlet capacity by logarithmic cutoffs. In particular
$\Theta(h,\mu)\ge\theta_g:=\Lambda_g^{-1/2}$.
For the last assertion with a merely bounded density, approximate $w$ in $L^2$ by positive smooth probability densities. Variances converge uniformly on $D(u)\le1,\int u\,dv=0$, by Hölder and the embedding of $H^1$ into $L^4$. The same argument works for densities in $L^p$, $p>1$, with the corresponding finite Sobolev exponent. Rellich compactness gives an extremizing $u$ of mean zero for $\mu$, with $\Delta_h u=\lambda(h,\mu) w u$.

We use the following known results.

1. $\Lambda_2=16\pi$ by [Nayatani and Shoda](https://arxiv.org/abs/1704.06384). This is the only base value needed.
2. $\Lambda_k>\Lambda_{k-1}$ and maximizing metrics exist, smooth up to finitely many conical points, by Theorem 1.2 of [Karpukhin, Petrides and Stern](https://arxiv.org/abs/2505.05293), complementing [Petrides](https://arxiv.org/abs/2410.13347). We use monotonicity also for the lower genera occurring after cutting.
3. [Karpukhin and Stern](https://arxiv.org/pdf/2004.04086), Theorems 1.3 and 1.4 and equations (3.1)–(3.2), give two ingredients. First, for any fixed smooth closed surface and conformal class of positive genus, in some finite target dimension and for each $\epsilon>0$, there is a continuous $H^1$-family $F_a$, indexed by a closed Euclidean unit ball, equal to the constant $a$ on the parameter sphere, with

$$
 |F_a|\le1,\qquad
 D(F_a)\le\Lambda_k+\epsilon,\qquad
 \int(1-|F_a|^2)^2\,dv\le\epsilon
 \tag{1}
$$

uniformly in $a$, where $k$ is its genus. Indeed their Ginzburg–Landau energies have Dirichlet part $D/2$, and their min-max limit in sufficiently large dimension is half the conformal supremum. Take the penalty parameter sufficiently small and a near-minimizing family. Projection onto the closed unit ball reduces both terms and is continuous on $H^1$. For this continuity one may use the chain rule, first along a strongly convergent subsequence with almost everywhere convergence. At points mapped to the unit sphere the limiting derivative is tangential almost everywhere, so the inside and outside differential formulas agree on it. Strong convergence follows by dominated convergence for the terms involving the limiting derivative and the uniform Lipschitz bound for the derivative differences of the inputs.

   Second, every maximizing probability density with compact inclusion $H^1\to L^2(\mu)$ is of the form

$$
             w=\frac{|dU|_h^2}{\Lambda_k},
 \qquad U:M\longrightarrow S^{N-1}
 \tag{2}
$$

for a smooth harmonic map whose components belong to the first positive eigenspace for the weighted metric. Global maximality implies conformal maximality. This applies to smooth metrics and to isolated conical points of positive angle, since their densities in smooth conformal coordinates are locally in some $L^p$, $p>1$, giving compact inclusion by Hölder and Rellich. We use uniformization to take $h$ hyperbolic for genus at least two.

Write $L_k=32(k+1)$. For $k\ge2$,

$$
                     32<\Lambda_k\le L_k .
$$

For the upper bound a meromorphic function of degree at most $k+1$ exists by Riemann–Roch. Balance its sphere-valued map against the area measure by a conformal automorphism of the sphere and test the three coordinates. Its Dirichlet integral is at most $8\pi(k+1)$. The balancing fact used here and below holds for any non-atomic finite nonzero mass on the sphere. The maps

$$
 T_a(x)=a+(1-|a|^2)(x+a)/|x+a|^2,\qquad |a|<1,\quad x\in S^2
$$

are conformal automorphisms, and their normalized averages extend continuously as the identity to the parameter sphere by dominated convergence. The no-retraction theorem gives a zero.

## 2. Effective control of degeneration

We prove a quantitative alternative for an area-one maximizer of genus $k\ge3$, with $\lambda=\Lambda_k$, area measure $\mu$ and hyperbolic representative $h$. Put $T\ge100$. If the hyperbolic systole is less than $1/T$, then

$$
 \lambda\le
 \frac{(\sqrt{\Lambda_{k-1}}+\sqrt{4\pi/T})^2}{1-5/T}
 \le \Lambda_{k-1}+\frac{100 L_k}{\sqrt T}.                 \tag{3}
$$

Indeed the shortest closed geodesic is simple. The hyperbolic collar lemma gives an embedded conformal cylinder $(-4T,4T)\times(\mathbb R/2\pi\mathbb Z)$ around it. For a geodesic of length $\ell<1/T$ the conformal half-length available is

$$
 (2\pi/\ell)\left(\pi/2-\arctan(\sinh(\ell/2))\right)>4T,
$$

as in the two-sided collar formula in [Matthiesen and Siffert, §3, p. 1286](https://ems.press/content/serial-article-files/33828).

For a conformally embedded planar region and a cutoff $\chi$ supported there, balance a conformal injection into the unit sphere against $\chi\,d\mu$, assuming $\chi\ge0$. The three test functions $\chi T_a$ applied to that injection have mean zero. If $0\le\chi\le1$, the product rule and orthogonality to the unit vector give

$$
             \lambda\int\chi^2d\mu\le8\pi+D(\chi).           \tag{4}
$$

This includes the annular cylinder. Use $\chi=1$ for $|t|\le3T$, linear down to zero at $4T$, where $t$ denotes the cylinder coordinate. Its energy is $4\pi/T$, so at least $1/8$ of the mass lies outside $|t|\le3T$, by $\lambda>32$. A scalar cutoff equal to one for $|t|\le2T$, dropping linearly to zero by $3T$, has the same energy. Since variance is half the integral of squared pairwise differences, the mass of $|t|\le2T$ is at most $4/T$.

For a separating collar, a scalar function changing linearly from zero to one on $[-2T,2T]$, constant on the two exteriors, has energy $\pi/T$. The product of the exterior masses is at most $\pi/(32T)$, so the smaller is at most $1/T$. Retain the larger side, or the entire exterior in the nonseparating case. Thus the retained exterior has mass at least $1-5/T$.

Keep the adjacent cylinder ends down to $|t|=T/2$, filling the resulting boundary circles with conformal disks, using the annular coordinates to extend the conformal structure. The resulting connected closed surface has genus between 1 and $k-1$, since an essential separating curve cannot bound a disk. Let $\eta$ be one on the retained exterior, decreasing linearly to zero at $|t|=T$ on the kept ends and extended by zero elsewhere. Its energy is at most $4\pi/T$. Apply (1) on the capped surface and use $\eta F_a$ on the original surface, extended by zero. Its average against $\mu$ is continuous in $a$, and on the parameter boundary equals $a\int\eta\,d\mu$, so some member has mean zero. Uniformly for this family

$$
 \int |\eta F_a|^2\,d\mu\ge 1-5/T-o(1),\qquad
 \sqrt{D(\eta F_a)}\le\sqrt{\Lambda_{k-1}+\epsilon}+\sqrt{4\pi/T}.
$$

For the first inequality use (1) and Cauchy–Schwarz on the retained exterior, where the original density relative to a smooth metric on the capped surface is bounded since (2) is smooth and the background metrics are smoothly conformal on this compact region. There is no need for uniformity of this density as surfaces vary, since $\epsilon\to0$ for this fixed surface. The second inequality uses conformal invariance and $|F_a|\le1$. Testing the coordinates and letting $\epsilon\to0$ proves (3).

## 3. A density bound away from degeneration

Assume instead the systole is at least $1/T$, and put

$$
 K=10^6L_k,\qquad M=(1000 T\,2^{2(K+100)})^2 .
$$

Then every globally maximizing area-one density in this conformal class satisfies $0\le w\le M$. At each point take a centered Poincaré disk coordinate of Euclidean radius $R=1/(1000T)$. It embeds because the injectivity radius is at least $1/(2T)$. Use (4) for a logarithmic cutoff equal to one on the disk of radius $R e^{-100}$, zero at $R$. Its energy is $2\pi/100$, so the complementary mass outside the smaller disk is at least $1/8$. The scalar logarithmic cutoff between that smaller radius and $r=R e^{-100-K}$ has energy $2\pi/K$. Hence $\mu(B_r)\le 2/K$, again by testing variance.

For the harmonic map in (2), its Euclidean energy density $e=|dU|_{\mathrm{flat}}^2$ satisfies
$\int_{B_r}e\le2 L_k/K$ and $\Delta_{\mathrm{flat}}^{\mathrm{usual}}e\ge-2e^2$ by differentiating the harmonic equation (here the usual Euclidean Laplacian is the sum of second derivatives). To see the pointwise consequence, maximize $(r-|z|)^2e(z)$ at $z_0$, set $m=e(z_0)>0$, $d=(r-|z_0|)/2$. The zero case is immediate. Then $e\le4m$ on $B_d(z_0)$. Apply the subharmonic mean inequality to $e+8m^2|z-z_0|^2$ with radius $s=\min(d,1/(4\sqrt m))$. It gives

$$
              m\le\frac{2L_k}{\pi K s^2}+4m^2s^2 .
$$

The second choice of radius alone would imply $2L_k/K\ge3\pi/64$, impossible. Therefore $r^2 e(0)\le4d^2m\le1/4$. The Poincaré metric dominates the Euclidean metric, so (2) gives the claimed $M$.

## 4. Finite data for the thick part

Here and below the integer $T$, the constants $M,L_k$ and the genus $k\ge3$ are fixed. The following list of charts covers all the surfaces required by §3. Every extra member of the list still gives a smooth hyperbolic surface of the prescribed genus.

Put $s=1/(100T)$. Take all finite simplicial triangulations of connected closed orientable surfaces of genus $k$ with at most $1000(k+1)s^{-2}$ triangles, up to combinatorial isomorphism. On each edge $ij$ allow a real variable $G_{ij}=G_{ji}$ representing the hyperbolic cosine of its length. For each triangle use the symmetric $3\times3$ matrix $G$ of these entries with diagonal one. Impose

$$
 1+s^2/4\le G_{ij}\le1+10s^2\quad(i\ne j),\qquad
                   \det G\ge s^4/100.
 \tag{5}
$$

These give genuine nondegenerate triangles by the hyperbolic cosine law. For example the cosine at $i$ is

$$
 \frac{G_{ij}G_{il}-G_{jl}}
 {\sqrt{G_{ij}^2-1}\sqrt{G_{il}^2-1}},
$$

and positivity of the determinant puts it strictly between $-1$ and 1. Require that the sum of angles at each vertex be $2\pi$. This is a closed semialgebraic condition. Multiply the unit complex numbers of the angles, using the positive sine. Require the final product to be 1 and the successive partial products, starting at 1, to wrap once in increasing argument modulo $2\pi$. More explicitly, count exactly one strict decrease in the circular arguments represented in $[0,2\pi)$. Comparing such arguments uses the two half-circles $[0,\pi),[\pi,2\pi)$ and the determinant sign within either one. Every step has angle strictly between 0 and $\pi$. Thus all conditions use only real polynomial comparisons with rational coefficients, and the admissible parameter sets are compact. Gluing is smooth across edges by reflection and at vertices by the angle condition.

For coverage, take a maximal $s$-separated set on a hyperbolic surface of systole at least $1/T$. Its $s$-balls cover, and disjoint $s/2$-balls have area at least $\pi s^2/4$, giving at most $16(k-1)/s^2$ points. Use the hyperbolic Delaunay decomposition of the lift to the plane and triangulate the cyclic polygons equivariantly by diagonals. The lattice-invariant decomposition and empty-circle property are given in [DeBlois, *The Delaunay tessellation in hyperbolic space*, Theorem 6.23 and Corollary 6.25](https://arxiv.org/pdf/1308.4899). The lift covers by $s$-balls, excluding empty horoballs and giving circumradii at most $s$. Bounded polygons have trivial stabilizers for a torsion-free surface group. Each triangle projects injectively, and any two vertices are joined by at most one of the projected edges because the lengths are at most $2s$, far below the injectivity radius. The same uniqueness of short lifts rules out duplicate triangles and gives a simplicial triangulation. Euler's formula bounds the number of triangles by the stated limit. Edges have length between $s$ and $2s$. To check the determinant, represent the vertices about the circumcenter in the hyperboloid as
$(\cosh r,\sinh r\cos\alpha_i,\sinh r\sin\alpha_i)$ with $r\le s$.
Their spatial projections lie on a Euclidean circle of radius $\sinh r\le2s$ and have pairwise distances $2\sinh(\ell_{ij}/2)\ge s$. Their Euclidean triangle thus has area at least $s^2/8$ by the circumradius formula. The determinant of $G$ is the square of the determinant of the three hyperboloid vectors, giving at least $s^4/16$. This proves coverage, including cocircular degeneracies.

On the reference triangle with coordinates $x,y\ge0,\ x+y\le1$, put $b=(1-x-y,x,y)^t$. If $v_i$ are the three hyperboloid vectors of the triangle, the chart is

$$
                b\longmapsto \frac{\sum b_i v_i}{\sqrt{b^t G b}} .
$$

The edge coordinates agree on gluing. With $q=b^t G b$, the metric on a differential $db$ is

$$
                  -\frac{db^tG\,db}{q}+
                     \frac{(b^tG\,db)^2}{q^2}.
$$

It is smooth positive definite on the whole closed triangle. Put $J=\sqrt{\det h}$ in these coordinates and $H=Jh^{-1}$, so that $D(u)=\sum\int (\nabla u)^tH\nabla u\,dx\,dy$, with $\nabla$ the flat gradient here.

Choose $C$ to be the least integer $\ge2$ bounding, on every chart in the list, the operator norms of $h,h^{-1},H,H^{-1}$, the numbers $J,J^{-1}$, the norm of the derivative of $H$ (Euclidean to operator norm), and the norm of the Christoffel coefficients as a linear map from flat covectors to flat two-tensors with Frobenius norm. The list is compact, all expressions are algebraic on it, and these bounds are finite. This prescription is a terminating sequence of real polynomial tests, by quantifier elimination over real closed fields. An empty list uses $C=2$.

### A uniform finite variational estimate

Split each reference triangle into $m^2$ congruent right triangles of leg $1/m$ by the parallel coordinate and diagonal grid. The edge subdivisions agree. Let $\mathcal V_m$ be the continuous piecewise affine space. For a small triangle $Q$, let $|Q|$ denote its flat area and $v_Q$ the flat mean of $v\in\mathcal V_m$, equal to its value at the centroid $x_Q$. Introduce finitely many real numbers

$$
                 0\le p_Q\le M C |Q|,\qquad \sum_Q p_Q=1.
 \tag{6}
$$

Write

$$
 \begin{split}
 D_m(v)&=\sum_Q |Q|(\nabla v|_Q)^t H(x_Q)(\nabla v|_Q),\\
 V_p(v)&=\sum_Q p_Q v_Q^2-\left(\sum_Q p_Q v_Q\right)^2,\qquad
 b_m(p)=\sup_{D_m(v)>0}\sqrt{V_p(v)/D_m(v)}.
 \end{split}                                                   \tag{7}
$$

The metric and triangulation arguments of $b_m$ are suppressed. The condition $b_m(p)\le t$, $t\ge0$, is precisely the positive semidefiniteness of $t^2D_m-V_p$ on the nodal vectors. Constants present no difficulty, since both forms vanish on them. Put

$$
             B=10^6 C^{10}(1+M L_k)^3 .
$$

We prove the following estimates for $m\ge 10 B$.

$$
 \begin{array}{ll}
 b_m(p)\ge\theta_k-B/m &\text{for every admissible choice},\\
 b_m(p)\le\theta_k+B/m &\text{for some choice if a maximizer has systole }\ge1/T
                         \text{ in its hyperbolic representative}.
 \end{array}                                                    \tag{8}
$$

To each choice of (6) assign the measure which on $Q$ has constant flat density $p_Q/|Q|$. Its density relative to $dv$ is bounded by $W=M C^2$. Conversely for the second assertion take the actual maximizing measure on the triangulated surface, with $p_Q=\mu(Q)$ using §3. In either case the same bounds hold. For $v\in\mathcal V_m$, the triangle diameters and the bounds on $H$ give

$$
 \begin{split}
 |D_m(v)-D(v)|&\le (2C^2/m)D(v),\\
 \left|\sqrt{V_p(v)}-\sqrt{\operatorname{Var}_\mu(v)}\right|
   &\le (2 C\sqrt M/m)\sqrt{D(v)}. 
 \end{split}                                                    \tag{9}
$$

Indeed the second left side is at most the $L^2(\mu)$ distance from $v$ to the piecewise constant function $v_Q$, since distance to the constants is 1-Lipschitz. On each small triangle the difference is bounded by $2|\nabla v|/m$, and $p_Q\le MC|Q|$. Thus for the maximizing measure,

$$
        b_m(p)\le\frac{\theta_k+2 C\sqrt M/m}{\sqrt{1-2 C^2/m}}
                \le\theta_k+B/m.
$$

For the converse we give interpolation details to ensure uniformity over the changing metrics. On a flat isosceles right triangle of leg $a$ the following bounds hold for the affine nodal interpolant $Iu$.

$$
 \|\nabla(u-Iu)\|_2\le 30a\|\nabla^2u\|_2,\qquad
 \|u-Iu\|_2\le 100a(\|\nabla u\|_2+a\|\nabla^2 u\|_2).
 \tag{10}
$$

All norms in (10) are flat. Here are direct estimates. On such a triangle
$\|v-v_Q\|_2\le 3a\|\nabla v\|_2$
by integrating the squared segment formula over two independent uniform points. At any segment parameter in $[0,1/2]$, fixing the second point, the first point maps with Jacobian at least $1/4$. On the other half exchange the points. The factor $1/2$ in the variance formula and diameter $\sqrt2a$ give the stated bound. For an edge $E$ opposite $z$, the divergence theorem applied to $v(x)(x-z)$ shows

$$
 |Q|^{1/2}|v_E-v_Q|\le a\|\nabla v\|_2,\qquad
 |Q|^{1/2}(|v|)_E\le\|v\|_2+a\|\nabla v\|_2 ,
$$

where $v_E$ denotes the edge average. Apply the first inequality and the mean bound to each coordinate derivative of $u$ on the corresponding leg, whose average is that derivative of $Iu$. This proves the gradient estimate. Along a leg the absolute interpolation error is bounded by $2a(|\nabla u|)_E$. Use the second inequality and the mean bound with edge average for $u-Iu$ to obtain the other estimate. These arguments for smooth functions extend by $H^2$ approximation and the two-dimensional embedding into continuous functions.

For the assigned measure take its first eigenfunction $u$ with $D(u)=1,\ \int u\,d\mu=0$. Then $\int u^2d\mu=1/\lambda(h,\mu)$. By elliptic regularity $u\in H^2$, and by the integrated Bochner identity on the curvature $-1$ surface,

$$
 \int|\nabla_h^2 u|_h^2\,dv
 =\int|\Delta_h u|^2\,dv+1
 \le L_k W+1.
$$

In flat chart norms summed in squares over the list of triangles of this surface,

$$
 \|\nabla u\|_2\le\sqrt C,\qquad
 \|\nabla^2 u\|_2\le C^{3/2}\sqrt{L_k W+1}+ C\sqrt C .
$$

Indeed the coordinate Hessian differs from the covariant one by the Christoffel term, and comparison of the two tensor norms and the area forms costs at most $C^{3/2}$. The nodal interpolants agree across the chart edges. Applying (10) and converting gradient norms by $\sqrt C$ and $L^2(\mu)$ norms by $\sqrt{MC}$ gives

$$
 \sqrt{D(Iu-u)}+\|Iu-u\|_{L^2(\mu)}
                    \le B/(100m).
$$

Put $a_0=B/(100m)$. By (9),

$$
 \theta_k \le \Theta(h,\mu)
 \le a_0+ (2 C\sqrt M/m)(1+a_0)
        + b_m(p)\sqrt{1+2C^2/m}\,(1+a_0).
$$

For $b_m(p)>1$ the first claim of (8) is immediate. Otherwise the displayed inequality and the definition of $B$ prove it. This argument does not require a density bounded below or a simple first eigenvalue.

## 5. The rational series

For every $j\ge4$ put $\delta=2^{-j}$. Let $d_{2,j}$ be a rational in $(0,1)$ within $\delta$ of $1/\sqrt{16\pi}$. To make the choice unique, use the midpoint of the first interval of width at most $\delta$ from successive alternating-series bounds on $4\arctan(1)$, applying $x\mapsto 1/\sqrt{16x}$ and enclosing the endpoints on the grid $2^{-j-3}\mathbb Z$ by rounding outwards.

For $k=3,\ldots,g$ take the finite list and constants of §§3–4 with

$$
          T=T_{k,j}=(1000 L_k\, 2^j)^2,\qquad m=10 B\,2^j.
$$

Define $b_{k,j}$ to be the least multiple $t$ of $\delta$ in $[0,1]$ for which one of the listed triangulations admits parameters satisfying (5), the angle conditions, (6) and $t^2 D_m-V_p\succeq0$. Use 1 if no such multiple exists. These are finite tests over real closed fields because the matrix entries are algebraic expressions in the parameters with the positive roots specified. In particular this definition requires no integration of unknown functions. Recursively define

$$
                         d_{k,j}=\min(d_{k-1,j},b_{k,j}).
$$

Then

$$
                       |d_{k,j}-\theta_k|\le 2k\,2^{-j}.       \tag{11}
$$

Indeed $b_{k,j}\ge\theta_k-\delta$ in all cases, while $\theta_{k-1}\ge\theta_k$. This gives the lower estimate by induction. If there is a thick maximizing representative then (8), with upward rounding, gives $b_{k,j}\le\theta_k+2\delta$. Otherwise (3) gives $\Lambda_k-\Lambda_{k-1}\le\delta$, hence $\theta_{k-1}-\theta_k\le\delta$. The recursive minimum then gives the upper estimate by induction.

Let $j(n)$ be the least integer $j\ge4$ with $1000 L_g^2 g\,2^{-j}\le 2^{-n}$, and define the rational

$$
                              A_{g,n}=d_{g,j(n)}^{-2}.
$$

By (11), $d_{g,j(n)}\ge1/(2\sqrt{L_g})$, since $\theta_g\ge1/\sqrt{L_g}$. On this range the derivative of $x^{-2}$ has absolute value at most $16 L_g^{3/2}$. This proves the asserted geometric error and hence the absolutely convergent series in the result.

## 6. A finite domain for the classification

The following choice of the single triangulation list used in the classification terminates. Take the first integer $j\ge4$ with

$$
       d_{g-1,j}-d_{g,j} > (4g+2)\,2^{-j}.
$$

By strict monotonicity and (11) it exists. The same estimate implies $\theta_{g-1}-\theta_g>2^{-j}$, so by (3) every maximizing metric has hyperbolic systole at least $1/T_{g,j}$. Use §§3–4 with $k=g,\ T=T_{g,j}$, retaining the entire list. Write

$$
             B_0=\sqrt{L_g M}.
$$

Choose the least positive integer $m_0$ such that

$$
             r_0=4 C/m_0\le 1/(100(1+B_0)^2).
$$

Form the small triangles as before with $m_0$, writing $q$ for their number in the current triangulation. These triangles will be called cells. Use the flat mean on each cell and put

$$
 Z=\{z\in H^1:z_Q=0\ \text{for every cell }Q\}.
$$

The mean inequality used in (10), and $J,H^{-1}\le C$ in the scalar and operator senses, give

$$
                 \|z\|_{L^2(dv)}\le r_0\sqrt{D(z)}\qquad(z\in Z).
 \tag{12}
$$

For each cell let $p_Q$ now denote the product of the three barycentric coordinates on it, divided by its flat mean, and extended by zero elsewhere. These continuous functions lie in $H^1$ and their vectors of cell means form the standard basis. This use of $p_Q$ is independent of the masses in §4.

The free parameters are the choice in the finite list, its edge variables subject to §4, and

$$
                         a_Q\in\overline B^q\subset\mathbb R^q
                         \quad (Q\text{ a cell}).
$$

There is no additional function parameter. The choice of $q$ is justified as follows. For any maximizing measure, any first eigenfunction $u$ satisfies
$D(u)=\Lambda_g\int wu^2\,dv\le B_0^2\int u^2dv$.
The vector of cell means is injective on this eigenspace by (12), so its dimension is at most $q$. After an orthogonal transformation the map in (2) has at most $q$ nonzero components, and can be represented in $\mathbb R^q$ by padding with zeros. Its cell means then belong to the indicated balls.

### Explicit reconstruction by contraction

Let $P$ be metric projection onto the closed Euclidean unit ball, and define the bounded function

$$
                    N(v)=\min\{|dv|_h^2,B_0^2\}\,P(v)
$$

componentwise as a scalar times a vector. Start with $v_0=\sum_Q p_Q a_Q$. For a vector function $v$ with these prescribed means, let $S(v)$ be the unique function with the same means satisfying

$$
         D(S(v),z)=\int N(v)\cdot z\,dv_h\qquad(z\in Z^q).       \tag{13}
$$

Here $D$ on vectors sums the component pairings. This linear system on the space of zero cell means uses its energy inner product, which is complete by (12). The series in §8 expresses its solution using only specified finite spans. In particular there is no nonlinear equation to be solved at a reconstruction step.

With $v_{i+1}=S(v_i)$ define

$$
                 U=v_0+\sum_{i\ge0}(v_{i+1}-v_i).
 \tag{14}
$$

Indeed

$$
 \|N(v)-N(v')\|_2\le
       2B_0\sqrt{D(v-v')}+B_0^2\|v-v'\|_2.
$$

Thus (12) gives contraction factor at most $r_0(2B_0+B_0^2r_0)<1/2$ in energy norm on the affine space of prescribed means. Convergence holds in $H^1$. Any harmonic sphere map as in (2) obeys (13) as a fixed point, because $|dU|^2\le B_0^2$ for a maximizer. Consequently its finitely many means reconstruct it exactly.

## 7. Equations for the parameters

For every choice of parameters use (14) and set $e=\min(|dU|_h^2,B_0^2)$. Retain precisely the following data.

1. Impose the two scalar equations

$$
       \int (|U|^2-1)^2\,dv=0,\qquad
       \int (|dU|_h^2-B_0^2)_+\,dv=0.
 \tag{15}
$$

2. Require

$$
   D(U,p_Q)=\int e U p_Q\,dv\quad\text{for every cell }Q,
       \qquad \int e\,dv=A_{g,1}+\sum_{n\ge1}(A_{g,n+1}-A_{g,n}).
 \tag{16}
$$

The cell equations are vector equations, and the last scalar is the specified series of rational numbers from §5.
3. On scalar functions write

$$
                 Q_e(u,v)=D(u,v)-\int euv\,dv_h .
$$

For each cell $Q$ form $b_Q=p_Q+z_Q$, $z_Q\in Z$, such that $Q_e(b_Q,z)=0$ for $z\in Z$. This system is coercive by (12), since $Q_e(z,z)\ge(1-B_0^2r_0^2)D(z)$. Equivalently use the contraction on $p_Q+Z$ sending $v$ to the element $v'$ with $D(v',z)=\int evz\,dv_h$ for $z\in Z$. Its factor is at most $B_0^2r_0^2$. Require that the $q\times q$ real matrix

$$
                             (Q_e(b_Q,b_{Q'}))_{Q,Q'}
 \tag{17}
$$

have exactly one strictly negative eigenvalue, counted with multiplicity. Zero eigenvalues are allowed.

For retained data the metric of area one is

$$
                              \boxed{\,e h/\Lambda_g\,}.      \tag{18}
$$

For the smooth subfamily, let $a_i(e)$ be the least flat average of $e$ over any one triangle obtained by dividing each cell into $4^i$ similar triangles. Impose the additional scalar inequality

$$
            a_0(e)+\sum_{i\ge0}(a_{i+1}(e)-a_i(e))>0.        \tag{19}
$$

This series converges geometrically on the retained data as shown below.

Here is verification. After (15), the fixed point equation holds with right side $eU$ on $Z^q$. The finite equations in (16) extend it to all of $H^1$, because the functions $p_Q$ span a complement to $Z$. In particular $\Delta_h U=eU$ weakly. The bounded first derivatives and the sphere constraint give smoothness by elliptic regularity and bootstrapping the equation $\Delta_h U=|dU|^2U$. The map is nonconstant by (16).

Its energy density is positive except at isolated zeros of conical type. To recall the local argument, in a conformal coordinate let $v=U_z$. The equation gives $\partial_{\bar z}v=A(z)v$ for a smooth complex matrix $A$, by writing the scalar product with $U_{\bar z}$ as a linear functional of $v$. Locally one can write $v=Fv_0$ with $F$ smooth invertible and $v_0$ holomorphic. Indeed solve $F=I+\mathcal C(AF)$ using the Cauchy transform on a small disk. Its sup norm as an operator is $O(\text{radius})$ by integration of $|z-\zeta|^{-1}$. The solution is close to the identity and smooth inside by elliptic regularity. Then $\partial_{\bar z}(F^{-1}v)=0$. Thus a zero has finite order unless the map is constant, and $e$ there is $|z|^{2m}$ times a smooth strictly positive function for an integer $m\ge1$. Compactness gives only finitely many.

The decomposition

$$
                  H^1=Z\oplus\operatorname{span}\{b_Q\}
$$

is $Q_e$-orthogonal and $Q_e$ is positive definite on $Z$. Therefore (17) is equivalent to index one for $Q_e$ on the whole space. The constants supply one negative direction, and their $Q_e$-orthogonal complement is the space $\int ev\,dv_h=0$. On that space $Q_e\ge0$ precisely when the first eigenvalue with area element $e\,dv_h$ is at least 1. The nonconstant components in (16) give equality. Thus (18) has normalized first eigenvalue $\Lambda_g$. Conversely (2), the bound of §3, and the injectivity and reconstruction in §6 show that any maximizer gives parameters passing (15)–(17), with (19) exactly in the smooth case.

### The smooth subfamily

We now justify (19) with a uniform error bound. Retained metrics are maximizing, so the Poincaré disk charts of §3 apply with $R=1/(1000T)$. On such a chart centered at any point, $|\nabla U|\le4B_0$ and $|\Delta_{\rm flat}^{\rm usual}U|\le16B_0^2$. Let $P_0$ be the logarithmic potential of this Euclidean Laplacian over the disk, with kernel $(2\pi)^{-1}\log|x-y|$. Then $\|\nabla P_0\|_\infty\le32 R B_0^2$, by integrating $1/|x-y|$ on a disk of radius $2R$. For $t=|x|\le R/2$, $t>0$, we have

$$
 |\nabla P_0(x)-\nabla P_0(0)|
 \le 16 B_0^2 t\,(5+4\log(R/t)).
$$

Indeed on $|y|\le2t$ the two absolute kernels integrate to at most $5t$ including the normalization. Outside that disk their difference before normalization is bounded by $4t/|y|^2$ by the derivative formula. The harmonic vector of derivatives $\nabla(U-P_0)$ has sup norm at most $36B_0^2$, so its derivative in any unit direction on the half-disk has norm at most $144B_0^2/R$ by the disk mean formula and the divergence theorem. Thus

$$
        |\nabla U(x)-\nabla U(0)|\le300 B_0^2\sqrt{t/R}.
$$

Multiplying the squared gradient by $(1-|x|^2)^2/4$ gives
$|e(x)-e(0)|\le 3000 B_0^3\sqrt{t/R}$. The hyperbolic diameter of a refined triangle is at most $d_i=2\sqrt C/(m_0 2^i)$. Once $d_i\le R/2$, centering the chart at a minimum of $e$ and using a triangle containing it gives

$$
             0\le a_i(e)-\min e\le 3000 B_0^3\sqrt{d_i/R}.
$$

Hence (19) is exactly positivity, including when a zero lies on a chart edge or vertex.

## 8. Evaluation of the classification functions and removal of repetitions

We detail how to read (13)–(17) solely in terms of the finite parameters, elementary operations, integrals on reference triangles and convergent series. In particular the reconstruction does not require an eigenbasis or an inverse Laplacian as external data.

For specified means $a$ let $p=\sum p_Qa_Q$. The linear operation in (13) with given right-hand side $F\in L^2$ is the limit of its finite-dimensional versions on continuous piecewise polynomials of degree at most three on the refinement of each cell into $4^j$ similar triangles. Denote the finite space by $V_j$. It contains every $p_Q$. Impose the means and test against $V_j\cap Z$ in each component. This is an invertible positive system after the means are fixed. We give bounds proving the convergence and specifying the resulting series.

For the exact solution $u$ of the linear operation put $R=\sqrt{D(p)}+r_0\|F\|_2$. Then $\sqrt{D(u)}\le2R$ by (12) applied to $u-p$. Its equation on unrestricted tests has right-hand side

$$
      f=F+\sum_Q\frac{c_Q1_Q}{J|Q|},\qquad
      c_Q=D(u,p_Q)-\int F p_Q\,dv_h .
$$

Thus

$$
 \|f\|_2\le \|F\|_2+
 \sum_Q\sqrt{C/|Q|}\left(2R\sqrt{D(p_Q)}+\|F\|_2\|p_Q\|_2\right)=:R_1 .
$$

Elliptic regularity and the integrated Bochner identity give a bound $C^{3/2}(R_1+4R)=:R_2$ for the flat second derivatives in summed square norm, by the same conversions as in §4. The finite solution is the best energy approximation with the prescribed means by orthogonality. Compare with the nodal affine interpolant corrected by adding $\sum_Q(u-Iu)_Q p_Q$. Formula (10) and the bound $|(u-Iu)_Q|\le |Q|^{-1/2}\|u-Iu\|_{L^2(Q,\mathrm{flat})}$ give the following bound for the energy norm of the error:

$$
  \frac{200}{m_0 2^j}
  \left(\sqrt C+\sum_Q\sqrt{D(p_Q)/|Q|}\right)
  (2\sqrt C R+R_2).                                      \tag{20}
$$

All norms here may be bounded using the chart constants and the fixed polynomial bubbles. The limit is thus given by the first finite solution plus the series of successive differences.

For (14) one may equally perform $j$ contraction steps on the $j$-th refinement starting at $p$. In (20) one uses $\|F\|_2\le B_0^2\sqrt{4\pi(g-1)}$ at every step. The error against (14) is at most twice (20) with that bound, plus $2^{1-j}\sqrt{D(v_1-v_0)}$ by summing the contraction estimates. The latter norm is bounded by $2R+\sqrt{D(p)}$. The resulting truncated densities converge in $L^2$ by the $2B_0$-Lipschitz bound in the gradient. All scalar expressions in (15)–(16) therefore converge, using $H^1$ convergence and its continuous inclusion in $L^4$.

For the lifts in (17) the same linear operation and series apply with right-hand sides $ev$. Their $L^2$ norms stay bounded throughout the contraction, since the iterates converge geometrically in $H^1$ by (12). If $e$ is replaced by a truncated density $e_j$ from the preceding approximation, the perturbation of the pairing on any two functions $v,z$ is at most

$$
              \|e-e_j\|_2\|v\|_4\|z\|_4 .
$$

For explicit control one may use $\|v\|_4\le 4 C^2(\|v\|_2+\sqrt{D(v)})$. On a unit square bound $|v|^2$ by its horizontal integral plus $2\int |v v_x|\,dx$, and also by the analogous vertical expression. Multiply and integrate the bounds, then reflect each reference triangle across its hypotenuse, use the chart bounds, and sum. In particular for $z\in Z$, (12) controls the last factor by $4C^2(1+r_0)\sqrt{D(z)}$. Coercivity on $Z$ therefore gives convergence of the lifts also with $e_j$ in place of $e$. This proves that (17) is a matrix of specified limits. Integrals at the finite stages use the displayed metric coefficients and elementary continuous functions on closed triangles of a common refinement, so ordinary Riemann sums also suffice. No test for equality of arbitrary real numbers in finite time is being assumed.

For each triangulation the parameter domain before (15) is compact. All the functions in (15)–(17) are continuous on it. Indeed on the common reference triangles the finite systems have fixed mean constraints, uniformly positive energy on their kernel, and coefficients depending continuously on the parameters. The estimates through (20) give uniform convergence in $H^1$ for (14), and hence in $L^2$ for the truncated densities. For (17) the same estimates are uniform since the zero-mean contraction factors are uniform and the initial bubbles are fixed. Alternatively, subtract the two equations for a lift on nearby parameters, use uniform convergence of $H,J$ on each reference triangle and the preceding $L^4$ estimate for the density term, and apply (12). On (15)–(16) the matrix necessarily has a negative eigenvalue by the negative constant direction. Thus (17) is the closed constraint that its second eigenvalue, in increasing order with multiplicities, be nonnegative. Taking a sum of squared equation errors and the squared negative part of that eigenvalue gives a single continuous function whose zero set is precisely the retained data. On that compact set (19) defines a relatively open subset by the uniform error bound and continuity of each fixed refined average.

To compare two retained data sets, take the hyperbolic surfaces from §4. For each hyperbolic isometry $A$ from the first to the second, including orientation reversal, use the scalar test

$$
                       \int(e_1-e_2\circ A)^2\,dv_{h_1}=0.    \tag{21}
$$

The integral is the limit of the analogous integrals for the truncated densities, since pullback by $A$ preserves the $L^2$ norm. Those approximants are piecewise continuous on the common subdivision cut by the two finite families of geodesic triangle edges. Indeed the normalized hyperboloid chart maps straight line segments into geodesics. The data represent the same extremizer if and only if some such test passes. Indeed an isometry of (18) for area-one metrics is conformal or anticonformal on the regular sets. Conical points are distinguished by their cone angles. The induced map extends across those isolated points by removable singularities in conformal coordinates, and likewise for the inverse. Uniqueness of the curvature $-1$ uniformizing metric then makes the map a hyperbolic isometry. The converse follows from (18). Scaling is already factored out.

For clarity the list of possible $A$ in (21) is finite and can itself be specified from the triangles. Develop each triangulation into the hyperbolic plane along a spanning tree of the triangle adjacency graph, choosing a root point inside one triangle. The selected lifts with their paired sides form a compact fundamental region. The side pairings generate the respective deck groups $\Gamma_1,\Gamma_2$, since a path between translates may be taken transverse to the edges and disjoint from the vertices. Write $D_i$ for an upper bound on the diameter of the corresponding region, for example the number of triangles times the largest edge length. A lift of an isometry may be chosen to send the first root into the second region. It must conjugate each side generator of the first group to a member of the second moving the second root by at most $2D_1+2D_2$, since a side generator moves its own root by at most twice its region diameter.

Only finitely many words need be inspected for these possible images. A path from the second root to such a translate can be taken in the ball of radius $2D_1+2D_2+1$, crossing a sequence of adjacent triangles. All those lifted triangles lie in the ball enlarged by $D_2$. The number of distinct ones is at most the area of this enlarged ball divided by the least triangle area of the second triangulation, since interiors are disjoint. Erasing loops in the adjacency path gives this bound, rounded up, on the needed word lengths in the side pairings. For each possible assignment of images solve the simultaneous conjugation equations in the hyperboloid isometry group preserving the chosen sheet. There is at most one solution per assignment, since the centralizer of the first group fixes the attracting and repelling points of two hyperbolic elements with distinct axes, hence at least three points at infinity. Such elements exist for a cocompact surface group of genus at least two. Inclusion of the conjugated group in the second is equality because both have covolume $4\pi(g-1)$. This gives a finite prescription for (21), completing the parametrization.

## 9. Geometry of the parameter sets

One can say more about the set in §§6–8. For each triangulation, the compact set of retained parameters, before taking the equivalence relation, is semianalytic. In particular it is homeomorphic to a finite simplicial complex by [Łojasiewicz's triangulation theorem](https://numdam.org/item/ASNSP_1964_3_18_4_449_0/). This assertion concerns the full set allowing conical points. It does not require the clipped nonlinearity in (13) to be analytic.

Fix a retained parameter and its reconstructed $U$. Identify the nearby triangulated surfaces on the common reference triangles. These identifications are bi-Lipschitz by the metric bounds, so the first-order Sobolev spaces identify with those of the fixed smooth hyperbolic surface. Put

$$
                Z_p=\{z\in W^{1,p}: z_Q=0\text{ on every cell}\}.
$$

Here $p$ in $Z_p$ denotes the Sobolev exponent. In a neighborhood of the fixed point in parameter space ignore the clipping and solve only the projected equation

$$
             D(u,z)-\int |du|_h^2 u\cdot z\,dv_h=0
                    \qquad (z\in Z_{4/3}^{\,q}),
 \qquad u=\sum_Q p_Q a_Q+y,\quad y\in Z_4^{\,q}.
 \tag{22}
$$

This left side is real analytic in $y$, the means, and the edge variables as a map to the dual of $Z_{4/3}^{\,q}$. Indeed $W^{1,4}$ embeds into $L^\infty$ and $W^{1,4/3}$ into $L^2$. The coefficients $H,J$ are analytic in the edge variables with values in $L^\infty$ on the reference triangles by their formulas, extending to an open neighborhood even without imposing the angle equations. Only for admissible variables do we interpret them as smooth surface metrics.

At the retained point the derivative in $y$ sends $w$ to the functional

$$
 z\longmapsto D(w,z)-\int
     \left(|dU|_h^2w+2\langle dU,dw\rangle_h U\right)\cdot z\,dv_h .
$$

On $Z^q$ the perturbation of the energy pairing has norm at most $B_0^2r_0^2+2B_0r_0<1/2$ by (12). Consequently the derivative is an isomorphism from $Z_4^{\,q}$ to $(Z_{4/3}^{\,q})^*$. To see surjectivity in these exponents, extend a given functional to $W^{-1,4}$ by projecting off the cell means using the bubbles, and first solve on $Z^q$ by coercivity. On unrestricted tests the weak equation for the solution has Laplacian equal to the extended functional plus terms in $L^2$. The terms from the projection are multiples of $1_Q/(J|Q|)$, and the lower-order terms lie in $L^2$ since $U,dU$ are bounded. Thus the right side is in $W^{-1,4}$, using $W^{1,4/3}\subset L^2$ again. The standard $L^p$ elliptic estimate for the Laplacian on the fixed smooth closed surface gives $w\in W^{1,4}$. Density extends the equation to all the stated tests. Injectivity follows from the same coercivity, and the bounded inverse theorem finishes the claim.

The analytic implicit function theorem gives a unique nearby solution of (22) analytic in the finite parameters. Every nearby retained parameter has this solution, since the retained maps converge to $U$ in $H^1$ by §8 and have uniformly bounded first derivatives and values, hence converge also in $W^{1,4}$.

On this analytic branch impose the admissible parameter constraints, the sphere equation in (15), and (16)–(17) using $e=|du|_h^2$ without clipping. These are finitely many real analytic conditions locally. In particular $e$ depends analytically in $L^2$, so $Q_e$ on $Z$ remains coercive by the $L^4$ estimate. The linear inverses defining the lifts are analytic by the local Neumann series. The inertia requirement is semialgebraic in the matrix entries. Conversely any admissible parameter meeting these local conditions has a sphere-valued weak solution of the full harmonic equation. It is smooth by elliptic regularity, first using the $L^2$ right side to obtain $H^2$, then the inclusion of $H^1$ into all finite $L^p$ for its first derivatives and bootstrapping. The index and energy argument of §7 makes its metric maximizing, so §§3 and 6 give $|du|_h^2\le B_0^2$. It therefore solves the clipped equation too and coincides with the reconstruction. This proves local semianalyticity at each retained point, hence the assertion by compactness.
