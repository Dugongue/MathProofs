# Indistinguishable prime sets at a growing divisor cutoff

Tomov's [Theorem 2.2](https://hexagonmath.org/pdf/2612.06018v1#page=9) realizes fixed tables with matching pair margins through divisibility of shifted primes. We study a growing cutoff and arbitrarily many axes. Two tensor operations play distinct roles. A difference of basis vectors kills a marginal, while restricting to one coordinate in each pair recovers the original tensor. Applying both operations inside a sieve construction gives a common divisor-count fiber with large complex border rank.

Fix an integer $k\ge2$ and $0<\delta<1/6$. Throughout,
$D=X^\delta$, $Y=D^{1/k}$, and $X$ is sufficiently large. Let $P$ consist of the primes in $(Y,2Y]$. By the prime number theorem $|P|\asymp Y/\log X$. Implicit constants may depend on $k,\delta$. For a set $S$ of primes in $(X,2X]$ write

$$
C_S(d)=\#\{p\in S:d\mid p+2\}.
$$

Use disjoint sets of primes from $P$ for the $k$ axes. A cell $u=(u_1,\ldots,u_k)$ has product $m(u)=\prod_a u_a$. A prime belongs to the pool of $u$ when $m(u)\mid p+2$ and $(p+2)/m(u)$ has no prime factor $\le D$. Pools of distinct cells are disjoint by unique factorization. For sets assembled from these pools the table $T_S(u)=C_S(m(u))$ counts exactly the primes taken from each cell. All proper subproducts are $\le D$ since $(2Y)^{k-1}<D$, whereas $D<m(u)\le 2^kD$. Thus for $d\le D$ the counts are precisely proper margins, including the total for $d=1$, or zero if $d$ is no such subproduct. Margins sum over omitted axes.

## Theorem A. Simultaneous realization with a polynomial cutoff

There is a constant $c>0$ such that, putting

$$
M=\left\lfloor\frac{cX}{D(\log X)^2}\right\rfloor,
$$

a uniformly random ordered tuple of $k$ distinct elements of $P$ has pool size below $M$ with probability $O_B((\log X)^{-B})$ for every fixed $B>0$. Call such a tuple bad. For each fixed $A>0$ there are disjoint axes of size $\lfloor(\log X)^A\rfloor$ with no bad cell. Any finite family of nonnegative integral tables on these axes whose pointwise sum is at most $M$ is simultaneously realized by pairwise disjoint prime sets. Matching proper margins give identical counts through $D$.

### Proof

We use the following standard forms of the Bombieri–Vinogradov theorem and the lower linear sieve, as in H. Iwaniec and E. Kowalski, *Analytic Number Theory*, AMS Colloquium Publications 53 (2004), and H. Halberstam and H.-E. Richert, *Sieve Methods*, Academic Press (1974).

* For any fixed $\eta>0$ and $H>0$, the sum over $q\le X^{1/2-\eta}$ of
  $E(q)=\max_{(b,q)=1}|\pi(2X;q,b)-\pi(X;q,b)-L/\varphi(q)|$
  is $\ll_{\eta,H} X/(\log X)^H$, where $L=\int_X^{2X}dt/\log t$. This interval form follows by partial summation from the maximal weighted form, discarding prime powers.
* Write the counts of multiples of squarefree $d$ composed of sieving primes $\le z$ in a finite sequence as $Wg(d)+r_d$, with $g$ multiplicative and $0\le g(\ell)<1$. Suppose the product of $(1-g(\ell))^{-1}$ over sieving primes in $[w,v)$ is at most $(\log v/\log w)(1+K/\log w)$ for $2\le w<v\le z+1$. At level $R=z^s$ with fixed $2<s<3$, the count avoiding all sieving primes is at least

$$
W\prod_{\ell\le z}(1-g(\ell))\big(f(s)-o_K(1)\big)
-\sum_{d\le R}|r_d|,
\qquad f(s)=2e^\gamma\log(s-1)/s>0,
$$

  where product and sum have the indicated sieve support and $s$ is held fixed. This is the dimension-one lower bound with coefficients of absolute value at most one.

Choose $2<s<3$ and $\eta>0$ with $\delta(1+s)<1/2-\eta$. For a tuple of distinct primes put $m=m(u)$. Sieve the quotients $(p+2)/m$ for $X<p\le2X$ prime with $m\mid p+2$. They are odd. Use the odd primes through $z=D$ and level $R=D^s$. For squarefree odd $d$ on this support, divisibility of the quotient is the single condition $p\equiv-2\pmod{md}$, even if $d$ and $m$ overlap. Hence $W=L/\varphi(m)$, $|r_d|\le E(md)$ and

$$
g(d)=\frac{\varphi(m)}{\varphi(md)},\qquad
g(\ell)=\begin{cases}
1/\ell & \ell\mid m,\\
1/(\ell-1)&\ell\nmid m.
\end{cases}
$$

The sieve hypothesis holds uniformly by Mertens' product theorem. Indeed the inverse factors for odd primes are bounded by $(1-1/\ell)^{-1}(1+O(\ell^{-2}))$, with the correction product on $[w,v)$ at most $1+O(1/w)$. The full direct product is $\asymp1/\log D$ by the same comparison in both directions. Consequently the positive term is at least $2cX/(D(\log X)^2)$ for a sufficiently small fixed $c$.

Summing errors over **all** ordered tuples costs at most a constant multiple of $\sum_{q\le 2^kDR}E(q)$. Indeed for $q=md$ there are at most $\log q/\log Y=O_{k,\delta}(1)$ distinct prime divisors above $Y$, and an ordered choice of $k$ determines $d$. The level lies below $X^{1/2-\eta}$ for large $X$. Every bad tuple costs at least $cX/(D(\log X)^2)$ in errors. Dividing the resulting bound by the $\asymp D/(\log X)^k$ tuples gives a bad proportion $\ll_H (\log X)^{k+2-H}$. Choose $H$ arbitrarily large.

Assign the axis labels by a uniform injection into $P$. A union bound over the polylogarithmically many cells gives a labeling with none bad. Taking disjoint subsets of the pools realizes the tables, and the subproduct description gives the count assertion. $\square$

## Theorem B. Every integral tensor as a difference with matching counts

There are $n\asymp D^{1/k}/(\log X)^2$ ordinary labels and one anchor label per axis, each label representing a disjoint group of probes in $P$. Fix these groups once. For **every** integral array $Z$ on $[n]^k$ with $\sum_i|Z_i|\le M$, there exist disjoint prime sets $S^+,S^-$ with identical $C(d)$ for every $d\le D$ such that

$$
\sum_{u_a\in G_{a,i_a}\ (1\le a\le k)}
\big(T_{S^+}(u)-T_{S^-}(u)\big)=Z_i
\qquad(i\in[n]^k).
$$

Here $G_{a,j}$ is the probe group for label $j$ in axis $a$. The lift from $Z$ to the difference of the full tables can be chosen integral and linear. The count identities hold before any grouping.

### Proof

Take $h=\lceil C\log X\rceil$ with $C\log 2>1$, and $n=\lfloor |P|/(kh)\rfloor-1$. Fill all the groups, including $G_{a,0}$, with $h$ ordered elements each by one uniform injection. For fixed $i\in[n]^k$, trial $j$ pairs the $j$th element of each $G_{a,i_a}$ with the $j$th element of $G_{a,0}$. The resulting box has $2^k$ corners. Expose only earlier trials for this particular $i$. At most $2kh$ probes have been removed. Each next corner is uniform on ordered distinct tuples from the remaining pool. The conditional bad proportion is at most the original bad proportion divided by the fraction of tuples still available, which is $1-o(1)$ uniformly in the exposure. By Theorem A and a union bound, the conditional probability of a failed trial is below $1/2$. The probability all trials fail is at most $2^{-h}$. Since $n^k2^{-h}=o(1)$, there is a filling with a successful trial for every $i$.

Fix such trials and denote their ordinary and anchor probes by $v_a(i),w_a(i)$. Form

$$
F(Z)=\sum_i Z_i\bigotimes_{a=1}^k(e_{v_a(i)}-e_{w_a(i)}).
$$

Summing over any axis gives zero. Summing within groups and retaining only ordinary labels sends the summand tensor to $e_{i_1}\otimes\cdots\otimes e_{i_k}$. Each full entry has magnitude at most $\sum_i|Z_i|$ and is supported on good cells. Realize the positive and negative parts separately by taking primes from the corresponding pools. The two sets are disjoint, and every count through $D$ agrees by vanishing of all proper margins. $\square$

## Theorem C. A large common fiber with high border rank

There exist $2n$ probes per axis, $n\asymp D^{1/k}/\log X$, and a family of prime sets with identical counts at every $d\le D$ and at least

$$
\exp\!\left(\Omega\!\left(\frac{D}{(\log X)^{k-1}}\right)\right)
$$

distinct full tables. Fix the baseline table specified below. For a proportion $1-o(1)$ of these tables, **both** the table and its difference from the baseline have complex border rank at least $(1-o(1))n^{k-1}/k$. The same lower bound holds simultaneously for ordinary tensor rank after reduction modulo two. Moreover one difference has subrank at least $(1-o(1))n$ over every field.

Border rank here is the least $r$ for which a tensor lies in the Zariski closure of sums of $r$ simple tensors. Subrank is the largest size of a diagonal unit tensor obtainable by linear maps on individual axes.

### Proof

If necessary decrease $M$ by one to make it odd. Take $n=\lfloor |P|/(2k)\rfloor$ and randomly assign disjoint pairs $(u_{a,j,+},u_{a,j,-})$ to all labels $j$ in all axes. A label tuple is usable if all $2^k$ corners of its box are good. By Theorem A the expected fraction lost is $o(1)$, so fix an assignment with $N=(1-o(1))n^k$ usable tuples. Their boxes are disjoint.

For each usable tuple $i$ independently choose $z_i\in\{0,\ldots,M\}$. At a corner with an even number of minus signs take $z_i$ primes, and at an odd corner take $M-z_i$, in fixed pool order. Leave all other cells empty. Write $T(z)$ for this table and extend $z$ by zero on unused tuples. Then

$$
T(z)-T(0)=(J_1\otimes\cdots\otimes J_k)z,
\qquad J_a e_j=e_{u_{a,j,+}}-e_{u_{a,j,-}}.
$$

Thus all proper margins agree. Projection onto the plus coordinates in every axis recovers $z$ from either $T(z)$ or the difference. In particular all $(M+1)^N$ tables are distinct, giving the asserted size since $\log M\asymp\log X$. The maps $J_a$ have left inverses, so the difference even preserves the rank and subrank of $z$, and over the complex numbers its border rank. This follows by applying the maps in both directions to decompositions and, for border rank, by continuity in the Zariski topology.

To bound the exceptional set, project the usual rank-$r$ parametrization of $n\times\cdots\times n$ tensors to the $N$ usable entries. It has $p=knr$ scalar parameters and coordinate polynomials of degree $k$. Consider the grid points in $\{0,\ldots,M\}^N$ lying in the closure of this image. Their number is at most

$$
\binom{p+kMN}{p}.
$$

Indeed polynomials of total degree at most $MN$ restrict onto all functions on any subset of the grid by products of univariate Lagrange polynomials. Any such polynomial pulling back to zero vanishes on the closure. Hence the dimension of the space of restrictions is at most that of the pullbacks, which have degree at most $kMN$ in $p$ variables. This counts even points attainable only by degeneration.

Take $\epsilon=(\log M)^{-1/2}$ and $r=\lfloor(1-\epsilon)N/(kn)\rfloor$. Then $p\sim N$, and the logarithm of the binomial bound is at most $p\log M+O_k(N)$ by $\binom{b}{p}\le(eb/p)^p$. This leaves a vanishing fraction of the grid since $\epsilon\log M\to\infty$. Over $\mathbb F_2$ the usable entries are independent uniform bits because $M$ is odd, and at most $2^p$ of the $2^N$ possible vectors arise from rank at most $r$. Again the fraction tends to zero. Projection cannot increase either rank bound, proving the simultaneous assertion.

Finally choose a maximal matching of usable tuples, meaning that no two share any label on the same axis. If $b$ labels per axis are unmatched, all $b^k$ tuples on them are unusable. Hence $b=o(n)$. Taking $z$ to be the indicator of the matching and restricting to its covered labels yields a unit diagonal after relabeling, proving the subrank assertion. $\square$

The construction selects subsets of primes. It makes no distributional assertion about the full set of primes beyond the classical analytic inputs above.
