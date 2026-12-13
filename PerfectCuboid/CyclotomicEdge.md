# A cyclotomic exclusion using only the smallest prime

**Theorem.** Let $p$ be an odd prime satisfying both conditions below.

1. Some prime $\ell$ dividing $p^4+1$ satisfies $2\ell^2>p^4+1$.
2. No odd prime divisor of $p^8+1$ is smaller than $p^2/8+2$.

Then no primitive perfect cuboid has an edge $pqr$ with primes $p<q<r$. In particular this holds whenever both $(p^4+1)/2$ and $(p^8+1)/2$ are prime. No assertion about infinitely many simultaneous prime values is needed.

The result uses [Four equations](FourEquations.md) and [the sieve bounds](ThreePrimeSieve.md). As there, $r\ge pq$ is excluded separately. The proof is independent of the finite computation in the sieve.

## The first condition

Rows 3 and 4 require a prime $t>p$ with $t^2\mid p^4+1$. We cannot have $t=\ell$ since $p^4+1$ is even and $2\ell^2>p^4+1$. For $t\ne\ell$ we would have $2\ell t^2\mid p^4+1$, again impossible since $2\ell t^2>\sqrt2 p^4>p^4+1$.

In Row 1, put $K=p^4+1$ and $T=q^2r^2+p^2$. The equation reads $T^2=K(q^4+r^4)$. Here $\ell^2>K/2$ ensures that $\ell$ divides $K$ only once, so $\ell$ divides both $T$ and $q^4+r^4$. Thus

$$
q^4r^4\equiv p^4\equiv -1,\qquad q^4\equiv-r^4\pmod\ell.
$$

It follows that $q^8\equiv1\pmod\ell$. As $p$ has order 8 modulo $\ell$, every eighth root of unity is a power of $p$ in this field. Hence $\ell$ divides one of

$$
q\pm1,\qquad q\pm p,\qquad q\pm p^2,\qquad pq\pm1.
$$

These numbers are nonzero and even. For $p\ge3$, $q<2^{1/4}p<6p/5$ gives $p^2+q<\sqrt2 p^2$ and $pq+1<\sqrt2 p^2$. All the displayed numbers are therefore smaller than $2\ell$ in absolute value, impossible for a nonzero even multiple of $\ell$.

## The second condition

In Row 2 the sieve gives an integer $h=(p^4+q^4)/r^2$ with $h>2$ and $h\mid(p^8+1)^2$. Because $h$ is twice an odd integer, $h/2$ has an odd prime divisor. We bound this divisor using the gap $p^2-r\ge2$ between odd integers.

The same ratio equation as in the sieve gives

$$
\frac{q^2}{p^2}(p^4-r^2)\left(1-\frac1{q^4r^2}\right)
=f(pr/q)^2<\frac{p^2r^2}{q^2}.
$$

As $r>p^2/\sqrt2$, we obtain

$$
h<2+\frac{p^4}{(4p^2-4)(1-p^{-6})}<3+\frac{p^2}{4}.
$$

For the last inequality use $(1-p^{-2})(1-p^{-6})>1-2/p^2$ and $p^2>4$. Any prime factor of $h/2$ now contradicts condition 2.

## Example beyond the finite sieve

Take $p=111521$. Put $P_j=(p^{2^j}+1)/2$. Trial division proves primality of $p$ and $P_1=6218466721$. Each successive $y=P_{j+1}$ equals $2x(x-1)+1$ for $x=P_j$. For $j=1,2$ we have

$$
2^{y-1}\equiv1\pmod y,\qquad
\gcd(2^{(y-1)/x}-1,y)=1.
$$

Thus if $x$ is prime, the order of 2 modulo every prime factor $l$ of $y$ is divisible by $x$. Hence $l\ge 2x+1>\sqrt y$ and $y$ is prime. This proves that $P_2$ and $P_3$ are prime. Here is a complete check of the small certificate in Python.

~~~python
from math import gcd, isqrt

p = 111521
x = (p*p+1)//2
for n in (p, x):
    if any(n % i == 0 for i in range(2, isqrt(n)+1)):
        raise ArithmeticError(n)
for _ in range(2):
    y = 2*x*(x-1)+1
    if pow(2, y-1, y) != 1 or gcd(pow(2, (y-1)//x, y)-1, y) != 1:
        raise ArithmeticError(y)
    x = y
~~~
