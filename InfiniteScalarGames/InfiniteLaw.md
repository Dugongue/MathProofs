# A sharp negative cubic game through three fifths

Let $\Pi_j$ denote orthogonal projection onto total Hermite degree $j$ in standard Gaussian space. Put $A=\sqrt{2/\pi}$. For every $0\le a\le3/5$ we have
$$
 \boxed{\sup_{n,f,g}\langle f,(\Pi_1-a\Pi_3)g\rangle
       =\frac{2}{\pi}(1-a/6)}
$$
where $f,g$ are arbitrary measurable functions on $\mathbb R^n$ valued in $[-1,1]$. The same holds with countably many independent inputs by approximation using conditional expectations. Common signs of a linear coordinate attain equality. At $a=3/5$ the value is $9/(5\pi)$.

This extends the range through $13/25$ in *An exact scalar Gaussian game with a negative cubic coefficient*. Two ingredients give the improvement. We use [Galatan's sharp moment comparison, Theorem 1.1](https://hexagonmath.org/pdf/2612.04540) for large disagreement. For small disagreement we adjust the second conditional moment by the zeroth one and retain the two odd moments as a vector. The estimates below include all input dimensions. They give no matching value for the infimum over games in [Heilman, Jones and Malavolta's duality theorem](https://arxiv.org/pdf/2610.10477).

## Reducing to small disagreement

A sign of a standard normal coordinate has first normalized Hermite coefficient $A$ and third coefficient $-A/\sqrt6$, proving the lower bound. The upper bound at zero follows by estimating a first moment along its own direction. By interpolation it suffices to set $a=3/5$.

We may take $f,g$ to be odd signs by successively optimizing each side. Write $u=(f+g)/2$, $v=(f-g)/2$ and rotate so that $\Pi_1u=A(1-z)X$ with $X$ the first normal coordinate, $0\le z\le1$. Write $Y$ for all remaining coordinates. Since $|u|+|v|=1$ and $\mathbb E|X|^3=2A$,
$$
 M:=\mathbb E |X||v|\le Az,
 \qquad
 \|\Pi_3u\|_2^2\ge A^2(1-3z)_+^2/6.
$$
The first inequality follows from $\mathbb E Xu=A(1-z)$ and the second by testing against $(3X-X^3)/\sqrt6$. Put
$$
 W=\|\Pi_3v\|_2^2-a^{-1}\|\Pi_1v\|_2^2.
$$
Our score equals $\|\Pi_1u\|_2^2-a\|\Pi_3u\|_2^2+aW$. Thus it is enough to prove
$$
 W/A^2\le L(z):=\tfrac53(2z-z^2)-\tfrac16+(1-3z)_+^2/6.
$$
Galatan's theorem gives $\mathbb E|\Pi_3 v|\le A\|\Pi_3v\|_2$, so pairing with $v$ gives $W\le A^2$. This suffices for $z\ge0.453$, since $L$ is increasing and $L(0.453)>1$. Up to $0.453$ the ratio $L(z)/z$ for $z>0$ decreases on each side of $1/3$ and is continuous there, with $L(0.453)/0.453>2.204$. Hence the following estimate suffices.
$$
 W\le2.204 A M. \tag{1}
$$

## Conditional moments

For fixed $Y$ let $m_j=\mathbb E_X X^jv$, $h_j=\mathbb E_X[\mathrm{He}_j(X)v]/\sqrt{j!}$ with probabilists' Hermite polynomials. Denote degree projection in $Y$ by $P_j$. Then
$$
 W=\sum_{j=0}^3\|P_{3-j}h_j\|_2^2
 -a^{-1}(\|P_1m_0\|_2^2+\|P_0m_1\|_2^2).
$$
Use $\|P_3m_0\|_2^2\le\|m_0\|_2^2-\|P_1m_0\|_2^2$. Choose
$$
 \theta=0.35,\qquad c=0.55,\qquad C=2.17 .
$$
Since $h_2=(m_2-m_0)/\sqrt2$, completing the square in $P_1m_0$ gives
$$
 \|P_1 h_2\|_2^2-(1+a^{-1})\|P_1m_0\|_2^2
 \le c\|m_2-\theta m_0\|_2^2 .
$$
Indeed the coefficient required is $(1+a)/(2+2a-a(1-\theta)^2)<c$. Bounding the remaining projections by the full norms gives
$$
 W\le\mathbb E_Y[m_0^2+c(m_2-\theta m_0)^2+h_1^2+h_3^2].\tag{2}
$$

Let $d\nu(x)=Ae^{-x^2/2}dx$ on $x>0$, with cumulative distribution $F$. For the fixed slice write $e,o$ for the even and odd parts of $v$ in $X$ and $w(x)=(|v(x,Y)|+|v(-x,Y)|)/2$. Then $|e|,|o|\le w$, $|e|+|o|\le1$ and $e^2+o^2\le w$. Put
$$
 k(x)=(x^2-\theta)_+,\qquad H(x)=1+c\theta(\theta-x^2)_+,
 \qquad D(x)=CAx-2H(x)F(x).
$$
Here $D(x)>0$ since $F(x)\le Ax$ and $2(1+c\theta^2)<C$.

The even moment squares in (2) integrate the kernel $1+c(x^2-\theta)(y^2-\theta)$ against $e(x)e(y)d\nu(x)d\nu(y)$. On $x>y>0$ its absolute value is bounded by
$$
 H(x)+c k(x)k(y)+c\theta(x^2-R)_+,
 \qquad R=\theta+2/(c\theta).
$$
Indeed when the two factors have opposite signs, the excess of the absolute value over one is at most $(c\theta(x^2-\theta)-2)_+$. The equal-sign cases follow directly. On this same triangle
$$
 H(x)|e(x)e(y)|+|o(x)o(y)|\le H(x)w(x).
$$
Integrating over both triangles, we obtain
$$
 m_0^2+c(m_2-\theta m_0)^2+\left(\int|o|\,d\nu\right)^2
 \le 2\int HFw\,d\nu+c\left(\int k|e|\,d\nu\right)^2+E,
$$
where $E=2c\theta\int(x^2-R)_+ |e|\,d\nu\int |e|\,d\nu$. Put $m=\int x w\,d\nu$. The same triangle argument gives $(\int |e|\,d\nu)^2\le2Am$. By Cauchy–Schwarz,
$$
 E\le2c\theta\sqrt{16e^{-R/2}/R}\,Am<0.034 A m,
$$
using $\int (x^2-R)_+^2 x^{-1}d\nu\le8A e^{-R/2}/R$ by substitution of $x^2$.

## Directional estimates

We use the two finite integral checks below. Let $b=0.7$ and take the 29 integer pairs
$$
 -10\le p\le10,\quad 0\le q\le4,\quad |p|=10\ \text{or}\ q=4.
$$
With $J_{p,q}(x)=x|p+q(x^2-3)|/\sqrt{p^2+6q^2}$ the checks give
$$
 c\int k^2/D\,d\nu<1,\qquad
 b^2+\int (J_{p,q}-b)_+^2/D\,d\nu<0.98. \tag{3}
$$
The first gives $c(\int k|e|\,d\nu)^2\le\int D e^2\,d\nu$. For the second, project $(h_1,h_3)$ onto the unit direction proportional to $(p,\sqrt6q)$. The absolute projection is at most $\int J_{p,q}|o|\,d\nu$. Splitting at $b$ and applying Cauchy–Schwarz twice bounds its square by
$$
 0.98\left[\left(\int |o|\,d\nu\right)^2+\int D o^2\,d\nu\right].
$$
Some tested projection has squared length at least $0.98(h_1^2+h_3^2)$. Indeed after a possible reversal extend the direction of the moment vector to the boundary $|p|=10$ or $q=4$ in the indicated half rectangle. Its norm there is at least $4\sqrt6$. Round the free coordinate to a nearest integer, moving by at most $\sqrt6/2$ in the scaled plane. The squared sine of the angle is at most $1/64$ by distance to the rounded line. The zero vector is immediate.

Combining the bounds leaves the bracket in (2) at most
$$
 \int(2HF+D)w\,d\nu+0.034 A m=2.204 A m.
$$
Averaging proves (1) and hence the theorem.

## Reproduction of (3)

The [exact checker](infinite_law.py) uses integer and rational operations. Set $t=x^2/2$ and $U(t)=\int_0^1e^{-tu^2}du$. Then $F(x)=AxU(t)$. Both integrals in (3), including the factor $c$ in the first, use the weight
$$
 \frac{e^{-t}}{C-2H(\sqrt{2t})U(t)}\,dt
$$
times respectively
$$
 c\frac{(2t-\theta)_+^2}{2t},
 \qquad
 \left(\frac{|p+q(2t-3)|}{\sqrt{p^2+6q^2}}-\frac b{\sqrt{2t}}\right)_+^2.
$$
Use intervals of length $1/64$ to twelve. Bound the reciprocal denominator at the left endpoint by monotonicity, freezing $U$ at four for later intervals. Use the increasing first factor at the right endpoint. For the second use the larger endpoint absolute numerator and the right endpoint for the subtracted term. Above twelve bound these factors by $2ct$ and $1+t^2$ respectively, the latter by Cauchy–Schwarz in the scaled plane. Their weight numerators integrate on this tail to at most $26ce^{-12}$ and $171e^{-12}$ respectively.

For $U$ integrate the degree 20 Taylor upper bound on $e^{-tu^2}$ termwise. To bound $e^{-t}$ use fourth powers of degree 20 and 21 Taylor bounds at $t/4$. The lower polynomial is positive on this range by the remainder bound $3^{22}/22!$. The checker rounds positive upper estimates upward at the indicated precision. It also verifies the numerical comparisons for $E$ and $L$.

The interval from $3/5$ to the local instability at $2/3$ remains open in this analysis. No value of the unrestricted real Grothendieck constant follows from this particular game.
