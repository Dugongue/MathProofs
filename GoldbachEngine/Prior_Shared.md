# A common set with one missing sum

Fix a sufficiently large even integer $X$. We construct a **single** set $\mathcal A\subset[1,X]$ that omits the sum $X$ against both the actual primes and itself. At every other nearby even target, including $X-2$ and $X+2$, both counts have the Hardy–Littlewood main term. This remains true locally in the summands and in small progressions. The same set has a Bombieri–Vinogradov estimate nearly to the square root.

The construction tests whether sharing the first set across targets and imposing the self-pair symmetry can rule out an isolated failure. It makes no assertion that the primes themselves admit a failure.

## Theorem

Let $\mathbb P$ denote the primes and put

$$
L=\log X,\quad T=L^{1/3},\quad z=\exp(L^{1/8}),\quad
K=\sqrt X e^{-T},\qquad
\mathfrak S(m)=2\prod_{q>2}\left(1-\frac1{(q-1)^2}\right)
\prod_{q\mid m,\ q>2}\frac{q-1}{q-2}
$$

with prime products. There are sets $\mathcal A=\mathcal A_X$ all of whose members have no prime divisor $\le z$, satisfying the following statements.

1. $X\notin(\mathcal A+\mathbb P)\cup(\mathcal A+\mathcal A)$.
2. For each fixed $B>0$ and intervals $J\subset[2,X]$,
   $$
   \sum_{k\le K}\max_{(c,k)=1}\sup_J
   \left|\#\{u\in J\cap\mathcal A:u\equiv c\bmod k\}
   -\frac1{\varphi(k)}\int_J\frac{dt}{\log t}\right|\ll_B X L^{-B}.
   \tag{1}
   $$
3. Fix $A>0$. For **every** even $n\in[X/2,3X/2]$ other than $X$, every interval $I\subset[1,X]\cap[n-X,n-1]$ of length $H\ge X/L^A$, and every $d\le L^A$ and $b\bmod d$ with $(b(n-b),d)=1$, both $\mathcal B=\mathbb P$ and $\mathcal B=\mathcal A$ satisfy
   $$
   \#\{u\in I\cap\mathcal A:u\equiv b\bmod d,\ n-u\in\mathcal B\}
   =(1+o_A(1))\frac{\mathfrak S(nd)H}{\varphi(d)L^2}. \tag{2}
   $$
   These are ordered counts. All errors are uniform in the stated ranges.

The scale $X$ varies, and one set works throughout its entire window. We do not require compatibility between different scales.

## 1. Replacing primes by products of two large primes

Write $E=Xe^{-T/4}$, $Q=\sqrt X e^{-0.9T}$. We first construct a positive weighted substitute for primes on $[E,X]$ which is indistinguishable in progressions through $Q$, **including nonreduced classes**. This last point matters after reflection about $X/2$.

Let $\mathcal R$ be the primes in $[\sqrt X e^{-3T/4},\sqrt X e^{-T/2}]$ and $D=\sum_{r\in\mathcal R}1/r\asymp L^{-2/3}$ by the prime number theorem with logarithmic savings and partial summation. On $[E,X]$ put

$$
W(m)=
\begin{cases}
\displaystyle\frac{\log s}{D\log m},&m=rs,\quad r\in\mathcal R,\quad s\in\mathbb P,\\
0,&\text{otherwise}.
\end{cases}
$$

Here $s\ge\sqrt X e^{T/4}$, so the factorization is unique, both factors exceed $Q$, and $0\le W\ll L^{2/3}$. Put $f(m)=W(m)-\mathbf1_{\mathbb P}(m)$. We claim for every fixed $B>0$,

$$
\sum_{k\le Q}\max_{c\bmod k}\sup_{J\subset[E,X]}
\left|\sum_{m\in J,\ m\equiv c\bmod k}f(m)\right|
\ll_B XL^{-B}, \tag{3}
$$

where $J$ ranges over intervals. Nonreduced classes give zero for both terms.

For primes the needed comparison with $\varphi(k)^{-1}\int_J dt/\log t$ follows from [Bombieri–Vinogradov, Harper, Theorem 7.1](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11). At endpoints $t\ge E$, $Q$ is below $\sqrt t$ divided by any fixed logarithmic power. To obtain the supremum, take a grid of spacing at most $XL^{-C}$, $C>B+5$, with $O(L^C)$ points. Sum endpoint errors with extra logarithmic savings and squeeze intermediate counts by positivity. The main-term change costs $O(XL^{1-C})$ in total using $\sum_{k\le X}1/\varphi(k)\ll L$.

For the product term first use weights $\log s$ alone. Its mass in any $J\subset[E,X]$ is
$$
\sum_{r\in\mathcal R}\sum_{s\in J/r,\ s\in\mathbb P}\log s
=D |J|+O_F(XL^{-F})
$$
for every fixed $F$, by the prime number theorem since both endpoints for $s$ have logarithm comparable to $L$. We show that on reduced classes this mass is distributed with factor $1/\varphi(k)$ and summed error as in (3).

For fixed grid endpoints separate $r$ into boxes $[R,(1+\eta)R)$ clipped to $\mathcal R$, with $\eta=L^{-C-5}$. If $J$ has endpoints $a,b'$, bound the $s$ range above by $[a/((1+\eta)R),b'/R]$ and below by $(a/R,b'/((1+\eta)R))$, taking an inverted lower interval as empty. The difference in total masses summed over boxes is $O(\eta XL+L\sqrt X)$ by counting integers for each $r$. Even in the upper boxes all prime factors exceed $Q$.

On each box apply [Tao, Notes 3, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) to the convolution of the two prime sequences, the second weighted by its logarithm. Their size parameters $2R,X/R$ multiply to $2X$, both exceed $X^{1/3}$, and the second moments meet the hypotheses by the pointwise bounds $1,L$. The second sequence has the Siegel–Walfisz property by [the progression theorem at its endpoints](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/). Removing primes dividing an auxiliary integer $\le X^{O(1)}$ costs $O(L^2)$, and the trivial progression bound suffices beyond any suitably large logarithmic power. Thus the theorem gives arbitrary logarithmic savings through $Q$. All factors are units, so the coprime mean there equals the full mean. There are only polynomially many boxes and grid choices in $L$. Summing the errors, squeezing between the boxes and passing off the grid as above proves the assertion, taking $C$ as large as needed. Partial summation with $1/(D\log m)$ now gives the same comparison as for primes and proves (3).

## 2. Sampling a single set

Let $P(z)=\prod_{q\le z}q$, $V=\prod_{q\le z}(1-1/q)$ and put

$$
a(u)=\frac{\mathbf1_{(u,P(z))=1}}{V\log u},\qquad
p(u)=a(u)(1+f(X-u))
$$

on $E\le u\le X-E$, with both zero elsewhere. Reset $p(X/2)=0$. By [Mertens' theorem](https://terrytao.wordpress.com/2013/12/11/mertens-theorems/),
$a(u)\ll L^{-7/8}$ and $0\le p(u)\ll L^{-5/24}$. On each unordered pair $\{u,X-u\}$ choose at most one integer with the respective marginal probabilities $p(u),p(X-u)$, leaving both absent with the remaining probability. Use independent choices across pairs. Since $p(u)=0$ when $X-u$ is prime, both exclusions in part 1 hold deterministically.

We verify (1) in expectation. Truncating the main integral at the support endpoints costs $O(EL)$ after summing over $k$, and the midpoint reset costs $O(K)$. We give the sieve details for the rest. Use the adjacent Bonferroni truncations at orders $j=2\lceil L^{1/10}\rceil$ and $j+1$ of the exclusion of small prime divisors of $u$. All squarefree indices $e$ in them satisfy $e\le Z=z^{j+1}$, so $KZ<Q$ eventually. The inequalities apply to the nonnegative weight $1+f(X-u)$.

On a reduced class modulo $k$ only $(e,k)=1$ contributes. Each term tests one class modulo $ke$. After reflection (3) applies, and partial summation for $1/(V\log u)$ costs at most an absolute factor. Multiplicity $\tau(ke)$, with $\tau$ the divisor count, costs only logarithmic powers. Indeed the discrepancy for modulus $v$ in (3) is trivially $O(LX/v)$, so use Cauchy–Schwarz and $\sum_{v\le X}\tau(v)^2/v\ll L^4$ by the Euler product. This disposes of the signed term in both truncations.

For the constant term, progression rounding costs $O(KZ)$ in total. The main density in front of $du/\log u$ is
$$
\frac{1}{kV}\prod_{q\le z,\ q\nmid k}(1-1/q)
=\frac{1+O(L/z)}{\varphi(k)} .
$$
The product truncation costs at most $(\sum_{q\le z}1/q)^j/j!$ up to an absolute factor, less than every inverse log power. This proves (1) in expectation.

## 3. The common main terms away from the omitted sum

First replace $p(u)$ by $a(u)$ in the mixed count and $p(u)p(n-u)$ by $a(u)a(n-u)$ in the self count. For $n\ne X$, the latter product of marginals is correct before replacement, except for the possible diagonal $2u=n$ which costs at most 1. Indeed the two labels are then in different independent reflection pairs.

We may restrict both $u,n-u$ to $[E,X-E]$, discarding $O(E)$ integers. Both logarithms equal $(1+o(1))L$. In the mixed count start with primes $v=n-u\equiv n-b\bmod d$. For each $q\le z$ not dividing $nd$ remove the class $v\equiv n\bmod q$. All remaining tests are automatic by admissibility and $v>z$. Bonferroni as above and Bombieri–Vinogradov at moduli $de\le dZ$ give the main term
$$
(1+o(1))\frac{H}{\varphi(d)L^2 V}
\prod_{q\le z,\ q\nmid nd}(1-1/(q-1)).
$$
The endpoint estimates are uniform by the same grid argument, and $dZ<Q$. The product divided by $V$ is $(1+o(1))\mathfrak S(nd)$ by multiplying local factors, with omitted prime divisors costing $O(L/z)$. All truncation errors here and below are negligible even for $H/d\ge X/L^{2A}$.

For the self count sieve integers $u\equiv b\bmod d$ by forbidding $0,n\bmod q$ for every $q\le z$ not dividing $d$. Write $\nu_q=1$ if $q\mid n$ and 2 otherwise. The same truncations give
$$
(1+o(1))\frac{H}{dL^2 V^2}
\prod_{q\le z,\ q\nmid d}(1-\nu_q/q).
$$
The rounding errors are at most $O(2^{j+1}Z)$ before normalization. At $q\mid d$ the factor $(1-1/q)^{-2}$ equals the contribution of $q$ to $(d/\varphi(d))\mathfrak S(nd)$, and all other factors match directly up to the negligible tail. This proves both desired main terms with the original $a$ weights.

## 4. Cost of the replacement at other targets

For the self count, the proportion of affected arguments $u$ in the class and interval is $O(L^{-1})$ for prime $X-u$ and $O(L^{-5/3})$ for products in the support of $W(X-u)$, with a factor $(\log L)^{O(1)}$ allowed throughout. Indeed use the two distribution estimates proved in Section 1 before applying $1/(D\log m)$, dividing the product weights by a lower bound $\gg L$ for $\log s$. Nonunit classes give zero. These estimates also hold for the other argument $n-u$ by reflection. The midpoint reset costs $O(1)$. Since $|f|\le1$ at primes and $|f|\ll L^{2/3}$ at products, the total change is
$$
\ll 1+\frac Hd(\log L)^{O(1)} L^{-7/4}
\left(L^{-1}+L^{4/3}L^{-5/3}\right)
=o(H/(dL^2)).
$$
Here the cross term is bounded by half the sum of squares, so coincident product conditions require no independence.

In the mixed count write $h=n-X\ne0$ and $m=X-u$. We must estimate simultaneous primality of $m+h$ and either $m$ or $s$ where $m=rs$ as in Section 1. For this purpose restrict $m+h\ge E$ as before. For fixed $r\in\mathcal R$, or $r=1$ for the prime case, the variable $s$ is in one class modulo $d$ in an interval of length $\le H/r$ since $(r,d)=1$. We claim the count with $s,rs+h$ prime is
$$
\ll \frac H{rd}(\log L)^{O(1)} L^{-3/2}. \tag{4}
$$
Indeed sieve out the two distinct classes $0,-h/r$ modulo primes $q\le w=\exp(L^{3/4})$ not dividing $2drh$. Both primes sought exceed $w$. Use the same even Bonferroni truncation $j$, costing at most $2^jw^j=X^{o(1)}$ in rounding, negligible since $H/(rd)\ge X^{1/2}/L^{2A}$. The product is $O((\log w)^{-2})$ times a power of $\log L$ for omitted factors, since $0<|2drh|\le X^3$ and splitting its prime divisors at $L$ bounds their reciprocal sum by $\log\log L+O(1)$. The truncation error again decays faster than any inverse log power. This proves (4). It is precisely here that $h=0$ is excluded.

Summing (4) with the bound on $a$ gives total change
$$
\ll 1+\frac Hd(\log L)^{O(1)} L^{-7/8-3/2}
(1+L^{2/3}D)=o(H/(dL^2)).
$$
This finishes the proof of (2) in expectation.

## 5. Simultaneous realization

For each progression count in (1) at most $O(X/k)$ independent pairs are relevant, each changing the count by at most two. For each count in (2) changing one pair affects at most four ordered summands. The bounded differences inequality therefore bounds the deviations by $O(L\sqrt{X/k})$ and $O(L\sqrt X)$ respectively, with failure probability $\exp(-\gg L^2)$ for each test. For completeness, expose the independent choices in sequence. The conditional expectation martingale differences have conditional mean zero and lie in $[-4,4]$, so their conditional exponential moments at $t$ are at most $\cosh(4t)\le e^{8t^2}$ by convexity. Multiplication and exponential Markov give the stated tails.

There are polynomially many distinct tests allowing all integer endpoints and $d\le X$. Hence one realization works for all of them. The sum of deviations in (1) is $O(L\sqrt{XK})$, and both error bounds are negligible on the required scales. This proves the theorem.

## 6. A test that separates the constructed set from primes

Denote by $N(\mathcal C)$ the number of $u\in\mathcal C\cap[E,X-E]$ for which $X-u=rs$ occurs in the support of $W$. The set can simultaneously satisfy
$$
N(\mathcal A)\ge(1-o(1))\mathfrak S(X)X/L^2,\qquad
N(\mathbb P)\ll L^{-2/3}\mathfrak S(X)X/L^2.
$$
Indeed $\mathbb E N(\mathcal A)\ge\sum_u a(u)W(X-u)-O(1)$. The sum differs from $\sum_u a(u)\mathbf1_{\mathbb P}(X-u)$ by $O_B(XL^{-B})$ by the expectation comparison in Section 2 at modulus 1. The latter has the mixed main term by Section 3, whose calculation with $a$ holds also for $n=X$. Add this single test to Section 5.

For the genuine primes, fix $r\in\mathcal R$ and sieve $s\le X/r$ for primality of both $s$ and $X-rs$. For $q<X^{1/300}$ forbid $0,X/r\bmod q$, using the modular inverse of $r$. Both desired primes exceed the cutoff. There are $\nu(q)=1$ forbidden classes for $q\mid X$ and 2 otherwise. Put $\rho(q)=\nu(q)/q$, $h(q)=\rho(q)/(1-\rho(q))$, extended multiplicatively to squarefree products of sieve primes. With $Y=X^{1/25}$ and $J=\sum_{d\le Y}h(d)$ over those products, the upper bound is
$$
\frac{X}{rJ}+O(Y^6).
$$
To verify it choose coefficients by inversion over multiples,
$\sum_{d\le Y,\ k\mid d}\lambda_d\rho(d)=\mu(k)h(k)/J$.
Thus $\lambda_1=1$, $|\lambda_d|\le d$. Majorize survival by the square of the sum of $\lambda_d$ for which every prime of $d$ hits a forbidden class. The main quadratic form is
$\sum_{d,e}\lambda_d\lambda_e\rho([d,e])=1/J$
by expanding $1/\rho((d,e))=\sum_{k\mid(d,e)}1/h(k)$, with brackets denoting lcm and parentheses gcd. The rounding error per pair before weighting is at most $de$ by the Chinese remainder theorem, giving the claimed error.

Under the unrestricted normalized $h$ weights the mean logarithm of the product is $\sum_{q<X^{1/300}}\rho(q)\log q\le L/150+O(1)$ by Mertens. Hence Markov gives $1/J\le2\prod_{q<X^{1/300}}(1-\rho(q))\ll\mathfrak S(X)/L^2$ by the same local computation as in Section 3. Sum over $r$, using $D\asymp L^{-2/3}$ and $\sqrt X Y^6=o(X/L^3)$. This proves the separation.

Thus the common set exhibits an isolated failure despite the pair statistics at all surrounding targets. It pays for the missing primes through an excess of almost balanced semiprimes. Excluding this mechanism for genuine primes does not exclude other ways to lose the prime contribution.

## Finite check

[The script](Prior_Checks.md) uses $X=2^{20}$, replaces $E$ by $X/8$ to obtain a nonempty interval and scales all marginals by a common factor approximately $0.310312$. It samples 18,682 labels with a fixed seed. Exact bit-set unions check all 524,289 even targets from $X/2$ through $3X/2$. Both sumsets omit just $X$. At $X-2$ the mixed and self counts are 2,252 and 696, and at $X+2$ they are 4,251 and 1,256. This checks the reflection construction at a finite scale with modified parameters. It does not estimate the asymptotic errors.
