# Frequency escape for differences with identical backscattering

ProofAtlas 424 concerns smooth real compactly supported potentials in three dimensions. For a different restriction involving angular derivatives see [Rakesh and Uhlmann](https://arxiv.org/abs/1307.0877). Here we derive a necessary condition for any failure of uniqueness. In particular the condition gives a uniqueness test with no smallness assumption on the potentials. It leaves the unrestricted problem open.

## Statement

Let $p=q_1-q_2$ and suppose the backscattering amplitudes agree in every direction at every positive energy. For any unit $\theta$, put

$$
f_t(x)=e^{t\theta\cdot x}p(x),\qquad
F_t(\xi)=\int f_t(x)e^{i\xi\cdot x}\,dx,\qquad
\xi=\sigma\theta+\eta,\quad\eta\perp\theta.
$$

**Theorem.** For every fixed $A>0$ set

$$
W_t=\left\{\xi:|\eta|\le A|t+i\sigma|\sqrt{\log(t)/t}\right\}.
$$

For every $m>0$, uniformly in $\theta$ as $t\to\infty$,

$$
\|\mathbf 1_{W_t}F_t\|_2\le C_m t^{-m}\|F_t\|_2,\qquad
\sup_{W_t}|F_t|\le C_m t^{-m}\|f_t\|_1. \tag{1}
$$

If both potentials are Gevrey of order $s>1$, meaning derivatives of order $j$ are bounded by $C^{j+1}(j!)^s$, one may instead take

$$
W_t=\{\xi:|\eta|\le a|t+i\sigma|\,t^{-(s-1)/(2s-1)}\}
$$

for a sufficiently small fixed $a>0$ depending on the potentials.

Consequently if $p\ne0$, writing $\nabla_\perp$ for the two transverse derivatives, one necessarily has

$$
\inf_{\theta}\frac{\|e^{t\theta\cdot x}\nabla_\perp p\|_2}
{\sqrt{t\log t}\,\|e^{t\theta\cdot x}p\|_2}\longrightarrow\infty . \tag{2}
$$

Indeed the complement of the window has $|\eta|\ge A\sqrt{t\log t}$ and $A$ is arbitrary. In the Gevrey case the ratio with $t^{s/(2s-1)}$ replacing $\sqrt{t\log t}$ has positive lower limit. In particular even a subsequence of directions and tilts violating these bounds suffices for uniqueness. Also, for every fixed smooth compactly supported $\phi$, Fourier inversion and (1) on the ball of radius $\sqrt{t\log t}$ give

$$
\left|\int \phi f_t\right|\le C_{\phi,m}t^{-m}\|f_t\|_1
$$

by rapid decay outside the ball. Taking $\phi=1$ near the support forces both signs to have asymptotically equal tilted mass to every algebraic order.

## Continued data

Use the operator $-\Delta+q$ and the outgoing free kernel $G_k(h)=e^{ik|h|}/(4\pi|h|)$. With incident wave $e^{ik\beta\cdot x}$ let $u_j=(1+G_k q_j)^{-1}e^{ik\beta\cdot x}$ on a ball containing both supports, using convolution. Equality of backscattering gives $\int p\,u_1u_2=0$. Indeed the far-field expression pairs $q_j u_j$ with the incident exponential up to a common factor. Substitute $u_2+G_k q_2u_2$ for the exponential in the first pairing and $u_1+G_k q_1u_1$ in the second. Symmetry cancels the two cross terms.

For real unit $\beta$ this identity continues meromorphically in $k$ by analytic Fredholm theory. On the ball the kernels are analytic Hilbert–Schmidt families with inverses for large positive imaginary $k$ by the small kernel norm. At each regular nonzero $k$ the identity continues in $\beta$ to the connected complex quadric $\beta\cdot\beta=1$, since the real sphere is a maximal totally real submanifold there. Dot products in that equation are bilinear.

Write $w=t+i\sigma$, $z=w\theta+i\eta$, and $\lambda=\tfrac12\sqrt{w^2-|\eta|^2}$ with positive real part. Take $k=i\lambda$ and $\beta=-z/(2\lambda)$. We use windows $|\eta|\le B_t |w|$ with $B_t=o(1)$. Then

$$
|2\operatorname{Re}\lambda-t|\le C t B_t^2.
$$

Indeed the binomial expansion after the leading term involves $|\eta|^{2j}w^{1-2j}$. The absolute real part of $w^{1-2j}$ is bounded by $(2j-1)t|w|^{-2j}$ by the sine multiple-angle inequality. Thus the free kernel has small absolute integral and the chosen $k$ is regular. Write $u_j=e^{z\cdot x/2}v_j$. We obtain the simultaneous identities

$$
\int f_t(x)e^{i\xi\cdot x}v_1(x)v_2(x)\,dx=0. \tag{3}
$$

## Uniform amplitude estimate

For either potential $q$ put $P=-\Delta-z\cdot\nabla$. Its conjugated outgoing inverse $K$ acts by integrating against $e^{-\lambda|h|+z\cdot h/2}/(4\pi |h|)$ at $x+h$. We have $(1+Kq)v=1$. We show on a fixed neighborhood of the supports, for each fixed integer $r\ge0$,

$$
\|v-1\|_{C^r}\le C_r/t . \tag{4}
$$

We allow $B_t=2A\sqrt{\log(t)/t}$ or $B_t=2a t^{-(s-1)/(2s-1)}$ respectively.

First, on bounded sets for compactly supported smooth $g$ in a fixed ball,

$$
\|(1+Kq)^{-1}K g\|_{C^r}
\le C_r\exp(C t B_t^2)\|g\|_{C^r}.
$$

In each term of the Neumann expansion the linear exponents telescope to the displacement from initial to final point. Along a path of total length $L$, the real exponent is bounded by $-\operatorname{Re}\lambda L+(t/2)\min(L,D)$, where $D$ bounds the endpoint distance. For $L\le4D$ this gives the claimed exponential factor, and for $L>4D$ it gives at most $-t L/4$ for large $t$. To sum the short paths with $j$ kernels one may insert $e^{b(4D-L)}\ge1$ with fixed large $b$, since $\int e^{-b|h|}/(4\pi|h|)\,dh=b^{-2}$. Spatial derivatives at fixed increments hit only $q$ and $g$, costing a polynomial in $j$ and constants depending on $r$ in addition to $\max(1,\|q\|_\infty)^j$. These bounds justify the expansion and estimate. If the endpoint support also satisfies $\theta\cdot(y-x)\le-c<0$, the same estimate improves to $C_r e^{-ct/2}\|g\|_{C^r}$ by retaining all of the free radial decay.

To absorb the exponential factor define

$$
H g(x)=w^{-1}\int_0^\infty g(x+u\theta)\,du,\qquad
D_0=\Delta+i\eta\cdot\nabla-q,\qquad h_j=H(D_0H)^{j-1}q .
$$

All these iterations are supported in the backward half-cylinder from the support ball. Since $-w\partial_\theta H=1$ as operators, the approximate solution $1-\sum_{j=1}^n h_j$ has residual $(D_0H)^n q$ under $P+q$. Cut off only the sum, by a smooth function of $\theta\cdot x$ equal to one on the neighborhood and vanishing far upstream, so the transition is a fixed positive distance upstream of the entire neighborhood. Call the result $v_*$. All terms now needed lie in a fixed bounded region. The residual $g=(P+q)v_*$ is the cutoff times the old residual plus commutator terms supported in that transition. Since $v_*-1$ is compactly supported, $KP(v_*-1)=v_*-1$ by the fundamental solution identity. Hence $v-v_*=-(1+Kq)^{-1}K g$.

In the smooth case, for fixed $n,r$ one has

$$
\|(D_0H)^n q\|_{C^r}\le C_{r,n}(|w|^{-1}+B_t)^n
$$

on the region used, directly by differentiating the finite integrals at fixed increments. In particular the sum of $h_j$ has norm $O_{r,n}(|w|^{-1})$ even with two extra derivatives. The commutator terms are bounded since their coefficients cost at most $O(|w|)$, and their contribution is exponentially small by the upstream estimate. Since $\exp(C t B_t^2)$ grows only polynomially, choosing $n$ sufficiently large proves (4).

For the Gevrey case let $\delta=1/(2s-1)$. The bound used instead, for $n\ge1$, is

$$
\|(D_0H)^n q\|_{C^r}
\le C_r\left[C\left(\frac{n^{2s-1}}{|w|}+
                  \frac{|\eta| n^{s-1}}{|w|}\right)\right]^n . \tag{5}
$$

Here $C$ is independent of $r$. To see this, expand into words with $l$ first-order terms from $i\eta\cdot\nabla$ and the remaining terms Laplacians or multipliers. The $n$ integrations are over nonnegative increments whose sum is bounded by a fixed constant whenever the last differentiated potential is nonzero. Their volume is bounded by $C^n/n!$. At most $2n-l+r$ derivatives fall on at most $n+1$ translated potentials. For $m$ derivatives assigned with counts $m_i$ the number of assignments is bounded by $m!/\prod m_i!$ even with the nested products. Multiplying by $\prod (m_i!)^s$ costs at most $(m!)^s$. The number of count lists and coordinate words is bounded by $C_r C^n$. Finally

$$
\frac{((2n-l+r)!)^s}{n!}\le C_r C^n n^{s(2n-l)-n}
$$

by elementary factorial bounds, absorbing $n^{rs}$ into $C_r 2^n$. Including $|\eta|^l|w|^{-n}$ and summing gives (5).

Take $n=\lfloor c_0 t^\delta\rfloor$ with fixed sufficiently small $c_0>0$ and $a\le1$. The bracket is at most $1/2$ for every index from one through $n$, since $\delta(s-1)=(s-1)/(2s-1)$. Thus the sum of $h_j$ is $O_r(|w|^{-1})$ with any fixed number of derivatives. The residual away from the commutator costs at most $C_r2^{-n}$. Now choose $a>0$ so small that $\exp(4Ca^2t^\delta)2^{-n}=o(1/t)$ for the constant in the path estimate, whose exponential rate is independent of $r$. This proves (4) also in the second window.

## Joint use of nearby frequencies

Multiply $1-v_1v_2$ by a fixed smooth cutoff equal to one near the support of $p$. By (4) its Fourier transform is bounded by $C_N t^{-1}(1+|\zeta|)^{-N}$ for any fixed $N$, uniformly in the enlarged window. Thus (3) implies there

$$
|F_t(\xi)|\le C_N t^{-1}\int (1+|\zeta|)^{-N}|F_t(\xi-\zeta)|\,d\zeta .
$$

This estimate retains the same function $F_t$ at all shifted frequencies. For any fixed positive integer $J$ interpolate from the desired window to the doubled one in $J$ equal increments of its width coefficient. The distance from each window to the complement of the next is at least $c B_t t/J$, by the Lipschitz bound for $|t+i\sigma|$ and $|t+i\sigma|\ge t$. Hence in either $L^2$ or $L^\infty$ the norm on one window is bounded by $C_N/t$ times the norm on the next plus $C_{N,J}t^{-1}(B_t t)^{3-N}$ times the global norm, by Young's inequality for $N>3$. Choosing $J,N$ sufficiently large and iterating proves (1), since $B_t t\ge c\sqrt t$ and $\|F_t\|_\infty\le\|f_t\|_1$.

The remaining issue is escape into the complementary transverse frequencies. Smoothness alone gives absolute bounds on high-frequency tails, but the estimates needed here are relative to the tilted mass. No control ruling out that escape for arbitrary smooth differences has been established here.
