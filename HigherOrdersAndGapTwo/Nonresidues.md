# A quantitative obstruction shared by finitely many filters

For a primitive real character $\chi$ of conductor $r$, put
$$
M_\chi=1+\sum_{\substack{p\le r\\ \chi(p)=-1}}\frac1p,\qquad
\ell=\log\log r.
$$
Here $p$ denotes a prime. The additive one matters when the reciprocal sum is small.

**Theorem.** Fix an even $K\ge2$. There exist constants $A>1$, $c_K>0$ and $b_K>0$ such that the following holds for all sufficiently large $r$. Suppose $\chi$ is odd, or $3\mid r$, or $4\mid r$, and $L(s,\chi)$ has a real zero $\beta$ satisfying
$$
(1-\beta)\log r < c_K\, M_\chi/\ell . \tag{1}
$$
Set $X=r^A$. On an explicit residue class modulo $r$, at least a fraction $b_K$ of the even integers $X/2<n\le X$ in the class are sums of two primes and satisfy
$$
C_n>0,\qquad H_n>0,\qquad H_n^+>0,\qquad
G_k>0\quad(2\le k\le K,\ k\ \mathrm{even})
$$
simultaneously, using the [filter definitions](Filters.md).

Thus a proof of any one of these fixed signs uniformly at large even integers would imply
$1-\beta\gg_K M_\chi/(\log r\log\log r)$ for those character types. This interpolates between a bound on the scale $1/(\log r\log\log r)$ and one on the scale $1/\log r$. A bound $O(X^{1-\delta})$ for the total number of positive signs of one fixed filter for any fixed $\delta>0$ gives the same conclusion with a constant depending also on $\delta$, since $A$ can be chosen arbitrarily large before $c_K$. We do not assert existence of zeros satisfying (1). The argument controls fixed orders and does not obstruct an order growing with $n$.

## The classes and prime estimates

Choose $a$ equal to zero if $\chi$ is odd, $r/3$ otherwise if $3\mid r$, and $r/2$ in the remaining case. For units $u,w$ with $u+w\equiv a\bmod r$ we have $\chi(u)\chi(w)=-1$. This follows directly for $a=0$. In the second case the factor at 3 has conductor 3, since the higher reduction kernel has odd order. The two units agree at 3, reversing the local product relative to $w=-u$, with all other products unchanged. In the third case $w\equiv-u(1+r/2)$ and primitivity gives $\chi(1+r/2)=-1$ by the kernel of reduction modulo $r/2$. Write $\mathcal A$ for the even targets on this class in $(X/2,X]$. We have $|\mathcal A|\asymp X/r$ since $a$ is even if $r$ is even.

We need prime estimates in reduced classes, uniform even when the main term for one sign is small. Use [Thorner and Zaman, Theorem 1.1 and Remark 1.2](https://arxiv.org/pdf/2108.10878#page=1). Take a sufficiently large fixed $B>20$, and later a larger fixed $A$. For any fixed $U$ in the range $r^B\le U\le X$, every class $v$ with $\chi(v)=-1$ has
$$
\#\{p\equiv v\bmod r : \ 0.3U<p\le0.4U\}\gg U/(\phi(r)\log U). \tag{2}
$$
At $X$, with $\eta=(1-\beta)\log X$, all reduced classes satisfy
$$
\pi(X;r,v)\ll \frac X{\phi(r)\log X}
\begin{cases}\eta & \chi(v)=1,\\1&\chi(v)=-1.\end{cases} \tag{3}
$$

Indeed $M_\chi\ll\ell$, so choose $c_K$ small enough that $\eta<1/10$ and the zero lies in the exceptional region of that theorem. Use their $\varepsilon=1/100$, exponent $32/37$ and intervals of fixed relative length. In (2) their mean factor is between one and two. In (3) for $\chi(v)=1$ it is $1-X^{\beta-1}/\beta\asymp\eta$. By $1-\beta\gg r^{-1/2}$ the smaller weighted mean is $\gg Xr^{-3/2}$, so the required size threshold holds in both applications. For (2) the relative error is $\ll\exp(-c B)$ with absolute implied constant for sufficiently large $r$ with $A,B$ fixed. Indeed the denominator in their exponent is $\log r+o(\log r)$. Choose $B$ so the relative error is below one half. Convert to prime counts by bounding the logarithms, removing $p\le\sqrt X$ trivially for (3).

Write $R(n)$ for the ordered number of prime pairs of sum $n$. Each unit class has at most one partner and, if both are units, their signs differ. Pairs involving primes dividing $r$ cost $O(X\log r)$. Thus (3) yields
$$
\frac1{|\mathcal A|}\sum_{n\in\mathcal A} R(n)\ll \eta V,
\qquad V=\frac r{\phi(r)}\frac X{\log^2 X}. \tag{4}
$$

## One set of products for every test

The odd prime nonresidues up to $r^{2B}$ have reciprocal mass $\gg M_\chi$. In addition to those up to $r$ we have a positive constant from disjoint intervals $(0.3U,0.4U]$ with $U=r^B 2^i\le r^{2B}$, $i\ge0$. Apply (2) to the $\phi(r)/2$ nonresidue classes and sum $\gg1/\log U$ over $\gg B\log r$ intervals. The total mass on odd primes up to $r^{2B}$ coprime to $r$ is $(1+o(1))\ell$ by Mertens' estimate, since the primes dividing $r$ have reciprocal sum $O(\log(2\ell))$ by splitting at $\log r$.

Choose one $j\in\{K,K+1\}$ and a set $\mathcal D$ of odd products $d$ of $j$ primes from this range. If nonresidues supply at least $\ell/3$, use $j=K+1$ with all factors nonresidues. Otherwise use $j=K$ with one nonresidue and the remaining factors residues. Repetitions are allowed. Then
$$
\chi(d)=-1,\qquad d\le r^{2B(K+1)},\qquad
S=\sum_{d\in\mathcal D}\frac1d\gg_K M_\chi\ell^{j-1}. \tag{5}
$$
For the last inequality multiply reciprocal sums and divide by $j!$, an upper bound on the multiplicity of any product.

Fix $A>8B(K+1)$, also large enough for the final representation count below. For $n\in\mathcal A$, count triples
$$
n=p+dq,\qquad d\in\mathcal D,\qquad
0.3X<p\le0.4X,\qquad 0.3X/d<q\le0.4X/d
$$
with $p,q$ prime. Denote the count by $T(n)$. Since $d<X^{1/4}$ and $q>d$ for large $r$, the largest prime of $n-p$ identifies $q$ uniquely. Thus $T(n)\le A_j(n)$ with no multiplicity loss.

For each $d$, at least $\phi(r)/4$ unit classes $v$ have $\chi(v)=-1$ and $u=a-dv$ a unit. This is automatic for every nonresidue class if $a=0$ or $r/2$. For $a=r/3$ exclude one of the two classes at 3. Exactly half the remaining units have negative sign because the primitive component away from 3 is nontrivial for large $r$. Since $\chi(dv)=1$ the class $u$ has negative sign as well. By (2) for $q$ in $v$ and $p$ in $u$, and $X/d\ge r^B$, the number of pairs for each $d$ is $\gg X^2/(\phi(r)d\log^2 X)$. Every such pair gives a target in $\mathcal A$. Hence
$$
\frac1{|\mathcal A|}\sum_{\mathcal A}T(n)\gg VS. \tag{6}
$$

## Keeping a positive fraction

We also have $\frac1{|\mathcal A|}\sum_{\mathcal A}T(n)^2\ll_K (VS)^2$. Indeed $(n,d)=1$ for every contributing triple since $p>d$. The elementary two-linear-form sieve of [Pointwise.md, equation (2)](Pointwise.md) gives
$$
T(n)\ll_K \frac{X}{\log^2 X}S\,g(n),\qquad
g(n)=\prod_{p\mid n,\ p>2}\frac{p-1}{p-2}.
$$
Here $g(d)\le2^j$ and $\log(X/d)\ge(3/4)\log X$. The factors of $g(n)$ from primes dividing $r$ have product $O(r/\phi(r))$ by convergence of $\prod_{p>2}(1-(p-1)^{-2})^{-1}$. For the others expand the square in odd squarefree divisors $e$ coprime to $r$ with coefficients
$b(e)=\prod_{p\mid e}(((p-1)/(p-2))^2-1)$. Each such divisor occurs on at most $|\mathcal A|/e+1$ targets by the Chinese remainder theorem. The main series $\sum_e b(e)/e$ converges and $\sum_{e\le X}b(e)\ll(\log X)^{O(1)}$ by Mertens' bound. This proves the second moment estimate. Cauchy–Schwarz and (6) give $T(n)\gg_K VS$ on a fixed positive fraction of $\mathcal A$.

For this fixed $j\ge K$ all the stated filters have weight at least a constant times $\ell^{-j}$ on these triples for large $r$, by their monomial formulas, with constants allowed to depend on $A,K$. In $G_k$ all other composite contributions are nonnegative. For the three complex projections they are nonnegative through degree $3D$ where $D=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil$. The total possible negative tail is at most $3Dn(2/D)^{3D+1}=o(V/\ell)$. Thus on this fraction every listed filter is bounded below by
$$
-R(n)+c' V M_\chi/\ell
$$
with fixed $c'>0$, using (5). By (4), (1) and Markov's inequality at most half this fraction is lost to targets where $R(n)\ge c' V M_\chi/\ell$, if $c_K$ was chosen sufficiently small after $A,B$.

Finally, by [Montgomery–Vaughan, as stated in Theorem 5.1 of Bhowmik and Grimmelt](https://arxiv.org/pdf/2607.27282#page=17), the total number of nonrepresented even integers through $X$ is $O(X^{1-\delta_0})$ for an absolute $\delta_0>0$. Require $A\delta_0>1$ from the outset. The loss is then $o(|\mathcal A|)$, proving the assertion.
