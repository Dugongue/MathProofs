# Recovering discarded composites in the single signed test

The signed sum of [the single-sum argument](Prior_Single.md) uses weights that can become negative. On the prime side we recover exactly the loss from negative weights on odd factor counts. On the switched side we exclude a further disjoint set of composites by a least-factor test. These changes retain the original signed sum. There are two results with different scopes.

* A finite integer inequality certifies every target in the three earlier stress tests, including every failure and every rounding ambiguity. It needs no asymptotic threshold.
* Subject to the unsigned sieve estimates in the single-sum and [product arguments](Prior_Products.md), the enlarged sufficient condition below applies uniformly at all sufficiently large targets. An additional simplification has an exceptional set. The results do not prove Goldbach for arbitrary even integers.

## 1. Two corrections

Let $X/2<n\le X$ be even, $I=[X/8,5X/8]$ and $I_n=I\cap(n-I)$. All ordered pairs sum to $n$ and have both entries in $I$. Let $R$ be the ordered prime-pair count. Put $a=0.115$, $b=0.357$, and call $m$ rough if all its prime factors are at least $X^a$. Write $k(m)$ for the number of its prime factors at most $X^b$, and $\Omega(m)$ for their total number without the cutoff, both with multiplicity. Put $\lambda(m)=(-1)^{\Omega(m)}$. On pairs $p+m=n$ with $p$ prime and $m$ rough define
$$
C_0=\sum(2-k(m)),\qquad
D=\tfrac12\sum\lambda(m)(2-k(m)),\qquad
Z=\sum_{\Omega(m)\ {\rm odd}}(k(m)-2)_+,
$$
where $x_+=\max(x,0)$. In particular every positive contribution to $Z$ has a complementary product of at least three primes. The signed observable $D$ is unchanged.

On the switched side take every $j+m=n$ with $m$ rough, $\Omega(m)=3$ and $k(m)=1$. Do not test $j$ for primality in either of these two counts. With $P^-(j)$ its least prime factor, put
$$
V=\#\{P^-(j)\ge X^{1/5}\},\qquad
W=\#\{P^-(j)>X^{1/3}\},\qquad C=V-W.
$$
The count $C$ consists of explicit composites once $X^{1/3}<X/8$. Both $Z$ and $C$ are nonnegative. Their positive contributions are disjoint even as ordered integer pairs, since the first coordinate is prime in one and composite in the other.

**Finite identity and bounds.** Assume $X^b<X/8$ and $X^{1/3}<X/8$. Let $U$ count those switched pairs for which $j$ actually is prime. Then
$$
2R=C_0/2-D+Z-U,\qquad
\boxed{4R\ge C_0-2D+2Z-2W\ge C_0-2D-2V.} \tag{1}
$$
Indeed $C_0/2-D$ selects odd $\Omega$ with weight $2-k$. A prime contributes two. At most two factors can exceed $X^b$ since $3b>1$. Every odd-count composite thus has at least one marked factor. If it has just one, it must be a triple and its contribution is counted in $U$. Two marks contribute zero and larger counts contribute exactly $-Z$ in total. This proves the identity. Every prime on the switched side survives both tests, giving $U\le W\le V$.

The stronger lower bound gains $(Z+C)/2$ in the scale of $R$ before rounding. In fact the stronger bound leaves a loss of exactly $(W-U)/2$. This loss counts products of two primes in the switched first coordinate, each exceeding $X^{1/3}$. Three such factors would already exceed $X$.

## 2. Pointwise sufficient input

Use $L=\log X$ and the earlier normalization
$$
M=\mathfrak S(n)|I_n|/L^2,\qquad
\mathfrak S(n)=2\prod_{q>2}(1-(q-1)^{-2})
             \prod_{q\mid n,\ q>2}\frac{q-1}{q-2},
$$
where $q$ ranges over primes and $|I_n|$ is interval length. In terms of the estimates from the cited arguments, at every sufficiently large even target the new bound is
$$
\boxed{2R\ge Z-D+\max\{0.04M+C,\ 0.935M-W\}.} \tag{2}
$$
Thus positivity follows if $D$ is strictly below $Z$ plus this maximum. This always includes the former sufficient condition $D<0.04M$. It does not require cancellation of a second signed sum.

To justify (2), first note that $C_0/2=S-T/2$ in Section 2 of the [single-sum argument](Prior_Single.md). That calculation gives a lower limiting coefficient greater than $4.860784-7.850266/2=0.935651$ in units of $M$. Using $U\le W$ proves the second option. For the first option it is important that the upper estimate extends to $V$. An upper estimate only for $U$ would be insufficient. Section 4 of the [product argument](Prior_Products.md) starts its switched upper sieve at exponent $0.1$ and subtracts lower estimates for the least eligible prime up through $19/96<1/5$. Every first coordinate counted by $V$ survives all those exclusions, even if the sieve omits factors dividing $n$. The indicated triple population is the same one used for $U$, and repeated large primes cost $O(X^{1-b})$ by summing $X/q^2$ over $q>X^b$. Consequently
$$
V\le(3.4474 J+o(1))M,\qquad
J=\int_a^{1-2b}\frac{\log((1-b-v)/b)}{v(1-v)}\,dv<0.259426.
$$
Since $U\le V-C$ and $0.935651-3.4474\cdot0.259426>0.04$, the first option follows. The analytic dependency here includes the modulus splitting and the numerical bounds in the two earlier arguments. Finite replay does not verify those inputs.

## 3. A larger allowance outside a numerical exceptional set

For some $c>0$, outside $O(X\exp(-c L^{1/3}))$ targets, we have
$$
W\le(2J+o(1))M.
$$
In particular **$D\le Z+0.416M$ suffices on these targets** for sufficiently large $X$, since $0.935-2\cdot0.259426>0.416$. There is no additional progression exclusion in the estimate for $W$.

Here are the details of the application of the [mixed switching proof](Prior_Mixed.md). Split $W=W_1+W_2$ according to $\Omega(j)=1,2$. These counts are used only in the proof of the typical estimate. The finite algorithm never separates them. Since $\log 2<1$,
$$
W\le W_1+W_2/\log 2.
$$
The two populations of $j$ have limiting volumes $1$ and
$\tfrac12\int_{1/3}^{2/3}dt/(t(1-t))=\log 2$.
In particular after weighting, the two volumes agree. The product variable $m$ has volume $J$. Ordered lists for equal-status factors are divided by the appropriate factorial. Ties have power-saving total cost. The continuous densities on $I$ are the volumes divided by $L$, with $O(L^{-2})$ errors and total variation $O(1/L)$. This follows by fixing all but the last prime and writing its value as the product variable divided by the fixed factors. All logarithmic shares are bounded away from zero, so replacing $\log j/L$ or $\log m/L$ by 1 changes the scaled integrals by $O(1/L)$.

Take $Q=\exp(L^{1/3})$ and the arcs of radius $Q/X$ at reduced fractions of denominator at most $Q$. The [bilinear estimate](Prior_Arcs.md) for the triple sum applies with the two large factors above $X^b$ and the third at least $X^a$. In particular both grouped variables in the dyadic argument have size $\gg X^b$. Off the arcs the bound is $O(XL^6/\sqrt Q)$. The weighted $j$ sequence has bounded coefficients, so Parseval gives a sum of squared minor-arc errors $O(X^3L^{12}/Q)$, losing $O(XL^{18}/Q)$ targets at threshold $X/L^3$.

On the arcs, use [the prime twist estimate](Prior_First.md) and equation (4) of [the mixed argument](Prior_Mixed.md) at factor counts one, two and three. For a possible exceptional character with zero $\beta$, the exceptional density of a product of $k$ primes is its ordinary density times $(-1)^k x^{\beta-1}$ at product value $x$. This holds for one factor directly and for the other counts by successive partial summation. All factor scales are at least $X^a$, so the same exponential savings absorb the character and phase losses. Thus the weighted $j$ density has principal part $2/L+O(L^{-2})$ and exceptional part $O(L^{-2})$ because the signs for one and two factors are opposite and $j^{\beta-1}\le1$.

The arithmetic estimates of Section 3 of the mixed argument depend only on the two character coefficients. After numerator summation the absolute mixed factors sum to $o(\mathfrak S(n))$, and the double exceptional factors to $O(\mathfrak S(n))$. The latter multiply a convolution with one density of size $O(L^{-2})$, giving $O(M/L)$. The principal product gives $(2J+o(1))M$ after omitting $O(XLQ^{-1/2})$ targets for the singular-series tail. This proves the stated estimate, for example with $c=1/3$. The numerical exceptional set may still contain an isolated target.

## 4. Exact replay

Run **python -B rescue.py** using the standard library. The function **audit** takes a dyadic exponent and sweeps every even target in the window. To replay one result independently of the packed products use

~~~python
from rescue import Window, verify

c = Window(18).replay(132422)
print(c)
print(verify(18, 132422, c))
~~~

Here $2D=78$, $C_0=2526$, $Z=160$, $V=63$ and $W=39$. The lower bound rounds up to 673 ordered representations. This target had failed the original signed test. The verifier takes the independently expected scale and target, rejects a changed record and recomputes each input sum.

| $X$ | Original failures | Rounding unresolved | Repaired by $Z$ | By $Z+C$ | By either option in (2) |
|---:|---:|---:|---:|---:|---:|
| 16,384 | 100 | 0 | 87 | 91 | 100 |
| 65,536 | 285 | 1 | 279 | 284 | 286 |
| 262,144 | 304 | 2 | 306 | 306 | 306 |

The last three columns count **numerical input tests** on the union of the first two columns. They use $D-Z<0.04M$, $D-Z-C<0.04M$, then the two options together. The asymptotic starting threshold in (2) is unknown. The following independent finite implications use (1) instead. They certify all 86,016 targets, including the 692 failures and ambiguities.

| $X$ | Even targets | Minimum coarse integer lower bound | Minimum stronger integer lower bound |
|---:|---:|---:|---:|
| 16,384 | 4,096 | 47 | 52 |
| 65,536 | 16,384 | 148 | 170 |
| 262,144 | 65,536 | 448 | 548 |

The program packs integer convolutions in base $2^{32}$, shifting each signed or ordinary coefficient by $e=\log_2 X$ and subtracting $e$ times the first-prime population afterward. The other coefficients are nonnegative. No carry is possible since $2eX<2^{32}$ over the supported range. There are three products of the prime mask with the signed, ordinary and excess weights, and two products of a triple mask with least-factor masks. Each failed or ambiguous input is also checked by direct summation. The scale-dependent cutoffs are implemented by integer powers. To reproduce the earlier rounding bands, the prime product is truncated at 10,000 and the omitted factors are bounded below by the telescoping integer product $9999/10000$. The logarithm of 2 is enclosed by the series for $2\operatorname{atanh}(1/3)$ with a geometric tail.

### What the finite computation knows

The prime mask is used only on the first side. No convolution squares that mask, no direct prime-pair count is supplied, and the switched upper counts check only small divisors of the reflected label. In particular the integer cube-root cutoff lies below the square root of every label on these scales. The earlier sufficient test itself includes a prime-pair contribution $-R$ in $D$. Evaluating that sum by factorization gives substantial arithmetic information about each complement. The combined statistics can therefore constrain $R$ very tightly. The computation does not establish any uniform estimate for them. Even the coarse certificate, which discards both improvements before rounding, already gives the positive finite bounds in the table.
