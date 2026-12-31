# Rooted forests, class numbers and fractional poles of graphical groups

For every finite simple graph, a maximum over rooted forests determines the sizes and multiplicities of conjugacy classes at every congruence level. This gives affirmative answers to [Rossmann and Voll, Questions 1.7 and 1.8(iii)](https://arxiv.org/pdf/1908.09589#page=17), including a finite face-chain formula for both signs of the adjacency representation. It also gives the higher-level formulas sought by [Rossmann, §8.4](https://arxiv.org/pdf/2107.05564#page=18).

Both integrality questions in [Rossmann and Voll, Question 1.8(i)–(ii)](https://arxiv.org/pdf/1908.09589#page=18) have negative answers.

* A connected graph on 11 vertices has a real pole at $63/4$ in its local class-counting zeta function over every compact discrete valuation ring.
* A connected graph on 22 vertices has global class-counting abscissa $131/4$ over the ring of integers of every number field.

Sections 6 and 7 give connected examples with denominators $2^{d+1}$ and $2^d+1$, respectively. Even the prime factors of the denominators are unbounded. The key step for the pole questions is to express the degree of the counting polynomial using spanning trees of a graph with one additional vertex.

## 1. Class sizes at every level

Let $\Gamma=(V,E)$ be simple, with $n$ vertices and $m$ edges. Orient each edge once to fix signs. Write $R_k=\mathcal O/(\pi^k)$ for a compact discrete valuation ring with uniformizer $\pi$ and residue field of size $q$. At level zero take the trivial ring. The graphical group on $R_k^V\times R_k^E$ has multiplication

$$
(x,z)(y,w)=(x+y,z+w+(x_i y_j)_{ij\in E}).
$$

Bilinearity gives associativity. The commutator has central coordinate

$$
C_x^-(y)=(x_i y_j-x_j y_i)_{ij\in E}.
$$

This is the graphical group of [Rossmann, §§1–2](https://arxiv.org/pdf/2107.05564), in coordinates. For fixed $x$, the classes correspond to cosets of $\operatorname{im} C_x^-$ in $R_k^E$.

For $b\in\mathbb R_{\ge0}^V$, put $s(b)=|\{i:b_i>0\}|$ and $|b|=\sum_i b_i$. A rooted spanning forest may contain isolated vertices. Orient its edges away from the roots and set

$$
h_-(b)=\max_F\sum_{i\to j\text{ in }F} b_i .
$$

In particular the empty edge set is allowed. Let $h_+(b)$ be the same maximum allowing also components consisting of one odd cycle with trees attached. Orient such a cycle cyclically and the trees away from it.

**Theorem 1.** With $h=h_-$, the polynomial enumerating conjugacy classes by size at level $k$ is

$$
P_{\Gamma,k}(X,Y)=
\sum_{b\in\{0,\ldots,k\}^V}
(X-1)^{s(b)} X^{\,|b|-s(b)+km-h(b)}Y^{h(b)}.
\tag{1}
$$

The coefficient of $Y^j$ at $X=q$ counts classes of size $q^j$. In particular every coefficient belongs to $\mathbb N[X-1]$, including after setting $Y=1$ to count all classes.

**Proof.** Set $b_i=k-\min(k,v(x_i))$, where $v(0)=\infty$. There is one choice of $x_i$ with $b_i=0$ and $(q-1)q^{b_i-1}$ choices otherwise. We show

$$
|\operatorname{im} C_x^\pm|=q^{h_\pm(b)},
\qquad C_x^+(y)=(x_i y_j+x_j y_i)_{ij\in E},
\tag{2}
$$

using odd residue characteristic for the plus sign only.

The description of nonzero minors here is the simple-graph case of [Rossmann and Voll, Theorem 6.1 and Corollary 6.2](https://arxiv.org/pdf/2505.10263#page=25). We give an incidence-matrix proof to make the weights explicit. Lift the coordinates to nonzero elements of $\mathcal O$ with valuations exactly $k-b_i$, using $\pi^k$ for zero coordinates. Over the fraction field the lifted matrix equals

$$
\operatorname{diag}(x_i x_j)_{ij\in E}\ B^\pm\,
\operatorname{diag}(x_i^{-1})_{i\in V},
$$

where the row of $B^-$ has entries $-1,1$ at $i,j$, and the row of $B^+$ has entries $1,1$ there.

Consider a square minor and group its selected edges and columns by connected components of the selected edges on $V$. A nonzero determinant requires equally many rows and columns in each component, by the determinant expansion. A component with $v$ vertices has at least $v-1$ edges and can have at most $v$ selected columns. A tree omits one column, its root, and has incidence determinant $\pm1$ by removing nonroot leaves. A unicyclic component uses all its columns. Removing leaves reduces to a cycle, whose two determinant terms cancel for the oriented incidence matrix. In the unsigned case they cancel on an even cycle and give $\pm2$ on an odd one. Thus the permitted incidence determinants are units under the stated hypotheses.

On orienting each component as in the definition of $h_\pm$, each selected column occurs exactly once as the head of an edge. Its inverse coordinate cancels the corresponding factor in the edge product. The minor therefore has valuation $\sum_{i\to j}(k-b_i)$. Conversely every permitted configuration yields this minor by selecting its edges and all columns except the tree roots.

For clarity, if the valuations of the nonzero Smith entries over $\mathcal O$ are $a_1\le\cdots\le a_\rho$, the image modulo $\pi^k$ has size $q^{\sum_i\max(0,k-a_i)}$. The minimum valuation $\delta_r$ of an $r$-minor is $\sum_{i=1}^r a_i$ for $r\le\rho$, since invertible row and column operations preserve determinantal ideals. With $\delta_0=0$, the exponent is $\max_{0\le r\le\rho}(kr-\delta_r)$. The minor description identifies this maximum with $h_\pm(b)$, proving (2).

Each $x$ now contributes $q^{km-h_-(b)}$ classes of the indicated size. Multiplication by the number of choices of $x$ gives (1). Both $|b|-s(b)$ and $km-h_-(b)$ are nonnegative, proving positivity by expanding $X=1+(X-1)$. This applies to every simple graph and every $k$.

## 2. A finite formula for the rational functions

The average size of the kernel of a random alternating or symmetric matrix supported on the edges, with zero diagonal and independent uniform edge entries over $R_k$, is

$$
A^\pm_k(q)=
\sum_{b\in\{0,\ldots,k\}^V}
(1-q^{-1})^{s(b)} q^{|b|-h_\pm(b)} .
\tag{3}
$$

Indeed, sum over $x$ the probability that the random matrix kills $x$. The map from edge coefficients to the matrix times $x$ is the transpose of $C_x^\pm$ up to signs, hence has the same Smith entries and image size. This proves (3), again requiring odd $q$ only in the symmetric case. In the notation of [Rossmann and Voll, Theorem A](https://arxiv.org/pdf/1908.09589), the coefficient of $T^k$ in $W^\pm_\Gamma(X,T)$ is $A^\pm_k(X)$. The class-counting function uses $W^-_\Gamma(X,X^mT)$.

Here is a finite sum over chains of faces for these functions, addressing the distinction between a coefficient formula and a rational expression noted in [Rossmann and Voll, Remark 12.2](https://arxiv.org/pdf/2505.10263#page=56). For either sign write $h=h_\pm$. Cut the unit cube by all equality hyperplanes between **distinct** linear forms in the maximum defining $h$. Take all nonempty faces of the resulting subdivision, including its maximal cells. For each face $D$ take the average $c_D$ of its vertices. Write $r_D$ for the primitive integral vector on the ray through $(1,c_D)$. All these data are rational or integral since the cutting forms are integral.

For a strict nonempty chain $\mathcal D$ of faces ordered by inclusion define

$$
\begin{aligned}
s_{\mathcal D}&=s(c_{\max\mathcal D}),\\
B_{\mathcal D}
&=\left\{\sum_{D\in\mathcal D}\lambda_D r_D:
                  0<\lambda_D\le1\right\}\cap\mathbb Z^{1+n},\\
M(k,b)&=T^k X^{|b|-h(b)} .
\end{aligned}
$$

The finite expression is

$$
W^\pm_\Gamma(X,T)=1+
\sum_{\mathcal D}
(1-X^{-1})^{s_{\mathcal D}}\,
\frac{\sum_{u\in B_{\mathcal D}} M(u)}
{\prod_{D\in\mathcal D}(1-M(r_D))}.
\tag{4}
$$

To prove (4), the simplices with vertices $c_D$ along chains form the barycentric subdivision. This follows inductively by coning the subdivided boundary of each positive-dimensional face from its interior point $c_D$. Their relative interiors partition the cube. Thus every integral $(k,b)$ with $k>0$ and $0\le b_i\le k$ lies in a unique relatively open simplicial cone with rays from such a chain. Its support size is $s_{\mathcal D}$ since the coefficient of the largest face's center is positive and a coordinate zero at that center vanishes everywhere on the face. The function $h$ agrees with one linear form throughout the cone. The ray vectors are linearly independent, so splitting each positive ray coefficient into a nonnegative integer and a remainder in $(0,1]$ gives a unique point of $B_{\mathcal D}$ and a nonnegative integral combination of the rays. Consequently the monomial weights multiply and the geometric series give (4). The origin contributes the initial $1$.

For the full series $\sum_{k\ge0} P_{\Gamma,k}(X,Y)T^k$ use the minus sign and replace $M(k,b)$ throughout by $T^k X^{km+|b|-h_-(b)}Y^{h_-(b)}$. This also specifies the class-size refinement at level two by restricting (1) to labels $0,1,2$.

## 3. Spanning trees and the local pole

Define

$$
f(b)=|b|-h_-(b),\qquad
L=\max_{b\in[0,1]^V} f(b),\qquad
D_k=\max_{b\in\{0,\ldots,k\}^V} f(b).
$$

Join a new vertex $*$ to every vertex of $\Gamma$ and put $b_*=0$. The weight of an edge is the sum of its endpoint values. A spanning tree of this enlarged graph corresponds to a rooted forest by removing $*$ and taking its former neighbors as roots. Oriented away from $*$, every old vertex occurs once as a child. Thus

$$
f(b)=2|b|-\max_T\sum_{i\in V}\deg_T(i)b_i.
\tag{5}
$$

For **any** distribution on spanning trees, (5) implies

$$
f(b)\le\sum_{i\in V}(2-\mathbb E\deg_T(i))b_i.
\tag{6}
$$

By (1), the class number $K_k(q)=P_{\Gamma,k}(q,1)$ satisfies

$$
2^{-n}q^{km+D_k}\le K_k(q)\le(k+1)^n q^{km+D_k}.
\tag{7}
$$

Indeed every summand is $(1-q^{-1})^{s(b)}q^{km+f(b)}$. Also $D_k\le kL$ by homogeneity. A rational point attains $L$ since $f$ is linear on each cell in Section 2. Clearing its denominator shows $D_k=kL$ for all multiples of some positive integer. Thus the local class-counting series $\sum_{k\ge0}K_k(q)q^{-ks}$ converges for $\operatorname{Re}s>m+L$ and tends to infinity on the real axis as $s$ decreases to $m+L$. By (4) it is rational in $q^{-s}$, so $m+L$ is a genuine real pole.

## 4. The eleven-vertex graph

Take the following graph $\Gamma$.

* The vertices $x_1,x_2,x_3$ form a triangle.
* For each $i$ add the path $x_i,u_i,z$ to a common vertex $z$, with distinct intermediate vertices.
* Add the triangle $z,a,b$ and pendant edges $aA,bB$.

There are $n=11$ vertices and $m=14$ edges. In this section denote vertex weights by $w$ to distinguish them from the vertex $b$. Set

$$
w_{u_i}=w_A=w_B=1,\qquad w_{x_i}=3/4,\qquad
w_z=w_a=w_b=1/2.
$$

In the enlarged graph a maximum-weight tree takes the three edges $x_i u_i$ of weight $7/4$. At weight $3/2$ it takes $aA,bB$ and a spanning tree of the complete graph on the four contracted vertices $z,\{x_1,u_1\},\{x_2,u_2\},\{x_3,u_3\}$. Three more edges of weight $1$ suffice to connect these components and $*$. Such a tree is maximal in weight since it takes as many edges as possible above each successive weight threshold. Its total weight is

$$
3(7/4)+5(3/2)+3=63/4.
$$

Since $|w|=35/4$, (5) gives $f(w)=7/4$.

For the matching upper bound take all five edges $x_i u_i,aA,bB$ and use a uniform spanning tree of the contracted complete graph on four vertices. Every edge of that complete graph has inclusion probability $1/2$ by symmetry and the three-edge count. At weight $1$ choose $za$ alone with probability $1/4$, $zb$ alone with probability $1/4$, and neither with probability $1/2$ among these two edges. Independently include $ab$ with probability $3/4$. The chosen edges among $z,a,b$ form a forest. For each resulting component add exactly one edge to $*$. In the component containing $z$, use a uniformly chosen $u_i$. In any remaining component use one of $A,B$ lying in that component. The construction always gives a spanning tree.

Each $x_i$ has expected degree $1+2(1/2)=2$, and $z$ has expected degree $3(1/2)+1/2=2$. Each of $a,b$ has expected degree $1+1/4+3/4=2$. Each $u_i$ has expected degree $1+1/2+1/3<2$, and $A,B$ have degree at most two. The coefficients on the right of (6) are therefore nonnegative and vanish at every coordinate where $w$ is less than one. The right side is maximized at $w$, and equality holds there because every tree in the distribution is maximum-weight for $w$. Hence $L=7/4$.

The local class-counting function has a pole at $14+7/4=63/4$, outside $\frac12\mathbb Z$. No denominator cancellation can remove it by (7).

## 5. A connected graph with nonintegral global abscissa

Form $\Delta$ from two copies of $\Gamma$ by adding the single edge between their vertices $z$. Write $M=29$ for its number of edges. Before this edge is added, $f$ is additive over the two copies by the forest definition. Adding an edge can only increase $h_-$ and hence decrease $f$. Since $D_k$ is integral, we obtain

$$
D_k(\Delta)\le 2\left\lfloor 7k/4\right\rfloor .
$$

Equality holds at $k=4$. Indeed, use $w$ in both copies before scaling. Their maximum trees from Section 4, sharing only $*$, together form a spanning tree. The added edge has weight $1$, and the path between its endpoints in this tree uses only edges of weight at least $1$. Consequently it cannot improve the maximum. Explicitly, in any competing tree containing the added edge, remove it and take a crossing edge from that path without lowering the weight. Scaling by four gives integral labels and $D_4(\Delta)=14$.

It follows that

$$
\max_{k\ge1}\frac{D_k(\Delta)+1}{k}=\frac{15}{4}.
$$

For $k=1,2,3$ the respective upper bounds are $3,7/2,11/3$. For $k\ge4$ the bound $7/2+1/k$ suffices, with equality at $4$.

Finally consider the global class-counting series over the ring of integers of any number field. Its coefficient for an ideal is the class number over the corresponding quotient, multiplicative by the Chinese remainder theorem. For a prime ideal of norm $q$, the coefficient at its $k$th power is $K_k(q)$ for $\Delta$. At real part $\sigma=M+15/4+\epsilon$ with $\epsilon>0$, (7) bounds the sum of the absolute values of the positive-level terms of this Euler factor by

$$
\sum_{k\ge1}(k+1)^{22}q^{-1-k\epsilon}
\le q^{-1-\epsilon}\sum_{k\ge1}(k+1)^{22}2^{-(k-1)\epsilon}.
$$

This is summable over prime ideals. At $s=M+15/4$ the term for the fourth power of each prime ideal is at least $2^{-22}q^{-1}$ by (7). The reciprocal norms of prime ideals have divergent sum, as follows by taking the logarithm of the Euler product of the Dedekind zeta function at its simple pole at one, where the contributions from powers at least two remain bounded. Positivity therefore gives divergence at the boundary. The global abscissa is $29+15/4=131/4$.

## 6. Unbounded denominators in connected graphs

In fact, for every $d\ge0$ put $D=2^{d+1}$. There is a connected simple graph $\Gamma_d$ with $6+5d$ vertices whose local class-counting function has a real pole at

$$
|E(\Gamma_d)|+2-\frac1D.
$$

There is also a connected simple graph $\Delta_d$ on twice as many vertices with global abscissa

$$
|E(\Delta_d)|+4-\frac1D.
$$

The construction for $d=1$ gives exactly the preceding two examples.

### Blocks and their spanning trees

For $0<c<1$, define a weighted graph $B_d(c)$ with a distinguished vertex called the anchor, of weight $c$. Call a vertex of weight one a unit vertex. All edge weights are sums of endpoint weights as in (5).

* $B_0(c)$ consists of the anchor and one unit vertex joined by an edge.
* For $d\ge1$ let $h=(1+c)/2$ and take disjoint blocks $B_{d-1}(h), B_0(h), B_0(h)$ with anchors $x_1,x_2,x_3$, respectively. Join the three anchors by a triangle. Add the new anchor $z$ of weight $c$ and join it to every unit vertex of the three blocks.

Each block is connected, has $2+5d$ vertices, and has minimum edge weight $1+c$. At a recursive step the edges added have weight $2h=1+c$, strictly below every edge inside the three smaller blocks.

For any distribution of spanning trees of a block call $2-\mathbb E\deg(v)$ the deficit at $v$. The deficits sum to two by the degree sum of a tree. We claim there exists a distribution on **maximum-weight** spanning trees of $B_d(c)$ such that

1. the anchor has deficit $r_d=2^{-d}$,
2. every other vertex of weight less than one has deficit zero,
3. all unit vertices have nonnegative deficits, necessarily totaling $2-r_d$.

The unique tree works for $d=0$. At the inductive step take the three inner tree distributions and contract each inner block. On ignoring parallel edges to $z$, the resulting graph is a complete graph on $z,x_1,x_2,x_3$. Set $r=r_{d-1}$. Choose a tree of this complete graph by the following mixture.

* With probability $r$ take a uniform spanning tree.
* With probability $1-r$ take $x_2x_3$ and $zx_1$, together with one of $zx_2,zx_3$ chosen equiprobably.

The expected number of triangle edges **incident to** $x_1$ is $r$, and the corresponding number at each of $x_2,x_3$ is one. These exactly consume the three inner anchor deficits. The expected degree of $z$ is $3r/2+2(1-r)=2-r/2$.

For a chosen edge $zx_i$ in the contracted graph, its actual endpoint in the $i$th block must be a unit vertex. Choose this endpoint proportionally to the unit deficits from the inner distribution, independently of the realized inner trees. Their total in each block is at least one and at most one such edge is chosen per block. Thus the probability of using any particular unit vertex is at most its original deficit. This leaves all unit deficits nonnegative.

The union with the inner trees is a spanning tree. It is of maximum weight because the inner trees maximize the weight at all heavier thresholds and the remaining connecting edges have equal weight. More explicitly, processing edges in decreasing order and accepting each edge that joins distinct components takes a maximum forest above each threshold. Ties within the inner blocks may be ordered inductively to obtain their chosen trees, and the edges of the chosen contracted tree may then be taken first among the newly added edges. This proves the claim since $r/2=r_d$.

### The local optimum

Form $\Gamma_d$ by taking $B_d(1/2), B_0(1/2), B_0(1/2)$ with respective anchors $z,a,b$ and adding the triangle $z,a,b$. Denote the resulting vertex weights by $w$. All $Dw_i$ are integers, since each successive change $c\mapsto(1+c)/2$ at most doubles the denominator. In the enlarged graph of (5), all block edges have weight greater than one. The triangle and the edges from $*$ to unit vertices have weight one. All other edges at $*$ are lighter.

Take the block trees just constructed. Among the edges $za,zb$, choose just $za$ with probability $r_d/2$, just $zb$ with probability $r_d/2$, and neither with probability $1-r_d$. Independently include $ab$ with probability $1-r_d/2$. This is a forest between blocks and consumes the three anchor deficits exactly in expectation. For each resulting component connect $*$ to one unit vertex, choosing proportionally to the original unit deficits in that component. Conditional on the chosen triangle edges, their sum in the component is at least one. Thus the additional expected degree at each unit vertex is at most its original deficit. Every resulting spanning tree is maximum-weight at $w$ by the successive weight thresholds.

The right side of (6) is again maximized at $w$, with equality there. Since the enlarged tree has exactly $|V(\Gamma_d)|$ edges and only unit vertices can have nonzero deficit among the old vertices,

$$
L=f(w)=\sum_{i\ne *}(2-\mathbb E\deg_T(i))
=\mathbb E\deg_T(*)
=3-\big(r_d+1-r_d/2\big)=2-1/D.
$$

The penultimate equality counts the components left after the triangle edges are chosen. Section 3 proves the asserted local pole.

### The global optimum

Join two copies of $\Gamma_d$ by the single edge between their vertices $z$, obtaining $\Delta_d$. The same tree exchange as in Section 5 applies because the new edge has weight one and each edge in the two selected enlarged trees has weight at least one. Therefore

$$
D_k(\Delta_d)\le 2\lfloor k(2-1/D)\rfloor,\qquad
D_D(\Delta_d)=4D-2.
$$

For $1\le k<D$ the quotient $(D_k(\Delta_d)+1)/k$ is at most $4-1/k$. For $k\ge D$ it is at most $4-2/D+1/k$. The maximum is $4-1/D$ at $k=D$. Applying (7) as in Section 5, with $|V(\Delta_d)|$ in place of $22$ and the $D$th prime-ideal powers in place of fourth powers, proves the global assertion. Both displayed fractions have denominator exactly $D$ in lowest terms.

## 7. Unbounded odd denominators

There are also connected examples for every denominator $D=2^d+1$ with $d\ge1$, both locally and globally. Put $c=1/D$. We use the same underlying block $B_d(c)$ from Section 6, with outer anchor $z$. Inside the first child at each step follow the recursive chain to its innermost $B_0$ and denote that anchor by $x$. Its weight is

$$
1-(1-c)/2^d=1-c .
$$

We modify the tree distribution so that both $x$ and $z$ have deficit $c$, every other nonunit vertex has deficit zero, and all unit deficits are nonnegative. At the innermost recursive step use mixture parameter $r=1-c$ in place of one. The triangle now consumes $1-c$ of the initial deficit of one at $x$, leaving $c$, while the new anchor gets deficit $(1-c)/2$. At each subsequent step use the actual deficit of the first child anchor as mixture parameter. The new anchor receives half that deficit, and the reserved deficit at $x$ is untouched because all edges entering a child from the new anchor end at unit vertices. Thus the final anchor deficit is $(1-c)/2^d=c$. In this construction the sum of deficits available at unit vertices of a modified block of positive depth $j$ is $2-c-(1-c)/2^j\ge1$, so the proportional choice at every step is still possible. The weights have not changed, hence all these trees maximize weight.

Now add two disjoint blocks $B_0(1-c)$ and $B_0(c)$ with anchors $a,b$ respectively, and connect the three blocks by the edges $za,xb,ab$. All three connecting edges have weight one. In the graph enlarged by $*$, first take the three internal trees. Choose only $za$ with probability $c$, only $xb$ with probability $c$, and neither with probability $1-2c$ among the first two connections. Independently take $ab$ with probability $1-c$. These edges form a forest and consume the four nonunit deficits exactly in expectation. Connect each component to $*$ at a unit vertex using the same proportional choice as above. This yields maximum-weight trees with all unit deficits nonnegative. By (5) and (6) the optimum is therefore the expected degree at $*$, namely

$$
3-(2c+1-c)=2-1/D .
$$

Every weight is a multiple of $1/D$, since $1-c=2^d/D$ and the successive complements to one are obtained by halving. This proves the local assertion with the same vertex count as in Section 6.

For the global assertion, join two copies by an edge between the two outer anchors. Its weight $2c$ is below one and the exchange argument of Section 5 still applies. Thus the same integer bounds and equality at level $D$ as in Section 6 give global abscissa equal to the edge count plus $4-1/D$. Both denominators are exactly $D$. In particular the denominators of local poles and global abscissae have unbounded prime divisors, since the integers $2^{2^j}+1$ are pairwise coprime by the identity $\prod_{i<j}(2^{2^i}+1)=2^{2^j}-1$.

## 8. Pole orders and an abscissa formula for every graph

The preceding descriptions also determine the orders of the leading real poles. Use $m,L,D_k$ from Section 3. Let $P$ be the set where $f$ takes its maximum in the cube. Let $l$ be any positive integer such that $lP$ contains a lattice point. Put

$$
A=\max_{1\le k\le l}\frac{D_k+1}{k},\qquad
J=\{k\ge1:D_k+1=kA\},
\qquad
a_k=\#\{b\in\{0,\ldots,k\}^V:f(b)=D_k\}.
$$

Then the following hold.

* The local real pole at $m+L$ has order $1+\dim P$.
* The global abscissa is $m+A$, and the pole there has order $\sum_{k\in J}a_k$.

Indeed $P$ is a polytope by (5). It is a union of faces in the subdivision used for (4), since $f$ is affine on each cell and its maximum there occurs on a face. A ray in (4) has vanishing denominator at the real point $s=m+L$ precisely when its face center belongs to $P$, equivalently when its entire face does. This denominator has a simple zero. The maximum number of such faces in a chain is $1+\dim P$ by a full flag in a maximal-dimensional face contained in $P$. Each numerator is strictly positive there since the sum of the ray generators belongs to the indicated parallelepiped. All summands are positive on the real axis to the right, so their leading divergences cannot cancel.

For the global assertion, $D_l=lL$ gives $A\ge L+1/l$, while $(D_k+1)/k\le L+1/k$ for all $k$. Hence the maximum includes all relevant levels and $J$ is finite. The comparison in Section 5 using (7) now proves the abscissa claim at any maximizing level.

For the order, denote the number field by $K$ and its Dedekind zeta function by $\zeta_K$. Extract from the global Euler product the factors

$$
\prod_{k\in J}\zeta_K\big(k(s-m)-D_k\big)^{a_k}.
$$

To justify the extraction across the boundary, note first that (1) gives $K_k(q)=q^{km+D_k}(a_k+O_k(q^{-1}))$ for each fixed $k$, since the leading terms all have positive coefficient. Write $\eta=A-L>0$. Choose an integer $R$ larger than all of $J$ with $R\eta/2>2$. In the half-plane $\operatorname{Re}s>m+A-\eta/2$ the tail from $k\ge R$ in one Euler factor is $O(q^{-R\eta/2})$ by (7), uniformly in the prime ideal. Among the finitely many smaller positive levels, every nonmaximizing level has $kA-D_k>1$. In a sufficiently small neighborhood of $m+A$ their total is $O(q^{-1-\delta})$ for some $\delta>0$. Shrink that neighborhood so that each $q^{D_k-k(s-m)}$ for $k\in J$ is $O(q^{-3/4})$ in modulus. Multiplication by the inverse local factors of the displayed product cancels the first-order terms at these levels. All products of two or more such terms and all fixed-level coefficient errors are $O(q^{-1-\delta'})$ for some $\delta'>0$. The remaining product therefore converges locally uniformly and is positive and nonzero at the real point, since every individual remaining factor is positive there. The simple pole of $\zeta_K$ at one gives the order stated above.
