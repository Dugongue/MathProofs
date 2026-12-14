# A finite Euclidean target for the quadratic Gromov–Hausdorff distortion bound

Let $\mathcal M_n$ be the isometry classes of nonempty metric spaces with at most $n$ points in Gromov–Hausdorff distance, and set $m=\binom n2$ for $n\ge2$.

**Theorem.** There is a bi-Lipschitz embedding of $\mathcal M_n$ in a Euclidean space of dimension $\exp(O(m\log(2m)))$ with distortion $O(m)$.

This gives a finite-dimensional version of the [quadratic bound](QuadraticGH.md). We quantize the observation in that proof and color the resulting unbounded lattice of possible values. We then assign each scale to slots using the ranks of the gaps in the ordered distance list.

## 1. Input estimates

We use the notation and estimates of Sections 1–4 of the [companion proof](QuadraticGH.md). The distinct positive distances $t_i$ are listed in increasing order, $t_0=0$, with gaps $a_i=t_i-t_{i-1}$. At each dyadic scale $r$ the nested sets of ordered pairs at distance at least $t_i$ are selected independently with probabilities $\sin^2(\pi f(a_i/r)/2)$, where

$$
u=\frac{1}{8\sqrt m},\qquad
f(v)=\min\{1,\tfrac14 m^{-1/8}(v^{3/4}-u^{3/4})_++(2v-1)_+\}.
$$

The observation consists of the class of the selected chain under simultaneous pullback to common labels, and the selected thresholds in chain order, each perturbed by independent noise $r\sqrt m\,Z$ with density of $Z$ equal to $\cos^2(\pi z/2)$ on $[-1,1]$. This includes the empty observation. The square root of the density of the law is a unit vector $F_r(X)$.

Let $g(X)$ be the gaps sorted in decreasing order and padded by zeros to length $m$. Put $\psi=f\chi$, where $\chi$ is one on $[0,2]$, linear down to zero at four and zero thereafter. Set $A_r(X)=\min(1,\|(\psi(g_i(X)/r))_i\|_2)$. For $\delta=d_{\rm GH}(X,Y)$ the estimates in Section 2 of the companion proof give

$$
\begin{aligned}
\sum_r r^2|\psi(v/r)-\psi(w/r)|^2 &\le C|v-w|^2\quad(v,w\ge0),\\
\sum_r mr^2 A_r(X)^2\|F_r(X)-F_r(Y)\|_2^2 &\le C m^2\delta^2.
\end{aligned}
\tag{1}
$$

Also $\|g(X)-g(Y)\|_2\le C\sqrt m\,\delta$. Indeed on common labels of an optimal correspondence, the gap arrays indexed by sets of pairs differ coordinatewise by at most $4\delta$, with at most $2m$ nonzero indices between them. Sorting in the same order can only decrease the sum of squared differences.

## 2. Quantization with finitely many colors

Divide the noisy coordinates by $r\sqrt m$ and round down to multiples of $1/10$. Retain the chain class. The resulting observation belongs to a countable set of bins independent of $r$. The possible chain classes number at most $\exp(O(m\log(2m)))$, since on each label set a nested chain is determined by assigning each unordered pair the last position containing it, between zero and $m$.

Fix a large universal $K$. Join distinct bins if at the same scale $r$ they can occur with positive probability on spaces $X,Y$ with $\delta\le 2K r\sqrt m$, allowing $X=Y$. The degree is at most $\exp(O(m\log(2m)))$. Indeed hold the first bin fixed. Every original distance in $X$, divided by $r\sqrt m$, is within $\sqrt m+2$ of zero or a recorded number in that bin. Gaps at least $r$ are always selected, so a run of omitted gaps has total length at most $mr$. The last selected threshold at or below the given distance, or zero, therefore suffices, allowing for noise and rounding. Each recorded number on the other side is within two of a normalized distance in $Y$, which in turn is within $4K$ of some normalized distance in $X$ by the correspondence formula. Thus each second-bin number belongs to the fixed grid within $4K+\sqrt m+4$ of one of at most $m+1$ specified values. With at most $m$ entries and the stated class count this gives the degree bound.

Color this countable graph greedily in a fixed enumeration using one more color than the maximum degree. Replace each observation by its color and let $H_r(X)$ be the vector of square roots of the color probabilities. Coarsening contracts square-root distances by Cauchy–Schwarz on each fiber, so (1) still holds with $H_r$ replacing $F_r$. Whenever $\delta\le 2K r\sqrt m$, coloring is injective on the union of the two positive bin supports. We may then compare the quantized observations directly.

## 3. Separation after quantization

The intermediate map $\bigoplus_r r\sqrt m A_r(X)H_r(X)$ still separates every pair by at least $c\delta$. We detail the changes to Section 4 of the companion proof. For $\delta>0$ take $\delta/(2K)<r\sqrt m\le\delta/K$. At this and every larger scale the coloring is injective on the two bin supports. Section 3 there gives probability at least $9/10$ that all omitted runs have length at most $B r\sqrt m$ for an absolute $B$. Reconstructing from the last selected threshold containing each pair now has error at most $(B+2)r\sqrt m$, including rounding. For $K>2(B+2)$ the good bins from the two spaces are disjoint, since coincidence would give common labels with distance arrays differing by less than $2\delta$. Thus the square-root vectors have distance bounded below by a constant. If either amplitude $A_r$ exceeds a fixed small $\eta$, the desired separation follows by the unit-vector identity

$$
\|aU-bV\|^2=(a-b)^2+ab\|U-V\|^2.
\tag{2}
$$

Otherwise the estimates of Section 4 there give a scale $s\ge2r$ with one amplitude equal to one. At that scale the law on either side differs in total variation by at most $C\eta^2(r/s)^{3/2}$ from using the deterministic chain of gaps at least $s$, by equation (4) there. The deterministic chains either differ in class or have a corresponding absolute threshold differing by at least $\delta$, by the reconstruction estimate there, taking $K$ sufficiently large. In the second case a grid half-line still distinguishes the two perturbed coordinates by $c\min(1,\delta/(s\sqrt m))$. Indeed take the grid boundary nearest the smaller normalized center. For a center shift $h>0$ the difference in probabilities below the boundary is an integral of the noise density over an interval of length $h$ with right endpoint within $1/20$ of zero. Its last $\min(h,1/4)$ units have density bounded below. This test is measurable after rounding. Hence the quantized deterministic laws have total variation at least $c r/s$ in either case. The two errors are absorbed by taking $\eta$ small. The square-root distance is at least the total variation by Cauchy–Schwarz, and (2) gives separation at least $c'\delta$.

## 4. Reusing scale coordinates

Define $\alpha_r(X)$ by projecting $(\psi(g_i(X)/r))_i$ onto the closed Euclidean unit ball. Its norm is $A_r(X)$. Consider the vectors

$$
V_{r,i}(X)=r\sqrt m\,\alpha_{r,i}(X)H_r(X).
$$

In the orthogonal sum over $r,i$ the separation from Section 3 is preserved, since $\langle\alpha_r(X),\alpha_r(Y)\rangle\le A_r(X)A_r(Y)$ and the color vectors have nonnegative inner products. The Lipschitz constant is $O(m)$. Indeed nonexpansiveness of projection and (1) give

$$
\sum_r mr^2\|\alpha_r(X)-\alpha_r(Y)\|^2\le C m\|g(X)-g(Y)\|^2\le C' m^2\delta^2.
$$

The remaining contribution from changing $H_r$ is bounded by the second part of (1), splitting the difference with a factor two in squared norm.

Choose an integer $P=O(\log(2m))$ with $2^P>16/u$. For each $i$ add the vectors $V_{2^l,i}$ with $l$ in the same residue class modulo $P$. Append the vector $\sqrt m\,g(X)$ to this collection of sums. This is the final map.

For a given input at most one nonzero vector enters each sum because activity requires $u<g_i/r<4$. Thus for a pair the new squared difference in a slot is at most twice the former sum of squared differences there. The appended vector also has Lipschitz constant $O(m)$.

To bound the loss in the opposite direction, fix $i$ for which some slot contains contributions at different scales from $X$ and $Y$. The two positive gaps $g_i(X),g_i(Y)$ then differ by a factor greater than four by the choice of $P$. For any input and $v=g_i(X)$,

$$
\sum_r\|V_{r,i}(X)\|^2\le m\sum_r r^2\psi(v/r)^2\le C m v^2
$$

by (1) with $w=0$. Thus at this index the entire original squared difference is bounded by $C'm|g_i(X)-g_i(Y)|^2$, covered by the appended coordinates. At every index without a collision the original squared difference is preserved exactly. Summation proves that the final map separates by at least a universal multiple of $\delta$. Its dimension is bounded by $mP$ times the number of colors plus $m$, proving the theorem.
