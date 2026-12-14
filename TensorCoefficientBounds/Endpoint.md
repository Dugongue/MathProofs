# Endpoint deletion and necessary conditions for a packet counterexample

A packet is a list of nonnegative numbers in two or three of the rows $1,2,3$, summing to one. The packets have arbitrary finite nonnegative masses, with no restriction that the masses sum to one. Each present coordinate contributes a point mass of the packet's mass to the corresponding marginal $\mu_i$. If $c$ is the mass of triples and $b_i$ the mass of pairs omitting $i$, define

$$
 E=2c+\sum_i b_i,\qquad
 H=\int\mathbf1_{x+y+z<1}\,d\mu_1(x)d\mu_2(y)d\mu_3(z).
$$

A singleton at value one would cost zero and score zero. We always remove such packets. Set

$$
 M=\sup H/E^3
$$

over finite systems of positive budget. The sharp packet inequality proposed for the clipping problem would give $M=1/12$. The lower bound follows already for full packets. In fact take equal masses on $s$ full packets with entries $(1/3+2u,1/3-u,1/3-u)$ for $u=4^{-j}$ and $1\le j\le s$. For three distinct packets the sign of the excess over one is the sign of the largest scale's contribution. Two of the three roles give a strict score. The collision probability tends to zero, and for unit packet mass $E=2$. Also $M\le1$ since the mass of each marginal is at most $E$.

The argument below gives structural and quantitative restrictions on any obstruction to the sharp inequality. It does not assume that the supremum is attained.

## 1. Endpoint slopes

Normalize $E=1$ by dividing all masses by $E$. Let $\eta=M-H$ and define, for $\{i,j,k\}=\{1,2,3\}$,

$$
 V_i(u)=\int\mathbf1_{y+z<1-u}\,d\mu_j(y)d\mu_k(z),\qquad
 m_i=\mu_i([0,1])=c+\sum_{l\ne i} b_l.
$$

For any $0<s<m_i$ the endpoint satisfies

$$
 V_i(0)\ge M(3-3s+s^2)-\eta/s. \tag{1}
$$

In the opposite direction, for $0<s\le b_i$,

$$
 V_i(0)\le M(3+3s+s^2)+\eta/s. \tag{2}
$$

**Proof.** Delete mass $s$ from the smallest entries of row $i$, splitting an atom at the cutoff if needed. Each deletion removes just that row's entry from a packet. The resulting budget is $1-s$. To justify the comparison of scores, denote the cutoff by $a$. For $a<1$ use

$$
 x_i\mapsto(x_i-a)/(1-a),\qquad
 x_l\mapsto x_l/(1-a)\quad(l\ne i)
$$

on all retained labels. The new labels are nonnegative. A packet retaining row $i$ sums to one, one losing it sums to at least one, and one that never had it also sums to at least one. The change preserves every comparison with one for triples of retained labels. Now rescale each packet separately to sum to one. This can only increase the score. Resulting singletons may be removed, since their only coordinate is one.

Write $D_i(s)$ for the integral of $V_i$ over the deleted portion of $\mu_i$. All scores lost in the deletion are counted by $D_i(s)$. Hence

$$
 H-M(1-s)^3\le D_i(s)\le sV_i(0).
$$

If $a=1$ the retained entries of row $i$ are all ones and $D_i(s)=H$, so the estimate remains true. Rearranging proves (1).

Conversely, append a zero in row $i$ to mass $s$ of pairs omitting that row. This alters only $\mu_i$, increases the budget to $1+s$, and gives score exactly $H+sV_i(0)$. Comparing with $M(1+s)^3$ proves (2). The argument also allows ties and repeated coordinates.

## 2. All three omissions are forced at a violating supremum

For $m_i>0$ and $0<s<m_i$, one has

$$
 (1+b_i)^2-(b_j-b_k)^2
 \ge 4M(3-3s+s^2)-4\eta/s. \tag{3}
$$

Indeed $V_i(0)\le m_jm_k=((1+b_i)^2-(b_j-b_k)^2)/4$ by $E=1$.

Suppose $M>1/12$. Along **every** sequence with $E=1$ and $H\to M$, all $m_i$ stay bounded away from zero since $H\le m_1m_2m_3$ and each marginal has mass at most one. First take the lower limit in (3), then let $s$ decrease to zero. This gives

$$
 \liminf b_i\ge\sqrt{12M}-1>0
$$

for each omitted row. Thus (2) always applies eventually for sufficiently small fixed $s$ and $V_i(0)\to3M$ for all three rows. More precisely every limiting mass vector satisfies

$$
 (1+b_i)^2\ge 12M+(b_j-b_k)^2.
$$

These necessary conditions concern unrestricted near-maximizers of the packet ratio. They do not rule out a single suboptimal example with fewer omission classes. The free deletion and insertion operations change the proportions of the different packet types, so no stationary constraint for fixed proportions is assumed.

## 3. Conditions at other labels

For a possible packet $P$ with present row set $J$ and entries $p_i$, write $q=|J|-1$. For every $s>0$,

$$
 \frac{1}{q}\sum_{i\in J}V_i(p_i)
 \le M(3+3s+s^2)+\eta/s. \tag{4}
$$

Indeed appending $P$ with mass $s/q$ earns at least the first-order contributions with exactly one of the new coordinates, while the budget grows to $1+s$. This proves (4) without any differentiability assumption. The mean of the left side under the probability giving each actual packet its mass times its cost $q$ is $3H$ by independent sampling. Thus in a maximizing sequence the scores on the left of (4) converge in mean absolute deviation to $3M$. Explicitly, the deviation is at most $2(3Ms+Ms^2+\eta/s)+3\eta$, by bounding the positive part above and using the known mean.

If an extremizer exists with $M>1/12$, each supported packet consequently has $\sum_{i\in J}V_i(p_i)=3Mq$. Set $f_i(u)=1-V_i(u)/(3M)$. Then $f_i$ is nondecreasing with $f_i(0)=0$, $f_i(1)=1$. Every supported packet still sums to one under this transformation. Every arbitrary list of two or three nonnegative entries summing to one transforms to a list summing to at least one by (4). By monotonicity this also holds when the original sum exceeds one. This condition restricts the possible ordering of values at an optimizer, without asserting strictness for triples that originally score.

## 4. A strict finite obstruction and quantitative dispersion

Combine identical packets before listing their masses. If the full packets have masses $a_P$, then

$$
 \eta\ge\frac23\sum_{P\text{ full}}a_P^3. \tag{5}
$$

For each row $i$ let $A_i$ be the sum of the squared masses of pairs missing row $i$. Whenever $0<s\le b_i$ and $0<q<m_i$,

$$
 \frac{A_i}{2}
 \le M(3s+s^2+3q-q^2)+\eta\left(\frac1s+\frac1q\right). \tag{6}
$$

In particular **no finite system attains the supremum**. Indeed if $\eta=0$, (5) rules out full packets, and (6) with $s,q$ decreasing to zero rules out every positive pair mass. All $m_i$ are positive at a proposed maximizer because $H=M\ge1/12$.

For (5), first move each full packet slightly into the interior of its simplex. All previously strict scores persist because there are finitely many tests. Fix a large positive integer $l$ and replace each full packet by $l$ equally weighted copies of itself, with perturbations $(2u,-u,-u)$ for $u=\delta 4^{-j}$, $1\le j\le l$. Choose $\delta>0$ sufficiently small to keep the labels nonnegative and preserve all original strict scores. For draws from copies of one original full packet, the original sum was one. With three different perturbation levels, the largest perturbation determines the sign, so two thirds of these draws now score. Their new contribution is at least

$$
 \frac23\frac{l(l-1)(l-2)}{l^3}\sum_{P\text{ full}}a_P^3 .
$$

Take $l$ arbitrarily large at the same budget.

For (6), split every pair missing $i$ into $l$ equally weighted copies with slightly different first present entries in the open unit interval, adjusting the second present entries to keep their sum one. As before all original strict scores are preserved. The strict two-row tests defining $V_i(0)$ are also preserved, while two draws from copies of the same original pair now score in $(l-1)/(2l)$ of the cases, according to the order of their first entries. The endpoint gain is at least $(l-1)A_i/(2l)$. As in (2), append a zero in row $i$ to mass $s$ of these pairs. This gives

$$
 H+s\left(V_i(0)+\frac{l-1}{2l}A_i\right)\le M(1+s)^3.
$$

Combine with (1) applied to the original system at $q$ and let $l$ tend to infinity. This proves (6).

For example, along a maximizing sequence $m_i>\sqrt\eta$ eventually. Whenever $b_i\ge\sqrt\eta$, taking $s=q=\sqrt\eta$ gives $A_i\le(12M+4)\sqrt\eta$. Otherwise $A_i\le b_i^2<\eta$. Thus the largest individual atom vanishes for every type, whether or not $M=1/12$. These conclusions concern the packet supremum, not attainment of any separate finite tensor rank.
