# Detecting evasiveness by the influence of a vertex block

Let $P$ be an increasing isomorphism-invariant Boolean property of simple graphs of order $n$. Write $H*B$ for the complete join and $H+B$ for disjoint union. Set
$$
 A_B(H)=P(H*B)-P(H+B).
$$
This is the influence of switching on **all** cross edges. The values of $P$ between these two endpoints can be arbitrary subject to monotonicity and symmetry.

Use either of these settings, with $m=n-|B|\ge 2$.

* $B=K_1$.
* $B$ is either graph on two vertices. We may select whichever gives the stronger test.

Assume only that on vertex-transitive graphs $H$ of order $m$ the influence depends on degree and is the indicator of an interval in the attainable degrees. Equivalently write it there as
$$
 {\bf1}_{d\ge s}-{\bf1}_{d\ge t},\qquad 0\le s<t\le m,
$$
for a nonempty interval. Use $t=m$ for no upper cutoff. If $m$ is odd the degrees run through the even numbers, so use the least attainable cutoff or the sentinel $m$. Assume the influence is nonconstant there.

**Theorem.** In each of the following cases the decision-tree depth of $P$ is $\binom n2$.

1. For a single vertex, every one-sided interval ($s=0$ or $t=m$) suffices. The same holds for the two-vertex test unless $m\equiv2\pmod4$ and the interior cutoff is even.
2. For an interior interval and odd $m$, it suffices that $m\not\equiv3\pmod4$ or $s+t\ne m+1$.
3. For an interior interval and $4\mid m$, it suffices that $s+t\ne m$.
4. For $m\equiv2\pmod4$ and an interior interval, different parities suffice. If both cutoffs are odd it suffices that $s+t\ne m$.
5. In the single-vertex setting there are additional tests below, including for even cutoffs when $m\equiv2\pmod4$.

Only the transitive families in the proof need be tested. In particular the hypothesis does not impose any degree rule on the transitive graphs of order $n$.

## The reduction

Assume a tree saves one query on every input. For the two-vertex test fix the first answer to specify the internal graph $B$ on the queried pair. For one vertex no prefix is required. In either case the remaining signed sum of the accepted invariant graphs vanishes for any permutation group with a normal prime-power subgroup and cyclic quotient preserving the prefix. The sign is minus one raised to the number of selected free edge orbits. This is the [fixed-point test](../GraphEvasivenessTheorems/CombHamilton.md) from the decision-tree lemma, Smith theory and the Lefschetz formula. A constant branch also has zero signed sum by cancellation.

Take a transitive such group on the base. For two extra vertices adjoin their independent swap, which is permitted if the normal subgroup is a 2-group, or if the cyclic quotient has odd order. In the first case enlarge the normal subgroup and in the second take the product quotient. Thus in either setting there is just one cross orbit. Summing it out leaves, up to sign,
$$
 \sum_H (-1)^{o(H)} A_B(H)=0
$$
over invariant base graphs, where $o(H)$ counts selected base orbits. For base orbit degrees $d_i$, put
$$
 W(v)=[x^{v-1}]\frac{\prod_i(1-x^{d_i})}{1-x}.
$$
Here $W(0)=W(m)=0$. The product records the signed counts by degree, so the required equality is $W(s)=W(t)$. This uses the orbit polynomials of [degree-sequence evasiveness](../GraphEvasivenessTheorems/CombDegrees.md) on a smaller set and on the **difference** of two restrictions.

For odd $m=2r+1$, cyclic translation gives $r$ orbits of degree two. Then
$$
 W(2a)=(-1)^{a-1}\binom{r-1}{a-1}\quad(1\le a\le r).
$$
Two distinct such values can agree only by symmetry in the binomial row and equality of signs, forcing $a+b=r+1$ and $r$ odd. This gives claim 2.

For even $m=2r$, cyclic translation gives
$$
 W(2a+1)=(-1)^a\binom{r-1}a,\qquad W(2a)=0 .
$$
The cyclic group has a normal Sylow 2-subgroup with cyclic quotient. The odd-cutoff equality requires $s+t=m$ and $r$ odd. If $r$ is even use in addition regular translation by $C_2\times C_r$, again with normal Sylow 2-subgroup and cyclic quotient. Three involutions give the coefficient polynomial $(1-x)^2(1-x^2)^{r-2}$, hence
$$
 W(2a)=-2(-1)^{a-1}\binom{r-2}{a-1}\qquad(1\le a\le r-1).
$$
Again equality forces $s+t=m$. This proves claims 3 and 4 and all but the remaining one-sided case.

## An extra family of interval tests

For one extra vertex take any prime power $q\mid m$, write $u=m/q$, and let the base consist of $u$ blocks of size $q$. Use independent additive translations of the field of size $q$ inside blocks. A cyclic rotation of the blocks multiplies a coordinate by a generator of the multiplicative group on wrapping from the last block to the first, and otherwise preserves it. The translations form a normal prime-power subgroup with cyclic quotient. The $u$th power of the rotation acts transitively on nonzero differences inside each block. Thus there is exactly one internal edge orbit of degree $q-1$. Between blocks there is one orbit per cyclic distance, with degree $2q$ except at an antipodal distance where it is $q$. Consequently equality of the coefficients at $s-1,t-1$ is necessary in each of the following polynomials, using the applicable parity:
$$
 (1+x+\cdots+x^{q-2})
 \begin{cases}
 (1-x^{2q})^{(u-1)/2}&u\text{ odd},\\
 (1-x^q)(1-x^{2q})^{u/2-1}&u\text{ even}.
 \end{cases}
$$
The same test works for two extra vertices if $q$ is a power of two.

If $u$ is even, the coefficient at $v-1$ for $0<v<m$ vanishes exactly when $q\mid v$. Indeed the blocks of $q-1$ consecutive nonzero coefficients alternate with single gaps and their multipliers are signed nonzero binomial coefficients. If $m=2r$ with $r$ odd and $v$ an interior even cutoff, some full prime-power divisor of $r$ fails to divide $v/2$, and hence fails to divide $v$. This proves the last case of claim 1. The same calculation separates two interior cutoffs whenever some such prime power divides only one of them.

## Consequences

For $2\le k\le n-1$, suppose every graph having a universal vertex and minimum degree at least $k$ is accepted, and every accepted graph has no isolated vertex and at least
$$
 (n-1)+(n-1)(k-1)/2
$$
edges. Then the property is evasive. The disjoint apex always gives zero, while the cone on a transitive graph of degree $d$ gives exactly the threshold $d\ge k-1$. If no such transitive base exists above or below the threshold the argument would fail, but the complete and empty bases supply both endpoints. For example one can use a disjunction of the sufficient condition and **any** increasing property satisfying the necessary condition. This permits arbitrary additional tests on irregular graphs.

There is also a criterion using a guaranteed missing pair. Suppose graphs disconnected across a two-vertex independent block are rejected. On the complete join of that block with any transitive base, suppose acceptance is equivalent to base degree at least $v$, with $1\le v\le m-1$ and an attainable degree below it. Then claim 1 applies with its stated parity exception. The same assertion holds for an adjacent block instead, using the other first answer. This form lets a property have constant response on every single-apex cone and still be detected after one query.
