# Local connectivity, satellite geometry and dimension

Write $M=\{c\in\mathbb C:(f_c^n(0))_{n\ge0}\text{ is bounded}\}$ for $f_c(z)=z^2+c$. The MLC conjecture asserts that $M$ is locally connected at every point.

**Status.** These are written mathematical arguments. The global deduction below is conditional on specified estimates from Manvir Jaswal's December 2026 preprints. [Jaswal's assembly](https://hexagonmath.org/pdf/2612.06189v1) already claims MLC. We give the dependencies explicitly and do not claim an independent resolution or a verification of the analytic estimates in those preprints.

| Result | Inputs beyond the classical literature |
| --- | --- |
| [Uniform shrinking with finitely many exceptional periods, a two-level angle criterion and a conjugacy-orbit diameter test](Towers.md) | None of the December preprints |
| [Uniform quasiconformal shapes and separation of nonadjacent components](Geometry.md) | [Nearly neutral cycles](https://hexagonmath.org/pdf/2612.06494v1) |
| [A finite satellite alphabet of dimension greater than one](Dimension.md) | Nearly neutral cycles |
| [Dimension exactly one for satellite chains of divergent geometric mean denominator](Dimension.md) | Nearly neutral cycles and unbounded satellite shrinking |
| Uniform shrinking of all high-period copies and global MLC below | Primitive size and satellite record estimates |

## From three size estimates to uniform shrinking

Use maximal tuning words as in [Shrinking tests](Towers.md). Here are the external estimates we use.

1. For a primitive copy $N$ with main component $H$, $\operatorname{diam} N\le C s_H$, where $s_H$ is conformal radius at its center. This follows from [Jaswal, The size of primitive copies, Theorem 1.1](https://hexagonmath.org/pdf/2612.06496v1).
2. In a pure satellite nest starting at $M$, let $p=q_j$ be a sufficiently large strict record among the successive denominators, $j\ge2$, let $t_j$ be the signed rotation in $(-1/2,1/2]$, and let $H$ be the preceding component. For absolute $0<\theta<b<1$, if $q_{j-1}<p^\theta$ or $|t_j|\ge p^{-b}$, then $\operatorname{diam} N_j\le C p^{-9/10}s_H$. This is the diameter consequence of [Jaswal, Satellite parameters, Theorem 1.2](https://hexagonmath.org/pdf/2612.06501v1#page=3).
3. If $q_{j-1}\ge p^\theta$ and $|t_j|\le p^{-\theta}$, then $\operatorname{diam} N_j\le C s_H/\lfloor p^{\theta/2}\rfloor$ by [Theorem 1.3 of the same preprint](https://hexagonmath.org/pdf/2612.06501v1#page=4). We use the same $\theta$ and increase the record threshold as needed.

**Conditional theorem.** Given these three estimates, for every $\varepsilon>0$ only finitely many small copies have diameter at least $\varepsilon$. In particular

$$
\lim_{P\to\infty}\sup_{\operatorname{period}(N)\ge P}\operatorname{diam}N=0
$$

and $M$ is locally connected.

**Proof.** Suppose there were infinitely many such copies. Their words form a prefix-closed tree after adjoining its root. Each vertex has only finitely many children in the tree by the null-family argument of [Section 1](Towers.md#1-uniformity-with-finitely-many-unrestricted-periods). König's lemma produces an infinite path along which every diameter is at least $\varepsilon$.

For distinct main components the Koebe quarter disks of radii $s_H/4$ are disjoint in $|c|\le2$. Thus $\sum_H s_H^2\le64$. Estimate 1 rules out infinitely many primitive levels on the path. Remove the finite prefix ending at its last primitive level, or the empty prefix if there is none. The remaining nest starts at $M$ and is purely satellite. If it shrinks, the original shrinks by uniform continuity of the removed tuning.

If denominators are unbounded, there are arbitrarily large strict records. Failure of the alternative in estimate 2 implies both hypotheses of estimate 3 since $b>\theta$. The uniform bound on $s_H$ and either estimate force diameters to zero along the records and hence throughout the nested sequence.

For bounded denominators we detail a rigidity argument. It uses the alternative suggested by Jaswal in the [discussion of the bounded-type step](https://github.com/elliotglazer/mlc-audit/issues/3), namely [Dudko and Lyubich, Theorem A](https://arxiv.org/pdf/2309.02107#page=3) together with [Cheraghi, Theorem 4.1 and Remark 4.2](https://arxiv.org/pdf/0712.3490#page=13). We invoke the a priori bounds part of the former.

Take any two parameters of the pure satellite intersection. Neither can be a root at a finite level since the root straightens to $1/4$ and the next proper satellite copy omits $1/4$. At every stage the tail gives the sequence of maximal renormalization types. In particular the two maps have identical combinatorics in Cheraghi's sense, and both have bounded relative periods. The a priori bounds apply to each.

To check the secondary limbs hypothesis, write the first three tuning maps at any stage as $T_1,T_2,T_3$. The first two place the tail in a copy in a secondary limb, attached to a satellite of the main cardioid, with root $T_1T_2(1/4)$. The compact set $T_1T_2T_3(M)$ omits that root. It therefore stays in a truncation of that limb. Only finitely many triples occur, so the same finite collection of truncated secondary limbs works for every straightening of both maps. Cheraghi gives hybrid equivalence and hence affine conjugacy of the polynomials. A conjugacy of monic centered quadratics fixes the critical point and has linear coefficient one, so the parameters coincide. Nested compactness gives shrinking, the last contradiction.

This proves finiteness and the displayed limit. Every infinitely renormalizable parameter consequently has trivial fiber by containment in all its copies. The remaining parameters have trivial fibers by [Yoccoz's theorem as stated by Schleicher, Theorem 5.4](https://arxiv.org/pdf/math/9902156). [Trivial fibers imply local connectivity](https://arxiv.org/pdf/math/9902155#page=11), which finishes the deduction.

The dependence on estimates 1–3 is substantive. Uniform regularity of the boundary of a hyperbolic component controls its chart, while an entire small copy can extend outside that chart. No step replaces the size of a copy by the size of its component without a stated estimate.
