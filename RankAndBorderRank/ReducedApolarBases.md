# Reduced apolar schemes with almost maximal deviation sums

Work over an algebraically closed field. For the external permanent power on $nk$ distinct row factors, put $R=n^{nk}$ and $M=\binom{n+1}{2}$. There is a reduced inclusion-minimal apolar scheme of length $R$ such that for any $d$ admissible contractions, arbitrary unit charts and arbitrary linear row corrections,

$$
\sum_{H\subseteq[d]} q_\phi\left(\prod_{i\in H}(v_i^2-u_i)\right)
\ \ge\ 2^d(R-d(M-1)).
$$

Here a contraction is admissible if its covector and the anchor covector are linearly independent in that row. The pairing rank $q_\phi(g)$ is the rank of $(a,b)\mapsto\phi(gab)$. In particular the sum is asymptotically $(1-o(1))2^d$ times the length as $k\to\infty$ at fixed $n$ and $d\le nk$. This applies to any linear number of contractions even when their counts vary between copies.

## A generic basis of decomposable points

Choose $R$ points of the full Segre product. One can impose the following open conditions simultaneously.

- Their representative tensors form a basis of the full tensor space of dimension $R$. The coordinate Cartesian basis shows this is possible.
- Every coefficient of $P_n^{\otimes k}$ in this basis is nonzero. For each specified coefficient separately, a permuted coordinate Cartesian basis gives one nonzero example, since $P_n^{\otimes k}$ has a nonzero coordinate. The coefficient is a quotient of determinants with a nonzero denominator on the basis locus. Hence nonvanishing is a nonempty open condition for that coefficient.
- For each physical row every $M$ of the projected points are unisolvent for homogeneous quadratics, meaning that the only quadratic vanishing on all $M$ is zero. Nonvanishing of their evaluation determinant is open. For any specified $M$ positions this condition is possible by taking at those positions the images of the coordinate vectors and pairwise sums of distinct coordinate vectors. A quadratic vanishing on the former has zero diagonal coefficients, and its values on the latter then recover all cross coefficients. This proves nonemptiness in every characteristic.

The space of ordered Segre points is irreducible. Intersecting the finitely many nonempty opens yields one choice satisfying every condition. The reduced set is apolar because the target is in its span, and its expression in that basis has every coefficient nonzero. Hence deleting any point loses apolarity.

## Counting deviations point by point

Choose unit row charts for the scheme. An evaluator on its coordinate algebra is the sum of the point evaluations with all coefficients nonzero. This follows from the basis and the nonzero coefficients condition, with the chart changing each chosen tensor representative by a nonzero scalar. Therefore $q_\phi(g)$ counts the points where $g$ is nonzero, because the pairing is diagonal in the basis of point idempotents.

At a selected physical row, write $a$ for the anchor covector, $v$ for the contraction covector and $w$ for the correction covector. The normalized deviation is $(v^2-aw)/a^2$. The numerator is a nonzero quadratic. Indeed, if $v^2=aw$ as polynomials then the irreducible linear form $a$ divides $v$, contrary to admissibility. The unisolvence condition bounds the set of points where this numerator vanishes by $M-1$. The chart denominator is nonzero on the entire scheme.

There are at least $R-d(M-1)$ support points where all $d$ deviations are nonzero, by the union bound. Each of those points contributes one to the rank for every one of the $2^d$ products, including the empty product. Summing gives the displayed estimate.
