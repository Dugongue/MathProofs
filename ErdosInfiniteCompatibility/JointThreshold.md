# One random host with a translation threshold and abundant exceptional scales

Let $p_j>0$ be summable and $p_j\ge 2^{-a j}$ eventually for some $0<a<1/2$. Write $N_j(T)$ for the minimum number of length $2^{-j}$ intervals covering $T$. Fix an error tolerance $\epsilon>0$.

**Theorem.** A single compact $K\subset[0,1]$ with length greater than $1-\epsilon$ can satisfy all the following assertions.

1. For **all** bounded nonempty patterns $T\subset\mathbb R$ the set of translations of $tT$ into $K$ has measure tending to $|K|$ as $t\to0$ if $\sum_j p_j N_j(T)<\infty$. In case of divergence it has measure zero for **every** $t\ne0$.
2. For each of any prescribed countable collection of bounded sequences $A$ of nonzero real numbers with bounded occupancy of dyadic magnitude bands, at almost every $x\in K$ the set
$$
 \{t\in(0,\eta): x+tA\subset K\}
$$
has dimension one for every $\eta>0$. This assertion can include the nonlinear motion tests of [Adaptive holes](AdaptiveHoles.md).
3. At almost every $x\in K$ these same linear scale sets have length zero in the divergent case and density one from the right at zero in the convergent case.

The construction works almost surely for the independent interval model specified below. Prescribing the sequences in the second assertion is important. The first assertion allows unrestricted choices after seeing the host.

## Construction and joint tests

For all sufficiently large $j$, put $n=2^j$, take $k_j=\lceil n p_j\rceil$ independent uniform points of the circle, and remove the open radius-$3/n$ neighborhoods of those points. Make all choices independently between levels. Interpret the remainder inside the unit interval. Start late enough that $6\sum_j(p_j+2^{-j})<\min(1,\epsilon)$ over the levels used.

For clarity about the periodic convention in [Adaptive holes](AdaptiveHoles.md), apply that result first to the ordinary intervals, without wraps. For each interior base away from the endpoints all sufficiently late wrapped portions are absent from a neighborhood of the base since their lengths tend to zero. The finitely many earlier portions do not affect sufficiently small motions for a retained base off their endpoints. Hence assertion 2 holds simultaneously with probability one.

For assertion 1, convergence follows by the interval count in the [covering series argument](../ErdosTranslationSeries/CoveringSeries.md). Indeed a single hole costs at most $7 N_j(T)/n$ per period of possible translations for $|t|\le1$ after translating $T$ to contain zero, with a bounded endpoint factor. The sum over a late tail is arbitrarily small, and earlier holes cost vanishing additional length inside $K$ by bounded displacement.

For divergence we include the details of the probabilistic estimate. At each level $j$ allow any nonempty subset $D_j$ of the $n$ grid residues of size $m_j\le\lfloor1/p_j\rfloor$. Declare a base to pass if adding each residue to it on the circle avoids all closed radius-$1/(3n)$ neighborhoods of the current centers. For any history of such choices let $z_j$ denote the length passing all levels so far. Its expectation given preceding centers is
$$
 (1-2m_j/(3n))^{k_j}z_{j-1}
 \le e^{-2p_jm_j/3} z_{j-1},
$$
by disjointness of the forbidden center neighborhoods for each base. Changing one center changes $z_j$ by at most $2m_j/n$. By the bounded differences inequality the conditional chance of exceeding this bound on the expectation by $j^{-2}$ is at most
$$
 \exp(-c j^{-4} n p_j),
$$
using $k_j\le 2np_j$. This inequality also follows by exposing centers successively and applying Hoeffding's lemma to each martingale difference. The logarithm of the number of histories is at most $C\sum_{i\le j}i\,2^{ai}=O(j\,2^{aj})$. The union bound is summable since $a<1/2$. Almost surely, simultaneously for all histories the recurrence with additive error $j^{-2}$ holds from some level onward.

For an arbitrary bounded pattern, absorb the nonzero dilation and translate it to contain zero. Covering counts change by at most a constant factor depending on the dilation, by subdivision. We may assume diameter at most one. Round down its points to grid residues. There are at least $N_j/3$ distinct ones for the normalized pattern, since at most three cells in $[-1,1]$ can have a common residue. Keep as many as the size cap allows. Every successful translation passes because rounding costs less than $1/n$. Divergence implies $\sum_j p_jm_j=\infty$. Iterating the recurrence drives $z_j$ to zero, by summability of its errors. This finishes assertion 1.

## Density of scales at a typical base

Divergence in assertion 3 follows by Fubini from assertion 1. For convergence fix $A$, write $m$ for the dyadic occupancy bound, and fix an interior base $x$. Index individual holes by $l$, with nominal mesh $\delta_l=2^{-j}$ at level $j$. Use ordinary, unwrapped holes here, as wraps are harmless locally at retained bases outside the endpoints. Write $d_l$ for the distance from $x$ to the random center of hole $l$. Almost surely only finitely many have $d_l<8\delta_l$ by summability. For the remaining holes group them by
$$
 2^h\delta_l\le d_l<2^{h+1}\delta_l,\qquad h\ge3.
$$
There are almost surely only finitely many in each fixed group.

Take the band $t\in[2^{-k},2^{1-k}]$, $k\ge1$. If a hole from group $h$ can hit $x+ta$, then
$$
 2^{h-2}\delta_l\le 2^{-k}|a|\le 2^{h+2}\delta_l .
$$
At most $5m$ entries meet these bounds by occupancy. The fraction of the band lost to that hole is at most $C m\,2^{-h}$ by the length of the interval preimage. For a given hole and group index $h$ the number of possible band indices $k$ meeting the displayed condition for some $a$ is at most $C_m N_j(A)$. Indeed only $|a|\ge\delta_l$ contribute, there are at most $O(m)$ such entries per length-$\delta_l$ covering interval by occupancy, and each contributes boundedly many $k$.

Let $Z_{h,k}$ count the holes belonging to group $h$ and satisfying the displayed test for band $k$ with some $a$. For fixed $h,k$ these are sums of independent indicators. Their means $\mu_{h,k}$ obey
$$
 \sum_{k\ge1}\mu_{h,k}
 \le C_m 2^h\sum_j k_j 2^{-j}N_j(A)
 \le C_A 2^h,
$$
since $k_j\le 2\cdot2^jp_j$. Moreover $\sup_k \mu_{h,k}\le C_m 2^h\sum_{l: \delta_l\le2^{-h}}\delta_l$, though the rate here need not be summable.

Independence gives $\operatorname{Var}(Z_{h,k})\le\mu_{h,k}$. Chebyshev and summation over $k$ show that the chance of any deviation exceeding $2^{3h/4}$ in group $h$ is at most $C_A2^{-h/2}$. Hence almost surely the deviations for all large groups contribute at most $\sum_{h\ge H}2^{-h/4}$ to the weighted count uniformly in $k$, for sufficiently large $H$. The means themselves satisfy
$$
 \sup_k\sum_{h\ge H}2^{-h}\mu_{h,k}
 \le C_m \sum_{j\ge H} k_j 2^{-j}N_j(A)\longrightarrow0.
$$
Indeed $d_l\le1$ forces $j\ge h$, and at fixed $k$ each entry $a$ with $|a|\ge\delta_l$ permits only boundedly many values of $h$. This order of summation avoids a logarithmic loss.

Thus all sufficiently large groups together cost an arbitrarily small fraction in every band. Finitely many remaining holes are irrelevant as $k\to\infty$ when $x$ is retained and is not an endpoint. The lost fraction tends to zero on dyadic bands, hence also on $(0,\eta)$ as $\eta\downarrow0$ by summing their lengths. Fubini over $x$ and countable intersection over the prescribed patterns prove assertion 3.

## A transition on the same set

Take $p_j=j^{-2}$, $A=\{2^{-i}:i\ge1\}$ and $B=\{2^{-2^i}:i\ge1\}$. The covering numbers grow respectively like $j$ and $\log j$, by counting terms above the mesh and covering the tail by one interval. On this single host, at almost every retained base the successful positive scales for $A$ have zero length and full dimension near zero, whereas those for $B$ have density one at zero. In particular the result does not say either sequence occurs in every positive host.
