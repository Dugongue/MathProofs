# A single Kobayashi zero class and logarithmic general type

*Research note. Independent verification is pending. The analytic inputs include recent preprints.*

## 1. Result

**Theorem A.** Let $V$ be a positive-dimensional irreducible complex quasi-projective variety. Suppose that at some point $x\in V$ the Kobayashi pseudodistance satisfies

$$
d_V(x,y)>0\qquad(y\ne x).
$$

Then $V$ is of log general type. More generally, it suffices that $x$ be isolated in its zero class, for the ordinary topology.

In particular every irreducible pseudo-Kobayashi hyperbolic quasi-projective variety of positive dimension is of log general type. This gives the forward implication from pseudo-Kobayashi hyperbolicity in the logarithmic Lang comparison, formulated for instance in [Deng, Introduction](https://doi.org/10.4171/JEMS/1152). An irreducible variety failing logarithmic general type has, through **each** point, a compact connected set of more than one point on which its pseudodistance vanishes. Such sets need not be given as images of entire curves by this argument.

Here log general type for irreducible $V$ means that on a smooth projective compactification $X$ of a resolution $U\to V$, with reduced simple normal crossings boundary $D=X\setminus U$, the line bundle $K_X+D$ is big. In particular we keep the exceptional divisors lying over $V$ inside $U$.

The argument adapts the compact volume comparison of [Qin and Tian, version 2, Sections 3–4](https://arxiv.org/pdf/2611.41453v2), abbreviated QT, and uses [Li, Sun, Wang and Zhou, version 3](https://arxiv.org/pdf/2611.30833v3), abbreviated LSWZ. Two changes matter. An extremizing disk may hit the divisor on its boundary. We construct variations by flowing logarithmic vector fields so all varied open disks still omit the divisor. For the passage from volume comparison to bigness we regularize a determinant on the logarithmic tangent bundle while keeping the elliptic operators on the ordinary tangent bundle.

**Theorem B.** Let $X$ be a connected compact Kähler manifold of dimension $n>0$, let $D$ be a reduced simple normal crossings divisor and put $U=X\setminus D$. Fix a Kähler metric $h$ on $X$ and write

$$
M(x)=\sup_{f:\mathbb D\to U,\ f(0)=x}|f'(0)|_h^2
$$

for holomorphic disks, with $|v|_h^2=-i h(v,\bar v)$ for the Kähler form $h$. Let $\Omega$ be the open set of points of $U$ where $M$ is locally bounded. Then

$$
\operatorname{vol}(K_X+D)\ \ge\
\left(\frac{n+1}{2\pi}\right)^n
\int_{\Omega}\frac{h^n}{M^n}.
\tag{1}
$$

In particular a bound for disks over just one open ball suffices for bigness. The function $M$ is positive and lower semicontinuous. To see the latter, shrink any test disk slightly so it is defined past the closed disk. Vary its center by small holomorphic perturbations in graph coordinates as in QT Lemma 3.4. The perturbed closed disks remain in $U$, and the derivatives converge to that of the shrunken disk. Let the shrinking factor increase to one.

### Deduction of Theorem A

Choose a small relatively compact coordinate neighborhood $W$ of $x$ in $V$, realized as a closed analytic subset in a bounded coordinate ball locally, with compact frontier avoiding the zero class. The distance from $x$ to this frontier has a positive minimum. Here we use continuity of the Kobayashi pseudodistance, or the local upper bound tending to zero, which follows also by lifting nearby points to a proper resolution and passing to a convergent subsequence there. Thus all disks centered sufficiently near $x$ stay in $W$ over a fixed smaller parameter disk, by distance decrease and the first exit test. Bounded coordinate functions give a uniform derivative bound. Restrict the centers to a still smaller ball in the smooth locus where the resolution is an isomorphism. Disks in $U$ compose to disks in $V$, so the required local bound holds for $h$ in this ball. Apply (1).

For the connected-set assertion take $y\ne x$ with $d_V(x,y)=0$ and a relatively compact neighborhood of $x$ with $y$ outside its closure. Chains of disks of total length tending to zero give continuous paths by joining the marked parameters by Poincaré geodesics. Stop each at its first exit. A subsequential Hausdorff limit of these compact connected images contains $x$, meets the frontier and lies in the zero class by continuity. The same conclusion follows directly by taking paths of vanishing length to the frontier if the distance to it has infimum zero.

## 2. The logarithmic volume comparison

Write $E=T_X(-\log D)$, with natural holomorphic map $\rho:E\to T_X$. In adapted coordinates a local frame maps to $w_j\partial_{w_j}$ in boundary directions and $\partial_{w_j}$ in the others. In particular $\det E=(K_X+D)^{-1}$. For a smooth Hermitian metric $\beta$ on $E$ put

$$
R_\beta=-i\partial\bar\partial\log\det\beta.
$$

This is a smooth real form on $X$, with class $2\pi c_1(E)$. For forms on $X$, $\rho^*$ below means evaluation on the images of vectors in $E$. On $U$ we identify $E$ with $T_U$ via $\rho$.

**Lemma 1.** If $\rho^*R_\beta\ge-\beta$, then at $x\in\Omega$ we have

$$
\frac{\det\beta}{\det(\rho^*h)}(x)
\ \ge\ \left(\frac{n+1}{M(x)}\right)^n .
\tag{2}
$$

Here and below ratios of determinants of Hermitian forms on the same bundle are scalar functions.

### 2.1. Maximizing disks

Fix $x\in\Omega$ and $\Lambda>M(x)$. Work only with holomorphic disks $f:\mathbb D\to U$ centered at $x$ of finite $h$-area. Let $\mu=f^*h$, let $G$ be the negative disk Green kernel $(2\pi)^{-1}\log|(z-w)/(1-z\bar w)|$ and put

$$
A_h(f)=\mu(\mathbb D),\qquad
Q(f)=-2\iint G(z,w)\,d\mu(z)d\mu(w),\qquad A=A_h+Q.
$$

Use the QT functionals

$$
q(f)=-(n+1)\log(1-|f'(0)|_h^2/\Lambda),\qquad
P(f)=\frac1{2\pi}\int_{\mathbb D}\log|z|^{-2} f^*R_\beta,
\qquad F_\delta=q+P-\delta A
$$

for $\delta>0$. Denote the supremum of $F_\delta$ by $b(\delta)$.

We detail why the maximizer argument of QT Lemma 3.6(ii), Step 1, works on this disk class. All regularity and area estimates there use the smooth compact target $(X,h)$. We have $Q<\infty$ by QT (3.63) and its preceding finite-area estimate. Since $M$ is bounded in a neighborhood of $x$, reparametrization by disk automorphisms bounds speed there relative to the Poincaré metric. The first exit test gives a fixed smaller disk about zero on which $|f'|_h$ is uniformly bounded, exactly the input of QT (3.66). Since $R_\beta$ is smooth on $X$, the Green kernel lower bound in QT (3.67) gives

$$
|P(f)|\le C+C\sqrt{Q(f)}.
$$

Indeed outside the smaller disk the logarithmic weight is bounded by a constant times $1-|z|^2$, whose $\mu$-integral is bounded by $C\sqrt Q$. Hence $b(\delta)$ is finite and a maximizing sequence has bounded $A_h$ and $Q$ for fixed $\delta$.

The Green energy bound implies uniform smallness of the areas on sufficiently small balls about any interior parameter, since the infimum of $-G$ on pairs of points of such a ball tends to infinity as its radius tends to zero. By the small-area estimate QT (3.22) and compactness of $X$, there is a locally smoothly convergent subsequence. The limit $g$ still has image in $U$. Indeed it is centered at $x\in U$ and Hurwitz applied to local defining equations of $D$ excludes an intersection. Fatou gives lower semicontinuity of $A$, and $P$ converges by the area bound and decay of the weight at the perimeter. This proves maximality of $g$.

For $g_r(z)=g(rz)$, domain monotonicity gives $Q(g_r)\le Q(g)$. The changes of $P$ and $q$ under shrinking are $O_g(1-r)$ by QT (3.54), since $R_\beta$ is bounded in $h$. Thus

$$
0\le A_h(g)-A_h(g_r)\le A(g)-A(g_r)=O_{g,\delta}(1-r).
$$

QT Lemmas 3.3 and 3.4 give continuity on the closed disk, boundary trace of class $W^{1,2}$, and $g\in W^{1,4}$ as a map to $X$. At this stage boundary values in $D$ are allowed.

### 2.2. Variations preserving omission

There is a holomorphic frame $B=(B_1,\ldots,B_n)$ of $g^*E$ in $W^{1,4}$ on the disk, continuous up to the boundary and $\beta$-unitary there. To justify this use the [graph neighborhood theorem of Forstnerič](https://doi.org/10.4310/AJM.2007.v11.n1.a11), also stated in LSWZ Theorem 5.1. The pullback of $E$ by the second projection is topologically trivial on a neighborhood of the graph over the closed disk. Indeed a continuous frame on that contractible graph extends as continuous sections near it and remains a frame after shrinking. Take a Stein graph neighborhood inside this neighborhood. Oka–Grauert gives a holomorphic frame $A_1,\dots,A_n$ on it. Evaluating along $g$ gives an initial $W^{1,4}$ frame. Apply the matrix factorization in the proof of LSWZ Theorem 5.5 after Step 1. Its input is precisely the uniformly positive $W^{1,4}$ Gram matrix of an initial holomorphic frame, as also used in QT Lemma 3.4. Write $B=A C(z)$ along the graph, with $C$ a holomorphic $W^{1,4}$ matrix continuous on the closed disk.

For each fixed $z$, the fields $\rho A_j(z,\cdot)$ have local holomorphic flows preserving every local branch of $D$. Starting at $g(z)$ compose these flows in order, with respective complex times the entries of $zC(z)t$ for $t$ near zero in $\mathbf C^n$. Compactness of the graph gives a common neighborhood of zero for all these times. Denote the resulting maps by $g_t$. They are jointly holomorphic in interior parameters $(z,t)$, depend $C^2$ on $t$ in $W^{1,4}$ by the chain rule, and have fixed center. Each open disk remains in $U$ by invertibility and preservation of the divisor. The first variations are

$$
V_j(z)=\left.\partial_{t_j}g_t(z)\right|_{t=0}=z\,\rho B_j(z),
\qquad
\left.\partial_{t_j}g_t'(0)\right|_{t=0}=\rho B_j(0).
\tag{3}
$$

### 2.3. Cost of the variations

Let $L=\sum_j\partial_{t_j}\partial_{\bar t_j}$ evaluated at zero. We need

$$
L A(g_t)\le C(1+A(g))
\tag{4}
$$

with $C$ independent of $g,\delta$. For $Q$, LSWZ Proposition 4.4 and its $W^{1,4}$ case as applied in QT (3.76) give

$$
LQ(g_t)\le 2 A_h(g)\sum_j\max_{|z|=1}|V_j(z)|_h^2 .
$$

The right side is bounded by $C A_h(g)$, since $\rho$ has bounded operator norm from $\beta$ to $h$ and $B$ is boundary-unitary. The functional is $C^2$ here, also directly from the $C^2$ dependence of $g_t^*h$ in $L^2$ and square integrability of the Green kernel.

For $A_h$ we record the bundle modification of QT Lemma 3.5. With $m_j=|B_j|_\beta^2$ define

$$
Z_j=\frac{2B_j}{1+m_j},\qquad
\psi=\sum_j\log(1+m_j)-\tfrac12\log\det(B^*\beta B)-n\log 2 .
$$

By Hadamard's inequality and $1+m\ge2\sqrt m$ we have $\psi\ge0$, with zero boundary values. The Chern connection of $(E,\beta)$ gives

$$
\partial_z\partial_{\bar z}\log(1+m_j)
\ge \frac{|\nabla_z B_j|_\beta^2}{(1+m_j)^2}
       -C|g'|_h^2,\qquad
|\Delta\log\det(B^*\beta B)|\le C|g'|_h^2 .
$$

Indeed the mixed derivative of $m_j$ is the squared covariant derivative minus the curvature evaluated on $g',\bar g', B_j,\bar B_j$, and the first derivative satisfies Cauchy–Schwarz. Compactness bounds the curvature in the two metrics. Thus $|Z_j|_\beta\le1$ and $\sum|\nabla Z_j|^2\le C_1\Delta\psi+C_2|g'|_h^2$ by differentiation. All Laplacians here are integrable since $g,B_j\in W^{1,4}$ and the frame is invertible up to the boundary. The integral of $\Delta\psi$ is nonpositive by the circular mean formula for a nonnegative function with zero boundary values. Consequently

$$
\sum_j\int_{\mathbb D}|\nabla Z_j|^2\,d\lambda\le C A_h(g).
$$

Differentiating area in the $j$-th parameter gives the integral of $i\partial\bar\partial|V_j|_h^2$ on the disk, by closedness of $h$. Equivalently it is the integral along $(z,B_j(z))$ of the smooth form $i\partial\bar\partial\Phi$ on $\mathbb D\times E$, where $\Phi(z,v)=|z|^2|\rho v|_h^2$. Replace the graph of $B_j$ by that of $Z_j$ in this last integral. The integrals agree by Stokes since the two graphs have the same boundary values. This works in $W^{1,4}$ by approximation, or by interpolating the two sections linearly with fixed boundary as in QT (3.51). The latter graph need not be holomorphic. On the unit bundle the smooth form is bounded in the horizontal and vertical splitting, giving the bound $C\int_{\mathbb D}(1+|g'|_h^2+|\nabla Z_j|^2)\,d\lambda$. This proves (4).

### 2.4. Comparison at the center

Put $W=\log(\det\beta/\det(\rho^*h))(x)$. The boundary value of $\log\det(B^*\beta B)$ is zero and its $i\partial\bar\partial$ is $-g^*R_\beta$. The disk Green formula therefore gives

$$
\log\det((\rho B(0))^*h(x)(\rho B(0)))=P(g)-W.
$$

Also $L P(g_t)\ge -n$. Indeed closedness of $R_\beta$ gives the same pullback variation formula used for $h$, now with the logarithmic Green weight. Since $V_j(0)=0$, the result is the normalized boundary average of $\sum_j(-i)R_\beta(V_j,\bar V_j)$, bounded below by $-n$ by (3) and $\rho^*R_\beta\ge-\beta$. As in QT (3.57), pairing with the logarithmic weight is justified by $C^2$ dependence of the pulled-back forms in $L^2$.

In $h(x)$-orthonormal coordinates the complex Hessian of $v\mapsto-(n+1)\log(1-|v|^2/\Lambda)$ at $g'(0)$ has determinant $((n+1)/\Lambda)^n e^{q(g)}$. Apply the trace-determinant inequality to its pullback under the derivative in (3). Maximality and (4) give, with $s_\delta=\delta A(g)$,

$$
\frac{n(n+1)}{\Lambda}
\exp\left(\frac{b(\delta)+s_\delta-W}{n}\right)
\le Lq(g_t)\le n+C(\delta+s_\delta).
$$

Multiplying by $e^{-s_\delta/n}$ shows $b(\delta)$ is uniformly bounded above for $0<\delta\le1$. It increases to a finite limit as $\delta$ decreases to zero, and it is nonnegative by testing the constant disk. Since $s_\delta/2\le b(\delta/2)-b(\delta)$, we get $s_\delta\to0$. Letting $\delta\downarrow0$ and then $\Lambda\downarrow M(x)$ proves (2).

## 3. Transferring the determinant bound

The disk comparison uses the bundle $E$. The duality argument of QT Lemma 4.1 employs strictly elliptic operators. Replacing the tangent bundle by $E$ in these operators directly would cause degeneracy at the boundary.

Choose an arbitrary smooth Hermitian metric $\beta_0$ on $E$ such that

$$
w=\frac{\det(\rho^*h)}{\det\beta_0}<1
$$

everywhere. Put $\theta=-R_{\beta_0}$, representing $2\pi c_1(K_X+D)$, and $\mathcal H u=i\partial\bar\partial u$. For each smooth Hermitian metric $G$ on $T_X$ solve

$$
L_G u_G=b_G,\qquad
L_G=1-\operatorname{tr}_G\mathcal H,\qquad
b_G=\log(G^n/h^n)+\operatorname{tr}_G\theta-n.
\tag{5}
$$

These are ordinary uniformly elliptic equations on the compact manifold for each fixed $G$. Set $H=\theta+\mathcal H u_G$ and let

$$
B=G\exp(G^{-1}H-I).
$$

It is a smooth positive metric, $H\le B$ by the scalar exponential inequality, and $B^n=e^{u_G}h^n$ by (5). Therefore $\rho^*B$ is semipositive with determinant $w e^{u_G}\det\beta_0$. Since $w<1$ strictly, compactness allows us to choose $\varepsilon>0$ depending on $G$ so that

$$
\det(\rho^*B+\varepsilon\beta_0)< e^{u_G}\det\beta_0
$$

everywhere. Multiply $\rho^*B+\varepsilon\beta_0$ by the smooth scalar greater than one making this a determinant equality, and call the resulting metric $\beta$. Now

$$
-R_\beta=\theta+\mathcal H u_G=H,\qquad
\rho^*H\le\beta.
$$

This preserves the curvature identity exactly, including on the divisor. Lemma 1 gives for **every** $G$ the bound

$$
e^{u_G}\ge w\left(\frac{n+1}{M}\right)^n\quad\text{on }\Omega.
\tag{6}
$$

## 4. A positive current with controlled determinant

We include the duality step to make clear why (6) on an open set suffices. This is the proof of QT Lemma 4.1(i) with background form $\theta$ and the lower bound (6). Assume $\Omega\ne\varnothing$, since otherwise (1) is immediate.

Write $dV=h^n$ and, for smooth $\eta\ge0$, set

$$
p(\eta)=\inf_G\int_X u_G\eta\,dV.
$$

Say $(G,m)$ represents $\eta$ when $m$ is smooth positive and $L_G^*m=\eta$ for the formal adjoint in $dV$. For every fixed $G$ and every nonzero smooth $\eta\ge0$ there is a unique such $m$. Indeed the Gauduchon density for $G$ makes the adjoint of $1-\operatorname{tr}_G\mathcal H$ have zeroth-order term one. Invertibility and strict positivity of the inverse on nonzero nonnegative functions follow by elliptic theory and the strong maximum principle, and changing densities preserves positivity. See QT (4.3)–(4.7).

If $(G,m)$ and $(G',m')$ represent $\xi,\eta$, then their sum is represented by

$$
\widetilde m=m+m',\qquad
\widetilde G^{-1}=(mG^{-1}+m'G'^{-1})/\widetilde m .
$$

This follows by linearity in the inverse metric under the integral. Convexity of $-\log\det$ yields $\widetilde m b_{\widetilde G}\le m b_G+m'b_{G'}$. Hence $p$ is subadditive on the nonnegative cone by (5). The reverse inequality and positive homogeneity are immediate. More generally whenever $(G,m)$ represents a possibly signed $\xi$, with $\eta\ge0$ and $\xi+\eta\ge0$, the same computation gives

$$
p(\xi+\eta)\le\int_X b_G m\,dV+p(\eta).
\tag{7}
$$

Take a nonzero smooth nonnegative bump $\chi$ compactly supported in $\Omega$. By (6), $p(\chi)>-\infty$. For $G=h$, a positive representative for $\chi$ minus a sufficiently small positive multiple of that for $1$ remains positive, representing $\chi-c$ for some $c>0$. Apply (7) with $\eta=c$ to get $p(1)>-\infty$. Additivity and the upper bound from $u_h$ now give uniform two-sided bounds on $p(\eta)$ for $0\le\eta\le1$. Thus $p$ extends by linearity to a distribution $\phi$ of order zero.

For arbitrary $G$ and $m>0$ take $\xi=L_G^*m$ and a large positive constant $\eta$ in (7). It follows that $L_G\phi\le b_G$ distributionally. Equivalently

$$
\operatorname{tr}_G R\ge\phi+n-\log(G^n/h^n),
\qquad R=\theta+\mathcal H\phi.
$$

Substitute $\epsilon G$, multiply by $\epsilon$ and let $\epsilon\downarrow0$ to obtain nonnegative trace against every positive metric. This implies $R\ge0$ and gives $\phi$ a quasi-plurisubharmonic representative by taking local potentials of $\theta$. On $\Omega$, (6) tested against nonnegative bumps implies $e^\phi\ge w((n+1)/M)^n$ almost everywhere.

Taking absolutely continuous parts in the displayed trace inequality and using a countable dense family of positive matrices in local charts gives the pointwise inequality for every positive matrix at almost every point, as in QT (4.15). In particular use $G=R_{\rm ac}+\epsilon h$ there. Its trace against $R_{\rm ac}$ is at most $n$, so letting $\epsilon$ decrease to zero gives

$$
(R_{\rm ac})^n\ge e^\phi h^n .
$$

By [Boucksom's volume theorem](https://arxiv.org/abs/math/0201031) applied to $R/(2\pi)$, we have

$$
\operatorname{vol}(K_X+D)\ge
\left(\frac{n+1}{2\pi}\right)^n
\int_\Omega w\,\frac{h^n}{M^n}.
$$

Finally, for any fixed smooth positive metric $\beta_*$ on $E$ take $\beta_0=\rho^*h+\tau\beta_*$, $\tau>0$. Then $w<1$ everywhere and $w\uparrow1$ on $U$ as $\tau\downarrow0$. Monotone convergence proves (1). $\square$

## 5. Consequences and scope

If $V$ is Kobayashi hyperbolic, every positive-dimensional irreducible subvariety is of log general type by restriction. The same conclusion holds for subvarieties meeting the complement of a pseudo-hyperbolic exceptional set in the sense of distance separation. More generally, a connected smooth quasi-projective variety of positive dimension admitting a holomorphic map into a Kobayashi hyperbolic complex manifold with injective differential at one point is of log general type. Indeed the image of a small neighborhood has a uniform local disk bound, and the injective differential transfers it back to a smaller neighborhood. The proof does not identify the existence of a nonconstant entire map from the mere vanishing of distances.

The behavior at the divisor is essential. The smooth affine examples in *An affine hyperbolic hypersurface whose completion adds one point and admits no holomorphic realization* have incomplete Kobayashi distance and admit only constant maps to complete hyperbolic spaces. The comparison here requires neither metric completeness nor a hyperbolic embedding.
