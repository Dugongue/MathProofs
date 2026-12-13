# Two-prime denominator gaps and the diagonal $p^2q^2$

Let $D=p^a q^b$ with $p,q$ distinct primes and $a,b\ge1$. Denominators are those of the three edges divided by the integral body diagonal $D$, in lowest terms. Let $0\le c<a$ and $0\le d<b$.

**Theorem.** The following two families of denominator patterns are impossible for a perfect cuboid.

| Denominators | Range excluded |
|---|---|
| $D,\ D,\ p^c q^d$ | $p^{a-2c} q^{b-2d}\ge2$, or $2c=a$ and $2d=b$ |
| $D,\ p^a q^d,\ p^c q^b$ | $p^{3a-5c} q^{3b-5d}\ge4$, or $5c=3a$ and $5d=3b$ |

In particular the first row excludes $c\le a/2,\ d\le b/2$, and the second excludes $c\le3a/5,\ d\le3b/5$. These conclusions use $p,q\ge5$, as justified below.

## A divisibility estimate

Write $A_j$ for the three edges and $B_j$ for the opposite face diagonals. Since one edge has full denominator, its right triangle is primitive with hypotenuse $D$, forcing $p,q\equiv1\bmod4$. Choose Gaussian primes $\pi,\rho$ of norms $p,q$ respectively. Write

$$
Z_j=A_j\pm i B_j,\qquad \sum_j(Z_j^2+\bar Z_j^2)=-2D^2.
$$

This identity follows from $A_j^2+B_j^2=D^2$ and $\sum_j A_j^2=D^2$. A denominator $p^r q^s$ means the greatest common divisor of the legs is $p^{a-r} q^{b-s}$. Indeed a prime dividing $D$ and one leg to any common order divides the other leg to that order as well.

Align the signs of the first two $Z_j$ so that their primitive parts contain $\pi^{2a}$. This is possible by coprimality of the reduced legs and unique factorization. For these two indices we may then write

$$
Z_j=\epsilon_j\pi^{2a}q^b(\rho/\bar\rho)^{s_j}
$$

where $\epsilon_j$ is a Gaussian unit, $s_1=b$, and $s_2=\pm b$ in the first row or $\pm d$ in the second. Here we have chosen the labeling of $\rho,\bar\rho$ using the first edge. In the first row we must have $s_2=-b$, since identical primitive representations up to units and conjugation would give equal edges or leave the third edge zero.

Now reduce the sum identity modulo $\bar\pi^{2(a-c)}$. The two conjugates $\bar Z_1,\bar Z_2$ are divisible by $\bar\pi^{2a}$, and $Z_3$ and its conjugate are both divisible by $p^{a-c}$. After cancelling factors prime to $\bar\pi$ this gives

$$
(\rho/\bar\rho)^{2j}\equiv\pm1\bmod\bar\pi^{2(a-c)},
\qquad j=s_1-s_2>0.
$$

Thus $p^{2(a-c)}$ divides a real or imaginary coordinate of $\rho^{2j}$, since $p$ is odd and an ordinary integer has the same valuation at $p$ as at $\bar\pi$.

Write $\rho^j=R+iS$. Then $R,S$ are coprime and of opposite parity. Neither $R,S$ nor $R\pm S$ vanishes, since $R^2+S^2=q^j>1$ is odd and the coordinates are coprime. The coordinates of $\rho^{2j}$ are $(R-S)(R+S)$ and $2RS$. Therefore

$$
p^{2(a-c)}\ \text{divides one of}\ R,\ S,\ R+S,\ R-S,\qquad
p^{2(a-c)}<\sqrt{2}\,q^{j/2}.
$$

The strict bound follows since $|R|\ne |S|$. In the first row $j=2b$ and in the second $j\le b+d$. Repeating with the prime roles interchanged and multiplying gives respectively

$$
p^{a-2c}q^{b-2d}<2,\qquad p^{3a-5c}q^{3b-5d}<4,
$$

where in the second inequality we have squared the product. This proves the numerical parts of the two rows.

## The boundary exponents

Write $u=p^{2(a-c)}$ and $v=q^{2(b-d)}$. Under either pair of boundary equalities the estimates give

$$
u<\sqrt2\,v,\qquad v<\sqrt2\,u.
$$

More precisely the coordinates used to bound $u$ must have length $v$ and those used to bound $v$ must have length $u$. In the first row this is because $j=2b$ and $v=q^b$. In the second, $(b+d)/2=2(b-d)$. If $j=b-d$ instead of $b+d$, the product of the two bounds would give $1<2q^{-d}$, impossible since $d>0$. The same argument applies at the other prime.

Thus a pair of coprime nonzero integer coordinates with sum of squares $v^2$ has a coordinate or signed sum of coordinates divisible by $u$. The absolute value of that multiple is less than $\sqrt2\,v<2u$, so it is exactly $u$. The reciprocal assertion holds for $v$.

Assume $u>v$ after exchanging the primes if necessary. The multiple of $u$ must be a signed sum of coordinates, so $2v^2-u^2$ is a square by taking the other signed sum. In the reciprocal representation there are two possibilities.

* If $v$ is a coordinate, then $u^2-v^2$ is a square. This and the square $2v^2-u^2$ have sum $v^2$. In particular, writing $w^2=u^2-v^2$, both $v^2-w^2$ and $v^2+w^2$ are squares, contradicting Fermat's descent for $v^4-w^4$.
* If $v$ is a signed sum, then $2u^2-v^2$ is a square. This gives the four distinct squares $2v^2-u^2,v^2,u^2,2u^2-v^2$ in arithmetic progression, impossible by the four-squares theorem.

This proves both boundary cases. $\square$

## Corollary

**No primitive perfect cuboid has body diagonal $p^2q^2$ for distinct primes $p,q$.** Each of the two primes occurs to full exponent in at least two denominators. Indeed at least one edge is prime to it, and reducing the sum of the edge squares modulo that prime excludes exactly one. Hence there is at least one full denominator, and three are impossible because there are only two primitive representations up to order and signs.

With one full denominator the second row applies, since $c,d\le1$. With two full denominators the first row applies unless the third denominator still has one exponent equal to $2$. In that event the third denominator is either a pure prime power, handled by the [two full denominators theorem](two-full-denominators.md), or has the other exponent equal to $1$, handled by the [common prime power theorem](common-prime-phase.md) with $n=2$.

For the classical results see Keith Conrad on [Fermat's descent](https://kconrad.math.uconn.edu/ross2007/descent.pdf#page=9) and [four squares in arithmetic progression](https://kconrad.math.uconn.edu/blurbs/ugradnumthy/4squarearithprog.pdf). Related work on common hypotenuses includes [Korec](https://www.dml.cz/handle/10338.dmlcz/132903) and the [AMRAL two-prime valuation grid](https://amral.evemisslab.com/en/research-packages/perfect-cuboid-pitc/Perfect_Cuboid_PITC_R08_20261120/). These are restricted exclusions with an informal proof, without a claim of priority.
