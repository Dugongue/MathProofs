# Different orders at a shared divisor

**Theorem.** No primitive perfect cuboid has body diagonal $p^4 q^2$ or $p^5 q^2$ for distinct primes $p,q$.

We first prove an exclusion on two full denominators with no bound on the exponents. All denominators refer to the edges divided by the body diagonal $D=p^a q^b$ in lowest terms. The primes are $1\bmod4$ by a primitive right triangle with hypotenuse $D$.

## Two full denominators

Suppose the denominators are $(D,D,p^c q^d)$ where $0<c<a$ and $0<d<b$. Put

$$
\delta_p=v_2(a)-v_2(c),\qquad \delta_q=v_2(b)-v_2(d).
$$

**Exclusion.** This pattern is impossible if

$$
\delta_p\ne\delta_q,\qquad \max(\delta_p,\delta_q)\ge0,\qquad
p^{3a-4c}q^{3b-4d}\ge4.
$$

Choose Gaussian primes $\pi,\rho$ above the two primes, and write

$$
X+iY=\pi^{2a},\quad U+iV=\rho^{2b},\quad T+iW=\pi^{2c}\rho^{2d}.
$$

The two full representations up to order and signs are the products of $X+iY$ with $U\pm iV$. Both must occur, since equal or complementary edges are impossible. Choose conjugates to give the indicated representation for the third denominator. The real coordinate of each product is odd and its imaginary coordinate even. Put $M=X^2-Y^2$, $N=U^2-V^2$.

Exactly one edge is odd by reduction of the sum of squares modulo $4$. If both full edges are even, their squares sum to $2(X^2V^2+Y^2U^2)$. Subtraction from $D^2$ gives

$$
MN=(p^{a-c}q^{b-d}T)^2.
$$

Neither $M$ nor $N$ is a square up to sign, by multiplication by the corresponding hypotenuse square and [Fermat's descent](https://kconrad.math.uconn.edu/ross2007/descent.pdf#page=9). Thus they must have a common prime divisor $\ell$. This prime is odd, distinct from $p,q$ since $p\nmid M$ and $q\nmid N$, and divides $T$.

Modulo a Gaussian prime above $\ell$, put $w=(\pi/\bar\pi)^2$ and $z=(\rho/\bar\rho)^2$. The common divisor now gives three equations

$$
w^{2a}=-1,\qquad z^{2b}=-1,\qquad w^c z^d=-1.
$$

By the first two, the orders of $w^c,z^d$ have 2-adic valuations $\max(0,2+\delta_p)$ and $\max(0,2+\delta_q)$. Under the hypotheses these valuations differ and the larger is at least $2$. Hence the product has order divisible by $4$, since its component of larger 2-power order cannot cancel against the other. This contradicts the last equation.

If the full edges have opposite parities, subtraction of their squared lengths from $D^2$ gives

$$
4|XYUV|=(p^{a-c}q^{b-d}W)^2.
$$

Thus $p^{2(a-c)}\mid UV$ and $q^{2(b-d)}\mid XY$. Write $\rho^b=R+iS$. Since $U=R^2-S^2$, $V=2RS$, the first prime power divides one of $R,S,R+S,R-S$ by pairwise coprimality at odd primes. Hence $p^{2(a-c)}<\sqrt2\,q^{b/2}$ and reciprocally $q^{2(b-d)}<\sqrt2\,p^{a/2}$. Squaring the product contradicts the third hypothesis. This proves the exclusion.

For $a=4,5$ and $b=2$ we have $d=1$ and $\delta_q=1$. For $a=4$ the possible $\delta_p$ are $2$ and $1$, so the argument does not cover $c=2$. That case is exactly the first boundary in [two-prime gaps](two-prime-gaps.md). For $a=5$ every $\delta_p$ is nonpositive. In both families $3b-4d=2$ and $3a-4c\ge-1$. At $a=5,c=4$ we need an extra observation because the bound $q^2\ge4p$ is not automatic. In this case the direct bound $p^2<\sqrt2 q$ above gives $q^2>p^4/2>4p$, a contradiction to the product bound.

## One full denominator

Now consider $(D,p^a q,p^c q^2)$ with $1\le c<a$. The [two-prime divisibility tests](cubic-diagonals.md) show that $p^{2(a-c)}$ divides a coordinate or signed sum of $\rho^j$, for $j=1$ or $3$, and $q^2$ divides a coordinate or signed sum of $\pi^k$, for $k=a\pm c$. In particular

$$
p^{2(a-c)}\le 3q,\qquad q^2<\sqrt2\, p^{(a+c)/2}.
$$

The first bound uses the cube factorization in the linked proof. If $c\le a-2$, these imply $p^8<9\sqrt2\,p^4$, impossible. Thus $c=a-1$ and $q\ge p^2/3$. The index $k=1$ is impossible by size.

For $a=4$ we now have $k=7$. We use the direct size bound $q^2<\sqrt2 p^{7/2}$, giving $p<162$. For $a=5$ we have $k=9$ and use the cube factorization on $\pi^3$, giving $q^2\le3p^3$, hence $p\le27$.

The remaining calculation is finite. The following Python code checks both cases exactly. It generates every possible prime from the bounds above and tests all coordinates and both signed sums. Unique factorization makes the choice of a representative of a prime immaterial.

~~~python
from math import isqrt

def primes(limit):
    return [n for n in range(5, limit + 1, 4)
            if all(n % i for i in range(2, isqrt(n) + 1))]

def divides(prime, exponent, divisor):
    x = next(i for i in range(1, isqrt(prime) + 1)
             if isqrt(prime - i*i)**2 == prime - i*i)
    y = isqrt(prime - x*x)
    r, s = 1, 0
    for _ in range(exponent):
        r, s = x*r - y*s, y*r + x*s
    return any(z % divisor == 0 for z in (r, s, r+s, r-s))

for a, bound in [(4, 161), (5, 27)]:
    survivors = []
    for p in primes(bound):
        limit = isqrt(isqrt(2*p**7)) if a == 4 else isqrt(3*p**3)
        for q in primes(limit):
            if p == q or p*p > 3*q:
                continue
            if (any(divides(q, j, p*p) for j in (1, 3))
                    and divides(p, 2*a-1, q*q)):
                survivors.append((p, q))
    print(a, survivors)
~~~

The two outputs are `4 []` and `5 []`. Thus there are no remaining pairs in the one-full case.

## Assembly

Each prime dividing $D$ divides at most one edge by primitivity and the sum of edge squares modulo that prime. Thus at least one denominator is full. Three are impossible by the two representations described above. If any denominator is a pure prime power, apply [one full denominator](one-full-denominator.md) or [two full denominators](two-full-denominators.md). With two full denominators, any residual denominator still containing a full prime exponent is handled by the [common prime power theorem](common-prime-phase.md) with normalized exponent at most $5$. The other patterns were excluded above. $\square$

This is an informal proof with a finite integer calculation. It gives restricted diagonal exclusions. See [Korec's common-hypotenuse analysis](https://www.dml.cz/handle/10338.dmlcz/132903) for historical context.
