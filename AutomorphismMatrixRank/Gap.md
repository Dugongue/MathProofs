# A gap on connected ordinary graphs

Use the [automorphism matrix rank](README.md). We give both promise reductions for any fixed rational $0<\epsilon<1$. All estimates hold over every field.

## Encoding a comparison

Take equal-size graphs $A,B$ of order $n$. Unequal sizes can be replaced by a fixed negative comparison. Increase $n$ to a sufficiently large fixed minimum if needed by adjoining the same number of isolated vertices to both, which preserves the answer.

Choose a fixed integer $d\ge3$ with $3d\epsilon>5$. Put $b=n^3$ and $l=\lceil\log_2 b\rceil$. Choose $b$ distinct binary words of length $l$.

Construct a graph $Z$ as follows.

1. Make $d$ axis vertices arranged on a path. Attach a single pendant leaf to the first axis vertex. At each axis vertex attach $b$ separate roots, one for each word.
2. From each root extend a path of $l$ new vertices, one per position in order. To each path vertex attach a port adjacent also to all vertices of a fresh copy of $A$ or $B$ according to the corresponding bit. Each copy has only its original edges and the edges to its port.
3. Add one vertex for each tuple in $[b]^d$. Join it to exactly the specified root on each axis. No further edges are used.

This is connected and simple. Its order is

$$
N=b^d+db(1+l(n+2))+d+1=(1+o(1))b^d.
$$

For large $n$ the roots have degree $b^{d-1}+2$, the axes degree $b+O(1)$, and all other degrees are at most $\max(d,n+1)$. On the path of axes only the first has a neighbor of degree one. Thus the axes are individually fixed. Tuple vertices have exactly $d$ root neighbors and degree $d$, which distinguishes them from axis vertices. The path from each root is recognizable successively, since the ports have degree $n+1$ and the path vertices degree at most three. Port neighbors off the path recover the encoded copies. A tuple vertex is uniquely determined by its root neighbors.

## Nonisomorphic inputs

Distinct words disagree at a position where the copies cannot be mapped onto one another. Thus every root is fixed. The entire skeleton including the tuple vertices is fixed pointwise. Only the individual copies can carry nontrivial permutations. All matrices have a common identity block and separate blocks of size $n$ on the copies. Therefore

$$
\rho_F(Z)\le1+dbl n^2=O(n^5\log n)\le N^\epsilon.
$$

If $A,B$ are both rigid then so is $Z$.

## Isomorphic inputs

Every permutation of the $b$ roots on each axis extends independently by choosing isomorphisms on corresponding copies. On the tuple vertices the resulting action contains the full product action of $S_b^d$.

In one axis, the span of permutation matrices contains every outer product

$$
(e_i-e_b)(e_j-e_b)^\top,\qquad i,j<b.
$$

Subtract the permutation sending $j$ to $b$ and $b$ to $i$ from the one sending $j$ to $i$ and $b$ to $b$, keeping all other images identical. Restriction to the first $b-1$ rows and columns gives matrix units. Their $d$-fold tensor products are independent and belong to the projected span on tuple vertices by expanding the products of differences. Thus

$$
\rho_F(Z)\ge(b-1)^{2d}=(1-o(1))N^2.
$$

The construction is polynomial for fixed $\epsilon$. This proves the promised hardness and, by thresholding at $\lceil N^2/2\rceil$, hardness of exact threshold decision.

## The promise upper bound needs no field computations

Write $s$ for the maximum vertex orbit size of any graph of order $N$. Then

$$
s\le\rho_F\le\sum_O |O|^2\le Ns.
$$

For the lower bound take a single column of the matrices corresponding to a vertex in the largest orbit. Its possible values are $s$ distinct coordinate vectors. For the upper bound use the blocks on individual orbits. Consequently on the large side $s\ge N/2$, whereas on the small side $s\le N^\epsilon<N/2$ at sufficiently large lengths. Test if any vertex has orbit size at least $\lceil N/2\rceil$ by the [tuple threshold reduction](../IsomorphismThresholds/README.md) and a balanced disjunction.

This argument also applies whenever the two numerical bounds force disjoint ranges of $s$. It does not compute general modular ranks.
