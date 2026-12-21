# Uniform Salem sets of translations for adaptive random holes

Let
$$
 E=[0,1]\setminus\bigcup_j(Z_j,Z_j+\ell_j),\qquad
 0<\ell_j<1,\qquad \sum_j\ell_j<1 .
$$
The lengths are deterministic. Reveal the starts in increasing order of $d_j=\log_2(1/\ell_j)$, breaking ties deterministically. Given the earlier starts, the conditional law of $Z_j$ on the real line has a density bounded by a deterministic $B_j\ge1$. This allows dependence on the past.

For example, if the $B_j$ are bounded, then for every fixed $0<r<1$, almost surely there is $\sigma>0$ such that **every** sequence with $|a_i|\le\sigma r^i$, even one chosen after seeing $E$, admits a probability measure $\mu$ on
$$
              \{x\in[0,1]: x\in E,\ x+a_i\in E\ (i\ge1)\}
$$
with
$$
 |\widehat\mu(\xi)|\le C_\epsilon(1+|\xi|)^{-1/2+\epsilon}
      \qquad(\epsilon>0,\ \xi\in\mathbb R). \tag{1}
$$
The constants can be taken uniform over all such sequences. In particular all these translation sets are Salem sets of Hausdorff and Fourier dimension one.

The argument uses the finite approximation scheme of [Uniform translations through random intervals](UniformTranslations.md) with the localized Fourier estimates of [Fourier decay on the set of surviving copies](FourierCopies.md). Compare [Shmerkin and Suomala](https://arxiv.org/abs/1409.6707) for work on uniform estimates for random constructions. We give the proof including the conditional concentration argument.

## 1. General statement

Let $\mathscr K$ be a deterministic family of nonempty compact subsets of $[-1,1]$. Let $N(K,r)$ be the least number of intervals of length $r$ covering $K$ and $W(K,r)=|K+[0,r]|$. Assume
$$
 \sup_{K\in\mathscr K}N(K,2^{-n})=2^{o(n)},\qquad
 b_j=B_j\sup_{K\in\mathscr K}W(K,\ell_j),\qquad
 \sum_{d_j\le n} b_j=o(n).
 \tag{2}
$$
**Theorem.** Almost surely there is a $\sigma>0$ such that for every $K\in\mathscr K$ contained in $[-\sigma,\sigma]$, the set
$$
 X_E(K)=\{x\in[0,1]: x+K\subset E\}
$$
supports a probability measure satisfying (1), with constants uniform in $K$.

There is no additional hypothesis on the number of members of the family. At radius $\delta_n=2^{-n}/n^2$ one can choose a finite Hausdorff-distance net with centers in the family and with log cardinality $2^{o(n)}$ or smaller. Indeed use a grid of mesh $\delta_n/4$ in $[-1,1]$ and record all cells meeting a member. Each code has $2^{o(n)}$ or fewer cells by (2) at a depth $n+O(\log n)$, and each cell uses $O(n)$ bits. Keep one representative of each realized code.

## 2. The martingales

Level $n$ consists of holes with $n-1<d_j\le n$. For any large $N$ choose deterministic $\sigma_N>0$ such that the initial holes at levels below $N$, enlarged at each end by $\sigma_N$, and both endpoint margins of width $\sigma_N$ leave a closed set $I_N$ of length at least $(1-\sum_j\ell_j)/2$. This is possible because there are only finitely many such holes. Every $x\in I_N$ passes those initial tests and the endpoints for any $K$ contained in $[-\sigma_N,\sigma_N]$.

For each finite string of net centers $(K_n)$ from $N$ through $D$, begin with length on $I_N$. At level $n$ test $x+K_n$ against each current hole enlarged by $\delta_n$ on both ends. This implies the corresponding original test for every compact set within $\delta_n$ of $K_n$. The conditional failure probability $p_j(x)$ satisfies
$$
 p_j(x)\le B_j W(K_n,\ell_j+2\delta_n)
       \le(1+2/n^2)b_j.
$$
Indeed $W(K,r)/r$ is nonincreasing by the gap formula, which expresses $W$ as $r$ plus the sum of the complementary gap lengths truncated at $r$ in the convex hull. Call a hole exceptional if $b_j>1/4$. In levels through $n$ there are only $O(n)$ exceptional holes by (2). At these steps reveal the start but leave the measure unchanged. We return to these holes in Section 5.

At the other steps multiply the current density by the indicator of passing divided by $1-p_j(x)$. This is a martingale pointwise and against bounded test functions of $x$. Use conditional distribution kernels on the finite histories for jointly measurable versions. Through any part of level $n$ the pathwise inverse survival product obeys
$$
                    \prod (1-p_j(x))^{-1}=2^{o(n)}
 \quad\text{as an upper bound}. \tag{3}
$$
Indeed $p_j\le1/2$ and (2) applies. All such subexponential upper bounds are uniform in $N$, the string and the history, outside the null sets of the conditional estimates.

The set of possible starts hitting $x+K_n$ at each step is a translate of a union of $2^{o(n)}$ intervals. Its components are controlled by gaps of size at least $\ell_j$, hence by the covering bound in (2). More precisely the number of components is at most $W(K_n,\ell_j)/\ell_j$ since each component at the enlarged length has length at least the enlarged length and $W(K,r)/r$ is nonincreasing. Consequently $p_j(x)$ is Lipschitz with constant at most $2 B_j W(K_n,\ell_j)/\ell_j$, by bounding the symmetric difference under translation. The inverse survival product in (3) has Lipschitz constant at most $2^{n+o(n)}$ by bounding each term in its logarithm and summing (2). This argument does not demand any smoothness of the conditional densities.

## 3. Local counts and Fourier differences

With probability one, for all sufficiently large $n$ every interval of length $10\cdot 2^{-n}$ inside $[-10,10]$ contains at most $n^2$ of the starts through level $n$. In fact enlarge to a mesh interval of length $12\cdot 2^{-n}$. Each start has conditional probability at most $12\cdot2^{-n} B_j$ of membership, and the sum of these bounds through level $n$ is $O(n)$ by (2) since $W(K,\ell_j)\ge\ell_j\ge2^{-n}$. The expected exponential of the count at exponent one is at most $\exp(O(n))$, by successive conditioning. The union bound over $O(2^n)$ mesh intervals is summable at threshold $n^2$. Apply the identical argument also to the list of right endpoints $Z_j+\ell_j$ through level $n$, using their translated conditional densities. Both count conditions include exceptional holes.

Assume both count conditions hold for the exposed past at a step of level $n$. Fix an arbitrary next center. The set of $x$ it deletes in this test is covered by $2^{o(n)}$ intervals of length $2^{-n}$ by (2), since $\ell_j<2\cdot2^{-n}$. In any such interval the number of endpoints of all the earlier tests is at most $2^{o(n)}$. Indeed at each earlier level $l\le n$ approximate the corresponding net center $K_l$ itself at precision $2^{-n}$ using the uniform covering bound, with representatives in $K_l$. Every endpoint of a deletion there is the start plus a fixed offset for the hole and side, minus an element of $K_l$. On the left the offset is $-\delta_l$, and on the right $\ell_j+\delta_l$ for a hole indexed by $j$ at level $l$.

Thus for each representative and each side, the relevant starts or right endpoints must lie in a single interval of length at most $3\cdot2^{-n}$ in the count range, if the parameter interval under consideration meets $[0,1]$. Take $N$ sufficiently large, so that the margins are below one. There are at most $n^2$ such starts or endpoints, and each hole contributes at most $2^{o(n)}$ boundaries in all. The same argument applies to the enlarged holes defining $I_N$, now using the single point zero and the common enlargement $\sigma_N$. Include the two endpoint margins as well. This proves the local bound, since polynomial factors are subexponential.

The part of the candidate deletion passing all previous tests has length at most $2^{-n+o(n)}$ and consists of at most $2^{o(n)}$ intervals. Integrate the Fourier phase $e^{-2\pi i\xi x}$ on it against the inverse survival product through the candidate step. The absolute integral is at most
$$
                    2^{o(n)}\min(2^{-n},|\xi|^{-1}),
                    \tag{4}
$$
using only the first term at zero. Indeed the length bound gives the first term by (3). For the second integrate by parts on the intervals and use their number together with the Lipschitz bound times the total length. The estimate is uniform over choices of the new start. Since the normalizing factor is determined by the past, any two possible next Fourier values differ by at most twice (4), hence so does the next value from its conditional expectation.

## 4. Uniform concentration and the first limit

Write $\mu_n$ for the measure after level $n$, with $\mu_{N-1}$ initial. Fix $0<\epsilon<1/4$. Within a level stop taking increments once a past count fails. This predictable stopping gives a sum of bounded martingale differences for each frequency and each net string. The number of steps in a level is at most $2^n$ by the total length assumption. By Azuma–Hoeffding on both real and imaginary parts, the probability of exceeding
$$
           2^{(1/2+\epsilon)n}\min(2^{-n},|\xi|^{-1})
 \tag{5}
$$
for a fixed sum is at most $4\exp(-2^{\epsilon n})$ for large $n$. Take the union bound over $N\le n$ sufficiently large, all strings from $N$ through $n$, and a mesh of spacing $2^{-5n}$ covering $|\xi|\le 2^{3n}$. The log cardinality is bounded above by $2^{o(n)}$ by the net estimate. Thus the probabilities are summable. Borel–Cantelli and the almost sure count conditions imply that (5), up to a constant, bounds the actual differences
$$
      |\widehat\mu_n(\xi)-\widehat\mu_{n-1}(\xi)|
$$
on the entire interval of frequencies at all sufficiently large levels, simultaneously for all these strings. The error off the mesh is negligible by (3) and bounded support. The same event gives these estimates for all rational $\epsilon\in(0,1/4)$, with the starting levels permitted to depend on $\epsilon$.

For any sufficiently large $N$ and any infinite string the masses stay bounded and at least $(1-\sum_j\ell_j)/4$, by using (5) at zero, say with $\epsilon=1/8$. Take a weak limit point $\nu$. If the string approximates $K\subset[-\sigma_N,\sigma_N]$ at every level, this measure is supported on the translation set for $K$ with all nonexceptional and initial tests imposed, because every individual passing condition is closed.

The limit satisfies (1) uniformly in the string for each such $N$. At a large frequency $R=|\xi|$, begin at level $n=\lceil(\log_2 R)/3\rceil$ with the global bound $2^{n+o(n)}/R$ for the completed Fourier transform. This follows by integration by parts as in (4), with at most $2^{n+o(n)}$ boundary points globally by the number of steps and the component count. Sum (5) thereafter, using $R^{-1}$ until $2^n$ reaches $R$ and $2^{-n}$ subsequently. For fixed $N$ the bounded range of smaller frequencies is harmless.

We will need one estimate uniform also in large $N$. Use $\epsilon=1/8$. For $|\xi|\le2^{3N}$ begin summing (5) directly from the initial measure. Its transform is bounded by $C\min(1,2^N/|\xi|)$ by the number of initial intervals. We have
$$
       \sup_z\nu([z-r,z+r])\le C r^{1/4}\qquad (0<r\le 2^{-N}) . \tag{6}
$$
Indeed the Fourier transforms of $\nu$ and the initial measure differ at most by $C(1+|\xi|)^{-3/8}$ for $|\xi|\le2^{3N}$ by summing (5). Above that cutoff, (1) with $\epsilon=1/8$ now has constants uniform in large $N$ by the preceding global estimate, and the initial transform is $O(|\xi|^{-2/3})$. Integrate their difference against a smooth nonnegative majorant of the interval rescaled from a fixed compactly supported bump. Fourier inversion bounds the error by $C r^{3/8}$, using the rapid decay of the bump transform after the change of variable $r\xi$. The initial measure contributes $O(r)$. This proves (6).

## 5. Exceptional holes

For every exceptional hole at level $n\ge N$, discard the restriction of $\nu$ to translations failing that original open hole for the actual set $K$. Each exceptional hole costs at most $2^{-n/4+o(n)}$ in measure by the uniform covering bound and (6). There are $O(n)$ of them per level. Taking $N$ sufficiently large leaves a positive mass bounded below uniformly in $K$. The restricted measure is supported on $X_E(K)$ since only open failures were discarded.

We verify the Fourier bound after restriction. For any fixed $N$ as chosen and any interval $J$, the restriction $\nu|_J$ satisfies (1) uniformly in $J$. Indeed $\nu$ is atomless by (6), so one can replace $J$ by its intersection with $[0,1]$ and convolve the indicator with a smooth approximate identity. The Fourier transform of this multiplier is bounded by $C/(1+|u|)$. For $0<a<1/2$ the transform of the product is thus bounded by
$$
 C_a\int_{\mathbb R}\frac{(1+|\xi-u|)^{-a}}{1+|u|}\,du
 \le C'_a (1+|\xi|)^{-a}\log(2+|\xi|).
$$
The last estimate follows by splitting according to $|u|\le|\xi|/2$, $|\xi-u|\le|\xi|/2$ and the remainder. Pass to the limit by dominated convergence in physical space. The logarithm is absorbed by decreasing $a$ slightly.

For $R=|\xi|$ large take $D=\lceil 4\log_2 R\rceil$. The exceptional holes through $D$ leave a union of at most $2^{o(D)}$ intervals, by their number and the component bound. Hence the Fourier estimate for their restriction loses at most $R^{o(1)}$. The remaining exceptional levels cost at most $2^{-D/4+o(D)}$ in mass, which is negligible. This proves (1) for the final measure after normalization. The theorem follows. $\square$

## 6. Applications

For sequences in the opening example take the entire family of $K=\{0,a_1,a_2,\ldots\}$ with $|a_i|\le r^i$. Then $W(K,\ell_j)\le C\ell_j(1+d_j)$ and the covering count at depth $n$ is at most $O(n+1)$, uniformly in the family. The sum in (2) is $o(n)$ by dividing by $n$ and using summability of the lengths with bounded $B_j$. More generally the family with
$$
 |a_i|\le 2^{-i^{1/p}},\qquad p\ge1
$$
works whenever $\sum_{d_j\le n} B_j\ell_j(1+d_j)^p=o(n)$, by the analogous count $O((n+1)^p)$.

For any of the translation sets $X=X_E(K)$ supplied by the theorem, $X+X$ has positive length and $X+X+X$ contains an interval. Indeed the convolution square of the passing probability has square-integrable Fourier transform and the cube has integrable Fourier transform by (1). Plancherel and inversion give the asserted conclusions. This remains true for each allowed $K$ chosen after the realization.

The estimates depend on the conditional density budget and the uniform covering hypothesis. They do not apply to arbitrary deterministic hosts of positive measure.
