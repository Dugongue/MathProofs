# Sieving the complementary products in both directions

Let $n$ be even, $n\asymp X$, $L=\log X$. Let $I$ be an interval of length $H\ge X/L^A$ for fixed $A>0$, with $p\asymp X$ and $n-p\asymp X$ throughout $I$. All comparison constants are fixed. Write

$$
M=\frac{\mathfrak S(n)H}{L^2},\qquad
\mathfrak S(n)=2\prod_{r>2}\left(1-\frac1{(r-1)^2}\right)
\prod_{\substack{r>2\\r\mid n}}\frac{r-1}{r-2}
$$

with prime indices. Count primes $p\in I$ in $S(a)$ if every prime divisor of $m=n-p$ is at least $X^a$. Let $P_2(a)$ count those with $\Omega(m)\le2$ including multiplicity, and $R$ those with $m$ prime. Let $\bar J(a)$ be the average of $\sum_{r^j\parallel m}j(\log r/\log m)^2$ on $S(a)$.

**Results.** The basic split below gives $P_2(0.2648)>0.0011M$ and $S(0.2775)>0.00168M$ for all sufficiently large even targets. With the further modulus split of [the single-sum argument](Prior_Single.md) we obtain

$$
P_2(0.2683)>0.0004M,\qquad S(0.28)>0.00007M .
$$

At $a=1/4+o(1)$ the stronger split gives

$$
0.40534<\bar J(a)<0.602884+0.419R/S(a).
$$

This excludes the earlier fourth-root zero-prime extremizers near $0.38708906$ and $0.60634596$. It still permits zero prime pairs. The two factors allowed in $P_2$ and the three allowed in $S(0.28)$ are materially different.

## 1. The switched estimate

Consider a fixed number $k\ge2$ of prime factors with shares $t_i=\log r_i/L$ bounded below by a fixed $\sigma>0$. Take ordered tuples in a fixed region of shares with negligible boundary on the limiting simplex $\sum t_i=1$. Suppose one specified share is at most $1/3$ up to $O(1/L)$. The number of tuples with $m=\prod r_i\in n-I$ and $n-m$ prime is at most

$$
(K V+o(1))M,\qquad K=3.4474,\qquad
V=\int_{\rm region}\frac{dt_1\cdots dt_{k-1}}{t_1\cdots t_k},\quad
t_k=1-\sum_{i<k}t_i . \tag{1}
$$

Divide by the number of orderings used when counting unordered products. Equal factors cost $O(X^{1-\sigma})$ with fixed multiplicity. The estimate extends to continuous nonnegative weights by upper sums. In particular a marked prime of exponent from $0.115$ to $0.286$ and two other primes of exponents at least $0.357$ satisfy the size conditions. If the latter two are unordered the divisor is two. Without a specified small share the ordinary bound with multiplier four applies.

We prove (1) together with a lower estimate for $S$. We use two populations, ordinary primes $p\in I$ sieving $n-p$, and products $m\in n-I$ sieving $n-m$. In the product case first work in fixed exponent boxes, separating the marked prime from the other factors. The latter sequence is bounded by $(k-1)!$. The unsieved total $Y$ is at most $(V+o(1))H/L$. Indeed fixing the first $k-1$ factors with product $P$, the last prime belongs to an interval of length $H/P$ with logarithmic denominator $t_k L+O(1)$. Its endpoints are comparable to $X/P$, at least a fixed power of $X$ up to constants for nonempty boxes. The prime number theorem with arbitrary log savings and reciprocal prime sums on the other factors give this upper integral. Use outer boxes allowing an $O(1/L)$ shift in the final share, then refine. The ordinary population has $Y\sim H/L$.

Normalize sieve main terms by $Y\mathfrak S(n)/L$, allowing additive $o(M)$ errors. At primes $r\nmid n$ the divisor test on the reflection has density $1/(r-1)$. For ordinary primes other small divisors are impossible. For products omit tests at $r\mid n$ throughout, including in the least-divisor decomposition. This enlarges the final surviving set containing the desired primes.

## 2. Distribution with a distinguished divisor

For both populations the discrepancy from $Y/\varphi(q)$ in the class $n\bmod q$, $(q,n)=1$, has absolute sum $O_C(XL^{-C})$ through any fixed level below $1/2$. Use [Bombieri–Vinogradov in prime-counting form](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11) and [the convolution version, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/). For products separate the product interval by multiplicative boxes of ratio $1+L^{-D'}$ for sufficiently large $D'$. Use inner and outer unions, increasing the savings for the log-power number of boxes. The population difference is $O_k(1+XL^{-D'})$ by bounded multiplicity. Both variables have polynomial size parameters and the marked prime satisfies Siegel–Walfisz. Removing the unit restriction on a product mean costs in aggregate at most

$$
\ll X L^{O(1)}\sum_{r\ge X^\sigma}1/r^2,
$$

since at most $O(X/r)$ products share a specified prime $r$ and the sum of $1/\varphi(q)$ over its multiples is $O(L/r)$. This also handles log-power weights at all the levels below.

Put $\theta=7/32$, $z=1/10$, $c=2-\theta-1/3$, $r_1=25/128$, $r_2=(1-\theta/2-1/3)/(5/2)$, $r_3=(c-1/2)/4$. The $r_i$ here are breakpoints. Use the remaining level exponent

$$
d(t)=\begin{cases}
(1-t)/2&z\le t\le r_1,\\
1-\theta/2-5t/2&r_1\le t\le r_2,\\
c-5t&r_2\le t\le r_3,\\
1/2-t&r_3\le t\le1/4 .
\end{cases} \tag{2}
$$

For a distinguished divisor prime of exponent $t$ we need discrepancy summed with weights given by the convolution of its interval indicator and a well-factorable sequence at level $X^{D}$, $D=d(t)-\xi$, for arbitrarily small fixed $\xi>0$. The latter sequence splits for every factorization of this level into two support lengths as the convolution of sequences on those lengths. All individual coefficients and the full weights here are bounded by fixed log powers. We need this for **products only through $t=19/96$** and for ordinary primes through $r_3$. Above $r_3$ ordinary distribution suffices in (2).

Use [Lichtman, Proposition 5.2 and (5.19)–(5.20)](https://arxiv.org/pdf/2309.08522#page=20). On a dyadic scale $x\asymp X$ put $N=x^u$ for the Type II variable. Take $3\epsilon\le u\le1/3+3\epsilon$ with $\epsilon$ sufficiently small compared with $\xi,\sigma$. Split the three modulus factors at exponents

$$
v_1=\min(u-2\epsilon,D),\qquad v_2=t,\qquad v_3=D-v_1 .
$$

The distinguished prime is in the **second** factor. The other two use well-factorability. The hypotheses for $|n|<x^{1+\epsilon}$ are

$$
\begin{aligned}
v_1&<u-\epsilon,\\
2u+v_2+2v_3&<1-8\epsilon,\\
u+v_1+5v_2+2v_3+
\max\{\theta(1+\epsilon),2\theta(u+v_3-v_2)\}&<2-15\epsilon.
\end{aligned}
$$

Changing between $X$ and $x$ costs $O(1/L)$ in exponents. The maximum equals its first entry since $D\le0.45$ and $u+v_3\le\max(D+2\epsilon,1/3+3\epsilon)$. When $v_1=u-2\epsilon$ the last two left sides are $2D+t+O(\epsilon)$ and $2D+5t+\theta+O(\epsilon)$, giving slack $2\xi$ before errors. When $v_1=D$ the bounds are $2/3+t+O(\epsilon)$ and $1/3+D+5t+\theta+O(\epsilon)$, sufficient by the third branch. Narrow fixed intervals preserve the slack, as does dyadic subdivision by monotonicity of the original powers.

For products the marked prime itself is $N$. Its sequence is supported above $x^{1/(\log\log x)^3}$, satisfies (2.2) by prime Siegel–Walfisz at its interval endpoints, and the other sequence is bounded after scaling. Subdivide dyadically and apply Proposition 5.2. The product interval is separated as in (5.19) or by positive inner and outer unions as above. For the latter method apply the estimate separately to the positive and negative parts of the small-divisor sequence below, both admitting the same splittings. The enlarged-box mean cost is $O_k((1+XL^{-D'})L^{O(1)})$ for arbitrarily large $D'$. In particular $u=0.115+o(1)$ lies safely inside the range.

For ordinary primes apply [Lichtman, Section 3](https://arxiv.org/pdf/2309.08522#page=10) with the above split substituted at (5.20). Insert the three-pair Heath-Brown identity on integers with least prime factor exceeding $x^{1/(\log\log x)^3}$. A dyadic variable between $x^{3\epsilon}$ and $x^{1/3+3\epsilon}$ supplies $N$, with the remaining variables grouped. The divisor truncation and interval separation through (5.19) precede the choice of modulus split. Rough restriction of $1$ or $\mu$ convolves it with $\mu$ or $1$, respectively, restricted to smooth integers below that prime cutoff. Their reciprocal mass is $O(\log x)$ and the tail above $\sqrt N$ saves arbitrary log powers by Rankin's bound at exponent $(\log\log x)^3/\log x$. Thus (2.2) follows from the unrestricted version by convolution and partial summation for log weights. With no medium variable, one large unrestricted variable is handled by Lemma 3.4, and two by Proposition 3.2 since the remaining product is $O(x^{12\epsilon})$ and the modulus below $x^{0.60}$. These estimates allow absolute summation with log weights. Prime powers cost $x^{1/2+o(1)}$ by divisor counting since the reflection is nonzero. Partial summation restores prime counts. The weight can be factored anew for each dyadic sum.
## 3. Passing to the sieve functions

Write $U(d,t)=e^{-\gamma}F(d/t)/t$, $V(d,t)=e^{-\gamma}f(d/t)/t$ for the upper and lower linear sieve functions. Recall $sF(s)=2e^\gamma$ through three and $f(s)=0$ through two, with $(sF(s))'=f(s-1)$ and $(sf(s))'=F(s-1)$ beyond these cutoffs. We use $F\ge1\ge f$. For the linear sieve see [Tao's notes](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/).

Initially sift to $X^z$ with ordinary level tending to $1/2$ from below. The upper and lower constants are $U(1/2,z)$ and $V(1/2,z)$ by Mertens' estimate

$$
\prod_{\ell<X^t,\ \ell\nmid n}\left(1-\frac1{\ell-1}\right)
\sim\frac{e^{-\gamma}\mathfrak S(n)}{tL}
$$

over primes. For the losses from increasing the cutoff partition by the least eligible divisor prime $r=X^t$ of the reflected integer. The upper and lower cost densities relative to $dt/t$ are $U(d(t),t)$ and $V(d(t),t)$. Partition $t$ into small fixed intervals, taking the smallest level with slack. To bound from above or below sift the quotient to the lower or upper endpoint respectively. Repetitions of $r$ cost $O(\sum_{r\ge X^z}X/r^2)=o(M)$ by bounded multiplicity. Summing $1/(r-1)$ gives $dt/t$.

Here are details justifying the required weight splitting. Fix remaining exponent $d_0<D$ and small $h>0$. Expand the sifted count at a current exponent $t'$ as the count sifted at $h$ minus the terms with least eligible exponent in $[h,t')$. This gives prefixes of decreasing exponents $w_i\ge h$. Discard a negative call for an upper bound if $\sum_{j<i}w_j+3w_i\ge d_0$. For a lower bound discard a positive call by that test. Start a lower bound only when $d_0>2t'$, otherwise use zero. Every retained index satisfies $\sum_{j<i}w_j+2w_i\le d_0$ by its test, the preceding test and ordering, or the initial lower-bound condition. The upper case starts with $d_0>t'$. The comparison follows from

$$
U(d,t')=U(d,h)-\int_h^{t'}V(d-v,v)\,dv/v
$$

and the counterpart interchanging $U,V$ for $d>2t'$. Discarded terms have comparison value zero. At terminals the comparisons have the required direction since $F\ge1\ge f$.

Group eligible small primes by exponent in $[h/2^{j+1},h/2^j)$, using nonempty groups. Use Bonferroni upper and lower sums $U_j,L_j$ of orders $m_j,m_j-1$, where $m_j$ is the first even integer at least $h^{-1/2}/8+j$. The upper weight is $\prod U_j$. Subtracting $\sum_j(U_j-L_j)\prod_{i\ne j}U_i$ gives a lower weight by telescoping. Support is below $X^{\sqrt h}$ for small $h$, and coefficients are bounded by one plus the number of groups. The local density sum per group is bounded by an absolute constant $C$ by Mertens' estimates. Each density is at most $1/2$, so each survival product is at least $e^{-2C}$. The difference of the expected group weights is at most $C^{m_j}/m_j!$. Summation gives relative terminal error $O(\exp(-1/\sqrt h))$.

On sufficiently fine fixed exponent boxes the retained factors fit successively into the larger of two remaining capacities of initial sum $D$ by the prefix inequality and slack $D-d_0$. The small-prime weight fits last. Each grouped coefficient has at most a fixed factorial many assignments of large factors and the small-prime part is determined. This gives the splitting in Section 2, including for either sign part of the terminal sequence. Boundary boxes, including ties, can be enlarged by positivity of actual terminal counts and bounded with upper weights. They have vanishing limiting mass as the mesh shrinks. The distinguished prime may meet a boundary box, with at most another fixed multiplicity. When sifting the quotient to an upper endpoint, include the distinguished prime among the tests on the quotient. Coincidence in an expanded prefix thus imposes divisibility by its square. The corresponding local factor has relative correction $1+O(X^{-z})$ since the small sieve primes are below it. Summing the integrated terminal errors costs $O(h^{-2}\exp(-1/\sqrt h))$ since ordered prefix integrals sum to at most $\exp(\int_h^1 dv/v)=1/h$. First let $X$ tend to infinity, refine the prefix mesh and send $h$ to zero, then refine the distinguished intervals and remove the level slack.

## 4. Evaluating the switched upper and ordinary lower bounds

Set $g(u)=\log(u-1)/u$. On the product side start with the upper sieve and subtract **lower** estimates through $t=19/96$, where $d(t)=2t$. Every prime reflection survives. Through the initial ratio five the differential equations give $U(1/2,z)=4(1+\int_2^4 g(u)\,du)$. Moreover $V(d,t)\ge(2/d)\log(d/t-1)$ for $d/t\ge2$, since $sF(s)\ge2e^\gamma$. On a branch $d(t)=p-qt$ substitute $u=d(t)/t$, with $dt/(td(t))=-du/(pu)$. The ratio goes from $4.5$ to $2.06$ to $2$. The resulting upper coefficient is

$$
4-4\int_4^{4.5}g(u)\,du+
(4-128/57)\int_2^{2.06}g(u)\,du<3.4474.
$$

This proves (1). Without a marked prime one may instead take the ordinary upper sieve at ratio three, giving four.

For ordinary first primes start with the lower sieve and subtract **upper** estimates through $1/4$. Here

$$
V(1/2,z)=4\log4+4\int_2^3 g(u)\log\frac4{u+1}\,du
$$

by two integrations of the differential equations. In the subtractions $U(d,t)=2/d$ except on $[z,1/7]$, where the extra term is $(2/d)\int_2^{d/t-1} g(u)\,du$. Integrating this extra term against $dt/t$ gives $4\int_2^{3.5}g(u)\log(4.5/(u+1))\,du$ by the same substitution. Combining terms gives

$$
\liminf S(1/4)/M\ge
4\log4-4\log(9/8)\int_2^3 g(u)\,du
-4\int_3^{3.5}g(u)\log\frac{4.5}{u+1}\,du
-\int_{z}^{1/4}\frac{2\,dt}{td(t)}>0.77403. \tag{3}
$$

**Additional split from the single-sum argument.** The second branch of (2) can be continued up to $t_*=57/224$, with the endpoint obtained by a limit. On a compact subinterval below $t_*$ choose the slack so that $D>t$. When $u-2\epsilon>D$, put the distinguished prime in the first factor together with a portion of the remaining sequence. Use

$$
v_1=u-2\epsilon,\qquad v_2=t+D-v_1,\qquad v_3=0.
$$

Indeed $v_1-t>0$ and $v_2>0$, and this uses just a two-factor splitting at total exponent $D$. The second test in Section 2 has left side $u+t+D+O(\epsilon)<1-8\epsilon$ since $t+D<0.60$. The final test has left side $5(t+D)-3u+\theta+O(\epsilon)\le5t+2D+\theta+O(\epsilon)$ and hence the required slack. The case $u-2\epsilon\le D$ uses the original split. This change affects only the ordinary side. With $d(t)=57/64-5t/2$ from $r_1$ onward, (3) exceeds $0.8354$. The same subtraction formula holds up to $t_*$ by continuity. To pass to the endpoint, the cost of a vanishing strip can also be bounded by (1) on the two- and three-factor products there.
## 5. Changing from divisor costs to product costs

For $0.227\le a\le0.28$ set

$$
T(a)=\frac13\int_a^{1-2a}\frac{\log((1-t-a)/a)}{t(1-t)}\,dt,
\qquad Q(a)=\frac{\max(0,1-4a)^3}{144a^3(1-3a)}.
$$

These are the unordered triple volume and an upper bound on the unordered quadruple volume. The former follows by integrating two shares with prescribed sum, the latter by taking the minimum product of four shares at a vertex and multiplying its reciprocal by the simplex volume divided by $24$. The minimum follows by concavity of the logarithm. Mark the first share at most $1/3$ for (1), allowing a shift of $O(1/L)$ on the boundary. Five factors are impossible.

If $S(v)/M$ has lower constant $b_v$ and $v\le a\le0.28$, another lower constant at $a$ is

$$
b_a=b_v-K\left(\log\frac{a(1-v)}{v(1-a)}+T(v)-T(a)+Q(v)\right). \tag{4}
$$

Indeed lost semiprimes have smaller exponent in $[v,a]$, lost triples occupy the difference of two simplices, and we can charge all quadruples. When $v=a$ we simply retain the given bound. The lower constant for $P_2(a)/M$ is then $b_a-K(T(a)+Q(a))$. All these statements allow additive $o(1)$ terms. They extend to $a=1/4+o(1)$ by monotonicity and continuity.

For the basic split stop the subtractions of (3) at $v=0.246$. This restores $4\log((1/2-v)/v)$ to $0.77403$. Apply (4) to $a=1/4$ to get $0.77563$. Apply (4) again from $1/4$ to the larger cutoffs. For $0.227$ restore the integral from $0.227$ to $1/4$ using (2). For the stronger split start at $1/4$ with $0.8354$. Subtract the ordinary cost in (3) with the continued second branch up to $v=0.2525$, then use (4) above $v$. The choice to change bounds before $t_*$ improves the final lower constant because the product cost becomes smaller.

## 6. Concentration certificates

Let $G(t)=1-2t(1-t)$ and $\rho=R/S(a)$. For $1/3\le w\le1/2$ and $a\le v\le1/3$ put $h=G(w)$, $j=G(v)$ and

$$
\begin{aligned}
W&=(1-2a)\log((1-2a)/a)-(1-3a),\\
E_-&=K\big(W-(1-h)T(a)+(h-1/4)Q(a)\big)\\
&\quad+4\left(1-2w-2w(1-w)\log((1-w)/w)\right),\\
E_+&=K\left(2v(1-v)\log\frac{v(1-a)}{a(1-v)}-2(v-a)\right).
\end{aligned}
$$

For positive $b_a$ the mean obeys

$$
h-E_-/b_a-o(1)\le\bar J(a)\le j+E_+/b_a+(1-j)\rho+o(1).
$$

Indeed all triple scores are below $1/2$ by convexity on the simplex, and quadruple scores are at least $1/4$. The integral of one minus the score over the triple volume is $W$, by expanding $2\sum_{i<j}t_it_j$ and cancelling two factors of the denominator. The semiprime score is $G(t)$ up to $o(1)$ for the smaller exponent $t$. Integrating its deficit below $h$ on $[w,1/2]$ with density $4/(t(1-t))$ gives the second term of $E_-$. Its excess above $j$ on $[a,v]$ is bounded with density $K/(t(1-t))$, giving $E_+$. The remaining excess comes from primes. An individual floor of $1/3$ applies for $a\ge1/4$ up to a negligible four-factor contribution, and $1/4$ otherwise.

For the basic split the bounds give

* $\bar J(0.227)>0.41453$,
* $P_2(1/4)>0.268 M$ and $0.398001<\bar J(1/4)<0.604417+0.41554\rho$,
* $\bar J(0.2775)<0.598969+0.401077\rho$.

The further split gives the bounds at the start and $\bar J(0.28)<0.596802+0.40321\rho$. This is a sufficient mean test at a smaller surviving population. The inequalities alone still admit the following zero-prime example on the displayed cutoffs. Place only semiprime mass with density $K/(t(1-t))$ on $[0.227,1/3]$ in the smaller share. It meets the numerical population floors used here, as is also seen by integrating that density. Its marginal density is below the ordinary upper costs in (2) and their continued second branch wherever used. This example is for the inequalities and is not asserted to occur for actual primes.

## 7. Numerical verification

Run **python -B g12.py** beside the Universal Engine Pointwise module **concentration.py**. The first output gives bounds for (1), (3), the basic improved population and the stronger population. The remaining columns give lower constants for $S/M,P_2/M$, the lower mean, and the upper intercept and prime coefficient. Pairs are rounded outward in units of $10^{-9}$. A zero lower constant denotes only nonnegativity.

The script uses the engine's exact log enclosures and triple-volume bounds, and checks both older extremizers. For $T$ the substitution $t=a+(1-3a)x$ gives a nonnegative series by expanding the logarithm as $\sum_{j\ge1}r^j(1-x^j)/j$ with $r=(1-3a)/(1-2a)$ and the two terms of $1/t+1/(1-t)$ geometrically in $1-x,x$. Polynomial integrals and geometric remainders give the enclosure. All remaining numerical integrals use $256$ midpoint cells with error at most $4(b-a)^3/(24\cdot256^2)$ on $[a,b]$. Indeed for $2\le u\le4.5$ one has $|g|\le1$, $|g'|\le1$, $|g''|\le2$ by differentiation. On $[3,3.5]$ the additional logarithm has magnitude below one and first two derivative magnitudes at most $1/4,1/16$, so four bounds the second derivative of either integrand. The other costs integrate by

$$
\int_l^u\frac{2\,dt}{t(p-qt)}
=\frac2p\log\frac{u(p-ql)}{l(p-qu)}.
$$
