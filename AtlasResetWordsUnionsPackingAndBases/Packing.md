# Bipartite packing by centered row correlations

**Theorem.** Fix $0<c<1/6$. Let $H,F$ be simple graphs of order $n$, with $H$ bipartite. Write $d,D$ for positive integer bounds on their respective maximum degrees and $m=\min(d,D)$. For sufficiently large $n$ they pack if

$$
m\ge(\log n)^2,\qquad dD\le cn\log m.
$$

Logs are natural. Packing means a bijection sending edges of $H$ to nonedges of $F$. In fact almost every injection of the smaller part extends. The two-stage placement follows Allen, Böttcher, Skokan and Sudakov, *Breaking the Bollobás-Eldridge-Catlin Barrier for Bipartite Graphs*, arXiv:2607.17808. We control Hall obstructions by a second moment of positive correlations.

Write $X,Y$ for the parts with $|Y|\ge n/2$. Retain the placement of $X$ under a uniform bijection $\pi$. On $Y\times V(F)$ put

$$
B_{iv}=\mathbf1\{\pi(N_H(i))\cap N_F(v)=\varnothing\},
\quad P=\mathbf E B,\quad C=B-P.
$$

Choose $c<a<1/6$, put $p=m^{-a}$ and $\lambda=dD/n$. Since $\max(d,D)/n\le c(\log m)/m=o(1)$, sampling without replacement gives

$$
P_{iv}\ge\prod_{j=0}^{d-1}(1-D/(n-j))
\ge\exp(-dD/(n-d-D))\ge p.
$$

A statistic of the images of $k$ specified points changing by at most $b$ under a transposition of images has variance at most $kb^2$ and lower tail at deviation $t$ at most $\exp(-t^2/(2kb^2))$ for positive parameters. Reveal those images successively. A transposition couples completions for any two next images, so the conditional expectation martingale has increments bounded by $b$. Use orthogonality of increments and Azuma's inequality.

## Minimum degrees

Full row sums have expectation at least $pn$ and parameters $(d,2D)$. Column sums have expectation at least $pn/2$ and parameters $(D,2d)$ by exposing inverse images of the forbidden neighbors. With probability tending to one all rows have at least $3pn/4$ ones and columns at least $pn/4$. Indeed the exponents for deviations $pn/4$ are at least a constant times $p^2m/(\log m)^2$, which dominates $\log n$ since $m\ge(\log n)^2$.

For each row separately condition only on the images of its neighbors. If its full sum meets the bound, at least $3pn/4-d\ge pn/2$ ones remain outside those images. The set $\pi(Y)$ is a uniform sample of size $|Y|$ from this remaining population. Its expected count is at least $pn/4$. Exposure with $b=1$ gives probability $\exp(-\Omega(p^2 n))$ or less for a count below $pn/8$. A union bound gives minimum degree at least $\alpha n$ on both sides of $B[Y,\pi(Y)]$, where $\alpha=p/8$.

## Excluding Hall obstructions

Set $r_{ij}=|N_H(i)\cap N_H(j)|$ and $Z_{ij}=\sum_v C_{iv}C_{jv}$. Conditional on $B_{iv}=1$, the common positions already avoid $N_F(v)$. The other positions of row $j$ sample from a population reduced by removing favorable points only. Their avoidance probability is at most that for the same number of draws from the original population. Adding the omitted $r_{ij}$ draws to this latter sample reduces avoidance by at most $r_{ij}D/n$ by a union bound. Thus $\mathbf E Z_{ij}\le r_{ij}D$.

A transposition changes at most $2D$ entries per row, each by at most one. Since $|C_{iv}|\le1$, the exposure parameters for $Z_{ij}$ are $(2d,4D)$. With $z_+=\max(z,0)$,

$$
\mathbf E (Z_{ij})_+^2\le 2(\mathbf E Z_{ij})_+^2+2\operatorname{Var}Z_{ij}
\le 2r_{ij}^2D^2+64dD^2.
$$

Counting common neighbors with multiplicities gives $\sum_{i,j}r_{ij}\le nd^2$, and $r_{ij}\le d$. Consequently

$$
n^{-4}\mathbf E\sum_{i,j}(Z_{ij})_+^2
\le 2\lambda^2 d/n+64\lambda^2/d
=O((\log m)^3/m)=o(p^6).
$$

If Hall fails take $U\subseteq Y$ with fewer than $|U|$ neighbors in the restricted matrix and $W=\pi(Y)\setminus N(U)$. Both sets are nonempty. Minimum degree forces both sizes to exceed or equal $\alpha n$, and the larger exceeds $n/4$ since their sum exceeds $|Y|$. As $B[U,W]$ vanishes,

$$
\sum_{i,j\in U} Z_{ij}
=\sum_v\left(\sum_{i\in U}C_{iv}\right)^2
\ge |W|p^2|U|^2.
$$

Cauchy-Schwarz gives $\sum_{i,j}(Z_{ij})_+^2\ge |W|^2p^4|U|^2\ge \alpha^2p^4n^4/16$. Markov's inequality excludes this with probability tending to one. Hall's theorem completes the placement.

## Consequence

For fixed $0<\varepsilon<1$, sufficiently large $n$ and integer $2e^{1000}\le d\le n^{1-\varepsilon}$, every graph of minimum degree at least

$$
(1-\varepsilon(\log d)/(500d))n
$$

contains every bipartite graph of order $n$ and maximum degree at most $d$. For $d\le(\log n)^2$ use Theorem 1 of the cited paper. Otherwise take $F$ to be the complement and $D=\lfloor\varepsilon n(\log d)/(500d)\rfloor$. Eventually $D\ge(\log n)^2$ and $\log m\ge(\varepsilon/2)\log d$. Apply the theorem with $c=1/8$.
