# Which denominators fit below a given capacity?

Let $\Theta$ denote Shannon capacity, in multiplicative units. Write a positive rational in lowest terms and denote its denominator by $k$. Put

$$
S(k)=\sum_{p\mid k}p,\qquad B(k)=\sum_{p^e\parallel k}p^e,
$$

where $p$ runs through primes. We separate two questions. The constructions below give existence results for finite graphs. The converse applies to a specified class of capacity formulas. In particular it does not rule out other graphs of small rational capacity.

## Results

**Theorem 1.** Every rational $r$ of denominator $k$ with $r\ge 6B(k)$ occurs as the Shannon capacity of a graph. The graph needs at most

$$
\lfloor r\rfloor+O\left(\sum_{p^e\parallel k}p^{2e}\right)
$$

vertices. Each such graph has a matching Lovász upper certificate. One block per prime power, chosen for the required residue, suffices together with isolated vertices. Products and disjoint unions of any of the resulting graphs have exactly the corresponding products and sums of the capacities.

For instance, if $k$ is the product of all primes at most $x$, then $\log k$ has order $x$ while the threshold has order $x^2/\log x$. This construction covers **all** reduced residues for that denominator.

We next describe a limitation of two common methods. For integers $A,B,M$ with $A,B\ge2$ and $M\ge AB$, let a basic value be any number of the form

$$
\min_{A\le t\le M/B} P(t,M/t),
\qquad P\in\mathbb Z_{\ge0}[X,Y],\quad P\ne0 .
$$

Let $\mathcal V$ be the set generated from these values by finite additions and multiplications, including positive integer constants. It is a class of numbers. No assertion that every formula is a graph is needed. This class covers the two complementary symplectic graphs and all their nonempty polynomials by the [mixed-power formula](Capacities.md). It also includes the disjoint unions used in Theorem 1. Thus an obstruction here applies even to exact sums and products across many pairs and to intermediate values that are irrational.

Let $\mathcal V_*$ use just the basic formulas with $M/A\ge\sqrt A$ and $M/B\ge\sqrt B$, again closing under finite sums and products. This includes the symplectic pair and the construction in Theorem 1.

**Theorem 2.** For every rational $r\in\mathcal V$ of denominator $k$,

$$
 S(k)\le r,\qquad
 \max_{p^e\parallel k}\log_2(p^e)\le (\log_2 r)^2
$$

taking the empty maximum as zero. In the restricted class $r\in\mathcal V_*$ we have in addition $\sum_{p^e\parallel k}p e^3\le C r$ for an absolute $C$.

Hence no absolute threshold for all rationals is possible within this class. For a prime $p$, an example realizing $n+1/p$ with $n+1<p$ must escape the whole class. For squarefree $k$ the threshold in Theorem 1 is optimal up to an absolute factor within the class. For $k=p^e$ with fixed $p$, the prime-power bound and the [interpolation construction](Capacities.md) give matching $\exp(\Theta_p(\sqrt{\log k}))$ order on the exponential scale.

**Theorem 3.** As $R\to\infty$, among rational capacities at most $R$ belonging to $\mathcal V_*$, the following statements hold.

* The logarithm of the largest reduced denominator has order $\sqrt{R\log R}$.
* The logarithm of the number of distinct reduced denominators has order $\sqrt{R/\log R}$.
* The logarithm of the number of distinct rational values has order $\sqrt{R\log R}$, even if only the interval $(\lfloor R\rfloor-1,\lfloor R\rfloor]$ is allowed.

Every lower bound comes from finite graphs. Here **capacity** is bounded by $R$. Graph order is a separate parameter.

## Joining different denominators

Use the [partition construction](Rational.md) for denominator $h=p^e$. In that construction each reduced residue $u/h$ with $1\le u<h$ is realized at the basic price

$$
r_h=dh+N/h\le 5h+1,\qquad N=(h+u)(h+1),
$$

where $d=2$ for $u\le h-2$ and $d=3$ otherwise. In fact $N/h<dh$, and the minimum of $t+dN/t$ on $[dh,dN/2]$ is at $dh$, showing membership in $\mathcal V$. The order is $2dN$. The upper certificate consists of a positive semidefinite matrix $C$ of unit diagonal, zero at distinct nonadjacent pairs, with $r_h C\succeq J$ for the all-ones matrix $J$.

Write $r=a/k$ in lowest terms. For each maximal prime power $h\parallel k$ choose $u_h$ so that

$$
(k/h)u_h\equiv a\pmod h,\qquad 1\le u_h<h .
$$

Each $u_h$ is a unit modulo $h$. By the Chinese remainder theorem $\sum_h u_h/h\equiv r\bmod1$. Therefore $r-\sum_h r_h$ is a nonnegative integer under the hypothesis. Add this many isolated vertices to the disjoint union of the chosen graphs. For $k=1$ just use $r$ isolated vertices.

Certificates of this kind multiply by tensor products and add by block sums, the latter by weighted Cauchy–Schwarz. They give the stated upper bounds by tensoring and restricting to an independent set. For the matching lower bounds write $\alpha_j(F)$ for the independence number of the $j$th strong power of $F$. For any $s<\Theta(F)$ with $s>0$, supermultiplicativity gives $\alpha_j(F)\ge c_s s^j$ for all $j\ge0$ with some $c_s>0$, by repeating a fixed successful block. Multiply these estimates for products. For disjoint unions, sum over all assignments of positions to the summands, using the multinomial theorem. Taking roots and letting $s$ approach the corresponding capacity proves all claims of Theorem 1.

## Clearing denominators at a stationary point

For any positive integer $D$ use the three costs

$$
S(D),\qquad T(D)=\sum_{p^e\parallel D}p e^3,\qquad
U(D)=\max_{p^e\parallel D}\log_2(p^e).
$$

All are monotone under divisibility. We produce for each $r\in\mathcal V$ a positive integer $D$ with $Dr$ an algebraic integer and

$$
 S(D)\le r,\qquad T(D)^{1/3}\le C_0(r^{1/3}-1),
 \qquad U(D)\le(\log_2 r)^2.
$$

The middle inequality is imposed only in $\mathcal V_*$. We use $S(n)\le n$ and $T(n)\le C_1 n$. For the latter, $p e^3\le C_1 p^e$ follows from boundedness of $e^3/2^{e-1}$. The sum of the maximal prime powers is at most their product for $n>1$, since each factor is at least two.

For a basic value replace each $XY$ by $M$ to get the expression

$$
c+F(t)+H(y),\qquad y=M/t,
$$

with $F,H$ nonnegative integer polynomials without constant terms. A constant expression has $D=1$. For a left endpoint minimum $t=A$, if $F$ is nonzero then $r\ge A$. If $F=0$ and $H\ne0$, a left endpoint minimum requires a singleton interval and the result is an integer. Thus in the nontrivial case take $D=A^j$ for $j=\deg H$ when $H\ne0$. This gives $S(D)\le A\le r$. For the other costs, a possibly large power of $A$ needs a sharper estimate than $r\ge A$ alone.

We have $j\le\log_2 r$ from $y\ge2$, and hence $U(D)\le(\log_2 r)^2$. For $T$ the direct estimate is $T(D)\le C_1 A j^3$. In $\mathcal V_*$ we have $r\ge A^{j/2}$ as well as $r\ge A$, so $A j^3=O(r)$ by boundedness of $j^3 2^{1-j/2}$ for $j\ge2$. Right endpoints follow by exchanging $A,B$ and $t,y$.

At an interior minimum of a nonconstant expression both $F,H$ are nonzero. Write $d,j$ for their degrees, $a,b$ for their leading coefficients. The equation

$$
 tF'(t)=yH'(y)
$$

after multiplication by $t^j$ is a polynomial in $t$ with integer coefficients and leading coefficient $da$. Hence $da\,t$ is an algebraic integer, as seen by substituting this multiple in the equation to obtain a monic polynomial. Likewise $jb\,y$ is an algebraic integer. We may take

$$
 D=\operatorname{lcm}((da)^d,(jb)^j).
$$

The sum of its distinct prime divisors is bounded by $da+jb\le a2^d+b2^j\le r$. Moreover $d,j\le\log_2 r$ and $da,jb\le r$, proving the $U$ bound. Finally

$$
T(D)\le C_1(d^4 a+j^4 b)\le C_2 r
$$

by boundedness of $d^4/2^d$. For every basic value $r\ge2$ the bound $T(D)=O(r)$ implies the stated inequality with $r^{1/3}-1$. For $r=1$ take $D=1$.

For a sum of values $r,s$ with clearing integers $D,E$ take the least common multiple. Then $S,T$ are at most the sums of their respective bounds, and $U$ is at most the maximum. The bound with $r^{1/3}-1$ is preserved since $(x^{1/3}-1)^3/x$ is increasing for $x\ge1$. For products use $DE$. The costs $S,U$ are subadditive under multiplication, and so is $T^{1/3}$ by the triangle inequality for the weighted cubic norm. The required inequalities follow from $r+s\le rs$ for $r,s\ge2$, superadditivity of squared logarithms under multiplication, and

$$
(rs)^{1/3}-1\ge (r^{1/3}-1)+(s^{1/3}-1).
$$

Factors one are omitted. If the final result is rational then its product with the clearing integer is a rational algebraic integer, hence an integer. Its denominator therefore divides that clearing integer, proving Theorem 2.

The restriction on endpoint prices really matters for this method. Take an odd prime $A$ tending to infinity, $B=2$, $M=2A+1$ and $P(X,Y)=X+Y^j$ with $j=\lfloor\frac12\log_2 A\rfloor$. The logarithmic derivative at the left endpoint is $A-j(2+1/A)^j>0$ for large $A$, so the minimum is there by convexity in $\log t$. The price is $A+o(A)$ with denominator $A^j$. This is an example of a numerical formula in $\mathcal V$. No graph realization is presumed.

## Counting denominators

In this section use natural logarithms. Put $x=\sqrt{R\log R}$ and $L=R/x$, so $x/\log x\asymp L$. We use the following consequences of the [prime number theorem](https://mathworld.wolfram.com/PrimeNumberTheorem.html), namely $\pi(t)\asymp t/\log t$ and the consequences

$$
\sum_{p\le t}\log p\asymp t,\qquad
\sum_{p\le t}p\asymp t^2/\log t,\qquad
\sum_{p\le t}p^{-1/2}=O(\sqrt t/\log t).
$$

For the first two take a fixed sufficiently small fraction of $t$ as the lower cutoff in the lower estimates. The last follows by summing dyadic intervals down to $\sqrt t$ and bounding the rest by summing over all integers below $\sqrt t$.

For an eligible denominator let $e_p$ be the exponent of $p$. The bound on $T$ and Hölder's inequality give

$$
\sum_{p\le x}e_p
\le (CR)^{1/3}\left(\sum_{p\le x}p^{-1/2}\right)^{2/3}
=O(L).
$$

The number of choices of these exponents is $\exp(O(L))$, by distributing at most $O(L)$ units among $O(L)$ places. In the interval $2^i x<p\le 2^{i+1}x$ for $i\ge0$ there are at most $C_3 2^i L$ places and the sum of exponents is at most $C_4 2^{-i}L$, since $e_p\le e_p^3$. The logarithm of the number of choices there is $O((i+1)2^{-i}L)$ by the bound

$$
\log\binom{n+m}{m}\le m(1+\log(1+n/m))
$$

for $m\ge1$, with zero cost at $m=0$. Here $n$ counts places and $m$ is the integer budget. The right side increases with both arguments. Summing over $i$ proves the upper count for denominators. These same estimates yield

$$
\log k\le O(L\log x)+O\left(\sum_{i\ge0}2^{-i}L(\log x+i+1)\right)=O(x).
$$

Each denominator gives at most $Rk$ positive rational values up to $R$, so their total number is at most $\exp(O(x))$.

For the lower bounds choose a small absolute $\eta>0$ so that $6\sum_{p\le\eta x}p<\lfloor R\rfloor-1$ for large $R$. Take $K=\prod_{p\le\eta x}p$. Every divisor of $K$ occurs as a denominator in the last unit interval by Theorem 1. There are $2^{\pi(\eta x)}=\exp(\Omega(L))$ such divisors, $\log K=\Omega(x)$, and the denominator $K$ alone gives $\prod_{p\le\eta x}(p-1)=\exp(\Omega(x))$ distinct reduced values there. The lower estimates follow. This completes Theorem 3.

## The unrestricted formulas as numbers

The analogous orders for the **numerical expressions** in $\mathcal V$ can also be determined. These are limitations and capabilities of the formulas alone. There is no claim that the lower examples in this last section come from graphs.

Up to $R$, the logarithms of both the largest rational denominator and the number of distinct rational values have order $x\log R$. The logarithm of the number of distinct denominators has order $L\log\log R$.

Indeed Theorem 2 bounds the number of prime divisors by $O(L)$, using $\pi(x)=O(L)$ below $x$ and $S(k)\le R$ above it. The prime-power bound gives $\log k=O(L(\log R)^2)=O(x\log R)$. The number of possible prime supports is $\exp(O(L))$ by the dyadic counting proof above applied to zero-one exponents with sum of prime costs at most $R$. Each prime has $O((\log R)^2)$ exponent choices. This proves all three upper bounds, again using at most $Rk$ values per denominator.

For the lower bounds use primes $p$ between $\eta' x$ and $\eta x$, with $\eta>0$ sufficiently small and $\eta'>0$ sufficiently small relative to $\eta$. There are $\Omega(L)$ such primes and $\sum_p 2p<\lfloor R\rfloor-1$. In the basic formula take $A=p$, $B=2$, $M=2p+1$ and

$$
P(X,Y)=X+\sum_{i=1}^m d_i Y^i,\qquad
m=\lfloor(\log_2 p)/4\rfloor,\qquad
0\le d_i\le\lfloor p^{1/4}\rfloor .
$$

The minimum occurs at $t=p$. Indeed the derivative in $\log t$ there is $p-\sum_i i d_i(2+1/p)^i=p-o(p)$, and the objective is convex in $\log t$. The value is below $2p$. The digits give distinct residues modulo one. For two distinct choices, multiply the difference by $p^i$ for the highest differing index $i$. The resulting integer is nonzero modulo $p$. The denominator is precisely $p^j$ when $j$ is the highest nonzero index, and one if there is none.

Sum over the primes. Residues cannot cancel between coprime denominators by the Chinese remainder theorem. Each prime contributes $\exp(\Omega((\log R)^2))$ choices and $\Omega(\log R)$ choices of denominator. Taking the last digit nonzero at every prime yields a denominator with logarithm $\Omega(L(\log R)^2)$. If desired, translate all values by individual nonnegative integers into the final unit interval as before.
