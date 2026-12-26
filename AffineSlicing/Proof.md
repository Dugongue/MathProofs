# Removing all affine copies by slicing the set of slopes

This note gives a sufficient condition for the Erdős similarity conjecture for a given pattern. It tests intersections of the surviving slopes with a second compact set at a family of magnifications. Both the second set and the family of magnifications can have Lebesgue measure zero. The estimates use a sequence of scales with no lower bound on the ratios. In particular the slicing argument works even for a target of Hausdorff dimension zero.

The method combines the Fourier projection approach to [sections and intersections](https://arxiv.org/abs/2310.07538) with random holes for the similarity problem. Compare [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734) on exceptional parameters. We first give the geometric statement separately.

## 1. A slicing theorem at prescribed resolutions

Let $r_n$ be dyadic lengths decreasing strictly to zero, $n\ge1$, with $r_1\le 1/2$. For a compactly supported probability $\lambda$ on the line write
$$
 M_\lambda(r)=\sup_x\lambda([x,x+r]).
$$
Let $\mu,\nu$ be compactly supported probabilities with
$$
 M_\mu(r_n)+M_\nu(r_n)\le C 2^n r_n. \tag{1}
$$
Write $P=\operatorname{supp}\mu$. Let $h$ be the continuous gauge obtained by linear interpolation of $h(r_n)=2^{-3n}$ with $h(0)=0$ and constant beyond $r_1$. Use ordinary Hausdorff measure with costs $h(\operatorname{diam} U)$.

**Theorem 1.** Suppose a compact set $S$ carries a probability $\sigma$ with
$$
 M_\sigma(r_n)\le C 2^{-12n}. \tag{2}
$$
For $\nu$-almost every $c$, a set of $x$ of positive Lebesgue measure satisfies
$$
 \mathcal H^h\{s\in S:x-cs\in P\}>0 .
 \tag{3}
$$

In fact the measure in (3) is infinite, even when restricted to a suitable compact subset of the slice for each such $x$. Condition (1) is compatible with both supports null. In a binary expansion fix digit number $\log_2(1/r_n)$ to zero for each $n$, leaving all others independent and fair. The compact range has measure zero, and each dyadic interval at level $r_n$ has mass at most $2^n r_n$ when infinitely many digits are free. Any closed interval of the same length is covered by at most three such closed intervals. If necessary for this example choose $r_n$ with at least one free position between successive specified digits. One may translate either support away from zero.

### Estimates for projections

Use the Fourier convention $\widehat\lambda(u)=\int e^{-2\pi ius}\,d\lambda(s)$. For a positive measure $\lambda$ of finite mass and any $T>0$,
$$
 \int_{-T}^T |\widehat\lambda(u)|^2\,du
 \lesssim T\|\lambda\| M_\lambda(1/T), \tag{4}
$$
where $\|\lambda\|$ is total mass and the interval formula also defines $M$ for finite measures. Majorize the cutoff by a constant times a Gaussian at scale $T$. Fourier transformation gives a kernel bounded by $C T e^{-\pi T^2(s-t)^2}$, whose integral in one variable satisfies the estimate by summing intervals of length $1/T$.

For $T=|\xi|\ge1$ and $0\le\lambda\le\sigma$, we also have
$$
 \int |\widehat\lambda(c\xi)|^2\,d\nu(c)
 \lesssim T M_\nu(1/T)\|\lambda\| M_\sigma(1/T). \tag{5}
$$
Constants can depend on the fixed supports. To see this, choose a smooth compactly supported function identically one on $S$. Convolution with its Fourier transform reproduces $\widehat\lambda$, so Cauchy–Schwarz gives
$$
 |\widehat\lambda(v)|^2
 \lesssim \int (1+|u-v|)^{-4} |\widehat\lambda(u)|^2\,du .
$$
Averaging the kernel over $v=c\xi$ bounds it uniformly by a constant times $M_\nu(1/T)$, by splitting into unit intervals of $v$. For $|u|>2T(1+\max_{\operatorname{supp}\nu}|c|)$ this improves to $O(M_\nu(1/T)(1+|u|)^{-2})$, by retaining two powers for the same sum. Use (4) on the central interval and its successive dyadic enlargements. Their bounds grow at most linearly in the enlargement factor, proving (5).

Let $\mathcal D_n$ be the half-open dyadic partition at length $r_n$ and $\sigma_I=\sigma|_I$. Push $\mu\times\sigma_I$ forward by $(p,s)\mapsto p+cs$. We claim that the resulting measures have densities $F_{I,c}$ for almost every $c$ under $\nu$, with
$$
 \int\sum_{I\in\mathcal D_n}\|F_{I,c}\|_2^2\,d\nu(c)\lesssim 2^{-10n}. \tag{6}
$$
By Plancherel it suffices to estimate the integrated squares of $\widehat\mu(\xi)\widehat{\sigma_I}(c\xi)$. For $|\xi|\le1/r_n$, the sum of the squared second factors is at most $\sum_I\sigma(I)^2\lesssim2^{-12n}$. The integral of the first square is $O(2^n)$ by (4) and (1).

On $1/r_m<|\xi|\le1/r_{m+1}$ for $m\ge n$, (5) bounds the integrated sum of the second squares by $O(2^{m+1}2^{-12m})$. Indeed $M_\sigma(1/T)\le M_\sigma(r_m)$, and an interval of length $1/T$ is covered by at most $2/(Tr_{m+1})$ intervals of length $r_{m+1}$. This gives $T M_\nu(1/T)\lesssim2^{m+1}$. The integral of the first square over the entire range is $O(2^{m+1})$. Summing proves (6). Using whole ranges here avoids a factor depending on $\log(r_m/r_{m+1})$.

### Sections

Fix $c$ for which the densities exist and
$$
 \sum_n 2^{8n}\sum_I\|F_{I,c}\|_2^2<\infty .
$$
This holds almost surely by (6). The full projection has a probability density $F_c=\sum_I F_{I,c}$ at each level. For almost every $x$ with $F_c(x)>0$, the masses $F_{I,c}(x)$ are nonnegative, add under refinement, and vanish unless $x\in P+c(S\cap\overline I)$. These facts follow simultaneously from countably many density identities and compact support. Moreover
$$
 \max_{I\in\mathcal D_n} F_{I,c}(x)\le C_{x,c}2^{-4n}
$$
by integration of the preceding series.

Split the mass $F_c(x)$ down the tree according to these weights and map each path to the point in its nested closed intervals. This defines a finite measure, for instance by choosing successive children in proportion to their masses. Almost surely every visited node has positive weight. Compactness gives a point of $S$ with $x-cs\in P$ on each such path. An interval of length at most $r_n$ therefore receives at most $3C_{x,c}2^{-4n}$ by counting the closures it can meet. For lengths between $r_{n+1}$ and $r_n$ this is $O_{x,c}(2^{-n})$ times the gauge. Covering shows that every subset of finite $\mathcal H^h$ measure has zero outer measure for this path measure. Thus the compact slice is not even sigma-finite for $\mathcal H^h$. The set where $F_c>0$ has positive length, as required. $\square$

## 2. Application to all dilations

Let $A$ be a bounded infinite real set and fix distinct $a_i\in A$. Define
$$
 d_n=\min_{1\le i<j\le(n+1)^4}|a_i-a_j|,
 \qquad r_n\le 2^{-n} \min(1,d_n)
$$
with the $r_n$ strictly decreasing dyadic lengths as above. Let $E$ be any compact set of positive length. Put
$$
 D=\{s\ne0:\exists y,\ y+sA\subset E\}.
$$

**Theorem 2.** Suppose $D$ is covered by countably many compact sets $S$. For each piece choose its own probabilities $\mu,\nu$ satisfying (1). Suppose that for $\nu$-almost every $c$ and almost every $x$ the slice in (3) has **sigma-finite** $\mathcal H^h$ measure. Then for every $\epsilon>0$ a compact subset of $E$ of length greater than $|E|-\epsilon$ contains no translate of any nonzero dilate of $A$.

For example one may test $D$ on each compact band away from zero. Those portions are compact, since one point of $A$ bounds the possible translations there. The test uses intersections with $(x-P)/c$ for almost every shift, with a possibly singular distribution of magnifications. A section bound at only one fixed magnification, even for **every** translation, does not provide (1) for the distribution of magnifications. We do not establish the hypothesis for every pattern.

**Proof.** By Theorem 1 and its proof no piece carries a probability satisfying (2) with any finite constant. We show that each piece can be handled with arbitrarily small loss. First intersect with a compact band $1/b\le |s|\le b$, $b\ge2$ an integer, retaining the name $S$. This only decreases the slices.

For every starting level $N$, there is a finite cover of $S$ by closed dyadic intervals at lengths $r_n$, $n\ge N$, with total cost below one, assigning cost $2^{-12n}$ per interval. Indeed, use the finite-branching tree of intervals meeting $S$, beginning with level $N$, assigning each node that capacity. If no such cover exists, each finite truncation admits a unit flow from an auxiliary root to the last level. To see this compute the maximum flow through each node as the lesser of its capacity and the sum of child values, starting at the leaves with their capacities. This also computes the minimum cost of a cut, and every such cut covers $S$. A diagonal limit gives a unit flow to infinity. As before, its path distribution gives mass at most $3\cdot 2^{-12n}$ to intervals of length $r_n$ for $n\ge N$, contradicting the absence of (2) after adjusting the constant at earlier levels. Use the usual dyadic parent relation even at common endpoints.

Replace $A$ by $A-a_1$ and all $a_i$ by $a_i-a_1$, leaving the distances and the set of slopes unchanged. Thus every translation parameter $y$ of a contained copy belongs to $E$.

Take independent deletions for the finitely many levels in such a cover. At level $n$ mark cells of the half-open grid of mesh $r_n$ independently with probability $n^{-2}$, using only cells meeting a fixed bounded interval containing all $y+s a_i$ with $y\in E$ and $|s|\le b$. Remove the open concentric enlargements by the factor $4+4\sup_{a\in A}|a|$. The expected length cost is $O_{A,E,b}(\sum_{n\ge N} n^{-2})$.

For a fixed $y\in E$ and one cover interval at level $n$, choose a representative $s$ in its intersection with $S$. The first $(n+1)^4$ probe points have distances at least $d_n/b>r_n$ for $N$ large. If any corresponding cell is marked, the enlargement also contains the same probe for every slope of the interval, by the displacement bound $r_n\sup_{a\in A}|a|$. The probability that any copy survives at this $y$ in this interval is thus at most
$$
 (1-n^{-2})^{(n+1)^4}\le e^{-n^2}.
$$
There are at most $2^{12n}$ intervals at level $n$. Delete also the points $y\in E$ admitting any remaining copy with slope in $S$. These points form a compact set by projection from $E\times S$ since the survival conditions are closed. By integration the additional expected cost is at most $|E|\sum_{n\ge N}2^{12n}e^{-n^2}$. Both costs tend to zero. Choose a realization within budget, divide the budget summably over the countably many pieces and bands, and take a compact subset of the remainder by inner regularity. This proves the assertion. $\square$
