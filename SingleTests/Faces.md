# Reading a finite complex from right triangles in optimal colourings

Assume [Okechukwu, Theorem 1.2](https://hexagonmath.org/pdf/2612.10134v1). For the arithmetic labelling also assume the recurrence input in [the grid theorem](Grid.md).

**Theorem.** Fix a finite colouring of the positive integers. Every finite simplicial complex with at least one vertex is homeomorphic to the order complex of a finite poset recovered as follows.

* In a connected noncomplete double-critical graph distinguish some vertices in blocks. Assign a positive integer to each distinguished vertex.
* Among all optimal vertex colourings maximize the number of distinguished vertices that constitute singleton colour classes. No individual vertex is required to be a singleton. Multiply the labels of these singleton marks and retain the **set** of possible products.
* All products have one integer colour. Order them by taking the transitive and reflexive closure of the relation from either leg to the hypotenuse of a right triangle among the products.

The recovered poset is the full nonempty face poset of a cubical realization of the complex. The marked graph can be complete multipartite with blocks of size three and one block of size two. No marked vertex need occur in every maximizing pattern. The ambient graph can have any sufficiently large chromatic number.

## Exact unconditioned tables

Recall the input. Given a finite marked graph $H$ and a downward closed clique family $\mathcal K$ containing all singletons, one can realize $H$ as an induced subgraph of such an ambient graph $G$, with
$$
 \chi(G)-\chi(G-X)=\min\big(\chi(H[X]),1+\max_{C\in\mathcal K,\ C\subseteq X}|C|\big)
$$
for all sets $X$ of marks. A set $X$ consists simultaneously of singleton classes in some optimum exactly when the left side equals $|X|$, by deleting and restoring the classes.

Take $t\ge2$ independent blocks of arbitrary positive sizes and a further independent pair, joining all distinct blocks completely. Given a nonempty table $\mathcal R$ of choices of one vertex from each of the first $t$ blocks, let $\mathcal K$ consist of their subsets and all singletons, including the extra pair's singletons. At most $t+1$ marks can be singleton classes since they form a clique. For that many, the deletion formula requires a full transversal containing a $t$-face. Its first $t$ entries must therefore be a row of $\mathcal R$, and this suffices. The maximizing patterns are exactly $\mathcal R$ times the two choices on the extra pair. The pair avoids a mandatory distinguished vertex. Without numerical labels this also realizes every finite zero-one polytope as a projection of the maximum-cardinality face of the marked singleton polytope, using binary blocks.

## A cubical realization with its incidence order

For a complex on $t$ vertices take
$$
 K=\{x\in[0,1]^t\mid \max_i x_i=1,\quad\{i:x_i>0\}\text{ is a face}\}.
$$
If necessary first subdivide a positive-dimensional complex so $t\ge2$. For a point the conclusion follows separately below. Division by the sum of coordinates and division by the maximum give inverse homeomorphisms between $K$ and the usual simplex realization. This is a union of closed coordinate cubes. Its faces are precisely words in $0,1,*$ with at least one fixed one and with the union of the one and star positions a face. A star allows the entire unit interval. Use all these words as $\mathcal R$. At each coordinate the possible entries are not constant when $t\ge2$, since the individual vertices belong to the complex.

Take $t$ rows of the [monochromatic grid](Grid.md) with $d=2$ and $H=3$. Label each ternary block by $a_i,b_i,c_i$ in the order $0,1,*$ and the extra pair by ones. Different words give different products by multiplicative independence. All products have the same colour. A facet pair obtained by resolving one star gives a Pythagorean triple with the containing cube as hypotenuse. Conversely, the grid theorem excludes every other triple. Since the set of cubes is face-closed, these arrows are exactly the covers of the face poset. Its order complex is the barycentric subdivision of $K$.

For a single point use two ternary blocks and allow all choices, giving label one to every mark. The unique product is one and no mark is mandatory. The poset is the face poset of a point.

## A size consequence independent of recurrence

For a fixed marked graph on $n$ vertices with no induced cycle of length at least seven and with both homogeneous set sizes $n^{o(1)}$, the projected marked singleton polytopes can still have extension complexity exceeding every polynomial in $n$. Here is a quantitative version for infinitely many $n$.

Take a power of two $m$, write $L=\log m$, $t=\lceil\exp(L^{2/3}(\log L)^{1/3})\rceil$ and use $t$ joined blocks of size $m$ plus a single vertex $a$ complete to them. Inside each block put a graph from [Jooken, Theorem 1.2](https://hexagonmath.org/pdf/2612.11529v1), building on [Dai, Ma, Wang and Zhao](https://hexagonmath.org/pdf/2612.09547v1). These graphs have the indicated hole exclusion and homogeneous sizes at most $\exp(O(L^{2/3}(\log L)^{1/3}))$. The join preserves the hole exclusion by connectivity of the complements of long cycles. Clique numbers add and independence numbers take a maximum, giving the assertion for $n=tm+1$.

Use the same family of transversal subsets plus singletons. On the face where $a$ is a singleton maximize the remaining singleton count. It is $t$, since a simultaneous set of $t+1$ including $a$ must contain a $t$-face avoiding $a$ and every such transversal works. Larger sets violate the formula. By recording the binary digits of each choice as sums of corresponding indicator coordinates, this face projects to the convex hull of any prescribed nonempty subset of the $k=t\log_2 m$ bit cube. [Rothvoß](https://arxiv.org/abs/1105.0036) gives such polytopes requiring at least $2^{(1/2-o(1))k}$ inequalities in any extended formulation. Restriction to a face and projection cannot increase extension complexity under the convention allowing free equations. Thus one can attain at least $m^{(1/2-o(1))t}$ on the marked singleton polytope itself. The parameter here is the number of marks, with no bound claimed on the ambient graph size.
