# Exact conversions for tagged networks

Use the [spectral inputs](README.md). A network $N(x)$ consists of identity matrices on the three edges, grouped by site, where $x_e$ is the logarithm of the integer size of edge $e$. A diagonal tag of log size $h$ means multiplication by the unit diagonal of integer size $\exp h$. Write $B(x,h)$ for the tagged network. Denote the supremum of exact restriction ratios (target copies per source copy) by $\mathrm{rate}$. We assume a nontrivial target and that some fixed power of the source restricts to a diagonal of size two. This permits absorption of subexponential diagonal overhead by reserving a vanishing fraction of source copies.

## 10. A signed-edge conversion law

**Theorem.** Extend $M(x)=\log R(N(x))$ continuously and homogeneously to the nonnegative orthant using rational binary capacities and common scaling. For signed edge vectors put

$$
J(z)=\begin{cases}
M(z)&\min_e z_e\ge0,\\
\sum_e z_e-\min_e z_e&\min_e z_e<0 .
\end{cases}
$$

Then

$$
\mathrm{rate}(B(x,h),B(y,g))=
\sup\{\rho\ge0:\rho g-h+J(\rho y-x)\le0\}.
$$

In particular if any target edge at a proposed rate is already supplied in full, only the three flattening bounds matter there.

**Proof.** For any spectral point the edge exponents $\alpha_e$ defined by $F(E_e(d))=d^{\alpha_e}$ are in $[0,1]$. They sum to at least two. Indeed the unit triangle of three size-two identities has tight support and uniform marginal sizes four. Give each edge digit opposite weights at its endpoints, with different positional places per edge. The weights are injective at each site and sum to zero on the support. Independent uniform digits give uniform marginals. The tight-support subrank theorem gives asymptotic subrank four, so the product value is at least four.

Consequently $c_e=1-\alpha_e$ are nonnegative and sum to at most one. For a negative minimum,

$$
\alpha\cdot z\le\sum_e z_e-\min_e z_e
$$

with equality for the flattening omitting a minimizing edge. This remains true at minimum zero. For $z\ge0$, the spectral maximum of $\alpha\cdot z$ is $M(z)$ on realizable vectors by the rank formula. It gives the asserted extension since all slopes are bounded. The asymptotic restriction criterion compares $\rho(g+\alpha\cdot y)$ with $h+\alpha\cdot x$ for all points. Taking the maximum proves the formula. For precision, rational rates passing the comparison give asymptotic restrictions between the corresponding fixed powers, and the source diagonal assumption converts them to exact restrictions at all strictly smaller rates. $\square$

## 11. Fixed-format conversion to arbitrary mixtures of stars

**Theorem.** Let $X=\bigoplus_a B(x_a,h_a)$ and $Y=\bigoplus_b B(y_b,g_b)$ with one common missing edge in all target summands. Let $u_{ai}$ and $v_{bi}$ be the logarithms of the three local dimensions of the respective blocks, including their tags. Then

$$
\mathrm{rate}(X,Y)=
\inf_{w\in\Delta_3,\ P_Y(w)>0}\frac{P_X(w)}{P_Y(w)},\qquad
P_X(w)=\log\sum_a\exp\left(\sum_i w_i u_{ai}\right)
$$

with the analogous definition for $P_Y$. Here $\Delta_3$ is the probability simplex on three sites. No limit in block sizes is required.

**Sufficiency.** For a spectral point let $c_e$ be as in Theorem 10. Increase only the deficit of the missing edge until the deficits sum to one. This leaves the target evaluation unchanged and can only decrease the source evaluation. With $w_i$ equal to the resulting deficit on the edge opposite $i$, the altered log values are precisely $P_X(w),P_Y(w)$, because an edge contributes to the other two site dimensions. The altered values need not be actual spectral points. The proposed comparison implies every spectral comparison, which suffices as in Theorem 10.

**Necessity.** Define the compact convex downward set

$$
K_X=\{z\ge0:\exists p,\ z_i\le H(p)+\sum_a p_a u_{ai}\text{ for each }i\},
$$

where $p$ runs over probability vectors on source blocks. Convexity follows from concavity of entropy. Its support function for probability weights is $P_X$ by the log-sum formula. Define $K_Y$ likewise.

Suppose a positive rate $\rho$ is achieved by an exact restriction. Repeat it to go from $k$ copies to $\rho k$ copies with $k$ arbitrarily large. Select a target word type approaching a fixed distribution $q$. All words of that type form one tagged network up to permutation of factors, since their direct sum introduces exactly a diagonal multiplicity. Its log dimensions per source copy tend to $\rho(H(q)+\sum_b q_b v_{bi})$ by the multinomial bounds.

If this vector were outside $K_X$, every source type would be deficient by a uniform positive amount in some coordinate, by compactness. There are polynomially many types. Expand each corresponding network in slices along its deficient direction, and apply the restriction maps. One obtains a slice decomposition of the chosen target type with the sum of the three ratios of directional counts to target dimensions tending to zero.

This is impossible. For a tagged network, label edge digits by opposite integer weights and the common diagonal digit by multiples $1,1,-2$, using separated positional places for injectivity. All supporting triples have weight sum zero. Choose echelon bases of the annihilators of the singled-out vectors in each direction with pivots at the first nonzero coordinates in increasing weight order. A supported triple of pivots would give a nonzero evaluation, since every other contributing term would have larger total weight. Thus the nonpivots cover the support. Independent uniform digits give uniform marginals. The union bound forces the sum of the three ratios to be at least one.

We obtain $\rho K_Y\subseteq K_X$ and hence $\rho P_Y(w)\le P_X(w)$ for every probability vector. Passing to the supremum of achieved rates finishes the proof. $\square$
