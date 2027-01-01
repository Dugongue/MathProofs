# Hausdorff dimension along satellite chains

Fix any satellite component $H_0$. From each $H_{j-1}$ pass to its satellite $H_j$ of reduced internal angle $a_j/q_j$. Let $N_j$ be its closed copy and $s_j$ its conformal radius at the center. We study parameters in $\bigcap_j N_j$, in the original parameter plane.

**Theorem.** Subject to [Jaswal's nearly neutral cycle estimates](https://hexagonmath.org/pdf/2612.06494v1) and [unbounded satellite shrinking, Theorem 1.1](https://hexagonmath.org/pdf/2612.06501v1), each of the following two parameter sets has Hausdorff dimension exactly one.

* The denominators tend to infinity.
* The geometric means $(q_1\cdots q_n)^{1/n}$ tend to infinity.

In contrast, there is a finite alphabet of rational rotations giving a parameter set of dimension strictly greater than one. All its denominators may be required to exceed any prescribed constant. This last assertion uses the nearly neutral estimates and classical bounded-type shrinking, without the unbounded satellite theorem.

The distinction matters because an upper bound from summing powers of contraction ratios does not suffice for the strict lower bound. Different denominator ranges may project to overlapping intervals of angles.

## 1. The upper bound

By [the chart estimates and attachment identity](Geometry.md) there are absolute $0<d<1<D$ such that, writing $x_j$ for the center,

$$
d/q_j^2\le s_j/s_{j-1}\le D/q_j^2,\qquad
|x_j-x_{j-1}|\le D s_{j-1}.
$$

In the second set above $2^n s_n\to0$. Infinitely many indices $n$ satisfy $2^n s_n\ge 2^m s_m$ for all $m\ge n$, by taking maxima of successive tails. At these indices the limiting parameter lies in the disk of radius $2Ds_n$ about $x_n$. Indeed the center displacements sum to that bound and shrinking identifies the limit with every point of the intersection.

Fix $t>1$ and $1<u<t$. At depth $n$ take the disks just described for all words with $\prod q_j\ge L^n$, regardless of the maximum condition. They cover each parameter of interest infinitely often. Their total sum of diameters to power $t$ at this depth is at most

$$
(4D s_0)^t
\left[D^t L^{-2(t-u)}\sum_{q\ge 2}\varphi(q)q^{-2u}\right]^n,
$$

where $\varphi$ is Euler's totient. The series in brackets converges because $\varphi(q)\le q$. Take $L$ large so the bracket is less than one and $D/L^2<1$. The sums over all sufficiently late depths tend to zero and the diameters tend uniformly to zero. Thus the second set has dimension at most one. It contains the first.

## 2. Separation across denominator ranges

Use only denominators at least $Q_*$, so large that $D/Q_*^2<1/2$. Every endpoint lies within $C s_J$ of the root of each component $J$ in its chain by summing center displacements. Here and below the endpoint is the center limit, which lies in all copies by nesting and closedness.

There is a fixed interval $I$ about $1/2$ and constants $c,C>0$ such that if all rotations are in $I$, the endpoints passing through a child $J$ of a satellite $H$ satisfy

$$
c s_J\le\operatorname{dist}(x,\overline H)\le C s_J.
$$

Indeed the $1/2$ child of $J$ has radius comparable to $s_J$ and is nonadjacent to $H$. Hence its root is separated from $H$ by at least $c_0s_J$ by [Section 5](Geometry.md#5-separation). The Lipschitz bound for the chart of $J$ keeps roots for angles in a small fixed interval within $c_0s_J/4$ of that root. Increase $Q_*$ until the tail from such a root has length at most $c_0s_J/4$. The upper bound follows from the root of $J$ lying on $\partial H$.

For large $Q$ there are at least $c_I Q^2$ reduced fractions in $I$ with $Q\le q<2Q$. Indeed counting integer pairs in the corresponding dilated trapezoid and applying Möbius inversion gives its area times $Q^2/\zeta(2)$ with error $O(Q\log Q)$, by summing the boundary errors $O(Q/k+1)$ for $k\le 2Q$. Distinct fractions differ by at least $1/(4Q^2)$. For any fixed large $A$ we can greedily retain at least $\eta Q^2$ of them spaced by $A/Q^2$ with $\eta>0$ independent of $Q$. Shrink $I$ to length less than $1/2$ if needed.

For this selection the sets of endpoints for distinct children in one range are separated by at least $c_1 s_H/Q^2$. Indeed the roots are separated by a constant times $A s_H/Q^2$ by the lower Lipschitz bound and the tails each cost at most $CDs_H/Q^2$. Fix $A$ sufficiently large. For two ranges $Q$ and $Q'\ge RQ$, the preceding distance bounds from $\overline H$ separate the endpoint sets by at least $c_2s_H/Q^2$ for a fixed sufficiently large $R>2$. This uses the fact that distance to a closed set is 1-Lipschitz.

## 3. A set of dimension one

At step $j$ use one selected range $Q_j=Q_*+j$ with $Q_*$ an integer. Take the probability measure that chooses uniformly among the retained fractions at each step, independently. The endpoint map is continuous by uniform tail decay. Every level $n$ cylinder has mass at most $\prod_{j\le n}(\eta Q_j^2)^{-1}$. Distinct cylinders are separated by at least

$$
\Delta_n=c_3 s_0 \prod_{j\le n}\frac{d}{4Q_j^2}
$$

for a fixed small $c_3>0$, by first divergence and the lower radius bound. If $\Delta_{n+1}\le 2r<\Delta_n$, a ball of radius $r$ meets at most one level $n$ cylinder. For each $0<t<1$ its mass is $O_t(r^t)$ since

$$
2(1-t)\sum_{j\le n}\log Q_j
$$

dominates any constant times $n+\log Q_{n+1}$. The mass distribution principle proves the lower bound one in the first set, completing both equalities.

## 4. A finite alphabet above dimension one

Take finitely many ranges $Q,RQ,\ldots,R^{m-1}Q$ with $R$ integral and $Q\ge Q_*$. For each selected letter $a$ with denominator $q(a)$ put $r_a=d/q(a)^2$. Each range contributes at least $\eta d/4$ to $\sum r_a$. Choose $m$ so the sum exceeds one, then $t>1$ so close to one that $\sum r_a^t>1$. Assign letter probabilities proportional to $r_a^t$. Every word $w$ has mass at most $\prod_{a\text{ in }w} r_a^t$ with repetitions counted, hence at most $(s_w/s_0)^t$.

Because the alphabet is fixed and finite, different immediate branches from a word $w$ have endpoints separated by at least $\delta s_w$ for some fixed $\delta>0$, by Section 2. Stop each path at its first component of radius $\le 2r/\delta$. Distinct stopping cylinders diverge at an ancestor of radius $>2r/\delta$, so a ball of radius $r$ meets at most one. Its mass is at most $(2r/(\delta s_0))^t$. This proves dimension at least $t>1$. Bounded-type shrinking identifies these endpoints with the unique parameters of their nests.
