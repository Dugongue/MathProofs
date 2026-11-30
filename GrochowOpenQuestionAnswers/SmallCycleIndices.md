# The smallest equal-cycle-index pair of graph automorphism groups

[Grochow and Urisman, §6.3, after Example 6.9](https://arxiv.org/html/2606.26244v2#S6.SS3) ask whether nonconjugate permutation groups with identical cycle indices can occur as the full automorphism groups of simple uncolored graphs at small degree. The smallest possible degree is **10**. In particular, they cannot occur at the paper's degree-8 benchmark. For arbitrary permutation groups the minimum is **6**.

## A pair of 10-vertex graphs

In the first graph $G$, take two copies $X$ and $Y$ of the additive group $V=\mathbb F_2^2$, and vertices $p,q$. Fix distinct nonzero vectors $a,b\in V$. In $X$ join $x$ to $x+a$, and in $Y$ join $y$ to $y+b$. Match $X$ bijectively to $Y$ by their $V$ labels. Join $p$ to all four vertices of $X$, and leave $q$ isolated.

The respective degrees on $X,Y,\{p\},\{q\}$ are $3,2,4,0$. Every automorphism fixes these four classes and the matching between $X,Y$ makes its two permutations of the labels identical. Its common permutation preserves both distinct perfect matchings on the four labels. A permutation of the four labels preserving two of the three perfect matchings preserves all three. There are exactly four such permutations and they are the translations of $V$. Indeed, after composing with a translation we can fix $0$, and preservation of the three matchings then fixes each of the other three labels by its distinct matching to $0$. Thus the full automorphism group is $V$ acting by simultaneous translations, with vertex orbits of sizes $4,4,1,1$.

In the second graph $H$, take four vertices $U=V$ and three two-vertex sets $A_1,A_2,A_3$, each labeled by the elements of $\mathbb F_2$. Choose the three distinct nonzero linear forms $\ell_i\colon V\to\mathbb F_2$. Join $u\in U$ to the vertex in $A_i$ labeled $\ell_i(u)$, for each $i$. Add all four edges between $A_2$ and $A_3$, and the edge within $A_3$.

The respective degrees on $U,A_1,A_2,A_3$ are $3,2,4,5$, so every automorphism fixes these sets. Its permutation $\sigma$ of $U$ and its flips $\varepsilon_i$ on $A_i$ must satisfy $\ell_i(\sigma(u))=\ell_i(u)+\varepsilon_i$ for every $u\in U$. The independent forms $\ell_1,\ell_2$ already force $\sigma(u)=u+t$ for a unique $t\in V$. Such a translation extends uniquely with $\varepsilon_i=\ell_i(t)$ and preserves all of the stated edges. Thus the full automorphism group is again $V$, with vertex orbits of sizes $4,2,2,2$.

In $G$, every nonidentity translation is two transpositions on each of $X,Y$ and fixes $p,q$. In $H$, it is two transpositions on $U$ and it flips exactly two of the three sets $A_i$, because each nonzero $t$ is in the kernel of exactly one of the three forms. Both permutation groups therefore have cycle index $z_1^{10}+3z_1^2 z_2^4$. The different vertex-orbit size multisets prove that the full groups are nonconjugate. Consequently the graphs are nonisomorphic, including after complementation of either, since graph complementation preserves the automorphism permutation group.

## Exhaustive lower-degree verification

The accompanying [C++ verifier](SmallCycleIndices.cpp) computes the minimum-degree lower bound without a graph database. The canonical key of a labeled graph is the least adjacency bit string over labelings that order vertices by their stable color-refinement classes. The color class numbers are assigned by lexicographically sorting signatures consisting of the current color and a vector of neighbor counts by color, starting from degree colors. This assignment is intrinsic under relabeling. Within each stable class the verifier visits every vertex order. Isomorphic graphs therefore have the same key, and equality of keys also certifies isomorphism because each key represents a relabeling of its input.

Every $n$-vertex graph is obtained from an $(n-1)$-vertex graph by adding one vertex with some neighbor subset. From the one-vertex graph, the verifier iterates this extension over every subset and keeps exactly one copy of each canonical key at each step. It then enumerates all automorphisms by extending each partial permutation with an unused vertex in the same stable color class and checking adjacencies to every previously mapped vertex. Only necessary tests are used to prune partial permutations, and full permutations have every adjacency tested.

The cycle index key is a sorted vector containing one cycle signature per automorphism. An individual signature stores the number of cycles of each length in base 16, which is exact on at most nine vertices. Two groups with the same cycle index key have the same order. Within each cycle-index bin the verifier compares every group to its first representative by enumerating every vertex permutation, skipping only those that fail to preserve individual vertex-orbit sizes. A permutation witnesses conjugacy precisely when the conjugate of every element of one group belongs to the other group, since the orders agree.

| Vertices | Graphs up to isomorphism | Cycle-index bins | Bins with a nonconjugate pair |
| ---: | ---: | ---: | ---: |
| 2 | 2 | 1 | 0 |
| 3 | 4 | 2 | 0 |
| 4 | 11 | 6 | 0 |
| 5 | 34 | 9 | 0 |
| 6 | 156 | 23 | 0 |
| 7 | 1,044 | 31 | 0 |
| 8 | 12,346 | 71 | 0 |
| 9 | 274,668 | 103 | 0 |

The graph counts agree with [McKay's graph catalogue](https://users.cecs.anu.edu.au/~bdm/data/graphs.html). The cases of zero or one vertex are immediate. The lower bound is an exhaustive computation using an independent C++ program. The 10-vertex upper bound above is a direct proof.

## The degree-8 claim for unrestricted permutation groups

The unqualified assertion after Example 6.9 that degree 8 is smallest for arbitrary nonconjugate permutation groups of equal cycle index is false. On six points take the Klein four group acting regularly on four points and fixing the other two. For the second action, partition the six points into three pairs and take all even selections of pair flips. Both actions have cycle index $z_1^6+3z_1^2z_2^2$. Their orbit sizes are respectively $(4,1,1)$ and $(2,2,2)$.

For completeness, degree 6 is minimal for the unrestricted question. It suffices to check degree 5 because padding with common fixed points preserves nonconjugacy and equality of cycle indices. The index determines the group order and, by Burnside's lemma, its number of vertex orbits.

* In the transitive case, a subgroup of $S_5$ has either one or six Sylow 5-subgroups, since $S_5$ itself has six. With one it lies in the normalizer of that subgroup, $C_5\rtimes C_4$, and is determined up to conjugacy by its order because it contains $C_5$ and subgroups of $C_4$ are determined by their orders. With six it contains every 5-cycle, hence $A_5$, and its order again determines the subgroup. Here the 5-cycles generate a nontrivial normal subgroup of the simple group $A_5$.
* With two orbits the partitions of 5 are $4+1$ and $3+2$. On the 4-orbit the possibilities are $C_4,V_4,D_8,A_4,S_4$ up to conjugacy, by transitivity, Lagrange's theorem, conjugacy of Sylow subgroups and uniqueness of the index-two subgroup of $S_4$. The two order-four cases are distinguished by 4-cycles. For $3+2$, the projections are transitive and the possibilities are $C_3\times C_2$, the graph of the sign map $S_3\to C_2$, and $S_3\times C_2$. Indeed, projection to the 3-orbit has kernel either of order two, yielding the full product, or of order one, in which case surjectivity onto the 2-orbit forces the sign map. The two order-six cases differ by the presence of elements of order six. The only possible common order across the two orbit partitions is 12, where $A_4$ has no element of order six and $S_3\times C_2$ does.
* With three orbits the partitions are $3+1+1$ and $2+2+1$. The former group has order divisible by three and is either $C_3$ or $S_3$. The latter is a subdirect product of two copies of $C_2$, hence either the diagonal subgroup or their product, and its order is a power of two. The groups within each partition are distinguished by order.
* Four orbits give the one transposition subgroup up to conjugacy. Five orbits give the trivial subgroup.

These arguments account for all cases.
