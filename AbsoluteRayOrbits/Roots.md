# Prescribing the roots of irreducible polynomials

Fix the universal sequence of $r$-tuples of [What one sequence can realize](Simultaneity.md), §2. Write $L_j$ for the top field at stage $j$, $N_j=[L_j: \mathbf Q]$ and
$$
S_j=\{(\sigma x_{j,1},\ldots,\sigma x_{j,r}):\sigma:L_j\hookrightarrow\mathbf C\},
\qquad
\mu_j=N_j^{-1}\sum_{z\in S_j}\delta_z.
$$
Here and below each embedding in a displayed set ranges over all field embeddings. Each coordinate separately distinguishes the $N_j$ points. Thus the coordinate projections give the simple roots of $r$ irreducible rational polynomials, matched by their common field embeddings.

## Theorem. Joint limits of sets and measures

Let $S\subset\mathbf C^r$ be nonempty compact and $\mu$ a probability. There is a subsequence with
$$
S_j\longrightarrow S\quad\text{in Hausdorff distance},\qquad
\mu_j\longrightarrow\mu\quad\text{weakly}
$$
if and only if $S$ and $\mu$ are invariant under conjugation, $\operatorname{supp}\mu\subseteq S$ and $\int z\,d\mu=\mathbf1$. One may require the same limits on the embeddings above **each** embedding of $K$, with the empirical measures normalized separately. In particular any additional compact set of outliers compatible with conjugation is allowed, even when it carries no limiting mass.

**Proof.** Necessity follows from conjugation, the exact means and eventual uniform boundedness. For sufficiency take conjugation-invariant finite nets in $S$ of mesh tending to zero. Approximate $\mu$ by atomic probabilities on them, for example by sending each point to a nearest member with a fixed tie rule. Add a vanishing proportion of uniform mass on the entire net, approximate by positive rational weights to vanishing total variation error, and symmetrize. The resulting means tend to $\mathbf1$. Translating each net by the real vector needed to correct its mean preserves symmetry and both desired limits.

Every such rational distribution occurs exactly on a finite $X_m$ over each base embedding. Choose $|G_m|$ divisible by twice a common denominator and include $i$ in the field. Such levels exist since $G$ has a quotient $\mathbf Z_p$ for each prime $p$ by the cyclotomic towers and a common refinement has order divisible by each required prime power. For real base embeddings $J$ pairs points freely, so assign conjugate labels in pairs, using even multiplicities for real labels. For nonreal bases use an arbitrary assignment on one fiber and its conjugate on the other. These are compatible continuous labels with the required means. Uniform approximation at successively later stages proves the theorem. $\square$

## Consequences for heights and leading coefficients

In one coordinate write $\nu$ for the projected measure and $T$ for the projected set. Let $P_j$ be its primitive integral irreducible polynomial with positive leading coefficient $A_j$. Along the same subsequence,
$$
\frac1{N_j}\log |P_j(w)/A_j|\longrightarrow\int\log|w-z|\,d\nu(z)
$$
locally uniformly off $T$. This follows by uniform separation from the roots on compact subsets and uniform continuity of the integrand there. Moreover
$$
\liminf_j \frac{\log A_j}{N_j}\ \ge\
\max\left\{0,-\frac12\iint\log|z-w|\,d\nu(z)d\nu(w)\right\}.
$$
Indeed the absolute discriminant is an integer at least one. Take logarithms of its expression as $A_j^{2N_j-2}$ times the product of all ordered pair distances between distinct roots. Replace each logarithm of distance by its maximum with $-M$. This increases the sum. Divide by $N_j^2$, restore the diagonal at cost $M/N_j$, and pass to the limit by weak convergence on a common compact set. Let $M$ increase to infinity by monotone convergence applied after subtraction from a constant upper bound.

In particular if $\nu$ has an atom, the logarithmic Weil height tends to infinity, since it is at least $(\log A_j)/N_j$. This includes sequences with **every absolute conjugate tending uniformly to one**. In this last case a direct bound is available. For $N_j>1$, $P_j(1)$ is a nonzero integer, so if every root lies within $\epsilon_j$ of one, then $A_j\ge\epsilon_j^{-N_j}$. Any desired rate $\epsilon_j\downarrow0$ along a relabeled subsequence can be imposed without losing the arithmetic conditions.
