# Sharp first Steklov bounds on orientable surfaces and the equality metrics

This note addresses the sharp value and equality cases in [ProofAtlas entry 485](https://www.proofatlas.ai/open-problems/#problem-maximization-of-the-first-steklov-eigenvalue-on-surfaces). The proof is informal and awaits external review. Attainment in every topology remains unresolved.

Let $N_{g,b}$ be the compact connected orientable surface of genus $g\ge0$ with $b\ge1$ boundary components. Write

$$
 \Sigma_{g,b}=\sup_{G}\sigma_1(N_{g,b},G)\,\ell_G(\partial N_{g,b}),
 \qquad d=2g+b-1,\quad L_d=32(d+1),
 \qquad \theta_{g,b}=\Sigma_{g,b}^{-1/2},
$$

where $G$ ranges over smooth Riemannian metrics and $\sigma_1$ is the first **positive** Steklov eigenvalue. This is the supremum convention of [Colbois, Girouard, Gordon and Sher, Notation 5.7](https://link.springer.com/article/10.1007/s13163-023-00480-3).

**Result.** The rational numbers $A_{g,b,n}$ specified in the section *The series* below give

$$
 \boxed{\displaystyle
 \Sigma_{g,b}=A_{g,b,1}+
   \sum_{n=1}^\infty (A_{g,b,n+1}-A_{g,b,n}),
 \qquad |\Sigma_{g,b}-A_{g,b,n}|\le2^{-n}.}
$$

The specification uses finite rational and real closed field tests at each term, with very large bounds on their sizes. The proof uses no numerical spectral input. The last sections parametrize all equality metrics up to conformal equivalence preserving boundary length element, and explain how to recover the isometry classes as well. For $d\ge2$ the parameters are finite lists of real numbers, with countably many possible lists of variables. Their defining functions are given by limits with error bounds. If the applicable predecessor gaps below are strict, one finite collection of lists suffices, with its size determined from the series. This applies in particular in genera zero and one.

The sharp constant formula is unconditional. So is the description of the equality set, for which we also give a nonemptiness criterion using only integer quantifiers and finite algebraic tests. We do not infer that this criterion holds in every genus.

## Boundary measures and topology

Use smooth conformal background metrics $h$. In dimension two the Dirichlet energy

$$
 D(u)=D(u,u),\qquad D(u,v)=\int_N\langle du,dv\rangle_h\,dv_h
$$

is conformally invariant. Writing $G=\psi^2 h$, normalize boundary length to one and set $\mu=w\,ds_h$, $w=\psi|_{\partial N}$. Conversely every smooth positive probability density $w$ is realized by extending $\log w$ smoothly. The variational formula reads

$$
 \lambda(h,\mu)=\Theta(h,\mu)^{-2},
 \qquad \Theta(h,\mu)=\sup_{u\in H^1(N),\,D(u)>0}
               \sqrt{\operatorname{Var}_\mu(u)/D(u)},\quad
 \operatorname{Var}_\mu(u)=\min_c\int_{\partial N}(u-c)^2\,d\mu .
$$

Here $\lambda$ equals the normalized Steklov value. For any nonnegative bounded probability density the same formula gives $\lambda\le\Sigma_{g,b}$. Indeed one can approximate by smooth positive probability densities in $L^2(ds_h)$, and the variances converge uniformly on $D(u)\le1$ after fixing zero volume mean, by Poincaré's inequality and the trace bound into $L^4(ds_h)$. The trace into $L^2$ is compact. Thus $\Theta$ is finite, positive and attained, and its optimizing functions after centering for $\mu$ are first eigenfunctions with the weak Robin condition. If $\rho$ has bounded nonnegative density and mass $a>0$, the form

$$
 D(u)-\int_{\partial N}u^2\,d\rho
$$

has negative index at most one exactly when $\lambda(h,\rho/a)\ge a$. This follows by splitting off constants from the $\rho$-mean-zero space. Smooth tests suffice by density.

The conformal double has genus $d$. For $d\ge2$ its unique hyperbolic metric in the given class makes the involution isometric, so its half has geodesic boundary. For all $d$, Riemann–Roch gives a nonconstant meromorphic function on the double of degree at most $d+1$, by allowing a pole of order $d+1$ at a point. Balance its sphere coordinates on the original boundary against $\mu$. Indeed an atomless probability on a unit sphere admits a centering conformal transformation

$$
 x\longmapsto a+(1-|a|^2)\frac{x+a}{|x+a|^2},\qquad |a|<1 .
$$

The averages extend continuously to the identity on the parameter boundary by dominated convergence. The no-retraction theorem gives zero for some interior parameter. The pushforward is atomless since fibers are finite. Summing the scalar Rayleigh inequalities, using the energy on the whole double, gives

$$
 \Sigma_{g,b}\le8\pi(d+1)<L_d.
$$

For the circle the same formula on the boundary extends to a conformal automorphism of the disk.

For the disk use the flat unit disk and a balanced boundary parametrization. Testing the two coordinate functions gives $\lambda\le2\pi$, with equality forcing each to be a first eigenfunction. Their Robin conditions imply $w=1/(2\pi)$, which realizes equality by the disk Fourier modes. Hence

$$
 \Sigma_{0,1}=2\pi .
$$

For the annulus the sharp theorem of [Fraser and Schoen, Theorems 6.6 and 6.7](https://arxiv.org/pdf/1209.3789) gives the critical catenoid, uniquely up to conformal equivalence and scaling of the boundary length element. In flat cylinder coordinates $[-t,t]\times(\mathbb R/2\pi\mathbb Z)$ one has

$$
 t\tanh t=1,\qquad 1<t<3/2,\qquad
 w=1/(4\pi),\qquad \Sigma_{0,2}=4\pi/t>8.
$$

Indeed its two end circles have the same constant length density, and the positive unweighted cylinder eigenvalues are $1/t$ from the linear function and the modes $k\tanh(kt),\,k\coth(kt)$, $k\ge1$. The existence step in the annulus characterization also follows from the lower bound furnished by this cylinder and the gap theorem below.

For $d\ge1$ let the predecessor list be

$$
 \mathcal P(g,b)=
 \{(g,b-1): b\ge2\}\ \cup\
 \{(g-1,b+1):g\ge1\}.
$$

Each member has double genus $d-1$. Each reverse step attaches an orientable strip along two short boundary intervals, on one boundary circle in the first case and distinct circles in the second. One has

$$
 \Sigma_{g,b}\ge\Sigma_*:=\max_{(g',b')\in\mathcal P(g,b)}\Sigma_{g',b'} .
 \tag{1}
$$

For a direct proof start with any smooth metric and normalized boundary measure on the smaller surface. Glue opposite sides of a small Euclidean square to the intervals in disjoint conformal half-disk charts by isometries of the flat coordinates, preserving orientability. Use flat continuation at the seams and power charts of exponent $2/3$ at the angle $3\pi/2$ corners. Keep the old boundary measure on surviving portions, giving zero to new edges, and normalize by its mass $a\to1$. This is a bounded density in the new smooth conformal structure, since at a corner the inverse power chart has bounded derivative. For every smooth test on the enlarged surface the restriction has finite energy on the old one, bounded above by the new energy. The old variance is at least $a$ times the variance for the new probability by minimization over constants. This proves (1) by approximation and passage to the limit. In particular $\Sigma_{g,b}>8$ for $d\ge1$. More generally,

$$
 g'\le g,\qquad g'+b'\le g+b,\qquad b'\ge1
 \tag{2}
$$

allows passage from $(g',b')$ to $(g,b)$ by these steps. First raise $g'+b'$ to the desired sum by adding boundary circles, then raise genus by merging circles. If the types differ, $\Sigma_{g',b'}\le\Sigma_*$.

We use the following existence and extremality results.

* If $\Sigma_{g,b}>\Sigma_*$, a maximizing metric exists, by the theorem of Petrides stated as [Karpukhin, Kusner, McGrath and Stern, Theorem 1.9](https://link.springer.com/article/10.1007/s00222-026-01458-w). The induced metric may have interior branch points. Its boundary density relative to a smooth conformal representative is smooth positive by the free boundary condition and the Hopf lemma applied to the squared norm of the harmonic map. Extending the boundary factor yields a smooth maximizing metric. The same reference, Proposition 1.10 and the argument before Corollary 1.11, gives the strict gap for adding a boundary component and also the other gap when $g=1$. The discussion after Theorem 1.9 explains the difficulty with earlier claims of general strictness.
* For every smooth global maximizer there is a smooth weakly conformal harmonic map $U$ into a Euclidean ball with first eigenfunctions as components, $|U|=1$ and $\partial_\nu U=\Sigma_{g,b}w U$ on the boundary for the background unit outward normal. This is the global extremality theorem of [Fraser and Schoen, Proposition 2.4](https://arxiv.org/pdf/1304.0851). We use this statement for individual equality metrics, independently of how existence is obtained.

## Quantitative comparison across a long collar

### Cutting and capping

Let a surface with smooth probability density have normalized value $\lambda$. Keep a connected Lipschitz piece $\Omega$, with artificial cuts $\Gamma$ along smooth circles or arcs meeting the old boundary orthogonally. Suppose capping the cuts by disks or half-disks gives a smooth bordered conformal surface $N'$, with the old charts extending across the cuts, including across the endpoints of arcs. Let $0\le\eta\le1$ belong to $H^1(\Omega)$, vanish in trace on $\Gamma$, and have trace one on an old boundary subset of mass at least $1-\delta$. We claim that

$$
 \Sigma(N')\ \ge\ \lambda(1-\delta)-D_\Omega(\eta).
 \tag{3}
$$

Here $\Sigma(N')$ is the sharp constant for the new topology.

Write $Q$ for the form $D_\Omega-\lambda\int u^2\,d\mu$ on this piece, with measure restricted to the surviving old boundary. Minimize $Q$ over $|u|\le1$ with zero trace on $\Gamma$. A minimizing sequence is bounded in $H^1$, and compactness of the trace in $L^2$ gives a minimum. Taking absolute values gives a nonnegative minimizer $v$. For smooth real tests put

$$
 \rho(f)=-Q(v,vf)=\lambda\int v^2 f\,d\mu-D_\Omega(v,vf),
$$

using polarization. For $f\ge0$, testing $(1-t f)v$ for small $t>0$ gives $\rho(f)\ge0$. Also put $m_s=\min(v,(1-v)/s)$, $\zeta_s=v-m_s$ for $s>0$. Both variations $v\pm t f m_s$ are admissible for sufficiently small positive $t$, so $Q(v,fm_s)=0$. As $\zeta_s$ is nondecreasing in $v$, we obtain

$$
 \rho(f)=-Q(v,f\zeta_s)\le\lambda\int f\,d\mu
          -\int_\Omega\zeta_s\,\langle dv,df\rangle_h\,dv_h .
$$

The last integral goes to zero as $s\downarrow0$ by dominated convergence, since $\zeta_s\to1_{\{v=1\}}$ and $dv=0$ almost everywhere on that level set. Thus $0\le\rho\le\lambda\mu$ as measures by positive extension to continuous tests. In particular $\rho$ has bounded density on the boundary of the capped surface when extended by zero on new portions. Its mass satisfies

$$
 \rho(1)=-Q(v)\ge -Q(\eta)\ge\lambda(1-\delta)-D_\Omega(\eta).
$$

For smooth $u$ on $N'$, extend $vu$ by zero to the original surface. It belongs to $H^1$, and

$$
 Q(vu)=\int_\Omega v^2|du|_h^2\,dv_h-\rho(u^2)
       \le D_{N'}(u)-\rho(u^2).
$$

Any negative subspace for the right side injects by multiplication by $v$ into one for the original index-one form, since a nonzero vector of a negative subspace cannot have zero image. The right side therefore has index at most one. For positive mass the normalized-measure characterization gives $\Sigma(N')\ge\rho(1)$, and for zero mass (3) holds trivially. This proves (3) without imposing any boundary regularity on the minimizing $v$ beyond its Sobolev trace.

### Geometry of a short systole

Let $d\ge2,\ T\ge10^4$, and suppose the systole of the hyperbolic double is $\ell<1/T$. For every smooth boundary probability with $\lambda\ge8$ we have

$$
                      \lambda\le\Sigma_*+20 L_d/T .
 \tag{4}
$$

Choose a shortest closed geodesic. It is simple. By the hyperbolic collar lemma it has an embedded conformal cylinder of circumference $2\pi$ and half-length

$$
 \frac{2\pi}{\ell}\left(\frac{\pi}{2}
                      -\arctan\sinh(\ell/2)\right)>4T .
$$

Indeed integrate $2\pi/(\ell\cosh r)$ in the normal distance $r$ up to $\operatorname{arsinh}(1/\sinh(\ell/2))$, as in the collar coordinates of [Matthiesen and Siffert, §3](https://ems.press/content/serial-article-files/33828). A distinct reflected geodesic of this length cannot cross the first one by the collar lemma, and the two standard collars are disjoint. If the geodesic is invariant it must meet the fixed set, since reflection exchanges the two halves. Its restriction of reflection either fixes it pointwise or reflects the circle across a pair of points. Using the corresponding action on normal geodesics gives exactly the following collars in the original surface, with $x$ the signed conformal distance coordinate and $y$ the angle.

1. A full interior cylinder $(-4T,4T)\times S^1$ when the reflected geodesic is distinct.
2. A boundary collar $[0,4T)\times S^1$ when the geodesic is fixed pointwise.
3. A strip $(-4T,4T)\times[0,\pi]$ when the geodesic is reflected across two points. Both horizontal sides lie on the original boundary.

For cases 2 and 3 there is an injective conformal or anticonformal map into the unit disk sending the old boundary in the collar to the unit circle. Use $\exp(-x+iy)$ in case 2 and $\exp(x+iy)$ followed by the upper half-plane to disk transformation in case 3. Given a cutoff $0\le\chi\le1$ vanishing at internal interfaces, balance the image of $\chi\,d\mu$ by a disk automorphism, denoting the composite map by $V$. A zero measure needs no balancing. Testing both components of $\chi V$ extended by zero gives

$$
 \lambda\int\chi^2\,d\mu
        \le\big(\sqrt{2\pi}+\sqrt{D(\chi)}\big)^2
$$

by injectivity and $|V|\le1$. When $D(\chi)\le2\pi/T$, the set where $\chi=1$ thus has mass at most $7/8$. Also, for any scalar cutoff the variance is at least the product of the masses where it equals zero and one, by the pairwise difference formula.

In case 2 take $\chi$ linear from one at zero to zero at $2T$, then zero, so $D(\chi)=\pi/T$. The boundary circle has mass $a\le7/8$, and the same scalar cutoff gives $\lambda a(1-a)\le\pi/T$, hence $a\le4/T$. In particular another boundary component exists. Keep the exterior from $x=T$, cap the cut by a disk, and take $\eta$ linear from zero there to one at $2T$, remaining one outside. Its energy is $2\pi/T$, and (3) applies on type $(g,b-1)$.

In case 3 take $\chi$ equal to one on $|x|\le3T$, dropping linearly to zero at $|x|=4T$. Then $D(\chi)=2\pi/T$. A second scalar cutoff equal to one on $|x|\le2T$ and zero beyond $3T$ with the same energy shows that the middle part $|x|\le2T$ has mass at most $7/T$, since the exterior of $|x|\le3T$ has mass at least $1/8$. In case 1 the middle mass is zero.

In cases 1 and 3 cut at $x=\pm T$ and remove the middle between the cuts. If the exterior has two components, use the function zero on one end $x\le-2T$ and its exterior, one on the other $x\ge2T$ and its exterior, and linear in between. Its energy is at most $\pi/(2T)$, so the product of the two exterior masses beyond $\pm2T$ is at most $\pi/(16T)$. Their sum is at least $1-7/T$, so the smaller is at most $2/T$. Keep the component with larger exterior mass. If connected, keep the entire exterior of the two cuts. Cap the cuts on this piece by disks in case 1 and half-disks in case 3, using the exponential coordinate $\exp(\pm x+iy)$ with the sign making the removed end point toward radius zero. This ensures smooth boundary charts at the endpoints. Take $\eta$ linear on each retained end from zero at $|x|=T$ to one at $2T$, and one farther out. Thus $D(\eta)\le4\pi/T$ and mass at least $1-9/T$ survives where $\eta=1$.

For clarity, a nonseparating interior cut gives $(g-1,b)$. For a separating interior cut the genera sum to $g$ and boundary counts after capping sum to $b$. The discarded capped piece cannot have both counts zero since the core is essential. A nonseparating strip cut gives $(g-1,b+1)$ for endpoints on one circle, and $(g,b-1)$ for endpoints on distinct circles. A separating strip cut has endpoints on the same circle. The genera sum to $g$, the boundary counts sum to $b+1$, and each piece has boundary. Neither is a disk, since a disk cut off by the core arc and a boundary segment would double to a disk bounded by the original geodesic. These assertions also follow by reversing the cuts via connected sums or strip attachments. Thus the retained type is distinct, has boundary by the mass estimate, and satisfies (2). Applying (3) in all cases gives

$$
 \Sigma_*\ge\lambda(1-9/T)-4\pi/T,
$$

which implies (4).

## Uniform bounds for maximizers on thick doubles

Suppose $d=2g+b-1\ge2$, the hyperbolic double has systole at least $1/T$, $T\ge100$, and $w\,ds_h=d\mu$ is the boundary probability measure of a smooth global maximizer. Write $\lambda$ for the sharp normalized Steklov value, so $8\le\lambda\le L=L_d=32(d+1)$. Take the smooth weakly conformal harmonic map $U$ by first eigenfunctions with

$$
    |U|\le1,\qquad |U|=1\ \text{on }\partial,\qquad
    \partial_\nu U=\lambda wU,\qquad D(U)=\lambda .
$$

Here $\nu$ is the outward unit normal of $h$, and the formula for the energy follows by integration by parts. Put

$$
 K=10^8 L,\qquad M=1000 T\,2^{2000+4K},\qquad P=1000 L M^2.
$$

We claim that

$$
                  w\le M,\qquad |dU|_h\le P .                 \tag{B}
$$

Take $R=1/(1000T)$. At any boundary point a centered Poincaré disk of Euclidean radius $R$ in the double embeds, since the injectivity radius is at least $1/(2T)$. Reflection is ordinary reflection across a diameter, so the given surface occupies a half-disk. Write the metric there as $\alpha^2|dz|^2$ with $\alpha=2/(1-|z|^2)$, and take the upper half $y\ge0$.

For a cutoff $\chi$ supported in this chart, $0\le\chi\le1$, choose a Möbius map $V$ of the upper half-plane onto the disk balanced against $\chi\,d\mu$ on the diameter. This is possible by the disk automorphisms $v\mapsto(v+a)/(1+\bar a v)$, $|a|<1$. For a nonzero nonatomic measure the normalized averages extend by the identity on the parameter circle, so have a zero. The zero measure needs no balancing. The two components of $\chi V$ yield

$$
 \lambda\int\chi^2\,d\mu\le
 \left(\sqrt{2\pi}+\sqrt{D(\chi)}\right)^2,
$$

because $D(V)\le2\pi$ in the chart. Use a radial cutoff equal to one up to radius $r_1=R e^{-1000}$, then linear in log radius to zero at $R$. Its energy is $\pi/1000$, so at least $1/8$ of the mass lies outside the smaller half-disk. A second logarithmic cutoff from one at $r_2=r_1 e^{-K}$ to zero at $r_1$ has energy $\pi/K$. Its variance is at least the product of the mass inside $r_2$ and that outside $r_1$, by the pairwise variance formula. Thus the mass inside $r_2$ is at most $4/K$.

Set $r=r_2 e^{-K}$. Let $\eta$ be one up to $r$ and decrease logarithmically to zero at $r_2$. Testing the harmonic equation with $\eta^2 U$ and using $2ab\le a^2/2+2b^2$ gives, for $e=|dU|_{\rm flat}^2$,

$$
 \int_{B_r^+}e\,dx\,dy
 \le \int\eta^2 |dU|_h^2\,dv_h
 \le 2\lambda\int\eta^2\,d\mu+4D(\eta)
 \le (8L+4\pi)/K<10^{-4}.
$$

Now center at a maximum $W$ of $w$ and set $A=4\lambda W$. On the diameter $U_y=-aU$, $a=\alpha\lambda w\le A$, while conformality gives $|U_x|=a$. The identities $U_{yy}=-U_{xx}$, $U\cdot U_x=0$, $U\cdot U_{xx}=-|U_x|^2$ give

$$
                \partial_y e=-4a^3,\qquad e(0)=A^2/2 .
$$

In the interior $e$ is subharmonic as the sum of squares of harmonic functions. Its even reflection plus $4A^3|y|$ is subharmonic across the diameter, since the jump of the upward derivative is nonnegative. If $s=1/(16A)\le r$, the mean inequality gives

$$
 \frac{A^2}{2}\le \frac{2}{\pi s^2}\int_{B_s^+}e\,dx\,dy+4A^3s,
 \qquad
 2\int_{B_s^+}e\,dx\,dy\ge\pi/1024,
$$

a contradiction. Hence $A<1/(16r)\le M$, as $\exp(1)<4$. This gives the density bound.

For a point of hyperbolic distance at most $R/2$ from the boundary use a chart centered at a nearest boundary point. Its Euclidean coordinate has modulus at most $R/4$. Averaging on a disk of radius $R/2$ there, with the same correction for even reflection, bounds $e$ by $8L/(\pi R^2)+4A^3 R$. At larger distance use a centered interior disk of Euclidean radius $R/10$ and the mean inequality, giving $e\le100L/(\pi R^2)$. Since $R^{-1}\le M$, both bounds imply (B).

## Finite estimates for the thick part

Here $g$ is the genus, $b$ is the positive number of boundary components, $d=2g+b-1\ge2$, and $L_d=32(d+1)$. Use the hyperbolic background metric $h$ with geodesic boundary. Its conformal double has genus $d$ and an isometric reflection interchanging the two copies. Write $dv_h,ds_h$ for area and boundary length. Unless a flat norm is indicated, $\|\cdot\|_2,\|\cdot\|_\partial$ are the corresponding volume and boundary $L^2$ norms. Set

$$
 D(u,v)=\int\langle du,dv\rangle_h\,dv_h,\qquad D(u)=D(u,u).
$$

On vectors sum the component pairings. We use integers $T\ge100,\ M\ge1$, the latter a bound for the boundary probability density of any maximizer whose double has systole at least $1/T$.

### Triangles and reflection

Let $s=1/(100T)$. List all finite simplicial triangulations of the prescribed connected orientable topological surface with at most $1000(d+1)s^{-2}$ faces, up to combinatorial isomorphism, requiring that the reflected double be simplicial too. An edge $ij$ has a real variable $G_{ij}=G_{ji}$ for the hyperbolic cosine of its length. In each triangle use the $3\times3$ matrix $G$ with these entries and diagonal one. Impose

$$
 1+s^2/4\le G_{ij}\le1+20s^2\quad(i\ne j),\qquad
                    \det G\ge s^4/100.                       \tag{T1}
$$

Require vertex angle sums $2\pi$ in the interior and $\pi$ on the boundary. These are genuine triangles, since the cosine of the angle at $i$,

$$
 \frac{G_{ij}G_{il}-G_{jl}}
 {\sqrt{G_{ij}^2-1}\sqrt{G_{il}^2-1}},
$$

lies strictly between $-1$ and $1$ by the determinant condition. The triangles glue smoothly by reflection across edges, and the angle conditions give smoothness at vertices on the double. Thus every admissible choice gives a hyperbolic metric with geodesic boundary on the desired surface.

The parameter sets are compact and semialgebraic over the rationals. Indeed the angle sums are continuous, and one can test them on the doubled list by requiring the product of each vertex's unit complex angle factors, with positive sine, to equal 1 and the successive partial products starting at 1 to undergo exactly one strict decrease of argument in $[0,2\pi)$. Each increment is in $(0,\pi)$. To compare arguments, use the half-circles $[0,\pi),[\pi,2\pi)$ and the determinant sign within each half-circle. All comparisons therefore use polynomial tests and positive square roots.

We verify coverage when the double has systole at least $1/T$. In its universal cover any two distinct lifts of the fixed curves are at distance at least $1/(2T)=50s$. Indeed reflection across each lifted line covers the same involution, so the product of two such reflections is a nonidentity deck transformation. At a point of one line its displacement, in the order fixing that point first, is twice the distance to the other. Every nonidentity deck transformation displaces every point by at least the systole.

On each fixed curve of length $\ell\ge100s$ choose $\lfloor\ell/s\rfloor$ equally spaced vertices. The spacings lie in $[s,1.1s]$. These points are $s$-separated, as seen on the lifted lines. Add pairs exchanged by reflection as long as the new vertices are at distance at least $s$ from the fixed curves and the set stays $s$-separated. The disjoint embedded $s/2$-disks have area at least $\pi s^2/4$, so there are at most $16(d-1)s^{-2}$ vertices altogether. The resulting set covers the double by $2s$-balls. Indeed a point at distance at least $s$ from the fixed curves is at distance at least $2s$ from its reflection, since any joining path crosses the fixed curves. Nearer points are covered using the fixed-curve vertices.

Apply the hyperbolic Delaunay tessellation to the lifted set, using the lattice-invariant decomposition and empty-circle property of [DeBlois, *The Delaunay tessellation in hyperbolic space*](https://arxiv.org/abs/1308.4899). Covering by $2s$-balls excludes empty horoballs and bounds the circumradii by $2s$. Consecutive vertices of a fixed line form Delaunay edges. The disk on their segment as diameter has only its endpoints in the lifted set, by the separations above. Consequently all polygon interiors lie off the fixed lines. Triangulate the cyclic polygons by diagonals on one side in the quotient and reflect the choices to the other side. Bounded lifted polygons have trivial stabilizer in the torsion-free deck group. The projected triangles form a simplicial triangulation. In fact their diameters are at most $4s$, so they project injectively, and after fixing a lift of one vertex, short lifts of the other vertices are unique since $8s<1/T$. This also excludes duplicate edges and faces. Euler's formula for the double gives the required face bound.

Each edge has length in $[s,4s]$. About the circumcenter write the vertices as hyperboloid vectors
$(\cosh r,\sinh r\cos\alpha_i,\sinh r\sin\alpha_i)$ with $r\le2s$.
The spatial projections lie on a Euclidean circle of radius $\sinh r\le4s$ with pairwise distances $2\sinh(\ell_{ij}/2)\ge s$. Their triangle has area at least $s^2/16$ by the circumradius formula. The determinant of $G$ is the square of the determinant of the hyperboloid vectors, hence at least $s^4/64$. This proves (T1) and coverage.

On the reference triangle $x,y\ge0,\ x+y\le1$, put $c=(1-x-y,x,y)^t$, $q_*=c^tGc$. With hyperboloid vertices $v_i$, the chart and metric are

$$
 c\longmapsto \frac{\sum c_i v_i}{\sqrt{q_*}},\qquad
 h(dc,dc)=-\frac{dc^tG\,dc}{q_*}+\frac{(c^tG\,dc)^2}{q_*^2}.
$$

The edge coordinates agree on gluing. The metric is positive definite and smooth on the closed reference triangle. Put $J=\sqrt{\det h}$, $H=Jh^{-1}$, and $J_\partial=ds_h/d\ell_0$ along boundary edges, with $\ell_0$ flat arclength. Thus $D(u)=\sum\int(\nabla u)^t H\nabla u\,dx\,dy$, using flat chart gradients.

Take $C$ to be the least integer at least 2 bounding on every chart the operator norms of $h,h^{-1},H,H^{-1}$, the scalars $J,J^{-1},J_\partial,J_\partial^{-1}$ where defined, the derivative norm of $H$ from Euclidean to operator norm, and the norm of the Christoffel coefficients mapping flat covectors into flat two-tensors with Frobenius norm. These bounds are finite by compactness, and successive real closed field tests determine $C$ by quantifier elimination. An empty list uses $C=2$.

### Cell and trace estimates

Subdivide each reference triangle into $m^2$ similar right triangles of leg $1/m$ by the parallel coordinate and diagonal grid. This subdivision respects the edge gluings. On any such flat triangle $Q$ of leg $a$, use $|Q|$ for flat area and $u_Q$ for flat mean. For every edge $E$ of $Q$,

$$
 \|u-u_Q\|_{L^2(Q)}\le \tfrac a2\|\nabla u\|_{L^2(Q)},\qquad
 \|u-u_Q\|_{L^2(E)}^2\le3a\|\nabla u\|_{L^2(Q)}^2.           \tag{T2}
$$

Here the measures are flat. For the first estimate, the interval inequality with constant $a/2$ follows by integrating squared differences, using
$|v(x)-v(y)|^2\le a\int_x^y|v'|^2$ for $x<y$ and $t(a-t)\le a^2/4$. Apply this on a square in each coordinate by splitting variance into conditional variance and variance of the conditional mean. Reflect the triangle across its hypotenuse to that square. For the edge estimate, apply the divergence theorem to $v^2(x)(x-z)$, $v=u-u_Q$, with $z$ the opposite vertex. This gives the upper bound

$$
 \frac{|E|}{|Q|}\big(\|v\|_2^2+\sqrt2a\|v\|_2\|\nabla v\|_2\big)
 \le 3a\|\nabla u\|_2^2
$$

with flat norms on $Q$. Thus for zero flat means on every cell,

$$
       \|u\|_2\le\frac{C}{2m}\sqrt{D(u)},\qquad
       \|u\|_\partial\le\frac{3C}{\sqrt m}\sqrt{D(u)}.       \tag{T3}
$$

In the boundary estimate at most three edges are counted per triangle.

For an $H^2$ function the affine nodal interpolant $Iu$ on $Q$ satisfies, in flat norms,

$$
 \|\nabla(u-Iu)\|_2\le30a\|\nabla^2u\|_2,\qquad
 \|u-Iu\|_2\le100a(\|\nabla u\|_2+a\|\nabla^2 u\|_2).         \tag{T4}
$$

Indeed the divergence theorem with $v(x)(x-z)$ gives
$|Q|^{1/2}|v_E-v_Q|\le a\|\nabla v\|_2$ and $|Q|^{1/2}(|v|)_E\le\|v\|_2+a\|\nabla v\|_2$, where $v_E$ denotes the flat edge mean. The derivative of $Iu$ along a leg is the edge mean of that derivative of $u$. Apply the first bound and (T2) to both coordinate derivatives for the gradient estimate. The absolute interpolation error along a leg is at most $2a(|\nabla u|)_E$. The second bound for $v=|\nabla u|$, then the first bound and (T2) for the error, give the value estimate. These proofs extend from smooth functions by approximation, using continuity of point evaluation on $H^2(Q)$.

### Replacing a boundary load by an interior load

For $F\in L^2(ds_h)$ and $0<\epsilon\le1/2$ there is a volume function $f_\epsilon$ satisfying

$$
 \|f_\epsilon\|_2\le\frac{3C}{\sqrt\epsilon}\|F\|_\partial,\qquad
 \left|\int_{\partial} F z\,ds_h-\int f_\epsilon z\,dv_h\right|
 \le 3 C\sqrt\epsilon\,\|F\|_\partial\sqrt{D(z)}.             \tag{T5}
$$

In particular the total load is preserved. On each boundary edge of an original reference triangle, with opposite vertex $z_0$, send $y$ to $x_t=(1-t)y+t z_0$, distributing $F(y)\,ds_h(y)$ uniformly over $0\le t\le\epsilon$. The flat Jacobian in $(\ell_0,t)$ is at least $1/(2\sqrt2)$, and at most three contributions overlap. The resulting density with respect to $dv_h$ has squared norm at most $6\sqrt2 C^2\epsilon^{-1}\|F\|_\partial^2$ by change of variables. To estimate the difference of tests use Cauchy–Schwarz and

$$
 \epsilon^{-1}\int_0^\epsilon |z(x_t)-z(y)|^2 dt
 \le\epsilon^{-1}\int_0^\epsilon 2t\int_0^t |\nabla z(x_u)|^2du\,dt
 \le\epsilon\int_0^\epsilon|\nabla z(x_u)|^2du .
$$

The same Jacobian and overlap bounds give (T5), first for smooth tests and then on $H^1$. This argument also works for vector loads.

### The finite boundary test

Write $\theta$ for the reciprocal square root of the supremum of the first Steklov eigenvalue times boundary length for $(g,b)$, using $\theta\le1$. For a bounded boundary probability density $w$ let $\mu=w\,ds_h$ and

$$
 \Theta=\sup_{D(u)>0}\sqrt{\operatorname{Var}_\mu(u)/D(u)},\qquad
 \operatorname{Var}_\mu(u)=\min_{c\in\mathbb R}\int_\partial |u-c|^2d\mu .
$$

Then $\Theta\ge\theta$, and $\sigma=\Theta^{-2}\le L_d$. Indeed for smooth positive $w$ the variational quotient is realized by a smooth conformal change on the surface with boundary length element $w\,ds_h$. Such an extension exists by extending $\log w$ inward with a cutoff. The upper bound also follows by restricting a meromorphic map of degree at most $d+1$ on the double, balancing its sphere coordinates against $\mu$, and using their total energy at most $8\pi(d+1)$. For bounded weights, positive smooth probability densities approximating $w$ in $L^2(ds_h)$ give convergence of the variances uniformly on $D(u)\le1$ with zero background volume mean, by the $H^1$ trace bound into $L^4(ds_h)$. The compact trace into $L^2$ gives a maximizing function for $\Theta$ by the same volume-mean normalization and weak compactness.

For the grid of leg $1/m$ write $\mathcal V_m$ for the continuous piecewise affine functions. For each small boundary edge $E$ let $Q(E)$ be the adjacent cell, and introduce masses

$$
                   0\le p_E\le MC |E|,\qquad \sum_E p_E=1 ,
$$

where $|E|$ is flat length. Use

$$
 \begin{split}
 D_m(v)&=\sum_Q |Q|(\nabla v|_Q)^t H(x_Q)(\nabla v|_Q),\\
 V_p(v)&=\sum_E p_E\,v_{Q(E)}^2-\left(\sum_E p_E\,v_{Q(E)}\right)^2,\qquad
 b_m(p)=\sup_{v\in\mathcal V_m,\ D_m(v)>0}\sqrt{V_p(v)/D_m(v)} ,
 \end{split}
$$

where $x_Q$ is the flat centroid. The condition $b_m(p)\le t$, for $t\ge0$, is precisely positive semidefiniteness of $t^2D_m-V_p$ on the nodal vectors. The forms vanish on constants and all entries are algebraic in the parameters, since flat affine means are centroid values.

Set $B=10^6 C^{10}(1+ML_d)^3$. For $m\ge(10B)^2$,

$$
 \begin{array}{ll}
 b_m(p)\ge\theta-B/\sqrt m &\text{for every admissible choice},\\
 b_m(p)\le\theta+B/\sqrt m &\text{for some choice if a maximizer has}\\
                           &\text{double systole at least }1/T .
 \end{array}                                                   \tag{T6}
$$

For the first direction assign the masses uniformly in flat arclength on each small edge. For the second take the actual maximizing measure, using the covering triangulation and its induced masses. Either measure has flat boundary density at most $MC$, hence $w\le W:=MC^2$. For $v\in\mathcal V_m$ we have

$$
 \begin{split}
 |D_m(v)-D(v)|&\le(2C^2/m)D(v),\\
 |\sqrt{V_p(v)}-\sqrt{\operatorname{Var}_\mu(v)}|
      &\le3 C\sqrt{M/m}\sqrt{D(v)} .
 \end{split}
$$

Use the derivative bound for $H$ and the cell diameter for the first. For the second, distance to constants is 1-Lipschitz in $L^2(\mu)$, and (T2) controls the distance from $v$ to the function equal to $v_{Q(E)}$ on each $E$. Thus for the actual maximizer,

$$
 b_m(p)\le\frac{\theta+3 C\sqrt{M/m}}{\sqrt{1-2C^2/m}}
                \le\theta+B/\sqrt m.
$$

For the assigned measure normalize its first eigenfunction $u$ by $D(u)=1,\ \int_\partial u\,d\mu=0$. Then $\int_\partial u^2d\mu=1/\sigma$ and

$$
 D(u,z)=\int_\partial Fz\,ds_h,\qquad F=\sigma wu,\qquad
                         \|F\|_\partial\le\sqrt{L_d W}.
$$

Apply (T5) with $\epsilon=1/m$. The total load is zero, so there is a solution $v$, unique modulo constants, of $D(v,z)=\int f_\epsilon z\,dv_h$ for all $H^1$ tests. Then

$$
 \sqrt{D(u-v)}\le 3 C\sqrt{L_d W/m},\qquad
 \sqrt{D(v)}\le R:=1+3 C\sqrt{L_d W}.
$$

The solution and its volume forcing extend evenly to the double, where the weak equation follows by summing the tests on both halves. By elliptic regularity and the integrated Bochner identity on this closed curvature $-1$ surface,

$$
 \|\nabla_h^2 v\|_2^2=\|f_\epsilon\|_2^2+D(v).
$$

Both sides are written on one half, since the integrals double. In summed flat chart norms

$$
 \|\nabla v\|_2\le\sqrt C R,\qquad
 \|\nabla^2v\|_2\le C^{3/2}(3 C\sqrt{mL_d W}+2R).
$$

For the latter, converting the covariant Hessian and area element costs at most $C^{3/2}$, and the Christoffel term costs at most $C\sqrt C R$. The nodal interpolants agree across the edges. By (T4),

$$
 \sqrt{D(u-Iv)}\le3 C\sqrt{L_d W/m}
 +\frac{30 C^2}{m}(3 C\sqrt{mL_d W}+2R)
 \le a_*:=\frac{B}{100\sqrt m}.
$$

Use the definition of $\Theta$ itself to bound the square root of the variance of this error by $\Theta a_*$. Then

$$
 \theta(1-a_*)\le\Theta(1-a_*)\le
 \sqrt{\operatorname{Var}_\mu(Iv)}
 \le (1+a_*)\big(3 C\sqrt{M/m}+b_m(p)\sqrt{1+2C^2/m}\big).
$$

This implies the first assertion of (T6) using $\theta\le1$. In particular we used no $H^2$ estimate on an eigenfunction with discontinuous boundary weight.

### Linear reconstruction with prescribed cell means

For later use fix the coarse cells of leg $1/m$, and let $p_Q$ be the product of the three barycentric coordinates on $Q$, divided by its flat mean, extended by zero. These bubbles belong to $H^1_0$, and their cell means form the standard basis. Consider either $H^1$ or $H^1_0$, and in that space let $\mathcal Z$ be the subspace of functions with every coarse flat cell mean zero. Prescribe arbitrary scalar or vector means $r_Q$, put $p=\sum_Q p_Q r_Q$, and consider

$$
 u\in p+\mathcal Z,\qquad
 D(u,z)=\int G\cdot z\,dv_h+\int_\partial F\cdot z\,ds_h
             \quad(z\in\mathcal Z).
$$

Here $G,F$ are volume and boundary $L^2$ loads, respectively, with $F=0$ for the Dirichlet space $H^1_0$. The energy inner product is complete on $\mathcal Z$ by (T3), giving unique solvability. For $j\ge1$ let $u_j$ be the Galerkin solution using continuous polynomials of degree at most three on the regular $2^j$ subdivision of each coarse cell, with the same means and boundary condition. These spaces contain the $p_Q$. Put

$$
 \begin{split}
 a&=1/(m2^j),\qquad
 R=\sqrt{D(p)}+C(\|G\|_2+3\|F\|_\partial),\\
 E_0&=\|G\|_2+3 C\|F\|_\partial/\sqrt a,\\
 E_1&=E_0+\sum_Q\sqrt{C/|Q|}
                    \big(3R\sqrt{D(p_Q)}+E_0\|p_Q\|_2\big),\\
 E_2&=C^{3/2}(E_1+6R).
 \end{split}
$$

Then

$$
 \sqrt{D(u-u_j)}\le 3C\sqrt a\|F\|_\partial+
 200a\left(\sqrt C+\sum_Q\sqrt{D(p_Q)/|Q|}\right)
                         (3\sqrt C R+E_2).                    \tag{A}
$$

In particular the error is $O(\sqrt a)$ for bounded loads and means at fixed coarse geometry, and $O(a)$ when $F=0$. In the latter case $E_2$ bounds the flat second derivatives of $u$ in summed square norm.

To prove this, test with $u-p$ and use (T3) to get $\sqrt{D(u)}\le2R$. Replace $F$ by the volume load in (T5) with width $a$, keeping the means. The new solution $v$ has $\sqrt{D(v-u)}\le3C\sqrt a\|F\|_\partial$, so $\sqrt{D(v)}\le3R$. Its combined volume load $G'$ has norm at most $E_0$. On all tests in the chosen space, without the mean restrictions, its equation has volume forcing

$$
 G'+\sum_Q\frac{c_Q 1_Q}{J|Q|},\qquad
 c_Q=D(v,p_Q)-\int G'p_Q\,dv_h
$$

componentwise. This follows by subtracting each test's cell means times the bubbles. The norm of this forcing is at most $E_1$. Extend solution and forcing evenly to the double in the Neumann case, oddly in the Dirichlet case. In the latter case subtract the reflected tests from the original tests to get a test of zero trace. The same Bochner and chart comparisons as above give $\|\nabla^2 v\|_{2,\mathrm{flat}}\le E_2$ and $\|\nabla v\|_{2,\mathrm{flat}}\le3\sqrt C R$.

By Galerkin orthogonality $u_j$ is a best energy approximation to $u$ in its affine trial space. Compare it with

$$
                       Iv+\sum_Q(v-Iv)_Q p_Q .
$$

This has the required means and preserves zero trace in the Dirichlet case. Apply (T4), sum over the refined triangles, and use
$|(v-Iv)_Q|\le |Q|^{-1/2}\|v-Iv\|_{L^2(Q,\mathrm{flat})}$.
Adding the cost of replacing the load proves (A).

## The series

For $j\ge4$ let $\delta_j=2^{-j}$. At the disk and annulus define $r_{g,b,j}$ to be a rational within $\delta_j$ of $\theta_{g,b}$, using the two explicit values above. For definiteness the following convention suffices. At successive integers $k\ge4$ bound $\pi$ by the first $k$ and $k+1$ partial sums of the alternating series for $4\arctan(1)$. For the annulus enclose $t$ by testing $x\tanh x-1$ on the grid of spacing $2^{-k}$ in $[1,3/2]$. Use the greatest certified negative point and the least certified positive point, including the known endpoint signs. Bound $e^{2x}$ by its Taylor sum through degree $k$ and that sum plus the next term divided by $1-3/(k+2)$, then use the rational formula for $\tanh x$. The enclosure shrinks to a point by strict increase. Enclose the desired reciprocal square root by rational interval arithmetic with the final square root rounded outward to the same grid. Take the midpoint at the first $k$ with interval length at most $\delta_j$.

For $d\ge2$ use

$$
 T_j=10^4 L_d\,2^j.
$$

For any integer $T\ge100$ define the following finite predicate $F_{g,b}(T,j,t)$ for rational $t\ge0$. Use $M$ from (B), the chart bound $C$ at $T$, and $B$ from (T6). At

$$
                          m=(10B\,2^j)^2
$$

require existence of a chart list with admissible triangle parameters and boundary masses as above, satisfying $t^2 D_m-V_p\succeq0$. All data are specified by finite tests over real closed fields with rational coefficients. In particular the matrix condition can use all principal minors.

Let $\beta_{g,b,j}$ be the least multiple $t$ of $\delta_j$ in $[0,1]$ passing $F_{g,b}(T_j,j,t)$, using $1$ if no such multiple exists. Define

$$
 r_{g,b,j}=\min\left(\{\beta_{g,b,j}\}\cup
                \{r_{g',b',j}:(g',b')\in\mathcal P(g,b)\}\right).
 \tag{5}
$$

We claim

$$
                    |r_{g,b,j}-\theta_{g,b}|\le2(d+1)\delta_j .
 \tag{6}
$$

Indeed (T6) bounds $\beta_{g,b,j}$ below by $\theta_{g,b}-\delta_j/10$, including the fallback. Every predecessor reciprocal square root is at least $\theta_{g,b}$ by (1), giving the lower bound by induction. For the upper bound, if a smooth maximizer has double systole at least $1/T_j$, (T6) and rounding give $\beta_{g,b,j}\le\theta_{g,b}+2\delta_j$. Otherwise, either no maximum exists and the gap theorem implies $\Sigma_{g,b}=\Sigma_*$, or (4) gives $\Sigma_{g,b}\le\Sigma_*+20 L_d/T_j$. In either event

$$
           0\le \Sigma_*^{-1/2}-\theta_{g,b}\le\delta_j
$$

by the mean value theorem on $[1,\infty)$. Now the corresponding predecessor in (5) proves the upper bound by induction.

For each $n\ge1$ use the least $j\ge4$ with

$$
            1000 L_d^2(d+1)\delta_j\le2^{-n},
               \qquad A_{g,b,n}=r_{g,b,j}^{-2}.
$$

Both arguments of $x\mapsto x^{-2}$ in (6) are at least $1/(2\sqrt{L_d})$ at this choice, so the derivative in absolute value is at most $16L_d^{3/2}$ between them. This proves the claimed geometric error bound and absolute convergence by telescoping.

If for any $j\ge4$

$$
 \min_{(g',b')\in\mathcal P(g,b)}r_{g',b',j}-r_{g,b,j}
                              > (4d+4)\delta_j,
 \tag{7}
$$

then (6) gives $\Sigma_*^{-1/2}-\theta_{g,b}>\delta_j$. Thus a maximum exists and **every** maximizing conformal double has systole at least $1/T_j$ by (4). Conversely (7) eventually holds whenever $\Sigma_{g,b}>\Sigma_*$. Here and below the tests involving $T_j$ are for $d\ge2$.

### An attainment criterion independent of strict gaps

For $d\ge2$ a smooth maximizing metric exists if and only if the integers satisfy (8) below.

$$
 \boxed{\quad\exists\,T\ge100\quad\forall\,j\ge4\quad
          F_{g,b}\big(T,j,r_{g,b,j}+(2d+3)\delta_j\big).\quad}
 \tag{8}
$$

Indeed a given maximizing double has positive systole, so some fixed $T$ works for all $j$ by (T6) and (6).

For the converse take witnesses along $j\to\infty$. Pass to one triangulation and convergent triangle parameters by compactness at fixed $T$. This gives a limiting smooth hyperbolic metric on the same glued complex. In the reference triangles the coefficients $H$ converge uniformly, with a common ellipticity bound. Distribute the masses of each witness uniformly in flat arclength on the small boundary edges. The resulting probabilities have density at most $MC$ in flat reference coordinates, so along a subsequence converge weak star in $L^\infty$ to a bounded probability density, giving a measure $\mu$ also bounded relative to the limiting hyperbolic arclength.

Take any smooth function $u$ on the limit surface and use its nodal interpolants on the reference grids as tests for the respective witnesses. They converge uniformly to $u$ and in piecewise $H^1$ by (T4). Hence $D_m$ on these tests tends to the limiting energy $D(u)$, using the coefficient bounds in (T6). Their piecewise cell means assigned to boundary edges converge uniformly there to $u|_\partial$ by uniform continuity in the reference charts. Thus $V_p$ converges to $\operatorname{Var}_\mu(u)$. The matrix tests give

$$
                 \operatorname{Var}_\mu(u)\le\theta_{g,b}^2 D(u).
$$

It follows by smooth approximation of densities that this single limiting conformal class has smooth supremum $\Sigma_{g,b}>2\pi$. By the fixed-class theorem of Petrides, stated as [Karpukhin, Kusner, McGrath and Stern, Theorem 1.8](https://link.springer.com/article/10.1007/s00222-026-01458-w), it admits a maximizing density induced by a smooth free boundary harmonic map. The Hopf lemma and smooth extension of its boundary factor give a smooth metric, proving (8). No regularity of the weak star limit itself was needed.

The universal quantifier over accuracies in (8) leaves open whether this criterion can be decided by finitely many tests.

## Parameters and reconstruction of all maximizing metrics

If (7) holds, it suffices to use its $T_j$ alone. In general use each integer $T\ge100$ and each chart list above for this $T$. Every maximizing metric is covered for some $T$ by compactness of its hyperbolic double. Denote the sharp normalized value from the series by $\lambda$. The bounds (B) ensure coverage at a sufficiently large level. We do not require a systole check on extra members of a list.

### Two auxiliary fields

Use the least integer $m\ge1$ such that, with $r_0=C/(2m),\ t_0=3C/\sqrt m$,

$$
       100P^2 r_0(1+r_0)\le1/2,\qquad LM t_0^2\le1/2.
$$

Let $q$ be the number of small triangular cells on the given half. Write $Z_N=\{z\in H^1:z_Q=0\ \forall Q\}$ using flat cell means, and $Z_D=Z_N\cap H^1_0$. By (T3), $\|z\|_2\le r_0\sqrt{D(z)}$ and $\|z\|_\partial\le t_0\sqrt{D(z)}$ on $Z_N$. Whenever (B) holds the cell means inject the first eigenspace into $\mathbb R^q$, since $D(u)\le LM\|u\|_\partial^2$ there. After an orthogonal transformation and deletion or addition of zero components we may use $U$ with target $\mathbb R^q$.

Use the positive Laplacian. For a maximizing map set

$$
           Z=1-|U|^2,\qquad Y=(1+Z/2)U .
$$

Then $Z=0$ and $\partial_\nu Y=0$ on the boundary. In fact $\partial_\nu Z=-2\lambda w$, cancelling the normal derivative in $Y$. The bulk equations are

$$
     \Delta_h Y= |dU|_h^2 U-\langle dZ,dU\rangle_h,\qquad
     \Delta_h Z=2 |dU|_h^2 .                                  \tag{C}
$$

The bounds $|Y|\le2,\ 0\le Z\le1,\ |dY|_h,|dZ|_h\le4P$ follow from (B).

Take the chart parameters and prescribe the flat cell means of $X=(Y,Z)$, in $\overline B_2^q\times[0,1]$ on each cell. To reconstruct from arbitrary such means use the following bounded right side $G(X)$. Project $Y$ onto the radius-two ball and $Z$ onto $[0,1]$, giving $y,z$. Independently project $dY,dZ$ onto balls of radius $4P$ in their respective tensor norms of $h$, giving $A,B$. For metric projections $\Pi_c$ onto balls of radius $c$, put

$$
 U_*=\Pi_1\left(\frac{y}{1+z/2}\right),\qquad
 V_*=\Pi_P\left(\frac{A-U_* B/2}{1+z/2}\right),\qquad
 G(X)=\big(|V_*|^2 U_*-\langle B,V_*\rangle,\ 2|V_*|^2\big).
$$

These are pointwise operations with tensor norms and pairings from $h$. We have

$$
 |G(X)|\le7P^2,\qquad
 |G(X)-G(X')|\le100P^2\big(|X-X'|+|dX-dX'|_h\big).
$$

Indeed projection does not increase distances. The changes of $U_*,V_*$ are bounded respectively by $2|X-X'|$ and $2|dX-dX'|_h+7P|X-X'|$. The product rule for differences gives the displayed bounds.

Let $p$ be the sum of the cubic bubbles $p_Q$ of (A) times the prescribed means. Starting at $X_0=p$, let $X_{i+1}$ have the same means, last coordinate with zero trace, and satisfy

$$
   D(X_{i+1},\xi)=\int G(X_i)\cdot\xi\,dv_h
                    \quad(\xi\in Z_N^q\times Z_D).
$$

By (T3) the energy distance is complete on this affine space, and the linear operation is well defined by coercivity. The Lipschitz estimate and the volume inequalities on inputs and tests give contraction factor at most $100P^2 r_0(1+r_0)\le1/2$. Define $X$ by $p+\sum_{i\ge0}(X_{i+1}-X_i)$. The transformed maximizing map satisfies this fixed point equation, so its prescribed means recover it.

### Tests for the parameters

The reconstruction is $W^{2,p'}$ up to the boundary for every finite $p'>1$. Indeed the equation on unrestricted tests in $H^1$ for the first $q$ coordinates and $H^1_0$ for the last has right side $G(X)$ plus a constant multiple of $1_Q/(J|Q|)$ per cell and coordinate. This follows by subtracting the cell means times $p_Q$ from a test function. The new right side is bounded. Reflect the Neumann components evenly and the Dirichlet component oddly to the smooth double and use elliptic regularity. The outward derivative of $Z$ is therefore continuous. Put

$$
                  e=\max(0,\min(LM,-\partial_\nu Z/2)).
$$

Retain precisely the following parameters.

1. Require almost everywhere

$$
   |Y|\le2,\quad 0\le Z\le1,\quad |dY|_h,|dZ|_h\le4P,\qquad
   Z=1-|U_*|^2,\quad Y=(1+Z/2)U_*,\quad
   |dY-U_*dZ/2|_h\le P(1+Z/2).
$$

These are finitely many scalar conditions by setting the integrals of absolute residuals or positive parts to zero.
2. Require

$$
     D(X,p_Q)=\int G(X)p_Q\,dv_h\quad\text{for each cell},\qquad
     \int_\partial e\,ds_h=\lambda,\qquad
     \int_\partial(e+\partial_\nu Z/2)^2\,ds_h=0 .
$$

3. Form the symmetric bilinear form on $H^1$

$$
            Q_e(u,v)=D(u,v)-\int_\partial euv\,ds_h .
$$

For each cell use $b_Q\in p_Q+Z_N$ with $Q_e(b_Q,z)=0$ for $z\in Z_N$. This is a unique lift by $Q_e(z,z)\ge D(z)/2$ on $Z_N$. Require the $q\times q$ matrix

$$
                         (Q_e(b_Q,b_{Q'}))_{Q,Q'}
$$

to have exactly one strictly negative eigenvalue, counted with multiplicity.

For verification, the first tests give $U=U_*=Y/(1+Z/2)$ and $V_*=dU$. All clipping in (C) is inactive. The cell equations extend (C) to all tests of the appropriate type, with homogeneous Neumann and Dirichlet conditions. The fields are smooth by elliptic bootstrapping from $W^{2,p'}$ with $p'>2$ and the smooth bulk equations. Differentiating $Y=(1+Z/2)U$ in (C) gives $\Delta_h U=0$, and on the boundary $|U|=1,\ \partial_\nu U=eU$. Since $\int_\partial e=\lambda>0$, $U$ cannot be constant. Hence $Z=1-|U|^2>0$ inside by the strong maximum principle, and the boundary point lemma gives $e=-\partial_\nu Z/2>0$ everywhere on the boundary.

The decomposition $H^1=Z_N\oplus\operatorname{span}\{b_Q\}$ is $Q_e$-orthogonal. The inertia test says exactly that $Q_e$ has negative index one. Constants give a negative line, whose orthogonal complement consists of functions of zero $e\,ds_h$ mean. Nonnegativity on this complement and the nonconstant components of $U$ give first Steklov eigenvalue one for boundary measure $e\,ds_h$. Thus $w=e/\lambda$ gives the sharp value at boundary length one. Conversely every global maximizer covered by (B) passes these tests, including the inertia condition by the same argument.

### Evaluation and convergence

For each $j\ge1$ perform $j$ contractions on the refinement in (A), starting at $p$, and call the result $\widehat X_j$. In (A) take $F=0,\ \|G\|_2\le7P^2\sqrt{2\pi(d-1)}$, using Gauss–Bonnet on the double. The same estimate holds for the system by summing in square norm and the triangle inequality. Write $H_j$ for this bound in (A), using the stated upper bound for the load. The error satisfies

$$
    \sqrt{D(\widehat X_j-X)}
           \le 2H_j+2^{-j}\big(2R+\sqrt{D(p)}\big)=:B_j ,
$$

where $R$ is as in (A), since the fixed point has energy norm at most $2R$. This follows by applying (A) at each step and summing a geometric series. Thus $B_j=O(2^{-j})$.

For the normal derivative use the polynomial from the triangle inside each boundary edge. Let $c_2$ be an integer bounding the $L^2$ norm on all three edges divided by the volume $L^2$ norm for nonzero polynomials of degree at most two on the flat unit reference triangle. Such a bound is specified by the least positive integer passing the Gram matrix comparison on the monomials. Write $a=1/(m2^j)$ and let $E_2$ be the bound of (A) with $F=0$ as above. For the last component $\widehat Z_j$ we have

$$
 \|\partial_\nu(\widehat Z_j-Z)\|_\partial
 \le C\left[150\sqrt a\, E_2+
         c_2 a^{-1/2}\left(\sqrt C\,B_j+30a E_2\right)\right].
$$

Indeed on a small triangle the squared boundary norm of $v$ is at most
$20(a^{-1}\|v\|_2^2+a\|\nabla v\|_2^2)$ in flat units. Apply the divergence theorem to $v^2(x)(x-z)$ for each opposite vertex $z$, using altitude at least $a/\sqrt2$ and diameter $\sqrt2a$. Apply this bound to the flat gradient of $Z-IZ$, with $I$ nodal affine interpolation, and use (T4). On $\nabla(\widehat Z_j-IZ)$ use the rescaled polynomial constant $c_2/\sqrt a$ and (T4) again. Conversion to normal derivative and boundary measure costs at most $C$. The bound is $O(2^{-j/2})$, so the corresponding clipped $e_j$ converge to $e$ in boundary $L^2$ at the same rate. This and (T3) justify the first two tests by limits. In the first test, products of projections and derivatives converge in $L^1$ by Cauchy–Schwarz.

For the lifts, with $e_j$ fixed, start at $p_Q$ and iterate the linear operation in (A) with $G=0,\ F=e_j v$ for current iterate $v$ and prescribed means of $p_Q$. Its factor in energy distance is at most $LMt_0^2\le1/2$, also on the finite trial spaces. The first step differs from $p_Q$ by energy norm at most $\sqrt{D(p_Q)}$, since the bubble has zero boundary trace and the first step minimizes energy. Consequently every iterate and the fixed point have energy norm at most $3\sqrt{D(p_Q)}$, and trace norm at most $2t_0\sqrt{D(p_Q)}$ by subtracting the bubble. Thus after $j$ steps on refinement $j$ the error relative to the exact lift for $e_j$ is bounded by twice (A) with $\|F\|_\partial\le2LMt_0\sqrt{D(p_Q)}$, plus $2^{1-j}\sqrt{D(p_Q)}$.

For the change of density we use

$$
             \|v\|_{4,\partial}\le100C^2(\|v\|_2+\sqrt{D(v)}).
$$

Here is an elementary verification. On the flat unit square,
$\|v\|_{2l}^l\le\|v\|_l^l+l\|v\|_{2l-2}^{l-1}\|\nabla v\|_2$
for $l=2,3$. Bound $|v|^l$ by its average along the horizontal line plus the integral of the absolute horizontal derivative, multiply by the corresponding vertical bound, integrate and use Cauchy–Schwarz. The two estimates successively bound $\|v\|_4,\|v\|_6$ by $4(\|v\|_2+\|\nabla v\|_2)$. Reflect each reference triangle in its hypotenuse to use these estimates. On the triangle the divergence theorem with $|v|^4(x)(x-z)$ as above bounds the fourth power of its edge norm, summed over edges, by $30(\|v\|_4^4+\|v\|_6^3\|\nabla v\|_2)$. Conversion by the chart constants, summation and density give the claimed bound.

Let $b_Q^{(j)}$ be the exact lift for $e_j$. Subtracting the lift equations, testing by $z=b_Q^{(j)}-b_Q$ and using coercivity gives

$$
 \tfrac12 D(z)
 \le \|e_j-e\|_\partial \|b_Q\|_{4,\partial}\|z\|_{4,\partial}.
$$

The last factor is at most $100C^2(1+r_0)\sqrt{D(z)}$, and the middle one is bounded by the same trace estimate using $\sqrt{D(b_Q)}\le3\sqrt{D(p_Q)}$ and $\|b_Q\|_2\le\|p_Q\|_2+2r_0\sqrt{D(p_Q)}$. Thus the lifts converge with energy error $O(2^{-j/2})$, and the displayed matrix converges entrywise at this rate by the same pairing estimates. All these limits may equivalently be taken as the first approximant plus the series of successive differences. Finite stages use only prescribed polynomial spaces, integrals of piecewise continuous functions on triangles or edges and finite linear systems. The tests on limits are exact real conditions.

### Metric representatives and repetitions

The complete boundary data are the pairs $(h,w)$ obtained above, modulo isometries of the hyperbolic halves carrying one boundary function to the other. These are precisely the conformal equivalence classes with boundary arclength fixed. At length one the actual maximizing metrics are

$$
                        \psi^2 h,\qquad \psi>0\ \text{smooth},
                    \qquad \psi|_\partial=w .
$$

Such extensions always exist by extending the logarithm in a collar and cutting it off smoothly in the interior. All have the same normalized spectrum by conformal invariance of the energy and preservation of boundary arclength. Conversely uniformization and rescaling produce this description for every smooth maximizer. For actual isometry classes compare $\psi$ throughout the surface under the same isometries. Indeed any isometry of the resulting metrics is conformal or anticonformal, so induces a hyperbolic isometry by uniqueness of uniformization. Arbitrary lengths are obtained by constant rescaling.

The comparison of boundary data uses a finite list even across different levels. Hyperbolic isometries of the halves extend by reflection to isometries of the doubles. Keep those double isometries carrying the designated half to the other designated half, allowing orientation reversal. For each such $A$ the boundary test is

$$
                   \int_\partial (e_1-e_2\circ A)^2\,ds_{h_1}=0 .
$$

It is a limit using the boundary $L^2$ approximations above, since pullback is isometric on these spaces.

For completeness, develop the triangles of each double in the hyperbolic plane along a spanning tree of the triangle adjacency graph. This gives compact fundamental regions with side pairing generators of the two deck groups. Take interior root points and bounds $D_i$ on the region diameters, for instance the number of triangles times the largest edge length. A lift of a candidate isometry may send the first root into the second region. Hence it conjugates each first side generator to a deck transformation moving the second root by at most $2D_1+2D_2$. To bound word lengths, join that root to its translate by a path in the ball of radius $2D_1+2D_2+1$, transverse to edges and avoiding vertices. The number of distinct lifted triangles met is at most the area of the ball enlarged by $D_2$, divided by the least triangle area of the second triangulation. Removing loops in this adjacency path gives the same bound, rounded up, for the necessary word lengths in side pairings.

For each assignment of generator images solve the simultaneous conjugation equations in the hyperboloid isometry group preserving the chosen sheet. There is at most one solution per assignment, since a map centralizing a cocompact hyperbolic surface group fixes at least three distinct points at infinity from the axes of hyperbolic elements. Inclusion of the conjugated group in the second is equality by equality of covolumes. This specifies the finite comparison list. The designated halves can be checked by following their finitely many boundary geodesic segments and one interior point, using neighboring translates of the second region as needed. Indeed after the root condition the first region maps into a ball of radius $D_1+D_2$ about the second root, and the same enlarged-ball argument bounds the necessary translates.
