# Fifteen grids through a point in a hypothetical Conway graph

**Theorem.** Let a strongly regular graph with parameters $(99,14,1,2)$ have a vertex $p$ on exactly fifteen induced $3\times 3$ rook graphs, called grids. Use the seven triangles through $p$ as vertices of an auxiliary graph, joining two when they lie in no common grid. This graph must be $K_{2,3}$ together with two isolated vertices. Moreover at least one missing four-point cell has nonconstant internal degree.

In particular the numbers of grids on the seven triangles must be $3,3,4,4,4,6,6$. The theorem leaves open whether the indicated configuration or the ambient graph can exist.

## Cell equations

We use the setup and six-cycle argument of Cinna Davis, *An upper bound of 120 induced grids*, revision a85f9b8a864347487d30a29f00897fc5520cda18, sections “Strengthening the count to 1,188” and “The bound at each root”. We give the needed details, then exclude the two-triangle and complete four-vertex supports.

The fourteen neighbors of $p$ induce a matching. Call the resulting seven triangles through $p$ axes and distinguish the two other points of each by signs. Each vertex at distance two from $p$ has two neighbors in this matching, on distinct axes since adjacent points have only one common neighbor. Conversely any two signed points on distinct axes have one further common neighbor besides $p$. Thus the 84 far vertices split into four-point cells $B_e$ for pairs $e=ij$ of axes, each indexed by the two signs. Let $H_e$ consist of $p$, the four signed points on the two axes and $B_e$.

A grid through $p$ uses two axes and is necessarily their $H_e$, by the common-neighbor rule. In a grid every pair already has all its common neighbors. Therefore outside vertices each have at most one neighbor inside, hence exactly one because $9(14-4)=90$. Call a pair present if it gives a grid and missing otherwise. Write $F$ for the graph of missing pairs. It has six edges.

Let $A$ be adjacency, $J$ the all-ones matrix and $h_e$ the indicator vector of $H_e$. Put

$$
W=3I-A+J/9,\qquad z_e=Wh_e.
$$

Since $A^2+A=12I+2J$ and $AJ=14J$, we have $W^2=7W$ and $W(A+4I)=0$. In particular $Az_e=-4z_e$ and each $z_e$ has sum zero. For each axis $i$ with triangle $T_i$,

$$
\sum_{j\ne i} h_{ij}=(A+4I)\mathbf 1_{T_i},
\qquad
\sum_{j\ne i} z_{ij}=0 .
$$

Indeed the first sum takes value six on the triangle, one at its outside neighbors and zero elsewhere.

The vector $z_e$ vanishes at $p$ and all its neighbors. For $w\in B_f$ let $d_e(w)$ count its neighbors in $B_e$. Counting its neighbors in $H_e$ gives

$$
z_e(w)=
\begin{cases}
2-d_e(w)&f=e,\\
-d_e(w)&|e\cap f|=1,\\
1-d_e(w)&e\cap f=\varnothing .
\end{cases}
$$

A present pair has $z_e=0$ by the exterior count. Conversely $z_e=0$ requires every internal cell degree to be two. A diagonal edge between signs differing in both positions cannot coexist with an edge changing one sign. Indeed at their shared endpoint, the opposite signed point on the changed axis would have three common neighbors with the endpoint, counting the endpoint's own signed point on that axis. Thus degree two throughout requires exactly the four one-sign edges and gives a grid. In particular each edge of $F$ has a nonzero vector.

Writing $m_e$ for the number of internal cell edges gives

$$
\|z_e\|^2=7h_e^{\mathsf T}Wh_e=7(36-2(14+m_e)).
$$

Here the fourteen fixed edges consist of six on the two triangles and eight to the cell.

## Why a missing cell has at most two edges

Three edges would give the rook grid with a single edge $ab$ deleted. Its two deficient endpoints have $z_e=1$ and the other seven grid points have $z_e=0$. No exterior point can see three points of this patch. Indeed any two of its neighbors there must include $a$ or $b$, since a pair avoiding both has all common neighbors already. A triple must therefore consist of $a,b$ and a point $c$ which was adjacent to both in the grid, since both pairs with $c$ must have lost a common neighbor. But then $a,b$ would be two common neighbors of $c$ and the exterior point, which are adjacent.

Thus the entries of $z_e$ are $0,\pm1$. Its squared norm is fourteen and its sum zero, so each sign occurs seven times. Every negative vertex has at least four positive neighbors by $Az_e=-4z_e$. Counting pairs of positive neighbors at negative vertices gives at least $7\binom42=42$ and at most $2\binom72=42$. Thus every positive pair has two negative common neighbors. This fails for $a,b$, which already have a common neighbor of value zero at the tip of their deleted edge.

## The possible supports

The vector sum at each axis rules out degree one, so the number of nonisolated vertices is four, five or six.

* Six give a six-cycle or two disjoint triangles. On an isolated triangle the vectors alternate in sign and must vanish.
* Five give degrees $4,2,2,2,2$ or $3,3,2,2,2$. The first gives two triangles sharing a single vertex. In the second, if the two degree-three vertices are nonadjacent the graph is $K_{2,3}$. Otherwise there is exactly one edge among the remaining three vertices. The two degree-three vertices are then linked by three internally disjoint paths of lengths one, two and three. Along each path vectors alternate. Subtracting the vector sums at the two ends forces the length-two path to have zero vectors.
* Four give $K_4$.

For later use, if $f$ is present and meets a missing pair $e$ in one axis, then $z_e$ vanishes on $B_f$. Indeed the signed point on that common axis has its required common neighbors with a vertex of $B_f$ already in the grid, for either choice of sign. Thus no vertex of $B_e$ can be adjacent to that vertex of $B_f$. If $f$ is present and disjoint from $e$, the sum of $z_e$ on $B_f$ is zero. Each point of $B_e$ has exactly one neighbor in $H_f$ and it must belong to $B_f$.

## The six-cycle and the two triangles

In the six-cycle the vectors alternate between $z$ and $-z$. For the two triangles with shared vertex $o$ and other vertices $a,b$ and $c,d$, the vertex sums give

$$
z_{oa}=z_{ob}=z_{cd}=z,\qquad z_{oc}=z_{od}=z_{ab}=-z .
$$

In both cases each missing pair has a disjoint missing pair with the same vector. Comparing the own-cell formula with the disjoint-cell formula shows that each missing cell has minimum internal degree one. By the two-edge bound it is a perfect matching. Thus $z$ is constant of absolute value one on each missing cell and has squared norm 28. The six missing cells account for 24. Every present cell touching a nonisolated axis has $z=0$ there. For a six-cycle this already accounts for every cell, a contradiction.

In the two-triangle case only the square on the two unused axes remains. Its four values are between $-1$ and $1$ by the disjoint-cell formula applied to both signs of $z$. Thus all have absolute value one, and their sum is zero. A point of this square sees two vertices in each of the three missing cells of opposite sign and none in the other three. Hence $Az=-4z$ forces both its neighbors on the square to have its own sign. The square is connected, contradicting the zero sum.

## Excluding the complete four-vertex support

Suppose $F$ consists of $K_4$ and three isolated axes. Opposite edges have equal vectors, by adding the vertex sums at the endpoints of one edge and subtracting the other two sums. Denote the three vectors by $z_1,z_2,z_3$. Their sum is zero. As before, opposite edges force a perfect matching in every missing cell and each vector has squared norm 28.

Write $Z(w)=(z_1(w),z_2(w),z_3(w))$. On a missing cell the corresponding coordinate is one and both others are nonpositive by taking representatives meeting that cell. Thus $Z$ is a permutation of $(1,-1,0)$. On a present cell touching a nonisolated axis all three coordinates vanish, since an edge representing each coordinate passes through that axis.

There remain three squares, on the pairs of isolated axes. Each has vector sum zero, and each coordinate at each point is at most one. Thus only these types occur, up to permutation,

$$
P=(-2,1,1),\qquad Q=(1,-1,0),\qquad O=(0,0,0).
$$

Each coordinate takes the value one on eight missing points. Its sum on the missing points is zero by the zero sums elsewhere, so it also takes the value $-1$ eight times there. Consequently the three remaining squares must contribute **twelve to each coordinate's squared norm**, or 36 in total.

Two facts constrain the values on these squares.

1. If a point has coordinate $-2$, both its square neighbors have one there and its diagonal opposite has zero there. Indeed it sees three points in each of the two missing cells of that coordinate and none in the four others. These six points all have value one there. There are no edges to the other two remaining squares, since they share an axis with this grid. The eigenvalue equation requires a neighbor sum of eight in this coordinate, giving the claim by the zero sum on the square.
2. Each axis of a square divides its four points into two adjacent pairs, according to the sign on that axis. Their vector sums are negatives of each other. Call either sum, up to sign, the half sum for that axis. The two squares using the same isolated axis have identical half sums up to sign. Indeed at a signed point of the axis the eigenvalue equation for $Z$ has right side zero and the only possibly nonzero neighbors belong to the two corresponding halves. Thus the six half sums of the three squares pair off across shared axes.

For a square record the three sums of squared coordinates and their total. The following list is forced.

* Two points of type $P$ must be adjacent, with distinct negative coordinates. There cannot be three. Up to coordinates and square symmetries the cyclic list is
  $(-2,1,1),(1,-2,1),(0,1,-1),(1,0,-1)$
  by fact 1. The coordinate totals are $(6,6,4)$, giving 16. The two half sums have squared lengths two and six. In the latter the entry of absolute value two is in the coordinate contributing four.
* For just one $P=(-2,1,1)$, its two neighbors are chosen from $(1,-1,0),(1,0,-1)$. If different, the opposite is $O$ and the total is ten. If equal, the opposite is a $Q$ and the coordinate totals are a permutation of $(6,4,2)$, giving twelve. In both cases the half sums have squared length two. In the twelve case both half sums vanish in precisely the coordinate contributing four.
* With no $P$ the total is at most eight and is even.

The only partitions of 36 consistent with these totals are the following.

* **$16+16+4$.** A square of total four has two opposite-valued $Q$ vectors and two zeros, so no half sum has squared length six. Hence the two length-squared-six halves must pair, selecting the same coordinate in the two large squares. The last square must contribute four there, impossible with only two nonzero points.
* **$16+10+10$.** The unique half sum of squared length six has no partner.
* **$16+12+8$.** The eight square must supply the partner of squared length six. Its four points are of type $Q$. In the selected half the two entries in the distinguished coordinate have the same sign and absolute value one. The two compensating entries occur in different coordinates to give squared length six. The opposite half has the negative sum. Thus the eight square contributes four in the distinguished coordinate and two in each other coordinate. Together with the sixteen square this gives eight in every coordinate, leaving $(4,4,4)$ for the twelve square, which is impossible.
* **$12+12+12$.** Pairing the halves forces the coordinate contributing four to be the same in all three squares. In either other coordinate the three contributions are each two modulo four and cannot sum to twelve.

This eliminates $K_4$ and completes the proof.


## An irregular cell is necessary

In fact at least one missing cell has nonconstant internal degree. Write the axes on the small side as $U,V$, the other side as $1,2,3$, and the isolates as $X,Y$. Abbreviate $B_{Ui},B_{Vi}$ to $U_i,V_i$. The incidence equations give $z_{Ui}=-z_{Vi}=z_i$ and $z_1+z_2+z_3=0$.

Suppose all missing cells are regular. Each is empty internally or a matching. On $U_i$ the value of $z_i$ is a constant $d_i$ equal respectively to two or one. The norm formula gives $\|z_i\|^2=28d_i$, so the same type holds on $V_i$, with value $-d_i$.

For $i\ne j$, a point of $U_i$ has one neighbor in $U_j\cup V_j$ by adding the two cell formulas for $z_j,-z_j$. Its $z_j$ is minus one if this neighbor is in $U_j$, zero otherwise. The analogous rule on $V_i$ reverses signs and exchanges letters. These edges form a perfect matching between the two groups of eight. Each point has precisely $d_i$ neighbors of its own letter across the two other groups, by the zero sum. Writing $a_{ij}$ for the number of edges from $U_i$ to $U_j$, also the number from $V_i$ to $V_j$, gives

$$
a_{ij}+a_{ik}=4d_i,\qquad a_{ij}=2(d_i+d_j-d_k)
$$

for distinct indices. If $d_i=2$, both counts are four and $d_j=d_k$.

On present cells meeting $U$ or $V$ all coordinates are zero. On a cell $ij$ they vanish by the two zero coordinates and the zero sum. On $iX$ or $iY$ the values have the form $z_i=0$, $z_j=-z_k\in\{-1,0,1\}$ by the disjoint-cell formulas. On $XY$ all coordinates vanish as well. Indeed at a point of $ij$ the only possibly nonzero contributions to $Az_k$ come from its unique neighbors in $U_k,V_k,XY$. The first two contributions cancel. The matching from $ij$ onto $XY$ gives the assertion.

The squared norm of $z_i$ on the missing cells is $8d_i^2+8d_i$ by the matching counts. Its remaining squared norm is therefore $20d_i-8d_i^2$, namely twelve for a matching and eight for an empty cell. Write $r_i$ for the number of points of $iX,iY$ at which the vector of three values is nonzero. Then

$$
r_j+r_k=20d_i-8d_i^2.
$$

Consider a square $iX$ with all four values $t=z_j$ nonzero. Multiply $Az_j=-4z_j$ by $t$ and sum on this square. The internal contribution $I$ is zero or $-8$, since two signs of each kind occur. Among the other present cells only $kY$ can contribute, by a matching, with contribution $E$ of absolute value at most four. The missing contribution is $-8d_j-2a_{jk}$. Indeed a positive point sees two points each of $V_j,U_k$ and none of $U_j,V_k$, and a negative point sees the reverse. Every point of these four cells is counted once by grid domination. Thus

$$
E=8d_j+2a_{jk}-16-I.
$$

If every $d_i=1$, all $r_i=6$, so for each $i$ one of its two squares is full (four nonzero points) and one has two nonzero points, by the zero sum. For a full square $|E|=4$ forces $kY$ full and interchanging $j,k$ forces $jY$ full. The same argument applies with $X,Y$ reversed. The six squares with these adjacencies form a connected six-cycle, so all would be full.

If every $d_i=2$, at any point with $t=1$ on $iX$ the contribution from $V_j,U_k$ is $-6$. The two internal neighbors sum to at most zero by the zero sum and the bound on the opposite point. The remaining contribution is at most one, impossible. Such a positive point must occur on some square by the norm and zero sums, allowing the exchange of $X,Y$.

Finally suppose $d_i=2$ and $d_j=d_k=1$. Here $r_i=8$ and $r_j=r_k=4$. Both $iX$ and $iY$ are full. As $a_{jk}=0$, the bound on $E$ forces $I=-8$ on both squares. Thus the signs alternate. At each point the internal contribution to $Az_j$ is $-2t$, and the missing contribution is also $-2t$ because $z_j$ vanishes on $U_k,V_k$. Consequently the matched point of $kY$ for $iX$, or of $kX$ for $iY$, has $z_j=0$. This gives $r_k=0$, a contradiction. The cases exhaust the possibilities.
