# Exact dimensions of polynomial images below and above the interval threshold

Use the model, notation and hypotheses on $F$ and the initial incidence of [Distance intervals](DistanceInteriors.md), and impose only its base margin (4). In particular $F$ is a real polynomial on $m$ blocks and each partial gradient avoids every proper observation span off a null set. Put
$$
    s_K=\liminf_{D\to\infty}h_K(D)/D .
$$

**Theorem.** Almost surely, simultaneously for all these data and all sufficiently small contractions,
$$
                 \dim_H F(Y(K)^m)\ge\min(1,m s_K).
$$
There is equality if the sets $z_i(y)+K_i$ are pairwise disjoint at every $y\in Y(K)$. The formula uses the actual contractions even when their cost profiles have no limits. Under disjointness the distance set therefore has dimension $\min(1,2s_K)$, each prescribed pinned distance set has dimension $\min(1,s_K)$, and the simplex volume set has dimension $\min(1,(d+1)s_K)$. For pins the threshold for small contractions can be made uniform on a fixed compact set. These dimension statements do not imply positive length at equality.

We add an independent one-dimensional set of tunable upper box dimension and force the sum with the polynomial image to contain an interval. The auxiliary tests can start arbitrarily late. This lets the dimension bound approach the endpoint without further decreasing any contraction.

## Auxiliary tests

At every integer depth $l\ge1$ take $2^l$ independent uniform starts on $[0,1]$ independent of all original data of the hole process. For rational $0<\alpha<1$ use just the first $\lfloor\alpha(\log 2)2^l\rfloor$ intervals of length $2^{-l}$ starting at those points. Let $W_{\alpha,M}$ be what remains in $[1/4,3/4]$ after deleting those open intervals at all depths $l\ge M$.

Almost surely these sets all have upper box dimension at most $1-\alpha$. For each dyadic cell of length $2^{-n}$ intersecting the working interval, survival of any point requires that no test interval individually contain the whole cell. At $4\le l<n$ each interval does this with probability $2^{-l}-2^{-n}$ for large $n$. Thus the expected number of surviving cells is at most
$$
 2^n\exp\left(-\sum_{l=\max(4,M)}^{n-1}
    \lfloor\alpha(\log2)2^l\rfloor(2^{-l}-2^{-n})\right)
 \le C_M 2^{(1-\alpha)n}.
$$
Markov's inequality and summability with any positive exponent loss prove the assertion.

## Joint concentration

Add one coordinate $w$ in $[1/4,3/4]$ and one scalar probe equal to $w$. On a surface $F(y)+w=c$, where $y$ contains all $m$ blocks, run the original tests only on the original probes, and the auxiliary tests only on $w$. The latter use no rounding and no initial tests. We use an interior graph patch in the indicated range of $w$, transverse to every proper observation span. The patch mass estimate (7) and the level change bound in Section 3 of [Distance intervals](DistanceInteriors.md) hold with this extra probe. Its cost through cutoff $a$ is
$$
 C_w(a)=(\log 2)^{-1}\sum_{M\le l\le a}2^{-l}
                \lfloor\alpha(\log 2)2^l\rfloor
             \le\alpha(a-M+1)_+,\qquad M\ge N.
$$

Use auxiliary cutoffs only in $\{0,M,\ldots,n\}$ at level $n$. This modification of (7) is valid because before $M$ this probe has no failure set and never requires a jump estimate. For precision the induction may admit a start depth for each label. Inactive labels can be omitted altogether until activated. When fixing an active label to take cutoff $n$, the cutoffs allowed for all other labels are unchanged. The comparison to residual ranks and the first-crossing proof therefore persist, including monotonicity as new cutoffs become available.

* At level $l$ there are at most $2^{l+1}$ starts. Each start tests a specified sublist, with all other failure sets empty. Passing probabilities and pointwise comparison on dropping probes use exactly these failure lengths. Their squared sums remain bounded since $m_l\le2^{l/4}$ and the extra grid has size one. Through level $n$ the sums of auxiliary lengths are at most $n$. The absolute increment estimate, stopped variance bound and coarea estimate therefore hold with changed constants. For the new probe the possible failing scalar values at a step have length at most $2^{-l}$. On a slice with that probe removed there are simply idle steps.
* The auxiliary endpoints add $O(2^n)$ tests to the continuity estimate. Allowing every initial segment of the auxiliary starts at each level through $n$ adds only $\prod_{l\le n}(1+2^l)=\exp(O(n^2))$ strings. Thus the summability and induction there give a common starting threshold for all $\alpha,M$. By Fubini, almost every original realization admits an auxiliary realization meeting these simultaneous bounds, which suffices.

## Accounting for depth

Let $\mathbf n^{(j)}$ denote the original cutoffs in block $j$ and $a$ the auxiliary cutoff. Put $g=\min_j f(\mathbf n^{(j)})$. The rank minus costs before grid errors and logarithmic overheads is
$$
        \sum_j H_K(\mathbf n^{(j)})+a-\min(a,g)-C_w(a).
                                                        \tag{1}
$$
The rank drops only when the auxiliary row and a full list in every block are active. The original numerical costs from the rounded tests are at most the corresponding $L_{K_i}$ plus a bounded error, uniformly for small contractions as in [Different observation depths](../ErdosRankCompatibility/MixedDepths.md). Indeed the extra relative error $O(l^{-2})$ is summable against the increments since $L_{K_i}(l)\le L_{K_i^*}(l)=O(l)$.

When $a=0$, the base margin absorbs all overheads for sufficiently large $N$, uniformly in the contractions. Now fix those contractions and $0<\alpha<\min(1,m s_K)$. For $a\ge M$,
$$
 a-\min(a,g)-C_w(a)\ge -\alpha g+(1-\alpha)(a-g)_+ .
$$
Subtract $\alpha f(\mathbf n^{(j)})/m$ in each block to cover the negative term. Each resulting surplus still satisfies the margin relative to $\log n+\log M^*(n)$ at its own largest cutoff $n$. Indeed if $f$ is large, raising the cutoffs below $f$ up to $f$ adds no rank, so $H_K\ge h_K(f)$ and the subtraction consumes at most a fixed fraction strictly less than one. Bounded $f$ cost only a constant. If $a$ exceeds the largest original cutoff $n$ by at least $a/2$, the last positive term dominates the auxiliary overhead since $\log M^*(a)=o(a)$. Otherwise, if $a>n$ and $g<a/2$, the same argument applies. For $a>n$ and $g\ge a/2$, each original surplus after subtraction is bounded below by a positive multiple of $a$ for large $a$. For $a\le n$ the usual margin at $n$ directly absorbs the auxiliary overhead. Consequently the maximum defining $U$ gives $U=1$ throughout when $M$ is sufficiently large, allowed to depend on $\alpha,K$. In these comparisons the case of all original cutoffs zero is covered by $g=0$.

## Passing to the endpoint

Take a small patch of $F(y)+w=c$ over a box in the interior of $Q^m$ with positive initial incidence area and $1/4<w<3/4$. Such a box exists by taking a density point of the product incidence where each gradient avoids the proper spans, then choosing $c$ so that $w=1/2$ there. The extra gradient component one gives the required transversality. Exactly as in Section 4 of [Distance intervals](DistanceInteriors.md), take $N$ sufficiently large that the initial margins leave positive area, uniformly over a small interval of $c$, exceeding the sum of all level errors. The choice uses only the common concentration threshold and the case $a=0$ of (1). Allowing nearby polynomial coefficients also works, giving uniform smallness on compact families by a finite subcover.

For any contractions sufficiently small for this $N$, and any rational $\alpha$ as above, choose $M$ as just proved. The positive mass and compactness argument on the patches yields
$$
            F(Y(K)^m)+W_{\alpha,M}\ \supset\ \text{an interval of positive length}.
$$
In particular the resulting configuration space is nonempty, also when $s_K=0$ by the base result. Since $\overline{\dim}_B W_{\alpha,M}\le1-\alpha$, we get $\dim_H F(Y(K)^m)\ge\alpha$. Indeed for any $\delta>0$, each covering interval of length $r$ for the image needs at most $C_\delta r^{-(1-\alpha+\delta)}$ intervals of length $2r$ after adding the auxiliary set. Sum their lengths and let $\delta$ decrease to zero. Taking the supremum over rational $\alpha$ proves the bound.

Under disjointness [Different observation depths](../ErdosRankCompatibility/MixedDepths.md) gives lower box dimension $s_K$ for $Y(K)$. Product covers along the same subsequence and Lipschitz continuity give the reverse bound. For distances and volumes use the polynomials in Section 5 of [Distance intervals](DistanceInteriors.md). Absolute value and square root on the nonnegative axis preserve dimension on these sets by countable subdivision away from zero, splitting signs for absolute value.
