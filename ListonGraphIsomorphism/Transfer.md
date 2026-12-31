# Logarithmic counting width inside a single matching family

Let $G$ be a finite group of order $n\ge5$. Write $T(G)$ for the graph of the $n^2$ cells $(x,y,z)$ with $xyz=1$, joining distinct cells agreeing in one coordinate. Write $U(G)=F(T(G))$ using [Theorem 1](Template.md). An ordered pair of group elements specifies a cell by the first two coordinates.

**Theorem 3.** The following assertions hold.

1. $U(G)\cong U(K)$ exactly when $G\cong K$, and for groups of equal order the number of isomorphisms is $6n^2|\operatorname{Iso}(G,K)|$.
2. A winning strategy for Duplicator with $4p$ pairs of pebbles in the bijective marked-subgroup game on $G,K$ gives one with $p$ pairs in the ordinary bijective graph game on $U(G),U(K)$. This remains true with the added matching named separately, all seven types named, and the pair fibres marked by an equivalence relation.
3. Suppose $G$ has class two, exponent three and $Z(G)=G'$ of order $27$. Put $d=\log_3 n-3$. The minimum number $b$ of vertices of $U(G)$ whose pointwise stabilizer is trivial satisfies

$$
\left\lceil\frac{d+2}{4}\right\rceil\le b\le
1+\left\lceil\frac{d+2}{4}\right\rceil .
$$

**Consequence using Liston.** The lower-bound pairs of [Liston, Theorem A, counting Version II](https://doi.org/10.5281/zenodo.23579874) give infinitely many pairs of nonisomorphic simple graphs on $N=7\binom{n^2}{2}$ vertices requiring $\Omega(\log N)$ counting Weisfeiler–Leman dimension. Both are obtained from the very same $B_{n^2}$ by adding exactly $3n^2(n-1)/2=\Theta(N^{3/4})$ matching edges apiece. Indeed a cell has three disjoint sets of $n-1$ neighbours. For each graph, its matching is the unique minimum-rank correction under the unit row and column budgets, and the optimal binary rank is $n^2+5$. Its rank-width is $\Theta(\sqrt N)$. The base size is $(\log_3 N)/16+O(1)$.

Here the deep input is the existence of the hard group pairs. The deductions below do not depend on the proof of their existence. The Latin-square step is related to [Chen and Li, Corollary 3.5](https://arxiv.org/pdf/2612.27922v2#page=11). The additional pair encoding must handle unordered representatives and the full automorphism action.

## Recovering the group and counting all maps

The $n$-cliques of $T(G)$ are precisely the lines obtained by fixing a coordinate. Indeed choose two members of a clique on a line. A cell outside the line which meets both must use their two other coordinates in opposite ways, giving at most two possibilities. If there is an outsider it meets at most two cells on the line. Such a clique therefore has size at most four. Disjointness of lines recovers the three parallel classes, since any two coordinates determine a cell.

Cyclic rotation and reversal with inversion of all entries preserve the equation $xyz=1$ and realize all six permutations of classes. After one such adjustment a graph isomorphism acts separately by bijections $f,g,h$ on the coordinates. Necessarily

$$
f(x)g(y)=h((xy)^{-1})^{-1}.
$$

Set $a=f(1)$ and $b=g(1)$. Substituting one identity at a time gives a common map $\phi(x)=a^{-1}f(x)=g(x)b^{-1}$. The displayed equation gives $\phi(xy)=\phi(x)\phi(y)$ and

$$
(f(x),g(y),h(z))=(a\phi(x),\phi(y)b,b^{-1}\phi(z)a^{-1}).
$$

Conversely these all work. Uniqueness and Theorem 1 give the claimed count. This is the three-coordinate version of the product-relation argument in [face holonomies, Lemma 2.1](../FaceHolonomiesClassifyNonAbelianCFIStructures/Proof.md).

For intrinsic reconstruction, choose the roles of the lines and one base cell. Regard the third coordinate as a symbol, and identify rows and columns with symbols via the base column and base row. In an ordinary group table with base $(r,c)$ the induced operation is $u*(v)=u(rc)^{-1}v$, isomorphic to the original by $u\mapsto(rc)^{-1}u$. Renaming symbols and changing roles leave the recovered isomorphism type unchanged. This recovers a group for the [canonical form construction](Frames.md).

## Four group pebbles per output pebble

In the group game a legal position extends the correspondence of marked elements to an isomorphism of the subgroups they generate. In particular it preserves all equalities between words in the marks. Each output vertex consists of an unordered pair of distinct cells and one type. Use four group pebbles for the two ordered pairs of coordinates of a chosen ordering of the cells.

After lifting an output pebble, free its four slots. Forgetting marks preserves a winning position. Use the next four group responses successively, branching over every possible selection after each offered bijection. This gives a bijection on ordered quadruples since at each prefix the children correspond bijectively. Each paired leaf is a winning continuation, with the older marks still in place. Equality of the two cells is preserved in both directions, so restrict to distinct cells.

A bijection of ordered representatives need not descend to unordered pairs. Project every matched leaf to an edge of a bipartite multigraph whose two sides are the unordered cell pairs in the two structures. Every vertex has degree two, counting multiplicity. Alternating edges of each even cycle, including a possible double edge, give a perfect matching. Use this bijection of unordered pairs for all seven types, keeping a realizing ordered leaf for each matched pair. This defines the response before Spoiler selects a vertex on either side.

The selected leaf preserves equality of cells, intersection sizes of pairs and equality of any one of the three cell coordinates, since the last coordinate is a word in the first two. These facts preserve every relation used in the template and its matching, including the optional named relations. They hold jointly with older leaves. Induction gives the claimed strategy. The same proof works when Spoiler chooses the other side because the matched leaves are paired by bijections.

Counting Version II uses the marked-subgroup condition. Under the convention identifying dimension $k$ with $k+1$ pebble pairs, $4(\ell+1)\le k+1$ suffices to transfer indistinguishability to graph dimension $\ell$. The constant shift has no effect on the logarithmic consequence. Liston's pair statement is a worst case up to an order bound. Its witnessing orders are unbounded and the lower bound in the order bound implies the corresponding lower bound in the actual order. Finally $\log N=4\log n+O(1)$.

## How many pins kill all symmetry?

A base is a set of vertices whose pointwise stabilizer is trivial. Let $V=G/Z(G)$ and $W=Z(G)$, vector spaces over $\mathbb F_3$ of dimensions $d$ and three. Each linear map $\lambda:V\to W$ gives the automorphism $g\mapsto g\lambda(\bar g)$ in multiplicative notation. Its inverse uses $-\lambda$.

For $b\ge1$ pins, there are at most $2b$ cells involved. Translate one of them to $O=(1,1)$ in two-coordinate notation by the class-preserving maps above. The remaining cells involve at most $4b-2$ vectors of $V$. All shears vanishing on their span fix every pin. In fact the stabilizer contains an elementary abelian subgroup of rank at least $3\max(0,d-4b+2)$. This proves the lower bound.

For the upper bound choose lifts $g_1,\ldots,g_d$ of a basis of $V$. They generate $G$, since their subgroup times the centre is $G$ and their commutators therefore generate $G'=Z(G)$. Use any one fixed tree type throughout. A pin specifies an unordered pair of cells.

Pack $g_3,\ldots,g_d$ in order into blocks of four, padding the last with identities. For each block $(a,b,c,e)$ pin the pair of cells $\{(a,b),(c,e)\}$. Let $s$ be the product of the first entries $a$ of all blocks in their given order, using the identity for no blocks. Add the two pins

$$
\{O,(1,g_1)\},\qquad \{O,(g_2,s)\}.
$$

Their intersection fixes $O$, and both other cells are fixed. The row class is fixed since the first two cells share a row. By the classification of maps, the action either comes from an automorphism $\phi$ of $G$ or also interchanges column and symbol. In the latter case the extra operation sends $(x,y,z)$ to $(x^{-1},z^{-1},y^{-1})$. On the first two coordinates modulo the centre the resulting action is

$$
(u,v)\mapsto(-\bar\phi u,\bar\phi u+\bar\phi v).
$$

Fixing $(g_2,s)$ would force $\bar\phi(\bar s)=\bar g_2+\bar s$. Yet every packed first entry maps in the quotient to the negative of a first coordinate from its own block. Their sum has no $\bar g_2$ component. Thus this interchange is impossible.

Now $\phi$ fixes $s$. Exchanging a packed pair would replace its contribution $\bar a$ to $\bar s$ by $\bar c$ or zero. No other block contains $\bar a$ and the basis vectors are independent. Hence no exchange occurs. Every generator is fixed, proving the upper bound with $2+\lceil(d-2)/4\rceil$ pins. $\square$
