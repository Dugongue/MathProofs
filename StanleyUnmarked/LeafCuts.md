# Undoing leaf cuts when two core vertices are bare

This is a second way of combining the [core weights](Layers.md) with [reconstruction from an unordered pair](../StanleyTreeMethods/TwoMarks.md). It allows identical decorations on all remaining vertices. The distance between the two exceptional sites is unrestricted.

**Theorem.** Choose any finite tree $K$ and any two distinct vertices of degree at least two. Give each other vertex exactly $p$ new leaf neighbors for the same integer $p\ge2$. Give the chosen vertices none. The ordinary chromatic symmetric function determines the resulting tree among all trees.

More generally, let $K$ be the core of an unmarked tree, obtained by removing its leaves once. Write $w_v$ for one plus the number of original leaves attached to $v$. Suppose exactly two weights are one. Suppose also that for every subset of the weight multiset its sum determines both its cardinality and the number of ones it contains. Then the same conclusion holds.

For the first statement the weights are one at two vertices and $p+1$ elsewhere. The residue of a subset sum modulo $p+1$ gives the number of ones. Subtract those ones and divide by $p+1$ to get the remaining cardinality. The hypothesis that the two chosen vertices have degree at least two ensures neither disappears when the leaves are removed.

## Recovering every layer

By the leading-partition argument in [Layers](Layers.md), the ordinary forest polynomial $U$ gives the full weight multiset. Thus all rivals have the same two functions $r(i),j(i)$ on possible subset sums, giving the number of core vertices and the number of ones, respectively.

Write $M$ for the weighted forest polynomial of $K$ before accounting for any cuts of leaf edges. Its component of total weight $i$ has exactly $i-r(i)$ attached leaves. Consequently the complete ordinary polynomial is obtained from $M$ by the substitution

$$
x_i\longmapsto \sum_{a=0}^{i-r(i)}
  \binom{i-r(i)}a\,x_1^a x_{i-a}.
$$

Indeed independently cutting $a$ of the leaf edges leaves a connected component of order $i-a$ and creates $a$ singletons. This formula includes components made of one bare vertex, for which the substitution fixes $x_1$.

The substitution is triangular. A monomial of degree $s$ contributes itself in degree $s$ and every other contribution has strictly larger degree. Starting in degree one, read the unknown terms of $M$ at that degree, subtract their full substituted images from $U$, and continue. This is valid because only actual component weights appear at each recovered step. We have thus recovered even the forest terms where either or both bare vertices are isolated.

Relabel every variable of index $i$ by the pair $(i,j(i))$. The result is the full weighted forest polynomial recording the number of marked sites per component, with the two bare vertices as indistinguishable marks. The [two-mark theorem](../StanleyTreeMethods/TwoMarks.md) now identifies the weighted core. Restoring $w_v-1$ leaves at each site completes the proof.

For comparison, the positive attachment counts of [the earlier two-site theorem](../StanleyTreeMethods/TwoMarks.md) made every core vertex visible after singleton terms were discarded. Here the triangular inversion uses the singleton terms as well. The argument does not cover an arbitrary core with two bare vertices. For example, when every other vertex has just one attached leaf, weight two can represent one decorated vertex or the two bare vertices together.
