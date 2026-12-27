# A local lower bound for the negative index in terms of particle mass

Let $u$ be a microscopic profile of exact Euclidean optimizers and $\rho=u^3$ its conditional intensity. Write $C=C_{\rm LO}$, $\alpha=4C/3$ and $b=C/(9\pi)$. For an open set $G$ write $i_u(G)$ for the negative index on $C_c^\infty(G)$ of

$$
q_u(h)=b\int|\nabla h|^2-\int u^2 h^2.
$$

**Theorem.** There is a universal $c>0$ such that for almost every limiting profile, simultaneously for all balls $B$,

$$
\boxed{i_u(10B)\ge c\int_B\rho-1.}
$$

The negative directions can be chosen with pairwise disjoint supports. When $\int u^4$ is finite these directions project injectively to deterministic linear statistics of the conditional point law, by [Infinite variations](InfiniteVariations.md). The projection can change supports. This informal result strengthens divergence of the negative index to a local mass bound. It does not establish that the profile is constant.

The main point is that even a very long annulus on which the form is nonnegative can contain only bounded mass in its middle. We use the conditional discrepancy inequality, so no absolute potential at infinity or global density bound is required.

## Annuli with nonnegative form

Write $A=A(x,a,d)=\{y:a<|y-x|<d\}$ and $\lambda A=A(x,a/\lambda,\lambda d)$. Take $A(x,0,d)$ to be a ball. We claim there is a universal $M$ such that

$$
i_u(8A)=0\quad\Longrightarrow\quad \int_A\rho\le M.
\tag{1}
$$

Translate the center to zero and write $r=|y|$. On $8A$ nonnegativity gives the two estimates of [Infinite variations](InfiniteVariations.md) for compactly supported Lipschitz tests,

$$
\int u^2h^2\le b\int|\nabla h|^2,\qquad
\int|\nabla(\eta u)|^2\le\tfrac32\int u^2|\nabla\eta|^2.
\tag{2}
$$

The second follows by testing $-\Delta u\le(4\pi/\alpha)u^3$ with $\eta^2u$ and using $4\pi b/\alpha=1/3$.

For $a\le s\le d$, $s>0$, the shell $s<r<2s$ has

$$
\int_{\rm shell}u^2\le c_1s,\qquad
\int_{\rm shell}u^4\le c_1/s,\qquad
\int_{\rm shell}\rho\le c_1.
\tag{3}
$$

Indeed the first estimate holds even on $s/2<r<4s$ by a cutoff in $s/4<r<6s$ with derivative bounded by a constant times $1/s$. Apply both inequalities in (2) with a cutoff supported in the enlarged shell and equal to one on the original shell. Cauchy–Schwarz gives the third estimate. The same estimates on the ball $r<2d$ follow by ball cutoffs if $a=0$, proving (1) in that case. The argument for (3) also works on the shell $a/2<r<a$ by using the first inequality with support strictly above $a/8$, for example above $a/6$.

Suppose now along a sequence of annuli and profiles that $i_u(8A)=0$ and $\int_A\rho\to\infty$. Then $d/a\to\infty$ by (3). Choose $S\in(a,d)$ splitting the mass of $A$ equally. In particular $S/a,d/S\to\infty$. Choose $R_1<R_2<S$ splitting the mass of $a<r<S$ into thirds. Then $R_1/a,S/R_2\to\infty$. In the following estimates uniformity is along this sequence.

## Trace and exterior bounds at intermediate radii

For any radius $T$ with $T/a,d/T\to\infty$, set $U_T=T\int u(T\omega)\,d\omega$ where $d\omega$ denotes probability measure on the unit sphere. We will use

$$
U_T<.214,\qquad
\frac{\alpha U_T}{.64}+\frac{4\pi (X_T^+)^{3/4}}{.36}<.993,
\qquad
X_T^+=\frac{T}{4\pi}\int_{T<r<d}u^4.
\tag{4}
$$

Here and below such estimates hold for all sufficiently late members of the sequence. We detail the cutoff errors to make clear why the estimates are local.

Choose a radial Lipschitz $\chi$ equal to one on $a\le r\le d$ and zero on $r\le a/2$ and $r\ge2d$, linear in the two transitions. Put

$$
\eta=\chi\min((r/T)^{2/3},1),\qquad
\varphi=\chi\begin{cases}
(r/T)^{-1/3}&r\le T,\\
T/r&r>T.
\end{cases}
$$

The integral of $|\nabla\varphi|^2$ is at most $4\pi T(4/3)+O(T^{2/3}a^{1/3}+T^2/d)$ by radial integration. Outside the transition shells $|\nabla\eta|\le 2\varphi/(3T)$. On the two transition shells the contributions to $\int u^2|\nabla\eta|^2$ are $O(a^{1/3}T^{-4/3})$ and $O(1/d)$ by (3). Consequently (2) gives

$$
E_T=\frac{T}{4\pi}\int|\nabla(\eta u)|^2\le8b/9+o(1)<.0457,\qquad
X_T=\frac{T}{4\pi}\int\eta^2u^4\le 8b^2/9+o(1)<.00235.
$$

The numerical bounds use $C<1.451$ from [Pálsson, Theorem 1](https://arxiv.org/abs/2612.12980). Since $\eta u$ vanishes for large radii, its rescaled spherical mean $w(s)=T\int(\eta u)(Ts\omega)\,d\omega$ satisfies

$$
\int_0^\infty s^2|w'(s)|^2\,ds\le E_T,\qquad
U_T^2=w(1)^2\le\int_1^\infty s^2|w'(s)|^2\,ds.
$$

Thus $U_T<.214$. If $U_T>.205$, then $w(s)\ge .205-.061\sqrt{1/s-1}$ on $[.6,1]$ by Cauchy–Schwarz on the inner interval. On this interval $\eta(Ts)=s^{2/3}$, so

$$
X_T-X_T^+\ge\int_{.6}^1 s^{2/3}w(s)^4\,ds>.00023
$$

by splitting at $.8$, as in [Infinite variations](InfiniteVariations.md). Hence (4) follows using the upper bounds $(.205,.00235)$ or $(.214,.00212)$ for $(U_T,X_T^+)$ respectively and $\alpha<1.935$. These estimates apply at $S$ and uniformly for $R_1\le T\le R_2$, since all the radius ratios used in the error terms have the indicated limits.

## A compactly supported test and the integer count

Fix $R\in[R_1,R_2]$. Use the continuous radial test $p$ equal to one on $r\le R$, zero on $r\ge S$, and equal to $\frac{RS}{S-R}(1/r-1/S)$ between. Put

$$
n=\xi(\overline B_R),\qquad m=\int_{B_R}\rho,\qquad
Z=\int_{R<r<S}p\,d\xi,\qquad Y=\mathbb E Z.
$$

Expectations are conditional on the profile. The conditional intensity has no mass on the spheres, so $\mathbb E n=m$. Since $p\le R/r$ in the shell, Hölder gives

$$
Y\le4\pi(X_R^+)^{3/4}.
$$

Write $a_R=\alpha S U_R/(S-R)$ and $a_S=\alpha R U_S/(S-R)$. The [conditional discrepancy inequality](ConditionalInsertion.md) gives

$$
\mathbb E\left|n+Z-m-Y+a_R-a_S\right|\le a_R+a_S.
$$

Indeed $\Delta p$ is $4\pi RS/(S-R)$ times the difference of the uniform probability measures on the outer and inner spheres, in that order. Mollify the test with a nonnegative smooth probability kernel and pass to the limit using continuity of $u$, compact support and the conditional intensity identity. Taking the negative part of the expression inside the absolute value gives

$$
\mathbb E[(m+Y-a_R+a_S-n-Z)_+]\le a_S .
\tag{5}
$$

The deterministic quantity $m+Y-a_R+a_S$ is continuous in $R$. Its endpoint values differ by an amount tending to infinity because the middle third of the mass tends to infinity and the other terms stay bounded. Thus for some $R$ it equals $j-.64$ for an integer $j$. For every integer $n$,

$$
.36(j-n)\le Z+(j-.64-n-Z)_+.
$$

Take expectations and use (5) and $m=j-.64-Y+a_R-a_S$ to obtain

$$
1\le \frac{a_R}{.64}+\frac{Y+a_S}{.36}.
$$

The right hand side is below $.993+o(1)$ by (4), $U_S<.214$ and $R/S\to0$. This contradiction proves (1).

## Packing the directions

Apply the annulus theorem of [Grigor'yan, Netrusov and Yau, Theorem 3.5](https://www.math.uni-bielefeld.de/~grigor/esceps.pdf) in Euclidean three-space to the measure $1_B\rho\,dx$, with mass threshold $M+1$ and enlargement factor eight. Its ball hypothesis holds when the total mass exceeds $M+1$. Indeed the largest mass of a ball of radius $s$ tends to zero as $s\downarrow0$, and eventually exceeds the threshold. Take the first such radius along a dyadic sequence. The Euclidean covering hypothesis holds by ball packing. Boundaries are null for this measure.

We get at least $c\int_B\rho$ annuli with restricted mass at least $M+1$ and disjoint eightfold enlargements. Here $c$ is universal and can be decreased so the claimed theorem is trivial for smaller masses. Write $B=B_L(z)$. If an annulus has outer radius $d\le L$ then its enlargement lies in $10B$ since it meets $B$. At most one annulus can have $d>L$. Indeed if its center is $x$ then $|x-z|\le d+L$. The outer ball of the enlargement contains $B$. If $|x-z|\le2L$, the removed inner ball has radius at most $(|x-z|+L)/8\le3L/8$. If $|x-z|>2L$, that inner ball misses $B$. Thus each such enlargement contains more than half the volume of $B$.

After dropping at most one annulus, (1) supplies a negative smooth test in each of the disjoint enlargements inside $10B$. Their span has the required index by disjointness.
