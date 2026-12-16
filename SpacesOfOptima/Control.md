# Scalar two-controller optimization with continuous laws

Let $X$ and $Z$ be independent real random variables. A first controller chooses the intermediate state $V=V(X)$, a second observes $Y=V+Z$ and chooses $g(Y)$. Both policies are arbitrary measurable real functions. Write

$$
J=\mathbb E[(V-X)^2+(V-g(Y))^2].
$$

Identify policy pairs up to almost-sure equality under their induced laws. Two results hold for this Witsenhausen information pattern, both with the displayed fixed cost coefficients.

1. With both laws uniform on finite unions of intervals, counting optimal policy pairs is #P-complete on an explicit family even given the exact value and one optimal pair. The source intervals have equal lengths, as do the noise intervals, and the descriptions use numbers of polynomial magnitude. Every optimum has constant intermediate state on each source interval almost everywhere.
2. With both laws strictly positive real analytic densities, given explicitly as finite Gaussian mixtures with rational parameters, there is no polynomial-time approximation to the optimal value within any fixed polynomial factor unless P equals NP. More precisely, for every fixed $0<\alpha<1/2$ the same holds for two-sided multiplicative error $2^{L^\alpha}$ in the binary input length $L$. A separate interval construction gives this conclusion for every $0<\alpha<1$.

These are families of laws. Neither assertion concerns the classical case in which both variables are single Gaussians.

## The discrete constraint system

Compile a Boolean formula into exact-one clauses on three literal positions. Negation uses complemented literals. For $z=x\land y$ use fresh $p,q,r$ and exact-one clauses $(z,\neg x,p),(z,\neg y,q),(p,q,r)$. In ordinary integers $p=x-z,q=y-z,p+q\le1$ enforce the gate uniquely. Require output $o$ true by $(o,\neg o,\neg o)$, counting repeated positions separately. Pin constants similarly. For counting only, first accept either the all-zero input with selector zero or a satisfying input with selector one, giving $1+\#\mathrm{SAT}$ solutions and a known one. For decision omit this selector.

Use a pair of sites per variable, one per literal, and a triple per clause, one per position. For value hardness add a singleton anchor site. Let $N$ count the sites and let $u_i$ denote a real displacement there. The basic tests require $|u_i-u_j-c|\ge 2$.

* Within each pair and triple use $c=0$ on all distinct pairs.
* On successive ordered sites of each triple, cyclically, use $c=2$.
* From each clause site to its literal site use $c=-3$.
* For each pair of positions with literals $a,b$ in a clause, compare site $a$ to site $\neg b$ with $c=-2$. Omit this test if the two sites coincide, meaning the literals are complementary.

On the grid with values $-1,1$ in each pair and $-2,0,2$ in each triple, all in arbitrary order, a literal is true at $-1$. The cyclic tests leave just rotations of $(-2,0,2)$. The position at $-2$ must have a true literal by the third test. The last test excludes two true literals. Thus satisfying grids are in bijection with exact-one solutions. Every failed grid test has difference exactly $c$. The centered grid energy $B$ is twice the number of pairs plus eight times the number of triples.

## Isolating a comparison

Use source centres $x_i=R(4N^2 i+i^2)$ for $1\le i\le N$. All ordered nonzero differences are distinct multiples of $R$, since rounding the scaled difference divided by $4N^2$ recovers $i-j$ and then $i^2-j^2$ determines $i+j$. Put $D=\max_i x_i$. For each comparison $h$ of sites $i,j$ with target $c$, place two noise components at

$$
 10h(D+R)-x_i,\qquad 10h(D+R)-x_j+c.
$$

Within each comparison the two components have identical shape. There are $M$ components total, selected equiprobably, independently of the source. For a true grid, including a zero anchor when present, translate each component by the intermediate state $x_a+u_a$ of each site. If $|c|\le R/10$ and $R\ge100$, centres for different sites are separated by at least $R/2$ except for the intended pair in a comparison. Indeed different comparison numbers are separated by the spacing, and within one comparison any unintended coincidence would violate the difference property. The intended separation is $|u_i-u_j-c|$.

For lower bounds one may independently sample one input from each source component, writing it as $x_i+\xi_i$ and setting $u_i=V(x_i+\xi_i)-x_i$. For these samples compute the sum of first costs and the sum of expected second costs over sites, averaging only over noise. The expectation of that sum is $NJ$. This identity needs no inference of the component from the input. A single intended pair always gives a valid lower bound, even when other overlaps occur. On any common observation region where both component densities are at least $a$, the summed second cost is at least the region length times

$$
 \frac{a}{2M}\bigl(x_i+u_i-x_j-u_j\bigr)^2,
$$

by adding the two squared errors pointwise.

## Exact counting with two absolutely continuous laws

Use only basic tests, with noise uniform on intervals of radius one, and take $R=1000M(N+1)$. The source is uniform on the disjoint intervals of radius $\epsilon=10^{-5}$ around the $x_i$. All noise intervals are disjoint. A satisfying grid gives $V=x_i+u_i$ throughout each source interval. Observation intervals from distinct sites have disjoint interiors, so the second cost is zero with the exact decoder. The resulting value is $B/N+\epsilon^2/3$.

The main issue is that the first controller can vary inside a source interval. For each pair or triple $G$ let $b_G$ be 2 or 8 respectively, and define

$$
 \delta_G=\max_{i\ne j\in G}(2-|u_i-u_j|)_+,\qquad
 F_G(u)=\sum_{i\in G}u_i^2-b_G+100\delta_G .
$$

The squared norm of centered displacements equals the sum of squared pair distances divided by group size. Consecutive gaps are at least $2-\delta_G$, so $F_G\ge(100-b_G)\delta_G\ge0$. Equality forces the centered grid. The sampled second cost summed over sites is at least $100\sum_G\delta_G$. Indeed take one maximizing basic comparison per group, using distinct noise terms. When its deficit is positive the two intermediate states differ by at least $R-2$, and the overlap length is the deficit. The bound follows from the density $1/2$.

We need the following deterministic estimate for two group vectors $u,u'$ differing only at coordinate $i$:

$$
 |u_i-u_i'|\le 1000(F_G(u)+F_G(u')).
$$

Write $F=F_G(u)$. If $F<1/100$, the mean has absolute value at most $\sqrt{F/|G|}$ by the centered bound. Every consecutive gap is between $2-\delta_G$ and $2+F$. Indeed the excess of its square over $(2-\delta_G)^2$ is at most $|G|F$ by the pair-distance identity, and $2-\delta_G>1.99$. Thus each sorted entry differs from its centered grid position by at most $\sqrt{F/|G|}+2F<1/4$. If both vectors have such small losses, the unchanged coordinates occupy the same sorted positions, so the remaining one does also. Comparing its difference to any unchanged coordinate gives the asserted bound, since each such difference is within $2F$ of the corresponding grid difference. Otherwise $S=F_G(u)+F_G(u')\ge1/100$ and $2\sqrt{8+S}\le1000S$ bounds the discrepancy directly.

Independently resample just the input at $i$, obtaining $u_i'$. Since $\xi_i$ is centered and independent of $u_i'$,

$$
 |2\mathbb E[\xi_i u_i]|\le 2\epsilon\,\mathbb E|u_i-u_i'|\le4000\epsilon\,\mathbb E F_G .
$$

Summing the first and second costs now gives

$$
 NJ\ge B+N\epsilon^2/3+(1-12000\epsilon)\sum_G\mathbb E F_G.
$$

It suffices to consider finite-cost policies. Equality at the grid value requires every $F_G$ to vanish almost surely. The resampling estimate then forces each displacement to be constant almost surely on its source interval. The second cost must vanish, excluding failed tests, and the decoder is unique almost surely. This proves the formula for the number of optimal policy pairs. A finite certificate is precisely the grid vector with all tests passing, giving a total #P extension on encoded instances and a metric reduction from counting satisfying assignments. Counting all but the supplied pair is parsimoniously #P-hard.

## Large gaps from a single anchor

For value hardness write $0$ for the anchor label (still number the source centres from one). Take any integer $t\ge\max(16,N)$ and $T=2^t$. We show the following promise gap for either of two explicit pairs of laws:
$$
 \text{yes: }\inf J\le10,\qquad
 \text{no: }\inf J\ge T^2/(100N).
$$

Here and below the cases denote satisfiability and unsatisfiability of the input formula. The anchor restricts **relative** displacements. Set $A_i=1$ on variable sites and $A_i=2$ on clause sites. Let $\eta=1/16$. Suppose the following approximate conditions all hold:
$$
 |u_i-u_0|\le A_i+\eta,\qquad |u_i-u_j|\ge2-\eta
 \quad\text{within each group for the second inequality},
$$
and all other basic tests have $|u_i-u_j-c|\ge1$. Sorting within each group, the endpoints and gap constraints place each relative displacement within $3\eta$ of its sorted grid value. Indeed bound each entry from below using the left endpoint and the preceding gaps, and from above using the right endpoint and the following gaps. Rounding therefore recovers a satisfying grid, since a failed grid test would have original discrepancy at most $6\eta<1$.

In either construction put $R=T^{100}$. If $J<T^2/(100N)$, a simultaneous sample of the source components exists with summed first and second costs below $T^2/4$ and all $|\xi_i|\le T/2$. Indeed the cost condition fails with probability below $1/25$ by Markov's inequality and each source perturbation will have variance at most one and mean zero, so the second condition fails with probability at most $4N/T^2$. Thus $|u_i|\le T$ for every site. We design the two laws so that a failure of any approximate condition on this sample alone forces summed second cost above $T^2/4$. This will prove soundness without assuming any regularity of the policies.

### Uniform distributions on unions of intervals

Retain the previous source intervals and basic noise intervals. For each nonanchor site add two comparisons to the anchor with targets $\pm(A_i+4T)$ and intervals of radius $2T$ in each comparison. Here use uniform density on the entire noise union, so the mixture weights are proportional to interval lengths. The intervals are disjoint by the centre construction. The common density is at least $1/(4TM)$, with $M$ the new interval count. A satisfying centered grid has disjoint observation interiors for distinct transmitting sites, even at the anchor tests, and achieves cost at most ten.

If $|u_i-u_0|>A_i+\eta$, one of the two wide comparisons has overlap greater than $\eta$ since $|u_i-u_0|\le2T$. A failed approximate basic test likewise gives at least $\eta$ overlap in its own pair. The intermediate states in either pair differ by at least $R-2T$, giving summed second cost at least $\eta(R-2T)^2/(8TM)>T^2/4$ by the pointwise inequality with the uniform union density. Here $M\le 100N$ from the number of tests. The gap follows.

### Everywhere positive Gaussian mixtures

Put $K=100\lceil\sqrt t\rceil$. Use a uniform mixture of normals of means $x_i$ and standard deviation $1/K$ for the source. Replace each comparison by the following finite list of comparisons at nearby targets. Each comparison in the list uses a fresh pair of Gaussian noise components with the indicated common standard deviation. All noise components are equiprobable.

* For each within-group zero test cover $[-2+\eta,2-\eta]$ by a mesh of targets including both endpoints at spacing $\eta/16$, with standard deviation $\eta/K$.
* For each other basic test cover $[c-1,c+1]$ by the same spacing and standard deviation.
* For each nonanchor site, each sign and each $d=2^j$ for $-4\le j\le t$, cover the signed interval $\pm[A_i+d,A_i+2d]$ by targets at spacing $d/16$, including both endpoints and using standard deviation $d/K$. These tests compare that site to the anchor.

The count satisfies $M\le 10^6 N(t+10)<T^{10}$. Each failed approximate condition gives an intended pair whose observation centres differ by at most $K\sigma/32$, where $\sigma$ denotes the common standard deviation. On an interval of length $\sigma$ around their midpoint the standardized distance to either mean is at most $K/64+1/2\le 2.1\sqrt t$. Both densities therefore exceed $T^{-10}/\sigma$, using the Gaussian density formula. The sampled second cost is at least $(R-2T)^2/(2MT^{10})>T^2/4$ as required. Using this lower bound in the tails allows a constant number of components per scale.

For completeness fix a satisfying grid. Given the input, choose the closest source centre and transmit its grid-shifted value. If the latent site is $i$, the chosen centre differs from it by at most $2|\xi_i|$, so expected first cost is at most $8+8/K^2$. For decoding use an interval of radius $K\sigma/3$ about each predicted observation centre for each site and noise component. These intervals are disjoint across different sites. For the intended pairs this holds since true grid separations from the target are at least $\eta$, one and $d$ respectively in the three lists, hence at least $K\sigma$. For all other pairs the separation bound $R/2$ suffices since $\sigma\le T/K$. Return the corresponding intermediate state inside such an interval and zero elsewhere. The decoder needs only the actual chosen site to be identifiable, regardless of the latent source label.

The probability of an error is at most $2\exp(-K^2/18)$ by the standard Gaussian tail bound (apply Markov's inequality to the exponential and complete the square). The squared error is at most $4(D+2)^2$, so its expectation is below one since $D\le5N^3T^{100}$ and $K^2\ge10000t$. This proves completeness. Both laws are analytic and strictly positive on the entire real line.

## Approximation consequences

Encode all rational mixture data explicitly in binary. The interval case has length $L=O(Nt)$, and the Gaussian case has $L=O(Nt^2)$, since every centre, width and weight takes $O(t)$ bits. Choose $t=N^a$ for a sufficiently large fixed integer $a$, raising it to 16 for small instances. Then $L^\alpha=o(t)$ in the respective claimed ranges. An estimate within the factor $2^{L^\alpha}$ of the infimum in both directions would separate the two cases by a threshold $T$ for all sufficiently large instances. The finitely many smaller sizes can be decided directly. This proves the stated NP-hardness of approximation.

Both variables may be centered independently throughout by subtracting their known means and shifting the intermediate state and decoder accordingly. Independence, squared costs and all policy counts are preserved. The large gaps use large coordinate magnitudes, whereas the exact counting construction above uses only polynomial magnitudes.
