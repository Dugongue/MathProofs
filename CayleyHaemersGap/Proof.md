# A simultaneous gap for fractional Haemers bounds on connected Cayley graphs

For a graph $G$ let $H_d(G;K)$ be the least rank divided by $d$ of a matrix over the field $K$ with blocks of order $d$ indexed by the vertices, identity diagonal blocks, and zero blocks at distinct nonadjacent pairs. Thus $H_1$ is the Haemers bound and $H_f=\inf_{d\ge1} H_d$ is its fractional version.

**Theorem.** Given any integers $t,B\ge1$, there is a connected finite Cayley graph $G$ satisfying
$$
 \sup_K H_f(G;K)\ \le\ 3\cdot7^t,\qquad
 \vartheta(G)\ \ge\ 9^t,\qquad
 \inf_{K,\ 1\le d\le B} H_d(G;K)\ \ge\ 9^t.
$$
Both field quantifiers range over all fields. In fact the upper bound is witnessed by one integral block matrix, valid simultaneously in all characteristics.

Taking $3(7/9)^t<\epsilon$ gives the separation asked for in the second bullet of [Bukh and Cox, Section 6](https://arxiv.org/pdf/1802.00476#page=16). Even the allowed block length $B$ can grow as a power arbitrarily close to one of the logarithm of the graph order, with a power of that logarithm still separating the bounds.

## 1. A fixed factor

We give the classical complement of the Schläfli graph example of Haemers in coordinates so that reduction in characteristic two is transparent. Work on the binary vector space of dimension six with
$$
 Q(x)=\sum_{i<j}x_i x_j,\qquad
 b(x,y)=Q(x+y)-Q(x)-Q(y).
$$
The vertices of $S$ are the nonzero zeros of $Q$. Join distinct vertices with $b(x,y)=0$. The six coordinate vectors form an independent set. The polar form is nonsingular, since its matrix has zeros down the diagonal and ones elsewhere and squares to the identity over the binary field. The zeros have Hamming weights $0,1,4,5$, giving $28$ zeros and $27$ vertices.

Write $A$ for the adjacency matrix. We verify the parameters. For any binary vector $u$,
$$
 \sum_x(-1)^{Q(x)+b(x,u)}=-8(-1)^{Q(u)}
$$
by translation and the zero count. Restricting $x$ to the perpendicular of a vertex by averaging the two signs gives a sum of $-8$ among $32$ vectors, hence $12$ zeros including zero and the vertex. The degree is $10$. For two distinct vertices $u,v$ average instead over $0,u,v,u+v$. Among the $16$ vectors perpendicular to both the sum is $-8$ when they are adjacent and $-4$ otherwise. Thus the common neighbor counts are respectively $4-3=1$ and $6-1=5$. This also proves connectivity.

The graph is vertex transitive. If $b(u,v)=1$, the map $x\mapsto x+b(x,u+v)(u+v)$ is an involution preserving $Q$ and exchanging $u,v$. For adjacent vertices choose a vertex nonadjacent and distinct from both, possible by the degree count, and use two exchanges.

Over the reals $A^2=5I-4A+5J$, where $J$ is all ones. On the orthogonal complement of constants the possible eigenvalues are $1,-5$. The trace and degree give multiplicities $20,6$ respectively. Thus $I-A$ is an integral fitting matrix of rank seven, with diagonal one. Its order-eight minors vanish integrally, so its rank is at most seven over every field.

For the Lovász number use the semidefinite formulation maximizing the sum of entries of a real positive semidefinite matrix of trace one with zeros on edges. The matrix
$$
 X=\frac{I+(J-I-A)/2}{27}
$$
is feasible by the spectrum above and has sum of entries nine.


## 2. The block size

Let $k=\lceil 2B(3/2)^t\rceil$ and let $Y$ be the intersection graph of the $k$-subsets of a $3k$-element set. It is connected and vertex transitive. For every field $K$,
$$
 H_k(Y;K)\le3,\qquad H_1(Y;K)\ge k/2 .
$$
For the first inequality take for each vertex the $3k$ by $k$ matrix whose columns are its coordinate vectors, concatenate them all into $P$ and use $P^t P$, with superscript here denoting transpose.

The second inequality uses [Alishahi and Meunier, Corollary 3 and Section 2.1.4](https://arxiv.org/pdf/1909.06823). Apply their minrank bound to the complement of the Kneser graph on these sets. The cross-index of the Hom complex plus two is at least the two-colorability defect of the complete $k$-uniform hypergraph on $3k$ points. This defect is $k+2$ since each color class can have at most $k-1$ points and two classes of that size are possible. The stated weaker bound follows.

Form $Z=S^{\boxtimes t}\boxtimes Y$, with strong product adjacency meaning equality or adjacency in each coordinate for distinct tuples. This graph is connected and vertex transitive. The tensor product of $t$ copies of $I-A$ and the fitting matrix for $Y$ is a block fitting matrix of order $k$ per vertex and rank at most $7^t\cdot 3k$ over every field. On a slice at any fixed vertex of $Y$, the matrix $X^{\otimes t}$ is feasible for theta and has entry sum $9^t$. Extend by zeros to all of $Z$.

The six independent coordinate vectors in each copy of $S$ give $6^t$ pairwise nonadjacent slices isomorphic to $Y$. Restrict a block fitting matrix to these slices. It is block diagonal between slices. Within each slice take the first row and column coordinate at every vertex, producing a scalar fitting matrix for $Y$. Consequently for all $d\le B$,
$$
 H_d(Z;K)\ge \frac{6^t k}{2d}\ge 9^t .
$$
This lower bound uses no multiplicativity assumption on scalar minrank.

## 3. The Cayley graph and its size

Let $\Gamma$ be the product of $t$ copies of the binary isometry group of $Q$ with the symmetric group on $3k$ letters. It acts transitively on $Z$. Fix $z\in Z$ and join distinct elements $g,h$ of $\Gamma$ if $gz,hz$ are equal or adjacent. Left translation preserves the relation, hence this is a Cayley graph. It replaces each vertex of $Z$ by a nonempty clique with all cross edges at each original edge, preserving connectivity. A transversal induces $Z$, preserving the lower bounds by restriction of fitting matrices and zero extension of the theta witness. Repeating each block row and column on the corresponding fibre preserves rank and gives the upper bound. This proves the theorem.

For example, fix $0<\alpha<1$ and take $B=\lceil(3/2)^{at}\rceil$ with $a>\alpha/(1-\alpha)$. For graph order $n$,
$$
 n\le 2^{36t}(3k)!,\qquad \log n=O\big(t(3/2)^{(a+1)t}\big).
$$
Thus $B\ge(\log n)^\alpha$ for large $t$, and the ratio of either lower bound to the fractional upper bound is at least $(\log n)^\gamma$ for any fixed
$$
 0<\gamma<\frac{\log(9/7)}{(a+1)\log(3/2)}
$$
once $t$ is sufficiently large.

