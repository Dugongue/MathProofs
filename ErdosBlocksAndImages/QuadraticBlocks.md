# Simultaneous retention with a squared logarithm

All conclusions of [Almost all rows in every prescribed block](EveryBlock.md) hold assuming only
$$
              \sigma_j\log(j+2)\longrightarrow0,\qquad
              \sigma_j=\left(\sum_i w_{j,i}^2\right)^{1/2}.
$$
In particular $|B_j|/\log^2(j+2)\to\infty$ suffices for unweighted blocks. As there, the positive pattern satisfies $a_{i+1}\le q a_i$ for some fixed $0<q<1$, the weights are prescribed finitely supported probability vectors, and the host $E$ is any measurable set of positive finite length.

We use the two-parameter square function of [A cubic logarithm](CubicBlocks.md), but majorize the **missing** observations by a new function chosen once in the spatial variable. The following minimax lemma converts a square integral bound into a pointwise square bound.

## 1. A majorant from arbitrary test measures

For each member $j$ of a countable list take a family of integrable kernels $K$ with specified bounded nondegenerate intervals $I_K$ supporting them. Each kernel has mean zero. Define
$$
            B_j f(y)=\sup_{K: \ y\in I_K}\left|\int K f\right|
$$
with empty supremum zero, taking closed intervals. Suppose these suprema are measurable and
$$
                     \int\sum_j (B_j f)^2\le C_0\int |f|^2. \tag{1}
$$
Then for any measurable $H$ of finite positive length there exists a measurable $g$ with
$$
  1_H\le g\le1,\qquad \int g\le C|H|,\qquad
              \sup_y\sum_j(B_jg(y))^2\le C C_0 . \tag{2}
$$
For the argument it also suffices to have (1) for all finite choices of kernels.

Let $\nu$ be any finitely supported probability on the line. Take $O$ the union of open intervals $I$ with $\nu(I)>|I|/|H|$, of length at most $3|H|$ by the disjoint interval covering argument applied to compact subsets. Put $g_\nu=1_{H\cup O}$. Whenever a kernel has nonzero pairing with $g_\nu$, its interval contains a point outside $O$. Consequently $\nu(3I_K)\le3|I_K|/|H|$ by considering slightly larger open intervals. For any finite set of kernels in a given family with pairings above $s>0$ in modulus, take a maximal disjoint selection in decreasing order of length. Their triples cover the union, and every point of each selected interval sees a pairing above $s$. Thus
$$
  \nu\{B_jg_\nu>s\}\le 3|H|^{-1}|\{B_jg_\nu>s\}|
$$
for the finite family. Integration and summation give
$$
            \int\sum_j(B_jg_\nu)^2\,d\nu\le12 C_0
$$
for all such finite choices.

Now take any finite list of pointwise requirements that sums of squares of prescribed pairings, at most one kernel from each family and all containing the indicated point, be at most $12 C_0$. On the weak-* compact convex set of $L^\infty$ functions satisfying $1_H\le g\le1$ almost everywhere and $\int g\le4|H|$, these are continuous convex costs. Compactness uses that the integral bound is equivalent to the corresponding bounds over all bounded intervals. If the requirements cannot hold together, strict separation in finite dimensions of the upward closure of the joint cost vectors from the target constant vector gives a convex combination of costs always larger than $12 C_0$. The upward closure is closed by compactness and convex by convexity of the costs. Its separating normal has nonnegative entries. Using the same weights on the indicated points for $\nu$ contradicts the preceding estimate with $g_\nu$.

Compactness gives all requirements simultaneously. Taking suprema over the individual kernels and finite sets of families proves (2), with null modifications of $g$ harmless.

## 2. Moving double differences

For $n\in\mathbb Z$ and integer $h\ge0$, use kernels obtained by convolving two normalized Haar sign functions on intervals. Such a function equals the reciprocal length on the first half, its negative on the second half and zero elsewhere. Let the larger interval length $W$ lie in $(2^{-n-1},2^{-n}]$, and let the ratio of smaller to larger length lie in $(2^{-h-1},2^{-h}]$. Use the closed sum interval as $I_K$. Write $B_{n,h}$ for the corresponding supremum.

We claim
$$
           \int\sum_n (B_{n,h} f)^2\le C2^{-h/3}\|f\|_2^2.
           \tag{3}
$$
It suffices to prove this uniformly for finite families. We have
$$
     \|K\|_\infty\le1/W,\quad
     \operatorname{Var}K\le4/W,\quad
     \|K\|_1\le C 2^{-h}.
$$
For the first two use the larger Haar function convolved with an input of unit $L^1$ norm. For the third use the cancellation of the smaller sign function. The convolution vanishes except near the endpoints and midpoint of the larger interval after translation, on a set of length at most three times the smaller length.

Use three nested dyadic grids as in [One dominant row per scale](../ErdosRankCompatibility/Oscillation.md), choosing the shifts for the finite range of scales involved. Some grid cell of depth $n-4$ contains $I_K$, which has length at most $2^{1-n}$. In this grid use averages $E_l$ at depth $l$ and differences $\Delta_l=E_{l+1}-E_l$. Only $l\ge n-4$ contribute to the pairing by mean zero. For these, replace $K$ against $\Delta_l f$ by $K-E_l K$. The difference has supremum at most $2/W$ and $L^1$ norm at most $C\min(2^{-h},2^{n-l})$. Indeed the error of averaging a function of bounded variation is at most the mesh times its variation in $L^1$, by integrating the oscillation over each cell. The support is in an interval containing $y$ of length $O(W)$ whenever $y\in I_K$. Thus Hölder with exponents $3$ and $3/2$ gives
$$
   \left|\int K\Delta_l f\right|
    \le C\,2^{-h/6}2^{(n-l)/6}
                (\mathcal M|\Delta_l f|^{3/2}(y))^{2/3},
$$
using the uncentered interval maximal operator. Take the supremum and sum the three grid bounds. The weights in $l-n$ are summable, and
$$
  \sum_l\int(\mathcal M|\Delta_l f|^{3/2})^{4/3}
          \le C\sum_l\|\Delta_l f\|_2^2\le C\|f\|_2^2
$$
by the $L^{4/3}$ maximal theorem and orthogonality. This proves (3) by the triangle inequality in $\ell^2$.

Apply the majorant lemma to the scaled kernels $2^{h/12}K$ using (3). We obtain a single $g$ satisfying (2) and
$$
       \sup_y\sum_{n,h}2^{h/6}(B_{n,h}g(y))^2\le C.
       \tag{4}
$$
The suprema here can equivalently use a countable dense set of lengths and interval offsets, approximating endpoints from the interior. Indeed for fixed $y$ the offset from the left endpoint is an arbitrary fraction in $[0,1]$ of the sum interval length, and the pairing varies continuously in it and the positive lengths by $L^1$ continuity of the kernels. Measurability follows from this parametrization.

## 3. The improved moment estimate

Fix $r>0$, $b_i=r a_i$, $G_i(x,u)=g(x+b_i u)$ on $\mathbb R\times[0,1]$. Each mixed dyadic difference $\Delta_l^x\Delta_m^uG_i$ has absolute value equal to the pairing of $g$ with a kernel of Section 2, using lengths $2^{-l}$ and $b_i2^{-m}$. The sum interval contains $x+b_i u$. For fixed $e=l-m$, the integer
$$
                  h_{e,i}=\lfloor|e+\log_2 b_i|\rfloor
$$
specifies the ratio class. The larger length halves at each next $m$, so the indices $n$ in (4) are distinct along the diagonal. Hence (4) gives everywhere
$$
           \sum_{m\ge0}|\Delta_{m+e}^x\Delta_m^uG_i|^2
                   \le C\,2^{-h_{e,i}/6}.
$$

By (3) and integrating in $x$ first, the left side has integral at most $C\,2^{-h_{e,i}/3}|H|$. For finite weights $w_i$ let $S$ denote the mixed square function of $\sum_i w_i G_i$. Both pointwise and in $L^2$ we can take the triangle inequality within each diagonal and sum squares across diagonals. The matrix $2^{-h_{e,i}/12}$ has bounded row and column sums depending only on $q$ since the logarithms are separated. Thus for $\sigma=(\sum_i w_i^2)^{1/2}$,
$$
         \|S\|_\infty\le C_q\sigma,\qquad
         \|S\|_2\le C_q \sigma |H|^{1/2}.
$$
Interpolating, then using the reverse dyadic square estimate twice as in [A cubic logarithm](CubicBlocks.md), gives
$$
 \left\|\sum_i w_i\left(G_i(x,u)-\int_0^1G_i(x,v)\,dv\right)\right\|_p
                \le C_q p \sigma |H|^{1/p},\qquad p\ge2.
                \tag{5}
$$
All constants are uniform in $r$. We can take $g=0$ if $|H|=0$, interpreting majorization almost everywhere.

## 4. Localization to a positive measure host

For $0<\delta<1/2$ cover almost all of $E$ by the maximal dyadic intervals $I$ on which $E$ has density above $1-\delta$. They are disjoint, with total length at most $|E|/(1-\delta)$ by dyadic differentiation and finiteness of $|E|$. In each take $H=I\setminus E$ and its majorant $g_I$ as above. For any $\tau>0$ use (5) with $p=4\log(j+2)$ and weights $w_{j,i}$. For all sufficiently large $j$, uniformly in $r,I$, the area on which the absolute centered sum exceeds $\tau$ is at most
$$
                      |H|(j+2)^{-4},
$$
since $C_q p\sigma_j/\tau\le e^{-1}$ eventually.

Fix $r>0$. Borel–Cantelli for a sequence of tolerances tending to zero gives convergence of the centered sum to zero almost everywhere. At a Lebesgue point $x$ of $g_I$, the $u$-averages tend to $g_I(x)$ as $i\to\infty$, hence their weighted sums tend to the same value as $j\to\infty$ since each fixed initial set of indices receives vanishing weight. For interior $x\in I$ all sufficiently late observations lie in $I$ uniformly in $u$, and up to a null set by Fubini each miss inside $I$ is majorized by $g_I$ at the observation. Thus
$$
          \limsup_j\sum_i w_{j,i}1_{E^c}(x+r a_i u)
                   \le g_I(x)
$$
for almost every $(x,u)\in(E\cap I)\times[0,1]$. Integrating and summing over $I$ gives an upper bound $4\delta|E|/(1-\delta)$ on the integral of the limsup over $E\times[0,1]$. Letting $\delta$ decrease to zero and taking positive integer $r$ and reflection gives vanishing missed fraction for almost every $(x,t)\in E\times\mathbb R$.

For the simultaneous version, fix $\varepsilon>0$ and $0<\tau<\varepsilon/4$. Except for bases of total length at most $4\delta|E|/(\tau(1-\delta))$, almost every $x\in E$ belongs to the interior of its interval $I$, is a Lebesgue point and satisfies $g_I(x)<\tau$. For each such $x$, when $r$ is small enough, every observation lies in $I$ and every $u$-average is at most $2\tau$. The additional set of bases where these two bounds fail has length tending to zero by dominated convergence. For all $j\ge J$ with $J$ sufficiently large, any missed fraction exceeding $\varepsilon$ on the remaining bases requires a centered sum exceeding $\tau$ in absolute value, up to null sets. The total exceptional area for these blocks is at most
$$
             \frac{\delta |E|}{1-\delta}\sum_{j\ge J}(j+2)^{-4}.
$$
For the finitely many earlier blocks and any fixed finite list of additional rows the area of any miss tends to zero by $L^1$ translation continuity. Taking $r\downarrow0$, then $J\to\infty$ and $\delta\downarrow0$, proves that simultaneous success in every block, with the additional rows retained exactly, has relative measure tending to one on $E\times[0,r]$. Choosing scales with summable failure areas in normalized coordinates gives the corresponding almost-every-base assertion by Fubini. One may even take tolerances decreasing to zero and finite additional lists growing along this chosen sequence.

This retains asymptotically all the weight. It does not impose zero misses on an entire infinite pattern.

## 5. Adaptive choices from prescribed families

The same conclusions hold uniformly over weights chosen **after** observing $(x,t)$ from prescribed nonempty families $W_j$ of probability vectors, each family supported on a common finite set of indices. We may close each family in that finite-dimensional space. Set
$$
 R_j=\sup_{w\in W_j}\|w\|_2,\qquad
 D_j=\inf_{(T_k)}\sup_{w\in W_j}
                   \sum_{k\ge0}2^k\operatorname{dist}_2(w,T_k),
$$
where $T_0=\{0\}$ and $T_k\subset W_j\cup\{0\}$ has between one and $2^{2^k}$ members. It suffices that
$$
                       R_j\log(j+2)+D_j\longrightarrow0.
                       \tag{6}
$$
For instance suppose $W_j$ consists of the uniform measures on windows of length $m_j$ starting at any of the first $m_j$ positions within a specified stretch of indices. Then $D_j\le C/\sqrt{m_j}$. Indeed for $k\ge1$ choose $2^{2^k}$ evenly spaced starting positions or all positions if fewer. The distance between vectors shifted by $s$ positions is $\sqrt{2s}/m_j$, giving a bound $C 2^{-2^k/2}/\sqrt{m_j}$ at each such step.

Here is the chaining argument. For a fixed interval and scale as in Section 4 let $Z(w)$ denote the linear centered sum in (5), allowing signed weights. Fix $j$ sufficiently large, choose sets realizing a bound $2D_j$ and take nearest approximants $\pi_k w\in T_k$. Let $k_0$ be the least nonnegative integer with $2^{k_0}\ge4\log(j+2)$. For every $v\in T_{k_0}$ compare $Z(v)$ to zero. At levels $k>k_0$ compare $Z(v)$ to $Z(v')$ for every $(v,v')\in T_k\times T_{k-1}$.

Use (5) at $p=5\cdot2^k$ and Markov for each pair, writing $v'=0$ at the starting level. Outside area at most $|H|\exp(-5\cdot2^k)$ per pair,
$$
         |Z(v)-Z(v')|\le C_q 2^k\|v-v'\|_2 .
$$
There are at most $\exp(2\cdot2^k)$ pairs per level, so all comparisons hold outside area at most $C|H|(j+2)^{-4}$. Telescope along the approximants, which converge in finite dimensions. The first comparison costs at most $C_q 2^{k_0} R_j$. By the triangle inequality through $w$, all later comparisons together cost at most $C_q D_j$, uniformly in $w$. Consequently (6) gives exactly the exceptional area control needed for every fixed tolerance in Section 4. The supremum is measurable by continuity in the weights. The weight on any fixed set of $L$ initial indices is at most $\sqrt L R_j$, and any finitely many initial families involve only finitely many rows. These are the only other bounds needed in the localization proof. $\square$

The same argument permits arbitrary probability vectors if each family is compact in $\ell^1$. Indeed (5) extends to these vectors and their differences by truncation and Fatou. On each compact family with zero adjoined, convergence in $\ell^2$ implies convergence in $\ell^1$ by compactness and uniqueness of limits. Hence the telescoping still converges pointwise because $Z$ is continuous in $\ell^1$, and the supremum over a countable dense set suffices. For finitely many early families, truncate at one index beyond which all their tail masses are less than $\varepsilon/4$, possible by compactness. Keeping every row up to that index then suffices for these families.
