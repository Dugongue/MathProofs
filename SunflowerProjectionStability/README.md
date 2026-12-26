# The sharp constant for a sunflower of coordinate projections

Fix $2\le k<d$. Let $E$ be a finite nonempty set of tuples in $d$ coordinates, and write $E_S$ for the projection to $S$. Put
$$
 t=|E|^{1/d},\qquad
 B=\binom dk^{-1}\sum_{|S|=k}|E_S|-t^k.
$$
Thus $B$ is the excess of the average projection size over the uniform cover minimum. Partition the coordinates into a core $K$ of size $k-1$ and a set $P$ of $p=d-k+1$ petals. Form the missing tuples admitted by the sunflower:
$$
 J=\{x:x_{K\cup\{i\}}\in E_{K\cup\{i\}}\text{ for every }i\in P\}\setminus E.
$$

**Theorem 1.** Along every sequence with $t\to\infty$ and
$$
 t=o(B),\qquad B=o(t^k),
$$
the sharp bound is
$$
 |J|\le (1+o(1))B^p.
$$
The constant one is attainable throughout the indicated growth regime.

**Theorem 2.** If $|J|=(1+o(1))B^p$ under the same conditions, there is a single core tuple $z$ and sets $A_i$ of petal labels, each of size $(1+o(1))B$, such that

1. $J$ differs from $\{z\}\times\prod_{i\in P} A_i$ by $o(B^p)$ tuples.
2. Each label in $A_i$ occurs in exactly one tuple of $E$. The tuples using any of these labels all have core $z$ and form a matching on the $A_i$, covering every selected label once.
3. The total number of other labels appearing in each petal is $o(B)$.

Conversely these properties of the matching and its size alone force equality in the limit under the assumed growth conditions. The matching is a sparse part of the original set. It accounts for almost the entire much larger collection of missing tuples.

The exponent mechanism in [partial joins near a projection minimum](../PartialJoinExponents/README.md) distinguishes frequent coordinates from rare ones. To obtain the exact constant we bound the cost of a label by **all the projections of its core neighborhood**, sharing each projection charge among the petals it sees. This excludes competing core tuples at equality even when the core itself has many coordinates.

## 1. Projection and entropy preliminaries

Put $C=\binom dk$. For any finite set of tuples in $n$ coordinates the average size of its projections onto $l$ coordinates is at least its cardinality to the power $l/n$. For nonempty sets take the uniform law and expand each projected entropy by the chain rule. Conditioning on the full list of earlier coordinates can only decrease each term. Averaging gives at least $l/n$ times the entropy of the full law. Bounding entropies by log cardinalities and using arithmetic-geometric mean gives the result. We use the convention that the empty projection of a nonempty set has size one.

For uniform $X$ on $E$, let $Q$ be the product of its marginals. We need
$$
 Q(E^c)=O_d(B/t^k). \tag{1}
$$
Here is a short derivation. The gap
$$
 \Delta=\frac{d}{kC}\sum_{|S|=k}\mathcal H(X_S)-\mathcal H(X)
$$
is nonnegative by the preceding chain argument and at most $(d/k)\log(1+B/t^k)$. For any coordinate $i$ and any predecessor set $D$ excluding it, order the variables with exactly $D$ before $i$. Expand $\Delta$ as a sum of nonnegative conditional entropy differences. It bounds
$$
 \frac{d}{kC}\bigl(\mathcal H(X_i\mid X_{S\cap D})-\mathcal H(X_i\mid X_D)\bigr)
$$
for each $k$-set $S$ containing $i$. Intersecting successively with all these sets reduces $D$ to empty since $k<d$. Thus $\mathcal H(X_i)-\mathcal H(X_i\mid X_D)=O_d(\Delta)$. Summing along an ordering gives relative entropy $D_{\rm KL}(\mathcal L(X)\|Q)=O_d(\Delta)$. This bounds $-\log Q(E)$ by Jensen, proving (1).

## 2. The projection budget of rare labels

Choose a positive $\epsilon\to0$ sufficiently slowly that
$$
 t/\epsilon=o(B),\qquad \epsilon^{-d}(t/B)^{p-1}=o(1).
$$
Call a label rare if its positive number of occurrences is below $\epsilon t^{d-1}$. Other occurring labels are frequent and there are at most $t/\epsilon$ of them in each coordinate. Let $U$ count entries containing at least one rare label, summed across all $k$-projections.

**Lemma 3.** We have $U\le (1+o(1))CB$.

*Proof.* At a fixed coordinate, let the nonempty rare slices have sizes $n_a$, total $L_i$. For every projection containing that coordinate, entries for distinct labels are disjoint. Applying Section 1 to each slice in $d-1$ variables gives
$$
 U\ge \binom{d-1}{k-1}\sum_a n_a^{(k-1)/(d-1)}
 \ge \binom{d-1}{k-1}\epsilon^{-(d-k)/(d-1)} t^{k-d} L_i .
$$
Removing every tuple having a rare coordinate removes $L\le\sum_i L_i$ tuples. The retained set has summed projection sizes at least $C(t^d-L)^{k/d}$ and none of its projection entries are among the $U$. Thus
$$
 U\le C(t^k+B)-C(t^d-L)^{k/d}
 \le CB+C t^{k-d}L
 \le CB+O_d(\epsilon^{(d-k)/(d-1)})U.
$$
Absorb the last term to obtain the claim. $\square$

We can discard all missing tuples except those with **every petal rare**, at cost $o(B^p)$. Indeed a tuple with every coordinate frequent has product mass at least $(\epsilon/t)^d$, so by (1) the number missing is at most
$$
 O_d(\epsilon^{-d}B t^{d-k})=o(B^p).
$$
For any remaining tuple with at least one frequent petal there is a sunflower projection containing a rare label and a different petal which is frequent. If a core label is rare choose any edge other than that frequent petal's edge. Otherwise choose an edge with a rare petal. The rare projection entry determines the whole core and one petal, with at most $U$ choices. The frequent petal has at most $t/\epsilon$ choices. Each other petal has at most $U+t/\epsilon$ labels, since each rare label occurs in a counted entry. These cases contribute $O_d(B^{p-1} t/\epsilon)=o(B^p)$.


## 3. A charge over all core projections

For each rare petal label $a$ in part $i$, let $C_{ia}$ be the set of core tuples occurring with that label in $E$, and put $r_{ia}=|C_{ia}|$. We prove
$$
 U\ \ge\ \frac Cp\sum_{i\in P}\sum_{a\ {\rm rare}} r_{ia}^{\,k/d}. \tag{2}
$$
For any $k$-set $S$ write $L=S\cap P$ and $T=S\cap K$. Then $L\ne\varnothing$. For each $i\in L$ the count of rare entries in $E_S$ is at least $\sum_a |(C_{ia})_T|$ by keeping the indicated label and the projected core. Average over $i\in L$ and then sum over $S$.

For a fixed $i,a$ and a fixed core subset $T$ the resulting coefficient is
$$
 \frac{\binom{p-1}{k-|T|-1}}{k-|T|}
 =\frac1p\binom p{k-|T|},
$$
where impossible selections contribute zero. Thus the charge for this $i,a$ is $C/p$ times the expected size of $(C_{ia})_{S\cap K}$ when $S$ is uniform on all $k$-sets. The expected log size is at least $(k/d)\log r_{ia}$ by the entropy chain argument applied just to the core variables, since each core coordinate is retained with probability $k/d$. Jensen proves (2).

Let $m_i(z)$ count rare petal labels in part $i$ occurring at core $z$, and let $m(z)=p^{-1}\sum_i m_i(z)$. The number of admitted tuples with all petals rare, including any that already belong to $E$, is $\sum_z\prod_i m_i(z)$. Arithmetic-geometric mean and the triangle inequality for the counting-measure $\ell^p$ norm give
$$
 \left(\sum_z\prod_i m_i(z)\right)^{1/p}
 \le \|m\|_p
 \le \frac1p\sum_{i,a} r_{ia}^{1/p}
 \le \frac1p\sum_{i,a} r_{ia}^{k/d}
 \le U/C
 \le (1+o(1))B . \tag{3}
$$
In the second inequality we wrote $m$ as the average of sums of indicators of the $C_{ia}$. The crucial strict exponent inequality $k/d>1/p$ follows from $kp-d=(k-1)(d-k)>0$. With the discarded count in Section 2 this proves the upper bound of Theorem 1.

## 4. Stability of the source of the missing tuples

Suppose $|J|=(1+o(1))B^p$. Equality to leading order holds throughout (3). Since $r^{k/d}-r^{1/p}$ is at least a fixed positive multiple of $r^{k/d}$ when $r\ge2$ is integral, we obtain
$$
 \sum_{i,a:r_{ia}\ge2} r_{ia}^{k/d}=o(B).
$$
In particular these labels number $o(B)$ and their contribution to $\|m\|_p$ is $o(B)$ in norm. Keep only singleton core neighborhoods in the counts, writing $m_i^0,m^0$. Then
$$
 \sum_z m^0(z)=(1+o(1))B,\qquad
 \|m^0\|_p=(1+o(1))B .
$$
By bounding the $p$-th power sum by $\max_z m^0(z)^{p-1}$ times the first moment, there is a core $z_*$ with $m^0(z_*)=(1+o(1))B$. Hence $m$ has $\ell^p$ norm $o(B)$ off $z_*$. The whole contribution from other cores to the product sum in (3) is $o(B^p)$.

Consequently $\prod_i m_i(z_*)=(1+o(1))B^p$ and $\sum_i m_i(z_*)=(p+o(1))B$. Equality in arithmetic-geometric mean in the limit gives $m_i(z_*)=(1+o(1))B$ for every $i$, by compactness after division by $B$. At each petal let $A_i^0$ consist of the rare labels with unique core $z_*$. We have $|A_i^0|=(1+o(1))B$. Outside $A_i^0$ there are only $o(B)$ occurring labels per petal, by the singleton concentration, the bound for nonsingletons and $t/\epsilon=o(B)$.

It remains to control their occurrences in $E$, which is stronger than locating their core. Every $k$-projection has at least $(1-o(1))B$ entries carrying a rare label because it contains at least one petal and sees all its labels in $A_i^0$. By Lemma 3, each projection therefore has exactly $(1+o(1))B$ such entries. For distinct petals $i,j$ choose a $k$-projection containing both, possible since $k\ge2$. With at most $o(B)$ exceptions each label of $A_i^0$ appears in just one entry of this projection. Moreover at most $o(B)$ entries with such a label have their $j$-label outside $A_j^0$, since the labels in $A_j^0$ already require $(1-o(1))B$ distinct rare entries.

Intersect these conclusions over the bounded number of other petals. For all but $o(B)$ labels in $A_i^0$, the core and every other petal are uniquely determined, with all other labels in their corresponding sets. These labels occur in just one original tuple. To ensure the partner labels are themselves unique, use the same pair projection once more. The $(1-o(1))B$ labels of $A_j^0$ known to occur just once account for that many distinct rare entries, leaving at most $o(B)$ rare entries paired to any remaining $j$-label. Discard the corresponding exceptions for every pair. Equivalently keep all original tuples whose labels lie in the $A_i^0$ and each have just one occurrence. These tuples form a matching of size $(1+o(1))B$ at $z_*$. Let $A_i$ be their petal label sets.

All tuples of $\{z_*\}\times\prod_i A_i$ satisfy the sunflower tests. Only the matching itself belongs to $E$ in that product, so it contains $(1+o(1))B^p$ missing tuples. Their count and the global upper bound prove the symmetric difference assertion and the converse of Theorem 2. $\square$

## 5. Attainment

Take the full box of side $n$ in every part. Add $l$ tuples with a single fixed core and completely fresh, pairwise distinct labels in every petal. Each $k$-set contains at least one petal, so every projection gains exactly $l$ entries. Choose $n=o(l)$ and $l=o(n^k)$. Then $t=(n^d+l)^{1/d}\sim n$ and $t^k-n^k=O_d(l n^{k-d})=o(l)$. Thus $B\sim l$, while the fresh petal labels alone supply $l^p-l$ missing tuples. This gives the sharp constant for every such growth choice and completes Theorem 1. $\square$
