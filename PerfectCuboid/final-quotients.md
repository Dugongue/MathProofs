# Final coordinate quotients and shared divisors

**Theorem.** A primitive perfect cuboid cannot have body diagonal $p^6q^2$, $p^5q^3$ or $p^7q^2$ for distinct primes $p,q$.

We give general restrictions on the exponents behind these exclusions. The argument also strengthens the [common prime power result](common-prime-phase.md) to every normalized exponent divisible by $3$ or $5$.

Write $D=p^a q^b$. A denominator will mean the reduced denominator of an edge divided by $D$. Suppose one denominator is $D$, so that a primitive right triangle gives $p,q\equiv1\bmod4$. Choose Gaussian primes $\pi,\rho$ over $p,q$, and write

$$
X_j+iY_j=\pi^{2j},\qquad U_j+iV_j=\rho^{2j}.
$$

The real parts are odd, the imaginary parts are multiples of four and both coordinates are nonzero and coprime for each positive index. At odd primes $\ell\ne p$ put $w=(\pi/\bar\pi)^2$ modulo a Gaussian prime over $\ell$. Thus $X_j=0$ or $Y_j=0$ in this field exactly when $w^j=-1$ or $1$, respectively. We use $z$ for the analogous ratio at $q$ when $\ell\ne q$.

## The last step of a factorization

For $F=X$ or $Y$, let $S(F_j)$ consist of the odd primes occurring in $F_j$ to **odd** exponent, ignoring the sign.

**Lemma.** Suppose $g\mid j$ and $w^{2g}=1$ at each prime in $S(F_j)$. Then $j/g$ is prime to $15$ and is not divisible by $4$. For $F=X$, the ratio $j/g$ must be odd.

**Proof.** Suppose $d=3$ or $5$ divides $j/g$, and put $t=j/d$. The final quotient $F_j/F_t$ is an odd integer. Every prime occurring to odd exponent in the quotient divides $F_t$. Indeed, if it did not, it would belong to $S(F_j)$ and $w^{2t}=1$ would follow from $g\mid t$. As $d$ is odd, $w^t=w^j$, forcing that prime to divide $F_t$ after all. A prime dividing both $F_t$ and the quotient must divide $d$, since the quotient of odd sums or differences of powers reduces to $d$ times a unit when the two bases are opposite or equal.

Set $x=X_t,\ y=Y_t$, with $x^2+y^2=p^{2t}$. Thus each entry in the following table would have to be a square up to sign and possibly a factor of $d$.

| $d$ | $X_j/X_t$ | $Y_j/Y_t$ |
|---|---|---|
| $3$ | $x^2-3y^2$ | $3x^2-y^2$ |
| $5$ | $x^4-10x^2 y^2+5y^4$ | $y^4-10x^2y^2+5x^4$ |

Modulo $8$ the entries are $1,d$ respectively in either row. Thus the real quotient must be a positive square, and the imaginary quotient must be $d$ times a positive square. At $d=3$ these are impossible by the two rank-zero calculations for $K_3$ and $L_3$ in [the common prime power proof](common-prime-phase.md). Those calculations use only $T=x/p^t$, $Z=y/p^t$, $TZ\ne0$, $T^2+Z^2=1$, and the purported square conditions $1-4Z^2=W^2$ or $4T^2-1=3v^2$. At $d=5$ both cases are excluded by the [two auxiliary quartics](cubic-diagonals.md).

If $j/g$ is even and $F=X$, any prime in $S(X_j)$ would give $w^j=1$ and $-1$ simultaneously. Thus $X_j$ would be a square up to sign. For any positive even $j$ this is impossible, since

$$
X_j=X_{j/2}^2-Y_{j/2}^2,\qquad X_{j/2}^2+Y_{j/2}^2=p^j
$$

would contradict [Fermat's descent](https://kconrad.math.uconn.edu/ross2007/descent.pdf#page=9) on differences of fourth powers. Finally if $4\mid j/g$ and $F=Y$, use $Y_j=2X_{j/2}Y_{j/2}$. Any odd prime occurring to odd exponent in $X_{j/2}$ belongs to $S(Y_j)$, yet $w^{j/2}=-1$ contradicts $2g\mid j/2$. This forces another forbidden square up to sign. $\square$

In the [common prime power pattern](common-prime-phase.md) $(D,D,p^c q^b)$ set $G=\gcd(a,c)$ and $n=a/G$. For odd $n$, that proof forces either $X_{2a}/X_{2G}$ or $Y_{2a}/Y_{2G}$ to be a square up to sign. In either case the lemma with $j=2a,g=2G$ applies. Thus $n$ is prime to $30$, using the previous exclusion of even indices. Taking the final quotient in the lemma removes restrictions on other prime factors of $n$.

## Two full denominators

Consider $(D,D,p^c q^d)$ with $0<c<a,\ 0<d<b$. Define

$$
\alpha=\frac{a}{\gcd(a,c)},\qquad
\beta=\frac{b}{\gcd(b,d)}.
$$

**Necessary condition.** For each $r=2,3,5$ we have $v_r(\alpha)=v_r(\beta)$.

Indeed choose conjugates to write $T+iW=\pi^{2c}\rho^{2d}$. According to the parity of the two full edges, the [two-full identities](unequal-orders.md) are

$$
X_{2a}U_{2b}=(p^{a-c}q^{b-d}T)^2,\qquad
|Y_{2a}V_{2b}|=(p^{a-c}q^{b-d}W)^2,
$$

respectively for equal or opposite parity. Any $\ell$ in $S(X_{2a})$ in the first case or $S(Y_{2a})$ in the second divides both factors on the left, hence is prime to $pq$ and divides $T$ or $W$. Thus

$$
w^{2a}=z^{2b}=w^c z^d=\sigma,\qquad
\sigma=-1\text{ or }1
$$

in the two cases. Put $G=\gcd(a,c\beta)$. For $\sigma=-1$, raising the third equation to $4\beta$ gives $w^{4c\beta}=1$, since $b\mid d\beta$. Thus $w^{4G}=1$. The lemma at $j=2a,g=2G$ forces $a/G$ prime to $30$. For $\sigma=1$, use $2\beta$ instead to get $w^{2G}=1$. The lemma at $j=2a,g=G$ forces $2a/G$ prime to $15$ and indivisible by $4$, giving the same conclusion. But $a/G=\alpha/\gcd(\alpha,\beta)$. Interchanging the primes proves the necessary condition.

## One full denominator

Now take $(D,p^a q^d,p^c q^b)$ with $0<c<a,\ 0<d<b$. Put $\theta=\arg(\pi^2)$ and $\phi=\arg(\rho^2)$. By conjugation the angles representing the three leg pairs can be taken to be

$$
A=a\theta+b\phi,\qquad B=a\theta+d'\phi,\qquad C=c'\theta+b\phi,
$$

where $c'=\pm c$ and $d'=\pm d$. Put $h=a-c'$ and $k=b-d'$.

**Necessary condition.** Neither of the integers

$$
J=\frac{h}{\gcd(h,a k/\gcd(k,b))},\qquad
K=\frac{k}{\gcd(k,b h/\gcd(h,a))}
$$

can be divisible by $3$, $4$ or $5$.

To prove this let the edge at angle $B$ be $q^{b-d}|T|$. Here $T$ is a real or imaginary coordinate of $\pi^{2a}\rho^{2d}$ with $\rho$ conjugated when $d'<0$. The square of this edge is $D^2$ minus the other two edge squares. For $A,C$ both even edges the difference divided by $D^2$ is $\cos(A-C)\cos(A+C)$. For opposite parity it is $\pm\sin(A-C)\sin(A+C)$. Clearing denominators therefore gives

$$
|F_h M|=(q^{b-d} T)^2,
$$

where $F=X$ or $Y$ respectively and $M$ is the corresponding real or imaginary coordinate of $\pi^{2(a+c')}\rho^{4b}$. Each prime in $S(F_h)$ divides $M$ and $T$. It is distinct from $p$ since $p\nmid F_h$, and from $q$ since $q\nmid M$ by Gaussian coprimality. Consequently

$$
w^h=w^{a+c'}z^{2b}=\sigma,\qquad w^a z^{d'}=\pm1.
$$

Multiplying the first two terms gives $w^{2a}z^{2b}=1$, hence $z^{2k}=1$. Raise $w^{2a}z^{2b}=1$ to $k/\gcd(k,b)$ and use $w^{2h}=1$. This verifies the lemma with $j=h$ and $g=h/J$. Interchange the primes to get the restriction on $K$.

## Application

Primitivity and reduction of the edge-square sum modulo each prime force each prime power to occur in full in at least two denominators. At least one denominator is full, and three are impossible by the two primitive representations up to order and signs. A pure prime-power denominator is excluded by [one full denominator](one-full-denominator.md) or [two full denominators](two-full-denominators.md). Two full denominators with a third still containing a full prime power are excluded by the [small-index proof](small-index-descent.md) since $a,b\le7$.

For the two residual patterns the [two-prime tests](cubic-diagonals.md) in the one-full case give

$$
p^{2(a-c)}<\sqrt2\,q^{k/2},\qquad q^{2(b-d)}<\sqrt2\,p^{h/2}.
$$

Thus $p^{16(a-c)(b-d)-hk}<2^{4(b-d)+k}$. Here is the entire remaining calculation, using $p\ge5$.

~~~python
from math import gcd

for a, b in [(6, 2), (5, 3), (7, 2)]:
    two, one = [], []
    for c in range(1, a):
        for d in range(1, b):
            u, v = a // gcd(a, c), b // gcd(b, d)
            if gcd(30, (u // gcd(u, v)) * (v // gcd(u, v))) == 1:
                two.append((c, d))
            for h in (a-c, a+c):
                for k in (b-d, b+d):
                    J = h // gcd(h, a * (k // gcd(k, b)))
                    K = k // gcd(k, b * (h // gcd(h, a)))
                    if any(t % 4 == 0 or gcd(t, 15) > 1 for t in (J, K)):
                        continue
                    e = 16*(a-c)*(b-d) - h*k
                    if e > 0 and 5**e >= 2**(4*(b-d)+k):
                        continue
                    one.append((c, d, h, k))
    print(a, b, two, one)
~~~

The only survivor is $(a,b,c,d)=(6,2,3,1)$ with two full denominators. This is covered by the two-full case $a=3r,\ c\le2r,\ 2d\le b$ in [cubic diagonals](cubic-diagonals.md). This proves the theorem. $\square$

For historical context see [Korec](https://www.dml.cz/handle/10338.dmlcz/132903). These are partial results on the possible body diagonals.
