# Why the covering lemma can need every scale

The $d+1$ in the [covering lemma](Proof.md) is optimal for that test, even for compact sets obtained from one fixed-degree polynomial equation on cubes. Fix $K>1$ an integer. Use a $d$-dimensional open universal block and a $d$-dimensional open witness block. Require
$$
\sum_{j=1}^d y_j^2(z_j-1+y_j^2)^2=0 .
$$
This sentence is true. For nonzero $y_j$ take $z_j=1-y_j^2$, and for zero $y_j$ take zero. The resulting closed sets $C_s$ consist of the boundary and all points each of whose coordinates is either zero or of absolute value at least $\sqrt s$.

Take **any** $d$ positive scales $s_i<1/2$. At the single point $y_i=s_i/2$ the distance to the boundary exceeds $1/2$. For each $i$, coordinate $i$ alone requires a change of at least $s_i/2$ to hit the nonboundary part of $C_{s_i}$. Since $s_i^K<s_i/2$, all $d$ tests fail. Smaller lists can be padded by repetition.

Conversely choose $d+1$ scales below $1/2$ with $s_{i+1}\le s_i^{2K}$. The intervals $(s_i^K,\sqrt{s_i})$ are disjoint. Among the $d$ absolute coordinate values at least one interval contains none of them. At that scale zero out all coordinates of magnitude at most $s_i^K$ and keep the rest. The point moves by at most $s_i^K$ in sup norm and belongs to $C_{s_i}$. This is also a direct demonstration of the upper bound for the example.

The lower bound concerns this union of neighborhoods with the prescribed radii. It places no lower bound on arbitrary reductions or decision algorithms.
