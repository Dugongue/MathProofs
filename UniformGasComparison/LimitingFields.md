# Coulomb fields and finite rearrangements in microscopic limits

Take Euclidean fixed-count optimizers with $N\to\infty$ and their joint limiting profile and point process $(u,\xi)$ from [Conditional insertion](ConditionalInsertion.md). Put $C=C_{\rm LO}$, $\alpha=4C/3$, $W(y)=|y|^{-1}$, and $\mu=\xi-u^3dy$. This informal note proves that the infinite configuration satisfies the exact finite rearrangement inequality below. No uncontrolled harmonic field from the remote particles is needed.

Choose a smooth cutoff $\chi$ equal to one on the unit ball and zero outside the radius-two ball, between zero and one. For dyadic $R\to\infty$ define

$$
\Phi_R(y)=\int [W(y-z)-W(-z)]\chi(z/R)\,d\mu(z).
$$

Almost surely $\Phi_R$ converges locally in $C^1$ after removing the common local point singularities, to a potential $\Phi$ normalized at zero. The origin almost surely is not an atom by the conditional intensity identity.

For any finite subset $A$ of the row put

$$
V_A(y)=\Phi(y)-\sum_{a\in A}W(y-a)+\alpha u(y)
$$

using the continuous extension at points of $A$. For every replacement $Y$ of the same cardinality with distinct points avoiding $\xi\setminus A$,

$$
\boxed{
\sum_{\{a,b\}\subset A}W(a-b)+\sum_{a\in A}V_A(a)
\le
\sum_{\{y,z\}\subset Y}W(y-z)+\sum_{y\in Y}V_A(y).
}
$$

All pair sums are unordered. The subtracted potentials exclude the old selected points from the external field on both sides.

## An estimate for the missing field

Use a subscript $n$ for finite normalized samples, with $\mu_n=\xi_n-u_n^3 dz$. Sampling by $g^4dx/F$ gives

$$
\mathbb E\int_{B_s}u_n^3\le c s^3 .
$$

Indeed the normalized ball mass is at most $c s^3\mathcal M\rho(x)/\rho(x)$, where $\mathcal M$ is the centered maximal operator. The average is bounded by $c s^3 F^{-1}\int g\mathcal M\rho\le c s^3$. The same estimate holds for $u$ by lower semicontinuity.

For fixed $R\ge8$ and $|y|\le R/2$ consider a component of the remote field, pairing $\mu_n$ against

$$
f_{R,y}(z)=(1-\chi(z/R))\partial_{y_j}W(y-z).
$$

Its Laplacian in $z$ is supported on $R\le |z|\le 2R$ and bounded by $c R^{-4}$. The source $q=-\Delta f_{R,y}/(4\pi)$ has integral zero by decay of the derivative at infinity, and $W*q=f_{R,y}$ by decay and harmonic uniqueness. To use the same insertion bound for every $y$, take $m=c_0/R$ at least the common upper bound for the masses of $q_+$ and $q_-$. Add the same nonnegative multiple of a uniform ball density to each part to reach mass $m$, then divide both by $m$. The resulting probabilities $p_0,p_1$ have sup bounds $cR^{-3}$ and support in $B_{2R}$. In particular their Coulomb difference is $f_{R,y}/m$. Compact support of the difference potential is unnecessary because the divergence construction in [Conditional insertion](ConditionalInsertion.md) uses only the two sources.

Apply (1) there with activation identically one, take $n\to\infty$ and then $\tau\downarrow0$. Using the triangle inequality to remove the shift in that estimate gives

$$
\limsup_n\sup_{|y|\le R/2}
\mathbb E\left|\int f_{R,y}\,d\mu_n\right|\le c/R. \tag{1}
$$

Indeed for fixed $R$ the two error coefficients are uniform in $y$, the original deficit tends to zero by [fixed-count monotonicity](https://arxiv.org/pdf/2608.17155), and the expected averages of $u_n$ against the inserted probabilities are uniformly bounded by the mass estimate and Hölder. The field is harmonic in $y$ there. Its expected supremum on $B_{R/4}$ has the same limsup bound by the interior mean-value estimate.

For the limiting row apply the conditional discrepancy inequality to $f_{R,y}-f_{2R,y}$, which is smooth and compactly supported. Its expected absolute pairing is at most $c/R$ by the same mass estimate. Again harmonicity gives the supremum bound on $B_{R/4}$. Since these are exactly the derivatives of the successive potential increments, summing over dyadic $R$ gives almost sure locally uniform convergence of gradients of the tails. The values are anchored at zero. On each fixed ball finitely many common singularities cancel in the tails, proving the convergence assertion.

## Passing the whole-row minimum to the limit

For the finite law write $\Phi_n^{\rm full}$ for the anchored potential of $\mu_n$ with no cutoff. For each fixed normalized ball, (1) and the harmonic estimate imply that the difference of the full and cutoff potentials tends to zero in probability in $C^1$ in the successive limits $n\to\infty$, $R\to\infty$. The difference vanishes at the origin and has no singularities on that ball.

Here are details on the joint passage. Couple a converging subsequence by Skorokhod representation in local uniform topology for densities' cube roots and vague topology for the counting measures. On a fixed ball, pick a larger ball with no limiting atom on the boundary. At fixed sufficiently large cutoff the point terms from inside the larger ball can be removed explicitly. All other terms converge in $C^1$ on the smaller ball by compact support of the cutoff, convergence of the finitely many atoms and local uniform convergence of $u_n$. The singularities of $W$ and $\nabla W$ are locally integrable against the bounded density terms. The anchor terms converge because zero is not a limiting atom. After the same subtraction of local point terms, the full fields therefore converge in probability by the tail bounds. A diagonal subsequence gives almost sure convergence on all fixed balls. Atoms are distinct by the local separation bound in [Gradient moments](GradientMoments.md).

Almost every finite row minimizes the objective of [Row Hessians](RowHessians.md). Translation and rescaling preserve the minimization, with coefficient $4C_N/3$. Subtract the contributions of the unchanged points and the common anchoring constant. This gives the displayed finite rearrangement inequality with $\Phi_n^{\rm full}$ and the corresponding finite $A_n$. Match each selected atom to its converging sequence. The canceled fields converge at the old atoms and at any fixed admissible replacements by the preceding argument. The coefficient tends to $\alpha$. On the almost sure event of local convergence and finite-row minimality the argument applies to all finite subsets and replacements.

## A local force identity

In particular at any atom $a$ where $u$ is differentiable,

$$
\nabla(\Phi-W(\cdot-a))(a)=-\alpha\nabla u(a).
$$

Conditional intensity and the local Lipschitz property give this differentiability at all atoms almost surely. The identity and the finite rearrangement inequalities constrain the joint law. They have not been shown to force a constant $u$.

## An insertion threshold

Put $S=\Phi+\alpha u$, $I=\inf_{y\notin\xi}S(y)$, and let $L$ be the supremum over atoms $a$ of the regular values $\lim_{y\to a}(S(y)-W(y-a))$, using $-\infty$ for an empty supremum. Then

$$
L\le I,\qquad 0\le\mathbb E[I\mid u]\le\alpha\inf_y u(y).
$$

The one-point rearrangement comparison gives the first assertion. For the expectation take any finite list of bounded probability densities $p_j$ supported in a common ball. In [Conditional insertion](ConditionalInsertion.md) choose the best linear gain among these kernels on every row. The same error estimate applies since the centered choice can be written as a finite sum of differences from a default kernel. In finite normalized coordinates the expected gain for the default before optimization is $-\alpha\int p_1 u_n$ when using the universal coefficient. The improvement is the nonnegative quantity

$$
\int p_1 S_n-\min_j\int p_j S_n,\qquad S_n=\Phi_n^{\rm full}+\alpha u_n.
$$

These differences are independent of anchoring. They converge in probability under the coupling above, using local integrability of the point singularities. Localize with bounded continuous profile activations cutting off the supremum on the kernel support, apply Fatou to the improvement, and then let the insertion parameter decrease to zero. This gives conditional expected improvement at most $\alpha\int p_1u$. Each anchored cutoff potential has conditional mean zero when paired with $p_1$, and the summable expected tail estimates permit passage to $\Phi$. Thus $\mathbb E[\min_j\int p_j S\mid u]\ge0$.

Exhaust the uniform densities of rational balls. Their infimum equals $I$ by continuity off the points. Monotone convergence of the improvements gives the lower bound and comparison with each single average gives the upper bound. These comparisons do not force a constant $u$.
