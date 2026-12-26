# Sparse binary words and simultaneous recurrence in the slopes of affine copies

Fix a bounded infinite $A\subset\mathbb R$ and a compact set $E\subset[0,1]$. At $a\in\overline A$ use the coordinate $y$ of the image of $a$ as the base. For either sign $\sigma\in\{-1,1\}$ write
$$
 L_y=\{z\in\mathbb R\mid y+\sigma e^z(A-a)\subset E\}.
$$
Thus $z$ is the logarithm of the absolute slope. For a finite set $D$ of positive integers write $w_D(z)$ for the binary digits of the fractional part of $z$ at the positions in $D$, in increasing order. Use the terminating expansion at dyadic rationals. Write $\mathbb T=\mathbb R/\mathbb Z$.

A test consists of the following data, indexed by $n$.

* A finite set $D_n$ of arbitrary positive digit positions, with $k_n=|D_n|\to\infty$.
* A fixed number $l\ge0$ of positive frequencies $\lambda_{in}$ with $\lambda_{1n}\to\infty$ and $\lambda_{i+1,n}/\lambda_{in}\to\infty$ for $1\le i<l$. The conditions are vacuous when $l=0$.

Put $\Phi_n(z)=(\lambda_{in}\sigma e^z\bmod 1)_{i=1}^l$. In contrast to the binary words, these phases are taken on the **actual signed slope**. There is no relation required between the two lists of scales.

## 1. The result

**Theorem.** Prescribe countably many anchors $a$ and countably many tests. For every $\eta>0$ there exist a compact $F\subset E$ with $|E\setminus F|<\eta$ and one subsequence $n_j$ such that the following holds. If
$$
 y+\sigma e^{z_*}(A-a)\subset F,
$$
then for every test, every neighborhood $J$ of $z_*$ and every nonempty open $V\subset\mathbb T^l$,
$$
 \lim_{j\to\infty}
 \frac1{k_{n_j}}\log_2
 \#\{ w_{D_{n_j}}(z)\mid z\in L_y\cap J,\ \Phi_{n_j}(z)\in V\}=1.
 \tag{1}
$$
Use $\log 0=-\infty$. For fixed compact intervals $J_0\subset\operatorname{int} J$ with $z_*\in J_0$, fixed $V$, anchor and test, convergence is uniform over all such copies into $F$. Witnesses to the words lie in the original host $E$ at exactly the same base. The subsequence works for both signs.

In particular take $\lambda_{in}=R_n |a_{in}-a|$ for points $a_{in}\in A$ approaching $a$ on the same side with successive distances of widely different sizes, ordered from smallest to largest, and $R_n$ large enough. Then (1) permits simultaneous open phase conditions on $R_n$ times the displacements of all these points from the common base.

**Removal criterion.** Suppose every copy in $E$ fails the test in the following sense. For that copy there are a listed anchor and test, $J,V$ as above and some $\epsilon>0$ such that the number of words is at most $2^{(1-\epsilon)k_n}$ for all sufficiently large $n$. Then one can remove all copies with arbitrarily small loss of length while retaining compactness. The choice of test, neighborhoods, saving and initial index may vary from copy to copy. This follows immediately from (1). We do not establish the hypothesis for arbitrary patterns.

The logarithmic coordinate and independent affine changes are related to [the power argument for exceptional scales](https://lefttosolve.com/p/Erdos120.erdos_120.R2.H2.R2.H1) and *Tensor powers at a fixed base and removal of thin scale fibres*. See also [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734). Here one can sample a zero-density set of digits, require simultaneous conditions in the original coordinate and synchronize the subsequence across all remaining copies. We give the proof.

## 2. Two finite estimates

**Digit estimate.** Given $0<\epsilon<1$ there are $b,c>0$ and $C<\infty$ such that for every $D$ of size $k$ and every set $W$ of at most $2^{(1-\epsilon)k}$ binary words of length $k$, the following event for uniform $u\in[0,1]$ has probability at most $Ce^{-ck}$:
$$
 \text{some }u'\in\mathbb R\text{ satisfies }
 w_D(u')\in W,\qquad
 \max_{d\in D}\|2^{d-1}(u'-u)\|_{\mathbb T}\le b .
 \tag{2}
$$
Here $\|\cdot\|_{\mathbb T}$ denotes distance to the nearest integer. The estimate is also valid for the outer probability.

Choose $0<\theta<1/2$ so the binary entropy $H_2(\theta)$ is below $\epsilon/2$. The probability that $w_D(u)$ is within Hamming distance $\theta k$ of $W$ is at most $2^{-\epsilon k/2}$, by independence. Indeed $\sum_{i\le\theta k}\binom{k}{i}\le2^{kH_2(\theta)}$ by weighting the sum with the probabilities $\theta^i(1-\theta)^{k-i}$.

A bit at $d$ can change under the perturbation in (2) only if $2^{d-1}u$ is within $b$ modulo one of $0$ or $1/2$. Take $b=2^{-h}$, with $h$ so large that $4b<\theta/4$. Up to null sets this boundary event depends only on the $h$ bits starting at $d$. Partition $D$ into $h$ classes modulo $h$. In each class of size $s$ the boundary events are independent with probability $4b$. If their total count exceeds $\theta k$, some class exceeds $\theta s/2+\theta k/(2h)$. For its count $Z$,
$$
 \mathbb E 2^Z=(1+4b)^s\le 2^{\theta s/2}.
$$
Thus the additional probability is at most $h2^{-\theta k/(2h)}$. These estimates give an explicit measurable majorant for (2).

**Phase estimate.** On any compact interval $J_1$ and for nonempty open $V\subset\mathbb T^l$, there are finite sets $T_n$ of real numbers, for all large $n$, with bounded cardinality and $\max_{q\in T_n}|q|\to0$, such that
$$
 \forall z\in J_1\quad\exists q\in T_n\qquad \Phi_n(z+q)\in V.
 \tag{3}
$$

Use $\{0\}$ for no frequencies. Otherwise choose a product of arcs of common radius $\rho>0$ inside $V$. On the interval enlarged by one on both sides fix bounds $0<L\le e^z\le U$. At step $i$ allow a finite grid of increments in $[0,2/(L\lambda_{in})]$ with both endpoints and mesh at most $\rho/(4U\lambda_{in})$. These grids can have bounded size. The total range of increments tends to zero. Starting from any $z\in J_1$, the $i$-th phase traverses at least one full turn over the increment interval, so one grid value brings it within $\rho/4$ of the desired center. Later increments change this phase by at most
$$
 \frac{2U}L\sum_{r>i}\frac{\lambda_{in}}{\lambda_{rn}}=o(1).
$$
Take all sums of the chosen grids, one entry per grid, as $T_n$.

## 3. Removing a moving set of deficient bases

Fix one test, anchor, sign, $V$, compact intervals $J_0\subset\operatorname{int} J$, and $\epsilon$ as in the digit estimate. Write
$$
 W_n(y)=\{w_{D_n}(z)\mid z\in L_y\cap J,\ \Phi_n(z)\in V\},
\qquad
 Y_n=\{y\in[0,1]\mid |W_n(y)|\le2^{(1-\epsilon)k_n}\}.
$$
Membership of a given word is Borel in $y$. The copy relation is closed and the word and phase constraints within $J$ form a countable union of compact sets, so projection gives a countable union of compact sets.

We claim that for every $\xi>0$ and all sufficiently large $n$, a compact subset of $E$ of loss below $\xi$ has **no** copy with $y\in Y_n$ and log slope in $J_0$ for this anchor and sign. The bound on how large $n$ must be uses no regularity of $Y_n$.

Take a compact interval $J_1$ with $J_0\subset\operatorname{int} J_1\subset J_1\subset\operatorname{int} J$. Use (3) on $J_1$ and bound $|T_n|$ by $Q$. With $b,c$ from (2), put $M=\lceil 2/b\rceil$. Choose an integer $m$ with $mc>\log M$. Use $m$ independent shifts $v_i$ uniform on $[-\gamma,\gamma]$. For each $i$ and $q\in T_n$ use $B$ independent offsets $u_{iqr}$ uniform on $[-\tau,\tau]$, also independent of all shifts, and maps
$$
 h_{iqr}(x)=e^{v_i+q}x+u_{iqr}\qquad (1\le r\le B).
$$

Choose $0<\alpha<1$ so $5\alpha<\xi/5$, then $B$ so large that $mQ(1-\alpha/2)^B<\xi/5$. Now take $0<\tau<1$ sufficiently small and then $0<\gamma<1/2$ sufficiently small that $J_0+[-\gamma,\gamma]\subset J_1$ and, for all large $n$,
$$
 J_1+T_n\subset J,\quad
 |e^{v_i+q}-1|\le\tau/2,\qquad
 \left|E\setminus\bigcap_{i,q,r} h_{iqr}^{-1}(E)\right|<\xi/5.
$$
The last estimate holds for every realization by continuity in measure of small affine changes and the fixed bound $mQB$ on their number. For example approximate the indicator of $E$ in $L^1$ by a compactly supported continuous function and use uniform convergence for that function together with change of variables.

First discard bases $y\in Y_n$ for which
$$
 |Y_n\cap[y-\tau/2,y+\tau/2]|<\alpha\tau .
$$
The cost is at most $5\alpha$ by partitioning $[0,1]$ into at most $2/\tau+1$ intervals of length at most $\tau/2$ and counting the mass of $Y_n$ in intervals containing a discarded point. For each other $y\in Y_n$ and each $i,q$, conditionally on the shifts, every offset independently gives $h_{iqr}(y)\in Y_n$ with probability at least $\alpha/2$. Discard also bases where for some $i,q$ there is no such offset. This additional expected cost is less than $\xi/5$.

Suppose now that a copy with $y\in Y_n$, $z\in J_0$ remains after these base deletions and the intersection with all $h_{iqr}^{-1}(E)$. For each $i$ take $q$ from (3) applied at $z+v_i$ and then $r$ with $y'=h_{iqr}(y)\in Y_n$. The transformed copy gives
$$
 w_{D_n}(z+v_i+q)\in W_n(y').
 \tag{4}
$$
We bound the probability, at fixed $y$, of this simultaneous condition for some $z$, permitting arbitrary choices of the $q,r$.

Partition $J_0$ by binning each $2^{d-1}z$ modulo one into $M$ equal arcs, for $d\in D_n$. Choose one representative $z_0$ for each nonempty class, at most $M^{k_n}$ in number. For fixed $i,q,r$ the pair $(v_i,y')$ has density at most $1/(4\gamma\tau)$. For fixed $y'\in Y_n$, condition (4) for some $z$ in the class implies (2) with
$u=z_0+v_i+q$ modulo one, $W=W_n(y')$. The measurable majorant in the digit estimate thus bounds the length of eligible $v_i$ by $Ce^{-ck_n}$, since $2\gamma<1$. Integrate over $y'\in Y_n\subset[0,1]$ and sum over $q,r$. The majorants for different $i$ are independent at fixed $y,z_0$. The probability bound for the union over all representatives is therefore
$$
 M^{k_n}\left(\frac{QB C}{4\gamma\tau}e^{-ck_n}\right)^m=o(1).
$$

Delete the bases satisfying these majorants. This costs less than $\xi/5$ in expectation for large $n$, by integration. Some realization has total loss less than $\xi$. Taking a compact subset of the remainder with arbitrarily little further loss proves the claim, since a copy in that subset must contain its base in its closure.

## 4. Synchronizing the tests

Use rational compact intervals $J_0\subset\operatorname{int} J$, rational open boxes for $V$, positive rational $\epsilon<1$, both signs and all listed anchors and tests. Enumerate the countably many requests. At stage $j$ choose $n_j>n_{j-1}$ large enough for the first $j$ requests, each with loss budget $\eta 2^{-j-1}/j$, starting with $j=1$. Apply the claim separately in the original host and intersect all the resulting compact sets over all stages. This gives $F$. Every remaining copy with log slope in one of the specified $J_0$ meets the word count bound from below at every subsequent stage for that request. Rational enlargements of $J_0$ within $J$, rational restrictions of $J,V$ and arbitrarily small $\epsilon$ give (1) and its uniform form.

## 5. Why the joint test adds information

Consider the following example of a compact set of log parameters. We do not require it to be the exact fibre of a given host. Take $D_n=\{n^3+1,\ldots,n^3+n\}$, $\lambda_n=2^{n^3+2n}$, positive sign and one phase. There is a compact $K\subset[0,1]$ of Hausdorff dimension one such that

* every nonempty relatively open part exhibits all $2^n$ words and meets every fixed nonempty open phase arc, for all sufficiently large $n$ depending on the part and arc,
* whenever $\lambda_n e^z\bmod 1\in(1/4,1/2)$ for $z\in K$, the word is zero, for every sufficiently large $n$.

Indeed start late and at stage $n$ subdivide each retained closed dyadic interval to depth $n^3+n$. In each subinterval keep one closed descendant of depth $n^3+3n$ strictly in its interior. For a nonzero word choose it with phase near $3/4$. For the zero word in each parent choose a phase aiming at a member of the grid $\{j/n\mid 0\le j<n\}$, cycling through the grid as the zero-word subintervals in that parent are visited from left to right. There are at least $n$ such subintervals per parent because $n^3-((n-1)^3+3(n-1))\gg\log n$. The unwrapped phase traverses length at least $2^n$ on each subinterval and varies by at most $e2^{-n}$ on a descendant, so these choices are possible with error tending uniformly to zero.

Intersect the stages. Every nonempty relatively open part contains an entire surviving cylinder, giving both assertions. Uniform splitting among retained descendants places mass at most $2^{-d+O(d^{2/3})}$ on a dyadic interval of depth $d$, since only $2n$ binary choices per stage $n$ are prescribed after free subdivision, and their cumulative number up to depth $d$ is $O(d^{2/3})$. Endpoints cause no mass since the largest cylinder masses tend to zero. By covering, every such cylinder has dimension one. Thus even full local dimension and both separate recurrence conclusions can miss a conditional loss detected by (1).
