# Nonlinear graph thresholds and optimal Hermite multipliers

Let $I$ be the reciprocal of the real Grothendieck constant. For independent standard Gaussian coordinates $(X,Y)$ with $Y$ in $\mathbb R^n$, write $\Pi_j$ for projection to total Hermite degree $j$. A dual game uses a bounded real multiplier $q$ on the positive odd integers, with $q_1=1$, acting by
$$
 Q=\sum_{j\text{ odd}} q_j\Pi_j.
$$
In the Gaussian duality of [Heilman, Jones and Malavolta, Theorem 2.2](https://arxiv.org/pdf/2610.10477), an optimal game has supremum $I$ for $\langle f,Qg\rangle$ over all dimensions and all odd measurable tests bounded by one. Any positively weighted component of a mixture attaining
$$
 c_1-\sum_{j>1}|c_j|=I,\qquad c_j=\mathbb E_{\rm mixture}\langle f,\Pi_j g\rangle,
$$
must attain the supremum against every optimal game with $|q_j|\le1$. Indeed the displayed objective is at most the average game score by absolute summability, and each score is at most $I$. For each fixed optimal game the same statement holds almost surely for general probability mixtures.

Consider the nonlinear graph pair
$$
 f(x,y)=\operatorname{sgn}(x+P(y)),\qquad
 g(x,y)=\operatorname{sgn}(x-P(y))
$$
for any real odd polynomial $P$ of degree $d\ge3$. This includes the Hermite cubic perturbation of a halfspace. Related perturbations occur in [Braverman, Makarychev, Makarychev and Naor](https://arxiv.org/abs/1103.6161) and [Saha and collaborators](https://arxiv.org/abs/2608.11158).

**Theorem.** Suppose the multiplier has the form
$$
 q_j=b_j+\int_{(0,1]} r^j\,d\mu(r)
$$
with $b$ finitely supported and $\mu$ a finite signed real measure. The pair is strictly suboptimal, even in its own dimension, in each of the following cases.

1. If $b\ne0$, it suffices that $P$ be a homogeneous form plus a linear form. An alternative sufficient condition is that the characteristic function of $P(Y)$ be nonnegative on the real axis.
2. If $b=0$, put $r_0=\inf\operatorname{supp}|\mu|$ and assume $\mu$ has one sign on some neighborhood of $r_0$ relative to $(0,1]$. It suffices that $r_0=0$, or $d=3$, or the leading form of $P$ be a power of a linear form times a scalar.

In particular **every cubic graph pair** is excluded for any finite linear combination of real Gaussian noise operators with any finite set of multiplier edits. The same holds for arbitrary finite signed measures with one sign locally at the lower edge of their support. No positivity is required away from that edge. The theorem imposes a joint restriction on a rounding pair and a game, leaving both unrestricted optimization problems open.

## A boundary equation

Write $B=\sum b_j\Pi_j$ and
$$
 T_r g(x,y)=\mathbb E g(rx+\sqrt{1-r^2}Z_0,ry+\sqrt{1-r^2}Z),
$$
with independent standard Gaussian $Z_0,Z$. The Hermite generating function gives $T_r\Pi_j=r^j\Pi_j$. Thus $Qg=Bg+\int T_rg\,d\mu(r)$ in $L^2$. For $r<1$ the functions $T_rg$ are continuous by translation continuity of Gaussian densities. They are bounded by one. At every point $(-P(y),y)$ where $P(y)\ne0$, even $T_1g=g$ is continuous. Dominated convergence therefore gives a version of $Qg$ continuous at these points.

If $f$ were optimal against $g$, it would agree with the sign of $Qg$ wherever nonzero, almost everywhere. This follows by using its odd sign as an alternative. Since $f$ changes sign across the graph, continuity forces
$$
 (Bg)(-P(y),y)+\int T_rg(-P(y),y)\,d\mu(r)=0
 \quad(P(y)\ne0).\tag{1}
$$
The polynomial first term is bounded on this dense set, hence constant on all of $\mathbb R^n$. Oddness forces the constant to be zero.

## Finite edits and an Euler identity

Let $D$ be the highest index with $b_D\ne0$. First suppose $P=H+L$, with $H$ homogeneous of degree $d$ and $L(y)=\ell\cdot y$ linear. Denote by $m_{p,\alpha}$ the expectation of $g(X,Y)\mathrm{He}_p(X)\mathrm{He}_\alpha(Y)$, using unnormalized probabilists' Hermite polynomials and their coordinate products. Then
$$
\begin{aligned}
0={}&(dp+|\alpha|)m_{p,\alpha}+d m_{p+2,\alpha}+\sum_i m_{p,\alpha+2e_i}\\
 &+(1-d)\sum_i\ell_i(m_{p+1,\alpha+e_i}+\alpha_i m_{p+1,\alpha-e_i}).
\end{aligned}\tag{2}
$$
Terms with zero prefactor are omitted. In fact the vector field
$$
 (dx+(1-d)L(y))\partial_x + y\cdot\nabla_y
$$
sends $x-P(y)$ to $d(x-P(y))$. Its derivative of $g$ vanishes distributionally. One can also replace the sign by $\tanh(k(x-P(y)))$ and take $k\to\infty$, since $k u\operatorname{sech}^2(ku)$ is bounded and tends to zero. Gaussian integration by parts yields (2), using that the adjoint of each derivative raises the corresponding Hermite index by one and multiplication by a coordinate acts by raising plus the index times lowering.

For any $p_0\ge0$, vanishing of all degree-$D$ moments with $p\ge p_0$ forces all moments of positive odd total degree at most $D$ with $p\ge p_0$ to vanish. Descend by two in total degree, and within each degree descend in $p$. In (2) the only other terms at the current degree have larger $p$, and the coefficient $dp+|\alpha|$ is positive. In particular the full degree-$D$ array cannot vanish, since $m_{1,0}=2\mathbb E\varphi(P(Y))>0$ for the standard normal density $\varphi$.

Choose the largest $p$ occurring with a nonzero moment in degree $D$. The propagation just proved excludes all larger powers of $x$ in $Bg$. The coefficient of $x^p$ has a nonzero homogeneous part of $y$-degree $D-p$, by the leading monomials of the Hermite polynomials. On substitution $x=-P(y)$ it produces a nonzero term of degree $D+(d-1)p$. All smaller powers give strictly smaller degrees. This contradicts the polynomial conclusion from (1).

Alternatively, for arbitrary $P$ with nonnegative characteristic function,
$$
 m_{D,0}=2\mathbb E[\varphi(P(Y))\mathrm{He}_{D-1}(P(Y))]\ne0.
$$
Indeed $\varphi\mathrm{He}_{D-1}=\varphi^{(D-1)}$ since $D-1$ is even. Fourier inversion expresses its expectation, up to a nonzero constant, as the integral of the characteristic function against $t^{D-1}e^{-t^2/2}$. This is strictly positive since the characteristic function is continuous and equals one at zero. The same leading-degree argument works with $p=D$.

## Signed mixtures without edits

Take $b=0$ and write $H$ for the leading homogeneous form. Choose a unit vector $v$ maximizing $H$ on the sphere and put $M=H(v)>0$. For $t$ large, $P(tv)>0$. At $(-P(tv),tv)$ the response $T_rg$ tends to $-1$ for every $r>0$ because the argument of its sign divided by $t^d$ tends almost surely to $-(r+r^d)M$. By (1), $\mu((0,1])=0$. Consequently
$$
 \int \delta_t(r)\,d\mu(r)=0,\qquad
 \delta_t(r)=\Pr\{\sqrt{1-r^2} Z_0-P(rtv+\sqrt{1-r^2} Z)>rP(tv)\}. \tag{3}
$$
The function is positive for $0<r<1$ and vanishes at one. The case $r_0=1$ is impossible by zero total mass and $q_1=1$.

For $0<r<1$ define
$$
 L(r)=\frac{\operatorname{dist}(rv,\{w:H(w)\le-rM\})}{\sqrt{1-r^2}}.
$$
Set $L(0)=0$, $L(1)=+\infty$. On $(0,1)$ it is continuous by homogeneity, since the closed set is $r^{1/d}\{w:H(w)\le-M\}$. It tends to zero at zero by choosing $w=-r^{1/d}v$, and to infinity at one by separation from $v$. In particular $\inf_{r\ge a}L(r)>0$ for $0<a<1$.

We use two elementary Gaussian estimates.

* For $0<a<1$ and $0<c<\inf_{r\ge a}L(r)$, the probabilities $\delta_t(r)$ are at most $\exp(-c^2t^2/2+o(t^2))$ uniformly for $r\ge a$. Indeed the event requires $|(Z_0,Z)|>ct$ for all sufficiently large $t$. Otherwise a convergent subsequence of $(r,Z_0/t,Z/t)$ would satisfy $H(rv+\sqrt{1-r^2}Z/t)\le-rM$ in the limit, a contradiction also at $r=1$. The Gaussian radial tail gives the bound.
* At any $r'\in(0,1)$ with $L(r')<c'<c$, there is a neighborhood of $r'$ on which $\delta_t(r)\ge \exp(-(c')^2t^2/2+o(t^2))$ uniformly. Choose a point in the scaled Gaussian variables of norm less than $c'$ satisfying the limiting inequality strictly. This is possible by dilating a closest feasible $w$ slightly outward. The event then contains a fixed ball in $(Z_0/t,Z/t)$ of norms below $c'$ for all large $t$ and all $r$ in a sufficiently small neighborhood, by uniform polynomial convergence on compact sets. Integration of the Gaussian density gives the claim.

Choose $a$ with $r_0<a<1$ so that $\mu$ has one sign below $a$. If $r_0=0$, choose a support point $r'$ close enough to zero that $L(r')<\inf_{r\ge a}L(r)$. If $L$ is strictly increasing and $r_0>0$, take $r'=r_0$. In either case choose $c',c$ strictly between the two rates in increasing order and take the lower-bound neighborhood inside $(0,a)$. It has positive variation mass, so the same-sign contribution below $a$ strictly dominates the entire remainder for large $t$, contradicting (3).

## Monotonicity for cubics and powers

If $H$ is a scalar times a power of a linear form, then $L(r)=(r+r^{1/d})/\sqrt{1-r^2}$ by the halfspace constraint, proving strict increase.

For a cubic normalize $H(v)=M$ as above. Any unit $u$ with $H(u)<0$ satisfies $u\cdot v<0.9$. Indeed for $w$ a unit vector perpendicular to $v$, write
$$
 H(cv+sw)/M=c^3+3Acs^2+Bs^3.
$$
The missing $c^2s$ term vanishes by maximality. We have $|B|\le1$, and evaluating at $v\pm\sqrt3w$ and adding gives $2+18A\ge-16$, so $A\ge-1$. For $c\ge0.9$ and $c^2+s^2=1$, the lower bound $c^3-3cs^2-|s|^3$ is positive. Collinear vectors satisfy the assertion directly.

The squared distance defining $L^2$ is the minimum over $H(u)\le-M$ of
$$
 \frac{b^2r^{2/3}-2b\gamma r^{4/3}+r^2}{1-r^2},
 \qquad b=|u|\ge1,\quad \gamma=u\cdot v/b<0.9.
$$
For each fixed feasible $u$, the derivative has the sign of
$$
 b^2(1+2z^3)+3z^2-b\gamma z(4+2z^3),\qquad z=r^{2/3}.
$$
Replace $\gamma$ by $0.9$ to lower bound this expression. After multiplying by ten, both the value at $b=1$ and its $b$-derivative there are positive for $0\le z\le1$. To check, substitute $z=h/(2+2h)$ and $z=(1+2h)/(2+2h)$ for $h\ge0$, multiplying by $8(1+h)^4$. The resulting coefficients in ascending order are respectively
$$
 (80,176,108,28,7),\quad (7,28,108,144,48)
$$
for the value and
$$
 (160,496,528,248,47),\quad (47,128,168,144,48)
$$
for the derivative. The endpoint $z=1$ follows directly. Convexity in $b$ now gives strict increase of every candidate. The minimum is attained at each $r$, so comparing with the minimizer for the larger argument proves strict increase of $L$ itself. This completes the proof.

A general optimal dual sequence need not have the stated signed moment form. This restriction is essential to the scope of the argument and no value of the unrestricted constant follows here.
