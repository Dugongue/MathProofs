# Rényi entropy of order 3 fails to be concave in dimensions at least 9

For every $d\ge9$, there is a probability density whose order-3 Rényi entropy has positive second time derivative at some positive heat time. A single radial witness in dimension 9 suffices. For each $d\ge9$, failure also holds for an interval of orders immediately below 3. The companion entropy proof establishes universal concavity up to order 3 for $d\le4$. The order-3 question for dimensions 5 through 8 is open in these notes. [Sun](https://arxiv.org/html/2601.12944v3) · [Wu and Yu](https://arxiv.org/html/2611.13040v1).

Write $U=\int f^3$, $X=\int f|\nabla f|^2$, $Y=\int f(\Delta f)^2$, $Z=\int f\|\nabla^2 f\|^2$, with integrals over space. Along the heat equation $\partial_t f=\Delta f$, integration by parts gives
$$
 U'=-6X,\qquad U''=4(2Y+Z).
$$
Indeed $X'=-2Y-\int|\nabla f|^2\Delta f$, and the divergence of $(\Delta f)\nabla f-(\nabla^2 f)\nabla f$, integrated against $f$, gives $Y-Z=-\tfrac32\int|\nabla f|^2\Delta f$. The order-3 Rényi entropy is $-\frac12\log U$. Its curvature is positive precisely when
$$
 \frac{(2Y+Z)U}{X^2}<9.
$$

In dimension 9 put $s=-\log|x|$ for $0<|x|<1$, and start with the radial profile $f(x)=g(s)=s^{3/2}(1-\frac29s)^2$, zero for $|x|\ge1$. Suppress the common surface-area factor in the radial integrals. The radial Hessian eigenvalue is $(g''+g')/|x|^2$; the eight tangential eigenvalues are $-g'/|x|^2$. Hence
$$
 \begin{aligned}
 U&=\int_0^\infty e^{-9s}g^3\,ds,\\
 X&=\int_0^\infty e^{-7s}g(g')^2\,ds,\\
 2Y+Z&=\int_0^\infty e^{-5s}g\bigl(3(g'')^2-30g''g'+107(g')^2\bigr)\,ds.
 \end{aligned}
$$
Expanding the three-term polynomial $g=s^{3/2}(1-\frac49 s+\frac4{81}s^2)$ and integrating each monomial by $\int_0^\infty e^{-\ell s}s^a\,ds=\Gamma(a+1)/\ell^{a+1}$ gives the following rational parts:
$$
 U=\frac{\sqrt\pi}{3}\frac{60814783925}{274521509459532},
 \quad
 X=\frac{\sqrt\pi}{\sqrt7}\frac{14904605}{3087580356},
 \quad
 2Y+Z=\frac{\sqrt\pi}{\sqrt5}\frac{309217897}{341718750}.
$$
For example the term $s^{9/2+i+j+k}$ in $g^3$ has coefficient $c_i c_j c_k$, where $(c_0,c_1,c_2)=(1,-4/9,4/81)$. In the other two integrals replace a differentiated factor $s^{3/2+j}$ by $(3/2+j)s^{1/2+j}$, or by $(3/2+j)(1/2+j)s^{-1/2+j}$ for two derivatives. These expansions and $\Gamma(a+1)=a\Gamma(a)$ give the displayed values. The ratio is
$$
 \frac{1}{\sqrt5}\frac{145759979114683694370426390406}{7261683438219487558275234375}
 <\frac{201}{10\sqrt5}<9,
$$
where the first comparison is rational and the second follows by squaring.

To obtain bounded smooth initial data, cut $g$ off on $s\le\eta$ and $s\ge2T$, keeping it unchanged for $2\eta\le s\le T$. Use cutoffs smooth in $s/\eta$ near the lower endpoint and $s/T$ near the upper endpoint. At small $s$, derivatives of order $j\le2$ are $O(s^{3/2-j})$ outside the transition and $O(\eta^{3/2-j})$ on $[\eta,2\eta]$. Thus the largest lower-end contribution to the three integrals, from $g(g'')^2$, is $O(\eta^{3/2})$. At large $s$, all derivatives are polynomially bounded uniformly in $T$, and the weights decay at least as $e^{-5s}$. The three integrals converge to the computed values as $\eta\downarrow0$ and $T\uparrow\infty$. Each fixed cutoff gives a nonnegative smooth compactly supported function on $\mathbb R^9$. Normalize one such function to integrate to one. The ratio is unchanged by multiplying by a constant. Heat evolution from this density converges to it uniformly and in $W^{2,2}$ as time tends to zero. These convergences give continuity of $U,X,Y,Z$ at zero, so positive curvature occurs at a strictly positive time.

For $d>9$ take the product with an independent centered Gaussian on the extra coordinates with starting heat time $T_0$. Heat flow preserves products and Rényi entropies add. The Gaussian curvature is $-(d-9)/(2(t+T_0)^2)$, so large $T_0$ preserves strict positive curvature at the chosen time. For the smoothed witnesses at any positive time, the heat-kernel derivative bound and Gaussian upper tail bound justify continuity of the curvature with respect to order near 3. Strict failure therefore persists on an interval below 3.
