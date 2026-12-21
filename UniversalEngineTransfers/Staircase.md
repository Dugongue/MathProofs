# A staircase and its Gaussian transition law for many-copy catalysts

Let $p,q$ be finite probability vectors. Define $B_n(N)$ to be the largest affinity between the decreasing rearrangements of

$$
                 p^{\otimes n}\otimes z,\qquad q^{\otimes n}\otimes z
$$

over probability vectors $z$ with at most $N$ positive entries. Pad with zeros. For general probability measures write $\mathcal A(\mu,\nu)=\int\sqrt{d\mu\,d\nu}$ using densities relative to any common dominating measure. We use the same definition for finite measures of different masses. For discrete probabilities this is the sum of the square roots of corresponding products.

As in [The first unequal information moment](InformationMoments.md), $B_n$ is the optimal **unsquared** pure-state overlap under local unitaries with an auxiliary of Schmidt rank at most $N$ returned in the target product. The upper and lower arguments below work directly with rearranged probabilities. For related second-order questions under different allowed transformations, see [Ito, Kumagai and Hayashi](https://arxiv.org/abs/1504.02967).

Let $H_p,V_p$ be the mean and variance of $-\log p_I$ when $I$ has law $p$, and likewise for $q$. Use natural logarithms. Write $G_p,G_q$ for centered Gaussian laws of the indicated variances, with zero variance giving a point mass at zero. Reorder the two states to make $c=H_q-H_p\ge0$.

## Results

**Positive entropy gap, away from jumps.** If $c>0$, $\log N_n/n\to b$ and $mc<b<(m+1)c$ for an integer $m\ge0$, then

$$
                    B_n(N_n)\longrightarrow \cos\frac{\pi}{m+2}.      \tag{1}
$$

The limit is zero also for $\log N_n=o(n)$, and one if $\log N_n/n\to\infty$.

**At a jump.** Suppose $c>0$, $m\ge1$ and at least one variance is positive. If

$$
                  \log N_n=mc n+\beta\sqrt n+o(\sqrt n)
$$

for a fixed real $\beta$, then the limit of $B_n(N_n)$ is

$$
 \boxed{\displaystyle
 \sup_{\nu_0,\ldots,\nu_m}
 \sum_{j=1}^m \mathcal A(G_p*\nu_j,G_q*\nu_{j-1}).}                    \tag{2}
$$

Here the variables are finite nonnegative measures on the real line with total mass summed over the list equal to one. Only the two outer measures have constraints, namely

$$
 \operatorname{supp}\nu_0\subseteq[0,\infty),\qquad
 \operatorname{supp}\nu_m\subseteq(-\infty,\beta].
$$

The value lies between the two neighboring steps $\cos(\pi/(m+1))$ and $\cos(\pi/(m+2))$. It approaches these steps as $\beta$ tends to minus and plus infinity respectively. At finite $\beta$ it equals the upper step exactly when $V_p=V_q$ and $\beta\ge0$.

**Equal entropies.** If $c=0$ and $\log N_n/\sqrt n\to b\in(0,\infty)$, then

$$
 \lim B_n(N_n)=
 \sup_{\nu\text{ a probability on }[0,b]}
                   \mathcal A(G_p*\nu,G_q*\nu).                        \tag{3}
$$

This is strictly below one for unequal variances. If $c=0$ and $\log N_n/\sqrt n\to\infty$ the limit is one. The statement at positive entropy jumps excludes the case of two uniform laws on their supports, where finer size information can matter.

## Comparing lists on a logarithmic scale

We give the two steps that allow the discrete optimization to pass to probability measures. For a list $a$ put mass $a_i$ at $(-\log a_i-h_n)/L_n$, ignoring zeros. Here $h_n$ is an arbitrary centering and $L_n\to\infty$. Products add independent information variables, with centers added as well.

**Upper comparison.** If the scaled information laws of two lists converge weakly to $\mu,\nu$, the upper limit of any matched overlap is at most $\mathcal A(\mu,\nu)$. This holds also for weak convergence on the extended line $[-\infty,\infty]$ with its usual compact topology.

Indeed put mass $\sqrt{a_i b_i}$ on each matched pair of positive log coordinates. The total mass on pairs differing by more than $\delta$ in scaled units is at most $2e^{-\delta L_n/2}$, by comparison with the larger entry. Thus every weak limit is supported on the diagonal. Its measure $\omega$ there satisfies

$$
 \int f\,d\omega\le
 \left(\int f\,d\mu\int f\,d\nu\right)^{1/2}
$$

for continuous nonnegative $f$, by applying Cauchy–Schwarz with square-root factors on the two coordinates. This implies the same bound on every Borel set by regular approximation. Equivalently $d\omega\le\sqrt{d\mu\,d\nu}$, as follows for example by testing sets with the bound $(t\mu+t^{-1}\nu)/2$ for every positive rational $t$ and taking the infimum of the densities. This proves the comparison.

The same argument proves upper semicontinuity of affinity under weak convergence, since the original overlaps can already be placed on the diagonal. We will also use that adding independent noise of the same law to both measures cannot reduce affinity. This is Cauchy–Schwarz on the fibers of the addition map, or follows by pushing the above set inequalities forward after taking the product with the noise law.

**Lower comparison by smoothing the auxiliary.** Suppose the base list has scaled information converging to $\mu$ on the real line, with center $h_n$ and scale $L_n$. For a fixed smooth nonnegative density $f$ of compact support, construct an auxiliary part with log entries $s$ in quantity

$$
              e^s L_n^{-1} f((s-b_n)/L_n)\,ds .                      \tag{4}
$$

This is a continuous list ordered by rank, with entry value $e^{-s}$. Its total probability is $\int f$, and its rank length is at most $\exp(b_n+L_n\sup\operatorname{supp} f)\int f$. We allow parts of a probability list with mass less than one. The product with the base list has scaled log mass density $g_n=\mu_n*f$ around $h_n+b_n$, where $\mu_n$ is the base information law. These densities are uniformly bounded and equicontinuous, and converge locally uniformly to $g=\mu*f$ by weak convergence.

Parametrize rank $r$ by $r=e^{h_n+b_n+L_n u}/L_n$. If $P_n(r)$ is the decreasing product list, padded with zeros, then

$$
                         L_n r P_n(r)\longrightarrow g(u)
                         \quad\text{in }L^1(du).                     \tag{5}
$$

To prove this at a point with $g(u)>0$, count the ranks with log price at most $h_n+b_n+L_n u+v$. Dividing their number by $r$ gives

$$
          \int_{-\infty}^v e^w g_n(u+w/L_n)\,dw
                    \longrightarrow e^v g(u).
$$

Taking $v$ just below and just above $-\log g(u)$ brackets the log price at rank $r$. This gives the asserted pointwise limit there. The total masses are equal by $dr=L_n r\,du$. The pointwise minimum with $g$ now converges to $g$ almost everywhere and is bounded by it, proving (5).

For two products whose combined centers coincide, the overlap of their sorted continuous lists therefore converges to the affinity of their limiting densities, by the square-root inequality and Cauchy–Schwarz. This works even with different base lists and different auxiliary parts, provided the total centers and scales agree.

For finitely many parts with sum of masses one, if the smallest log price tends to positive infinity we can replace each part by a finite list. On each unit rank interval use the right limit at the left endpoint, padding the last interval by zero before taking this step approximation. The total $L^1$ error is bounded by the sum of the largest entry values, by telescoping. Normalizing all parts together still gives vanishing error. The number of entries is at most the sum of their rank lengths plus the number of parts. Square-root distance tends to zero, and tensoring by probabilities preserves that distance. Rearrangement cannot increase square-root distance, since the integral of the product is maximized by nesting the superlevel sets. Thus (5) gives the same limiting overlaps after rounding. Matching selected parts separately gives a lower bound on the overlap after unrestricted sorting, since the chosen partial matching may be completed with zeros.

## Linear budgets and the steps

Assume $c>0$ and finite rate $b$. Scale by $n$ and center the products at $nH_p$. An auxiliary of rank at most $N_n$ has at most $N_n e^{-t}$ probability at information above $t$. Thus any subsequential limit of the auxiliary information divided by $n$ is supported on $[0,b]$. The law of large numbers and the upper comparison bound the overlap by that between such a law and its translate by $c$.

If $mc\le b<(m+1)c$, divide $[0,b]$ into consecutive half-open intervals of length $c$ starting at zero, with the final piece including $b$. Let $v_j$ be the square root of the mass at level $j$, for $0\le j\le m$. The overlap is bounded by $\sum_{j=1}^m v_jv_{j-1}$ by Cauchy–Schwarz on the intervals. This is at most $\cos(\pi/(m+2))$, the top eigenvalue of the path adjacency matrix divided by two, with maximizing unit vector proportional to $\sin((j+1)\pi/(m+2))$.

When $b>mc$, use masses $v_j^2$ on translates by $jc$ of a common smooth probability density supported strictly inside $(0,b-mc)$. Use (4) at scale $n$ with centers $jcn$. All entries fit the rank bound for large $n$. Match the $p$ product at part $j$ against the $q$ product at part $j-1$. Their centers coincide and (5) gives total limiting overlap $\sum v_jv_{j-1}$. This proves (1). The zero and infinite rates follow from the upper bound and monotonicity, respectively.

## Critical scales

For (3) take scale $\sqrt n$ and center $nH_p$. The central limit theorem gives the Gaussian information laws of the two base lists, including the constant case. The same rank tail bound confines the limiting auxiliary law to $[0,b]$. The upper comparison proves the required upper bound. For the lower bound one may restrict to smooth densities compactly supported inside $(0,b)$. Indeed, if at least one variance is positive, contract both convolved laws about $b/2$ by the same ratio approaching one. This preserves affinity. The contracted Gaussian factors can then be restored to their original variances with vanishing total variation error, including zero variance which requires no change. A common small smooth noise on the contracted auxiliary cannot decrease affinity. Use (4) with center zero. If both variances vanish and entropies agree the two probability lists agree up to permutation already. The supremum is attained by weak compactness and upper semicontinuity. Equality to one requires equality of the convolution laws, hence equality of their variances. Finally as $b\to\infty$, taking the auxiliary uniform on $[0,b]$ makes each convolution arbitrarily close in total variation to this uniform law, by the translation bound and finite Gaussian first moments. This proves the infinite-budget assertion.

For (2) take any sequence of optimizers and pass to a subsequence on which the auxiliary information divided by $n$ has a weak limit. Choose $0<\theta<1$ such that none of the finitely many cuts $(j+\theta)c$ is an atom of that limit. Separate the auxiliary into layers by the cuts $(j+\theta)cn$ for $0\le j<m$. For layer $j$ take the measure of

$$
                         \frac{-\log z_I-jcn}{\sqrt n}
$$

with its original mass, and take simultaneous weak limits $\nu_j$ on the extended real line. The first layer has no negative offsets. In the last layer the rank bound confines the limit to $[-\infty,\beta]$. Addition of an independent Gaussian to either infinite endpoint leaves it there.

After centering the products by $nH_p$, classify them by the analogous cuts, including the next cut at $(m+\theta)cn$, giving levels zero through $m+1$. The $p$ product from layer $j$ falls at level $j$ and the $q$ product at level $j+1$, up to vanishing probability. This follows by the law of large numbers and the atom-free cuts. Contributions from matched entries classified at different levels vanish. Indeed outside a fixed small neighborhood of each cut in the scale divided by $n$, such entries have an exponentially large ratio. The masses near the cuts tend to zero as the neighborhood shrinks, so their overlap contributions vanish by Cauchy–Schwarz.

Within level $j$ use the upper comparison at center $nH_p+jcn$ and scale $\sqrt n$. The central limit theorem gives the terms of (2) now on the extended line, since adding a tight real random variable preserves convergence to either infinity. Levels zero and $m+1$ have no partner. Mass at $+\infty$ can occupy only layers zero through $m-1$, and mass at $-\infty$ only one through $m$. Each contributes at most its total mass times $\cos(\pi/(m+1))$ by the shorter path bound. This value can be approached on the ordinary line by using only layers zero through $m-1$ with the shorter path weights and a common uniform density on $[0,T]$ as $T\to\infty$. The finite parts are bounded by their combined mass times the supremum in (2), by homogeneity. Thus allowing the infinite endpoints cannot raise that supremum.

Conversely, in (2) truncate the finite measures to large compact sets, renormalizing. This changes the affinities arbitrarily little by total variation and the square-root inequality. Translate the first measure right and the last left by small amounts. In each term only a relative translation matters, and it may be applied to the positive-variance Gaussian side. Its cost vanishes in total variation as the shifts tend to zero. Convolve all measures with the same smooth probability density of sufficiently small support. This preserves the strict endpoint margins and cannot lower the affinities. Apply (4) at scale $\sqrt n$ with centers $jcn$ and the resulting densities. Strict margins ensure the smallest log price tends to infinity and the finite rank fits the budget. The separate matchings from $j$ to $j-1$ and (5) give the lower bound. This proves (2).

## End behavior and equality

For $\beta\to+\infty$ use the longer path weights and a common uniform density on $[0,\beta]$, giving the asserted upper step in the limit. For $\beta\to-\infty$ rescale offsets by $|\beta|$ on the extended real line and take subsequential weak limits of near maximizers. Both Gaussian noises shrink to zero, the first support is nonnegative and the last is at most $-1$. By upper semicontinuity, the limiting value is bounded by the sum of affinities of adjacent limiting measures without noise. Split them into nonnegative and negative parts by location. On each region at least one endpoint is absent, so the shorter path bound applies. This gives the lower step in the limit.

For a fixed finite $\beta$ the supremum on the extended line is a maximum by compactness and upper semicontinuity. Attaining the upper step would require no mass at infinity since the shorter path value is strictly lower. It would also require the positive longer-path weights and equality on every edge in Cauchy–Schwarz. Writing $\sigma_j$ for each layer normalized to mass one, this says

$$
                        G_p*\sigma_j=G_q*\sigma_{j-1}
                        \qquad(1\le j\le m).
$$

If $V_q>V_p$, division of characteristic functions by the nonvanishing Gaussian factor says $\sigma_m$ has a nondegenerate Gaussian summand, impossible for an upper-bounded law. If $V_p>V_q$ the same argument applies to $\sigma_0$ in the other direction. If the variances agree, all $\sigma_j$ must coincide. Such a common law exists precisely for $\beta\ge0$, and the longer-path weights then attain the displayed variational upper bound. This completes the comparison.
