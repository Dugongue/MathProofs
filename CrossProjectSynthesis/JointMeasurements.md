# Robust joint measurements from approximate conditional moments

A family of positive polynomial scores with approximately correct marginals can be converted into a joint measurement with exact uniform-noise marginals. The correction gives an explicit reduction in visibility and works for arbitrary finite-dimensional projective measurements, including unequal and zero outcome ranks.

## Theorem

Let $P_{i,b}$, $1\le i\le k,\ 1\le b\le n$, be projective measurements on $\mathbb C^d$, with $k,n\ge2$ and $d>0$. Each setting has $n$ outcomes, with $\sum_bP_{i,b}=I$. For each outcome string $a\in[n]^k$ let $X_a=\sum_iP_{i,a_i}$. Fix a real polynomial $f$ and $0\le\nu\le 1$. Define
$$
 K_a=n^{1-k}f(X_a)^2,\qquad
 M_{i,b}=\sum_{a:a_i=b}K_a,\qquad
 L_{i,b}=\nu P_{i,b}+(1-\nu)I/n.
$$
Suppose $\max_{i,b}\|M_{i,b}-L_{i,b}\|_{\mathrm{op}}\le\epsilon$. Then the family has a joint measurement whose marginals are exactly
$$
 \nu_* P_{i,b}+(1-\nu_*)I/n,\qquad
 \nu_*=\frac{\nu}{1+n(2k-1)\epsilon}.
$$
In particular its generalized visibility, defined by requiring marginal dominance over $\eta P_{i,b}$, is at least $\eta_*=\nu_*+(1-\nu_*)/n$.

If every $X_a\preceq\Lambda I$, the generalized visibility is at most $\Lambda/k$, and the uniform-noise visibility is at most $(\Lambda/k-1/n)/(1-1/n)$. These bounds are witnessed by the same finite ensemble of outcome strings.

## Proof

Set $Z=\sum_a K_a$, $R=I-Z$, and $E_{i,b}=L_{i,b}-M_{i,b}$. For each $i$, $\sum_b E_{i,b}=R$. Consequently the Hermitian correction
$$
 C_a=n^{1-k}\sum_i E_{i,a_i}-(k-1)n^{-k}R
$$
has marginal $E_{i,b}$. Indeed, the $i$-th term of the sum contributes $E_{i,b}$ at that marginal, while each of the $k-1$ other terms contributes $R/n$, which the final term cancels. Thus $K_a+C_a$ has the exact desired marginals and the family sums to $I$.

The error bound gives $\|R\|_{\mathrm{op}}\le n\epsilon$, hence $\|C_a\|_{\mathrm{op}}\le n^{1-k}(2k-1)\epsilon$. Put $s=n^{1-k}(2k-1)\epsilon$. The operators
$$
 G_a=\frac{K_a+C_a+sI}{1+n^ks}
$$
are positive and sum to $I$. Their marginals are $(L_{i,b}+n^{k-1}sI)/(1+n^ks)$, as required. Uniform-noise marginals dominate $(\nu_*+(1-\nu_*)/n)P_{i,b}$ since $I-P_{i,b}$ is positive.

For the upper bound, for any parent with effects $H_a$ and marginals $J_{i,b}$,
$$
 \sum_{i,b}\operatorname{Tr}(P_{i,b}J_{i,b})
   =\sum_a\operatorname{Tr}(X_aH_a)\le\Lambda d.
$$
Dominance of $\eta P_{i,b}$ implies the sum on the left is at least $k d\eta$, using projectivity. A uniform-noise parent at visibility $\widetilde\nu$ gives it exactly $k d(\widetilde\nu+(1-\widetilde\nu)/n)$. This proves both upper bounds.

## How the certificate uses existing results

For $f(t)^2=\sum_r \gamma_r t^r$, the marginal $M_{i,b}$ is the linear combination with coefficients $\gamma_r$ of the conditional averages of $X_a^r$ given $a_i=b$. Exact averages or operator-norm bounds for the finitely many nonzero coefficients therefore suffice. Errors can be combined by the triangle inequality with weights $|\gamma_r|$. The parent is explicitly computable from the measurement tuple and those error bounds.

For an algebraic or spectral $k$-fold unbiased tuple in the repository result, write $\lambda$ for its common largest selected-sum eigenvalue. Choose $f$ by polynomial interpolation to equal one at $\lambda$ and zero at all other common spectral values, including zero if present. Then $f(X_a)^2$ is the largest-eigenspace projection. The conditional projector identity gives $\epsilon=0$ at $\nu=(\lambda/k-1/n)/(1-1/n)$. The trace bound is attained for both visibility notions. For perturbed data, finite conditional moment error bounds and a spectral upper bound bracket the optimum and give a feasible parent at the lower endpoint.

The use of positive polynomial scores is modeled on the seven-basis degree-five parent. The exact endpoint and the spectral trace witness come from the higher-order measurement results. The correction and resulting quantitative guarantee are a written proof with no new Lean audit. [Degree-five polynomial parent](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/CompleteSevenMUBDegreeFiveParent.lean) · [Higher-order spectral parent](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/HigherOrderMeasurementsAndAlgebra/HigherOrderUnbiasedMeasurements.md) · [Arbitrary-rank selected-sum bounds](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/FourProjectiveMeasurements_ArbitraryRank_LowerBoundAndRigidity.lean).
