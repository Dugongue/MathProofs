# A signed trajectory criterion for two-dimensional inviscid Oldroyd–B

Use the normalization of [Cheng, Luo, Yang and Yuan, equations (1.1)–(1.2)](https://arxiv.org/pdf/2410.09340) on $\mathbb R^2$. Put $D_t=\partial_t+u\cdot\nabla$, $D=\operatorname{sym}\nabla u$, $\Omega=\operatorname{skew}\nabla u$, with $(\nabla u)_{ij}=\partial_j u_i$. The system has stress diffusion and no velocity viscosity,
$$
 D_t u+\nabla P=\operatorname{div}\tau,\quad \operatorname{div}u=0,\qquad
 D_t\tau=\Delta\tau-a\tau+D+\Omega\tau-\tau\Omega+b(D\tau+\tau D),
$$
with $a\ge0$, $|b|\le1$, symmetric stress, and smooth initial data in every Sobolev space of nonnegative integer order. The following is a partial result. The unrestricted smooth global question remains open here.

Write $h=\operatorname{tr}\tau/2$, $S=\tau-hI$, $\omega=\partial_1u_2-\partial_2u_1$, and
$$
 C=(SD-DS)_{12},\qquad
 S=\begin{pmatrix}x&y\\y&-x\end{pmatrix},\quad
 D=\begin{pmatrix}A&B\\B&-A\end{pmatrix},\quad C=2(xB-yA).
$$
For a smooth solution on $[0,T)$ with $T<\infty$, let $X(t,z)$ be its particle flow from $z$. Define
$$
 J(t)=\sup_z\left|\int_0^t C(s,X(s,z))\,ds\right|.
$$

**Theorem.** Smooth continuation past $T$ is equivalent to the two scalar conditions
$$
 \sup_{t<T}\|h(t)\|_2^2+\int_0^T\|\nabla h\|_2^2\,dt<\infty,\qquad
 \int_0^T J(t)\,dt<\infty . \tag{1}
$$
For $b=0$ the first is automatic. In that case arbitrary-size data are global if the velocity and traceless stress are rotationally equivariant. The initial trace can be arbitrary. More generally the second condition is automatic under the first if $C=0$ or $\|C(t)\|_\infty\le k(t)(1+\|\omega(t)\|_\infty)$ with $k\in L^1(0,T)$.

## Low norms from the trace alone

The trace equation is $D_t h=\Delta h-ah+bD : \tau$. Since $\tau^2=2h\tau-(\det\tau)I$, the energy identity is
$$
 \tfrac12\partial_t(\|u\|_2^2+\|\tau\|_2^2)+\|\nabla\tau\|_2^2+a\|\tau\|_2^2
 =4b\int h D : \tau
 =2\partial_t\|h\|_2^2+4\|\nabla h\|_2^2+4a\|h\|_2^2 .
$$
The linear coupling cancels and the rotational term is orthogonal to $\tau$. Thus the first condition gives bounded energy and integrable stress dissipation, with no sign requirement on the stress.

Let $F=1+\|\nabla u\|_2^2+\|\nabla\tau\|_2^2$, $M=1+\|\nabla\tau\|_2^2$, $Z=\|\Delta\tau\|_2^2$. We write $K$ for finite constants which can change from line to line. Testing against the negative Laplacians gives
$$
 F'+Z\le K F(M+\|\tau\|_\infty^2).
$$
Indeed the Euler term vanishes by two-dimensional enstrophy cancellation, the linear coupling cancels, stress transport costs at most $K\|\nabla u\|_2\|\nabla\tau\|_4^2\le K\|\nabla u\|_2\|\nabla\tau\|_2\sqrt Z$, and the bilinear stress source costs at most $K\|\nabla u\|_2\|\tau\|_\infty\sqrt Z$.

Splitting the Fourier integral at radii $1$ and $(1+Z/M)^{1/2}$ and applying Cauchy–Schwarz with weights $1,|\xi|^2,|\xi|^4$ gives
$$
 \|\tau\|_\infty^2\le K M[1+\log(1+Z/M)].
$$
Here the low frequencies use bounded energy. Split the logarithm from above by $\log F+\log(1+Z/(FM))$. The latter is at most $K_\epsilon+\epsilon Z/(FM)$. After division of the energy inequality by $F$ and absorption,
$$
 (\log F)'+ Z/(2F)\le K M(1+\log F).
$$
Since $M$ is integrable, $F$ is bounded and $Z$ integrable. In particular $\tau$ is bounded in $L^2_t H^2$.

## Removing all but one signed forcing

Take $\mathcal R=\Delta^{-1}\operatorname{curl}\operatorname{div}$ on tensors and $\Gamma=\omega-\mathcal R\tau$. For symmetric tensors with traceless entries $(x,y)$ the operator gives $P_1 y-P_2 x$, where
$$
 P_1=(\partial_{11}-\partial_{22})\Delta^{-1},\quad
 P_2=2\partial_{12}\Delta^{-1},\qquad
 2B=P_1\omega,\quad -2A=P_2\omega.
$$
In particular $\mathcal RD=\omega/2$. With $Q_*=\Omega\tau-\tau\Omega+b(D\tau+\tau D)$ one has
$$
 D_t\Gamma=a\mathcal R\tau-\omega/2-\mathcal R Q_*+
 \mathcal R(u\cdot\nabla\tau)-u\cdot\nabla\mathcal R\tau. \tag{2}
$$

First fix any finite $p>2$. The last two terms belong to $L^1_t L^p$ by Hölder with $2p,2p$, Sobolev embedding from $H^1$ and the $L^2_t H^2$ estimate. The stress source after projection has $L^p$ norm at most $K_p\|\tau\|_\infty\|\omega\|_p$ by Calderón–Zygmund and Biot–Savart. Since $\|\omega\|_p\le\|\Gamma\|_p+K_p\|\tau\|_p$, transport and Gronwall give uniform $\|\omega\|_p$. Thus $u$ is uniformly bounded too.

The right side of $\partial_t\tau-\Delta\tau=-u\cdot\nabla\tau-a\tau+D+Q_*$ is now in $L^2_t L^p$. The heat kernel from $L^p$ to $L^\infty$ costs $K_p t^{-1/p}$, square integrable in time near zero. This yields uniform bounds for $\tau,\mathcal R\tau$ in $L^\infty$, applying the same heat estimate to the projected source. In fact for any $0<\alpha<1-2/p$ the corresponding $C^\alpha$ bounds hold by the additional factor $t^{-\alpha/2}$. A derivative instead costs $t^{-1/2}$ extra, integrable with $t^{-1/p}$, so $\nabla\tau\in L^2_t L^\infty$ by time convolution.

Write the last two terms as $\sum_j[\mathcal R,u_j]\partial_j\tau$. For a second-order Riesz operator $P$ and $\alpha>2/p$,
$$
 \|[P,f]v\|_\infty\le K([f]_{C^\alpha}\|v\|_p+\|f\|_\infty\|v\|_2).
$$
Indeed the local kernel is bounded after subtraction by $K[f]_{C^\alpha}|z|^{\alpha-2}$, in $L^{p'}$ locally, and the far kernel is square integrable. A scalar identity part cancels. Choose $p>4$ and $2/p<\alpha<1-2/p$. The estimate applies to $u$ by Morrey's inequality and to $\partial_j\tau$ as the second argument in $L^2_t(L^p\cap L^2)$.

The traceless entries of $Q_*$ are $(-y\omega+2bhA,x\omega+2bhB)$. Moving $x,y,h$ outside the singular integrals by the same estimate gives
$$
 \mathcal R Q_*=C+bh\omega+E,\qquad E\in L^\infty_t L^\infty .
$$
Consequently
$$
 D_t\Gamma=-(1/2+bh)\Gamma-C+G,\qquad G\in L^1_t L^\infty .
$$
Integration along the **same** particle for the whole time interval gives
$$
 \|\Gamma(t)\|_\infty\le K+J(t)+K\int_0^t\|\Gamma(s)\|_\infty\,ds .
$$
Thus (1) gives integrability of $\|\omega\|_\infty$ by Gronwall applied to the time integral. The stated alternative bound with $k$ gives even uniform boundedness by the ordinary integral inequality.

## Continuation and rotational data

For integer $s\ge4$, put $Y=e+\|(u,\tau)\|_{H^s}^2$. Differentiating and using divergence-free transport gives
$$
 Y'\le K_s(1+\|\nabla u\|_\infty+\|\nabla\tau\|_\infty+\|\tau\|_\infty^2)Y.
$$
In the term with all derivatives on $\nabla u$ in $Q_*$, integrate one derivative onto the stress factors and absorb the highest stress derivative by diffusion. Every remaining differentiated quadratic term after transport cancellation is bounded by the tame product estimate on $\nabla u,\nabla\tau$ through order $s-1$, obtained by Hölder and Gagliardo–Nirenberg interpolation. The dyadic Biot–Savart estimate gives $\|\nabla u\|_\infty\le K_s(1+\|\omega\|_\infty)\log Y$. Indeed low modes use the energy, each middle shell costs $K\|\omega\|_\infty$, and shells above level $N$ cost $K_s 2^{-(s-2)N}\sqrt Y$ in sum. Take $N$ of order $\log Y$. Gronwall for $\log Y$ and local Sobolev well-posedness now give continuation. The same energy estimate with Sobolev embedding gives the local lifespan bound for smooth approximations, and the difference estimate one derivative lower gives uniqueness. Necessity of (1) is immediate for a smooth extension.

When $b=0$, the trace satisfies a homogeneous damped transport-diffusion equation, and its gradient in the velocity equation is absorbed into pressure. The equations for $u,S$ are independent of $h$. Suppose initially $u(Rz)=Ru(z)$ and $S(Rz)=RS(z)R^t$ for all proper planar rotations. These identities persist by uniqueness. Divergence freedom and smoothness at zero force $u=V(r)e_\theta$. Then
$$
 V(r)/r=r^{-2}\int_0^r s\omega(s)\,ds,\qquad V'=\omega-V/r .
$$
Hence $\|D\|_\infty\le K\|\omega\|_\infty$ with no logarithmic loss. The alternative condition holds by the uniform stress bound. This excludes every finite smooth lifespan in this class.

For general data, the finite-$p$ bounds alone do not control the signed accumulation in (1). For nonzero $b$ the trace energy is an additional unresolved requirement.
