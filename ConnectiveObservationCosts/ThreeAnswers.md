# Three answers, four erasures and one flip

For promised observation games with three answer symbols, let $P(d)$ be the largest minimum number of fixed binary questions among tasks solvable adaptively in depth at most $d$. Use unit prices, no repeated question on a branch, up to four visible erasures and up to one flip. Each world accepts a nonempty subset of the answers. Then
$$
 P(d)=\left(\frac34+o(1)\right)2^{d-4}\binom d4 .
$$
Thus in this case the effect of a third answer has an explicit leading constant, and a fourth answer is still necessary to attain the unrestricted constant one.

## 1. Reduction to five vertices

Apply the three-answer case of *How many answers are needed for the largest observation gap?* The leading constant is one minus the limiting maximum density of a 4-uniform hypergraph avoiding a finite list. That list consists of patterns indexed by $r_1+r_2+r_3=4$ with nonnegative integer parts. A pattern has three vertex classes of sizes $r_i+1$, and every choice of exactly $r_i$ vertices in each class is an edge.

Let $F$ be the pattern on five vertices with edges $abxy,abxz,abyz$. Equivalently any three distinct 4-edges on five vertices give a copy. Every forbidden pattern above contains $F$. Choose a class with $r_i\ge2$, fix $r_i-2$ vertices in that class and the prescribed numbers in the other classes. These are the two common vertices, leaving three choices for the last pair among the remaining three vertices in class $i$.

Conversely the forbidden pattern $(2,1,1)$ is obtained by replacing each of $a,b$ in $F$ by two copies, taking all choices of a representative from each pair of copies. We show that avoiding this enlarged pattern forces only $o(n^5)$ ordered copies of $F$ on $n$ vertices.

Indeed fix three distinct vertices $x,y,z$. Join $a,b$ on the remaining vertices whenever all three required edges occur. This graph contains no four-cycle, since such a cycle gives the enlarged pattern by taking its two sides as the two pairs of copies. Every pair of vertices therefore has at most one common neighbor. Counting two-edge paths gives $\sum_v\binom{\deg v}{2}\le\binom n2$, whence the number of edges is $O(n^{3/2})$ by Cauchy–Schwarz. Summing over triples gives $O(n^{9/2})$ ordered copies. Thus only $O(n^{9/2})$ five-sets contain at least three edges.

## 2. An upper bound by triple degrees

Let $M$ be the number of 4-edges and $d(T)$ the number of edges containing a triple $T$. For each edge $E$, the sum of $d(T)$ over its four triples counts $E$ four times. Every vertex outside $E$ contributes at most one more unless together with $E$ it gives a five-set with at least three edges. The latter five-sets incur only bounded excess each, even after summing over their edges. Thus
$$
 \frac{(4M)^2}{\binom n3}
 \le \sum_{|T|=3} d(T)^2
 =\sum_E\sum_{T\subset E,\ |T|=3} d(T)
 \le nM+O(n^{9/2}).
$$
Dividing by $n^5$ and taking an upper density limit gives $M/\binom n4\le1/4+o(1)$. More precisely the quadratic inequality gives an error $O(n^{-1/2})$ above $1/4$.

## 3. Attaining one quarter

Orient all pairs independently and uniformly at random. Write $\alpha_{uv}=1$ for an arrow from $u$ to $v$ and $\alpha_{uv}=-1$ for the reverse, so $\alpha_{vu}=-\alpha_{uv}$. For each partition into pairs of four distinct vertices put
$$
 Q_{ab|cd}=\alpha_{ac}\alpha_{bc}\alpha_{ad}\alpha_{bd}.
$$
The expression is unchanged by exchanging the sides or reordering either pair. Include the four vertices as an edge exactly when all three partition products equal $-1$.

For fixed $a,b$ the link graph, whose edges are the pairs $cd$ completing $ab$, is bipartite according to the sign of $\alpha_{ac}\alpha_{bc}$ at $c$. Hence there is no $F$, since it would give a triangle in a link. Every forbidden pattern is therefore absent.

The three products on a four-set multiply to $-1$, by antisymmetry of the signs. Two of them are independent uniform signs. For example conditioning on every orientation except $ac$ and $ab$ leaves $Q_{ab|cd}$ and $Q_{ac|bd}$ determined by separate fair signs. The probability of an edge is consequently $1/4$. Some orientation attains at least this density. The limiting maximum density is exactly $1/4$, yielding the asserted observation constant. $\square$


## 4. Exact finite equality at powers of two

For the five-vertex pattern $F$ itself, every extra term in the triple-degree count vanishes. Hence an $F$-free family has at most
$$
 \frac{n}{16}\binom n3
$$
edges. For nonempty families equality holds precisely when every triple has degree $n/4$ and no five-set contains exactly one edge, by the two equality conditions in the count.

For every power of two $n\ge4$ this bound is attained. Choose the orientation signs as the off-diagonal entries of a skew-symmetric matrix $A$ with zero diagonal and $AA^{\mathsf T}=(n-1)I$. Such matrices exist at these sizes by starting with the one-by-one zero matrix and repeatedly replacing $A$ by
$$
 \begin{pmatrix}A&A+I\\A-I&-A\end{pmatrix}.
$$
The new matrix is skew-symmetric with off-diagonal signs and its square is $-(2n-1)I$, by block multiplication.

For any fixed triple $a,b,c$, sum the edge indicator
$$
 \frac{1-Q_{ab|cd}-Q_{ac|bd}-Q_{ad|bc}}4
$$
over all other vertices $d$. The indicator formula follows because the three signs multiply to $-1$. Each of the three products sums to $-1$. For instance the first sum is
$\alpha_{ac}\alpha_{bc}\sum_{d\notin\{a,b,c\}}\alpha_{ad}\alpha_{bd}=-1$
by row orthogonality. The triple therefore has degree $n/4$, giving the stated edge count by double counting. This finite equality concerns avoidance of $F$ itself. For the original list of enlarged patterns we used asymptotic equality only.
