# Independent extensions by homogeneous half-graphs

The [matrix recurrence argument](../SeeseMinimal/Minimal.md) produces an eventual class of finite patterns from a hypothetical nonuniversal class of unbounded clique-width. We strengthen the [independent extension theorem](../SeeseMinimal/Extensions.md). Every member has an invertible attachment with each new column of that attachment replicated along an arbitrarily long half-graph. One can require uniform cross entries between different half-graphs, irrespective of their lengths. The proof also gives a direct sufficient condition for universality that needs no recurrence assumption.

All matrices are binary, with rows and columns on disjoint named sides, and width refers to clique-width of the associated bipartite graph. We allow ordinary vertex-set MSO transductions with fixed finite copying and unary parameters. Universality means producing every nonempty finite simple graph.

## A local elimination rule

For a matrix $M$ on rows $B$ and columns $C$, and $U\subseteq B$, let
$$
 S(U)=\{c\in C \mid \sum_{b\in U}M(b,c)=1\}
$$
with addition modulo two. Use the analogous notation for $U\subseteq C$. A ladder of length $h$ is a submatrix with entries $[i\le j]$ on two ordered lists of length $h$.

Fix $r,h\ge1$. Use as checks on the row side all $U$ of size at most $r$ such that $M[B,S(U)]$ has no ladder of length $h$. Use the transposed rule for checks on columns. Both predicates on individual sets are first-order relative to their membership and the matrix. No common order is required.

**Lemma.** The family of all output sets of these checks has bounded Littlestone dimension, uniformly in $M$.

Indeed consider the row-side outputs and suppose we had an arbitrarily long ladder of sets $S(U_i)$ with test columns $c_j$, the membership bit being $[i\le j]$. All $c_j$ lie in $S(U_1)$. By thinning the indices together we can assume all $U_i$ have common size $s\le r$. List their elements in arbitrary order. For every $i<j$ record the vectors of $s$ bits at $c_j$ on $U_i$ and at $c_i$ on $U_j$. Finite Ramsey gives an arbitrarily long sublist with both vectors fixed. The vectors have different parities and so differ at some position. The rows at that position have one constant value above the diagonal and the other below it on the chosen columns. In length $2h$ take odd rows and even columns if the upper value is one. Otherwise reverse the common order first. This yields a ladder of length $h$ in $M[B,S(U_1)]$, impossible. The selected rows are distinct since the ladder distinguishes them. Apply the same proof on the opposite side. A ladder in the union has its test points all on one side by its first member. The classical tree bound converting bounded ladder length to bounded Littlestone dimension now proves the lemma, see [Terry](https://arxiv.org/abs/2612.17912).

Let $K$ be the space of vectors on $B\cup C$ having zero sum on every check. Mark any information set $R$ for $K$, meaning that restriction to $R$ is a linear isomorphism onto the full coordinate space on $R$.

**Elimination theorem.** If a fixed transduction supplies matrices of unbounded width admitting choices with bounded width on $R$, the host is universal. The same conclusion holds if the surviving matrices merely exclude a fixed ladder.

For the proof use the [partial linear reduction](../SeeseOrders/Reduction.md). If $A$ is the symmetric adjacency matrix on the two sorts then $A1_U=1_{S(U)}$. The pairs $(1_U,1_{S(U)})$ fit the [span theorem](../SeeseOrders/Span.md) since bounded-size sets on the first sort have bounded dimension and the output family on the second sort has bounded dimension by the lemma. Use one set on each sort in the generator list, with the bit given by union across the two disjoint sorts. Swapping and taking the orthogonal complement gives exactly the required enclosure with kernel $K$. If the survivors exclude a ladder, their width is bounded under nonuniversality by the [edge-stable theorem](../SeeseOverlap/Stable.md). This proves both assertions.

## Attachment theorem

For a finite pattern $H$ with $r$ vertices in total, and an integer $l\ge1$, require the following extension in a larger matrix.

* For each of $r$ indices take a fresh ladder of length $l$, all these ladders disjoint from each other and from $H$. In each ladder designate one of its two sides.
* All vertices on a given side of a ladder have the same adjacency vector on $H$. The $r$ vectors of the designated sides form a basis of the binary space on $V(H)$.
* Between any two ladders the entries from the rows of either to the columns of the other are constant on that rectangle. These two constants may differ.

For the empty pattern use the empty extension.

**Theorem.** Every member $H$ of the eventual class $\mathcal D$ of the recurrence argument has such an extension in $\mathcal D$ for every $l$. Consequently one can perform any fixed finite number of rounds, using the entire preceding pattern at each new round. A word on any of the earlier vertices remains detectable throughout a whole designated side of one fresh ladder in every later round, whenever the word is nonzero.

**Proof.** Assume $r>0$. First choose a length $m$ sufficiently large that $r$ disjoint ladders of length $m$, each already having both side vectors constant on $H$, can be shortened to length $l$ with all the required cross entries constant. Indeed for each pair of ladders color the product of their index lists by the two cross entries. A finite product of two sufficiently long lists contains a monochromatic rectangle of any prescribed dimensions with this four-coloring. Keep sufficiently many positions on one side, pigeonhole the full color vectors on the other, then pigeonhole the common colors on the first side. Apply successively to all pairs, budgeting the sizes backwards, and in each ladder retain both vertices of each kept index.

Choose $L>r+2rm+2^r m$ and $h>2^r L$. Apply the elimination rule with $r,h$ to the original recurrence witnesses $G_n$ with widths tending to infinity. Under nonuniversality the widths on their information sets $R_n$ tend to infinity, by the elimination theorem on any putative bounded subsequence. Each $R_n$ inherits membership in the hereditary stage of its witness. Since avoiders of $H$ have bounded width in sufficiently late stages, for all large $n$ there is a copy of $H$ inside $R_n$.

Partition the vertices of each side of $G_n$ by their adjacency vectors on this copy. Call a column vector heavy if its column class supports a ladder of length $L$ against arbitrary rows. Similarly for row vectors. Here heaviness is computed in the full witness. We claim that the heavy column vectors restricted to the row vertices of $H$ span that coordinate space. Otherwise some nonempty subset $U$ of those row vertices has even intersection with every heavy column vector. Since $U$ lies inside $R_n$, it cannot be a check. Indeed any check vanishes on $K$, whereas every assignment on $R_n$ extends to $K$. Thus $M[B,S(U)]$ contains a ladder of length $h$. One column pattern occurs on at least $L$ positions of that ladder. Keeping their paired positions yields a heavy vector detected by $U$, a contradiction. The transposed argument gives spanning on the other side. Since row and column vectors are supported on complementary parts of $H$, choose bases separately to obtain the $r$ designated vectors.

For each chosen vector take a witnessing ladder of length $L$ in turn. Remove indices meeting $H$ or any previously retained ladder. At most $r+2rm$ indices are lost. Thin the undesignated side to a common vector on $H$, keeping $m$ paired positions by the bound on $L$. Apply the cross-entry thinning above. The resulting pattern has bounded size independent of $n$, so some such pattern occurs infinitely often and belongs to $\mathcal D$. This proves the theorem.

The proof actually provides such extensions for **every** copy of $H$ inside $R_n$ for these parameters. Iteration in $\mathcal D$ does not require compatibility of the successive information sets.

## A sufficient finite exclusion criterion

Fix $r,l\ge1$. Suppose a fixed transduction produces matrices of unbounded width in which **no** ladder of length $r$ admits the displayed attachment of length $l$. Then the host is universal. Indeed use the same $m,L,h$ for the pattern having $2r$ vertices and apply the elimination rule with support bound $2r$. The proof inside a single witness shows that the information set must omit the ladder of length $r$. Apply the second part of the elimination theorem.

More generally start with a ladder of length $r$ and prescribe any fixed sequence of attachment lengths $l_1,\ldots,l_t$. Suppose no tower of this shape occurs. This too suffices for universality, without any hereditary assumption. Indeed each level has a fixed number of vertices determined by the preceding size and the new length. Starting on a sequence of matrices of widths tending to infinity, apply the rule for the last step first, with the support bound equal to the penultimate size. Every copy of a penultimate pattern in the surviving submatrix would have the required extension back in the original matrix, so the shorter tower is absent. The surviving sequence is still selected by a fixed transduction, and under nonuniversality its widths still tend to infinity. Repeat for the preceding steps. After $t$ steps the remaining matrices omit the initial ladder, contradicting the edge-stable theorem.

Each fixed exclusion is a finite list of forbidden configurations on the original matrices. The proof does not infer universality just from the presence of these attachments.



## Why the extensions alone do not give universality

A bounded-width class can realize the entire sequence of finite tower requirements starting at ladders. At each round give every existing vertex a private new ladder. Join the vertex to every point of the opposite side of that ladder, with no other edges between old and new vertices or between new ladders. The designated vectors are unit vectors, and all cross entries vanish.

For a width bound, view each attached ladder as a separate piece with one attachment vertex. A ladder has a constant-label construction by adding row and column pairs in increasing order, each new column joining all rows created up to and including its own index. Preserve separate final labels for rows and columns. Each vertex can have arbitrarily many further ladders attached to it at later rounds. Construct the final graph recursively from its first ladder, substituting for a leaf vertex the expression for that vertex and its private attachments. Only the original vertex is exposed in the required creation label. To implement this substitution, build each private ladder with its own recursive substitutions completed, join the required side to the exposed vertex using a fresh label for that vertex, then move both ladder sides to one inactive label. Never use that inactive label in an edge addition or recolor it. The same fixed palette is reusable at every depth because each substituted expression is evaluated before union with the rest. Thus even arbitrary tower depth does not by itself force large clique-width.
