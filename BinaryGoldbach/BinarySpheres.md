# Prime sums and differences on binary Hamming spheres

Let $n$ be even with $L$ binary digits, $X=2^L$. Number positions from zero. For a set $A$ of internal positions let $n^A$ denote the result of toggling those bits. This keeps the leading bit and parity fixed.

**Theorem.** Fix $0<\eta<1/2$. Suppose $J\subseteq\{1,\ldots,L-2\}$ has size $m\ge (1/2+\eta)L$. For $0\le r\le m$ put $t=\min(r,m-r)$. Among the $r$-element subsets $A$ of $J$, at most a fraction $Ce^{-ct}$ fail either conclusion.

* The integer $n^A$ has at least $a X/\log^2 X$ ordered representations as a sum of two primes.
* It has at least $a X/\log^2 X$ ordered representations as a difference of primes at most $2X$.

Here $a,c,C>0$ are uniform in the center, radius and allowed positions for all sufficiently large $L$, with dependence on $\eta$ permitted. The same holds if $J$ meets every block of $D$ consecutive internal positions, with constants depending on fixed $D$. The theorem uses two recent preprint results specified below. It gives no conclusion at radius zero.

**Consequences.** Every center admits a successful change of exactly a bounded number of permitted bits. Take a fixed $r$ with $Ce^{-cr}<1$. In fact any list of fewer than $e^{ct}/C$ centers with the same $L,J,r$ admits a *single* successful mask by the union bound.

For example, fix $0<\rho<1$ and allow all internal positions. Every center has a point at distance $\lfloor\rho(L-2)\rfloor$ around which the entire ball of radius $\lfloor\delta L\rfloor$ satisfies both conclusions, for some $\delta>0$. Apply the common mask assertion to the ball about the original center. Its size is at most $\exp((L-2)H(\lfloor\delta L\rfloor/(L-2)))$ for small $\delta$, where $H(u)=-u\log u-(1-u)\log(1-u)$, by the binomial theorem. Toggling a common mask preserves distances.

## Analytic inputs

Use $e(u)=\exp(2\pi i u)$ and normalized measure on the circle. For $Y=X,2X$ write

$$
S_Y(\alpha)=\sum_{p\le Y} w(p/Y)(\log p)e(p\alpha)
$$

with the smooth weight of [Li and Liu, Section 2](https://arxiv.org/pdf/2610.26756), between zero and one and equal to one on $[1/8,7/8]$. Use their major arcs of radius $Y^\kappa/(qY)$ about reduced fractions of denominator $q\le Y^\kappa$, writing $\mathfrak m_Y$ for the complement. Their Theorem 1 and Proposition 4.1 give, for the same $\kappa\in(4/9,9/20)$,

$$
\int_{\mathfrak m_Y}|S_Y|^4\ll Y^{5/2}\log^{100}Y.
$$

The major arc Fourier coefficients at every even $u\in[X/2,X]$ of $S_X^2$ and $|S_{2X}|^2$ are each at least $bX$ for an absolute $b>0$. Indeed their main terms are the singular series, bounded below by a positive constant, times the discrete convolution or correlation of the weights. The intervals where both weights equal one have length at least $X/4$, and the error saves a power.

These estimates require a fixed bound $\Theta<11/12$ on the real parts of the nontrivial zeros of all primitive Dirichlet L-functions, including zeta. We use the stated result of [OpenAI, The Quasi-Riemann Hypothesis, September 2026](https://github.com/openai/math/tree/main/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026) with $\Theta=7/8$. The proof below can also be read as an implication from the two arc estimates alone.

For either choice $F=S_X^2$ or $F=|S_{2X}|^2$, set

$$
B(u)=\int_{\mathfrak m_Y} F(\alpha)e(-u\alpha)\,d\alpha .
$$

For $t\ge4$ we prove $\mathbb E_A |B(n^A)|^2\ll X^2e^{-ct}$ for a uniform mask. Outside the event $|B|>bX/2$, Fourier inversion gives a weighted count at least $bX/2$. Each pair contributes at most $\log^2(2X)$. Markov's inequality and a union bound give the claim. Increase $C$ to cover $t<4$.

## Concentration of signed powers

By first toggling all of $J$ if necessary we can assume $r=t\le m/2$. For signs determined by the current bits set $d_j=\sigma_j2^j$ so $n^A=n+\sum_{j\in A}d_j$. Write

$$
G(\alpha)=m^{-1}\sum_{j\in J} e(d_j\alpha).
$$

There exist $\nu<1$ and $\gamma>0$ such that

$$
|\{\alpha:|G(\alpha)|>\nu\}|\ll X^{-1/2-\gamma}. \tag{1}
$$

Choose a large fixed integer $b_0$. Greedily take the least remaining position and skip the next $b_0-1$ positions. The resulting $P$ of size $k$ has $b_0 k\ge m$. Under the bounded gap hypothesis it also has $k\ge (L-O(D+b_0))/(b_0+D)$ since successive choices are at most $b_0+D$ apart. Thus in either case $b_0 k\ge(1/2+\eta')L$ for some fixed $\eta'>0$ and all sufficiently large $b_0,L$.

If $|G|>\nu$, the mean squared distance of the phases from $G/|G|$ is less than $2(1-\nu)$. For any small fixed $\epsilon>0$, by choosing $\nu$ sufficiently close to one, all but $\epsilon k$ phases in $P$ lie in a common arc of length $2^{-b_0}$ from a finite cover. Here $m/k\le b_0$, and one may center the arcs at multiples of $2^{-b_0-1}$. For a given arc each such position prescribes at most two words of length $b_0$ in the expansion of $\alpha$, after reflecting the arc for negative signs. Ignore endpoints of measure zero. The words occupy disjoint digit blocks and are independent under Lebesgue measure. The total measure is at most

$$
O_{b_0}(1)\,2^k(2^{1-b_0})^{(1-\epsilon)k}.
$$

Taking $\epsilon$ small and $b_0$ large gives (1).

## A fourth moment with a prime weight

Write $W=|S_Y|^2$. We claim

$$
\iint W(\alpha)W(\beta)|G(\alpha-\beta)|^4\,d\alpha\,d\beta\ll X^2. \tag{2}
$$

The left side is the average of $|\widehat W(h)|^2$ for $h=d_i+d_j-d_k-d_l$ over four independent uniform indices in $J$. At zero, $\widehat W(0)\ll X\log X$ by Chebyshev's bound. The probability of zero is $O(m^{-2})$. Indeed a nonzero difference $d_i-d_k$ determines the lesser index by its 2-adic valuation, and the choice of which index is lesser determines the other term. Zero differences contribute $m^2$ quadruples. Since $m\gg L$, the diagonal is acceptable.

For nonzero $h$ the Selberg upper sieve for prime pairs gives

$$
|\widehat W(h)|\ll X\prod_{p\mid h,\ p>2}\frac{p-1}{p-2}.
$$

To see this, sieve $v,v+|h|$ on $1\le v\le Y$ by the square argument in [the cube proof](PuncturedCubes.md#upper-bound) with cutoff $Y^{1/10}$, dropping primes at most four. The forbidden density is $1/p$ for $p\mid h$ and $2/p$ otherwise. The denominator there is bounded below by a constant times $\log^2 Y$ divided by the displayed product, by the same truncation argument and the ratio $(1-2/p)/(1-1/p)$. Pairs with a small prime cost $O(Y^{1/10}\log^2 Y)$ and the two logarithmic weights cancel the logarithmic saving.

The squared product has bounded average away from zero. Primes above $L^2$ contribute $O(1)$ as $|h|\le 4X$. Expand the rest with multiplicative squarefree weights $f(p)=((p-1)/(p-2))^2-1=2/p+O(p^{-2})$ on odd primes. Fix three indices. For any odd squarefree $d$, divisibility by $d$ restricts the fourth index to at most two classes modulo $o(d)=\operatorname{ord}_d(2)$, allowing both signs, with $o(1)=1$. Its probability is $O(1/o(d)+1/L)$. The $1/L$ term costs $O(\log^2(2L)/L)$ by Mertens' theorem. Also

$$
\sum_{o(d)\le T} f(d)\ll \log^2(2T).
$$

All prime factors occur in $\prod_{u\le T}(2^u-1)$, whose logarithm is $O(T^2)$. Primes up to $T^2$ give the stated bound by Mertens and larger primes give a bounded factor. Summing over dyadic orders proves $\sum f(d)/o(d)<\infty$. This proves (2).

## From moments to exact radii

For independent draws with replacement, write $U=n+\sum_{a=1}^t d_{j_a}$. Expanding the square and taking absolute values bounds $\mathbb E |B(U)|^2$ by

$$
\iint_{\mathfrak m_Y^2} W(\alpha)W(\beta)|G(\alpha-\beta)|^t\,d\alpha\,d\beta .
$$

Where $|G|>\nu$, fix the difference and use Cauchy–Schwarz on the two translates of $W1_{\mathfrak m_Y}$. By (1) and the minor arc fourth moment the cost is $O(X^{2-\gamma}\log^{100}X)$. Elsewhere (2) gives $O(X^2\nu^{t-4})$ for $t\ge4$. For $4\le t\le\sqrt m$ the probability of distinct draws is bounded below by an absolute constant, by the product $\prod_{j<t}(1-j/m)$ starting at zero. Conditioning the nonnegative square on distinctness proves the estimate in this range.

For $\sqrt m<t\le m/2$ the Fourier factor for sampling without replacement is

$$
\binom mt^{-1}[z^t]\prod_{j\in J}(1+z e(d_j(\alpha-\beta))).
$$

Its modulus is at most one, so the large-value region costs the same. Elsewhere use Cauchy's coefficient bound at $R=t/(m-t)$. The arithmetic-geometric mean inequality on the squared moduli bounds the normalized coefficient in modulus by

$$
\frac{(1+R^2+2R\nu)^{m/2}}{\binom mt R^t}
\le (m+1)\exp(-(1-\nu)t(1-t/m)).
$$

Indeed $\binom mt R^t$ is a largest term in $(1+R)^m$. The integral of $W$ is $O(X\log X)$, so the polynomial factors in $L$ are absorbed in the exponential decay. Since $t\le L$, the large-value cost also has this decay. This finishes the proof.

## Preserving the number of ones

There is a fixed $K$ such that whenever both internal bit values occur at least $K$ times, exactly $K$ ones and $K$ zeros can be toggled to achieve both conclusions simultaneously.

If either class has fewer than $L/5$ positions, first toggle any $K$ from it. Apply the theorem to the original other class with radius $K$ and $\eta=1/5$. Otherwise sample $K$ indices independently from each class. The Fourier factor in modulus is $|G_0G_1|^K$ with $G_i$ the average in class $i$. Where either average has modulus at most $\nu$, apply (2) for that class to get a total cost $O(X^2\nu^{K-4})$. The estimate (2) only needs class size $\gg L$. Where both are large, (1) still holds for this intersection. Use the same separated positions in the union and two covering arcs, one for each class. The two exceptional counts add to at most $\epsilon k$ by the same mean squared distance estimate, and each position has its class fixed. For fixed $K$, distinctness within each class has probability tending to one. The bad fraction is therefore below one for a sufficiently large fixed $K$ and all large $L$.

The signed powers are related to the [Linnik–Goldbach method of Heath-Brown and Puchta](https://arxiv.org/abs/math/0201299). For fixed digit alphabets see [Cumberbatch](https://arxiv.org/abs/2402.07921). Here the signs depend on the center and the masks have prescribed cardinality.
