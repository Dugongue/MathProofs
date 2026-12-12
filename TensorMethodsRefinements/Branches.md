# Convex continuation turns linear logarithms into exact cover

Put punctures at $p_j=j+i j^2$ for $1\le j\le s$. Specify nonempty sets $S_j\subseteq\{0,\ldots,m-1\}$ by an explicit binary incidence matrix. Start at zero with

$$F(z)=\sum_{j=1}^s P_j(z)\log(1-z/p_j),\qquad P_j(z)=\sum_{r\in S_j}z^r$$

using logarithms vanishing at zero. Can one positively oriented convex polygonal loop based at zero, avoiding the punctures, change $F$ by exactly $2\pi i(1+z+\cdots+z^{m-1})$ as a germ?

* For at most two terms per polynomial decision is in P. Counting **winding vectors** giving this change is #P-complete under polynomial-time Turing reductions, even with exactly two terms per polynomial.
* At three terms decision is NP-complete, even if each degree occurs in exactly three polynomials and the incidence graph is planar.
* For arbitrary closed paths decision is in P for every such instance.

## Geometry of witnesses

A convex polygon gives windings in $\{0,1\}$. Every subset of punctures is realizable. Take the convex hull of the origin, $(1/4,\pm1/4)$ and the axis-parallel squares of radius $\epsilon=1/(8s+8)$ centered at the selected points. The origin is exposed. Each selected point is interior. For an omitted point $(k,k^2)$ the functional $y-2kx+k^2$ is zero there, at least one at every other center and strictly positive throughout the hull. The loss on each square is at most $(1+2s)\epsilon$, and at the two auxiliary points the minimum is $k^2-k/2-1/4>0$. The hull boundary realizes exactly the selection with polynomial bit length.

## Proof

The change divided by $2\pi i$ is $\sum_j w_j P_j$. Comparing its first $m$ coefficients gives exact cover by the selected columns. A binary vector is a polynomial-size certificate.

Represent each two-element column by an edge between its degrees. For each singleton join its degree to a new private dummy. Add an extra dummy if necessary to make the total number of vertices even, and join every pair of dummies. An exact cover matches all real vertices, leaving an even number of dummies, which can pair arbitrarily. Conversely a perfect matching covers every degree exactly once. Use [Edmonds' algorithm](https://doi.org/10.4153/CJM-1965-045-4). For counting use only size-two columns from a bipartite graph, one per edge. The accepted vectors correspond bijectively to perfect matchings, giving hardness by [Valiant's permanent theorem](https://cs-web.bu.edu/faculty/gacs/courses/cs535/papers/Valiant_permanent.pdf). The binary certificate gives membership in #P.

For three terms take [Moore and Robson's cubic planar monotone one-in-three SAT](https://arxiv.org/abs/math/0003039). Degrees represent clauses, and each variable lists the three clauses containing it. Selecting a variable means setting it true. Exact cover is precisely satisfaction.

Arbitrary paths realize every integer vector by small loops and inverses. Coefficient comparison becomes a linear integer system, solvable in polynomial time by integer normal forms. Columns $\{0,1\},\{1,2\},\{1\}$ admit $(1,1,-1)$ but no binary solution.

In the [fixed-germ construction](../TensorMethodsBranches/Branches.md), multiplication of winding numbers supplies the bilinear operation. Here restricting one path changes the witness domain while the expression stays linear. The discrete classifications are classical. The transfer is their simultaneous realization by convex continuation at a fixed sequence of punctures. Priority is unverified.
