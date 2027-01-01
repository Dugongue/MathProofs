# The cost of reproducing two position readings

Use six equal masses in space, total mass and gravitational constant one, with independent standard Gaussian initial positions and velocities. At time one let $s$ be the survival probability and $a(r)$ the probability of survival with **all** positions in the cube of radius $r$ in the maximum norm. Set $\Delta(r)=s-a(r)$. Throughout, $r$ is a positive integer.

Condition on survival. Choose two different bodies and let $P$ be the joint distribution of the integer parts of the absolute values of their first position coordinates. The same result holds if each observer further applies the word decoder of [OpenAI, *Universal computation and algorithmic randomness in Newtonian gravity*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf) (IV).

## A common approximation law

Take the least error, understood as an infimum, in each of four models.

* $E_r$ uses total variation distance to probability matrices of ordinary real rank at most $r$. Rank is the supremum of the ranks of finite submatrices.
* $C_r$ uses total variation distance to mixtures of at most $r$ product probabilities.
* $Q_r$ uses total variation distance to outcome laws of local measurements on a shared pure state of Schmidt rank at most $r$, without extra shared randomness.
* $H_r$ uses squared Hilbert space distance from the unit vector with coefficients $\sqrt{P_{ij}}$ to vectors of Schmidt rank at most $r$, allowing subunit norm.

**Theorem.** For all four errors there are positive two-sided constant bounds

$$
E_r\asymp C_r\asymp Q_r\asymp H_r\asymp\Delta(r).
$$

For each model the oracles that can give a sufficient rank at every accuracy $2^{-k}$ are exactly those computing the halting set. This also holds for one bound required to work in all four models. Ordinary real rank here allows arbitrary signs in the factors.

[OpenAI, *Newtonian explosions and superlinear escape in the semiclassical limit*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Newtonian-explosions-and-superlinear-escape-in-the-semiclassical-limit-December-29-2026/paper.pdf) (V), Theorem 13.1, identifies the information needed to control $\Delta$. Theorem 12.3 and Corollary 12.4 there concern the evolved quantum state. The two-sided result here concerns the joint classical law and its canonical square-root vector. We give a separate one-sided consequence for the actual state below.

## Upper bounds

Restrict to the cube and normalize. The total variation cost is at most $\Delta(r)/s$. The first coordinate has at most $r$ bins there, since the faces have zero probability. A law on at most $r$ rows is a mixture of at most $r$ products by conditioning on the row. Such a mixture is obtainable by measuring shared Schmidt labels with the mixture weights and then sampling locally. For the square-root vector simply omit rows beyond the retained list. Its squared error is at most $\Delta(r)/s$. Coarsening the labels by the decoder preserves these arguments.

## A diagonal inequality

For any finite collection of disjoint row classes and disjoint column classes, pair them by labels $i$. Write $q_i$ for the mass of the paired rectangles under a competing law. In each probability model,

$$
\sum_i\sqrt{q_i}\le\sqrt r .
$$

For ordinary rank, include remainder classes and form the finite coarsened matrix $B$. It has rank at most $r$ by finite truncation and closedness of the rank bound. With row and column sums $u_i,v_j$, the matrix $M_{ij}=B_{ij}/\sqrt{u_i v_j}$, zero at a vanishing denominator, is a contraction. Indeed Cauchy–Schwarz under the joint law bounds its bilinear form by the product of Euclidean norms. Its trace is at most $r$ by the singular value bound. Thus

$$
\left(\sum_i\sqrt{B_{ii}}\right)^2
 \le \left(\sum_i M_{ii}\right)\left(\sum_i\sqrt{u_i v_i}\right)\le r .
$$

Product mixtures satisfy the same rank bound. For local measurements with effects $F_i,G_i$, apply $\sqrt{F_i}\otimes\sqrt{G_i}$ to each term of a Schmidt decomposition. For each unit product term the sum of the resulting norms is at most one by Cauchy–Schwarz and the effect sums. The sum of the Schmidt coefficients is at most $\sqrt r$. This argument works also for subunit vectors and orthogonal class projections. For $H_r$ one may restrict to subunit vectors by radial projection.

## Encoding an entire remainder

By IV, Corollary 1.2, choose a universal prefix-free machine $U$ with halting probability $s$. For each halting program $p$ let $T(p)$ be a computable enumeration stage of its halt, padded to be at least $|p|+1$, with effectively finite stages. Use a **single** prefix-free machine accepting $pz$ for each such $p$ and every string $z$ of length $T(p)$, and printing the whole word $pz$. Prefix-freeness follows first from that of the programs and then from the fixed length within a program.

By IV, Proposition 4.4(i), as used in V, Section 12.5 for simultaneous readings, both observers decode each such word together with probability at least

$$
w_{pz}=c\,2^{-|p|-T(p)}
$$

for one $c>0$ independent of both indices. In fact the signals lie in a common compact region on which the Gaussian density has a positive minimum. Restricting to these surviving signals and conditioning costs at most a fixed factor. The integer bins determine the decoder exactly.

For a finite selection of these labels with $T(p)\ge m$, put $a_i=\sqrt{w_i}$ and $b_i=\sqrt{q_i}$. In total variation the error is at least the sum of the positive deficits $(a_i^2-b_i^2)_+$. For the vector error it is at least the sum of $(a_i-b_i)_+^2$ by orthogonality and the reverse triangle inequality. Both are bounded below by $\sum_i(a_i^2-2a_i b_i)$. Use the diagonal inequality, then take the supremum over finite selections. Each error is at least

$$
c\sum_{T(p)\ge m}2^{-|p|}-2\sqrt{cr\,2^{-m}} .
$$

Take $m=3\lceil\log_2(r+1)\rceil$. The subtracted term is $O(1/r)$. The sum is the error of a computable nondecreasing approximation to $s$. By the equal-limit case of IV, Lemma 7.5, its ratio to $\Delta(r)$ tends to one. V, Theorem 13.1, gives $1/r=o(\Delta(r))$. This proves the lower bounds.

A sufficient rank function now gives a detector modulus by a fixed shift of accuracy and enlargement to cover the finite initial range of the estimate. The errors decrease, so enlarging a sufficient rank is harmless. Conversely the upper bounds and a fixed positive rational lower bound on $s$ convert a detector modulus into ranks. These reductions may hardcode constants. V, Theorem 13.1(ii), proves the degree claim.

## What follows for an evolving pure state

Assume the pure states of V, Theorem 12.3, with the Gaussian initial limit above. Let $J$ be a nonempty compact subset of the positive time axis. Write $d_{A,r}$ for the distance to Schmidt rank at most $r$ across particle cut $A$. Then for all sufficiently large $r$,

$$
\liminf_{\hbar\downarrow0}\ \inf_{t\in J}\ \min_A
 d_{A,r}(\psi_\hbar(t))^2\ \ge\ c_J\Delta(r)
$$

for a positive constant $c_J$. Here the minimum is over nontrivial cuts.

Indeed use the same machine on a compact positive interval containing $J$. IV, Proposition 4.4(i), supplies the signal on the interval. The open band interiors and the compactness argument in V, proof of Theorem 12.3, give the diagonal lower bounds with a common smaller constant for every **fixed finite** list, uniformly for small enough $\hbar$, all times and all choices of one particle on each side. Use the vector argument on these local projections. Take the lower limit first, then the supremum over finite lists. The same remainder comparison applies. Consequently even a rank bound for this favorable lower limit would compute the halting set. No upper bound or existence of such an accuracy function for the evolving states is asserted.
