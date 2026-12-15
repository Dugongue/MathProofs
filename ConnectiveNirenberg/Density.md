# Curvature limits with prescribed measurements

Use the unit round sphere, normalized area $d\sigma$ and $\Delta=\operatorname{div}\nabla$. A smooth real function is **realizable** if it is the Gaussian curvature of some $e^{2u}g_0$. For $w=e^{-u}>0$ this curvature is
$$
 H(w)=w^2+w\Delta w-|\nabla w|^2 .
$$
Call $p$ a **flat critical point** of $K$ here if $\nabla K(p)=0$ and $\Delta K(p)=0$. This allows a nonzero trace-free Hessian.

## 1. Statements

**Positive data.** For smooth $K>0$ the following conditions are equivalent.

1. $K$ belongs to the $C^2$ closure of realizable functions.
2. $K$ is realizable or has a flat critical point.
3. $K$ belongs to the $C^\infty$ closure of $\{H(w): w>0\text{ a spherical polynomial}\}$.

In item 3 the polynomial assertion for a realizable target by itself follows by smooth approximation of its factor. The exceptional case admits the stronger interpolation below. The necessity argument uses balanced compactness from [Balance](Balance.md). For the properness background see M. T. Anderson, [The Nirenberg problem of prescribed Gauss curvature on the 2-sphere](https://www.math.stonybrook.edu/~anderson/nirenbfinal.pdf), Theorem 1.1. We give the boundary calculation because the asymptotic coefficients also govern the interpolation.

**Prescribed measurements.** Fix finitely many smooth test functions and finitely many distinct points with prescribed finite jet orders. We require all approximants to share the integrals against those tests and those jets with $K$.

* For every smooth $K$ with $\max K\ge0$ there are positive polynomial factors whose curvatures meet the measurements exactly and converge to $K$ in $C^{1,\alpha}$ for every $0<\alpha<1$ simultaneously. If $\max K<0$ even uniform approximation is impossible.
* If $K$ has a flat critical point $p$ with $K(p)>0$, one can obtain $C^2$ convergence with all the measurements. One can obtain $C^\infty$ convergence if no derivative of positive order is required at $p$. There is no sign restriction elsewhere.
* If $\max K=0$ at a flat critical point $p$, the same $C^2$ conclusion holds. The $C^\infty$ conclusion holds with all jet measurements away from $p$.

In particular the approximants can match through successively more harmonic degrees. There is no common degree bound on the positive polynomials. At a positive critical point the construction has area measures concentrating at that point. A fixed positive lower bound on the factors would preclude this behavior.

## 2. A three-dimensional obstruction near a constant

Choose stereographic coordinates $x$ with $p$ at zero, and use $z$ in the domain of the Möbius map $F_{p,d}$ defined by $x=dz$, $0<d<1$. The first harmonic coordinates and area measure there are
$$
 Y_0=\frac{1-|z|^2}{1+|z|^2},\qquad
 Y_i=\frac{2z_i}{1+|z|^2}\ (i=1,2),\qquad
 d\sigma=\frac{dz}{\pi(1+|z|^2)^2}.
$$
Write $P$ for orthogonal projection to their span, extended by integration to $L^{3/2}$. A curvature $c+q$ in the $z$ coordinates with $c>0$ constant is sought using exponent $-\frac12\log c+v$. Set
$$
 R(v,q)=c(1-\Delta v)-(c+q)e^{2v}.
$$
For small $\|q\|_{3/2}$ solve
$$
 (I-P)R(v,q)=0,\qquad \int Y e^{2v}\,d\sigma=0 .
$$
At zero the derivative in $v$ is
$$
 h\longmapsto\left(-c(I-P)(\Delta+2)h,\ 2\int Yh\,d\sigma\right).
$$
This is an isomorphism from $W^{2,3/2}$ to $(I-P)L^{3/2}\times\mathbb R^3$ by elliptic solvability and the three-dimensional kernel of $\Delta+2$. Since $W^{2,3/2}$ embeds in $C^0$, the implicit function theorem gives a unique small smooth branch in these Banach spaces, with $\|v\|_{W^{2,3/2}}=O(\|q\|_{3/2})$. The constants are uniform for $c$ in a compact positive interval.

Define $D(q)=-\int Y R(v(q),q)\,d\sigma$. Local solvability in this balanced chart is exactly $D(q)=0$. Since the term linear in $v$ pairs to zero,
$$
 D(q)=\int Y q\,d\sigma+O(\|q\|_{3/2}^2). \tag{1}
$$
The derivative of the error in direction $h$ is $O(\|q\|_{3/2}\|h\|_{3/2})$ by bounded second derivatives. For smooth inputs elliptic regularity gives smooth exponents. Continuous families of smooth inputs in all smooth norms give continuous families of smooth solutions by the same equation and bootstrapping. A solution in $z$ pulls back by $F_{p,d}^{-1}$ to a metric realizing the desired curvature in $x$.

## 3. The boundary coefficients

In expressions using $x$ or $dz$ as a point, regard $K$ as its stereographic representative. Put $c=K(0)>0$, $q(z)=K(dz)-c$, $L=\log(1/d)$ and $g=\nabla_x K(0)$. The estimates below are uniform over compact families of $C^2$ inputs and frames with $c$ bounded below by a positive constant.
$$
 \begin{aligned}
 \|q\|_{3/2}&=O(d|g|+d^{4/3}),\\
 \int Y_i q\,d\sigma&=\tfrac12 d g_i+o(d^2) \quad (i=1,2),\\
 \int Y_0 q\,d\sigma&=-2\Delta K(p)d^2 L+o(d^2L).
 \end{aligned} \tag{2}
$$
Here $\Delta K(p)$ uses the round metric. For the first estimate bound $|q|$ by $C(d|g||z|+d^2|z|^2)$ up to radius $1/d$ and by a constant beyond. For the horizontal terms use $\int Y_i z_j\,d\sigma=\delta_{ij}/2$ by radial integration. After subtracting the linear term and dividing by $d^2$, the integrands are dominated by $C|Y_i||z|^2$, which is integrable. The quadratic Taylor term has zero pairing by parity. Uniformity follows by the common modulus of continuity of second derivatives.

Write $\bar K_p(r)$ for the circular mean at stereographic radius $r$. The radial term equals
$$
 2d^2\int_0^\infty
 \frac{r(d^2-r^2)}{(d^2+r^2)^3}\,(\bar K_p(r)-c)\,dr . \tag{3}
$$
The mean difference is $\Delta K(p)r^2+o(r^2)$ since the round metric is $4|dx|^2/(1+|x|^2)^2$. Inserting the quadratic part cut off at $r=1$ gives the third line of (2) with error $O(d^2)$ for that part. Indeed for $r\ge d$ the kernel inside the integral is $-r^{-3}+O(d^2r^{-5})$, and the portion $r\le d$ costs $O(d^2)$ after the outside factor. The remainder contributes $o(d^2L)$ by splitting at a small fixed radius. For bounded $C^3$ inputs the whole error is $O(d^2)$.

**Necessity for positive data.** Suppose realizable $K_j$ converge in $C^2$ to $K>0$. Balance the area measures by Möbius maps. After rotations the maps may be taken as $F_{p_j,d_j}$ with $0<d_j\le1$ by the rotation-dilation-rotation decomposition. By the balanced compactness result in [Balance](Balance.md), the pulled-back exponents are uniformly bounded. Passing to a subsequence we may take the frames converging and $d_j$ converging. If the limiting scale is positive, elliptic compactness gives a realization of $K$ upon undoing the limit map.

If $d_j\to0$, the pulled-back curvatures converge in every finite $L^r$ to $K(p)$, where $p=\lim p_j$. The exponent equation and the uniform bound give subsequential convergence in $C^0$, then in $W^{2,3/2}$, to a balanced constant-curvature exponent. Such an exponent is constant. Indeed for its factor $w$ and $A=\nabla^2w-\tfrac12(\Delta w)g_0$, direct differentiation gives
$$
 \operatorname{div}(w^{-1} A)=\frac{\nabla H(w)}{2w^2}.
$$
Testing against $\nabla w$ gives $\int w^{-1}|A|^2=0$, so $A=0$. Taking the divergence implies $\Delta w+2w$ is constant, hence $w$ is affine in $Y$. If the linear part is nonzero, $w^{-2}$ has a nonzero first moment by pairing opposite hemispheres in its direction, contrary to balance.

The sequence therefore enters the chart of Section 2 with $c_j=K_j(p_j)$, and its defects vanish. Equations (1) and (2), first divided by $d_j$ horizontally and then by $d_j^2\log(1/d_j)$ radially, force $\nabla K(p)=0$ and $\Delta K(p)=0$. This proves the necessary alternative.

**A further condition at a fixed saddle.** Suppose the input is the same smooth $K$ along a sequence of zeros of the defect in this chart, $p_j\to p$, $d_j\to0$ and the Hessian at $p$ is nonsingular. Then
$$
 \int_0^\infty \frac{\bar K_p(r)-K(p)}{r^3}\,dr=0 . \tag{4}
$$
Indeed (1) and (2) first give $g_j=O(d_j)$, then $g_j=o(d_j)$ by reinserting this bound. Invertibility gives $\operatorname{dist}(p_j,p)=o(d_j)$. Thus $\Delta K(p_j)\log(1/d_j)\to0$. In (3) subtract the quadratic part cut off at one. Its contribution after division by $d_j^2$ tends to zero. The remainders are uniformly $O(r^3)$ at zero and bounded at infinity, so dominated convergence applies using the kernel bound $r^{-3}$. The defect error is $o(d_j^2)$ by (1). The limit gives (4), with absolute convergence since $\Delta K(p)=0$. This is an obstruction to such a concentrating sequence for a fixed input. It need not persist under smooth perturbations of that input.

## 4. Cancelling the obstruction while fixing measurements

Suppose $K(p)=c>0$ and $g=0$. The smooth functions defining the integral measurements may be taken linearly independent by discarding redundant tests. There are smooth functions supported outside a small fixed neighborhood of $p$ and away from all jet nodes whose measurement vectors form a basis for the integral data. Indeed the test evaluation vectors span after excluding those finitely many points, by continuity and independence. Choose independent evaluations and replace them by averages against sufficiently narrow smooth bumps. Thus any perturbation can be corrected to have zero integral data by adding a fixed linear combination of these remote bumps, with coefficients bounded by a constant times the original perturbation's $L^1$ norm.

Work in a disk about $p$ containing no other jet node. For each $d$ use three functions $B_{0,d},B_{1,d},B_{2,d}$ in that disk as specified below, followed by the remote corrections. The corrected functions are denoted $\widetilde B_{i,d}$. Seek curvatures
$$
 K_{d,a}=K+\sum_{i=0}^2 a_i\widetilde B_{i,d}
$$
with bounded real parameters $a_i$. We always have $K_{d,a}(p)=c$. Write $q_a(z)=K_{d,a}(dz)-c$, and use the normalized defect
$$
 \mathcal D_d(a)=
 \left(\frac{D_0(q_a)}{d^2L},\frac{D_1(q_a)}{d^2},\frac{D_2(q_a)}{d^2}\right).
$$
Choose a radial smooth nonnegative cutoff $\chi$ supported in $1<|z|<2$ and positive on some open subannulus. Put $\gamma_i=\int\chi Y_i^2\,d\sigma>0$.

**First construction, convergence below two derivatives.** Use
$$
 B_{0,d}(x)=d^2L\,\chi(x/d)Y_0(x/d),\qquad
 B_{i,d}(x)=d^2\chi(x/d)Y_i(x/d)\quad(i=1,2).
$$
The local moment matrix in the normalized defect is diagonal with entries $\gamma_i$. The remote coefficients are $O(d^4L)$. All these perturbations tend to zero in every $C^{1,\alpha}$ for $\alpha<1$ since their norms are $O_\alpha(d^{1-\alpha}L)$. They vanish near all jet nodes.

**Second construction, two derivatives with all jets.** Assume also $\Delta K(p)=0$. Keep the horizontal functions and replace $B_{0,d}$ by
$$
 |x|^2\eta(x)\zeta(|x|/d)
$$
where $\eta$ is a fixed radial smooth cutoff in the disk equal to one near zero, and $\zeta$ is smooth, zero up to one and one from two onwards. This correction is bounded in $C^2$ independently of $d$ and vanishes near zero for every $d$. Its horizontal moments vanish by symmetry. Equation (3) gives vertical moment $-2d^2L+O(d^2)$ since the inner cutoff changes the integral by only $O(d^2)$.

**Third construction, all derivatives away from a prescribed jet at the center.** Again assume $\Delta K(p)=0$ and allow at most the value of $K$ to be prescribed at $p$. Use
$$
 B_{0,d}(x)=|x|^2\eta(x),\qquad B_{i,d}(x)=d x_i\eta(x)\quad(i=1,2).
$$
These functions are bounded in every fixed smooth norm. The local vertical coefficient again tends to $-2$ after normalization. The horizontal functions have zero vertical pairing and normalized horizontal matrix tending to $\tfrac12 I$ by dominated convergence.

Here are the remaining estimates common to these constructions. Remote corrections have bounded coefficients, and their pullbacks lie in $|z|\ge c_0/d$ for some fixed $c_0>0$. This set has area $O(d^2)$, and there $|Y_i|=O(d)$ for $i=1,2$. Thus remote contributions vanish after the indicated normalizations. The pullbacks of all the perturbations have $L^{3/2}$ norm $O(d^{4/3})$. This follows from the support estimate for the remote terms, directly for the annular terms of size $O(d^2L)$, and from the first estimate of (2) for fixed smooth amplitudes vanishing quadratically or linear amplitudes multiplied by $d$. The same bound holds for $q_a$ uniformly on bounded parameter sets. Both the nonlinear error of (1) and its first parameter derivatives are therefore $O(d^{8/3})$.

Consequently on every bounded ball the maps $\mathcal D_d$ converge in $C^1$ to affine maps with invertible diagonal linear part. In the first construction the constant term is $(-2\Delta K(p),0,0)$, and in the last two it is zero. Each limiting zero has a nearby zero $a(d)$ of $\mathcal D_d$ for all small $d$, with invertible derivative there. For instance, subtract the normalized defect multiplied by the inverse limiting linear part from the parameter vector. On a fixed small ball about the limiting zero this is a contraction into that ball for small $d$.

In the first construction $a(d)$ stays bounded and in the other two it tends to zero. We obtain smooth realizable curvatures with exactly the claimed convergence and measurements. In original coordinates the normalized area measures of their metrics are the pushforwards of $c^{-1}e^{2v}d\sigma$ by $F_{p,d}$. Here normalization means division by the round area $4\pi$. Since $v\to0$ uniformly, these measures converge weakly to $c^{-1}\delta_p$.

## 5. Polynomial factors with exact constraints

The solution at each sufficiently small fixed $d$ belongs to a family whose output measurements vary freely. Let $\mathcal M$ collect the independent integral measurements and the jet coordinates actually prescribed. They are independent as functionals on smooth functions. One first prescribes jets by cutoff Taylor polynomials and then corrects the integrals by the remote bumps. Thus there is a linear right inverse $S$ taking measurement vectors to smooth functions.

Replace the input $K$ by $K+Sy$ for small measurement vectors $y$, holding $d$ and the three corrected perturbation functions fixed. Keep the reference constant $c$ fixed in Section 2, absorbing the entire change into $q$. The finite-dimensional implicit function theorem at $a(d)$ solves the defect equation for $a=a(d,y)$ near $y=0$. Consequently we have a continuous family of positive smooth factors $w_y$ with
$$
 \mathcal M(H(w_y))=\mathcal M(K)+y.
$$
Continuity holds in all smooth norms at this fixed $d$ by the elliptic equation. If $\mathcal M$ is empty we just use $w_0$.

Choose a small closed ball about zero on which all factors and curvatures are as close as desired to those at zero in any prescribed finite list of smooth norms. On this compact family the harmonic projections $W_y=\Pi_J w_y$ converge uniformly in those norms and in any higher fixed smooth norm as $J\to\infty$, by Sobolev estimates for harmonic tails. In particular the polynomials remain positive and the measurement errors converge uniformly to zero. The continuous map
$$
 y\longmapsto y-\mathcal M(H(W_y))+\mathcal M(K)
$$
takes the ball into itself for large $J$. Its Brouwer fixed point gives the required measurements exactly. By shrinking the ball and then increasing $J$ at each successive scale we can keep every required approximation error vanishing, including the change in the area density in $L^1$. For all smooth norms use a diagonal sequence. For simultaneous $C^{1,\alpha}$ convergence it suffices to make this extra error small in $C^2$.

## 6. Zero maximum and the conclusions

Suppose $\max K=0$ at $p$. Then $K=O(|x|^2)$ in the centered chart. Choose a disk centered at $(3r,0)$ of radius $r$ for $r$ small, disjoint from all jet nodes. Use a scaled cutoff to replace $K$ there by the constant $r^2$ on the half disk, leaving $K$ unchanged outside the disk. The error is $O_\alpha(r^{1-\alpha})$ in $C^{1,\alpha}$ by Taylor's formula and scaling. The remote integral correction costs $O(r^4)$ in every fixed smooth norm. If $\Delta K(p)=0$ then the Hessian vanishes by semidefiniteness at a maximum. In this case replace by $r^3$ instead, obtaining $O(r)$ error in $C^2$ and remote cost $O(r^5)$. The new positive plateau has a flat critical point in its interior. Sections 4 and 5, applied separately to each modified target with arbitrarily small additional error, give the asserted approximations to the original input. For $C^\infty$ convergence at a flat maximum with all jet nodes away from $p$, simply add a small positive constant times a fixed cutoff equal to one near $p$ and repair the integrals remotely. This leaves the gradient and Laplacian at $p$ unchanged.

Every input with positive maximum has a positive critical point. Conversely the normalization $\int H(e^{-u})e^{2u}\,d\sigma=1$ excludes uniform approximation of strictly negative functions. This proves the measurement statements. Together with the necessity in Section 3 and ordinary smooth polynomial approximation of a smooth positive realizing factor, it proves the positive-data equivalence.

The closure descriptions do not decide whether a particular limit on the exceptional set is itself realized. A sequence of positive polynomial factors may approach zero at the concentration point. The polynomial degrees used in the interpolation can depend on the requested accuracy and on the measurements.
