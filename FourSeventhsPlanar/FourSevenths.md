# A four-sevenths bound for noncyclic planar orders

Write $v(t)=t^2+t+1$. A planar difference set of order $n\ge2$ in a finite abelian group $G$ of order $v(n)$ has size $n+1$ and represents each nonzero difference exactly once. Its numerical multipliers are the scalar units modulo the exponent of $G$ taking the set to a translate.

**Theorem.** Let $B(X)$ count the integers $2\le n\le X$ admitting such a difference set with noncyclic numerical multiplier group. For every $\epsilon>0$,
$$
 B(X)\ll_\epsilon X^{4/7+\epsilon}.
$$

This sharpens the $X^{74/125+\epsilon}$ bound of [Five Eisenstein angles](../FiveEisensteinAngles/PlanarAngles.md), building on [Cinna Davis and OpenAI, A power saving for all noncyclic numerical multiplier groups](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/noncyclic/) and their [Sylow three analysis](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/counting/). The count is partial progress on [ProofAtlas 441](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). It leaves the prime-power conjecture open.

The new point is that the difficult range has **exactly five** factors and their common subgroup has size at most three. Any other factors would give a nonreal Eisenstein integer at an angle smaller than its lattice spacing permits. This rigidity lets us use a shorter frequency interval with a reciprocal spacing estimate and optimize its length against a third derivative bound.

## 1. Inputs from the fixed group argument

We use [Five Eisenstein angles](../FiveEisensteinAngles/PlanarAngles.md), sections “The fixed subgroups” and “Counting divisors and oriented axes”. Here is the precise list of facts used. Throughout, $X^{o(1)}$ in upper bounds allows a factor $O_\epsilon(X^\epsilon)$ for every $\epsilon>0$.

Normalize the set to have sum zero. In a noncyclic numerical multiplier group choose $P$ elementary abelian of rank two at a prime $\ell$. On each primary component of $G$ its image is cyclic. For each distinct kernel line of a nontrivial image, the group $U_i$ fixed by that line carries a planar set of order $m_i\ge1$. With $b=|G^P|=v(d)$, allowing $d=0$, there are $k\ge3$ such groups, and
$$
 v(m_i)=b h_i,\quad
 v(n)=b\prod_{i=1}^k h_i,\quad
 h_1>\cdots>h_k>1,\quad
 (h_i,h_j)=1\ (i\ne j),\quad
 d^2\le m_i\le\sqrt n .
\tag{1}
$$
In particular $m_i\ge b/3$.

Call $b\prod_{i\in J}h_i$ a subproduct. There are at most $T^{1/2+o(1)}$ possibilities up to $T$. For nonempty $J$ and $B_0\le b<2B_0$ the count of pairs consisting of the subproduct and $b$ is at most $T^{1/2+o(1)} B_0^{-1/2}$. For $T$ bounded one may use a constant instead. The bounds follow by summing negative powers of $v(m)/b$ subject to $b\mid v(m)$ and $m\ge b/3$, as in (3) of the cited argument.

A plane of order at least two is called good here if its numerical Sylow three-subgroup is cyclic. Orders at most $Y$ admitting a plane of order at least two that is not good number at most $Y^{1/2+o(1)}$ by that same section. The stronger Davis and OpenAI estimate is not needed. For good $U_i$, in the Eisenstein integers with $\omega=(-1+i\sqrt3)/2$,
$$
 m_i-\xi_i\ \mid\ n-\omega,\qquad
 \xi_i\in\{\omega,\bar\omega\}.
\tag{2}
$$
Indeed on $U_i$ the multipliers $m_i,n$ have order three, so one is the other or its square. Simple roots of $v$ lift uniquely away from three, and three occurs only to the first power if at all.

When $m_1,m_2$ tend to infinity, specifying $K=b\prod_{i\ge3} h_i$ and $b$ leaves only $X^{o(1)}$ possibilities for $n\le2X$ if $U_1,U_2$ are good. If only one is good, the same assertion holds upon specifying the other order too. These are the two divisor estimates after (4) of [Five Eisenstein angles](../FiveEisensteinAngles/PlanarAngles.md).

We also need the following fact.
$$
 \text{each }h_i\text{ has a prime divisor not dividing }b .
\tag{3}
$$
Indeed $P$ acts nontrivially on $U_i$ since $h_i>1$. If every prime divisor of $|U_i|$ divided $b$, every member of $P$ would act as one modulo each such prime, because $G^P\subset U_i$ contains a point of each prime order. Take a member $u$ acting nontrivially on $U_i$. Its order there is $\ell$. Its only possible nontrivial component is the $\ell$-primary one, since the kernel of reduction of units modulo a prime power is a group of that prime-power order. For odd $\ell$ and exponent $\ell^a$ there, $u\equiv1\bmod\ell^{a-1}$ and $a\ge2$, by the binomial theorem. The prime two does not divide $|G|$. Thus $(u-1)^2 U_i=0$. A moved point $x$ of the restricted planar set gives $u^2x-ux=ux-x$, contradicting uniqueness of a nonzero difference. Such a point exists because the differences span $U_i$.

## 2. The six-sevenths threshold

Take $X\le n<2X$ and put $N=\sqrt{v(n)}$. Use exact exponents
$$
 \beta=\log_N b,\qquad a_i=\log_N h_i,\qquad r_i=(a_i+\beta)/2 .
$$
Thus $\beta+\sum_i a_i=2$, and $m_i\asymp X^{r_i}$. In counting we can group each specified size in dyadic intervals. Only boundedly many sizes will be specified at once. Replacing their exponents by those of dyadic endpoints changes them by $O(1/\log X)$, with only a polylogarithmic number of boxes.

If any subproduct has exponent in $[6/7,8/7]$, its dyadic interval $[T,2T)$ costs at most
$$
 X^{o(1)} T^{1/2}(1+X/T)\ll X^{4/7+o(1)}
$$
orders, by the subproduct bound and the divisor bound for the number of roots of $v$ modulo each subproduct. Exclude all such subproducts from now on. Then $\beta+a_i<6/7$ since $v(m_i)\ll N$.

Suppose $a_1+a_2\ge8/7$. Both orders grow since $a_2>2/7$. If both planes are good, fixing $K,b$ costs exponent at most $3/7$, and the two-factor estimate finishes. If $U_1$ is not good, choose $m_1$ and count roots of $v$ modulo $v(m_1)$. The cost in the exponent, up to $o(1)$, is
$$
 1-\tfrac32 r_1\le4/7.
$$
If $U_1$ is good but $U_2$ is not, choose $K,b,m_2$. The nonempty-subproduct bound applies since $k\ge3$. The cost is
$$
 (2-a_1-a_2-\beta)/2+(a_2+\beta)/4
 \le 1-3(a_1+a_2)/8\le4/7.
$$

Otherwise $a_1+a_2<6/7$ by exclusion applied to $K$. If $\beta+a_1+a_2>8/7$, then $\beta>2/7$. Choose $b=v(d)$, then $m_1$ with $b\mid v(m_1)$, then $n$ with $v(m_1)\mid v(n)$. Since $m_1\ge b/3$, this costs exponent at most
$$
 \beta/2+r_1-\beta+1-a_1-\beta
 =1-\beta-a_1/2\le5/7-3\beta/4<1/2 .
$$
Thus we may assume $\beta+a_1+a_2<6/7$.

Call an index large if $a_i\ge2/7$. Starting with the subproduct $b h_1h_2$, multiply in all remaining factors of exponent less than $2/7$. The exponent stays below $6/7$, since each step is too short to cross the excluded interval. Each remaining large factor has exponent at most $a_2<3/7$. Thus at least three more large factors are needed to reach two. There cannot be six large factors in total. Indeed $\beta<2/7$ since the first two are large. Each triple of large factors together with $b$ has exponent at least $6/7$, hence greater than $8/7$. Two disjoint triples would give $2+\beta>16/7$, a contradiction.

There are exactly five large indices. Put $\mu=\sum_{i>5}a_i$. We have
$$
 \beta+\mu+a_1+a_2<6/7,\qquad
 a_2\ge(a_3+a_4+a_5)/3>8/21,\qquad
 \beta+\mu<2/21 .
\tag{4}
$$
If one of the five planes is not good, choose its order $m_i$ and a divisor $b$ of its norm. Then choose the two smallest of the four other large orders, $m_j,m_l$, using $b\mid v(m_j),v(m_l)$. The resulting three-factor subproduct with $b$ has exponent greater than $8/7$, so there are only $X^{o(1)}$ choices for $n$. The cost in the exponent is at most
$$
 r_i/2+r_j+r_l-2\beta
 \le \tfrac12\sum_{u=1}^5 r_u-2\beta
 =1/2-\beta-\mu/4 .
$$
Here and below the first five orders tend to infinity.

## 3. Exactly five factors

Take the five large planes good. There is an Eisenstein integer $z$ with
$$
 z\prod_{i=1}^5(m_i-\xi_i)=b^4(n-\omega),\qquad
 |z|^2=b^4\prod_{i>5} h_i .
\tag{5}
$$
For integrality work one Eisenstein prime at a time. The largest of the five factor valuations is at most that of $n-\omega$ by (2). Each other valuation is at most that of $b$ by the pairwise norm gcds in (1), since each factor divides its own norm. Taking norms gives the second identity.

All five arguments are $O(1/m_5)$, so $|\operatorname{Im}z|\ll |z|/m_5$. Suppose the exponent gap
$$
 a_5-3\beta-\mu
\tag{6}
$$
is bounded below by a fixed positive constant. Then $z$ is real for sufficiently large $X$ since the right side tends to zero and nonreal Eisenstein integers have imaginary part at least $\sqrt3/2$ in absolute value.

In fact (6) is uniformly positive. Indeed
$$
 a_5=2-\beta-\mu-a_1-a_2-a_3-a_4
 >8/7-2a_2 \ge 8/7-(6/7-\beta-\mu)
 =2/7+\beta+\mu .
$$
Consequently (6) exceeds $2/7-2\beta>2/21$ by (4).

Thus $z$ is a rational integer dividing $b^4$ by the coefficient of $\omega$ in (5). Any further index would contradict (3) by the norm identity. Hence $k=5$ and $z=b^2$, the sign being positive by the arguments. We now have
$$
 \prod_{i=1}^5(m_i-\xi_i)=b^2(n-\omega).
\tag{7}
$$
No rational prime $q\ne3$ dividing $b$ can divide this product as a rational integer. Indeed the two primes above $q$ are distinct, and only one divides $n-\omega$ since $\omega-\bar\omega$ has norm three. All five factors divide $n-\omega$. As $v(d)$ is never divisible by nine, we conclude $b\in\{1,3\}$.

## 4. A shorter frequency interval

Take dyadic intervals $[M_i,2M_i)$ for the five $m_i$ with $M=M_1\ge M_2\ge\cdots\ge M_5$. Equations (1), (4), (7) and $b\le3$ give
$$
 \prod_i M_i\asymp X,\qquad X^{1/5}\ll M\ll X^{5/21},
 \qquad M M_2\ll X^{3/7}.
\tag{8}
$$
For the upper bound on $M$, use $\beta+a_1<6/7-a_2<10/21$.

Put
$$
 f(x)=\frac{\arg(x-\omega)}{2\pi},\quad
 S_i(j)=\sum_{M_i\le m<2M_i} \exp(2\pi\mathrm i j f(m)),\quad
 Q=\lfloor M X^{3/7}\rfloor .
$$
All integer $m$ in these intervals are allowed. By (7) a signed sum of the five values $f(m_i)$ is $O(1/X)$ modulo one, and each tuple and choice of signs gives at most one $n$. Since $Q=o(X)$, the normalized Fejér kernel $Q^{-2}|\sum_{a=0}^{Q-1}\exp(2\pi\mathrm i a x)|^2$ is at least $1/2$ for such a sum $x$. Its Fourier coefficients are at most $1/Q$. Thus it suffices to bound
$$
 \frac1Q\sum_{|j|<Q}\prod_{i=1}^5 |S_i(j)|.
\tag{9}
$$

For $i\ge2$ we have $M_i^3\ll Q$ by (8), since $M_2^3/M\le M_2^2\le M M_2$. We claim
$$
 \frac1Q\sum_{|j|<Q}|S_i(j)|^4\ll M_i^2 X^{o(1)} .
\tag{10}
$$
Write $R=M_i$. To see this, count pairs of ordered pairs with the two angle sums within $1/Q$. By the arctangent expansion,
$$
 f(m)=-\frac{\sqrt3}{2\pi(2m+1)}+O(R^{-3}).
$$
Thus these quadruples give
$$
 \left|u_1^{-1}+u_2^{-1}-u_3^{-1}-u_4^{-1}\right|\ll R^{-3},
 \qquad 2R<u_j\le4R,
$$
where $u_j=2m_j+1$. The number is $O_\epsilon(R^{2+\epsilon})$ by [Robert and Sargos, Three-dimensional exponential sums with monomials, Theorem 2](https://doi.org/10.1515/CRELLE.2006.012) with power $-1$ and relative spacing a constant times $R^{-2}$. Here the sums of angles are all in a small interval, so taking them modulo one adds no cases.

For completeness, group the pair angles into the $Q$ intervals $[a/Q,(a+1)/Q)$ modulo one. If $c_a$ denotes each count, the preceding estimate bounds $\sum c_a^2$. This suffices even without pointwise separation. Indeed in the exponential sum $S_i(j)^2$ write each angle as $(a+\eta)/Q$ with $0\le\eta<1$, and expand the exponential of $2\pi\mathrm i j\eta/Q$ in powers. At degree $l$ the coefficient at grid point $a$ before the common factor $(2\pi\mathrm i j/Q)^l/l!$ has absolute value at most $c_a$. Discrete Fourier orthogonality over two periods bounds the $\ell^2$ norm for $|j|<Q$ by
$$
 \frac{(2\pi)^l}{l!}\left(2Q\sum_a c_a^2\right)^{1/2}.
$$
Summing over $l$ and squaring proves (10). This is the grid argument for [the GLn additive large sieve](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/GaussianModel/RankTwo/Automorphic/FourthMoment/LargeSieve/BesselAdditiveLargeSieve.lean#L100-L126) used for clusters of equal grid index. The fourth moment follows the grouping by total angle in *A univalent function with just one centre of absolute Taylor convergence*. The reciprocal approximation permits the shorter frequency interval here.

## 5. The remaining sum

For a sufficiently small absolute $c>0$,
$$
 \sum_{|j|\le cM^2}|S_1(j)|\ll M^2\log M .
\tag{11}
$$
Indeed the positive derivative of $f$ is decreasing and comparable to $M^{-2}$ throughout the interval. For $1\le j\le cM^2$ the successive increments of $jf$ are decreasing between a positive constant times $j/M^2$ and $1/2$. Summation by parts gives $O(M^2/j)$, since the reciprocal of $\exp(2\pi\mathrm i x)-1$ on that range has size and total variation $O(M^2/j)$. Add the term at zero and use conjugation.

For $cM^2<|j|<Q$ we have
$$
 |S_1(j)|\ll M^{1/2}X^{1/14}.
\tag{12}
$$
For clarity, the derivative estimates used here are the second and third derivative bounds proved in [Five Eisenstein angles](../FiveEisensteinAngles/PlanarAngles.md), section “A bound for five angles”. The derivatives at orders two and three of $j f(x)$ have magnitude comparable to $|j|M^{-3}$ and $|j|M^{-4}$ respectively on this interval in $x$, by differentiation of the arctangent. Up to $|j|=M^{5/2}$ the second derivative bound gives
$$
 |S_1(j)|\ll M(|j|M^{-3})^{1/2}+(|j|M^{-3})^{-1/2}
 \ll M^{3/4}.
$$
Above this breakpoint put $\lambda=|j|M^{-4}$. Then $M^{-3/2}\le\lambda\le X^{3/7}M^{-3}\ll M^{-6/7}$ by (8). One application of differencing with shift range comparable to $\lambda^{-1/3}$ and the second derivative estimate on the differences gives
$$
 |S_1(j)|\ll M\lambda^{1/6}+M^{1/2}\lambda^{-1/6}
 \ll M^{1/3}Q^{1/6}+M^{3/4}.
$$
Both terms satisfy (12) by (8) and the choice of $Q$.

In (9), (11) and the trivial lengths of the four remaining intervals give
$$
 \ll \frac{M^2\log M}{Q}\frac X M\ll X^{4/7}\log X .
$$
For the rest, apply (12) and Hölder with (10) to get
$$
 \ll M^{1/2} X^{1/14+o(1)}\prod_{i=2}^5 M_i^{1/2}
 \ll X^{4/7+o(1)}.
$$
The dyadic boxes and the bounded number of sign choices are absorbed in the allowed loss. This proves the theorem.
