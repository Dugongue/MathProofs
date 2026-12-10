# Flattening barriers for the Segre border rank of the row permanent

Status: informal, written proofs, not independently audited. The conjecture $b_n=2^{n-1}$ remains open; these are limits on methods.

Let $P_n$ be the row permanent tensor with one Segre factor per row, $b_n$ its geometric Segre border rank, $\kappa_n$ its Segre cactus rank.

| Result | Status |
|---|---|
| Full exterior-algebra method: rank of multiplication by the permanent on the $n^2$-variable exterior algebra is at most $2\sum_{k\ge(n^2+n)/2}\binom{n^2}k$, so this method certifies less than $2^{n-1}$ for every $n\ge4$, asymptotically about $0.635\cdot2^{n-1}$; in characteristic 2 the homology fraction stays at least $0.365$ | proved |
| One-factor-per-row Koszul flattenings with identity or diagonal maps: rank/$d\le\sqrt{\binom nb\binom nc}\prod_i n/\sqrt{(n-p_i)(p_i+1)}$; with all degrees central, at most $2^ne^{-1+1/n}<2^{n-1}$ for $n\ge4$ | proved |
| Cactus barrier: every per-row exterior flattening with injective row maps (including Landsberg–Ottaviani and Han–Ju–Kim recursive Koszul flattenings) certifies at most $\kappa_n\le2^{n-1}$ | proved |
| $\kappa_n$ equals the least dimension of a commutative algebra with elements $a_{ij}$ and a functional evaluating permutation products to one and other products to zero; equal elements in every row force $2^{n-1}$ | proved |
| Combined published bounds: $b_n\ge\lceil H_n(t)\rceil+2b_t+\binom{n-2t}2-2$, still of order $2^nn^{-1/4}$ | corollary |

Grouped and kernel-twisted exterior maps (used for $b_5,b_6,b_7\ge60$) are not covered by the cactus barrier.

Open: is $\kappa_n=2^{n-1}$? Is the exterior multiplication rank at least $c\,2^{n^2}$ (which would give the first $\Theta(2^n)$ lower bound)? A uniform cap over all degree patterns?

See [Proof.md](Proof.md).
