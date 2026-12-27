# Two unbranched level curves of infinite length

**Theorem.** There exists a bounded analytic function on the unit disc for which $1$ is a regular value of the modulus and two distinct components of $\{|f|=1\}$ are simple arcs of infinite Euclidean length. Both arcs join the same two distinct boundary points.

This answers Problem 5.70 of Hayman and Lingham, *Research Problems in Function Theory* (arXiv:1809.07200). The motivating example of Barth and Clunie (1982, DOI 10.1090/S0002-9939-1982-0660605-9) has branching. A public research announcement by *Solved conjectures* (27 December 2026, issue 3404) had already proposed an affirmative answer with both ends tending to a single point and described the strategy of oscillatory boundary data and zeros near the boundary. We give a proof with distinct endpoints.

## 1. Local construction

Write $P$ for Poisson extension to the upper half-plane, with kernel
$P_y(v)=y/(\pi(v^2+y^2))$. Use the disjoint open intervals
$J=(2^{-j-1},2^{-j})$, $j\ge1$, and their reflections, as well as the two intervals $(1/2,1)$ and $(-1,-1/2)$. Write $\ell=|J|$ and let $I$ be its open concentric half. We construct on each $J$ a nonnegative bounded function $p_J$, zero elsewhere, and use the local harmonic model
$$
 H=P[p_J-\mathbf1_J].
$$

Set $M=1/\ell$, $\eta=10^{-5}$, $\rho=1.001$,
$B_k=\rho^{k-M}$ for $0\le k\le M$ and
$A_k=B_k-B_{k-1}=B_{k-1}/1000$ for $1\le k\le M$.
Thus $\sum A_k=1-B_0$ and $\sum\sqrt{A_k}<70$ by geometric summation.
At stage $k$, divide $J$ into equal cells of length $d_k$, freely chosen arbitrarily small by increasing the number of cells. On the central interval of relative width $w_k=\eta\sqrt{A_k}$ in every cell put density $1/w_k$ and put zero elsewhere, obtaining $Q_k$. Define
$$
 p_J=\sum_{k=1}^M A_k Q_k,\qquad
 H_k=P\left[-B_0\mathbf1_J+\sum_{i=1}^k A_i(Q_i-\mathbf1_J)\right].
$$
Then $H_M=H$ and $0\le p_J\le 70/\eta$, even where pulses overlap.

We record two estimates for a grid $Q$ with mesh $d$ and width fraction $w\le\eta$.

* Replacing $\mathbf1_J$ by $Q$ changes its integral against a differentiable function $\phi$ by at most $\ell d\sup_J|\phi'|$, by equal cell masses. In particular $P[Q-\mathbf1_J]\to0$ uniformly on each compact subset of the half-plane.
* $P[Q] (x+iy)\le100$ if $y\ge d$ or if $x$ is a cell endpoint. Indeed for $y\ge d$, the kernel varies by a factor at most four on each cell, so comparison to Lebesgue measure suffices. For $y<d$ at an endpoint, the successive supports on each side are at distance at least $(m+1/3)d$, $m\ge0$, and summing $2dy/(\pi (m+1/3)^2d^2)$ gives the bound. At a cell center $x$ and $\eta d\le y\le2\eta d$, the central pulse alone gives $P[Q] (x+iy)\ge 1/(3\pi\eta)$, since its distance horizontally is at most $\eta d/2$.

Fix $T=10^8$. We choose the grids so that at every stage $k$ at least $\ell/(4d_k)$ cells contained in $I$ supply the following tests for the **final** model $H$.

1. The vertical segment above the center at heights $[\eta d_k,2\eta d_k]$ satisfies $H>(2T+100/\ell)y$.
2. Above the left endpoint the corresponding segment is strictly negative for $H$, and is joined to height $1$ by a compact strictly negative path in $I\times(0,1]$.

We take $d_{k+1}<d_k/4$, so the height bands are disjoint. All these demands persist under subsequent sufficiently fine grids because they are strict inequalities on finitely many compact sets.

Here are details of the induction providing the tests. For $H_{k-1}$ maintain a finite union of disjoint open intervals in $I$ where the boundary density is locally constant $-B_{k-1}$ and each point has a vertical segment starting at the real axis, strictly negative above it and connected by a negative path to height $1$ within $I\times(0,1]$. Initially take $I$ itself, since $H_0<0$. At each stage allow loss of at most $\ell/(10M)+w_k\ell$ in total length. Thus the retained length always exceeds $\ell/3$.

Trim to finitely many closed subintervals of positive length with loss less than $\ell/(20M)$. On each, there is a common strip $0<y\le h<1$ in which
$$
 -1.1 B_{k-1}<H_{k-1}<-0.9B_{k-1},
$$
by continuous extension. Its top edge connects to height $1$ by a compact negative path, using one accessible point and its vertical segment, decreasing $h$ if necessary. Preserve these paths and all prior tests by fine mesh. Take all whole grid cells contained in the trimmed intervals, losing less than $\ell/(20M)$ by making $d_k<h$ small. They have total length at least $\ell/4$. The strip remains negative for $H_k$ at heights $\ge d_k$ and above every cell endpoint throughout the strip by the estimate $100A_k$. This gives the negative tests. At centers in the indicated band we have
$$
 H_k\ge -1.1 B_{k-1}+A_k(1/(3\pi\eta)-1)>B_{k-1}.
$$
Reducing the mesh ensures the positive tests. The open gaps between pulse supports and cell endpoints in these selected cells give the next retained intervals. Each point in a gap connects to an endpoint along a compact real interval on which the new density is locally $-B_k$. By continuity a sufficiently low horizontal segment above that interval lies in the negative set and reaches the negative vertical line at the endpoint. This proves the stated access and length bounds.

## 2. An analytic realization

Define
$$
 g=1+\sum_J p_J .
$$
It satisfies $1\le g\le1+70/\eta$. We shall approximate the negative potential $-2P[\mathbf1_{(-1,1)}]$ by $\log|B|$ for a Blaschke product $B$. For each $J$ divide it into equal cells of length $b_J$, and put one zero at $a=c+i b_J/\pi$ above each cell center $c$. The total sum of imaginary parts is $2/\pi$, so these give a Blaschke product in the half-plane. Write
$$
 U_J(z)=\sum_{a\text{ over }J}\log\left|\frac{z-\bar a}{z-a}\right|
 =\sum_{a\text{ over }J}\frac12\log\left(1+\frac{4y\,\Im a}{|z-a|^2}\right).
$$
Then $\log|B|=-\sum_J U_J$, and as $b_J\to0$, $U_J\to2P[\mathbf1_J]$ uniformly on compact subsets of the half-plane. Indeed, putting $v=b_J/\pi$, each summand there equals $2yv/|z-c|^2+O(v^2)$, and the main terms are midpoint sums.

We specify the additional uniform accuracy needed away from each interval. Choose positive $\epsilon_J$ with $\sum_J\epsilon_J<1$. For $\operatorname{dist}(x,J)\ge\ell/8$ and all $y>0$ require
$$
 |P[p_J-(1-B_0)\mathbf1_J] (z)|
 +|U_J(z)-2P[\mathbf1_J] (z)|<\epsilon_J y. \tag{1}
$$
Here and below $B_0$ is local to its interval. These restrictions can be imposed independently in the preceding choices. After division by $y$, the Poisson kernels and their horizontal derivatives are bounded in this region by constants depending only on $\ell$, so the first term follows by cell mass comparison with sufficiently fine grids. For the second, the individual summand divided by $y$ equals $2v/|z-c|^2+O_\ell(v^2)$ uniformly there. This follows by $\log(1+s)=s+O(s^2)$ for $s\ge0$ and the bounds on $(y-v)/|z-a|^4$ and $y/|z-a|^4$ under horizontal separation. Midpoint comparison now gives (1).

For each $J$ also impose
$$
 |U_J-2P[\mathbf1_J]|<y \tag{2}
$$
on the compact test segments and paths selected for that interval, after the finite local construction. This is possible by compact convergence.

Let $G$ be holomorphic with real part $P[g]$, and for $T<t<2T$ put
$$
 F(z)=B(z)\exp(G(z)+itz),\qquad
 u(z)=\log|F(z)|=P[g] (z)-\sum_J U_J(z)-ty.
$$
This function $F$ is bounded. Choose $t$ a regular value of $(P[g]+\log|B|)/y$ off the zeros of $B$, by Sard's theorem. Thus $\nabla u\ne0$ on $\{u=0\}$. At every height $y\ge1$, $u<0$ by the bound on $g$.

On the imaginary axis and on the tests over $I$, (1) applies to every external interval (all intervals on the axis). Indeed each interval is on one side of zero at distance its own length, and the nearest possible other middle half is separated from it by at least one eighth of its length. The expression for $u$ on the tests for $J$, after using (1) and (2), is therefore
$$
 H +P[\mathbf1_{\mathbb R\setminus(-1,1)}]
 -\sum_{K\ne J}B_0(K)P[\mathbf1_K]-ty+E,\qquad |E|\le2y .
$$
The exterior positive term is at most $10y$ for $x$ in any middle half, as $|x|\le7/8$. The absolute size of the negative sum is at most $P[\mathbf1_{\mathbb R\setminus J}]\le 8y/(\pi\ell)$ there. Consequently all the positive and negative tests hold for $u$ with the required signs. On the imaginary axis the same formula, omitting $H$ and including every interval in the negative sum, gives $u<0$.

## 3. Identifying the curves and measuring their length

Let $N$ be the component of $\{|F|<1\}$ containing the imaginary axis and the region $y\ge1$. At every finite nonzero point of the real line there is a neighborhood in which $u>0$ inside the half-plane. Indeed $P[g]\ge1$ and $\sum U_J\to0$ locally uniformly there as $y\downarrow0$. For the latter assertion, there are only finitely many zeros over intervals near such a point, while for the remaining zeros at fixed positive horizontal separation the logarithm formula bounds the sum by a constant times $y\sum_a\Im a$.

The relative boundary of $N$ consists of whole connected components of the regular level. In fact, membership in this boundary is relatively closed and locally open on the level by the local two-sided description at a regular point. Each such component is a circle or a properly embedded line, since it is a closed connected smooth one-manifold in the half-plane. Each end of a line converges in the sphere to $0$ or $\infty$, as its cluster set is connected, is disjoint from the half-plane by properness, and avoids all other boundary points by the collar just proved.

No boundary component can be a circle or a line with both ends at one point. In either case its closure is a Jordan curve. The side enclosed away from the real boundary lies in the half-plane and has at most one exceptional boundary point. On this side $|F|\le1$ by the maximum principle for bounded analytic functions, ignoring the possible exceptional point. Explicitly, in disc coordinates at an exceptional point $\xi$ apply the maximum principle to
$$
 f(z)\left((1-\bar\xi z)/2\right)^\delta
$$
where $f$ is $F$ in disc coordinates, and then let $\delta\downarrow0$. Strict inequality follows inside, so the enclosed side must be $N$ by regularity and separation. This is impossible since $N$ accumulates at both $0$ and $\infty$.

Hence every such component joins $0$ to $\infty$ and lies entirely to one side of the imaginary axis. On each side at most one can bound $N$. Indeed a simple arc from $0$ to $\infty$ separates the half-plane into two regions adjacent to the respective real half-axes, by the Jordan curve theorem. For two disjoint arcs on the right the one closer to the imaginary axis separates that axis from the other arc. To see the ordering, if the second arc lies in the left region of the first, then the right region of the first is connected, disjoint from the second, and adjacent to the positive real axis, hence lies in the right region of the second. The first arc itself then lies in that right region by disjointness. The left side is identical by reflection.

In every selected cell and at every height of its test band the horizontal segment from the left endpoint to the center starts in $N$ by the negative path and ends outside $\overline N$ by positivity. Thus it meets $\partial N$. This establishes existence on each side, and the portion of the unique corresponding curve in each such half-cell rectangle has length at least $\eta d_k$ by projection onto the vertical axis. The rectangles are disjoint across cells, stages and intervals. The contribution per interval is at least
$$
 \sum_{k=1}^M\frac{\ell}{4d_k}\,\eta d_k=\eta/4.
$$
Infinitely many intervals occur on each side. All rectangles lie in $|x|\le1$, $0<y\le1$, where the derivative of $(z-i)/(z+i)$ is bounded away from zero in modulus. Transferring to the unit disc preserves both infinite lengths and proves the theorem.

This is a written mathematical proof without formal verification or a claim of priority.
