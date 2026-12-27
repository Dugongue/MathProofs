# Two girth bounds for subdivisions of complete graphs

**Theorem.** Every nonempty finite simple graph of minimum degree at least four and girth at least 23 contains a subdivision of $K_5$. Every such graph of minimum degree at least five and girth at least 22 contains a subdivision of $K_6$.

Thus the respective Hajós implications hold at these girths, by passing to a vertex-minimal noncolourable subgraph, where deleting a vertex and extending a colouring gives the minimum degree. The unrestricted cases remain unresolved here.

[Kühn and Osthus](https://epubs.siam.org/doi/10.1137/040617765) give girth 27 uniformly in the minimum degree. We specialize the contraction and linkage approach. We retain the different exits from each contracted tree and control the cost of keeping them available simultaneously. For context on the unrestricted five-colour case see [The Dominating 4-Colour Theorem](https://arxiv.org/abs/2605.10112).

Use either row of the following table throughout. We seek $K_{d+1}$ and put $k=\binom d2$.

| $d$ | girth $g$ | $k$ | $D$ | $h$ |
|---|---|---|---|---|
| 4 | 23 | 6 | 81 | 13 |
| 5 | 22 | 10 | 128 | 35 |

## Contracting trees

Take a maximal collection of centres at mutual distance at least seven. Grow a simultaneous breadth-first forest from these centres. Each tree contains the full ball of radius three at its centre and has depth at most six. There are no extra edges within a tree by girth. Contract each tree to a vertex, discarding parallel edges, to obtain a simple graph $Q$.

We claim $\delta(Q)\ge D$. In each tree choose $d$ children of the root. At every selected nonroot vertex choose $b=d-1$ forward edges, continuing recursively on tree edges and stopping on edges leaving the tree. For an exit from depth $t$, assign weight $b^{3-t}$. Here $3\le t\le6$. The total weight is $db^3$, by conservation at each fork.

Two different exits going to the same other tree have their source endpoints at distance at least $g-14$ in the first tree. Indeed the two edges and the paths inside both trees give a cycle, with the second tree contributing at most twelve edges. In particular the endpoints are distinct. For a fixed destination we bound the sum of weights.

* For $d=4$ the separation is nine. A depth-three endpoint allows only depth-six companions in other first branches. They have distinct depth-two ancestors, so total weight is at most $1+9/27=4/3$. Otherwise depths four, five and six contribute at most $1/3,4/9,12/27$ respectively, by separation within each level.
* For $d=5$ the separation is eight. Depths three and four cannot coexist and contribute at most $\max(1,5/4)$. Depth-five endpoints have distinct depth-two ancestors, and depth-six endpoints have distinct depth-three ancestors. None of these latter ancestors descends from a depth-two ancestor used by a depth-five endpoint, since the endpoint distance would be at most seven. Charging to the twenty depth-two positions therefore gives weight at most $20/16$ from depths five and six combined.

Division by these bounds gives $108/(4/3)=81$ and $320/(5/2)=128$. Moreover, in each of the $db$ selected subtrees rooted at depth two, the exits reach at least $b^2$ different other trees. Their weight is $b^2$. Within such a subtree the maximum distance is eight, so repeated destinations are possible only in the second row and only at depth six in distinct depth-three branches, giving weight at most $4/64$ for any repeated destination. Destination sets of different subtrees need not be disjoint.

## A weighted boundary

For $U\subseteq V(Q)$ write $d_U(x)$ for the number of neighbours in $U$ and put

$$
 c(U)=\sum_{x\notin U}\min(1,d_U(x)/h).
$$

Choose a smallest nonempty $S$ with $c(S)\le4k$ and $\delta(Q[S])\ge4k+1$. The whole graph qualifies. Write $s=|S|$. Whenever $c(U)\le4k$ and $u=|U|\ge h$, counting crossing edges gives

$$
 u(D-u+1)\le 4ku,\qquad u\ge D+1-4k.
$$

In particular $s\ge58$ or $89$ respectively. In fact the same lower bounds hold as soon as $u\ge2k+2$. Only the second row needs checking, where for $22\le u<35$ one has $u(129-u)>40\cdot35$, impossible since crossing edges number at most $hc(U)$ in that range.

Any such $U$ of size at least $2k+2$ can be pruned to meet both conditions on $S$. Delete a vertex of internal degree at most $4k$ whenever one exists. At most $4k$ outside vertices have $d_U(x)\ge h$, so at least $D-8k$ outside neighbours lose $1/h$ each from their contribution. The deleted vertex adds at most one and $D-8k\ge h$. Thus cost never increases, and the size bounds preclude pruning to the empty set.

Set $X=\{x\notin S:d_S(x)\ge h\}$ and $H=Q[S\cup X]$. We claim $H$ is $(2k+1)$-connected. If $Y$ of size at most $2k$ separates it into two nonempty sides, both meet $S$ since every vertex of $X$ has at least $h>2k$ neighbours there. The portions $U,V$ of $S$ on the two sides each have minimum internal degree at least $2k+1$. Moreover

$$
 c(U)+c(V)\le c(S)+2|Y|\le8k .
$$

Indeed outside $H$ the contributions split linearly, members of $X$ outside $Y$ contribute on at most one side, and each vertex in $Y$ costs at most two. The cheaper portion can be pruned as above, contradicting minimality.

## Simultaneous linkage

For any $A\in S$, the graph $H-A$ is $2k$-connected. It also has at least $5k$ times its order in edges. Here are details of the density estimate. Write $n=s-1$, $x=|X|\le4k$. Let $p$ count edges between $S-\{A\}$ and $X$, and $e$ count all edges of $H-A$. At most $h(4k-x)$ edges from $S$ go outside $H$. Hence

$$
 2e\ge n(D-1)-h(4k-x)+p,\qquad
 p\ge\max\{(h-1)x,\ n(D-n)-h(4k-x)\}.
$$

The latter bound uses the maximum internal degree $n-1$. Using the first option gives $2e-10k(n+x)\ge20n-1152$ or $27n-2640$, respectively. This suffices for $n\ge58$ or $n\ge98$. Using the second gives

$$
 2e-10k(n+x)\ge n(2D-1-10k-n)-40k^2
$$

since $2h\le10k$. This is positive for $n=57$ in the first row and $88\le n\le97$ in the second. By [Thomas and Wollan, Corollary 1.2](https://thomas.math.gatech.edu/PAP/klink.pdf), $H-A$ is $k$-linked. Thus any pairing of $2k$ distinct terminals has mutually vertex-disjoint connecting paths.

Choose $A$ so that the number of adjacent vertices outside $H$ is at most $4kh/s$, by averaging. This costs at most five destinations in the first row or fifteen in the second. We verify Hall's condition for choosing exits from all selected depth-two subtrees to distinct vertices of $H-A$.

For any $m$ subtrees, the weight argument gives at least $9m/(4/3)-5$ or $16m/(5/2)-15$ available destinations, respectively. This is at least $m$ except possibly in the second row for $m=1,2$. For one subtree we already have $16-15=1$. For two subtrees a fixed destination receives weight at most $1+2/16$. Indeed depths three and four together contribute at most one, as they cannot coexist and there are at most two depth-four endpoints in the two subtrees. Depths five and six together contribute at most $2/16$ by the earlier charging argument. Thus at least $32/(1+2/16)-15>2$ destinations remain.

Use the centre and its $d$ selected children as branch vertices, retaining the star edges. At each child assign its $b$ selected subtrees bijectively to the other children. Follow the selected routes through these subtrees to their distinct destination trees. For each pair of children link the corresponding two destinations using the simultaneous linkage in $H-A$. Lift the linkage to the original graph by using the joining edges between successive trees and the unique paths inside those trees. Different linking paths use disjoint trees, none uses the centre tree, and the initial routes inside the centre tree intersect only at their prescribed branch vertices. This gives the required subdivision. $\square$
