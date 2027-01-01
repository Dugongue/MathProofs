# Linear recovery from arbitrary clusters of samples

The separation theorem in [A linear preparation for clocks with interval support](Clocks.md), denoted by C, yields linear formulas for reconstructing measures. One can decide how many samples to take and how close to zero to take them **before** seeing any data. Any distinct times in the window work.

## 1. What is reconstructed

Use C with $\epsilon_d=1/\log(d+2)$ for $d\ge1$. Let $\mu$ be any signed measure as there, and allow an unknown additive smooth disturbance $h$ on some $[0,\eta]$ with

$$
\sup_{[0,\eta]} |h^{(d)}|\le A^{d+1}(d!)^2/(\log(d+2))^d
\quad(d\ge1)
\tag{1}
$$

for some $A<\infty$. This includes analytic germs and Gevrey classes of order strictly below two. Write $Y=V_\mu+h$ and

$$
Z=(0,\infty)\times B\times\mathbb R^3,\qquad
\nu_s=(\Pi_s)_*(\mu|_{x\ne0}).
$$

Use the sum of ordinary distances on speed and position and a fixed compatible metric on the compact weak ball $B$. Let $\|\cdot\|_{\rm BL}$ denote the supremum of absolute integrals against tests bounded by one with Lipschitz constant at most one.

**Theorem.** There are integers $k_n$, windows $(0,\delta_n)$ shrinking to zero and formulas

$$
\widehat\nu_{n,s}=\sum_{j=1}^{k_n}Y(t_j)\,\Lambda_{n,s,j}(t_1,\ldots,t_{k_n}),
$$

with finite signed atomic measures on $Z$ as coefficients. For every admissible $\mu,h$, uniformly over every choice of distinct times in the window,

$$
\sup_{|s|\le n}\|\widehat\nu_{n,s}-\nu_s\|_{\rm BL}\longrightarrow 0,
\qquad
\limsup_n\sup_{|s|\le n}\|\widehat\nu_{n,s}\|_{\rm TV}
\le\|\mu|_{x\ne0}\|_{\rm TV}.
$$

All atoms can have nonzero input. The formulas are independent of every unknown bound in C and (1). The result concerns exact time and value samples. No bound on amplification of arbitrary measurement errors is intended.

## 2. Approximation with small coefficients

For integer $n\ge2$ use

$$
E_n=[1/n,n]\times B\times\mathbb R^3\times\{|w|\le n\},
\qquad W_n(z)=(1+|z|)^{4+1/n}.
$$

Take the Banach space of continuous functions $F$ with $F/W_n$ vanishing at infinity and norm $\|F/W_n\|_\infty$. The jets $J_d^L$ of C belong to this space. Each is bounded, and weak continuity in $x$ follows from the ordered Fourier formula. Truncate the leaf frequencies with uniformly small error by the exponential bounds. On bounded frequencies each fixed multilinear kernel is square integrable and approximable by finite sums of products of one-leaf functions. These give products of continuous linear functionals of $x$. Continuity in the other parameters is locally uniform in $x$ by the same bounds.

For $d>n$ put $b_{nd}=(d!)^2(n/\log(d+2))^d$. For every bounded continuous $\phi$ on $Z$ vanishing at input zero and every $s\in\mathbb R$, one can approximate $\phi\circ\Pi_s$ arbitrarily closely in this norm by a finite sum $\sum_{d>n} c_d J_d^L$ while making $\sum |c_d| b_{nd}$ arbitrarily small.

Indeed take the closed linear span of $(J_d^L,b_{nd}e_d)$ in the direct sum of the indicated Banach space and $\ell^1$ on these indices. If $(\phi\circ\Pi_s,0)$ is outside, Hahn–Banach and the representation of the dual of $C_0(E_n)$ give a separating measure $\sigma$ with $\int W_n\,d|\sigma|<\infty$ and a bounded sequence. Annihilating the generators gives $|V_\sigma^{(d)}(0)|\le C' b_{nd}$ for $d>n$. By C the measure is invisible. Its integral against the target must therefore vanish, a contradiction.

Substitute $d!$ times the divided difference on the first $d+1$ nodes for each derivative. On individual velocity records this converges uniformly in $E_n$ to $J_d^L$ as the window shrinks, by the divided difference mean value theorem and the uniform bound on one further derivative near zero. The latter follows from the smooth small-data bounds with bounded clocks and motion, as in C, §1. On the disturbance the substituted derivative has magnitude at most $b_{nd}$ for all large $n$, by (1) and $d>n$, once the window lies in $[0,\eta]$.

## 3. From scalar formulas to measures

Take a mesh of $[-n,n]$ with spacing at most $n^{-3}$. Put a continuous cutoff $\chi_n$ on $Z$ between zero and one, equal to one for speeds in $[1/n,n]$, inputs at distance at least $2/n$ from zero and positions of norm at most $n^3$, supported at speeds in $[1/(2n),2n]$, input distance at least $1/n$ and position norm at most $2n^3$. Partition $\chi_n$ into finitely many nonnegative continuous functions $\phi_i$ supported within distance $1/n$ of chosen points $p_i$ with nonzero input, by a partition of unity on its compact support.

At each mesh point $s'$ approximate the coefficients of

$$
\sum_i \delta_{p_i}\int\phi_i\circ\Pi_{s'}\,d\mu
$$

by §2. Choose norm errors and costs summing over all points and all indices to less than $1/n$ each. Use one plus the largest derivative order for $k_n$, and take $\delta_n\le 1/n$ small enough that the summed additional error from divided differences in the weighted norm is below $1/n$. Use a nearest mesh point for any requested $s$ in range. These are linear formulas of the stated kind.

For any fixed admissible law, eventually it is supported on $E_n$ with uniformly bounded $W_n$ integral against total variation. Hence the summed scalar errors, including those due to (1), tend to zero uniformly. The displayed ideal formula has variation at most $\|\mu|_{x\ne0}\|_{\rm TV}$ by nonnegativity. Replacing the position time $s$ by $s'$ changes bounded Lipschitz tests by at most $n^{-2}$ on $E_n$, and placing retained mass at the chosen points costs at most $1/n$ per unit of variation. Finally the omitted fraction $1-\chi_n(\Pi_{s'})$ tends to zero uniformly over the mesh for each fixed tuple with $x\ne0$, since $|z|+n|w|$ is eventually below $n^3$. Dominated convergence proves both assertions.

## 4. One choice with both recovery and rigidity

The same linear preparation can be required to satisfy [the differential and definability theorems](Rigidity.md) on all its finite-support labels. For this simultaneous claim work without the optional equal-spectrum constraint.

Indeed restrict to the open small-data region in the space of maps compact into each exponentially weighted Hilbert space, with the countable operator norms of C. This is a Baire space by completeness before imposing smallness. Finite-rank maps with smooth compact Fourier support are dense. Truncate the input coordinates by compactness in the finitely many norms under consideration, then approximate the finitely many images by smooth data, cutting away the vertical axis and using the horizontal solenoidal projection and Fourier reality. Thus the open requirements of C, §8 are dense here. The countably many open avoidance requirements of [Every time as a generator, §§2–3](../AllOrders/Germs.md) are also dense here. Their density proof starts with bounded frequency truncation and uses only finite-rank variations before optional angular completion, which is unnecessary here. Intersect the two families of open dense sets.

At this single preparation the linear formulas recover an arbitrary stationary law off zero, yet even the time integral as a function of its upper limit for **one** nonzero finite-support input cannot be defined on a bounded positive interval in the field expanded by all the named finite-support traces. The use of a limit matters. In fact the integral between two fixed positive times can be estimated for each such input by integrating a continuous test of the recovered point mass. Use the test on the compact ball obtained by integrating each input's trace at unit speed and fixed position, ignoring the other coordinates. Continuity follows from compactness of the preparation and continuous dependence of the flow. Continuous tests on the compact ball are uniformly approximable by Lipschitz tests, so the two bounds of §1 suffice.
