# A simultaneous recurrence test with infinitely many coordinates

Let $A$ be a bounded infinite real pattern, normalized so $0\in\overline A$. Universality means that every measurable real set of positive length contains $x+tA$ for some $t\ne0$. All products below are countable. We give a transference principle in which one dilation must serve every coordinate and every member of the pattern. It also yields a sufficient condition for avoidance by a quantitative test on finite stages.

## Recurrence along lines

For any measurable $D\subset\mathbb R$ of positive length, universality implies that at almost every $s\in D$ there are arbitrarily small nonzero $t$ with $s+tA\subset D$. First suppose $D$ is compact. The set of $s\in D$ with no such $t$ in $0<|t|<1/m$ is Borel since the hit set is a countable union of compact projections. If that bad set had positive measure, take a compact positive subset of diameter less than $\operatorname{diam}(A)/m$. A copy in it has base there by closedness and scale below the cap, a contradiction. The compact exhaustion argument suffices by itself, also for non-Borel $D$.

Here and below arbitrary smallness permits either sign. For positive-measure sets no orientation is prescribed.

Let $Y$ be a Polish space with a jointly continuous real action $\tau_s$. Let $\mu$ be any Borel probability. Define the orbit average
$$
 \bar\mu=\tfrac12\int_{-1}^1(\tau_s)_*\mu\,ds .
$$
If $\mu\ll\bar\mu$, then for every closed $F\subset Y$, at $\mu$-almost every $y\in F$ there are arbitrarily small nonzero $t$ with
$$
                 \tau_{ta}y\in F\qquad(a\in\overline A).
$$
Indeed the bad set is Borel by compactness of each scale band. On each orbit the time set of visits to $F$ is closed, so by the preceding paragraph the bad visits are length null. Integrate and use domination. Compact exhaustion extends this to arbitrary measurable $F$ in the completed probability. Conversely this universal recurrence assertion implies universality by using translation on the line with a strictly positive probability density.

## Independent coordinates with an overlap budget

Let $K_i$ be compact subsets of the line, each with a probability density $f_i$ supported on it. Take real velocities $c_i$. Suppose
$$
 D(s)=\sum_i\left(1-\int_{\mathbb R}
 \sqrt{f_i(x)f_i(x-sc_i)}\,dx\right)
 \longrightarrow0\quad(s\to0).
 \tag{1}
$$
Then universality implies that for almost every independent draw $x_i\sim f_i$,
$$
  x_i+c_i t A\subset K_i\quad\text{for every }i
 \tag{2}
$$
for arbitrarily small common nonzero $t$. In particular failure on a set of draws of positive probability suffices to disprove universality.

Use the product translation action on $\mathbb R^{\mathbb N}$. On a finite prefix the square-root overlap is the product of the individual overlaps and is at least $1-D(s)$. Factoring the density difference as a difference of squares and applying Cauchy–Schwarz bounds total variation (supremum convention) by $\sqrt{2D(s)}$. The same bound holds on the infinite product by approximation by finite-coordinate sets for the sum of both probabilities. Thus the orbit averages over shrinking intervals converge to $\mu$ in total variation, giving the required domination. Apply recurrence with $F=\prod_i K_i$.

One may replace the limit in (1) by the existence, for every $\delta>0$, of a positive-length set of $s\in[-1,1]$ where $D(s)<\delta$. Indeed if $\bar\mu(B)=0$ then $(\tau_s)_*\mu(B)=0$ almost everywhere there.

This uses the classical square-root overlap of [Kakutani's product criterion](https://doi.org/10.2307/1969123). No equivalence of individual translated measures is required. For instance choose a smooth nonnegative function $g$ of unit $L^2$ norm supported in $[0,1]$, $f_i=g^2$, $c_i=1/i$. The overlap deficits are at most $s^2 c_i^2\|g'\|_2^2/2$ by translation in $L^2$. With uniform densities on these intervals (1) fails, since each deficit for small $s$ is $|s|/i$.

## Finite observations with a common scale

For any nondegenerate compact interval $I$ away from zero, let $J$ range over a finite partition into closed cells with pairwise disjoint interiors. With finite nonempty lists $A_{i,n}\subseteq\overline A$ define
$$
 p_{i,n}(J)=\int f_i(x)\,
 1_{\{\exists t\in J: \ x+c_it A_{i,n}\subset K_i\}}\,dx .
$$
The same time must satisfy all observations **within** one list. The choices may differ across indices in this upper bound. Under (1), if for each rational closed interval $I$ away from zero one has
$$
 \inf_{n,\,\text{partitions},\,\text{lists}}
       \sum_J \prod_{i=1}^n p_{i,n}(J)=0 ,
 \tag{3}
$$
then $A$ is not universal. Indeed the probability of an exact common parameter in $I$ is bounded by every such sum by independence. Countably many intervals suffice.

A sharper exact test uses joint events within each cell. For each $n$, use the first $n$ coordinates and the first $n$ elements of a fixed dense sequence in $\overline A$, on a fixed band $I$. The probability of a common parameter decreases to the probability of a full copy there, by nested compactness of the parameter sets for each draw. To compute a finite-stage probability by limiting observations one may permit separate times for each coordinate within one common dyadic subcell of $I$, take the probability of the **union** over cells, and pass to finer partitions. Every surviving draw then admits a convergent subsequence of common cells with diameters tending to zero, giving a common parameter by closedness. This retains the dependence among alternative cells that a sum may lose.
