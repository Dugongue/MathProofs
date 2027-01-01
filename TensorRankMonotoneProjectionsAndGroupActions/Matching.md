# A matching face of linear size for three-dimensional assignment

Work with formal polynomials over the nonnegative reals. Fix an integer $q\ge 2$ and set $d=q-1$. Use the following families from [Mahajan and Saurabh](https://arxiv.org/abs/1603.04606). Write $X_D=\prod_{e\in D} X_e$ and $Y_S=\prod_{v\in S}Y_v$. Let $V(D)$ be the vertices covered by $D$ and $E(S)$ the edges meeting $S$.

* On the complete graph on $n$ vertices, $\mathrm{VC}=\sum_{S\subseteq V}(Y_S X_{E(S)})^d$.
* On the same graph, $\mathrm{CIS}=\sum_{D\subseteq E}(X_D Y_{V(D)})^d$.
* On the complete tripartite triple system with $n$ vertices per part, $\mathrm{3DM}=\sum_{D\subseteq E}(X_D Y_{V(D)})^d$. Here **every** subset of triples contributes.

**Theorem.** For each family the least order of a permanent with nonnegative affine linear entries giving the polynomial is $2^{\Theta(n)}$. Even with nested permanent gates of orders $m_g$, a monotone arithmetic circuit with $s$ nodes, counting inputs and using binary additions and multiplications, must satisfy

$$
 s+\sum_g m_g^2\ \ge\ 2^{\Omega(n)}.
$$

The lower bounds also hold for agreement on the Boolean cube supplemented by just two points per variable as specified below.

## 1. Encoding ordinary perfect matchings

The axial assignment polytope of order $n$ is the convex hull of incidence vectors of perfect triple matchings. Set $m=\lfloor n/3\rfloor$, with $m\ge 1$. Its face below projects onto the perfect matching polytope of $K_{2m}$.

Take $2m$ ordinary vertices in each part, labeled $A_i,B_i,C_i$ for $1\le i\le 2m$, and $m$ extra vertices per part, labeled $A'_t,B'_t,C'_t$ for $1\le t\le m$. Fix any leftover vertices in disjoint padding triples. Set every coordinate to zero except those padding triples and

$$
 (A_i,B_j,C'_t)\quad (i<j),\qquad
 (A_i,B'_t,C_i),\qquad
 (A'_t,B_i,C_i).
$$

These restrictions define a face by nonnegativity. Each $C_i$ uses precisely one of $A_i,B_i$. The unused copy must occur in a triple of the first kind. Thus summing the first-kind coordinates over $t$ for each $i<j$ gives an ordinary perfect matching.

Conversely, orient each edge from smaller to larger. Use the $A$ copy of each tail and the $B$ copy of each head in the first kind. Pair the other copy at each vertex with $C_i$ in the appropriate kind. There are exactly $m$ triples of each kind, so distribute the three sets of extra vertices bijectively and independently. Every matching lifts in exactly $(m!)^3$ ways. Taking convex hulls proves the projection.

In fact, in the ordinary three-dimensional permanent of order $3m$, put the edge variable on first-kind triples, one on the other two kinds and zero elsewhere. The result is $(m!)^3$ times the perfect matching polynomial of $K_{2m}$. One can absorb the factor by scaling the entire slice at $C'_1$ by its reciprocal.

## 2. Newton polytopes

Scale each Newton polytope by $1/d$ and call the resulting coordinates $x_e,y_v$. Extension complexity counts inequalities in a linear extended formulation, allowing equations for free. Taking a face or projecting cannot increase it. For a face impose its supporting equation in the lift.

For 3DM, impose $y_v=1$ everywhere and then minimize $\sum_e x_e$. The minimum is $n$, and equality forces disjoint triples. This gives the axial assignment polytope after dropping the constant coordinates. Section 1 and [Rothvoß's lower bound](https://arxiv.org/abs/1311.2369) give extension complexity $2^{\Omega(n)}$.

For CIS require coverage on a fixed largest even vertex subset and zero coverage off it. Minimize the number of selected edges on that face. The same counting argument gives the complete graph perfect matching polytope on $2\lfloor n/2\rfloor$ vertices.

For VC the map $z_{ii}=y_i$, $z_{ij}=y_i+y_j-x_{ij}$ for $i\ne j$ gives exactly the correlation polytope. Indeed the off-diagonal entries at a generating point are $y_i y_j$. Apply [Kaibel and Weltge](https://arxiv.org/abs/1307.3543).

## 3. A linear formulation for a circuit with sharing

Here is the argument for [permanent gates](../AlgebraicComplexityFrontiers/PermanentOracles.md) in this setting. Ignore nodes with zero polynomial and discard alternatives using them. At a permanent gate force the corresponding matrix positions to zero. Give each remaining node a nonnegative mass $\lambda_g$ and set the output mass to one. Give every input port a use variable, distinguishing repeated wires.

* At addition, uses are nonnegative with sum $\lambda_g$.
* At multiplication both uses equal $\lambda_g$.
* At a permanent gate the uses form a nonnegative matrix with every row and column sum $\lambda_g$ and the forbidden positions zero.

At each nonoutput node the mass equals the sum of uses of ports wired to it from above. Project by summing the masses of leaves labeled by each variable. Constants have no exponent contribution.

In an expansion tree choose one summand at each addition, both inputs at a product, and one allowed permutation at a permanent. Counts of occurrences and uses satisfy these constraints. Every supported monomial occurs in such a tree because coefficients are nonnegative. Conversely, divide uses by the mass at each positive-mass node. At a permanent the resulting matrix is a convex combination of allowed permutation matrices. Indeed row and column sums imply Hall's condition on its support. Subtract the minimum entry along a supported perfect matching and iterate with the decreased common sum until zero. At each occurrence choose a local alternative according to these convex weights or the addition proportions. Acyclicity and the incoming-use equations give the specified expected counts by induction from the output. Zero-mass nodes are never needed. The projection is therefore a convex combination of supported exponents.

This costs at most $3s+\sum_g m_g^2$ inequalities. Section 2 proves the circuit bound. A single permanent of order $t$ in $N$ variables with affine entries expands into such a circuit of size $O(t^2(N+1))$. Since $N$ is polynomial in $n$, the claimed exponential lower bound on $t$ follows.

## 4. Matching upper bounds

For CIS and 3DM form a layered acyclic graph. Process the edges or triples in any order. The state records the covered vertex set. Skipping has weight one and selecting $e$ has weight $X_e^d$ and adds its vertices. Start with the empty set. At the end attach weight $Y_S^d$ to the exit from state $S$. The sum of path weights is the required polynomial. There are at most $2^{3n}$ states per layer and polynomially many layers. For VC use one separate path per subset with its indicated weight.

Split weighted edges into private paths labeled by individual variables and ones, separating parallel choices. Give the common sink an edge back to the source and give each internal vertex a loop, all of weight one. A cycle cover consists of one source-to-sink path closed by the return edge, with loops elsewhere, since the original graph is acyclic. The permanent of its weighted adjacency matrix has the required value and order $2^{O(n)}$.

## 5. How little agreement beyond bits suffices

On Boolean inputs CIS and 3DM agree with $\prod_e(1+X_e\prod_{v\in e}Y_v)$, and VC agrees with $\prod_v(1+Y_v\prod_{e\ni v}X_e)$. These products have small monotone formulas. Now require agreement with the target also at each point with one coordinate equal to 2 or 4 and the others one.

Fix a coordinate and set all other variables to one in a nonnegative candidate, obtaining $\sum_j c_j z^j$. The target has the form $a+bz^d$. Agreement at $0,1,2,4$ gives

$$
 \sum_{j>0} c_j(2^j-2^d)^2=0
$$

by subtracting the constant term and expanding the square. Thus every positive exponent in that coordinate is $d$. Nonnegativity prevents any exponent from disappearing under specialization. Apply this to every coordinate. Boolean evaluations now determine all coefficients by subset inversion, since they sum coefficients over supports contained in the set of ones.

When $d=1$ a single extra point with **all** coordinates two suffices. The cube already fixes the total coefficient of each support. For support $S$ every monomial contributes at least $2^{|S|}$ per unit coefficient there, with equality exactly at the squarefree monomial. The target attains every minimum.

## Provenance

[Kolin Huang's treatment](https://github.com/kolinhuang0427/open-math-results/blob/9e38b0df294ff9d76b13035a53a43b37ca5b7f79/targets/mahajan-1603.04606-monotone-proj-intermediate/PROOF.md) gives the VC and CIS reductions and a $2^{\Omega(\sqrt n)}$ bound for 3DM via satisfiability. The direct matching face in Section 1 gives the linear exponent. See also the [three-index polynomial reductions](../Top30InformalProofs/14/three-index-polynomials.md) for a different projection question. This is an informal proof with no claim of priority.
