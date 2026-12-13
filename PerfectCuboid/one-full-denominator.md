# One full denominator and one prime-power denominator

**Theorem.** Suppose $D=p^a q^b$ with distinct primes $p,q$ and positive exponents. There is no perfect cuboid of integral body diagonal $D$ whose edge lengths divided by $D$ have reduced denominators

$$
D,\qquad p^a,\qquad p^c q^b,\qquad 0\le c<a.
$$

The proof treats the exponents without any cutoff. The two primes may exchange roles.

## Angular coordinates and the first bound

For the edges $A_j$ and opposite face diagonals $B_j$, one has $A_j^2+B_j^2=D^2$ and $\sum A_j^2=D^2$. The first edge gives a primitive Pythagorean triangle with hypotenuse $D$, so $p,q\equiv1\bmod4$. Choose Gaussian primes $\pi,\rho$ of norms $p,q$ and put

$$
Q=q^b,\qquad X_j+iY_j=\pi^{2j},\qquad U+iV=\rho^{2b}.
$$

For positive indices $X_j,Y_j$ are coprime and individually prime to $p$. Also $U,V$ are coprime and individually prime to $q$. These facts follow from the relatively prime conjugate factors. Write

$$
e^{i\theta}=\pi^2/p,\qquad e^{i\phi}=\rho^{2b}/Q.
$$

The two legs divided by the hypotenuse of a right triangle have the same reduced denominator. For a denominator $p^r q^s$, the two reduced numerators are, up to signs and order, the real and imaginary parts of $\pi^{2r}\rho^{2s}$ with either prime possibly conjugated. This follows by Gaussian unique factorization since the reduced numerator pair is coprime. The real coordinate is odd, the imaginary coordinate even.

Choose conjugates so that the angles for the three numerator pairs are

$$
\alpha_1=a\theta+\phi,\quad \alpha_2=a\theta,\quad
\alpha_3=j\theta+\phi,\qquad j\in\{c,-c\}.
$$

Indeed the first pair fixes the choices and simultaneous conjugation of the third pair can make its $\phi$ sign positive. The second pair needs no sign choice as cosine is even. For $\epsilon_k=1$ on the odd edge and $-1$ on the even edges, the sum of edge squares gives

$$
\sum_{k=1}^3\epsilon_k\cos(2\alpha_k)=-1. \tag{1}
$$

Exactly one edge is odd, by reduction of the sum of squares modulo $4$.

Set $t=a-c>0$. In Gaussian integers, multiply (1) by $2D^2$ and reduce modulo $\bar\pi^{2t}$. The third term has a factor $p^{2t}$. The first two terms, after discarding conjugates divisible by $\bar\pi^{4a}$, give

$$
\bar\pi^{2t}\mid \pi^{4a}(\epsilon_1 \rho^{4b}+\epsilon_2Q^2).
$$

Cancelling $\pi^{4a}\rho^{2b}$ leaves $\rho^{2b}\pm\bar\rho^{2b}$, so $p^{2t}$ divides $U$ or $V$. Both are nonzero and smaller than $Q$ in absolute value. In particular

$$
p^{2t}<Q. \tag{2}
$$

## Combining the two terms containing $\phi$

Let $h=a-j$, $k=a+j$, so both are positive. Define $W+iZ=\pi^{2k}\rho^{4b}$. Since $\rho,\bar\rho$ are nonassociate and $p\ne q$, neither $W$ nor $Z$ is divisible by $q$.

If the first and third edges have opposite parities, (1) and the difference of cosines give $|\sin(h\theta)\sin(k\theta+2\phi)|=\sin^2(a\theta)$. If both are even, the sum of cosines gives $\cos(h\theta)\cos(k\theta+2\phi)=\cos^2(a\theta)$. Clearing denominators with $h+k=2a$ yields respectively

$$
|Y_h Z|=Q^2Y_a^2,\qquad X_h W=Q^2 X_a^2. \tag{3}
$$

Write $R+iS=\pi^h$. The two factors $R,S$ are coprime, nonzero and of opposite parity, so $R+S,R-S$ are also coprime. Since $Y_h=2RS$ and $X_h=(R+S)(R-S)$, equation (3) forces $Q^2$ to divide one of $R,S,R+S,R-S$. Consequently

$$
p^{4t}<Q^2\le\sqrt{2}\,p^{h/2}.
$$

Squaring and using $p>2$ gives $h\ge8t$. Thus $h$ cannot equal $a-c=t$. We have $h=a+c=2a-t$ and $c>0$.

## The sine case

Let $L$ be the absolute value of the member of $R,S$ prime to $q$ in the first equation of (3). Then $L\mid Y_a^2$. Both $R,S$ are prime to $p$. As $\pi^{2a}=(R+iS)\pi^t$, every common divisor of $L,Y_a$ divides a coordinate of $\pi^t$, by taking imaginary parts and using $\gcd(R,S)=1$. Neither coordinate vanishes. Thus

$$
L\le\gcd(L,Y_a)^2\le p^t.
$$

To finish, a lower bound for $L$ must account for the possibility that $h$ is odd. Instead of treating $p^h$ as a square, we use the primitive-divisor argument below for odd $h$.

If $h$ is even, then $L^2\ge p^h-(p^{h/2}-1)^2>p^{h/2}$, impossible since $h\ge8t$.

For odd $h$, put $g=\gcd(h,a)=\gcd(t,a)$ and $n=h/g$. This is odd and at least $9$. For $\alpha=\pi^g$ and $\gamma=\bar\pi^g$ or $-\bar\pi^g$, the pair is a Lehmer pair. Indeed, its entries are algebraic integers with ratio not a root of unity. The integers $(\alpha+\gamma)^2$ and $\alpha\gamma$ are nonzero and coprime, the former being $4$ or $-4$ times the square of a coordinate of $\pi^g$ and the latter $\pm p^g$. The two numbers

$$
L_n(\alpha,\gamma)=\frac{\alpha^n-\gamma^n}{\alpha-\gamma}
$$

divide $S$ and $R$, respectively. By the primitive-divisor argument below each has a prime divisor not dividing $Y_a$. This contradicts (3), as $R,S$ cannot both have $q$ as a factor.

## The cosine case

If $\gcd(X_h,X_a)=1$, the second equation in (3) and $q\nmid W$ imply $|X_h|=Q^2$. When $h$ is even, writing $R+iS=\pi^h$ gives $R^2+S^2=p^h$, a square, and $|R^2-S^2|=Q^2$. Their product contradicts Fermat's theorem on nonzero differences of fourth powers.

In all remaining cases $n=h/g$ is odd, with $g=\gcd(h,a)=\gcd(t,a)$ as above. This is automatic if $h$ is odd. If $\ell\mid\gcd(X_h,X_a)$ is prime, it is odd and distinct from $p$. Reducing modulo a prime above $\ell$ gives

$$
((\pi/\bar\pi)^{2g})^{h/g}=((\pi/\bar\pi)^{2g})^{a/g}=-1.
$$

Thus $h/g$ and $a/g$ have the same parity and are coprime. This proves the assertion. Since $g\le t$, we have $n\ge9$.

Put $\zeta=(1+i)/\sqrt2$, $\alpha=\zeta\pi^g$ and $\gamma=\bar\alpha$ or $-\bar\alpha$. These are again Lehmer pairs. With $\pi^g=u+iv$, their parameters $((\alpha+\gamma)^2,\alpha\gamma)$ are

$$
(2(u-v)^2,p^g),\qquad (-2(u+v)^2,-p^g).
$$

Here $u,v$ are coprime and of opposite parity, and $p\nmid u\pm v$ by $u^2+v^2=p^g$. The fourth power of the ratio retains distinct Gaussian primes in numerator and denominator. As $\zeta^n=(\pm1\pm i)/\sqrt2$, the two Lehmer numbers $L_n$ divide the two different factors $R+S,R-S$ of $X_h$. This follows by taking the real and imaginary parts of $\zeta^n(R+iS)$ and cancelling the common $\sqrt2$ or $i\sqrt2$ in the quotient defining $L_n$.

Each of those factors therefore has a prime divisor not dividing $X_a$ by the argument below. This again contradicts (3), since the factors are coprime and $Q$ has only one prime divisor.

## Primitive divisors in both applications

For the four Lehmer pairs above, the odd index $n$ is at least $9$. The Bilu–Hanrot–Voutier theorem gives a primitive prime divisor beyond index $30$. For odd indices from $9$ to $29$, the exceptional pairs listed in [Lemma 2.1 here](https://arxiv.org/pdf/2210.00561#page=4) have $|\alpha\gamma|\le4$, calculated as one fourth of the absolute difference of the listed parameters. Our pairs have $|\alpha\gamma|=p^g\ge5$.

Take a primitive prime divisor $\ell$ of $L_n$. In either application $\ell\ne p$ since the factors of $X_h$ and $Y_h$ are prime to $p$. Reduce modulo a prime above $\ell$ in the field of the pair. The unit $\alpha/\gamma$ has order exactly $n$. Indeed primitivity excludes factors of $(\alpha^2-\gamma^2)^2$ as well as earlier Lehmer numbers, and any proper divisor of $n$ is odd. But if $\ell$ divided $X_a$ or $Y_a$, then $(\pi/\bar\pi)^{4a}=1$ by the real or imaginary part of $\pi^{2a}$. Thus

$$
(\alpha/\gamma)^{4a/g}=(\pi/\bar\pi)^{4a}=1
$$

for both types of pair. This is impossible since $\gcd(n,4a/g)=1$. $\square$

## Sources and scope

For the common-hypotenuse setting see [Korec](https://www.dml.cz/handle/10338.dmlcz/132903) and the [AMRAL study](https://amral.evemisslab.com/en/perfect-cuboid/papers/body-diagonal-factorization/). The primitive-divisor theorem and tables are due to Bilu, Hanrot and Voutier, *Existence of primitive divisors of Lucas and Lehmer numbers*, J. reine angew. Math. **539** (2001), 75–122. See [Conrad, Theorem A.1](https://kconrad.math.uconn.edu/ross2007/descent.pdf) for Fermat's descent.

This mathematical proof is informal. No priority claim or machine verification is asserted.
