# Integral marks on an equal-diagonal determinant

Consider the integral matrices $B=(x_{ij})$ of size three with a common diagonal entry $t$ and rank at most one. For integers $a,b,\lambda$ define the degree

$$
d(B)=a x_{12}+b x_{23}+\lambda t.
$$

These two off-diagonal entries form a directed path. The case of reciprocal entries would instead impose $x_{12}x_{21}=t^2$. Here the path gives a different divisibility problem.

**Theorem 1.** Suppose $a,b$ are nonzero and $\lambda$ is a nonzero multiple of $\operatorname{lcm}(|a|,|b|)$. Then degree one occurs exactly in the following cases.

* At least one of $|a|,|b|$ equals one.
* The absolute values are two and three in either order, and $|\lambda|=6$.

**Theorem 2.** For every integer $m\ge2$, take $a=m$, $b=m+1$ and $\lambda=m(m+1)m!$. The least positive degree is exactly $m$. Degree one is attainable over the $p$-adic integers for every prime $p$ and modulo every positive integer.

These statements concern the integral gradient locus of the seven-variable polynomial $\det B$. Indeed, its six off-diagonal derivatives and its diagonal derivative vanish precisely when the adjugate is diagonal of trace zero. Rank two would force a diagonal rank-one matrix with nonzero trace. Rank three is excluded by Euler's identity, and rank at most one makes all cofactors vanish. No geometric realization theorem is required for this arithmetic description.

## A descent estimate

Let $M,N,H$ be nonzero integers with $M\mid H$ and $N\mid H$. Suppose

$$
M u^2+Huw+N w^2=e,\qquad 0<|e|<\min(|M|,|N|).
$$

Choose a solution minimizing $X+Y$, where $X=|M|u^2$, $Y=|N|w^2$. Neither variable can vanish. The second root in $u$ is the integer $u'=-u-Hw/M$. Since $Muu'=Nw^2-e$, minimality gives $X\le Y+|e|$. Interchanging variables gives $|X-Y|\le|e|$. Hence for $s=\min(X,Y)$,

$$
\frac{H^2}{|MN|}\le\frac{(X+Y+|e|)^2}{XY}
\le\frac{(2s+2|e|)^2}{s^2}<16.
$$

When $|e|=1$, the ratio is an integer because it is $|(H/M)(H/N)|$. If $X=Y=s$, the sharper bound is $(2s+1)^2/s^2\le25/4$. Otherwise it is $(2s+2)^2/(s(s+1))\le6$. In either case

$$
H^2/|MN|\le6.
$$

## Proof of Theorem 1

An integer rank-one matrix factors as an integral column times an integral row. Take a primitive generator of the rational column line. Its nonzero coordinates have greatest common divisor one, so any integral vector on that line has an integral coefficient by Bézout. Write the column as $(\alpha,A,*)^\top$ and the row as $(*,B_2,\beta)$. Then

$$
t=A B_2,\quad x_{12}=\alpha B_2,\quad x_{23}=A\beta.
$$

If $t=0$ at least one of the two path entries vanishes. A unit coefficient suffices by using a single off-diagonal entry. Thus assume $|a|,|b|\ge2$ and $t\ne0$.

Degree one requires $\gcd(a,b)=1$ since any common divisor also divides $\lambda$. It also requires $\gcd(\alpha,A)=\gcd(\beta,B_2)=1$. Because $\alpha$ and $\beta$ divide $t$ by the two other diagonal equations, write $B_2=\alpha r$, $A=\beta s$ with nonzero integers $r,s$. The degree equation becomes

$$
a r\alpha^2+\lambda rs\alpha\beta+b s\beta^2=1.
$$

Apply the descent with $M=ar,N=bs,H=\lambda rs$. Coprimality implies $ab\mid\lambda$, so

$$
6\ge \frac{\lambda^2 |rs|}{|ab|}\ge |ab|\ge6.
$$

This forces the second case. For sufficiency set $r=-\operatorname{sgn}(a)$, $s=-\operatorname{sgn}(b)$, $\alpha=1$ and $\beta=\operatorname{sgn}(\lambda rs)$. The two square terms sum to $-5$ and the cross term is six. The matrix

$$
(\alpha,\beta s,\alpha rs)^\top(\beta rs,\alpha r,\beta)
$$

has all required entries and degree one.

## Proof of Theorem 2

The degrees $m$ and $m+1$ are realized by single entries. At every prime one of these is a unit, and scaling that matrix by the inverse gives a local solution. Combine solutions modulo prime powers by the Chinese remainder theorem. All the minor equations and diagonal equations are preserved.

Suppose $0<d<m$. As before $t\ne0$. Set $g=\gcd(\alpha,A)$, $h=\gcd(\beta,B_2)$, taken positive. Then $gh\mid d$ and we can write

$$
\alpha=gU,\quad A=gV,\quad \beta=hW,\quad B_2=hZ,
\qquad \gcd(U,V)=\gcd(W,Z)=1.
$$

The diagonal equations yield $U\mid hZ$ and $W\mid gV$. Put $h_0=\gcd(U,h)$ and $g_0=\gcd(W,g)$. Write $U=h_0u$, $W=g_0w$, $Z=ur$, $V=ws$ for nonzero integers $u,w,r,s$. This gives

$$
\frac d{gh}=a h_0 r u^2+\lambda rsuw+b g_0 s w^2.
$$

Here $g_0 h_0\mid gh\mid d$, so both $g_0$ and $h_0$ divide $m!$. The cross coefficient is a multiple of each square coefficient. The left side is positive and smaller than either absolute square coefficient, so descent applies. Yet

$$
\frac{\lambda^2|rs|}{ab h_0g_0}
\ge m(m+1)\frac{(m!)^2}{m-1}\ge24,
$$

a contradiction. This proves the claimed minimum.

## Scope

Divisibility of the cross coefficient enables the integral second-root operations. The proof gives a complete unit criterion under the stated coefficient restriction and makes no decision claim for arbitrary seven-variable cubics or arbitrary marks on this determinant.
