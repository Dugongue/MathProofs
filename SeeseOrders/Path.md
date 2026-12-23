# Stable differences along definable paths

A host class is called universal if a fixed ordinary vertex-set MSO transduction with unary parameters and bounded copying produces every finite simple graph. The following criterion permits arbitrarily long paths and arbitrarily many cycles. No chosen spanning tree is required.

**Theorem 1.** Let a fixed transduction supply binary matrices $M$ with named row side $R$ and column side $A$, and a definable undirected graph $G$ on $R$. Choose one root per component by a unary mark. Suppose the following families of subsets of $A$ each have uniformly bounded Littlestone dimension.

1. The supports of the rows at the roots.
2. The supports of the differences $M_r+M_s$ over all edges $rs$ of $G$, where addition is modulo two.

If the matrices have unbounded clique-width as bipartite graphs, the host is universal. The same conclusion holds if the original graphs have unbounded clique-width and the matrices are their adjacency matrices on two copies, with the copy correspondence available.

A connected graph $G$ needs only the second condition. The family of differences may have no individual vertices as names. A chain of initial segments illustrates the dimension distinction. Consecutive differences are singletons, even though the row dimension is unbounded over all chain lengths.

## A linear criterion with a constrained domain

Use a transduced sort $V$ with arbitrary unary colors. Let $D$ be another transduced sort. Assume that MSO tests the graph of a linear map
$$
 X\longrightarrow (\mathbb F_2^V)^s,\qquad
 x\longmapsto (f_{jv}(x))_{j,v},
 \qquad X\le\mathbb F_2^D,
$$
where $s$ is fixed. Thus one can test membership of a tuple of subsets in this graph, including the domain restriction. The subspace need not be the entire space. For fixed $m$, suppose vectors $z_{ia}\in X$ for $1\le i\le m$, $a\in V$ have uniformly bounded support, and $z_{ia}(d)$ is MSO-definable from $(i,a,d)$.

**Lemma.** If the host is nonuniversal, every fixed MSO transduction of the colored structures on $V$ with relations
$$
 H_{ji}(v,a)=f_{jv}(z_{ia})
$$
produces graphs of bounded clique-width. The input transduction and the formulas for the map and supports are fixed, and we need the assumptions only on the selected instances.

**Proof.** Write $x_d$ for the restriction to $X$ of coordinate $d$, a member of the dual $X^*$. In the direct sum $\mathbb F_2^V\oplus X^*$ take the following list of columns, distinguishing copies even when vectors agree.
$$
 e_v,\quad x_d,\quad f_{jv},\quad e_v+f_{jv},
 \quad e_a+x_d\quad(d\in\operatorname{supp} z_{ia}).
$$
The $e_v$ are independent unit vectors in the first summand. There is room to name every column in boundedly many copies. For the last type one must distinguish the boundedly many choices of $d$ at each $(i,a)$. By the [small trace argument](../SeeseOverlap/Foundations.md) applied to the supports, their co-occurrence graph on $D$ has bounded degeneracy. A proper coloring with a bounded palette therefore provides the required tags.

The independence predicate of this binary matroid is MSO-definable. A selected set is independent precisely when every assignment of bits to it extends to evaluation by a linear functional on the direct sum. In finite dimension this amounts to choosing arbitrary bits on $V$ and a vector $x\in X$, since $X$ is canonically isomorphic to its double dual. The assumed graph test supplies all $f_{jv}(x)$. Sums of two bits are ordinary Boolean tests. All quantification uses only unary sets on the tagged sorts.

There is a uniform bound $w$ on the minimum, over subcubic trees on the column leaves, of the maximum dimension of the intersection of the two column spans at an edge cut. This quantity is matroid branch-width up to the additive convention. Otherwise [Geelen, Gerards and Whittle, Theorem 1.1](https://www.math.uwaterloo.ca/~jfgeelen/Publications/grid.pdf) gives arbitrarily large square-grid cycle matroids as minors. The [grid reading argument](../SeeseOneSided/Operators.md) then produces every graph, contradicting nonuniversality. That argument uses only the independence predicate. In detail, guessing a basis of the contraction set reduces independence in a minor to independence after adjoining that basis. In the grid minor, color the horizontal edges by their two indices modulo six. Four-circuits are unit squares. Horizontal edges at vertical distance one in the same column are opposite on a square. Two in the same row in adjacent columns belong to squares sharing a vertical edge, with the neighboring column colors distinguishing the horizontal direction. The colors distinguish the indicated differences since the candidate pairs from such neighboring squares differ by at most one in each index. This recovers a rectangular array with arbitrarily markable entries, and a marked diagonal identifies corresponding rows and columns. A unary mark on entries supplies arbitrary adjacency by row and column connectivity.

Restrict a minimizing tree to the $e_v$ leaves and suppress degree-two nodes. Lift any resulting cut to an original edge. Write $B,C$ for its left and right index sets, $L,N$ for the corresponding spans, and $I=L\cap N$. Each of $B,C$ refers only to unit leaves. We prove
$$
 \operatorname{rank} H_{ji}[B,C]\le 4w .
$$
Fix $j,i$. For $v\in B$ with $f_{jv}\notin L$, both $f_{jv}$ and $e_v+f_{jv}$ must be on the right, so $e_v\in I$. Discard these at most $w$ rows. Also discard from $C$ the at most $w$ columns with $e_a\in I$.

If the leaf $x_d$ is on the left and $z_{ia}(d)=1$ at a remaining $a\in C$, then $x_d\in I$. Indeed the mixed column $e_a+x_d$ cannot be on the left, as this would put $e_a$ in $I$. On the right it puts $x_d$ in $N$. Consequently all left coordinate columns outside $I$ vanish upon evaluation on the remaining test vectors $z_{ia}$.

Each remaining $f_{jv}$ is a combination of coordinate columns since they span $X^*$. Split that combination into $u+u'$ using left and right coordinate leaves respectively. Then $u'\in I$ since $f_{jv},u\in L$ and $u'\in N$. On the remaining columns the evaluations of $u$ agree with those of a vector in $I\cap X^*$ by dropping the left coordinate terms outside $I$. Thus the remaining rank is at most $2w$ by summing the two contributions. Restoring discarded rows and columns gives the claimed bound. Interchanging the sides yields the opposite bound.

Across every cut of this same tree, the number of different lists of external in- and out-neighborhoods for all relations on either side is bounded by $2^{8wsm}$. The [common cut tree argument](../SeeseOneSided/Operators.md) now applies. Root the binary tree, numbering the external profiles below each node from a bounded palette. A child profile determines its parent profile by restriction, and each relation between two sibling profiles is constant. Store the two maps and the cross tables as finite node labels and the loop bits and colors at leaves. MSO on the tree follows the maps up to the children of the least common ancestor to read each relation. Thus all the given interpretations have bounded clique-width by the [tree-transduction characterization](https://www.cambridge.org/core/books/graph-structure-and-monadic-secondorder-logic/64B5637C839631A748DA06DD5BFBE52F). Empty or singleton domains require no cut argument. This proves the lemma.

## Applying the criterion

Assume nonuniversality. The family of differences is an MSO predicate on individual sets, by existentially choosing an edge and testing the word pointwise. Apply [Theorem 3 on anonymous stable families](Extension.md) separately to both families in Theorem 1. Take the disjoint union of their dictionaries as $D$. Write $S_d\subseteq A$ for the named set at $d$. Each column belongs to boundedly many such sets. Each edge $rs$ supplies a definable bounded list $J_{rs}$ of names whose symmetric difference is its difference word. Each root $r$ supplies a corresponding list $J_r$ for its row. Use the same list for both orientations of an edge, as the selection uses the word itself.

Take $V$ to be the disjoint union of the row and column sorts. Test the following linear equations for $x\in\mathbb F_2^D$ and a potential $y\in\mathbb F_2^V$.
$$
 y_r+y_s=\sum_{d\in J_{rs}}x_d\quad(rs\in E(G)),\qquad
 y_r=\sum_{d\in J_r}x_d\quad(r\text{ a root}),\qquad
 y_a=0\quad(a\in A).
$$
These are MSO tests because the lists have bounded size. The set $X$ of inputs admitting a solution is a subspace. For each such input the solution is unique since the difference of two solutions vanishes at roots and is constant on components. Hence the equations test the graph of a linear map on $X$. No claim is needed that arbitrary dictionary assignments are consistent around cycles.

For each column $a$ take $z_a(d)=[a\in S_d]$, and use the zero vector at all other indices. This is a definable bounded-support family. For $z_a$ the actual column of $M$, extended by zeros, is a solution by the dictionary identities. In particular every required test vector belongs to $X$. The lemma recovers $M$ with its sorts, giving the desired contradiction for the matrix assertion.

For the adjacency assertion record also the matching of column copies to their original row copies. To do this enlarge $D$ by a fresh copy of $V$, enlarge $X$ by the unrestricted summand $\mathbb F_2^V$, and add an output map returning that summand. Extend the previous tests by zeros and add a second family of test vectors, zero on the old dictionary and equal to the unit of the matched row at each column index, zero elsewhere. The lemma now also recovers the matching. This allows an interpretation of the original graph on the column vertices and proves the theorem.

## More general equations

The same argument works with an MSO predicate specifying constraints $(B,E)$, where $B$ is a row subset of uniformly bounded size and $E$ its actual row sum as a subset of columns. Assume the family of all such right sides has bounded Littlestone dimension. If the only row assignment with zero sum on every $B$ is zero, the equations
$$
 \sum_{r\in B} y_r=\sum_{d\in J_E} x_d
$$
again have unique solutions on their feasible domain, and the same proof gives both conclusions. This includes systems of overlapping constraints of unbounded multiplicity at rows. A uniform rank test need not be given in the hypotheses. The uniqueness assertion itself is an MSO condition by the bounded size of the left sides.
