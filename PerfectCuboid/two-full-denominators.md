# Two full edge denominators on a two-prime diagonal

Let $D$ be the integral body diagonal of a perfect cuboid, whose positive edges $A_1,A_2,A_3$ and three face diagonals are all integers. The **denominator of an edge** here means the denominator of $A_j/D$ in lowest terms.

**Theorem.** Let $D=p^a q^b$ with distinct primes $p,q$ and positive exponents. There is no such cuboid with edge denominators

$$
D,\quad D,\quad p^c,\qquad 1\le c\le a.
$$

The roles of the primes can of course be interchanged. This excludes the indicated denominator patterns for all exponents. The argument does not settle the other patterns.

## The two full representations

Write $B_j$ for the face diagonal opposite $A_j$. Thus $A_j^2+B_j^2=D^2$ and $\sum A_j^2=D^2$. A full denominator gives a primitive right triangle of hypotenuse $D$, so both primes are $1\bmod 4$. Choose Gaussian primes $\pi,\rho$ of norms $p,q$ and put

$$
X_r+iY_r=\pi^{2r},\qquad U+iV=\rho^{2b},\qquad Q=q^b.
$$

Each pair of coordinates is coprime, with odd first coordinate and even second coordinate, and neither coordinate vanishes. For example, a common divisor of $X_r,Y_r$ would divide both $\pi^{2r}$ and $\bar\pi^{2r}$. The same coprimality rules out zero coordinates. Both coordinates are prime to $p$ in the first pair and to $q$ in the second.

Up to signs and interchange of legs, the two primitive representations of $D^2$ as a sum of squares must be the ones obtained from $\pi^{2a}\rho^{2b}$ and $\pi^{2a}\bar\rho^{2b}$. Indeed, unique factorization allows only those choices up to conjugation and units, since neither rational prime divides a primitive Gaussian numerator. The two edges cannot use the same representation. Equal edges would have an irrational face diagonal, and complementary edges leave zero length for the third. For the third edge, $B_3/D$ has the same reduced denominator as $A_3/D$ by the sum of two squares identity. The reduced numerator pair therefore comes from $\pi^{2c}$.

Set

$$
C_r=\frac{X_r^2-Y_r^2}{p^{2r}},\quad S_r=\frac{2X_rY_r}{p^{2r}},
\qquad C'=\frac{U^2-V^2}{Q^2},\quad S'=\frac{2UV}{Q^2}.
$$

The three numbers $(A_j^2-B_j^2)/D^2$ sum to $-1$. They are $C_aC'\pm S_aS'$ and $C_c$, each with an additional sign according as the chosen edge is odd $(+)$ or even $(-)$. There is exactly one odd edge since $D^2\equiv1\bmod 4$. Consequently, writing $t=a-c$, we have one of two equations.

* If the two full edges have opposite parities then

$$
4|X_a Y_a UV|=p^{2t}Q^2 Y_c^2. \tag{1}
$$

* If both full edges are even then

$$
(X_a^2-Y_a^2)(U^2-V^2)=p^{2t}Q^2 X_c^2. \tag{2}
$$

## Opposite parities

Equation (1) gives $Q^2\mid X_aY_a$. Exactly one coordinate absorbs $Q^2$. Call the absolute value of the other coordinate $L$. Since $L$ is odd or even but prime to $pq$, equation (1) implies $L\mid Y_c^2$.

If $t>0$, then $p^{2t}$ divides one of $U,V$, so $p^{2t}<Q$ and $p^{4t}<Q^2<p^a$. Every common divisor of $L,Y_c$ divides $X_t$ or $Y_t$ according to which coordinate $L$ represents, by multiplying $\pi^{2c}\pi^{2t}$ and using $\gcd(X_c,Y_c)=1$. Hence

$$
L\le \gcd(L,Y_c)^2\le p^{2t}.
$$

Yet $L^2\ge p^{2a}-(p^a-1)^2>p^a$, a contradiction.

If $t=0$, cancellation gives $4|X_a UV|=Q^2|Y_a|$. Coprimality now gives $|X_a|=Q^2$ and $|Y_a|=4|UV|\le 2 Q^2$. Writing $\pi^a=r+is$, the factors $r+s,r-s$ are coprime odd integers. Since $|r^2-s^2|=Q^2$ is a prime power, their absolute values are $1,Q^2$. Thus $|Y_a|=|2rs|=(Q^4-1)/2>2Q^2$, again a contradiction.

## Equal parities

Write $M=X_a^2-Y_a^2$. By (2), $Q^2$ divides one of $X_a\pm Y_a$, which are coprime odd integers. Similarly $p^{2t}$ divides one of $U\pm V$ if $t>0$. Therefore

$$
p^{2t}\le \sqrt{2}\, Q,\qquad Q^2\le \sqrt{2}\,p^a.
$$

It follows that $a\ge 4t$, since $p\ge 5>2\sqrt{2}$. If $\gcd(M,X_c)=1$, then $|M|=Q^2$ by (2) and $p\nmid M$. This is impossible since

$$
|X_a^4-Y_a^4|=Q^2p^{2a}
$$

contradicts Fermat's theorem on differences of fourth powers. In particular this handles $c=a$.

For $c<a$ put $g=\gcd(a,c)$, $n=a/g$, $h=c/g$. Then $g\le t$, so $n\ge4$. Any prime $\ell$ dividing both $M$ and $X_c$ is odd and different from $p$. In the Gaussian integers modulo a prime above $\ell$, the unit $R=(\pi/\bar\pi)^{4g}$ satisfies

$$
R^n=-1,\qquad R^h=1.
$$

Indeed $\pi^{4a}+\bar\pi^{4a}=2M$ and $\pi^{2c}+\bar\pi^{2c}=2X_c$. Raising the equations for $R$ to exponents $h,n$ shows that $h$ is even. Thus $n$ is odd and at least $5$.

We now show that **each** of $X_a+Y_a$ and $X_a-Y_a$ has a prime divisor that does not divide $X_c$. As they are coprime, this contradicts $M\mid Q^2 X_c^2$ with $Q$ a power of just one prime.

### The Lehmer pairs

Take $\zeta=(1+i)/\sqrt2$, $\alpha=\zeta\pi^{2g}$ and $\beta=\bar\alpha$. Use both pairs $(\alpha,\gamma)$ with $\gamma=\beta,-\beta$. In each case, writing $A=(\alpha+\gamma)^2$ and $B=\alpha\gamma$, we have

$$
(A,B)=(2(X_g-Y_g)^2,p^{2g})
\quad\text{or}\quad
(-2(X_g+Y_g)^2,-p^{2g}).
$$

These are nonzero coprime integers, since $p\nmid X_g\pm Y_g$ by $X_g^2+Y_g^2=p^{2g}$ and coprimality. The entries are algebraic integers, and $\alpha/\gamma$ is not a root of unity by the distinct Gaussian primes in its fourth power. These are therefore Lehmer pairs.

For odd $n$ the Lehmer number

$$
L_n(\alpha,\gamma)=\frac{\alpha^n-\gamma^n}{\alpha-\gamma}
$$

is an integer. The two numerators are $\alpha^n-\bar\alpha^n$ and $\alpha^n+\bar\alpha^n$. Since $\zeta^n=(\pm1\pm i)/\sqrt 2$, they are, up to signs, $i\sqrt2$ and $\sqrt2$ times the two different integers $X_a\pm Y_a$. The denominators have the same respective factors times $X_g+Y_g$ and $X_g-Y_g$. In particular the two Lehmer numbers are odd and divide the two different integers in question.

For odd $n\ge7$ both Lehmer numbers have primitive prime divisors. Indeed the Bilu–Hanrot–Voutier theorem applies beyond $30$, and the odd-index defective list for $7\le n\le 30$ has $|B|\le 9$ in every entry, whereas here $|B|\ge25$. The list is reproduced in [Lemma 2.1 of this paper on Lehmer sequences](https://arxiv.org/pdf/2210.00561#page=4), with $B$ one fourth of the difference of the listed parameters, up to sign.

For such a primitive prime $\ell$, reduce in the ring of integers of the field containing the pair modulo a prime above $\ell$. The ratio $\alpha/\gamma$ has exact order $n$. Indeed $\ell\nmid B$ since $B$ is a signed power of $p$ and $p\nmid M$. Primitivity excludes primes dividing $(\alpha^2-\gamma^2)^2$ and earlier Lehmer numbers, so a smaller order dividing $n$ is impossible. If $\ell\mid X_c$, then

$$
(\alpha/\gamma)^{4h}=(\pi/\bar\pi)^{8c}=1
$$

by $\pi^{2c}+\bar\pi^{2c}=2X_c$. This contradicts $\gcd(n,4h)=1$. This proves the required assertion for $n\ge7$.

### Index five

At $n=5$ we give a separate argument for either pair, avoiding any use of the small-index defective list. Suppose every prime dividing $L_5$ divides $X_c$. For each such prime, reduction as above gives $(\alpha/\gamma)^5=(\alpha/\gamma)^{4h}=1$, hence $\alpha=\gamma$ in the residue field. The geometric sum giving $L_5$ then reduces to $5\gamma^4$, so the only possible prime is $5$. If it occurs then $5\mid A-4B$ and $5\nmid B$, whence

$$
L_5=A^2-3AB+B^2=(A-4B)^2+5B(A-4B)+5B^2
$$

has valuation exactly one at $5$. Thus $L_5\in\{1,-1,5,-5\}$. Simultaneously replacing $(A,B)$ by $(-A,-B)$ if necessary gives $A=2u^2$ for odd $u$ and $B=p^{2g}$. This gives $L_5\equiv-1\bmod 16$, forcing $L_5=-1$.

Now $(2A-3B)^2-5B^2=-4$. This makes $B$ a Fibonacci number. Indeed $(|2A-3B|+B\sqrt5)/2$ is a positive unit of norm $-1$ in $\mathbb Z[(1+\sqrt5)/2]$, hence a positive odd power of $(1+\sqrt5)/2$ by the standard unit theorem for this quadratic field. Its coefficient of $\sqrt5/2$ is the corresponding Fibonacci number. By [Bugeaud, Mignotte and Siksek, Theorem 1](https://arxiv.org/pdf/math/0403046#page=2), the only positive square Fibonacci numbers are $1$ and $144$. Neither equals $p^{2g}$ for an odd prime $p$. This completes the proof. $\square$

## References and status

The common-hypotenuse approach goes back to [Korec](https://www.dml.cz/handle/10338.dmlcz/132903). For related small exponents see the [AMRAL factorization study](https://amral.evemisslab.com/en/perfect-cuboid/papers/body-diagonal-factorization/). For Fermat's descent see [Conrad, Theorem A.1](https://kconrad.math.uconn.edu/ross2007/descent.pdf). The primitive-divisor source is Bilu, Hanrot and Voutier, *Existence of primitive divisors of Lucas and Lehmer numbers*, J. reine angew. Math. **539** (2001), 75–122. See also [Voutier on the exceptional small indices](https://arxiv.org/abs/2411.07909).

This is an informal mathematical proof using the cited theorems. No priority claim or machine verification is asserted.
