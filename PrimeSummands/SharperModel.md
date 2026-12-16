# A parity example with a bound on the number of prime factors

How much of primality can one impose on the first labels in the [simultaneous tests](Joint.md)? A fixed positive power cutoff on **all** their prime factors still permits every complement to have even factor count. There is a tradeoff with the precision of the distribution estimate.

Use the notation of [Theorem 2 of the parity model](Model.md), including the conventions on good moduli and windows. Write $L=\log n$, $K=n^{1/2-\rho}$, and
$$
P_k(I)=\frac1{\varphi(k)}\int_I\frac{du}{\log u}.
$$
For a subset of the central integers let $A_{k,c}(I)$ count its members in $I$ congruent to $c$ modulo $k$.

**Proposition.** Fix $0<\rho<1/10$ and $0<\epsilon<10^{-3}$. There is $\eta>0$ such that for every sufficiently large even $n$ one can choose a set of first labels in $[n/4,3n/4]$ satisfying all the following conditions.

1. Every first label $p$ has all prime divisors above $n^\eta$, has at least two distinct prime divisors in $(n^{\rho/10},n^{\rho/5}]$, and satisfies $3\le\Omega(p)<1/\eta$. Every $n-p$ has even $\Omega$.
2. For every fixed $B>0$,
   $$
   \sum_{k\le K}\max_{(c,k)=1}\sup_I
   \left(|A_{k,c}(I)-P_k(I)|-\epsilon P_k(I)\right)_+
   \ll_B n L^{-B}. \tag{1}
   $$
   Here $I$ can be any central subinterval and $x_+=\max(x,0)$.
3. On the good moduli and windows of the parity model, $R=0$, $C=U$, and each of
   $$
   \frac{S}{2M\log 3},\qquad
   \frac{U}{(2048/9)\delta^3 M},\qquad
   \frac{\bar J}{1-1/(2\log 3)}
   $$
   lies in $[1-\epsilon,1+\epsilon]$. The disjoint semiprime selection, the cubic frequency bound, both bilinear excess tests and the every-target progression conclusion of the [simultaneous tests](Joint.md) hold.

**Varying cutoff.** One can instead take $\rho=(\log\log L)^{-1/3}$, with the tolerance in (1) replaced by zero, all three ratios tending to one, and
$$
\Omega(p)\ll \frac{\log L}{(\log\log L)^{1/3}}
$$
uniformly on the set. The level $K$ in this version is lower than the level $\sqrt n\exp(-L^{1/3})$ of the original model. The switched counts will be proved directly, so no requirement $K\ge QD$ from the lower sieve is needed here.

## Construction

Take an integer $s\ge4$ sufficiently large in terms of $\rho,\epsilon$ in the fixed case, and $s=\lceil\log L/(\log\log L)^{2/3}\rceil$ in the varying case. Put
$$
\eta=\frac{\rho}{16s},\qquad z=n^\eta,\qquad V=\prod_{\ell\le z}(1-1/\ell).
$$
Letters $\ell,r,t$ in prime products and sums denote primes. Let $\mathcal D$ consist of products $rt$ of distinct primes $r<t$ in $(n^{\rho/10},n^{\rho/5}]$ with $(rt,n)=1$. Set
$$
D(p)=\sum_{a\in\mathcal D,\ a\mid p}1,\qquad W=\sum_{a\in\mathcal D}\frac1a.
$$
By [Mertens' estimates](https://terrytao.wordpress.com/2013/12/11/mertens-theorems/), $W\to (\log 2)^2/2$. The primes omitted by coprimality cost $O(Ln^{-\rho/10})$ in reciprocal mass. Sample independently with probabilities
$$
\frac{(1+\lambda(n-p))D(p)}{W V\log p}
\,{\bf1}_{\ell\mid p\Rightarrow\ell>z},\qquad \lambda(m)=(-1)^{\Omega(m)}. \tag{2}
$$
Since $D(p)\le 50/\rho^2$ and $1/(V\log p)\ll\eta$, these are at most one by the choice of $s$. A label is larger than any $rt$ used in the construction, proving the factor restrictions. The exact zero for prime complements follows at once.

## A finite sieve estimate

We give the truncation details since cutting off the usual inclusion-exclusion by the total number of factors would be costly here. Group the primes $\ell\le z$ in shells
$$
z^{2^{-j-1}}<\ell\le z^{2^{-j}},\qquad j=0,1,\ldots
$$
and retain only nonempty shells. The exclusions have independent local model probabilities $h_\ell$ equal to $0$, $1/\ell$ or $1/(\ell-1)$, always at most $1/2$. Write $U_j$ for inclusion-exclusion through order $2(s+j)$ in a shell, and $E_j$ for the unsigned next term. By Bonferroni the global avoidance indicator lies between
$$
\prod_j U_j-\sum_j E_j\prod_{i\ne j}U_i
\quad\text{and}\quad \prod_j U_j . \tag{3}
$$
Indeed each $U_j$ is nonnegative and the gap to the true shell indicator is at most $E_j$. The distinct squarefree products $e$ in each polynomial have coefficients of magnitude at most one and
$$
e\le z^{\sum_{j\ge0}(2s+2j+1)2^{-j}}=z^{4s+6}.
$$
By Mertens' estimates the sum of $h_\ell$ in each shell is at most an absolute constant $C_0$, so each shell survival probability is at least $\exp(-2C_0)$. The expectation of $E_j$ in the independent model is at most $C_0^{2s+2j+1}/(2s+2j+1)!$. Thus both polynomials evaluated at the local probabilities give $\prod(1-h_\ell)$ with relative error $O(\exp(-s\log s))$, by summing the shell errors relative to survival and bounding the product by the exponential of their sum. This is as small as desired in the fixed case and $O_B(L^{-B})$ for every $B$ in the varying case. Independence is only used to evaluate the main terms of the polynomials.

## Distribution of the labels

Expand $D$ and apply (3) to the nonnegative weight $1+\lambda(n-p)$ on each progression. In a reduced class modulo $k$ only $(ae,k)=1$ contributes, and $(a,e)=1$ automatically. Every resulting test uses one class modulo $kae$, with
$$
ae\le n^{(2/5+(4s+6)/(16s))\rho}\le n^{3\rho/4}.
$$
Consequently the sum of all rounding errors in the unsigned counts, before normalization, is at most $O(K n^{3\rho/4})$ since $ae$ determines $a,e$. The signed counts use the all-class Liouville estimate [(3) of the parity model](Model.md) through $n^{1/2-\rho/4}$, which is below $\sqrt n/L^T$ for every fixed $T$ eventually. Multiplicity is at most $\tau(kae)$. As in that proof Cauchy–Schwarz with the trivial class bound $O(n/q)$ and $\sum_{q\le n}\tau(q)^2/q\ll L^4$ absorbs it. One may take maxima over endpoints in the Liouville estimate before summing, by applying it on a grid of spacing $n/L^T$ and bounding the gaps by the count of integers in each class, with $T$ sufficiently large. Partial summation then inserts $1/\log p$. All normalization factors cost at most log powers.

The unsigned main density before inserting $1/\log p$, up to the relative error of (3), is
$$
\frac{\sum_{a\in\mathcal D,(a,k)=1}1/a}{W k V}
\prod_{\ell\le z,\ \ell\nmid k}(1-1/\ell)
=\frac{1+O(L/z)}{\varphi(k)} .
$$
The omitted medium primes cost $O(Ln^{-\rho/10})$. This proves (1) in expectation, using $\sum_{k\le K}1/\varphi(k)\ll L$ in the varying case. The simultaneous deviations $O(L\sqrt{n/k})$ from [the sampling argument](Model.md) have negligible sum. We impose all the other deviation bounds of that argument and [the simultaneous tests](Joint.md) on the same realization. Their union still has polynomially many events and the probability that any bound fails tends to zero.

## Switching the tests

For $j=2,4$ use the unsieved counts of products $m$ of $j$ primes at least $y=n^{1/4-\delta}$ from the [surviving-complement calculation](Model.md). These counts include the version weighted by $J(m)$. Each added test $a\mid n-m$ is impossible if $(a,d)>1$ and otherwise gives a reduced class modulo $a$, by $(a,n)=1$. The entire modulus $dae$ is smaller than $y$ since $d\le n^\delta$ and $ae\le n^{3\rho/4}$. The same convolution estimates therefore apply with this modulus. More explicitly, the sum of progression errors over $d,a,e$ is bounded using the maximum over reduced classes at each modulus and multiplicity at most $\tau(dae)$. As above the divisor weight costs only log powers, since the ordered products have bounded multiplicity. After summing over the logarithmically many boxes and endpoint grid points the bound is $O_T(nL^{-T})$ for each $T$, with the powers in the distribution theorem increased as needed. Thus the exceptional moduli have arbitrarily small reciprocal totient sum in the stated sense, by dropping moduli with error above $n/(\varphi(d)L^{A+6})$. This is negligible compared to $\delta^3 M$ on the remaining moduli.

Use (3) with $h_\ell=1/(\ell-1)$ for $\ell\nmid nd$ and zero otherwise. The multiplier on the product mass, apart from the relative error of (3) and $o(1)$, is
$$
\frac{2}{V L\varphi(d)}
\prod_{\ell\le z,\ \ell\nmid nd}\left(1-\frac1{\ell-1}\right)
\frac1W\sum_{a\in\mathcal D,(a,d)=1}\frac1{\varphi(a)}
\sim\frac{2\mathfrak S(nd)}{L\varphi(d)} .
$$
Indeed replacing $1/a$ by $1/\varphi(a)$ and removing primes dividing $d$ costs $O(Ln^{-\rho/10})$ in total. The omitted part of the singular product costs $O(L/z)$. This proves the three estimates by taking the relative error of (3) below $\epsilon/20$ in the fixed case. The disjoint selection uses only the resulting lower bound of constant order $M$ for distinct-factor semiprimes. The same progression averaging as in [Section 4 of the simultaneous tests](Joint.md) gives $C/S\asymp\delta^3$ and the stated every-target inequalities with room to spare.

For the prescribed-divisor and bilinear arguments in [Sections 1 and 3](Joint.md), repeat the same calculation on $p=n-wu$ with $w\le\sqrt n$, $u$ prime and $(n,w)$ free of prime factors up to the **new** $z$. When $\Omega(w)$ is odd, the extra multiplier relative to the former main term is
$$
\frac1W\sum_{a\in\mathcal D,(a,dw)=1}\frac1{\varphi(a)}=1+o(1).
$$
Indeed a common prime with $w$ makes $a\mid p$ impossible. When $(a,dw)=1$ the class of $u$ is reduced and $dae\le L^A n^{3\rho/4}$ is well inside the prime distribution range at scale $n/w\ge\sqrt n$. Use (3) with primes dividing $ndw$ suppressed. Hence the former estimate (1) there holds within relative error $\epsilon$ eventually. The $w$ used in those arguments still qualify, since the extra prime factors exceed $n^{1/10}$ or are at least that large. The prescribed-divisor lower bound has constant at least $(1-\epsilon)\log(5/2)-o(1)>0.369$. In the bilinear bands the column ratios lie between $1.99$ and $2.01$. For rectangles the aggregate ratio is at least $1.99$ and each ratio at most $2.01$, allowing for the same negligible spill. At least $(1.99-1.16)/(2.01-1.16)$ of the comparison mass passes either threshold, enough for both rows and the positive proportion claim.

## The small-cutoff denominator

The fixed tolerance in (1) need not survive a sum with signed sieve weights. Instead bound the expected number of labels with $n-p$ free of prime divisors below $Y$, for $2\le Y\le n^{1/100}$. Bound $1+\lambda$ by two and expand $D$. On multiples of $a$ forbid $0\bmod\ell$ for $\ell\le z$ and additionally $n\bmod\ell$ for $\ell<Y$ with $\ell\nmid an$. Omitting the other second exclusions only increases the count. All tests use primes coprime to $a$. Apply the upper polynomial of (3) with cutoff $\max(z,Y)$ and order parameter $4$. Local probabilities up to $2/\ell\le2/3$ for odd primes are now allowed, since the shell argument still gives a positive constant lower bound for shell survival. At two there is just one exclusion.

The product of local survival probabilities is at most a constant times
$$
V\prod_{\ell<Y,\ \ell\nmid n}(1-1/(\ell-1)).
$$
For primes up to $z$ this follows by exact multiplication. For larger primes the ratios of $1-1/\ell$ to $1-1/(\ell-1)$ have a bounded product, and at most two primes dividing $a$ are skipped. The integer rounding errors summed over $a,e$ cost $O(n^{2\rho/5+44/100})$ since $e\le n^{22/100}$ and at most $e$ classes occur for each $e$. Thus after normalization the upper bound is
$$
\ll \frac nL\prod_{\ell<Y,\ \ell\nmid n}(1-1/(\ell-1)).
$$
The sampling deviations $O(L\sqrt n)$ for all cutoffs are negligible. This supplies exactly the upper bound in [Section 2 of the simultaneous tests](Joint.md), so the cubic conclusion follows.

## A missing measurement

For any nonempty subfamily of the constructed labels, even after restricting the complement to a single factor pattern, one has
$$
\frac{\sum_{n^{\rho/10}<r\le n^{\rho/5}}
 (\log r)\#\{p\text{ in the subfamily}:p\equiv 0\bmod r\}}
 {L\cdot\#\{\text{labels in the subfamily}\}}>\frac{\rho}{5}.
$$
For actual central primes this statistic is zero. This discrepancy can be large even when the errors in (1) have arbitrary logarithmic savings. The zero classes are absent from that estimate and the total mass in each one can be spread over a very large number of reduced classes as a deficit. In particular the construction leaves open the effect of exact first-label parity $\lambda(p)=-1$ or of controlling the joint distribution with these divisor measurements. It does not give a counterexample for primes.

The [finite check](Checks.md) enumerates shell inequalities and verifies the arithmetic support and divisor statistic on a toy interval. It does not test the asymptotic distribution assertions.
