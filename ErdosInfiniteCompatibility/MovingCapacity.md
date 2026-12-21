# Infinite compatibility for Poisson holes and nonlinear motions

Take the shared Poisson interval model of [Scale capacity](ScaleCapacity.md), with arbitrary finite length budget $\lambda$ and closed remainder $F$. Fix a compact interval $I$ and countably many real continuous motions $u_i:I\to\mathbb R$. Suppose there are constants $C\ge1$, $\beta>0$ and bounded positive amplitudes $a_i$ with
$$
 m=\sup_{r>0}\#\{i:r\le a_i<2r\}<\infty,\qquad
 |u_i(s)|\le C a_i.
$$
Let $\nu$ be a probability on a compact $S\subset I$ with no atoms. Assume the uniform small interval estimate
$$
 \nu\{s: |u_i(s)-z|\le \delta a_i\}\le C\delta^\beta
 \qquad(i\ge1,\ z\in\mathbb R,\ 0<\delta<1).
 \tag{1}
$$
For the dimension statement below also assume $\nu(J)\le C|J|^\gamma$ for all intervals $J$, with $\gamma>0$.

**Theorem.** For almost every realization, for Lebesgue-almost every $x\in F$, for arbitrarily small $v>0$ the parameter set
$$
 R_{x,v}=\{s\in S:x+v u_i(s)\in F\text{ for every }i\}
$$
is nonempty. Under the additional bound it has Hausdorff dimension at least $\gamma$ for arbitrarily small $v$. One may restrict $v$ to any fixed sequence tending to zero.

For example, use one list for any finite collection of geometric-gap sequences with arbitrary fixed nonzero coefficients and motions $u_i(s)=\pm a_i s$, $s\in[1,2]$. The common scales have dimension one. In this linear example one may instead prescribe any compact scale set of positive dimension, obtaining that same dimension as a supremum over arbitrarily small bands by taking Frostman measures with exponents increasing to its dimension. Normalized uniformly bi-Lipschitz motions satisfy (1) as well. All these are statements for fixed data, with countably many choices allowed simultaneously.

## Overlap of observations at every length

Condition on retention of a fixed $x$. The remaining intervals are an independent Poisson process restricted to starts not covering $x$. By translation take $x=0$. At length $\ell$, let $U_s(\ell)$ be the set of starts hitting at least one $v u_i(s)$ but missing zero. Put
$$
 D_\ell(s,t)=|U_s(\ell)\cap U_t(\ell)|/\ell .
$$
A crucial estimate, uniform in $v,\ell$, is
$$
 (\nu\times\nu)\{D_\ell>z\}\le C_1\exp(-c_1 z)
 \qquad(z\ge0)
 \tag{2}
$$
for constants $C_1,c_1>0$. In fact bound the intersection by contributions from the shells
$$
 2^k\ell\le v a_i<2^{k+1}\ell,\qquad k\ge0.
$$
Smaller amplitudes give starts in a set of total length at most $2C\ell$ after removing starts covering zero. Each shell contributes at most $m$ in normalized length. For a contribution from shell $k$ we need
$$
 |v u_i(s)-v u_j(t)|\le\ell
$$
for some $i$ there and some $j$. For $k\ge4$ the chance that $|v u_i(s)|\le 2^{k/2}\ell$ is at most $C2^{-\beta k/2}$. Otherwise a match requires $v a_j\ge 2^{k/2-1}\ell/C$. For fixed $s$, by (1) the total probability of matches among those $j$ is at most a constant times $2^{-\beta k/2}$ by summing the geometric series over amplitude shells (increase the constant for small $k$). Thus the chance of any contribution at levels $k\ge h$ is $O(2^{-\beta h/2})$. This proves (2). It counts even coincidences between different indices. No separation of the ranges of motions is used.

## Removing common large holes

There is a subtlety when using (2) close to the dimension endpoint. We detail how to obtain one scale with the full exponent. For fixed $v$, lengths above any cutoff $d>0$ have
$$
 D_\ell(s,t)\le 2 C v \sup_i a_i/d
$$
by the bound on the span of all displacements after removing starts covering zero. Put
$$
 H_v(s,t)=\exp\left(\int D_\ell(s,t)\,\lambda(d\ell)\right).
$$
For any finite $p>0$ the $p$-th moment of $H_v$ is finite. Indeed choose $d$ so that $p\lambda((0,d))<c_1/2$. Apply Jensen to normalized $\lambda$ on $(0,d)$ and then use (2), with the large lengths bounded as above. A zero small-length mass needs no estimate.

Moreover $\int H_v\,d\nu\,d\nu\to1$ as $v\to0$. The exponential for lengths at least $d$ tends uniformly to one. On smaller lengths Jensen bounds the integral of the exponential by $1+O(\lambda((0,d)))$ uniformly in $v$, by (2) and $e^{m z}-1\le m z e^{m z}$ for $m,z\ge0$. Now send $d$ to zero.

## A measure on the common solutions

Keep only lengths $\ell\ge1/n$, and let $G_n(s)$ be the event that all the motions pass those tests. Its probability is positive since the displacements are bounded and only finitely many such holes meet the bounded range almost surely. Define
$$
 \mu_n(ds)=\frac{1_{G_n(s)}}{\Pr(G_n(s))}\nu(ds)
$$
under the conditioning at zero. Integrals against bounded continuous functions are martingales by independence of the new layers. The two-point retention ratio is bounded above by $H_v$ by the Poisson void formula. Thus the total masses have bounded second moments, and the measures converge weakly almost surely to a random finite measure $\mu$. Indeed use martingale convergence on a countable dense family of continuous functions including the constant one and boundedness of masses on each convergent path. The mass converges in $L^2$ as well. Its expectation is one and its second moment at most $\int H_v\,d\nu\,d\nu$.

All the success sets are closed and decreasing, so $\mu$ lives on $R_{0,v}$. Under the interval bound, for each $0<\alpha<\gamma$ choose a Hölder exponent $q>1$ with $\alpha q<\gamma$. The function $|s-t|^{-\alpha}$ is in $L^q(\nu\times\nu)$ by summing dyadic annuli. Hölder's inequality and the moment estimate therefore bound the expected $\alpha$-energy of $\mu_n$ uniformly. Truncate the kernel at increasing constants and pass to the limit to see that $\mu$ has finite $\alpha$-energy almost surely. Taking countably many $\alpha\uparrow\gamma$ gives dimension at least $\gamma$ whenever the mass is positive.

By Cauchy–Schwarz the conditional probability of positive mass is at least $(\int H_v\,d\nu\,d\nu)^{-1}$, which tends to one. Hence the events occur infinitely often with conditional probability one along the specified sequence, without any independence across $v$. Integrate over the base on each bounded interval. All tests can be made on measurable events of convergence, positive mass and bounded truncated energies, since interval hits and the integrals defining the normalized measures are measurable in the process and the base. This gives the asserted almost sure statement.

Intersecting the host with a bounded closed interval preserves the conclusion away from its endpoints for sufficiently small $v$. The result concerns typical realizations of these shared random holes. It does not imply that any pattern occurs in every measurable host of positive length.
