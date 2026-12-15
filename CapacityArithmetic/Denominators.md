# Accumulating prime denominators and the cost of a large prime

There are two different arithmetic effects. Many unrelated small denominators can accumulate under disjoint union when the upper bounds are compatible. In contrast, a single large prime in a reduced denominator forces substantial size in the two-generator class.

Write $\Theta$ for Shannon capacity and $n$ for graph order. Logarithms in asymptotic estimates are natural.

## A stretched exponential at every sufficiently large order

**Theorem 1.** There is a constant $c>0$ such that for each sufficiently large $n$, connected diameter-two graphs of order exactly $n$ realize at least

$$
\exp\!\left(c (n\log n)^{1/3}\right)
$$

different rational Shannon capacities in a single unit interval, all having the **same squarefree reduced denominator**, itself at least this large. Even their ordinary independence numbers can be taken equal. Each capacity equals the Lovász theta number of the graph. In particular, no single fixed polynomial in $\log n$ bounds the bit length of these denominators.

We give the construction since disjoint union does not in general add Shannon capacities.

### Compatible certificates

Use the [Lovász bound](https://www.sfu.ca/~mdevos/notes/semidef/lovasz-theta.pdf). A symmetric matrix $C$ with diagonal one, vanishing on distinct nonneighbors and satisfying $tC\succeq J$ for the all-ones matrix $J$, certifies an upper bound $t>0$. Indeed the matrix is positive semidefinite and tensoring the inequality and restricting to a code of length $j$ gives $t^j I\succeq J$ on that code. Certificates add by block sums using weighted Cauchy–Schwarz on the coordinate sums. Lower bounds equal to capacity add as well. For disjoint graphs of capacities $s_i$ and any sufficiently small $\delta>0$, code sizes at length $j$ in graph $i$ are at least $c_i(s_i-\delta)^j$ for constants $c_i>0$. This follows by repeating one good block and filling the remainder. Expanding by component patterns gives at least $(\prod_i c_i)(\sum_i(s_i-\delta))^j$ words, with $c_i$ decreased to at most one. Take roots and then $\delta$ to zero. Thus finite sums of graphs attaining such certificates also attain them.

For each odd prime $p$ and each $1\le u<p$, put $b=p+u$, $N=b(p+1)$ and $\tau=N/p$. On the set of triples

$$
(i,i+j,2i+j)\pmod b,\qquad i\in\mathbb Z/b,\quad 0\le j\le p,
$$

the three coordinate partitions each have classes of size $p+1$. For the last partition, if $b$ is even, half the possible $j$ have the required parity and each gives two solutions for $i$. If $b$ is odd every $j$ gives one. Distinct partitions have class intersections of size at most one since any two coordinates recover the triple.

There are $3N$ labels indexed by a partition and a point, each the corresponding class with the point removed. Let $P$ join disjoint labels and let $D$ be its complement. For $D$ the Gram matrix of label indicators divided by $\sqrt p$ in each vector gives the bound $\tau$ by projection on the constant unit vector. For $P$ the labels containing a fixed ground point give $3p$ independent vertices.

Here is a matching certificate for $P$. Write $R_i$ for the $N$ by $N$ same-class matrix of partition $i$, including the diagonal. Let $H_i=R_i/p-I$, $Z=I+(p-1-p/3)J_N$ and let $B$ be the three by three matrix with diagonal one and all other entries $-1/2$. Define blocks

$$
C_{ij}=\frac{J_N}{3p}+B_{ij}H_i Z H_j .
$$

Then $C-J_{3N}/(3p)$ is positive semidefinite by congruence of $B\otimes Z$. Since $R_i^2=(p+1)R_i$ and $H_i\mathbf1=\mathbf1/p$, the diagonal blocks equal $I+(p-1)(J_N-R_i)/p^2$. For intersecting labels from different partitions, the two original classes meet in just one point and neither omitted point lies in the opposite class. The entry of $H_iH_j$ is therefore $1/p^2$. That of $H_i Z H_j$ is $2/(3p)$, making the required entry zero. This proves all certificate conditions.

The union $P\sqcup D$ attains the sum $3p+\tau$. Indeed, whenever at most half the coordinates of a component pattern use $D$, pair each with a different $P$ coordinate. The same vertex repeated on the two coordinates gives $3N=3p\tau$ choices by complementarity. All unused $P$ coordinates give $3p$ choices each. The binomial expansion over such patterns gives a fraction tending to one of $(3p+\tau)^j$ at length $j$, since $\tau<3p$. Adding $p-1-u$ isolated vertices thus gives exactly

$$
5p+u/p
$$

on at most $20p^2$ vertices, with matching certificate.

### Independent residues

Use one such graph per odd prime $p\le x$, choosing the $u_p$ independently. The attained value is

$$
5\sum_p p+\sum_p u_p/p .
$$

For $K=\prod_p p$, the numerator after multiplication by $K$ is congruent to $u_p K/p$ modulo $p$. Hence the denominator is exactly $K$, and all $\prod_p(p-1)$ choices give different residues modulo one. In fact these are all reduced residues. Padding by isolated vertices brings the integer part to $5\sum_p p+\pi(x)$ in every case, where $\pi(x)$ counts all primes up to $x$. This costs at most $\pi(x)$ additional vertices.

By the [prime number theorem](https://mathworld.wolfram.com/PrimeNumberTheorem.html), the order is $O(x^3/\log x)$ and $\log\prod_p(p-1)\ge c_0 x$ for some $c_0>0$, already using primes in $(x/2,x]$. Choose $x$ a sufficiently small constant times $(n\log n)^{1/3}$ to leave room for at least one universal vertex. Pad to $n$ by universal vertices. They cannot distinguish letters, so replacing them all by a fixed old vertex preserves every code. They preserve the certificate too, by duplicating an old vector in a Gram representation of $C$ with its handle, or equivalently by duplicating the corresponding rows and columns in both sides of $tC\succeq J$. The resulting diameter is two. Pigeonholing the independence number costs at most a factor $n$, which is absorbed by decreasing $c$. This proves the theorem.

### What limits this construction

For the disjoint unions of these unpadded prime blocks, with isolated or universal padding, the growth rate for the maximum denominator is sharp in exponent order. If the denominator contains a prime $p$ then a block indexed by $p$ has occurred, using at least $p^2$ vertices, and the denominator is squarefree. For any $x\ge3$, the logarithm contributed by primes up to $x$ is $O(x)$ by the prime number theorem. There are at most $n/x^2$ larger primes in the denominator, each contributing at most $\log n$. Taking $x=(n\log n)^{1/3}$ proves the matching upper bound.

A more general obstruction applies whenever the answer is certified as a sum of integers and terms $m_i/A_i$ for positive integers $m_i,A_i$ with $\sum_i A_i\le n$. This includes activation schemes using separate integer-capacity helpers, with all targets sharing one helper grouped into a single term. The reduced denominator divides $\operatorname{lcm}_i A_i$. For prime powers $p^e\le x$ the contribution of maximal such powers to its logarithm is at most $\pi(x)\log x=O(x)$. Assign each larger maximal prime power to some $A_i$ it divides. Those assigned to one $A_i$ are pairwise coprime so their sum is at most their product and hence at most $A_i$. Thus larger powers contribute at most $(n/x)\log n$. Choosing $x=\sqrt{n\log n}$ gives a bound $\exp(O(\sqrt{n\log n}))$. Exponential growth in $n$ would require a different mechanism.

### Thresholds for arbitrary factorizations

In the partition proof, primality was used only for the choice of residues. The same blocks work with any odd integer $b_i>1$ in place of $p$. For an even integer use just the first two partitions and the same certificate with $3$ replaced by $2$ in the formulas for $Z,C$, and with off-diagonal entry $-1$ in $B$. For a unit residue $u<b_i-1$, one has $\tau<2b_i$, yielding $4b_i+u/b_i$ after padding. For $u=b_i-1$ the original three partitions still work because $b_i+u$ is odd. Thus $5b_i+u/b_i$ is available in every case, with a matching certificate and order at most $20b_i^2$.

Consequently, for any factorization $k=\prod_{i=1}^s b_i$ into pairwise coprime integers greater than one, **every** rational of reduced denominator $k$ at least

$$
5\sum_i b_i+s
$$

occurs. The extra order beyond the integer part of the prescribed capacity is at most $20\sum_i b_i^2$. Indeed choose $u_i$ by the Chinese remainder theorem as above, then fill the remaining integral difference by isolated vertices. Taking the individual prime powers as factors yields a threshold of order $(\log k)^2/\log\log k$ along primorials, by the prime number theorem.

## A quadratic price for a prime denominator

Consider now the two complementary symplectic graphs and the class $\mathcal P$ of their nonnegative integer polynomials from the [mixed-power theorem](Capacities.md).

**Theorem 2.** Let $z=h/d$ be a nonintegral reduced rational capacity in $\mathcal P$. For every prime $p\mid d$ with $p\nmid63$,

$$
2dz\ \ge\ p^3 .
$$

In particular when the reduced denominator itself is prime $p>7$, the capacity and hence the order are at least $p^2/2$. This holds even if the minimizing parameter is irrational. The interpolation theorem in the companion, with $a=p$ and $m=1$, realizes every reduced residue modulo one of denominator $p$ at cost $O(p^2)$ in both capacity and order. Thus the quadratic scale in this class is sharp. Outside this class the partition construction above already attains linear capacity in $p$.

**Proof.** The mixed-power formula gives $z=\min_{7\le x\le9} f(x)$ where $f(x)=P(x,63/x)$ is a Laurent polynomial with nonnegative integer coefficients. Both endpoint values are integers. Hence there is an interior minimizer $t$, and both positive and negative exponents occur. With $-r$ the smallest exponent, put

$$
F(X)=X^r\big(d f(X)-h\big).
$$

This integer polynomial has nonzero constant term and degree greater than $r$. Its root $t$ has multiplicity at least two. Write

$$
F=g^2 H,\qquad D=\deg g,\qquad L=\deg H
$$

with $g$ a primitive integral minimal polynomial for $t$ and $H$ integral by Gauss's lemma. Reduction modulo $p$ gives a nonzero monomial, $-hX^r$. Thus $g,H$ reduce to nonzero monomials of exponents $j,\ell$ with $2j+\ell=r$.

**The cofactor has at least two terms.** Otherwise $H$ is constant, since $F(0)\ne0$. Then $r=2j$ and $g^2$ has nonnegative coefficients away from degree $2j$, with positive leading coefficient and a positive root. Evaluating at the opposite point $-t$ gives a nonpositive value, because the central exponent is even and the odd coefficients are nonnegative. This square must therefore vanish at $-t$ and every odd coefficient is zero. The identity $g(X)^2=g(-X)^2$ and $g(0)\ne0$ imply $g(X)=g(-X)$. Consequently $j$ is even also, by the nonzero monomial reduction of $g$. Replacing $X^2$ by a new variable repeats the argument with positive root $t^2$ and positive integer $j/2$. Infinite descent is impossible. Thus $L>0$.

**A size inequality.** If $R$ is a nonzero complex polynomial of degree $s$ with leading coefficient $c$ and roots $\rho_i$ counted with multiplicities, set

$$
\mathcal M_t(R)=|c|\prod_i\max(t,|\rho_i|).
$$

This is multiplicative and at least both $|c|t^s$ and $|R(0)|$. It is at most the sum of the absolute coefficients weighted by $t^i$ in degree $i$. Indeed the average of $\log|X-\rho|$ on the circle of radius $t$ is $\log\max(t,|\rho|)$ for $t\ne|\rho|$, by expanding the logarithm after factoring out the larger modulus. Thus the product is bounded by the maximum modulus, and the coefficient bound follows, extending by continuity in the radius. Here

$$
\mathcal M_t(g)^2\mathcal M_t(H)\le 2dz\,t^r
$$

because $f$ has nonnegative coefficients and $f(t)=z$.

One can equally work in the reversed variable $Y=63/X$, since $P(63/Y,Y)$ again has nonnegative integral Laurent coefficients. The minimizer is $63/t$, the new negative exponent size is $2D+L-r$, and the new degree and reduction data are

$$
(D,L,D-j,L-\ell).
$$

Indeed the new polynomial is $63^{-r}Y^{2D+L}F(63/Y)$. Its primitive minimal factor is the primitive part of $Y^Dg(63/Y)$. Since $p\nmid63$ the removed content is a unit at $p$, and reversing the two monomials gives exactly the stated data.

If $j<D$ and $\ell<L$, both leading coefficients are divisible by $p$, and the size inequality gives $2dz\ge p^3 t^{2D+L-r}\ge p^3$. If $j>0$ and $\ell>0$, use the reversed variable for the same conclusion. As $0<r<2D+L$ and $D,L>0$, the only remaining cases, up to reversal, have $j=0$ and $\ell=L$. Here $r=L$. The leading coefficient of $g$ and the constant coefficient of $H$ are divisible by $p$. Hence

$$
2dz\ge p^3 t^{2D-L}.
$$

In the reversed variable the constant coefficient of the minimal factor and the leading coefficient of the cofactor are divisible by $p$. It follows that

$$
2dz\ge p^3(63/t)^{L-2D}.
$$

At least one exponent is nonnegative, proving the desired inequality. $\square$

The distinction between a large prime and a large denominator matters. The prime-power construction in the companion allows a fixed small prime to occur with high multiplicity at much lower cost relative to the denominator. Neither the quadratic obstruction nor the bound for separate integer helpers controls general graphs.

**A simultaneous restriction.** With $R$ the product of the distinct primes in $d$ that do not divide $63$, one also has

$$
2dz\ge R^{3/2}.
$$

Indeed choose the orientation with $r\le D+L/2$. Each prime counted in $R$ divides at least one of the two extreme coefficients of $g$ and at least one of the two extreme coefficients of $H$, since both degrees are positive and each reduction is a monomial. Taking geometric means of the two extreme bounds gives $\mathcal M_t(g)^2\ge Rt^D$ and $\mathcal M_t(H)\ge R^{1/2}t^{L/2}$. Apply the same size inequality. Thus for squarefree $d$ one has $z\ge\sqrt d/(2\cdot21^{3/2})$ in this class. Along primorials this sharply separates the two-generator construction from the sums of partition blocks.
