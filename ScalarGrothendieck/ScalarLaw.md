# An exact scalar Gaussian game with a negative cubic coefficient

Let $\Pi_j$ denote orthogonal projection to total Hermite degree $j$ in standard Gaussian space. Put $A=\sqrt{2/\pi}$ and let
$$
 V(a)=\sup_{n,f,g}\langle f,(\Pi_1-a\Pi_3)g\rangle
$$
where $f,g$ are any measurable functions on $\mathbb R^n$ valued in $[-1,1]$. The output dimension is one. The input dimension is unrestricted.

**Theorem.** For $0\le a\le13/25$,
$$
 V(a)=\frac2\pi(1-a/6).
$$
A common homogeneous halfspace sign attains the supremum. For every $a>2/3$ the same formula is strictly below the supremum.

In particular all mixtures of Gaussian rounding pairs with mean cubic coefficient zero have mean linear coefficient at most $137/(75\pi)$. In the [Gaussian dual formulation of Heilman, Jones and Malavolta](https://arxiv.org/pdf/2610.10477), the value $1/K$ for the real Grothendieck constant minimizes the scalar game over the full allowed multiplier sequence. The theorem evaluates a family of individual games in this formulation. The resulting lower bound on $K$ is weaker than the best known bounds. For background on cubic perturbations see also [Jones and Malavolta](https://arxiv.org/abs/2603.30039).

## Reduction to a disagreement estimate

A common sign $\operatorname{sgn}X$ on a standard normal coordinate gives first moment $A$ and third normalized Hermite moment $-A/\sqrt6$. Its score is the stated formula. The bound at $a=0$ follows by taking the first moment along its own direction on each side. By linear interpolation it is enough to prove the upper bound at $a=13/25$. Use this value henceforth until the last section.

It suffices to consider odd signs. Taking odd parts preserves the score, and successively optimizing each side gives odd signs by the oddness of the multiplier output. Write
$$
 u=(f+g)/2,\qquad v=(f-g)/2 .
$$
We have $|u|+|v|=1$, with $|v|$ the indicator of disagreement. Rotate the coordinates so $\Pi_1u=A(1-z)X$ for the first coordinate $X$, where $0\le z\le1$. If $\Pi_1u=0$ choose any direction. Denote the remaining independent Gaussian variables by $Y$. We have
$$
 M:=\mathbb E|X||v|\le\mathbb E|X|(1-u\operatorname{sgn}X)=Az.
$$
Since $\mathbb E X^3 u\le2A$, projection onto $(X^3-3X)/\sqrt6$ gives $\|\Pi_3 u\|_2^2\ge A^2(1-3z)_+^2/6$, where $t_+=\max(t,0)$. The game score is
$$
 \|\Pi_1u\|_2^2-a\|\Pi_3u\|_2^2+a W,
 \qquad W=\|\Pi_3v\|_2^2-a^{-1}\|\Pi_1v\|_2^2.
$$
Thus the goal reduces to
$$
 W/A^2\le (2z-z^2)/a-1/6+(1-3z)_+^2/6.\tag{1}
$$

## A uniform weighted estimate for the cubic term

We prove $W\le C A M$ for $C=2.61$. Conditional on $Y$, set
$$
 m_j(Y)=\mathbb E_X[X^j v(X,Y)],\qquad
 h_j(Y)=\mathbb E_X[\mathrm{He}_j(X)v(X,Y)]/\sqrt{j!},
$$
where $\mathrm{He}_j$ denotes the probabilists' Hermite polynomial. Write $P_j$ for degree projection in $Y$. The tensor expansion gives
$$
 W=\sum_{j=0}^3\|P_{3-j}h_j\|_2^2
       -a^{-1}(\|P_1m_0\|_2^2+\|P_0m_1\|_2^2).
$$
Use $\|P_3m_0\|_2^2\le\|m_0\|_2^2-\|P_1m_0\|_2^2$ and $h_2=(m_2-m_0)/\sqrt2$. Completing the square gives
$$
 \tfrac12\|P_1(m_2-m_0)\|_2^2-(1+a^{-1})\|P_1m_0\|_2^2
 \le\frac{1+a}{2+a}\|m_2\|_2^2 .
$$
Bounding the other projected norms by their full norms yields
$$
 W\le\mathbb E_Y\left[m_0^2+\frac{1+a}{2+a}m_2^2+h_1^2+h_3^2\right]. \tag{2}
$$

For fixed $Y$ let $e,o$ be the even and odd parts of $v$ in $X$. Write $w(x)=(|v(x,Y)|+|v(-x,Y)|)/2$ and use the law $d\nu(x)=A e^{-x^2/2}dx$ of $|X|$ on $x>0$, with cumulative distribution $F(x)$. Thus $|e|,|o|\le w$, $|e|+|o|\le1$, and $e^2+o^2\le w$. The key estimate retaining both parities is
$$
 m_0^2+\left(\int |o|\,d\nu\right)^2\le 2\int F(x)w(x)\,d\nu(x).
$$
Indeed on the triangle $x>y$ the integrand $e(x)e(y)+|o(x)o(y)|$ is at most $w(x)(|e(y)|+|o(y)|)\le w(x)$. Use symmetry on the other triangle.

Set $D(x)=CAx-2F(x)>0$ and $J(x)=x\sqrt{1+(x^2-3)^2/6}$. We use
$$
 \int\frac{x^4}{D(x)}\,d\nu(x)<\frac{2+a}{1+a},\qquad
 \int\frac{(J(x)-3/5)_+^2}{D(x)}\,d\nu(x)<16/25.\tag{3}
$$
By Cauchy–Schwarz applied to $m_2=\int x^2 e\,d\nu$, its term in (2) is at most $\int D e^2\,d\nu$. For the odd moments the triangle inequality gives
$$
 \sqrt{h_1^2+h_3^2}\le\int J|o|\,d\nu
 \le\frac35\int|o|\,d\nu+\frac45\sqrt{\int D o^2\,d\nu}.
$$
Squaring and using Cauchy–Schwarz in two dimensions bounds their contribution by $(\int|o|\,d\nu)^2+\int D o^2\,d\nu$. Hence the bracket in (2) is at most $\int(2F+D)w\,d\nu$. Averaging proves $W\le CAM$.

### Verification of the two integrals

The [rational checker](scalar_law.py) verifies (3) as follows. Put $t=x^2/2$, $H(t)=\int_0^1 e^{-tu^2}du$. Then $F(x)=Ax H(t)$. The integrals become
$$
 \int_0^\infty\frac{2t e^{-t}}{C-2H(t)}dt,
 \quad
 \int_0^\infty\frac{e^{-t}}{C-2H(t)}
 \left(\sqrt{1+(2t-3)^2/6}-\frac{3}{5\sqrt{2t}}\right)_+^2dt .
$$
For the first use intervals of length $1/8$ to four, then one tail interval. On each, bound the reciprocal denominator by its value at the left endpoint and integrate the remaining weight exactly. For the second use intervals of length $1/32$ to twelve. Use the same denominator bound, freezing it at four for later intervals. Bound the first square root by the larger endpoint value and the subtracted fraction from below at the right endpoint. Above twelve the squared expression is at most $1+t^2$, giving a weight tail at most $171e^{-12}$. Square roots are rounded up to the next millionth as needed. The degree 20 and 21 Taylor polynomials bound $e^{-t}$ above and below for nonnegative $t$ by Taylor's remainder. For $H$ integrate the upper polynomial in $tu^2$ termwise. The checker uses fourth powers of bounds at $t/4$ in the second integral, where the lower polynomial is positive on the required range (the error is at most $3^{22}/22!$).

## Finishing the scalar inequality

For $0\le z\le9/20$, (1) follows from $W/A^2\le Cz$. Indeed the right side of (1) divided by $z$ is $2/a-1+(3/2-1/a)z$ up to $1/3$ and $(2-z)/a-1/(6z)$ thereafter. Both are decreasing on the indicated ranges and both endpoint values exceed $C$.

For $9/20\le z\le1$ use $W\le\mathbb E|v|$. Given $M\le Az$, this last probability is at most $F(t)$ where $z=1-e^{-t^2/2}$, taking $t=\infty$ at $z=1$. Indeed $|v|$ is most economical on the set $|X|\le t$, as seen by integrating $(|X|-t)(|v|-\mathbf1_{|X|\le t})\ge0$. We have
$$
 F(t)^2\le A^2(2z-z^2/3).
$$
Both sides vanish at zero and comparing derivatives reduces to $F(t)/(At)\le1-z/3$. This follows by integrating $e^{-t^2 u^2/2}\le1-zu^2$ for $0\le u\le1$ by convexity.

It remains to check $B(z)=[(2z-z^2)/a-1/6]^2-(11/7)(2z-z^2/3)>0$, since $1/A^2=\pi/2<11/7$ and the first bracket is positive. The polynomial is positive at both endpoints and $B'(9/20)>0$, as verified in the checker. Its derivative is concave on this interval by $B'''(z)\le0$, so the minimum occurs at an endpoint. This proves (1).

## A perturbation above the range

Take independent standard normals $X,Y$ and $P=(Y^3-3Y)/\sqrt6$. For $f,g=\operatorname{sgn}(X\pm\epsilon P)$ with $\epsilon>0$, we have $u=\operatorname{sgn}(X)\mathbf1_{|X|>\epsilon |P|}$ and $v=\operatorname{sgn}(P)\mathbf1_{|X|<\epsilon |P|}$ up to null sets. Then
$$
 \|\Pi_1u\|_2^2=A^2(1-\epsilon^2)+O(\epsilon^4),\qquad
 \|\Pi_3u\|_2^2=A^2(1-3\epsilon^2)/6+O(\epsilon^4).
$$
Indeed $\mathbb E_X Xu=Ae^{-\epsilon^2 P^2/2}$ and $\mathbb E_X(X^3-3X)u=A(\epsilon^2P^2-1)e^{-\epsilon^2P^2/2}$. The only other possible cubic moment uses $X(Y^2-1)$ and is $O(\epsilon^2)$. Also $\mathbb E_X v=A\epsilon P+O(\epsilon^3|P|^3)$, so $\|\Pi_1v\|_2=O(\epsilon^3)$ by orthogonality and $\|\Pi_3v\|_2^2\ge A^2\epsilon^2+O(\epsilon^4)$ by testing against $P$. Thus the gain over common signs is at least $A^2(3a/2-1)\epsilon^2+O_a(\epsilon^4)$. This proves strict improvement for $a>2/3$. The transition between $13/25$ and $2/3$ remains undetermined.
