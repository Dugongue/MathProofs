# Random intervals, two scale parameters, and exact dimensions of similarity copies

Let $p>1$ and
$$
 a_i=2^{-i^{1/p}},\qquad A_p=\{a_i:i\ge1\}.
$$
Remove open intervals $(Z_j,Z_j+\ell_j)$ from $[0,1]$, where $Z_j$ are independent uniform random variables on $[0,1]$ and $0<\ell_j<1$ are deterministic with $\sum_j\ell_j<1$. Denote the compact remainder by $E$. We study
$$
 \mathcal C=\{(x,t):t\ne0,\ x+tA_p\subset E\},
 \qquad \mathcal X=\pi_x\mathcal C,\qquad
 \mathcal T=\pi_t\mathcal C .
$$
Every copy has $x\in E$ by closedness. All three sets are countable unions of compact sets by restricting $t$ to compact bands away from zero.

The sequence is sublacunary. Its nonuniversality in arbitrary positive-measure hosts is classical, as reviewed by [Jung, Lai and Mooroogen](https://arxiv.org/abs/2412.11062). For deterministic constructions controlling exceptional parameters see [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734). Our question here is what happens for a prescribed list of lengths with independent random locations. We obtain two distinct criteria. In particular there are hosts in this model where almost every base admits no copy but the family of copies has Hausdorff dimension two.

## 1. Statements

Write $d_j=\log_2(1/\ell_j)$, and for nonnegative integers $D,U$ set
$$
 P(D,U)=\sum_{d_j\le D}\ell_j\{d_j^p-(d_j-U)_+^p\},\qquad
 H(D,U)=(D+U)\log 2-P(D,U).
 \tag{1}
$$
Here and below an unsubscripted logarithm is natural. The first scale is the binary precision of the base and the second the precision of the dilation. A point of the sequence at depth $q=i^{1/p}$ transmits errors in the dilation with an extra factor $2^{-q}$. Thus at hole depth $d$ the points resolved throughout a rectangle of side lengths $2^{-D}$ and $2^{-U}$ include essentially those with $(d-U)_+\le q\le d$. Their count accounts for the difference of powers in (1).

**Theorem A, almost every base.** If
$$
 \sum_j\ell_j(1+d_j)^{p-1}<\infty ,
 \tag{2}
$$
then almost surely for almost every $x\in E$ the dilations giving copies have Hausdorff dimension one in arbitrarily small bands $[v,2v]$. One can take $v$ along a subsequence of any fixed positive sequence tending to zero. If (2) diverges then almost surely $|\mathcal X|=0$.

**Theorem B, existence and dimensions.** Set
$$
 \Phi=\limsup_{D\to\infty}\max_{0\le U\le D}\frac{P(D,U)}{D+U}.
$$
All extrema over resolutions use integers. The following conclusions hold almost surely.

* If $\Phi>\log 2$, then $\mathcal C$ is empty.
* If $\Phi<\log 2$, then
$$
 \begin{aligned}
 \dim_H\mathcal C &= s
 =\liminf_{D\to\infty}\min_{1\le U\le D}
       \frac{H(D,U)}{U\log 2},\\
 \dim_H\mathcal T &=\min(1,s),\\
 \dim_H\mathcal X &=\liminf_{D\to\infty}\min_{0\le U\le D}
       \frac{H(D,U)}{D\log 2}.
 \end{aligned}
 \tag{3}
$$
The lower bounds can be approached in arbitrarily small positive bands.
* At $\Phi=\log 2$ the joint Hausdorff dimension is zero. We give examples both with and without copies at this value. We do not give an existence test for every critical list.

For example, if $P(D,D)=o(D)$, all three dimensions are maximal. Take at depth $n$ a number $\lfloor 2^n/(n^p\log n)\rfloor$ of intervals of length $2^{-n}$ for all sufficiently large integers $n$. Their total length can be made arbitrarily small. Then $P(D,D)=o(D)$ but (2) diverges. Thus $|\mathcal X|=0$ and $\dim_H\mathcal C=2$ simultaneously.

## 2. Almost every base

Put $q_i=i^{1/p}$. The number of depths $q_i$ in any unit interval of $[0,d+1]$ is $O_p((1+d)^{p-1})$, by the mean value theorem.

Suppose first that (2) diverges. Fix an interior base $x$ and a compact positive dilation band $[u,2u]$. At length $\ell=2^{-d}$ put $R=c_p\ell d^{p-1}$, with $c_p>0$ sufficiently small. At distances from $x$ between $R/2$ and $2R$ the consecutive gaps in $tA_p$, $u\le t\le2u$, are at most $C_p R d^{1-p}$ for all sufficiently large $d$ depending on $u$. Indeed the corresponding depths are $d+O_{p,u}(\log d)$ and their gaps are $O_p(d^{1-p})$. The bound includes the adjacent gaps crossing the endpoints, by enlarging the range by a factor two. Choosing $c_p$ small makes these gaps less than $\ell/2$. Every start in $[x+R/2,x+R]$ therefore hits a point for **every** dilation in the band, for large $d$. The same argument with reflected positions works for negative bands. These start intervals lie in $[0,1]$ eventually and their lengths have divergent sum. Independence, Borel–Cantelli, a countable collection of bands and Fubini prove the second assertion of Theorem A.

For convergence we give a two-point estimate. Fix $x$, $0<v\le1$, $s,t\in[1,2]$, and let $U_s$ consist of all real starts of holes of length $\ell=2^{-d}$ meeting $x$ or some $x+vsa_i$. Write
$$
 R_\ell(s,t)=|U_s\cap U_t|/\ell,\qquad m=(1+d)^{p-1}.
$$
Uniformly in $x,v,\ell$, with $s,t$ independent uniform on the band,
$$
 \Pr(R_\ell>m z)\le C e^{-c z}.
 \tag{4}
$$
To prove this, put $b=\lceil\log_2 m\rceil$. Group the amplitudes $va_i$ into shells $[2^k\ell,2^{k+1}\ell)$. Each shell $k\ge0$ has at most $Cm$ terms. The base and all shells through $b$ contribute at most $Cm$ in normalized length, using their total span. For an integer $h\ge0$, discard in both lists the base and all shells through $b+h$, at a normalized cost at most $Cm(1+h)$. For a remaining pair in shells $k,l$, the chance of overlap is at most $C2^{-\max(k,l)}$ by conditioning on one parameter. The expected remaining normalized intersection is thus at most
$$
 C m^2\sum_{k,l>b+h} 2^{-\max(k,l)}\le C m\,2^{-h}.
$$
Markov's inequality proves (4).


We recall the probabilistic argument for passing from a pair bound to exact copies. Test only the holes $j\ge N$. On the parameter interval start with Lebesgue measure and for each successive test multiply its density by the indicator of passing divided by the point's probability of passing. The failure probability at one point is at most $C\ell_j(1+d_j)^p$, since the amplitudes above $\ell_j$ have that count bound and the others fit in a span of length $O(\ell_j)$. It is uniformly less than $1/2$ on a sufficiently late tail. By independence the measures are martingales against bounded deterministic test functions. The expected product of the two density multipliers is
$$
 1+\frac{\Pr(\text{both fail})-\Pr(\text{first fails})\Pr(\text{second fails})}
          {\Pr(\text{first passes})\Pr(\text{second passes})}
 \le \exp(4\ell_j R_{\ell_j}(s,t)).
 \tag{5}
$$
Intersecting the real start sets with $[0,1]$ only decreases the numerator's joint probability bound.

Let $W_N=\sum_{j\ge N}\ell_j(1+d_j)^{p-1}$. By Jensen's inequality with these weights normalized and (4),
$$
 \int_{[1,2]^2}\exp\left(4\sum_{j\ge N}\ell_j R_{\ell_j}\right)
 \le 1+O(W_N).
$$
Here one may use $e^{a z}-1\le a z e^{a z}$ for sufficiently small $a$. The integrand also belongs to every finite $L^r$ for sufficiently large fixed $N$, by first treating a further tail depending on $r$ and bounding the intervening finite sum by a constant.

Consequently the total mass has mean one and second moment at most $1+O(W_N)$. Testing on a countable dense family of continuous functions gives almost sure weak convergence by the $L^2$ martingale theorem and boundedness of the mass on each convergent path. Every limit is supported on the closed sets passing each test. Its expected $\alpha$-energy for $0<\alpha<1$ is finite, by integrating the pair bound against $|s-t|^{-\alpha}$ using Hölder's inequality and passing to the limit with bounded continuous kernel truncations. Taking countably many $\alpha\uparrow1$, a positive limit mass gives a set of dimension one by the energy criterion.

The probability of positive mass is at least $(1+O(W_N))^{-1}$ by Cauchy–Schwarz, uniformly in $v$. Along the given sequence of $v$ the same lower bound holds for infinitely many successes, by the reverse Fatou inequality for indicators. Taking the union over $N$ gives probability one. By Fubini this works almost surely at almost every base, since the events of convergence, mass and finite energies use countably many measurable tests. For a surviving interior base other than an endpoint, the omitted finitely many holes and the boundary are harmless for sufficiently small $v$. This proves Theorem A.

## 3. A count of matches between distinct indices

For Theorem B both the base and the dilation vary. Fix $0<v\le1$ and write $z=(x,s)$, $z'=(x',t)$ in $[0,1]\times[1,2]$. Now let $U_z$ be the real start set for the base and points $x+vsa_i$, and write $R_\ell(z,z')=|U_z\cap U_{z'}|/\ell$. In this section suppose $x\ne x'$ and $s\ne t$. Set
$$
 D=\lceil\log_2(1/|x-x'|)\rceil,\qquad
 U=\lceil\log_2(1/|s-t|)\rceil .
$$
We claim
$$
 R_\ell(z,z')\le
 1_{\{d\le D+1\}}\{d^p-(d-U)_+^p\}
     +C(1+d)^{p-1}\log(2+d).
 \tag{6}
$$
The coefficient of the first term is one. The estimate is uniform in $v$.

We can suppose $d$ is large. Put $b_i=va_i$ and $\Delta=|x-x'|$. Discard the base and all $b_i\le\ell$ in both lists at bounded normalized cost. For the remaining entries $q_i\le d$. Fix a large constant $B>p+3$. Discard in both lists also the amplitudes in
$$
 [M/8,d^B M],\qquad M=\max(\ell,\Delta).
$$
This costs $O((1+d)^{p-1}\log(2+d))$ by the unit depth count. Any surviving match $|x+s b_i-x'-t b_j|\le\ell$ has both amplitudes greater than $d^B M$. Two amplitudes below $M/8$ cannot match if $\Delta$ dominates and exceeds $2\ell$, and otherwise such amplitudes have already been discarded. One small and one large amplitude cannot match either.

For such matches, taking logarithms gives
$$
 q_j=q_i+c+O(d^{-B}),\qquad c=\log_2(t/s),\quad |c|\le1.
$$
We can neglect the boundedly many indices with $q_i<3$. Thus
$$
 j-i=g_c(i)+O(d^{p-1-B}),\qquad
 g_c(y)=(y^{1/p}+c)^p-y .
 \tag{7}
$$
If $|c|\le c_0d^{1-p}$ for a sufficiently small constant $c_0$, then $|g_c(i)|<1/3$ and $j=i$. Otherwise $g_c$ is monotone and
$$
 |g_c'(y)|=|(1+c/y^{1/p})^{p-1}-1|\ge c_p |c|/d
 \quad(3\le y^{1/p}\le d).
$$
In choosing $B$ require also $B>2p+2$. Each possible integer $j-i$ then corresponds to at most one $i$ by (7). There are $O(1+d^{p-1})$ such integers. Each contributing $i$ costs at most one in normalized length, irrespective of its number of matches.

For a diagonal match, if $\Delta>2\ell$ then $b_i|s-t|$ lies between $\Delta/2$ and $3\Delta/2$, again costing $O((1+d)^{p-1})$. Otherwise $d\le D+1$ and $b_i|s-t|\le3\ell$. Put $d'=d+\log_2 v\le d$. For the nondiscarded amplitudes $q_i\le d'$ and $q_i\ge d'-U-\log_2 3$. Their count is at most
$$
 d^p-(d-U)_+^p+O((1+d)^{p-1})
$$
by monotonicity of $y^p-(y-U)_+^p$ on $y\ge0$, with nothing to count if $d'<0$. This proves (6).

A second estimate uses uniform independent $z,z'$. By integrating over the base coordinates,
$$
 \mathbb E_{z,z'} R_\ell(z,z')\le C\ell(1+d)^{2p}.
 \tag{8}
$$
Indeed the set of starts for any fixed dilation is a translate of a set of length $O(\ell(1+d)^p)$, so the averaged intersection is bounded by the product of the length bounds.


## 4. Dimension upper bounds and empty parameter sets

It suffices to consider a compact positive or negative band bounded away from zero. Restrict also to $x$ in a fixed compact subinterval of $(0,1)$, or separately to $x=0,1$. At a boundary point only the inward sign is possible. Use a countable exhaustion by these parameter regions.

Cover the chosen region by at most $C D^2 2^{D+U}$ rectangles with side lengths $2^{-D}/D$ and $2^{-U}/D$ for integer $0\le U\le D$, $D\ge2$. Take a representative in the chosen region in each rectangle meeting it. At hole depth $d\le D$ use depths $q_i$ satisfying
$$
 \max(q_0,d-U)\le q_i\le d-B_0\log_2(2+d),
$$
where $q_0$ is large in terms of the region and $B_0>p+2$. At the representative these points are inside $[\ell,1]$ and mutually separated by at least $2\ell$ for large $d$. Indeed $|t|$ stays bounded below and above, $2^{-q_i}\ge\ell(2+d)^{B_0}$, and consecutive $q_i$ have gap at least $c_p(1+d)^{1-p}$. Increasing a fixed error constant allows us to disregard bounded $d$.

Each point moves by at most $2\ell/D$ throughout the rectangle. Trimming both ends of its start interval by this amount gives starts hitting the entire rectangle, up to endpoints of measure zero. These trimmed intervals are disjoint for the selected points. The count used is at least
$$
 d^p-(d-U)_+^p-C(1+d)^{p-1}\log(2+d).
 \tag{9}
$$
Thus by independence the probability of a rectangle containing a surviving copy is bounded above by
$$
 \exp\left(-(1-4/D)P(D,U)+
 C\sum_{d_j\le D}\ell_j(1+d_j)^{p-1}\log(2+d_j)\right)
 \tag{10}
$$
for $D>4$. This bound concerns only finitely many holes.

If $P(D,D)/D$ is unbounded, use $U=D$ on a subsequence with this ratio tending to infinity. The error sum in (10) is $o(P(D,D))$ there by splitting off bounded depths. The expected number of surviving rectangles tends to zero, proving emptiness. Henceforth assume
$$
 P(D,D)=O(D).
 \tag{11}
$$
Summing over depth groups $2^m\le d_j<2^{m+1}$, the error sum through depth $D$ is $O(\log^2(2+D))$ since each group costs $O(1+m)$. The expected number of surviving rectangles is consequently at most
$$
 \exp\{H(D,U)+O(\log^2(2+D))\}.
 \tag{12}
$$
If $\Phi>\log2$ some subsequence has $H(D,U)$ negative by a linear margin, proving emptiness. More generally emptiness follows whenever $H(D,U)/\log^2(2+D)$ tends to minus infinity along a subsequence.

For later use, if $1\le U\le D$, (11) gives
$$
 P(D,U)\le C U(1+\log(D/U)).
 \tag{13}
$$
To see this, use (11) through depth $U$ and on each successive doubled depth range use $d^p-(d-U)^p\le pU d^{p-1}$.

Suppose $\Phi\le\log2$. For the first two dimension upper bounds of (3), choose a subsequence of $(D,U)$ realizing the liminf in the formula for $s$. Since $U=D$ gives a ratio at most two, (13) shows that $U$ is bounded below by a positive multiple of $D$ on this subsequence. The diameters of the rectangles and of their dilation projections are $O(2^{-U})$. Thus for any exponent greater than $s$, (12) gives covers of expected cost tending to zero. Fatou's lemma gives zero Hausdorff measure almost surely at that exponent. The trivial bound one also applies to the projection. The base projection bound follows by using the subsequence for the last formula and diameters $O(2^{-D})$. At $\Phi=\log2$ there is a subsequence with $H(D,U)=o(D)$, and (13) again gives $U\gtrsim D$. This proves zero joint dimension at criticality.


## 5. The joint martingale and dimension lower bounds

Use the parameter square $z=(x,s)\in[0,1]\times[1,2]$ and copy points $x+vsa_i$, for $0<v\le1$. The tests include $x$. Write $R_j=R_{\ell_j}(z,z')$ and
$$
 M_j=1_{\{d_j\le D+1\}}\{d_j^p-(d_j-U)_+^p\},\qquad
 B_j=(R_j-M_j)_+,
$$
using $D,U$ from Section 3. Pairs with either coordinate equal have zero product measure. From (6), (8) and (11),
$$
 \sum_{d_j\le n}\ell_j B_j\le C\log^2(2+n),\qquad
 \mathbb E_{z,z'}\sum_{n-1<d_j\le n}\ell_j B_j
 \le C(1+n)^{2p}2^{-n}.
 \tag{14}
$$
These bounds imply that $\exp(\sum_j\ell_j B_j)$ has moments of every fixed finite order uniformly in $v$. Indeed the expected increase of its $q$th power on adding depths $(n-1,n]$ is bounded by
$$
 q\exp(Cq\log^2(2+n))\, C(1+n)^{2p}2^{-n},
$$
a summable sequence. The same proof shows that the exponential restricted to $j\ge N$ tends to one in every fixed finite $L^q$, uniformly in $v$, since only finitely many depths are bounded by any fixed cutoff.

For sufficiently large $N$, the pair multiplier for the independent tests $j\ge N$ is bounded in product by
$$
 K_{N,v}(z,z')=
 \exp\left(\sum_{j\ge N}\ell_j R_j+C\sum_{j\ge N}\ell_j^2(1+d_j)^{2p}\right).
 \tag{15}
$$
Indeed (5) with its exact denominator gives this by the one-point bound $C\ell_j(1+d_j)^p$ and $R_j\le C(1+d_j)^p$. The correction in (15) tends to zero with the tail since $\ell_j(1+d_j)^{2p}$ is bounded.

Assume $\Phi<\log2$. For all large $D$ and $0\le U\le D$ there is a fixed positive linear margin in $H(D,U)$. For $U>D$ use $P(D,U)=P(D,D)$. By the definitions in (3), the following choices of weight exponent $J(D,U)$ satisfy
$$
 H(D,U)-J(D,U)\log2\ge c_*(D+U)-C_*
 \tag{16}
$$
for some $c_*>0,C_*$. The choices are
$$
 \begin{array}{ll}
 J=0,\\
 J=\alpha\min(D,U)& (0<\alpha<s),\\
 J=\alpha D & (0<\alpha<\text{the last liminf in (3)}),\\
 J=\alpha U & (0<\alpha<\min(1,s)).
 \end{array}
$$
For the second and fourth cases with $U$ much smaller than $D$, use the margin for $J=0$. For comparable $U,D$ use the strict gap from the relevant liminf. If $U>D$, the last case uses also $\alpha<1$. This verifies all cases including bounded $D$ after adjusting $C_*$.

Under independent uniform $z,z'$ the probability of the resolution pair $(D,U)$ is $O(2^{-D-U})$. Since $\sum_j\ell_jM_j=P(D+1,U)$, (16) shows that
$$
 2^{J(D,U)}\exp\left(\sum_j\ell_j M_j\right)
$$
has a moment of some order strictly above one. Using $D+1$ in (16) changes $J$ by a bounded amount. Combining with (14) by Hölder's inequality, the integral of $2^J K_{N,v}$ is bounded uniformly in $v$. For $J=0$ the integral of $K_{N,v}$ tends to one uniformly as $N\to\infty$, by the tail assertion after (14) and dominated convergence for the $M_j$ part, which is independent of $v$.


Put $b=1-\sum_j\ell_j>0$. Choose deterministic $v_N\downarrow0$ so fast that for every realization of the first $N-1$ holes, the closed set of $x$ farther than or equal to $2v_N$ from those holes and the endpoints of $[0,1]$ has length at least $b/2$. This follows by the union bound on enlarged lengths. Start with Lebesgue measure on this set times $[1,2]$, condition on these first holes, and apply the martingale construction of Section 2 with $v=v_N$. This automatically takes care of the earlier holes and keeps all points in $[0,1]$.

The conditional variance of the limiting total mass is at most $\int (K_{N,v_N}-1)=o(1)$, because the bound integrates over the entire parameter square twice and the integrand is nonnegative. The conditional mean is at least $b/2$. The three positive choices of $J$ bound respectively the joint, base projection and dilation projection energies of order $\alpha$ in expectation, by truncation as in Section 2. Indeed their kernels are bounded by $2^J$ from the definitions of $D,U$. Take rational exponents below the corresponding bounds. With probability tending to one, a nonzero limiting measure realizes all the lower bounds at once. Thus almost surely this occurs along an infinite subsequence. Passing from $s$ to $t=v_Ns$ preserves all dimensions at each such $N$. This proves (3).

## 6. Both behaviors at the critical value

We first check a sufficient condition for existence that allows a sublinear margin. Under (11), suppose
$$
 H(D,U)\ge c D^{1/2}\qquad
 (D\text{ sufficiently large},\ 0\le U\le D).
 \tag{17}
$$
Then the unweighted integral of (15) still tends to one as $N\to\infty$, uniformly in $v$. In fact, on a resolution pair $(D,U)$ truncate the error sum $\sum\ell_j B_j$ at depth $n_0=\lceil C_0(1+D+U)\rceil$. The truncated error is at most $C\log^2(2+n_0)$ by (14). The contribution of the main term times this truncated exponential to the integral on the pair is therefore bounded by
$$
 C\exp\{-H(D+1,U)+C\log^2(2+n_0)\}.
$$
This is summable in $D,U$ by (17) and the linear growth in $U$ beyond $D+1$. The expected excess of the full error exponential over the truncated one, even on the entire square of pairs, is at most $C 2^{-n_0/2}$ by the telescoping bound after (14). On the given resolution pair the main exponential is at most $\exp(C(1+D))$ by (11). Thus the excess terms too are summable by choosing $C_0$ large. All bounds apply to tails. On each fixed resolution pair the integral of the tail exponential tends to the measure of the pair uniformly in $v$ by (14) and the finite depth cutoff of the main sum. This proves the assertion by summation. The mass argument of Section 5 now gives copies in arbitrarily small bands.

To construct the critical lists put
$$
 f(u)=1-(1-u)^p\quad(0\le u\le1),\qquad
 b_*=\frac{\log2}{\max_{0\le u\le1} f(u)/(1+u)}.
$$
Take a sufficiently large integer $n_1$, put $n_{m+1}=n_m^4$, and use at each depth $n_m$ exactly
$$
 \left\lfloor b_*(1\pm n_m^{-1/3})\,2^{n_m} n_m^{1-p}\right\rfloor
$$
intervals of length $2^{-n_m}$. Both lists have total length less than one for large $n_1$. If $n_m\le D<n_{m+1}$ and $u=\min(1,U/n_m)$, then
$$
 P(D,U)=b_*(1\pm n_m^{-1/3})n_m f(u)+O(n_m^{1/4}+1).
$$
The earlier depths give the error by geometric growth. As $D+U\ge n_m(1+u)$, both lists have $\Phi=\log2$, with the limiting lower bound attained at $D=n_m$ and $U$ rounded from $n_m$ times a maximizing $u$. At these resolutions the plus sign gives $H(D,U)\le-c n_m^{2/3}$, hence emptiness by (12). The minus sign gives
$$
 H(D,U)\ge (\log2)\{D-n_m+n_m^{2/3}(1+u)\}-O(n_m^{1/4}+1).
$$
This implies (17) and hence existence. The two lists separate the effects of the leading exponent and the lower order terms.
