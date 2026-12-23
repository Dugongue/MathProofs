# Localizing width when every row transversal is stable

We work with finite zero-one matrices, viewed as bipartite graphs with the two shores marked. Width means clique-width of that graph. A host is nonuniversal if ordinary vertex-set MSO transductions with unary advice and fixed finite copying cannot produce all finite simple graphs. All supplied data are obtained simultaneously by fixed such transductions on selected inputs and assignments. No test for the correct assignment is required.

**Theorem 1.** Suppose a nonuniversal host supplies matrices $M$ on rows $B$ and columns $C$, and a partition $\mathcal P$ of the rows. Suppose there is a fixed $h$ for which no submatrix
$$
 M(x_i,y_j)=[i\le j]\quad (1\le i,j\le h)
$$
has its rows in distinct parts. Then the matrices have bounded width if and only if the strips $M[P,C]$ have uniformly bounded width for individual $P\in\mathcal P$.

There is no bound on how many rows in a part can see a given column. Arbitrarily large complete rectangles may cross the partition. The hypothesis says precisely that all matrices obtained by choosing at most one row per part have uniformly bounded ladder length.

More precisely, $M$ agrees with a supplied matrix of bounded width off rectangles $P\times C_P$ where each column belongs to only boundedly many $C_P$. This structural assertion does not require the bound on individual strip widths.

## Majority words

We can take $h\ge 2$. Put $e=2h$ and choose a fixed integer $a>4h+he+h$. Use the family $\mathcal H$ of binary words on $C$ formed as follows. Take any $a$ rows from distinct parts such that at each column at most $e$ rows disagree with the majority. Take their coordinatewise majority word. These words are given by a fixed MSO predicate on sets of columns. They need no individual names.

Two properties are important.

1. The family $\mathcal H$ has no ladder of length $h$. Otherwise, on the $h$ test columns at most $he$ rows of any defining list fail to reproduce its majority word. Choose one faithful row successively from each list, avoiding parts already used. There are enough possibilities since each list uses distinct parts. This would lift the ladder to a forbidden one in $M$. The [tree bound of Terry](https://arxiv.org/abs/2612.17912) thus gives uniformly bounded Littlestone dimension.
2. For every fixed $b$ there is a bound $t(b)$ for the number of parts in which some row passes any Boolean test of at most $b$ specified columns that vanishes on every member of $\mathcal H$. The test may depend arbitrarily on the instance.

To prove the second property, choose a passing row in each of many distinct parts. Retain many agreeing on all tested positions and order them arbitrarily. Color each increasing $2h$-tuple by the set of all bit strings realized on that tuple by columns. By finite Ramsey, sufficiently many initial parts give a homogeneous sequence of length $a$. If some column has more than $2h$ occurrences of each bit, it realizes $0^h1^h$ or $1^h0^h$ on some increasing $2h$-tuple. Indeed consider which bit reaches its $h$-th occurrence first. By homogeneity the same string is available on every tuple. On a central list of $h$ rows, with $h$ spare rows on each side, padding by earlier and later rows then realizes every cut of that list by a column. Reversing the order if needed gives a forbidden ladder. Consequently the sequence gives a member of $\mathcal H$ agreeing with the passing rows on the test. This is impossible. This proof adapts the [bounded-coordinate argument](../SeeseOverlap/Stable.md) to counting parts instead of words.

## Dictionary and projection

Use the [bounded-coordinate dictionary construction](../SeeseOrders/Orders.md) for $\mathcal H$. It supplies a named sort $D$, supports $S_z\subseteq C$ of point multiplicity at most $b$, and MSO tests $f_z$ of at most $b$ fixed coordinates of an input word for a uniform $b\ge 1$. The coordinates depend on $z$ and on the instance, independently of the input word. For all $H\in\mathcal H$ we have
$$
 |\{z:f_z(H)=1\}|\le b,\qquad
 H(y)=\sum_{z:y\in S_z} f_z(H)\pmod 2 .
$$
The tests are defined on arbitrary input words. Only the displayed conclusions require membership in $\mathcal H$. If the family is empty we may use the empty dictionary.

Apply the tests to the actual rows, writing $L(x,z)=f_z(M_x)$. Two consequences of property 2 are as follows.

* For each column $y$, the identity $M(x,y)=\sum_{z:y\in S_z}L(x,z)\bmod 2$ fails somewhere in at most $t(1+b^2)$ parts. Its failure is a Boolean test of at most $1+b^2$ positions vanishing on $\mathcal H$.
* For any $b+1$ distinct names the conjunction of their tests passes somewhere in at most $t(b(b+1))$ parts. Hence $L$ excludes a fixed biclique with its rows in distinct parts.

In the second assertion one cannot replace a row witnessing the whole conjunction by separate rows in its part. Instead use the [contact graph theorem](../SeeseResidual/Parts.md) on the bipartite graph of $L$, with the row parts and singleton parts on the name side. A biclique of side at least two on a partial transversal must have one shore of rows from distinct parts and the other of names. Thus the graph
$$
 P\sim z\quad\Longleftrightarrow\quad\exists x\in P\ L(x,z)=1
$$
has bounded treewidth. Name the parts by a unary transversal and supply a bounded-outdegree orientation of the contact graph by the [sparse graph lemma](../SeeseOverlap/Foundations.md). Write $d$ for the outdegree bound.

## A common prediction and bounded overlap

Keep in $L'$ only the ones of $L$ on contacts oriented from the row part to the name. Each row of $L'$ now has at most $d$ ones. Put
$$
 W(x,y)=\sum_{z:y\in S_z}L'(x,z)\pmod 2 .
$$
This is a supplied matrix of bounded width. Indeed the incidence relations from $x$ to its retained names and from $y$ to its support names together have bounded outdegree. Their underlying tagged graph excludes a fixed biclique by counting edges and has bounded width by the sparse graph lemma. The displayed test uses only bounded intersections.

Let $C_P$ consist of the columns where some row of $P$ differs from $W$. In addition to the $t(1+b^2)$ possible parts for failure of the original identity at $y$, there are at most $bd$ parts reached from a name $z$ with $y\in S_z$ by an arc $z\to P$. In every other part the prediction is exact at $y$. Hence $C_P$ has the asserted point multiplicity across parts. Both the parts and the sets $C_P$ are supplied. This proves the structural assertion.

Suppose now that the strips have uniformly bounded width. Use the pieces $P\cup C_P$ with the edges of $M[P,C_P]$, and include isolated singletons if needed for unused vertices. The pieces are distinguished by their row sets, have bounded overlap and carry graphs of bounded width. The [bounded overlap theorem](../SeeseOneSided/Covers.md) recovers their joint encoding with bounded width. It records the piece memberships as well as the local edges. Include $W$ by joint interpretation on tagged copies with matching links, and read the local bit in the piece of $x$ when $y$ belongs to it, using $W$ elsewhere. This gives bounded width for $M$. The converse follows by taking induced subgraphs.

## A cover formulation

Suppose the row side is covered by a definable family of bounded Littlestone dimension and the strips on single members have bounded width. Suppose also that, for arbitrarily large $s$, every ladder of length $s$ has its rows covered by at most $f(s)$ members with $f(s)/s$ tending to zero along these sizes. Then the full matrix has bounded width under nonuniversality.

Use the [partition theorem for stable families](../SeeseResidual/Partitions.md). Each part lies in a member and each member meets at most $m$ parts. Choose $s$ with $mf(s)<s$. A ladder of length $s$ with its rows in distinct parts is impossible, so Theorem 1 applies. This is a one-shore condition. The column set has no imposed partition.
