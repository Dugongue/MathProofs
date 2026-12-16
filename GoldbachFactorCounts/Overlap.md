# What overlapping progressions detect

Let $X/2<n\le X$ be even, $L=\log X$, $\delta=(\log n)^{-1/4}$ and $y=n^{1/4-\delta}$. In an interval $I\subset[n/4,3n/4]$ of length $H\ge n/L^A$ take primes $p\equiv b\bmod d$ with $m=n-p$ free of prime divisors below $y$. Write $N_j$ for the count with $\Omega(m)=j$ (with multiplicity), $S=\sum_{j=1}^4 N_j$, $C=N_1+N_4$, $U=N_4$. These exhaust the possibilities for large $X$ since $y^5>n$. A class is admissible if $(b(n-b),d)=1$. Put
$$
M_d=\frac{\mathfrak S(nd) H}{\varphi(d)(\log n)^2},\qquad
\mathfrak S(k)=2\prod_{r>2}\left(1-\frac1{(r-1)^2}\right)
\prod_{\substack{r>2\\r\mid k}}\frac{r-1}{r-2},
$$
with prime products.

**Theorem.** For every fixed $A>0$ there is $B=B(A)>0$ with the following conclusions.

At **every** sufficiently large even target,
$$
S\ge (16-o(1))\delta M_d,\qquad U\le (4096/9+o(1))\delta^3 M_d.
$$
Consequently a Goldbach failure forces $C/S\le(256/9+o(1))\delta^2$.

Apart from $O_A(X/L^A)$ targets the full distribution satisfies
$$
(N_1,N_2,N_3,N_4)
=M_d\big(1+o(1),\ \log 3+o(1),\ J+o(1),\ (1024/9+o(1))\delta^3\big),
$$
where
$$
J=\frac16\int_{1/4}^{1/2}\frac{2\log(3-4t)}{t(1-t)}\,dt .
$$
In particular $C/S\to(1+\log 3+J)^{-1}$, approximately $0.44527$.

In both statements the conclusions hold simultaneously over the indicated intervals. In each dyadic range $D\le d<2D$, $D=1,2,4,\ldots$, $2D\le X/L^B$, omit $O_A(D/L^A)$ moduli and then $O_A(L^{-A})$ of the admissible classes **as a fraction** at each remaining modulus. Omissions can depend on $n$. By increasing $A$ one can include every admissible class at all moduli up to any fixed power of $\log X$. All errors tend to zero uniformly.

The first conclusion extends the [local sieve estimates](LocalFactors.md) to much larger moduli with a loss of some classes. The second distinguishes the typical positive proportion from the necessary bias at any exceptional integer. Neither inference requires statistical independence between progressions.

## 1. Removing the overlap

For any sequence $|a_p|\le1$ on integers in $[1,X]$ write $F(\alpha)=\sum_p a_p e(p\alpha)$ with $e(t)=\exp(2\pi it)$ and $T_d(b)=\sum_{p\equiv b\bmod d}a_p$. If $s\mid d$, finite Fourier inversion and Parseval give
$$
\frac1d\sum_{b\bmod d}|dT_d(b)-sT_s(b)|^2
=\sum_{\substack{q\mid d\\q\nmid s}}\ \sum_{h\bmod q}^{*}|F(h/q)|^2 . \tag{1}
$$
The star restricts to reduced fractions. Projecting onto the classes modulo $s$ keeps exactly those frequencies whose reduced denominator divides $s$.

Suppose $s=s(d)$ contains every divisor of $d$ up to $K=L^k$. Averaging the right hand side over $D\le d<2D$ costs
$$
\ll\sum_{K<q<2D}\frac1q\sum_{h\bmod q}^{*}|F(h/q)|^2
\ll X^2/K+DX . \tag{2}
$$
The first inequality counts multiples. On $V<q\le 2V$ the fractions have spacing at least $1/(4V^2)$, so the [additive large sieve, Theorem 1](https://www.renyi.hu/~gharcos/large_sieve.pdf) gives $O((X+V^2)X/V)$ after the weight. Sum geometrically.

Consequently for any fixed $P$ we can arrange
$$
|dT_d(b)-sT_s(b)|\le X/L^P \tag{3}
$$
with the stated omissions, simultaneously for any predetermined $O(L^G)$ sequences for fixed $G$. Indeed the fraction of classes failing for at least one sequence, averaged over the moduli, is $O(L^{2P+G}(1/K+D/X))$. Choose $k,B>2P+G+2A+10$ and use Markov's inequality. The admissible fraction is $\prod_{r\mid d}(1-\nu_r/r)$ with $\nu_r=1$ if $r\mid n$, $2$ otherwise. This is $\gg L^{-2}$ by Mertens' theorem and convergence of the product of $1-1/(r-1)^2$ over odd primes.

Take $P>A+10$ and apply this to each $N_j$ on grid intervals with spacing comparable to $X/L^{A+4}$. The grid and any fixed number of choices of cutoff cost a fixed power $L^G$. Squeeze arbitrary intervals by inner and outer intervals, with relative length change $O(L^{-4})$. For applying [the local estimates](LocalFactors.md) put grid endpoints at $n/4,3n/4$ and divide that interval into equal pieces. Allow both endpoint conventions and use the local estimates with $A+2$.

## 2. A fixed even target

Take $s$ to be the entire part of $d$ supported on primes $\le K$. For $Q=n^\delta$, only $O_{A,T}(D/L^T)$ of the moduli have $s>Q$, for every fixed $T$. Indeed with $\sigma=1/\log K$ their proportion is bounded by
$$
2Q^{-\sigma}\prod_{r\le K}(1-r^{-1+\sigma})^{-1}
\ll Q^{-\sigma}(\log K)^{O(1)}
$$
by counting multiples of each possible $s$, using $r^\sigma\le e$ and treating bounded primes separately. This decreases faster than any fixed power of $1/L$. Moduli for which $s$ belongs to the exceptional set of the local estimates also cost $O_{A,T}(D/L^T)$ by summing $2D/s$ over that set.

All prime divisors of $d/s$ exceed $K$. Hence $dM_d/(sM_s)=1+O(L/K)$ by multiplying the local corrections, since there are $O(L)$ such primes. Use (3), the estimates for $s$, and $dM_d\gg X/L^{A+2}$. This proves the first assertion. At a failure, typical large progressions inherit the upper bound on $C/S$ even though the original sieve had a much smaller level.

## 3. Typical targets at small moduli

For fixed $j=1,\ldots,4$ let $\mathcal W$ consist of integers $m$ in a grid interval $I'$ of length $H'\gg X/L^A$ in $[X/10,9X/10]$, with exactly $j$ prime factors, all at least $X^a$. Take both
$$
a=1/4-L^{-1/4}\pm 2/L.
$$
These cutoffs bracket $y$ for every target. We will squeeze $n-I$ between grid intervals in this coordinate. Only use targets for which $n-I'\subset[X/12,X]$. To avoid endpoints in the Fourier integral we sum primes up to $X$, with no lower restriction.

For any fixed $k,T>0$, outside $O_A(X/L^A)$ targets (constants can also depend on $k,T$), uniformly over $d\le L^k$, admissible $b$ and these sets,
$$
\sum_{\substack{m\in\mathcal W,\ n-m\ {\rm prime}\\n-m\equiv b\bmod d}}\log(n-m)
=\frac{\mathfrak S(nd)}{\varphi(d)}|\mathcal W|+O(X/L^T). \tag{4}
$$

To prove this, for each fixed residue $c$ restrict $\mathcal W$ to $m\equiv c\bmod d$, taking $c=n-b$ at the end. Let $W(\alpha)$ be the exponential sum of this restricted set, and $P(\alpha)=\sum_{p\le X}(\log p)e(p\alpha)$. The desired sum is the $n$th Fourier coefficient of $PW$.

For any fixed sufficiently large $M$ take $Z=L^z$ with $z$ sufficiently large in terms of $M,k,T,A$. Off the disjoint arcs $|\alpha-h/q|\le Z^3/X$, $q\le Z$, $(h,q)=1$, the [minor arc estimate in Tao, Notes 8, Proposition 18](https://terrytao.wordpress.com/2015/03/30/254a-notes-8-the-hardy-littlewood-circle-method-and-vinogradovs-theorem/) gives $|P|\ll X/L^M$ after discarding higher prime powers. Parseval bounds the sum over targets of squared minor arc errors by $O(X^3/L^{2M})$ per choice of $W$. There are $O(L^{2k+2A+10})$ choices. Taking $2M>2T+2k+3A+15$ suffices.

On an arc $\alpha=h/q+\beta$ replace $P$ by
$$
\frac{\mu(q)}{\varphi(q)}\int_0^X e(\beta t)\,dt
$$
with error $O_F(X/L^F)$ for any fixed $F$ by [Siegel–Walfisz and partial summation](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/), absorbing $1+X|\beta|$ and treating $p<\sqrt X$ trivially. Since the total arc measure is $O(Z^5/X)$ one can take $F>T+5z+2$. For each $m$, integrating the main integral against $e((m-n)\beta)$ gives $1+O(Z^{-3})$ by the sine integral tail, since both $n-m$ and $X-(n-m)$ are $\gg X$. This costs $O(X/Z^2)$ in total. The remaining sum is
$$
\sum_{q\le Z}\frac{\mu(q)}{\varphi(q)}
\sum_{\substack{m\in\mathcal W\\m\equiv c\bmod d}} c_q(m-n),
$$
where $c_q$ denotes the Ramanujan sum.

The set $\mathcal W$ is equidistributed among units modulo $[q,d]$ with additive error $O_F(X/L^F)$ per class for every fixed $F$. Indeed write $m=ur$ with $r$ the largest prime factor and keep $u$ fixed. The range for $r$ is an interval bounded below by $X^a$ and the largest prime factor of $u$ (use 1 at $u=1$). All factors exceed $[q,d]$. Apply Siegel–Walfisz at both ends, summing errors with $\sum_{u\le X}1/u\ll L$ and allowing endpoint rounding over $O(X^{1-a})$ choices. Thus all the replacements together cost $O(X/L^T)$ by increasing $F$.

Conditioned on $m\equiv c\bmod d$, the average of $c_r(m-n)$ is $-1$ at primes $r\mid d$ since $b$ is a unit, and $-c_r(n)/(r-1)$ otherwise by summing over units. Hence the main term is $|\mathcal W|/\varphi(d)$ times the sum through $Z$ of the multiplicative coefficients
$$
a_q=\mu(q)^2 c_q(nd)/\varphi(q)^2.
$$
The full Euler product is $\mathfrak S(nd)$. The absolute tail averaged over $n\le X$ is
$$
\ll d\sum_{q>Z}\tau(q)/\varphi(q)^2\ll d Z^{-1/2},
$$
using $|c_q(nd)|\le\sum_{v\mid(q,nd)}v$ and counting multiples of $v/(v,d)$. Markov's inequality and summation over $d\le L^k$ suffice on taking $z>2(T+2k+A+5)$. This proves (4).

## 4. Counting the underlying products

Write $t_i=\log r_i/L$. By counting ordered prime products and integrating the last prime, we obtain
$$
|\mathcal W|=(1+o(1))\frac{H'}{L}\,V_j(a),
\qquad V_j(a)=\frac1{j!}\int_{\substack{t_i\ge a\\ \sum_{i<j}t_i\le1-a}}
\frac{\prod_{i<j}dt_i/t_i}{1-\sum_{i<j}t_i},
$$
where $V_1=1$. Products with repeated factors cost $O(X^{1-a})$ by summing $X/r^2$. For a fixed product $u$ of the first $j-1$ primes, count the last prime in $I'/u$ by the prime number theorem with arbitrary logarithmic savings. The entire interval is allowed when $\sum t_i\le 1-a-(\log 10)/L$, and it is enough for the upper bound to include the entire interval when $\sum t_i\le1-a$. The count is uniformly $(1+o(1))H'/(uL(1-\sum t_i))$ there. In the reciprocal prime sums partition each coordinate from $a$ in steps $L^{-1/2}$. Mertens' formula with error $O(1/L)$ gives relative $o(1)$ in each cell. The boundary change is relatively $o(1)$ even for $j=4$ since the simplex side $1-ja$ is at least of order $L^{-1/4}$. This proves the formula including its relative precision.

The integral for $j=2$ tends to $\log 3$. Integrating one variable for $j=3$ gives $J$ in the limit. For $j=4$ the integrand before division by $4!$ tends uniformly to $4^4$ and the volume is $(1-4a)^3/6$, giving the stated coefficient $1024/9$.

## 5. Large moduli at typical targets

For the grid sets in Section 3 use the sequence on $p$ equal to $\log p/L$ for primes with $n-p\in\mathcal W$ and zero otherwise. Set
$$
T=\mathfrak S(n)|\mathcal W|/L,\qquad
v_d=\#\{b\bmod d:(b(n-b),d)=1\}.
$$
Use $T$ here as the expected total mass, taking the accuracy exponent in (4) arbitrarily large. Compare $dT_d(b)$ with $dT/v_d$ on the admissible classes and zero elsewhere. Indeed $1/v_d=\mathfrak S(nd)/(\mathfrak S(n)\varphi(d))$ by the prime factors. For $d\le K$ the approximation has error $O(X/L^F)$ for any requested fixed $F$ by (4), since nonadmissible classes contribute zero at these small moduli.

The uniform probability measures on admissible residues project compatibly under reduction to divisors, by the Chinese remainder theorem. Let $g_q(h)$ be the Fourier average of $e(hb/q)$ for this measure at a reduced frequency. Parseval makes the mean squared error over $b\bmod d$ exactly
$$
\sum_{q\mid d}\sum_{h\bmod q}^{*}|F_0(h/q)-Tg_q(h)|^2 ,
$$
where $F_0$ is the exponential sum of the sequence just defined. For $q\le K$ the Fourier error is $O(X/L^F)$ by the small modulus comparison, so even summing $K^2$ squared errors is harmless. For $q>K$ the actual sequence is controlled on average by (2). The comparison measure has zero primitive coefficients at nonsquarefree $q$ since the restrictions only depend on the radical. For squarefree $q$,
$$
\sum_{h\bmod q}^{*}|g_q(h)|^2
=\prod_{r\mid q}\frac{\nu_r}{r-\nu_r}\ll_\epsilon q^{-1+\epsilon},
$$
by prime Parseval and multiplicativity. Thus the comparison tail on average costs $O(T^2 K^{-1/2})$ by counting multiples. We have $T\ll XL$ by Mertens' theorem. Increase $k$ first so this term also fits the Markov argument of Section 1, for example take $k>4P+2G+4A+30$, then choose $F$ and the exponents in (4).

The resulting error $X/L^P$ for the scaled counts is $o(dM_d\delta^3)$. Remove the prime weight, which is uniformly $1+O(1/L)$ on the intervals in use. Apply Section 4, then squeeze by the two grid intervals and two cutoffs. This proves the second assertion.

The loss of targets enters in Section 3. At a single target the high denominators can be controlled by (2), while the frequency of denominator one already contains the unknown total number of prime pairs. Reusing that same coefficient at many moduli cannot establish its positivity.
