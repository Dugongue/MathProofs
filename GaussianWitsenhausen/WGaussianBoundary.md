# Action error at the Gaussian linearity boundary and a flat nonlinear improvement

## 1. Main result

Take independent standard normals $U,V$ and set $X=\sigma U$. Write $F=f(X)$, $Y=F+V$ and

$$
 J=k\mathbb E(F-X)^2+\mathbb E(F-g(Y))^2,\qquad J_*=\inf_{f,g}J .
$$

Here $k$ is the coefficient of squared effort. The weight in [Lu and Li, version 2](https://arxiv.org/abs/2610.25853v2) is its square root. We use their comparison of relative Fisher information with transport cost. Retaining an entropy remainder and estimating it quantitatively gives action error bounds. In particular the following result concerns the unperturbed, single Gaussian source.

For $l>0$ put

$$
 S=1+l^2,\quad r=l^2/S,\quad
 C=(1+l/\sqrt S)^2,\quad K(l)=C-S^{-2}.
$$

Use the stationary affine branch

$$
 k\sigma=l(k+S^{-2}),\qquad J_a=k(l-\sigma)^2+r,
 \qquad \tau=K(l)-k.
 \tag{1}
$$

The reference first state is $lU$ and the reference decoder is $y\mapsto ry$. All constants in the estimates below are effective locally uniformly near any boundary point $k=K(l)$, $0<l<\infty$. In particular, constants may be taken uniform when $l$ ranges over a fixed compact subinterval of $(0,\infty)$ and $k$ is sufficiently close to $K(l)$.

**Theorem.** Write $d=\|F-lU\|_2$. At $k=K(l)$ the small-excess penalty obeys the following bounds. For sufficiently small $d>0$ every pair satisfies

$$
 J-J_a\ \ge\ c\,d^2/(1+|\log d|). \tag{2}
$$

No positive constant times $d^2$ works in place of the right hand side, even on arbitrarily small neighborhoods of the affine optimum.

For $k$ at the boundary or on either side sufficiently near it and $0<e<1/2$, every pair with $J\le J_*+e$ satisfies

$$
 \|F-lU\|_2+\|g(Y)-r(lU+V)\|_2
 \le A\left(\sqrt{e(1+|\log e|)}+\exp(-a/\tau_+)\right), \tag{3}
$$

where the exponential is zero for $\tau\le0$. The same bound with the first term omitted holds at zero excess. Thus the entire optimal set approaches the stationary affine pair faster than any power of the distance to the boundary. For $0<\tau\ll1$,

$$
 \exp(-B\log(1/\tau)/\tau^2)
 \ \le\ J_a-J_*
 \ \le\ A\tau\exp(-a/\tau).
 \tag{4}
$$

The bounds do not specify a common sharp exponent. The left side uses a quantitative version of the rare tail comparison in Lu and Li. The right side and (3) follow from the entropy estimate below.

**Fixed source.** For each fixed $\sigma>1/2$ these statements apply with $\tau$ comparable in absolute value and of the same sign as $k_0-k$ near the boundary weight $k_0$. In particular (3) supplies an action certificate with an explicit dependence on cost tolerance **at** the transition, and a resolution limit on the nonlinear side. At a fixed strictly nonlinear point it does not give arbitrary accuracy or determine whether there are several optima.

## 2. Retaining entropy in the affine comparison

Use natural logarithms. Denote by $p$ the density of $Y$ and by $q$ the centered normal density of variance $S$. Write

$$
 D=\int p\log(p/q),\qquad I=\int p|(\log(p/q))'|^2,\qquad
 g_F(y)=\mathbb E[F\mid Y=y],\quad E=\|g(Y)-g_F(Y)\|_2^2 .
$$

By Gaussian differentiation $g_F(y)=y+(\log p)'(y)$, so $I=\|g_F(Y)-rY\|_2^2$. Evaluating the reference decoder on $F$, completing the square via (1) and using orthogonal projection give the exact identity

$$
 J-J_a=(C-\tau)d^2-I+E.
 \tag{5}
$$

For $b=l/(\sqrt S+l)$ we have

$$
 I+2bC D\le C d^2. \tag{6}
$$

Here are details in additive-noise coordinates. For $b\le v\le1$ use noise variance $v$ and reference variance $l^2+v$, with corresponding $p_v,q_v,D_v,I_v$. Joint convexity of entropy, or the conditional entropy inequality for Gaussian shifts given $U$, gives $D_b\le d^2/(2b)$. The heat equations yield $D_v'=-I_v/2$ by integration by parts. Adding independent noise of variance $1-v$ gives

$$
 (\log(p/q))'(Y)=\frac{l^2+v}{S}
 \mathbb E[(\log(p_v/q_v))'(Y_v)\mid Y]
$$

in this coupling. Indeed the ordinary score of $p_v$ averages to that of $p$, and $\mathbb E[Y_v\mid Y]=Y+(1-v)(\log p)'(Y)$. Hence $I_v\ge S^2 I/(l^2+v)^2$. Integrating from $b$ to 1 gives

$$
 2D+\frac{S(1-b)}{l^2+b}I\le d^2/b .
$$

Since $(l^2+b)/(bS(1-b))=C$, this proves (6). One may first do the calculation for bounded signals, whose smoothed densities have Gaussian tails and whose scores have linear growth. For square-integrable signals truncate $F$ in $L^2$. The densities and first derivatives converge pointwise and the entropy and Fisher integrands are nonnegative when entropy is written $q\Psi(p/q)$ with $\Psi(t)=t\log t-t+1$. Fatou gives (6).

In particular

$$
 2bCD+E\le J-J_a+\tau d^2.
 \tag{7}
$$

For $\tau\le0$ this proves optimality of the affine pair. At equality for $\tau=0$ we must have $D=0$, hence $I=0$, and (5) forces $d=E=0$.

## 3. Recovering Fisher information from the comparison deficit

**Lemma.** Put $G=C d^2-I$. For $l$ in a compact positive range and $\|F\|_2\le M$, there is an effective $L$ such that for sufficiently small $G>0$,

$$
 I\le L G(1+\log(1/G)). \tag{8}
$$

For $G=0$ we already know $I=0$ by (6). The proof uses both the entropy retained at the final observation and the loss in conditional expectation at an earlier noise level.

**Proof.** In the coupling of Section 2, put $s=(\log(p/q))'$ and $s_v=(\log(p_v/q_v))'$. Write $a_v=(l^2+v)/S$ and

$$
 B_v=\mathbb E\operatorname{Var}(a_v s_v(Y_v)\mid Y)=a_v^2 I_v-I .
$$

Before dropping the conditional variances in the proof of (6), the estimate reads

$$
 2D+\int_b^1 B_v/a_v^2\,dv\le G/(bC).
$$

This remains valid for square-integrable signals by truncation. Indeed $I,I_v$ converge at each positive noise level, since the scores converge locally uniformly and have a common linear bound for bounded second moments at fixed noise level. The smoothed signals converge in $L^2$, so their squares are uniformly integrable. Use Fatou for the nonnegative integrands. The linear bound follows because the posterior second moment of the residual is at most its prior second moment, by the decreasing likelihood as a function of the squared residual.

Choose $K_1=10^4(1+M)(1+1/(2bC))$ and $R\ge2$ by

$$
 q(R)=K_1 R G .
$$

This is possible for sufficiently small $G$, and $R^2\le2S\log(1/G)$. We have $D\le G/(2bC)$. Then $1/2\le p/q\le2$ throughout $[-R,R]$. Otherwise moving inward from a violating point for length $1/(100(1+M)R)$ keeps the log ratio within $1/20$ of its starting value since $|s(y)|\le 2|y|+M$. There $\Psi(p/q)>1/20$ and $q\ge q(R)$, contradicting the bound on $D$.

The outer region $|y|>R$ contributes at most a constant times $G R^2$ to $I$. Indeed apply $pt\le q\Psi(p/q)+q(\exp(t)-1)$ there with $t=1+(y^2-R^2)/(4S)$. Integration bounds $\int_{|y|>R}pt$ by $D+4\exp(1) S q(R)/R$, using $y^2-R^2\ge2R(|y|-R)$. The squared score difference is at most a constant times $R^2t$ there. On the two strips $R-1/R\le |y|\le R$ we have $p\le2q\le2\exp(1) q(R)$, so their contribution is also $O(GR^2)$.

Choose $v$ in $[1-2/R^2,1-1/R^2]$ with $B_v\le G R^2/(bC)$ by averaging, taking $R$ large enough that the interval lies above $b$. Write $\Delta=1-v$. Differentiating $s(y)=\mathbb E[a_v s_v(Y_v)\mid Y=y]$ in the Gaussian channel gives

$$
 s'(y)=\Delta^{-1}\operatorname{Cov}(a_v s_v(Y_v),Y_v\mid Y=y).
$$

Conditionally on $F,Y$ the earlier observation is Gaussian with mean $vY+\Delta F$ and variance $v\Delta$. Hence for $|y|\le R$,

$$
 \operatorname{Var}(Y_v\mid Y=y)
 \le v\Delta+\Delta^2 (R+M)^2\le C_1\Delta .
$$

This uses again the posterior residual bound. Cauchy–Schwarz now gives $\int_{-R}^R p|s'|^2\le C_1 B_v/\Delta=O(G R^4)$.

Let $\chi$ be one on $[-R+1/R,R-1/R]$, tapering linearly to zero at $\pm R$ and zero outside. Integration by parts gives

$$
 \int\chi p s^2
 =\int \chi s\big((p-q)'+(y/S)(p-q)\big)
 =\int (p-q)\big((y/S)\chi s-\chi' s-\chi s'\big).
$$

Since $\Psi(t)\ge(t-1)^2/4$ on $[1/2,2]$, we have $\int_{-R}^R(p-q)^2/p\le8D$. The last display is therefore bounded by a constant times $\sqrt G(R\sqrt I+R^2\sqrt G)$. Adding the outer contribution and absorbing the mixed term proves $I=O(GR^2)$ as asserted. All constants can be taken from the displayed inequalities.

**Explicit constants for a finite test.** One conservative choice is
$$
 B_0=(2bC)^{-1},\quad C_1=1+2(1+M)^2,\qquad
 T_1=(2+M)^2\big[(1+4S)(B_0+4\exp(1)SK_1)+4\exp(1)K_1\big],
$$
$$
 L=4S\left[T_1+16 B_0+\sqrt{8B_0 C_1/(bC)}\right],\qquad
 G_0=\min(1/4,q(2)/(2K_1)).
$$
For $0<G\le G_0$ this gives $I\le L G\log(1/G)$. Indeed $R\ge2$ and $b<1/2$. The outer region and strips contribute at most $T_1 R^2G$, using $y^2\le(1+4S)R^2 t$ outside. The central estimate is at most $\sqrt{8 B_0 G}(2R\sqrt I+\sqrt{C_1/(bC)}R^2\sqrt G)$. Bounding the term involving $\sqrt I$ by $I/2+16 B_0 GR^2$ gives the claim.

## 4. From the entropy bound to action accuracy

At $k=K(l)$ and $d$ small, write $z=J-J_a$. If $z\ge Cd^2/2$ then (2) holds directly. Otherwise (5) gives $I\ge Cd^2/2$ and the same identity gives $G=z-E\le z$. The signal norm is bounded by $l+d$. By (8) and monotonicity of $s\mapsto s(1+\log(1/s))$ for small $s$,

$$
 d^2\le A_1 z (1+\log(1/z)).
$$

Substitution of $z=c d^2/(1+|\log d|)$ with sufficiently small $c>0$ proves (2) by the same monotonicity.

Now take any pair of finite excess at most $e$ over the optimum near the boundary. It suffices first to work with small $e$. Comparison with zero bounds $\|F\|_2\le\sigma+\sqrt{\sigma^2+e/k}$ uniformly. Write $s=e+\tau_+d^2$. Equations (5) and (7) give

$$
 Cd^2\le I+s,\qquad G+E\le s .
$$

Thus for small $s>0$ equation (8) gives $d^2\le A_2 s(1+\log(1/s))$. If $e\ge\tau_+d^2$ this gives the first term of (3). Otherwise

$$
 1\le 2A_2\tau_+\big(1+\log(1/(\tau_+ d^2))\big),
$$

so $d\le \tau_+^{-1/2}\exp(1/2-1/(4A_2\tau_+))$, bounded by the second term of (3) on adjusting constants. When $s=0$ the conclusions follow directly. Finally

$$
 \|g(Y)-r(lU+V)\|_2\le \sqrt E+\sqrt I+rd
 \le\sqrt s+(\sqrt C+r)d .
$$

This proves (3), enlarging the constant using the same a priori norm bounds for larger tolerances. Equation (7) at an optimum gives $J_a-J_*\le\tau d^2$ when $\tau>0$, proving the upper estimate of (4). Existence of an optimum can also be avoided here by taking a minimizing sequence.

**Testing a proposed first-action tolerance $\rho>0$.** Use the constants above with $M=\sigma+\sqrt{\sigma^2+e/k}$, and set $s_0=e+\tau_+(M+l)^2$ and $s_\rho=e+\tau_+\rho^2$. Take $0<\rho\le M+l$. If $s_0<G_0$, $s_\rho>0$ and
$$
 (\tau_++e/\rho^2)\big(1+L\log(1/s_\rho)\big)<C ,
$$
then $d<\rho$ for every such pair. Otherwise $d\ge\rho$ would imply $s_\rho\le s\le s_0$, and $Cd^2\le s(1+L\log(1/s))$ would contradict the test after division by $d^2$. The second action error is then at most $\sqrt{s_\rho}+(\sqrt C+r)\rho$. When $s_\rho=0$ the affine pair is exact. The test can use strict rational enclosures and is sufficient only.

## 5. A quantitative rare tail comparison

Keep $l$ in a fixed compact positive range and $k$ close to $K(l)$, under (1). The cost of the affine policy conditional on $U=u$ is

$$
 k\sigma(\sigma-l)u^2+r^2.
$$

Write $T=\sigma+\sqrt{\sigma(\sigma-l)}$. At $k=K(l)$ we have $T=\sqrt S$. To see this, set $x=l/\sqrt S$. Then $K=(1+x)^2x(2-x)$ and $\sigma=\sqrt S/(2-x)$ on the boundary. For fixed $l$, (1) gives $\sigma=l(1+S^{-2}/k)$, strictly decreasing with $k$. The derivative of $T$ with respect to $k$ is negative and bounded away from zero locally. Hence $T-\sqrt S$ is comparable to $\tau$ for small positive $\tau$.

For $R\ge2$ change $F$ on $\{U\ge R\}$ to $tR$ and change the decoder on $\{y\ge t'R\}$ to $tR$, using bounded positive $t>t'>\sqrt S$. Write $P_R=\Pr(U\ge R)$ and $\Delta J$ for the new cost minus $J_a$. Uniformly over these choices,

$$
 \frac{\Delta J}{P_R R^2}
 \le k\big[(t-\sigma)^2-\sigma(\sigma-l)\big]
 +A_3\left(R^{-2}+e^{-(t-t')^2 R^2/2}
 + e^{-(t'^2/S-1)R^2/2}\right).
 \tag{9}
$$

For details, $\mathbb E[U\mid U\ge R]=R+O(1/R)$ and $\mathbb E[U^2\mid U\ge R]=R^2+O(1)$ by the normal tail inequalities $\phi(R)R/(1+R^2)\le P_R\le\phi(R)/R$. These give the effort term and the previous tail loss. On the changed tail the estimate is exact unless $V<-(t-t')R$. The squared residual is at most a constant times $R^2+V^2$, giving the second error by normal integration. Outside the changed tail one may upper bound the added loss by the full expectation of $(lU-tR)^2$ on $lU+V\ge t'R$. Conditioning on $lU+V$ bounds this by a constant times $R^2\Pr(lU+V\ge t'R)$. Taking the ratio with $P_R R^2$ gives the final term by the same tail bounds.

For $\tau>0$ let $a_0=T-\sqrt S$, $t=\sqrt S+2a_0/3$ and $t'=\sqrt S+a_0/3$. The leading term in (9) is negative of order $\tau$, by factoring the difference of squares and using $T-\sigma>0$ bounded away from zero. Take $R=B_1\sqrt{\log(1/\tau)}/\tau$ with sufficiently large fixed $B_1$. All errors are $o(\tau)$, so the cost improvement is at least $c_1\tau P_R R^2$, giving the lower estimate in (4).

At $\tau=0$ take $t=\sqrt S+4\sqrt{\log R}/R$, $t'=(\sqrt S+t)/2$. Then the right side of (9) is $O(\sqrt{\log R}/R)$ while

$$
 d^2=\mathbb E[(tR-lU)^2\,1_{\{U\ge R\}}]
 \sim(\sqrt S-l)^2P_R R^2 .
$$

This proves failure of a quadratic growth bound and, along this sequence, an upper penalty of order at most $d^2\sqrt{\log\log(1/d)/\log(1/d)}$. The lower bound (2) leaves a gap in the logarithmic power.

## 6. Varying only the weight or the Gaussian standard deviation

The boundary equation $\sigma=\sqrt{1+l^2}/(2-l/\sqrt{1+l^2})$ is strictly increasing from $1/2$ to infinity. For fixed $\sigma>1/2$ write $l_0$ for the unique solution and $k_0=K(l_0)$. The derivative of $l(k+S^{-2})$ with respect to $l$ at fixed $k$, evaluated on the boundary, is

$$
 C-4l^2/S^3\ge1-16/27>0 .
$$

The implicit function theorem gives a locally analytic stationary branch $l(k)$ at fixed $\sigma$. There $l'(k_0)=(\sigma-l_0)/(C-4l_0^2/S^3)>0$. Since $K'(l)>0$ and the boundary function $\sigma_b(l)=l(1+S^{-2}/K(l))$ is strictly increasing with positive derivative, differentiation gives

$$
 \left.\frac{d}{dk}(K(l(k))-k)\right|_{k_0}
 =-\frac{k_0\sigma_b'(l_0)}{C-4l_0^2/S^3}<0.
$$

This proves the asserted transversality. At fixed $k=K(l_0)$ varying $\sigma$ instead, $dl/d\sigma=k/(C-4l_0^2/S^3)>0$ at the boundary, so positive $\tau$ corresponds locally to increasing $\sigma$. The stationary branch is the best affine one in a neighborhood. Indeed translation to zero mean minimizes affine effort without affecting posterior risk, and a Gaussian signal has an affine posterior. At the boundary the unique minimizing slope is $l_0$ by (5)–(7). Any competing sequence of minimizing slopes at approaching parameters is bounded by coercivity and must approach $l_0$, where the stationary branch is unique.

Thus for a fixed Gaussian source the value differs from the analytic affine branch by a quantity smaller than every power of $|k-k_0|$, identically zero on one side and strictly positive in magnitude on the other. The value is not real analytic across the boundary. The estimates imply an asymptotic Taylor expansion there to every order, without assuming differentiability of the optimal value throughout a punctured neighborhood.

## 7. Reproducible algebra checks

This Python 3 block uses SymPy. It checks the scalar factors in the transport comparison, parameterization of the transition, transversality identity and quadratic expansion used above. It does not verify the analytic estimates.

~~~python
from sympy import symbols, simplify, sqrt, diff
l, k, u, f = symbols("l k u f", positive=True)
S = 1+l**2
b = l/(sqrt(S)+l)
C = (1+l/sqrt(S))**2
K = C-S**(-2)
x = l/sqrt(S)
s = l*(1+S**(-2)/k)
sb = s.subs(k,K)
assert simplify((l**2+b)/(b*S*(1-b))-C) == 0
assert simplify(K-(1+x)**2*x*(2-x)) == 0
assert simplify(sb-sqrt(S)/(2-x)) == 0
assert simplify((sqrt(S)-sb)**2-sb*(sb-l)) == 0
H = C-4*l**2/S**3
assert simplify(H-diff(l*(k+S**(-2)),l).subs(k,K)) == 0
assert simplify(diff(K,l)*(sb-l)-H+K*diff(sb,l)) == 0
a = k*(f-s*u)**2+f**2/S**2
assert simplify(a-a.subs(f,l*u)-(k+S**(-2))*(f-l*u)**2) == 0
assert simplify(k*(l-s)**2+(l/S)**2-k*s*(s-l)) == 0
print("Transport, parameter and tail identities passed.")
~~~
