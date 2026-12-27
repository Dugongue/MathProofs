# Near-optimal expanding windows in a microscopic limit

Let $C=C_{\rm LO}$ and $U=-e_{\rm UEG}$. Take a joint limit $(u,\xi)$ from Euclidean optimizers with counts tending to infinity, using the normalization in [Conditional insertion](ConditionalInsertion.md). Write $\nu$ for the law of $u$, and $Q_u$ for the conditional law of $\xi$ given $u$. Its intensity is $u^3 dz$. We use the continuous representatives of [Gradient moments](GradientMoments.md).

**Window theorem.** Let $P$ be the cell containing zero in an independent stationary isotropic Poisson plane partition at time uniformly distributed on a logarithmic scale in $[1,2)$. Normalize the separation rate of two points to their distance. For $\nu$-almost every $u$ and almost every such polytope $P$,

$$
\lim_{j\to\infty}\frac{H_{2^jP}(Q_u)}{\int_{2^jP}u^4}=C. \tag{1}
$$

Here $H_B$ is the ordinary Euclidean gain of the law restricted to $B$, with random count. The same polytope is dilated throughout. This result requires no periodicity.

We also prove that if $u$ and its conditional rows have a common period lattice, the conditional law on that torus attains $C$. Periodicity of the intensity alone yields a necessary inequality involving only the density in a single period. These are informal results and leave the unrestricted comparison open.

## A random stopping rule using the largest density in a cell

Fix an original optimizer with cube-root density $g$, $F=\int g^4$, count $N$ and ratio $C_N$. Set $p=15/4$ and $m=(\mathcal M(g^p))^{1/p}$ using the centered maximal operator. Then $\int m^4\le cF$. For every $y$ with $g(y)>0$ the radius $s=s(y)$ defined by

$$
s^{3/4}\int_{B_s(y)}g^p=1
$$

satisfies $s\le c/g(y)$ by [Gradient moments](GradientMoments.md). In particular

$$
m(x)^p\ge \frac{c\,s^{-3/4}}{(|y-x|+s)^3}. \tag{2}
$$

Use the Poisson process of [Gradient comparison](GradientComparison.md) and test the active cells at times $t=2^{k+a}$, $k\in\mathbb Z$, for one independent uniform $a\in[0,1)$. For a parameter $R\ge2$, freeze each active cell $B$ at a test with probability

$$
\min\left(1,\left(\frac{Rt}{\sup_B g}\right)^\epsilon\right),\qquad \epsilon=1/40,
$$

using independent coins, with probability one for zero supremum. The rule starts unambiguously on the compact support. Eventually toward time zero no planes meet its hull, and the probabilities for the single relevant cell have summable early tail. One can preassign the coins on the unrestricted tessellations. All cells freeze at latest when $Rt\ge\sup g$.

For the freezing time $\tau_x$ at a point of positive density we claim

$$
\mathbb E\tau_x\le cR^{-1/5}m(x).
$$

If the cell remains active after time $t$ at a test, it contains a point $y$ with $g(y)>Rt$. Thus $s(y)\le c/(Rt)$, and by (2) its diameter $D$ satisfies

$$
D+c/(Rt)\ge c'(Rt)^{1/4}m(x)^{-5/4}.
$$

For $t\ge c_0 R^{-1/5}m(x)$ with sufficiently large $c_0$, the additive term is at most half the right side. By the unrestricted cell diameter tail the probability of remaining active is at most $c\exp(-c' R^{1/4}(t/m(x))^{5/4})$. Dyadic summation proves the claim uniformly in the grid phase.

The gain loss is at most $\frac12\int g^3\mathbb E\tau_x\le cR^{-1/5}F$, by the plane intensity identity. Put $\delta(B)=C-H_B/\int_Bg^4$ for cells of positive mass. These deficits are nonnegative by the random-count inequality. Sampling $x$ proportionally to $g^4$ gives

$$
\mathbb E_{x,\rm cuts}\delta(B_x)\le C-C_N+cR^{-1/5}. \tag{3}
$$

## Sampling the prescribed scale

Given $x$, select the last test $t$ strictly below $g(x)/R$. Thus $tR/g(x)\in[1/2,1)$ and earlier tests have probabilities bounded above successively by $2^{-\epsilon},2^{-2\epsilon},\ldots$ since their cells contain $x$. Conditional on the plane history and grid phase, survival to the chosen test has probability at least the positive product $\prod_{k\ge1}(1-2^{-k\epsilon})$. At the selected test the chance of freezing is at least $2^{-\epsilon}(\sup_{B}g/g(x))^{-\epsilon}$.

In normalized coordinates the unrestricted selected cell therefore has the distribution $2RP$ before conditioning on survival, with $P$ as in the theorem. Indeed its normalized time is $t/g(x)$ and $2Rt/g(x)$ has the specified logarithmic law independent of $x$. With $u_x(z)=g(x+z/g(x))/g(x)$, (3) gives

$$
\mathbb E_{x,P}\left[
(\sup_{2RP}u_x)^{-\epsilon}
\left(C-\frac{H_{2RP}(Q_{n,x})}{\int_{2RP}u_x^4}\right)\right]
\le c(C-C_N+R^{-1/5}). \tag{4}
$$

Here $Q_{n,x}$ denotes the law of the normalized row at fixed $x$ for the current member of the sequence.

For a fixed bounded polytope $P$ containing zero in its interior, the liminf of the expected integrand over $x$ dominates the analogous expectation over $u$ with $Q_u$. In fact under a joint Skorokhod coupling the profiles converge locally uniformly, and atoms in the window converge since its boundary has zero intensity. Local separation and counts are uniformly controlled whenever the profile supremum on a slightly larger ball is bounded, by [Gradient moments](GradientMoments.md). First multiply by continuous cutoffs imposing this bound and a positive lower bound on the denominator. On these cutoffs the pair sum is uniformly bounded, and the Hartree integral converges. The cutoffs depend only on the profile, so expectations of the pair sum give exactly the desired conditional quantities. To justify removing cutoffs for a lower-limit inequality, use nonnegativity of the conditional deficits. This proves the needed liminf bound even without uniform integrability of the uncut pair sums. Fatou in $P$ now gives

$$
\mathbb E_{\nu,P}(\sup_{2RP}u)^{-\epsilon}
\left(C-\frac{H_{2RP}(Q_u)}{\int_{2RP}u^4}\right)
\le c R^{-1/5}. \tag{5}
$$

For almost every limiting profile there is a finite $A(u)$ such that $\sup_{B_L}u\le A(u)(1+L)^4$ simultaneously for all $L\ge1$. Indeed $m(x)/g(x)$ is bounded in probability under the sampled centers by its fourth moment. In normalized units where $g(x)=1$, for points $y$ with normalized value at least one, (2) and the bound on $s(y)$ give this polynomial estimate with a uniform constant whenever the normalized maximal function is bounded. Pass to closed sets under local uniform convergence and exhaust the constants.

Multiply (5) by $R^{4\epsilon}$ and sum over dyadic $R$. Since $4\epsilon<1/5$, the sum is finite. For each fixed bounded $P$ the multiplier $R^{4\epsilon}(\sup_{2RP}u)^{-\epsilon}$ is bounded below by a strictly positive number depending on $u,P$. This proves (1).

## Consequences under a period lattice

Fix a profile in the common full-measure set for (1), the conditional intensity and discrepancy identities, local separation and positivity. Suppose $u$ is periodic under a lattice $\Gamma$ with fundamental parallelepiped $Q$ of volume $V$. Put $\rho=u^3$, $m=\int_Q\rho$, and $F_Q=\int_Q u^4$. Then

$$
CF_Q\le U m^{4/3}/V^{1/3}+D_\Gamma(\rho). \tag{6}
$$

Here $D_\Gamma$ is the half Hartree form of the mean-zero periodic Coulomb kernel. Only the intensity is assumed periodic in (6).

We first extend (1) of [Folded densities](FoldedDensities.md) to bounded random counts in a fixed period cell. For rational count probabilities tile a large torus of $k^3$ cells with the prescribed proportions of count types by uniformly permuting them, then sample independently conditional on types. Choose $k$ divisible by the denominators. The aggregate count is fixed. Relative to independent counts, the pair energy changes by

$$
-\frac{1}{k^3-1}\sum_l p_l\left[
 D_{k\Gamma}\left(\sum_a g_{l,a}\right)-k^3 D_{k\Gamma}(g_{l,1})
\right],
$$

where $p_l$ are the count probabilities and $g_{l,a}$ the translates of conditional density minus mean density. This follows by sampling without replacement. Positivity of the periodic Hartree form bounds the increase above by $O(1)$ for fixed cell law, since the single-copy terms converge to free-space energies. Thus the change costs at most $o(1)$ per copy in the upper gain estimate. The remaining argument of [Folded densities](FoldedDensities.md) is unchanged, and approximation of finitely many count probabilities proves the extension.

Center $Q$ at zero. For each small $\delta>0$ the event $(1-\delta)Q\subset P\subset Q$ has positive probability up to null boundaries. Require no plane hitting the inner box, and one plane in each small open set of planes near the faces of $(1-\delta/2)Q$ so the enclosing intersection lies inside $Q$. Choose a polytope in this event satisfying (1). Fill $2^j Q\setminus 2^j P$ independently with intensity $\rho$ and nonnegative gain. For example round its mean count between adjacent integers and sample independently with density proportional to $\rho$ there. This has count variance at most the mean, as required. The restricted original count is bounded for fixed $j$ by local separation. The enlarged intensity is periodic across the $2^{3j}$ primitive cells. The random-count folding bound on the large cell gives an upper bound of $2^{3j}$ times the right side of (6). Divide by $2^{3j}$, use (1) and periodic averaging, then let $\delta\downarrow0$.

For example if the period lattice is scaled BCC and $m\le1$, the [primitive-cell estimate](BCCTranslations.md) gives $D_\Gamma(\rho)\le1.44m^{2/3}(F_Q-m^{4/3}/V^{1/3})$. Since $C\ge U>1.44$, (6) forces constancy and $C=U$ for any such profile satisfying the window theorem.

## When the rows also repeat

If $Q_u$ is supported on configurations periodic under the same lattice $\Gamma$, their common-period law attains the periodic ratio $C$. First the particle count per period equals $m$ almost surely. Indeed the [conditional discrepancy inequality](ConditionalInsertion.md) applied to $\varphi(\cdot/R)$ for a smooth compactly supported function of nonzero integral gives expected absolute discrepancy $O(R)$ since $u$ is bounded. Divide by $R^3$ and apply periodic averaging and Fatou. Thus $m$ is an integer.

Choose windows $B=2^jP$ satisfying (1). For a smooth radial probability density $\kappa_s$ supported on a ball of radius $s$ by scaling a fixed density, put $\mu=\xi-\rho\,dx$. With $D$ the free-space half Hartree form, Newton's theorem gives

$$
H_B\le D(\kappa_s)\int_B\rho
-\mathbb E_{Q_u} D(\kappa_s*(1_B\mu))+O(s^2|B|).
$$

Indeed smearing only lowers pair repulsion and the density Hartree loss is at most a constant times $\|\rho\|_\infty^2 |B|s^2$ since the kernel difference vanishes beyond $2s$ and is bounded by inverse distance.

For each periodic row,

$$
\liminf_{j\to\infty}\frac{D(\kappa_s*(1_B\mu))}{|B|}
\ge V^{-1}D_\Gamma(\kappa_s*\mu).
$$

To see this, in the free-space variational lower bound $D(f)\ge\int f v-\int|\nabla v|^2/(8\pi)$ take the periodic potential of $\kappa_s*\mu$ multiplied by a cutoff vanishing within distance $s$ of the boundary and outside $B$, equal to one farther than $s+1$ inside, with bounded gradient. On its support the smeared source agrees with the periodic source. The boundary layer volume is $O_{s,P}(2^{2j})$, negligible by boundedness of the smoothed potential and gradient for fixed $s$. Periodic averaging yields the inequality.

Apply Fatou to the nonnegative energies. Let $s\downarrow0$. In the periodic Hartree form each diagonal point contributes $D(\kappa_s)+b_\Gamma/2+o(1)$ with $b_\Gamma$ the regular part of the periodic kernel. The off-diagonal terms converge by uniform separation for this bounded periodic profile, and the mixed and background terms by bounded density. The divergent self terms cancel. Since the expected intensity is $\rho$, we get

$$
C F_Q\le D_\Gamma(\rho)-\mathbb E_{Q_u}\sum_{i<j}G_\Gamma(X_i-X_j)-m b_\Gamma/2.
$$

The reverse bound is the periodic comparison of [Periodic optimizers](PeriodicOptimizers.md). This proves attainment without assuming any particular lattice shape. Neither periodicity nor a classification of all periodic maximizers follows from this argument.
