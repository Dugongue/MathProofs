# Isolation in strong products, hypercubes and Sierpiński graphs

A set isolates a graph if deleting its closed neighborhood leaves no edge. Write $\iota$ for the minimum size, and $\iota(G,F)$ for the analogous number when the remainder must contain no copy of $F$. Write $\gamma$ for domination number, $\rho_2$ for the largest size of a set at pairwise distance at least three, and $r_\iota$ for the minimum number left undominated by a minimum isolating set.

## Both strong-product bounds can be sharp at once

This answers [Brešar and Rall, Problem 1](https://arxiv.org/pdf/2608.25752#page=10) affirmatively with the family consisting of $K_2$ alone.

Take a connected graph on $s\ge1$ vertices $b_i$ and at each add three vertices to make a path $a_i b_i c_i d_i$, retaining the original edges. Call this $G$. The $2s$ endpoints of the paths form a packing, and the middle vertices dominate, so $\rho_2(G)=\gamma(G)=2s$. All $b_i$ together isolate. Every isolating set must meet each $\{b_i,c_i,d_i\}$ to dominate at least one endpoint of $c_id_i$. Thus $\iota(G)=s$. Adding the undominated vertices to an isolating set gives a dominating set, so $r_\iota(G)\ge s$, with equality by using all $b_i$.

Form $H$ by attaching a triangle at each vertex of any connected graph on $t\ge1$ vertices, adding two new vertices per triangle. Each private edge requires a selection in its triangle. The original vertices dominate and one new vertex per triangle gives a packing. Hence $\iota(H)=\rho_2(H)=\gamma(H)=t$ and $r_\iota(H)=0$.

Both the lower and upper expressions in [Theorem 4.1 and Proposition 4.2](https://arxiv.org/pdf/2608.25752#page=6) are now $2st$. Directly, in the strong product closed neighborhoods are products. For each packed vertex of $G$ an isolating set restricted to its closed neighborhood times $H$ must project to an isolating set of $H$, giving the lower bound by disjointness. The product of dominating sets attains it. Thus both bounds are sharp even with $\iota(G)=\gamma(G)/2$.

## A hypercube counterexample and a dichotomy

The answer to [Problem 2](https://arxiv.org/pdf/2608.25752#page=10) is negative. In fact

$$
\iota(Q_6,Q_2)=5>4=\gamma(Q_4).
$$

For fixed codimension $t\ge4$, $\iota(Q_n,Q_{n-t})=\Theta_t(\log n)$ as $n$ grows. For $1\le t\le3$ the proposed equality holds for all $n>t$.

Every copy of $Q_k$ is a coordinate subcube. Every four-cycle alternates two coordinate directions, so propagation across squares makes the direction of each abstract parallel class constant. These directions are distinct at a vertex. The assertion for $k=1$ is immediate. Thus a selection, written as rows of a binary matrix, isolates all copies of $Q_{n-t}$ exactly when on every $t$ columns its rows cover the binary $t$-cube by radius-one Hamming balls. A face fixing those coordinates meets a row's closed neighborhood exactly when the corresponding projection is within one bit of the fixed word.

For $t=4$ at least four rows are needed by volume. Four suffice in four dimensions, namely $0000,0011,1101,1110$. For equal first bits the two rows agreeing with them have complementary last pairs. For unequal first bits every last pair occurs.

In any four-row covering on four coordinates every column must be balanced. Otherwise the half-cube on the minority side has eight words, at most one center on that side covers four and each other center covers only one there. This covers at most seven. But there are only three balanced column types of height four up to complementation. In six columns there are two disjoint pairs each equal up to complementation, since otherwise at most one type repeats and it occurs at most three times. Complement columns independently to make each pair identical. On these four columns the word $0101$ is at distance at least two from every row.

Five rows suffice on six coordinates. Use the all-ones row and the four indicator rows of the blocks $\{1,2,3\},\{4\},\{5\},\{6\}$. On four chosen columns the first block occurs once, twice or three times. In the first case all unit vectors and the all-ones vector occur, covering the cube. In the second case the rows are $1100,0010,0001,0000,1111$ up to coordinate order. If the first two target bits disagree the last pair can be matched exactly. Otherwise use the rows agreeing on the first pair. In the third case the rows include $1110,1111,0000,0001$, so match the majority of the first three bits and the last bit.

For $M$ rows and any fixed $t\ge4$ the same disjoint-pair obstruction persists on extending four columns to $t$. Thus $n\le2^{M-1}+2$. Conversely $M$ independent uniform rows miss a specified word on fixed $t$ coordinates with probability $(1-(t+1)2^{-t})^M$ under radius-one coverage. A union bound over $2^t\binom nt$ choices gives the logarithmic upper bound. In codimension one a single row works, and in codimensions two and three the two constant rows work while one cannot suffice.

## A linear Sierpiński gap even for connected bases

[Brešar, Dravec, Johnston, Kuenzel, Rall and Tepeh, Problem 6.4](https://arxiv.org/pdf/2508.16338#page=15) asks whether $\xi(S_G^2)-\iota(S_G^2\mid\mathrm{Ex})$ is bounded. In $S_G^2$ each row $\{u\}\times V(G)$ induces $G$, with additional edges $(u,v)(v,u)$ for $uv\in E(G)$. The extremes are the vertices $(u,u)$. In the second term all extremes are regarded as already dominated. In the first term the set must isolate ordinarily, have size at most the domination number, and leave no two extremes indexed by adjacent vertices undominated. In particular $\xi$ is at least ordinary isolation. The gap is always at most $n=|V(G)|$, since one can add all extremes to a solution of the second problem, using a minimum dominating set instead if cheaper.

Construct $G$ from $q$ disjoint triangular prisms. In each prism $T_i$ choose a vertex $x_i$ and add a path $x_i t_i h$ to a common hub $h$. Attach two triangles at $h$, otherwise disjoint. This gives a connected base of order $n=7q+5$. Each prism consists of triangles $A_j$ and $B_j$ indexed by $j\in\mathbb Z/3$, joined by the matching $A_jB_j$.

### Upper bound with extremes pre-dominated

Select the hub as second coordinate in every row. For each prism take a dominating pair (the two ends of one matching edge) in every row indexed outside it. In its own rows select $(A_j,B_{j+1})$ and $(B_j,A_{j+1})$ for every $j$. In row $A_j$ only $A_j,A_{j-1}$ of that prism escape internal domination, and the former is pre-dominated. The other triangle works identically. Cross edges for matching pairs have dominated endpoints, and the cyclic order leaves at most one endpoint undominated on any horizontal cross edge. The hub choices dominate all connectors and private triangles, covering the remaining edges including their cross edges. Therefore

$$
\iota(S_G^2\mid\mathrm{Ex})\le n+q(2n-6).
$$

### Lower bound without pre-domination

Partition selections by second coordinate into the hub with its four private vertices, and the groups $T_i\cup\{t_i\}$. Every row except possibly row $h$ needs a hub-group selection. At least one private triangle has neither private vertex adjacent to the row index, so its private edge gets no external help. This costs at least $n-1$.

Fix one prism $T$ with attachment $x,t$. Charge the selection $(x,t)$, if present, to row $t$ instead of row $x$. Every row outside $T$ costs at least two in this group after recharging. Except in row $t$ the prism receives no external domination there. A lone prism choice leaves an edge, and a lone connector choice dominates only $x$ within $T$. In row $t$ the only external help is at $x$ from $(x,t)$, now charged to that row, so one charged unit still cannot suffice.

The six rows indexed by $T$ cost at least one each. The two nonneighbors of any row index within the prism are adjacent in the opposite triangle and cannot receive cross-edge domination. In row $x$ the recharged connector can help only at $x$.

Suppose these six rows cost just six. Each row other than $x$ needs an incoming domination from another prism row, since one internal choice leaves an edge. If such a row $u$ used only the connector, its diagonal vertex would remain undominated. If $x$ is adjacent to $u$, the two nonneighbors of $u$ still form an undominated edge. Otherwise all three neighbors of $u$ require incoming domination. Together with the four other rows different from $x,u$, this requires at least seven incoming dominations, exceeding the six available. Thus every row has one prism choice.

Call an arc $u\to v$ a transmission if $(u,v)$ is chosen and $uv$ is a prism edge. It dominates $(v,u)$. Each row can send at most one. If row $x$ needs a transmission too, each row sends and receives exactly one. Otherwise the choice in row $x$ must be a nonneighbor of $x$, since the possible help at $x$ cannot repair the edge left by choosing $x$ or a neighbor. Then $x$ sends none and the other five rows send and receive exactly one among themselves.

In either resulting permutation the arcs must alternate horizontal and matching edges. Indeed in row $A_j$ a choice $A_k$ with $k\ne j$ leaves the two vertices of the opposite triangle other than $B_k$ internally undominated. Only $B_j$ can receive a transmission among these, forcing a matching incoming arc. Choosing $B_j$ instead leaves the other two $A$-vertices, forcing a horizontal incoming arc. The same argument applies on the other side. Any extra help at the diagonal in row $x$ is irrelevant to those pairs. Every cycle thus has even length with an even number of matching edges, since each matching edge switches triangles. Its length must be divisible by four, impossible on either five or six vertices.

Consequently the prism group costs at least $2(n-6)+7=2n-5$. Summing gives

$$
\xi(S_G^2)-\iota(S_G^2\mid\mathrm{Ex})
\ge(n-1)+q(2n-5)-n-q(2n-6)=q-1.
$$

This gives linear growth along a connected family and rules out a universal bound.
