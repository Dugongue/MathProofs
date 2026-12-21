# Local random affine copies at changing resolutions

This test allows the number of copies intersected at one stage to grow. It trades that number against the continuity in measure of the host and the local frequencies of the good bases. Compare [theopavlove's countable-piece argument, note 2496164](https://lefttosolve.com/p/Erdos120.erdos_120.R1.H2), the [digit-track construction in notes 2494994 and 2495003](https://lefttosolve.com/p/Erdos120.erdos_120.R2.H2), [fixed-base powers](FibrePowers.md) and [sparse coincidences](SparseCoincidences.md). We give a sufficient condition and do not assume a universal rate of continuity for arbitrary measurable sets.

Let $E\subset[0,1]$ be compact of positive measure, $A$ bounded and infinite, $a\in\overline A$ and $U=A-a$. Define
$$
 S_y(I)=\{t\in I:y+tU\subset E\},\qquad
 I_n=\{t:1/n\le |t|\le n\}.
$$
Put
$$
 \Omega_E(\sigma)=
 \sup_{1\le s\le1+\sigma,\ |z|\le 2\sigma}
 |\{x\in E:sx+z\notin E\}|.
$$
This tends to zero as $\sigma\downarrow0$ by approximating the indicator in $L^1$ by continuous compactly supported functions.

**Theorem.** For each $n$ let $0<\sigma_n\le1$, $r_n>0$, $M_n,m_n,B_n$ positive integers and $0<\alpha_n\le1$. Suppose there are Borel sets $Y_n\subset E$ such that $S_y(I_n)$ is covered by $M_n$ intervals of length $r_n$ for each $y\in Y_n$. Assume
$$
 \sum_n B_n\Omega_E(\sigma_n)<\infty,\quad
 B_n\alpha_n\ge16m_n,\quad
 M_n\left(\frac{6n M_n r_n}{\sigma_n}\right)^{m_n}\le\frac14
$$
eventually, with the sum condition interpreted on any tail. Suppose
$$
 W=\limsup_n
 \{y\in Y_n: \ |[y-\sigma_n,y+\sigma_n]\cap Y_n|
 \ge2\alpha_n\sigma_n\}
$$
has positive measure. Then $A$ fails measure universality.

**Proof.** At stage $n$ choose $B_n$ independent maps $h(w)=sw+z$ with $s$ and $z$ uniform and independent in the ranges defining $\Omega_E(\sigma_n)$. Stages are mutually independent. For fixed $y\in[0,1]$ write $v=h(y)$. On the rectangle
$$
 1\le s\le1+\sigma_n,\qquad |v-y|\le\sigma_n
$$
the joint density of $(s,v)$ equals $1/(4\sigma_n^2)$ by the change of variables, since $|v-sy|\le2\sigma_n$.

Fix a $y$ satisfying the displayed density condition at this stage and belonging to $Y_n$. A visit is a map with $|v-y|\le\sigma_n$ and $v\in Y_n$. Its probability is at least $\alpha_n/2$. The mean count is at least $8m_n$ and variance at most the mean. By Chebyshev's inequality the probability of fewer than $m_n$ visits is at most $8/49<1/4$. Given the visit indices and visited bases, the visiting slopes remain independent uniform variables.

Consider a common scale $t\in I_{n/2}$ such that $y+tU\subset E$ and $v+stU\subset E$ at every visit, writing $I_{n/2}=\{2/n\le|t|\le n/2\}$. Then $t\in S_y(I_n)$ and $s t\in S_v(I_n)$ at each visit. From each of the $M_n$ covering intervals at $y$ that meets $I_{n/2}\cap S_y(I_n)$ take a point $t_0$ of that intersection. For one of these points $|t-t_0|\le r_n$. Thus $s t_0$ is in a $2r_n$ expansion of one of the intervals at $v$, with total length at most $5M_n r_n$. For a fixed $t_0$, the conditional probability is at most $5n M_n r_n/\sigma_n$ by $|t_0|\ge2/n$. The bound is uniform in visited bases. No measurable choice of covers is needed, as one can bound each section separately. The common-scale events are measurable by projection of compact scale conditions and splitting according to the finite visit list.

On at least $m_n$ visits use the first $m_n$ and a union bound over $t_0$. The probability of any common scale, counting too few visits as automatic failure of the test, is less than $1/2$. Consequently for every fixed $y\in W$ almost surely infinitely many stages rule out the entire current band at $y$. Indeed the eligible indices for this $y$ are fixed and the trials independent. By Fubini almost surely this holds for almost every $y\in W$.

Intersect $E$ with $h^{-1}(E)$ for every sampled map on a sufficiently late tail. The expected loss is at most the corresponding tail of the convergent series. Choose an outcome losing less than $|W|/2$ and having the almost sure property above. In the intersection take a positive-measure compact subset of the successful bases in $W$. A copy there would have its base there by closedness and $0\in\overline U$, and would give a common scale at that base in every sufficiently late band. This is impossible. $\square$

**A direct parameter choice.** Suppose $\theta_n=6n M_n r_n/\sigma_n<1$. Then one can take
$$
 m_n=\left\lceil\frac{\log(4M_n)}{\log(1/\theta_n)}\right\rceil,
 \qquad B_n=\lceil 16m_n/\alpha_n\rceil.
$$
Thus even when $|Y_n|$ tends to zero it is enough to have the local return condition and summability with these explicit budgets. The use of visits costs a factor proportional to $1/\alpha_n$ in the number of sampled maps, avoiding a requirement that *all* maps hit the same rare class. Neither Hausdorff dimension zero alone nor ordinary continuity of $\Omega_E$ guarantees the joint hypotheses.
