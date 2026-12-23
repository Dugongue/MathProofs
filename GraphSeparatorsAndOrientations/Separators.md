# Strongly sublinear separators need not give a bounded-treewidth quotient at the same exponent

## Statement

Zdeněk Dvořák and David R. Wood ask in [*Product Structure of Graph Classes with Strongly Sublinear Separators*, Open Problem 6](https://arxiv.org/pdf/2208.10074) whether a hereditary class with balanced separators of size $O(n^{1-\varepsilon})$ always embeds in products $H\boxtimes K_m$ with $\operatorname{tw}(H)$ bounded and $m=O(n^{1-\varepsilon})$. A balanced separator leaves every component with at most half the original vertices.

**Theorem.** There is a subgraph-closed class with balanced separators of size at most $4n^{1/3}$ such that, for every positive integer $h$, some $n$-vertex member admits no embedding as a subgraph of $H\boxtimes K_m$ with

$$
\operatorname{tw}(H)\le h-1,\qquad m\le h n^{1/3}.
$$

This gives a negative answer for $\varepsilon=2/3$. The argument is an informal mathematical proof.

The construction uses two different features of parallel paths. Their lengths make them expensive to retain in a small subgraph. Their multiplicities make it expensive for a separator in a product to separate the endpoints. Nested intervals of indices control which vertices can still communicate when the longer paths have been cut.

## Two elementary observations

In an embedding into $H\boxtimes K_M$, label each vertex by its $H$-coordinate. Each label occurs at most $M$ times, and adjacent vertices have equal or adjacent labels. Fix a tree decomposition of $H$ with bags of size at most $h$. We may take both $H$ and its decomposition finite by restricting to used labels and a finite subtree witnessing the decomposition. Each label $a$ occurs on a nonempty subtree $T_a$ of the decomposition tree. Subtrees of adjacent labels intersect. A bag therefore accounts for at most $hM$ vertices of the embedded graph.

For any edge of the decomposition tree, the intersection of its two bags separates labels whose subtrees lie entirely on opposite sides. Indeed, a label avoiding the intersection has its subtree entirely on one side, and two such labels on opposite sides cannot be adjacent. The analogous statement holds for a single tree node and the components left by deleting it. Thus if path endpoints have labels entirely on opposite sides, each such path uses an **internal** vertex accounted for by the separating bag or bag intersection. At most $hM$ paths with pairwise disjoint interiors can do so, even when endpoints are repeated.

We also use the following sparse graphs. Fix $0<\rho<1/8$, and take $d=\lceil 2/\rho^2\rceil$. For each integer $t\ge1$ there exists a simple graph $F_t$ on $t$ vertices with at most $dt$ edges such that any two disjoint vertex sets of size at least $2\rho t$ have at least $\rho t$ edges between them. To see this, sample $dt$ independent uniform ordered pairs of vertices. For given disjoint sets of sizes at least $\rho t$, the probability of missing them in the specified order is at most $\exp(-dt\rho^2)$. There are at most $3^t$ choices of the two sets, and $3^t e^{-2t}<1$. Drop loops, orientations and repetitions in a successful sample. If two sets of size at least $2\rho t$ had fewer than $\rho t$ edges between them, removing the endpoints of those edges from the first set would contradict the property just obtained.

## The graphs

Fix $h\ge1$. Set

$$
\delta=\frac1{8(h+1)},\qquad
\rho=\frac{\delta}{8},\qquad
A=\frac{2h}{\rho},\qquad
B=\frac{h^2}{\delta},\qquad
D=1+(d+h)A(h+1)^3.
$$

Here $d$ is as above and $A,B$ are integers. Choose positive integers $r_0,\ldots,r_h$ forming a strictly increasing divisibility chain. Write $P_0=1$ and $P_i=P_{i-1}Br_i$ for $1\le i\le h$. Choose them so that

$$
\frac{DP_i}{r_i^2}\le\frac1{(h+1)h^3}
\qquad(0\le i\le h).
\tag{1}
$$

This is possible successively. At level zero the left side is $D/r_0^2$, and at level $i>0$ it is $DBP_{i-1}/r_i$, so any sufficiently large multiple of $r_{i-1}$ works.

Put $M=r_h$ and $t_i=M/r_i$. Construct a rooted tree of levels $0,\ldots,h$. The root carries the index interval $\{1,\ldots,t_0\}$. Each node at level $i-1$ has $Br_i$ children. Divide its interval into consecutive intervals of size $t_i$, assigning each resulting interval to exactly $Br_{i-1}$ children. This gives the required count because $t_{i-1}/t_i=r_i/r_{i-1}$. There are $P_i$ nodes at level $i$.

Each tree node $v$ at level $i$ has a separate set $S_v$ of $t_i$ branch vertices, one per index in its interval $I_v$. Equal indices at distinct nodes denote distinct vertices. Specify two kinds of pairs at $v$.

* Within $S_v$ take the edges of a copy of $F_{t_i}$.
* For each ancestor $u$ strictly above $v$ and each index $j\in I_v$, pair the vertex of index $j$ at $v$ with the vertex of index $j$ at $u$.

For every pair specified at level $i$, insert

$$
R_i=Ar_i
$$

paths between its endpoints, each having exactly

$$
L_i=(h+1)^3t_i^2
$$

internal vertices. All internal vertices are fresh, distinct even across different pairs. Use only the path edges. This is a finite simple graph $G_h$.

A level-$i$ node specifies at most $(d+h)t_i$ pairs. Its contribution, counting the branch vertices and all internal vertices of paths it specifies, is at most

$$
t_i+(d+h)t_i R_i L_i\le D M^3/r_i^2.
$$

Hence (1) gives

$$
n=|V(G_h)|\le D M^3\sum_{i=0}^h P_i/r_i^2\le M^3/h^3.
\tag{2}
$$

## Separators in all subgraphs

Take any nonempty subgraph $J$ of $G_h$ on $s$ vertices. Call a level long if $t_i>s^{1/3}/(h+1)$. From every path specified at a long level that survives intact in $J$, delete one internal vertex. Since each such path uses more than $(h+1)s^{2/3}$ distinct internal vertices, the deleted set $Z$ has size at most $s^{1/3}/(h+1)$.

We give a tree decomposition of $J-Z$ with bag size at most $\max\{3,s^{1/3}\}$. First consider the auxiliary graph on the surviving branch vertices in which two vertices are joined when an intact path still connects them from the construction. If every level is long there are no such edges and singleton bags suffice. Otherwise let $j$ be the first level that is not long. Partition the root interval into aligned intervals of size $t_j$. Each remaining auxiliary edge has both indices in a single such interval. This holds for within-node edges because intervals are nested or disjoint, and for ancestor edges because their indices agree.

For each aligned interval $I$, take a copy of the rooted tree. At its node $v$ put in one bag all surviving branch vertices indexed in $I$ from the nodes on the root-to-$v$ path, including $v$. Each bag has size at most $(h+1)t_j\le s^{1/3}$. The bags containing a given vertex form the descendant subtree of its own node in exactly one copy. Every auxiliary edge is covered at the node specifying it. Connect these trees arbitrarily into one tree.

For each intact path $x,z_1,\ldots,z_L,y$, attach to a bag containing $x,y$ a chain of bags

$$
\{x,y,z_1\},\ \{y,z_1,z_2\},\ \ldots,\ \{y,z_{L-1},z_L\}.
$$

Every broken path contributes only segments with at most one branch endpoint each, so edge bags and singleton bags suffice for those segments, attaching at the branch endpoint when present. This proves the claimed decomposition bound.

Assign each remaining vertex to one bag containing it. A weighted centroid of the decomposition tree has at most half the assigned mass in each component of its complement. Such a node exists by walking toward a component with more than half the mass whenever there is one. Removing its bag separates the remaining graph accordingly by the subtree condition. Together with $Z$ this gives a balanced separator of size at most $4s^{1/3}$. The bound is uniform in $h$.

## Obstruction to the product

Suppose $G_h$ has a labeling in a graph $H$ as in the first observation, with capacity $M$ and decomposition bags of size at most $h$. Write $\lambda(v,j)$ for the label of the branch vertex of index $j$ at $v$.

**Concentration.** For every construction node $v$ at level $i$ some decomposition bag $C_v$ contains the labels of all but at most $\delta t_i$ vertices of $S_v$.

Indeed, for each decomposition tree edge consider the two sides after it is cut. Count a vertex of $S_v$ on a side only if its entire label subtree lies on that side. Both sides cannot count at least $2\rho t_i$ vertices. Otherwise the internal graph $F_{t_i}$ would give at least $\rho t_i$ crossing pairs, hence at least

$$
\rho t_i R_i=2hM
$$

paths with disjoint interiors crossing the cut, contrary to the first observation. Direct the edge toward the side counting at least $2\rho t_i$ vertices if such a side exists, and arbitrarily otherwise. Take a sink $z$ in this oriented finite tree.

Each component of the decomposition tree minus $z$ contains the entire label subtrees of fewer than $2\rho t_i$ vertices of $S_v$. If more than $\delta t_i=8\rho t_i$ labels counted with multiplicity were absent from the bag at $z$, group those vertices by these components. Accumulate groups until their union has at least $2\rho t_i$ vertices. Its size is less than $4\rho t_i$, leaving at least $2\rho t_i$ in the other groups. The same mixing argument gives at least $2hM$ internally disjoint paths through the bag at $z$, again impossible. This proves concentration.

**Choosing a branch of the construction tree.** We select successive nodes $v_0,\ldots,v_h$ on a root-to-leaf path and disjoint sets of labels $D_i\subseteq C_{v_i}$. An index in $I_{v_i}$ is good at stage $i$ if its branch vertex at every $v_a$ for $0\le a\le i$ has label in $D_a$. We maintain a proportion of bad indices at most $(2i+1)\delta$.

Take the root for $v_0$ and put $D_0=C_{v_0}$. Concentration starts the induction. Suppose the choices have been made up to level $i-1$. Put $U=\bigcup_{a<i}D_a$, of size at most $ih\le h^2$. For each child $v$ of $v_{i-1}$ consider two fractions in $I_v$.

1. The fraction already bad at stage $i-1$.
2. The fraction whose branch vertices at $v$ have labels in $U$.

The average of the first fraction over children is at most $(2i-1)\delta$, since all slices of the parent interval occur equally often. The average of the second is at most

$$
\frac{h^2M}{Br_i t_i}=\delta,
$$

because all child branch sets are disjoint and each label occurs at most $M$ times in the entire graph. Choose $v_i$ for which the sum of the fractions is at most $2i\delta$. Put $D_i=C_{v_i}\setminus U$. Concentration loses at most another $\delta$ fraction, proving the invariant. In particular, every stage has more than half its indices good, so each $D_i$ is nonempty.

**Intersection.** For each $i$ let

$$
W_i=\bigcup_{a\in D_i} T_a.
$$

These are connected subtrees of the decomposition tree since the subtrees for labels in $D_i$ all contain the node of the bag $C_{v_i}$. Suppose $W_a$ and $W_i$ were disjoint for $a<i$. A tree edge separates them. For every good index at stage $i$, the matching pair specified between $v_i$ and $v_a$ has endpoint label subtrees entirely on opposite sides. There are more than $t_i/2$ such pairs and therefore more than

$$
t_i R_i/2=AM/2>hM
$$

paths with disjoint interiors across this cut, impossible.

The $h+1$ subtrees $W_i$ thus meet pairwise. They have a common node by the Helly property of subtrees. For completeness, root the decomposition tree and choose among the subtrees one whose node nearest the root is deepest. Every other subtree meets this one, so the path from its own nearest node to a point of intersection contains that deepest nearest node. Thus every subtree contains it.

The common node has a bag meeting each of the $h+1$ pairwise disjoint label sets $D_i$. This contradicts the bag size bound $h$.

## Conclusion

Let the class consist of all subgraphs of the graphs $G_h$. It has the uniform separator bound proved above. By (2), even a cluster capacity of $h n^{1/3}$ is at most $M$ on $G_h$, so the product obstruction proves the theorem. For any proposed constant treewidth and constant multiplier in the cluster bound, taking $h$ larger than both defeats the proposed representation. The construction concerns unrestricted degrees and leaves the known positive results for bounded-degree and proper minor-closed classes intact.

## Quantitative consequence

The treewidth needed at a fixed multiple of the separator scale can be as large as $\Omega(\log\log n)$ along this family. To see this, put $Q=DB(h+1)h^3$, take $r_0=Q$, and use $r_i=2QP_{i-1}$ for $1\le i\le h$. These choices satisfy (1). The first ratio is two and each subsequent ratio $r_i/r_{i-1}$ is $Br_{i-1}$, so divisibility holds.

Now $P_i=2QBP_{i-1}^2$, hence $P_i=(2QB)^{2^i-1}$. Both $Q$ and $B$ grow at most polynomially in $h$. Thus $\log M=O(2^h\log(h+1))$. The number of vertices tends to infinity since there is a branch vertex at each leaf. By (2), $\log\log n=O(h)$. For any fixed $C>0$ and all $h\ge C$, an embedding with $m\le Cn^{1/3}$ consequently needs $\operatorname{tw}(H)\ge h=\Omega(\log\log n)$. This matches the order of the tree-depth upper bound at zero exponent gap in [Dvořák and Wood, Theorem 16](https://arxiv.org/pdf/2208.10074), since treewidth is at most tree-depth.
