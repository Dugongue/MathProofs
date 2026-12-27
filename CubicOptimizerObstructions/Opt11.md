# Exact optimization for cubic disagreement orthogonal to the linear axis

Write $\Pi_j$ for the Hermite projection of total degree $j$ on standard Gaussian space of arbitrary finite dimension. Let $f,g$ be any real measurable functions bounded by one. Define
$$
 u=(f+g)/2,\quad v=(f-g)/2,\quad
 c_j=\langle f,\Pi_j g\rangle=\|\Pi_j u\|_2^2-\|\Pi_j v\|_2^2.
$$
Choose the unit linear coordinate $X$ in the direction of $\Pi_1 u$, with any choice if this vanishes. Write $Y$ for its orthogonal complement. Define
$$
 R=\|\Pi_3 v-\Pi_3^Y v\|_2^2,
$$
where $\Pi_3^Y$ retains only degree-three Hermite polynomials in $Y$ alone, averaging over $X$. Thus $R$ counts **all** cubic terms of the disagreement using $X$, including the pure third Hermite polynomial in $X$.

We evaluate, for every $0\le a\le1$, the sharp constant
$$
 J(a)=\sup_{f,g}\big(c_1-a c_3-a R\big).
$$
The same value holds with the restriction $R=0$ and the ordinary score $c_1-a c_3$. For unrestricted pairs the result is the inequality $c_1-a c_3\le J(a)+aR$. The result allows arbitrary nonlinear dependence on all coordinates at other degrees.

The [scalar Grothendieck duality of Heilman, Jones and Malavolta](https://arxiv.org/pdf/2610.10477) involves the ordinary scores with no correction and ultimately arbitrary higher multipliers. The calculation below solves a restricted optimization. It does not determine the real Grothendieck constant or the unrestricted cubic transition.

## 1. Exact values

Put $A=\sqrt{2/\pi}$ and
$$
 D(x)=(3x-x^3)/\sqrt6,\qquad
 F_\lambda(x)=x-\lambda D(x),\qquad 0\le\lambda\le1/\sqrt6 .
$$
For independent standard normals $X,Z$ and $b\ge0$ put
$$
 U=\operatorname{sgn}(X)\mathbf1_{|F_\lambda(X)|> b|Z|},
 \qquad V=\operatorname{sgn}(Z)\mathbf1_{|F_\lambda(X)|< b|Z|}.
$$
The parameters $m,d,y$ depend on $(\lambda,b)$.
$$
 m=\mathbb E XU,\qquad d=\mathbb E D(X)U,\qquad y=\mathbb E ZV.
$$

**Theorem.**

* For $0\le a\le2/3$, $J(a)=A^2(1-a/6)$.
* For $2/3<a<1$, choose any $0<\lambda<1/\sqrt6$, $b>0$ satisfying
$$
 \lambda m=a d,\qquad b m=a y.\tag{1}
$$
  Such a solution exists, and
$$
 J(a)=m^2-a d^2+a y^2>A^2(1-a/6).
$$
* $J(1)=A^2$.

There is also a sharp constrained value. Choose any $0<b<1/\sqrt6$ for which at $\lambda=b$ one has $d=y$. Then the supremum of $c_1$ subject to $R=c_3=0$ is exactly $m^2$. Mixtures of pairs satisfying $R=0$ with only the averaged cubic coefficient constrained to zero have the same supremum. This formula uses one scalar root and one-dimensional Gaussian integrals. A [numerical illustration](opt11.py) gives $b\approx0.258723$, $m^2\approx0.563234$ and supporting slope $a\approx0.717128$. No numerical estimates are used in the proof.

## 2. A comparison of independent components

An input to the proof is [Galatan, Theorem 1.2(i)](https://hexagonmath.org/pdf/2612.04540). If $P$ is a normalized element of a positive homogeneous Wiener chaos, then
$$
 \mathbb E (|P|-t)_+^2\ge \mathbb E (|Z|-t)_+^2\quad(t\ge0).
$$
We apply this to $P=P(Y)$ independent of $X$. For every $b\ge0$,
$$
 \mathbb E\max(|F_\lambda(X)|, b|P|)\le
 S_\lambda(b):=\mathbb E\max(|F_\lambda(X)|, b|Z|).\tag{2}
$$
Indeed $F_\lambda(x)=c x+k x^3$ with $c=1-3\lambda/\sqrt6\ge1/2$, $k=\lambda/\sqrt6\ge0$. Its absolute value on a normal variable has a smooth decreasing density $p$ on the positive axis by the change of variables formula. For $w\ge0$ the expectation $G(w)=\mathbb E\max(|F_\lambda(X)|,w)$ has $G'(0)=0$ and $G''(w)=p(w)$. Therefore
$$
 G(w)=G(0)+p(0)w^2/2+\tfrac12\int_0^\infty (w-t)_+^2 p'(t)\,dt.
$$
The two substituted arguments have equal second moments, and $p'\le0$ gives (2). Absolute integrability follows from $\int|p'|=p(0)$.

We next prove that $s\mapsto S_\lambda(\sqrt{s})^2$ is concave. First, $F_\lambda(X)$ is a centered Gaussian scale mixture. To see this write $t=x^2$ and $r=F_\lambda(x)^2=t(c+kt)^2$. The density at $\sqrt r$ is proportional to $e^{-t/2}/(c+3kt)$. This is completely monotone in $t$, meaning that its derivatives alternate signs starting with a nonnegative function. The differential operator
$$
 -\frac{d}{dr}=\frac{1}{(c+kt)(c+3kt)}\left(-\frac{d}{dt}\right)
$$
preserves complete monotonicity in $t$ by the product rule. Iteration proves complete monotonicity of the density in $r$. By Bernstein's theorem (Schilling, Song and Vondraček, *Bernstein Functions*, Theorem 1.4) the density at $z$ is a positive mixture of $e^{-s z^2}$. Integration in $z$ and normalization make this a probability mixture of normal densities, with no mass at $s=0$.

The signs of $F_\lambda(X)$ and $Z$ are independent fair signs conditionally on their magnitudes. Thus $S_\lambda(b)=\mathbb E|F_\lambda(X)+bZ|=A\mathbb E\sqrt{W+b^2}$ with $W>0$ the mixing variance. The square divided by $A^2$ is the average over independent copies $W,W'$ of $\sqrt{(W+s)(W'+s)}$ at $s=b^2$. Each such expression is concave by differentiation.

## 3. Global upper bound from a tangent

For general tests put
$$
 m'=\mathbb E Xu,\quad d'=\mathbb E D(X)u,\quad y'=\|\Pi_3^Y v\|_2.
$$
Here primes label candidate moments and do not denote derivatives. We have
$$
 c_1-a c_3-aR\le (m')^2-a(d')^2+a(y')^2.\tag{3}
$$
Also, for every $b'\ge0$,
$$
 |m'-\lambda d'|+b'y'\le S_\lambda(b').
$$
Indeed use (2) with the normalized projection of $v$ onto the cubic chaos in $Y$, choosing the sign of $F_\lambda$ to give the absolute value. The pointwise bound uses $|u|+|v|\le1$. If $y'=0$ the scalar estimate is immediate.

Fix $2/3<a<1$ and a solution of (1). Write $S=S_\lambda(b)=m-\lambda d+b y$. Differentiating the maximum under the expectation gives $S_\lambda'(b)=y$ since ties have probability zero. Concavity gives the tangent bound
$$
 S_\lambda(b')^2\le S(m-\lambda d)+S(y/b)(b')^2 .
$$
Setting $J_0=mS$, (1) gives $J_0=m^2-a d^2+a y^2$ and the right side becomes
$$
 J_0(1-\lambda^2/a)+J_0(b')^2/a.
$$
By maximizing the quotient over $b'\ge0$ (or using the equality case of Cauchy–Schwarz), we get
$$
 \frac{(m'-\lambda d')^2}{1-\lambda^2/a}+a(y')^2\le J_0 .
$$
The denominator is positive. Subtracting $(m')^2-a(d')^2$ from the first term leaves $(a d'-\lambda m')^2/(a-\lambda^2)\ge0$. This proves the desired bound.

For $0<a\le2/3$ use $\lambda=a/\sqrt6$, $b=0$, $m=A$, $d=A/\sqrt6$. The tangent slope in the variable $s$ at zero is $S_\lambda(0)p(0)=S_\lambda(0)A/c$ by the formula for $G$ and $\mathbb E Z^2=1$. Since $c=1-a/2\ge a$, this is at most $mS_\lambda(0)/a$, giving the same proof with $J_0=A^2(1-a/6)$. At $a=0$ the first projection alone suffices. At $a=1$ take $\lambda=0$, giving $S_0(b')^2=A^2(1+(b')^2)$ and $(m')^2+(y')^2\le A^2$.

## 4. Existence and sharpness

For $b>0$ put $w(X)=\exp(-F_\lambda(X)^2/(2b^2))$. By conditioning on $X$ and integrating by parts,
$$
 y=A\mathbb E w,\quad
 m=(A/b)\mathbb E[F_\lambda'(X)w],\quad
 d=\frac{A}{b\sqrt6}\mathbb E[(1-X^2) F_\lambda'(X)w].\tag{4}
$$
Indeed the conditional mean of $U$ is $2\Phi(F_\lambda(X)/b)-1$ with $\Phi$ the standard normal distribution function. The Gaussian adjoint of differentiation sends $1-X^2$ to $3X-X^3$. Thus $d/m<1/\sqrt6$, and
$$
 B(\lambda,b):=b m/y=c+(1-c)\frac{\mathbb E X^2 w}{\mathbb E w}\le1,
$$
strictly for $\lambda>0$, since the weight decreases with $|X|$. As $b\to\infty$, $B\to1$ uniformly in $\lambda$ by dominated convergence along every parameter sequence. As $b\downarrow0$ it extends continuously to $c$, since the normalized weights concentrate at zero. Explicitly $F_\lambda(x)\ge x/2$ for positive $x$, while on $|x|\le b\le1$ the weight is bounded below by a positive constant, giving $\mathbb E X^2w/\mathbb E w=O(b^2)$. The moments $m,d$ are continuous through zero by bounded convergence against their integrable weights.

For fixed $2/3<a<1$, take $T$ sufficiently large that $B(\lambda,T)>a$ throughout. On $[0,1/\sqrt6]\times[0,T]$ use the continuous map
$$
 (\lambda,b)\longmapsto
 \left([a d/m]_{[0,1/\sqrt6]},\ [b+a-B(\lambda,b)]_{[0,T]}\right),
$$
where brackets denote clipping. Here $m>0$. Brouwer's theorem gives a fixed point. The first component cannot be the upper endpoint by $d/m\le1/\sqrt6$. It cannot be zero since at $\lambda=0$ the last expectation in (4) is positive, and $d$ is positive at $b=0$ as well. The second component cannot be $T$ by construction. At $b=0$ the first fixed coordinate would be $a/\sqrt6$, so $B=1-a/2<a$, impossible. Thus the fixed point is interior and solves (1).

The tests $f=U+V$, $g=U-V$ on a grade-one coordinate $X$ and a grade-three coordinate $Z$ realize exactly the moments in (3) without losses, with $R=0$. Indeed $U$ is odd in $X$ and even in $Z$, while $V$ is even in $X$ and odd in $Z$. Thus the cubic projections in the graded space are $dD(X)$ and $y Z$, and the first projections are $mX$ and zero. At $a=1$ simply take $f=\operatorname{sgn} Z$, $g=-f$ on grade three with a separate unused axis $X$.

For ordinary coordinates replace $Z$ by
$$
 Z_N=N^{-1/2}\sum_{i=1}^N Y_{i1}Y_{i2}Y_{i3}
$$
with fresh independent standard normals. The projection of $V$ on each first-degree $Y$ vanishes by flipping the given variable and another in its triple. The first projection of $U$ likewise lies on the $X$ axis. Since $V$ is even in $X$ and has zero conditional linear projections in $Y$ given $X$, its mixed cubic projection vanishes exactly. Hence $R=0$ already for every $N$. At input correlation $t$ the paired sums converge jointly to a Gaussian pair of correlation $t^3$ by the central limit theorem. Threshold boundaries have probability zero for the limiting marginals. Therefore the autocorrelations of $U,V$ converge pointwise. Their power coefficients converge individually by boundedness of the absolute coefficient sums and uniqueness of power series on $(-1,1)$, using subsequence extraction. This proves attainability in the supremum sense.

For $a>2/3$ strict gain over the common sign follows already from $f,g=\operatorname{sgn}(X\pm\epsilon Z)$ in the graded limit. Their correlation is $2\arcsin((t-\epsilon^2t^3)/(1+\epsilon^2))/\pi$. The score equals $A^2(1-a/6+(3a/2-1)\epsilon^2+O(\epsilon^4))$ by expanding the first two coefficients.

Finally set $\lambda=b$. At $b=0$ we have $d>y$. At $b=1/\sqrt6$ we have $d/m<1/\sqrt6$ and $b m/y<1$, so $d<y$. Every intervening root gives (1) with $a=b m/y<1$. Moreover $a>c=1-3b/\sqrt6$ and $b=a d/m<a/\sqrt6$, implying $a>2/3$. Thus the supporting value is $m^2$. If several roots existed, the supporting inequalities obtained at each and the graded candidates at the others would force their $m^2$ values to coincide. But $m$ is strictly decreasing on the diagonal, because the conditional probability of $|U|=1$ at $X=x\ne0$ is strictly increasing in $|x|/b-\operatorname{sgn}(x)D(x)$, which decreases strictly with $b$. Thus there is just one root.

To impose the zero cubic moment in ordinary coordinates, take successively smaller closed intervals around the root on which $d-y$ has opposite signs at the endpoints and $d+y$ is positive throughout. The ordinary $c_3$ scores depend continuously on the diagonal parameter by absence of ties and $L^2$ continuity. They converge to $d^2-y^2$ at both endpoints. For each interval choose $N$ sufficiently large, increasing to infinity, and use the intermediate value theorem to obtain an ordinary pair with $c_3=0$ in it. Moment convergence still holds along these varying parameters by the same joint central limit argument. This proves the stated supremum for single pairs, and averaging the supporting inequality covers mixtures.
