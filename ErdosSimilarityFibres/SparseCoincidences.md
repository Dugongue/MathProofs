# Sparse coincidences between scale fibres

The distinction between global and local scale information matters when a sparse block occurs at very different resolutions for different base points. The [countable-piece argument of theopavlove, note 2496164](https://lefttosolve.com/p/Erdos120.erdos_120.R1.H2) uses small dilations and Baire category to treat a global exceptional set covered by countably many compact pieces with separate lower box bounds. The [complementary digit tracks and implantation, notes 2494994 and 2495003](https://lefttosolve.com/p/Erdos120.erdos_120.R2.H2) explain why testing one fixed number of offsets on the entire union may fail, even for dimension-zero added sets. Here we allow the schedules of the sparse blocks to vary measurably with the base. Each individual resolution can help a proportion of bases tending to zero.

## A test on tuples

Let $A$ be bounded and infinite, $a\in\overline A$, $U=A-a$, and $E\subset[0,1]$ compact of positive measure. For $y\in E$ and a compact band $I$ away from zero put
$$
 S_y(I)=\{t\in I:y+tU\subset E\}.
$$
Let $\nu$ denote normalized Lebesgue measure on $E$. Fix an integer $m\ge2$.

**Theorem.** Suppose a positive $\nu^m$ measure of tuples $(y_1,\ldots,y_m)$ has the following property. For every $k\ge2$, setting $I_k=\{t:1/k\le |t|\le k\}$,
$$
 \mathcal H^{m-1}\big(S_{y_1}(I_k)\times\cdots\times S_{y_m}(I_k)\big)=0 .
$$
Then $A$ is not measure universal. It suffices to have a measurable positive-measure family of tuples satisfying the displayed condition. In particular for each such tuple and each $k$ it suffices that
$$
 \liminf_{r\downarrow0}r^{m-1}\prod_{i=1}^m N_r(S_{y_i}(I_k))=0,
$$
where $N_r$ is the minimum number of closed intervals of length $r$ needed for a cover, with $N_r(\varnothing)=0$. The good resolutions may depend on the *whole tuple*. The factors can contribute unequal savings.

**Proof.** As in [the fixed-base power argument](FibrePowers.md), if $A$ were universal then for any compact $B$ almost every $b\in B$ would support $b+tU\subset B$ for some $t\ne0$. Otherwise take a positive-measure compact subset of the unsupported bases and apply universality there, using $0\in\overline U$. Supported bases form a countable union of compact sets by band restrictions.

Fix $s_i\in[1,2]$. Put $z_1=0$, take arbitrary offsets $z_2,\ldots,z_m$ and apply this fact to
$$
 B=\bigcap_i (E-z_i)/s_i.
$$
By Fubini and the invertible change $y_i=z_i+s_i b$, for $\nu^m$ almost every tuple there exists a common $t\ne0$ with $y_i+s_i tU\subset E$ for all $i$. Indeed the exceptional set of $b$ is null for each choice of offsets. Existence with $t$ in one compact band is closed by compactness, so Fubini also applies to the slopes. For almost every tuple this assertion holds for almost every slope vector.

For an indicated good tuple the vector $(s_i t)_i$ belongs to the displayed product for some $k$. The image of that product under the Lipschitz map
$$
 (w_i)_i\longmapsto (w_i/w_1)_{i=2}^m
$$
has zero $(m-1)$-dimensional Lebesgue measure. Taking the countable union and fixing $s_1$ gives almost no possible $(s_2,\ldots,s_m)$, a contradiction. The covering criterion follows by taking products of interval covers of side $r$. $\square$

The same proof works directly when the set of ratios in this argument has zero $(m-1)$-dimensional measure. The Hausdorff condition also allows countable covers of each product with separately chosen resolutions for each piece.

## A second moment test with vanishing base proportions

Take $r_n\to0$, $0<d<1-1/m$, and measurable $Y_n\subset E$ on which
$$
 N_{r_n}(S_y(I_n))\le r_n^{-d}.
$$
The bands $I_n$ need only exhaust the nonzero scales increasingly. One may use the full set satisfying the inequality by the Borel tests in [the fibre argument](FibrePowers.md). Set $p_n=\nu(Y_n)$.

**Corollary.** If for some $c>0$ and arbitrarily late finite blocks of indices there are weights $w_n\ge0$ on the block such that
$$
 \left(\sum_n w_n p_n^m\right)^2
 \ge c\sum_{n,l} w_n w_l\,\nu(Y_n\cap Y_l)^m>0,
$$
then $A$ is not measure universal. In particular this holds if
$$
 \sum_n p_n^m=\infty,\qquad
 \nu(Y_n\cap Y_l)\le C p_n p_l \quad(n\ne l)
$$
for some fixed $C$.

Indeed apply Cauchy–Schwarz to $\sum_n w_n 1_{Y_n^m}$ on the product space. The union on each such block has measure at least $c$, so the limsup has measure at least $c$ by continuity from above on the unions of tails. On the limsup the covering cost in the theorem is bounded on a subsequence by $r_n^{m-1-md}\to0$ for each fixed band. In the particular case, take unit weights on any late block with $\sum p_n^m\ge1$ and use $c=(1+C^m)^{-1}$.

## An example separating the tests on compact relations

This example illustrates the tests for general compact parameter relations. We do not assert that the relation is the full copy relation of any host.

Let $Y\subset[0,1]$ be a positive-measure Cantor set built by removing a central open fraction $2^{-j-1}$ from each retained interval at stage $j\ge1$. The two equal-length children give independent fair binary digits under normalized Lebesgue measure on $Y$, since every level-$j$ interval contains the same measure of $Y$. Use disjoint successive groups of
$$
 q_n=\lceil (\log_2 n)/m\rceil
$$
digits, $n\ge2$. Let $Y_n$ be the event that all the digits in the group are zero. These events are clopen in $Y$, independent, and have probabilities between $n^{-1/m}/2$ and $n^{-1/m}$.

Put $M_j=2^{j^2}$. For each $y\in Y$, let $T_y\subset[1,2]$ consist of the numbers
$$
 1+\sum_{\ell\ge1} e_\ell 2^{-\ell},\qquad e_\ell\in\{0,1\},
$$
where the digits at positions $M_{n-1}<\ell\le M_n$ must be zero if $y\in Y_n$, and all other digits are unrestricted. This is a compact relation by projection of the closed constraints in the product with binary sequence space. The union of the fibres is the entire band, since some bases avoid every $Y_n$.

On $Y_n$ the fibre is covered by $2^{M_{n-1}}$ intervals of length $2^{-M_n}$. Since $M_{n-1}/M_n\to0$, the second moment test applies for any $0<d<1-1/m$ after discarding initial indices. In fact almost every tuple sees infinitely many simultaneous erasures by independence.

Yet at every deterministic resolution $r\to0$ the proportion of bases with $N_r(T_y)\le r^{-d}$ tends to zero for every fixed $d<1$. Write $L=\lfloor\log_2(1/r)\rfloor$ and take $n$ with $M_{n-1}<L\le M_n$. Outside $Y_{n-1}\cup Y_n$ all positions from $M_{n-2}+1$ to $L$ are free. Fix the other digits and truncate with zeros. These choices give $2^{L-M_{n-2}}$ points at separation at least $2^{-L}\ge r$, so the covering number is at least half this large. As $M_{n-2}/L\to0$, the assertion follows.

For any countable list of prescribed sequences of resolutions tending to zero, almost every fibre has upper exponent one along *each* sequence, even on every nonempty relatively open part. Indeed along a subsequence of each prescribed sequence choose the probabilities of $Y_{n-1}\cup Y_n$ summably small. Almost surely the same free positions are then available eventually, by the first Borel–Cantelli lemma. A nonempty relatively open part contains the image of an allowed binary cylinder by continuity, and fixing a finite prefix leaves the late free positions unaffected. This explains the additional information supplied by random tuples compared with uniform upper exponents along prescribed sequences.
