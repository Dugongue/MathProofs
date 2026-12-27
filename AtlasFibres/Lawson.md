# The constrained Willmore energy near a Lawson conformal class

ProofAtlas 431 asks for absolute Willmore minimization by the Lawson surface in each genus $g>1$. [Heller and Heller, Theorem 1.1](https://arxiv.org/abs/2612.20883) address all sufficiently large genera. We give a local result in conformal moduli for **each** genus. The competitors in those classes are arbitrary smooth immersions. We do not settle the comparison across all classes in the remaining genera.

Use [Kusner and Wang, Theorems 1.2 and 4.7 and §4.2](https://arxiv.org/abs/2611.26238) as inputs. For the Lawson minimal embedding $f=\xi_{g,1}:\Sigma\to S^3$ with metric $\gamma$, the first positive eigenvalue is two, its eigenspace is spanned by the coordinates, and the Willmore Hessian on normal fields is nonnegative with kernel exactly the normal parts of ambient conformal motions. We also use the rigidity in their §4.2 that a spherical first-eigenfunction minimal isometric immersion of this metric is congruent to $f$. For background on the fixed-class problem and its exceptional directions see [Kuwert and Schätzle](https://arxiv.org/abs/1009.6168).

## Statement

Let $\mathcal T$ be the real trace-free divergence-free symmetric two-tensors on $(\Sigma,\gamma)$, identified with the real parts of holomorphic quadratic differentials. Use the $L^2(\gamma)$ inner product. The second fundamental form $I\!I$ is such a tensor by minimality and Codazzi. Let $Q$ be its normalized rotation, given by multiplying its holomorphic differential by $i$ and normalizing. In particular $Q:I\!I=0$ pointwise. Set $U=\mathcal T\cap Q^\perp$.

Use local marked conformal classes represented by

$$
g_T=\gamma+T,\qquad T=a+bQ,\quad a\in U,\quad b\in\mathbb R .
$$

Let $B(T)$ be the infimum of $W=\int(1+|H|^2)\,dA$ over smooth immersions into the unit three-sphere conformal to $g_T$, with mean curvature the average trace. Write $A=\operatorname{area}_\gamma(\Sigma)$.

**Theorem.** For small $T$ there are constants depending on the fixed surface such that

$$
c(|a|^2+|b|)\le B(T)-A\le C(|a|^2+|b|),\qquad c>0 .
$$

Moreover for fixed $(a,b)$,

$$
\lim_{t\downarrow0}\frac{B(ta+t^2 bQ)-A}{t^2}
=\inf\{\mathcal E(v,a): L(v)=a,\ P(v,a)=b\}. \tag{1}
$$

The right side is specified below using fields along the original embedding. In particular the coefficient on the exceptional axis can be obtained by an extremal quotient of two quadratic forms.

## Two differential constraints

All unmarked traces, contractions and integrals below use $\gamma$. For a field $v$ tangent to $S^3$ along $f$ put

$$
D(v)_{ij}=\partial_i f\cdot\partial_j v+\partial_j f\cdot\partial_i v,\qquad
\ell(v)=\tfrac12\operatorname{tr}D(v),\qquad
L(v)=D(v)-\ell(v)\gamma.
$$

For $v=df(Y)+u\nu$ in a chosen unit normal, $L(v)=\mathcal C Y-2uI\!I$ with $\mathcal C Y$ the trace-free Lie derivative of the metric. The range of $\mathcal C$ is the orthogonal complement of $\mathcal T$ by ellipticity and the adjoint divergence equation. Its kernel is zero for $g>1$. This splitting also gives the local metric slice above, by applying the implicit function theorem to conformal scaling and pullback of the slice metrics by diffeomorphisms near the identity. One can take the diffeomorphism in $C^{k+1,\alpha}$, scale and output metric in $C^{k,\alpha}$ for $k\ge2$, since only smooth finite-dimensional metrics are pulled back.

For ambient maps or fields write $dv^2$ for the tensor $\partial_i v\cdot\partial_j v$. The possible first-order slice coordinates of immersions fill $U$. Indeed the orthogonal projection of $-2uI\!I$ to $\mathcal T$ has annihilator exactly $\mathbb RQ$. A holomorphic differential orthogonal pointwise to the differential of $I\!I$ has purely imaginary quotient off its isolated zeros and thus constant quotient. The remaining trace-free part is canceled uniquely by $\mathcal C Y$. In particular each smooth normal deformation can be reparametrized into the slice with precisely this tangential derivative.

If $F=f+w$ is conformal to $g_T$, write $dF^2=\rho g_T$. Taking trace and pairing with $Q$ give the exact identities

$$
\rho=1+\ell(w)+\tfrac12|dw|^2,\qquad
b=\int Q:dw^2-\int(\rho-1) Q:T. \tag{2}
$$

Indeed $\int Q:D(w)=0$ even for ambient $w$, since its radial part contributes only trace. Thus $|b|\le C(\|w\|_{H^1}^2+|T|\|w\|_{H^1})$ for small $w$. At second order the constraint becomes

$$
P(v,a)=\int Q:dv^2-\int\ell(v)Q:a .
$$

## Quadratic energy

Let $J_T=dA_{g_T}/dA_\gamma$, $C_T=J_T g_T^{-1}$ in a $\gamma$-orthonormal frame, and use the nonpositive Laplacian. The area of $F$ equals $\tfrac12\int C_T:dF^2$. Since $C_T=1-T+\tfrac14|T|^2_{\rm point}\,1+O(|T|^3)$ by the two-dimensional trace-free identity, the area minus $A$ to second order is

$$
E_0(w,T)=\tfrac12\int |dw|^2-\int |w|^2-\tfrac12\int T:D(w)+\tfrac14\int |T|^2 .
$$

Here $\int df:dw=2\int f\cdot w=-\int |w|^2$, and the error is $O((|T|+\|w\|_{H^1})^3)$. Use the exact mean curvature equation

$$
\operatorname{div}(C_T dF)+2\rho J_T F=2\rho J_T H_F
$$

with spherical mean curvature vector $H_F$. Define

$$
R(v,a)=\Delta v-\operatorname{div}(a\,df)+2v+2\ell(v) f,\qquad
\mathcal E(v,a)=E_0(v,a)+\tfrac14\int |R(v,a)|^2 .
$$

Take $H^2$ tangent fields along $f$ in (1). For smooth fields with $L(v)=a$, the reparametrized variations just described show that $\mathcal E$ is half the Willmore Hessian on the normal part. By elliptic regularity for $\mathcal C$ one can approximate in $H^2$ by smooth fields with the same constraint, first approximating $u$ and correcting its projection by finitely many fixed smooth functions. The identity extends by continuity. Nonnegativity and the kernel assertion persist in $H^2$, since a zero of the nonnegative form annihilates its polarization and the normal Hessian is fourth-order elliptic, hence has smooth weak kernel.

## Lower bounds without a graphical hypothesis

Consider $T_j\to0$ and competing immersions of energy at most $A+o(1)$. By Möbius invariance balance them so $\int F_j=0$. This is the usual center-of-mass argument, since the pushforward of the reference area is nonatomic and the averaged conformal translations extend on the boundary of the parameter ball by the identity up to sign. Rayleigh gives $\tfrac12\int|dF_j|^2\ge A$. Comparison to the area using $C_{T_j}\to1$ shows equality in the limit and $\int |H_{F_j}|^2dA_{F_j}\to0$. Compactness in $L^2$ and the spectral gap above the first eigenspace give strong $H^1$ convergence along a subsequence to a spherical eigenmap. It is conformal by passage to the limit in the metric equation, and $|dF_\infty|^2=2$ by the eigenvalue equation and unit length. Thus it is an isometric minimal immersion. By the rigidity input, after choosing ambient orthogonal transformations minimizing distance to $f$ in $L^2$, we have $w_j=F_j-f\to0$ in $H^1$ and

$$
\int w_j=0,\qquad \int w_j\cdot Kf=0\quad(K^t=-K).
$$

In fact $w_j\to0$ uniformly. Otherwise pass to offending points tending to $x$. On a sufficiently small fixed coordinate disk about $x$ the areas are uniformly small by strong convergence, and the integral of squared Euclidean mean curvature is small since it equals spherical bending plus area. On some concentric circle between half and full radius the maps converge uniformly to $f$ along a subsequence by slicing and one-dimensional Sobolev embedding. The offending images stay a fixed distance from this boundary. For an immersed disk and an interior image point at distance greater than $r$ from the boundary image, the area in its $r$-ball divided by $r^2$ plus the integral there of squared Euclidean mean curvature is bounded below by a positive absolute constant. Indeed center there and integrate tangential divergence of $(\max(|y|,\varepsilon)^{-2}-r^{-2})_+y$. The inner term tends to at least $2\pi$, the outer subtraction is twice the area ratio, and the positive annular term $2\int |y^\perp|^2/|y|^4$ absorbs the mean curvature pairing by Young's inequality. The inner pairing tends to zero for each smooth disk. Taking fixed $r$ and then a sufficiently small disk gives the contradiction.

We detail the rescaling argument. Suppose $t_j\downarrow0$, $\|w_j\|_{H^1}+|T_j|=O(t_j)$ and $W(F_j)-A\le O(t_j^2)$. Pass to $w_j/t_j\rightharpoonup v$ in $H^1$ and $T_j/t_j\to a$. The metric equation, unit length and (2) give $v\perp f$, $L(v)=a\in U$. The area expansion gives $\int |H_{F_j}|^2dA_{F_j}=O(t_j^2)$. Since $\rho_j J_{T_j}\to1$ in $L^1$, the scaled mean curvature equation gives

$$
R(v,a)\in L^2,\qquad
\tfrac14\int |R(v,a)|^2\le
\liminf_j t_j^{-2}\int |H_{F_j}|^2dA_{F_j}.
$$

Indeed test against arbitrary smooth fields and apply weighted Cauchy–Schwarz along a subsequence realizing the lower limit. In the left side of the equation the scaled density difference tends distributionally to $\ell(v)$ by (2), and the quadratic remainder divided by $t_j$ tends to zero in $L^1$. Thus $v\in H^2$ by the Laplacian equation.

There is no loss in the scaled first derivatives. Put $z_j=w_j-t_jv$. Then $\|z_j\|_2=o(t_j)$ and $\|z_j\|_\infty=o(1)$ by the uniform convergence and $H^2$ embedding. The bound $\rho_j\le C(1+|dw_j|^2)$ gives $\int\rho_j J_{T_j}|z_j|^2=o(t_j^2)$. Subtract the equation for $f$ from the mean curvature equation and test by $z_j$. The mean curvature term is $o(t_j^2)$ by weighted Cauchy–Schwarz. The zeroth order difference paired with $z_j$ is also $o(t_j^2)$ by (2), using the uniform bound for the term in $|dw_j|^2$. In the divergence term the part $(C_{T_j}-1)df/t_j$ converges smoothly and $dz_j/t_j$ is weakly zero. The same weak convergence treats $dv$. Thus $\int |dz_j|^2=o(t_j^2)$. We have proved

$$
\frac{b_j}{t_j^2}\to P(v,a),\qquad
\liminf_j\frac{W(F_j)-A}{t_j^2}\ge\mathcal E(v,a).
$$

In particular for some $c>0$, near the Lawson class every balanced competing map aligned as above satisfies

$$
W(F)-A\ge c(\|F-f\|_{H^1}^2+|T|^2)
$$

when $W(F)$ is sufficiently close to $A$. Otherwise rescale a violating sequence by $t_j=\|w_j\|_{H^1}+|T_j|$. The limit has $\|v\|_{H^1}+|a|=1$ and zero Hessian. Its normal part is induced by a conformal motion, whose full ambient field has trace-free metric derivative zero. Subtracting this motion leaves a tangential field with $\mathcal C Y=a$, hence $a=0$ and $Y=0$. The ambient field has form $Kf+c_0-(c_0\cdot f)f$. Balance kills $c_0$ since $\int(1-f\otimes f)$ is positive definite, and alignment kills $Kf$. This contradiction proves coercivity. Energies uniformly below $A$ are excluded near the class already by Rayleigh and metric comparison. Equation (2) now gives the claimed lower bound on $B$.

## Realization and the sharp limit

On the kernel $L(v)=0$ the form $P(v,0)$ takes both signs. Choose a small patch where $Q$ is nonzero, a coordinate $x$ with $Q(dx,dx)>0$ there (raising indices), and a nonzero smooth cutoff $\chi$ supported inside. Use normal components $u_k=\chi\sin(kx)$, corrected by bounded linear combinations of the fixed smooth projection controls to make the slice derivative zero. Solve for the tangential fields $Y_k$. Their $H^1$ norms are bounded by ellipticity since the corrected $u_k$ are bounded in $L^2$. Thus for $v_k=df(Y_k)+u_k\nu$, using the corrected $u_k$, the limit of $P(v_k,0)/k^2$ is $\tfrac12\int\chi^2 Q(dx,dx)>0$. All lower derivative terms vanish after division, and the oscillatory integral tends to zero by integration by parts. Use the negative direction of $Q$ for the other sign. Fix two smooth kernel fields $v_+,v_-$ giving these signs.

For any $a$ take a smooth field with $L(v)=a$. Adding multiples of $v_+$ or $v_-$ reaches arbitrarily large values of $P(v,a)$ in both directions. Thus the constraint in (1) is feasible. At any feasible $v$, arbitrarily small kernel variations give values strictly above and below $b$. If the derivative on the kernel is nonzero this follows at first order, and otherwise use the two signs. One can choose smooth fields on either side arbitrarily close to $v$ in $H^2$ by the density argument above.

Join these two nearby smooth fields by a linear segment. For each field on the segment take its normal graph variation of size $t$ by the spherical exponential map and reparametrize into the slice. The first derivative is exactly the prescribed field by uniqueness of the tangential correction. Use the finite smooth normal projection controls and the implicit function theorem to adjust the $U$ coordinate exactly to $ta$. These adjustments are $O(t^2)$ in their coefficients because the first-order condition already holds. All statements are uniform on the compact segment, using a sufficiently high regularity slice. By (2) the $Q$ coordinate divided by $t^2$ converges uniformly along the segment to $P(\cdot,a)$. The intermediate value theorem therefore gives the exact target $t^2 b$. The energy coefficient is uniformly $\mathcal E(\cdot,a)+o(1)$ by smooth variation. Shrinking the segment toward $v$ proves the upper limit in (1). This also gives a uniform upper bound near zero by taking $t=(|a_{\rm target}|^2+|b_{\rm target}|)^{1/2}$ and covering the compact set of normalized targets by finitely many neighborhoods. Indeed strict bracketing persists locally by shifting the segment by a fixed linear right inverse for the first-order $U$ coordinate applied to the change in $a$.

For the lower limit take competitors within $o(t^2)$ of the infimum. The upper bound and coercivity give precisely the size assumptions of the rescaling argument, which yields a feasible limiting field and the matching lower bound. This proves (1). In particular on the two exceptional rays the coefficients are $\inf \mathcal E(v,0)/|P(v,0)|$ over $L(v)=0$ with the indicated sign of $P$.

This argument uses a different neighborhood for each genus and gives no comparison outside it. The global question for all genera requires an additional argument excluding lower energies far from the Lawson conformal class.
