# From determinantal equations to graph isomorphism inside absolutely simple tensor factors

Work over $k=\mathbb F_3$ with concise trilinear forms $T$ on ordered vector spaces. In each mode let $B(x)$ be contraction by a vector in that mode, viewed as a matrix. We give a test using just polynomial spaces of bounded degree. When the test succeeds in all three modes, **the entire determinant coset reduces to ordinary graph isomorphism**, with exact transporter counts in each determinant fiber. This works even when all three matrix tuples are absolutely simple of unbounded dimension. We exhibit such a family without any nonzero rank-one contractions over the algebraic closure.

## The certificate

Fix integers $r\ge1$ and $D\ge\max(3,r+1)$, possibly different by mode. In $n$ coordinates $x_i$ form the list of $(r+1)$-minors of $B(x)$ and the equations $x_i^3-x_i$. In polynomials of total degree at most $D$, take the span $R$ of the equations multiplied by all monomials keeping the product within the bound. Test whether
$$
k[x]_{\le D}=k[x]_{\le D-1}+R.
$$
On success recover all rational vectors of contraction rank at most $r$ by the procedure below. Require that they span the mode. These conditions are invariant under changes of bases. Indeed minors transform by compound matrices and the field equations transform linearly under ternary changes of variables. For a bound applied to all inputs, one may try every allowed choice of parameters up to that bound.

**Exact recovery.** The displayed test expresses every degree-$D$ monomial as a polynomial of smaller degree modulo the full equation ideal $I$. Set $P=k[x]_{\le D-1}$, choose such expressions and use them to define operators $M_i$ on $P$ by multiplication by $x_i$ followed by these reductions. Let $N$ be the smallest subspace stable under the $M_i$ containing all images of the commutators $[M_i,M_j]$ and all images of $f(M)$ for the original equations $f$, in any fixed ordering of each monomial. Compute it by repeatedly adjoining images until stable.

The map $P\to k[x]/I$ is onto by reduction of degrees, and it intertwines every $M_i$ with multiplication by $x_i$. Hence it kills $N$. Conversely the commuting operators on $P/N$ satisfy all the equations and the class of one generates the space, since products of degree below $D$ need no reduction on one. The induced map from $k[x]/I$ taking one to this class is inverse to the preceding quotient map. This step avoids assuming that the initially chosen reductions are consistent.

Each $M_i$ on the quotient is split semisimple since $t^3-t$ has distinct roots in $k$. Split successively into joint eigenspaces by ordinary linear algebra. Their eigenvalue tuples are exactly all solutions: the equations force one inclusion, and evaluation at each solution is a nonzero joint eigenfunctional, forcing the other. The number of solutions is at most $\dim P$. The entire procedure takes $n^{O(D)}$ time in equal formats, or the same bound with $n$ the largest mode dimension.

## From spanning sets to ordinary graphs

Use the recovered solution sets as three vertex colors, and color each ordered triple by its value under $T$. Any linear transporter induces a color-preserving isomorphism. Conversely any such isomorphism extends uniquely to a linear transporter. Indeed every relation among vectors of the first set remains a relation among their images after pairing with all pairs from the other two sets, since the colors are preserved. Spanning and conciseness on the target imply the image relation itself is zero. The inverse and the other modes work identically. Multilinearity now gives equality on the entire spaces.

A triple vertex of the corresponding value color, adjacent to its three arguments, encodes this as colored graph isomorphism. Vertex colors can be removed using different numbers of private leaves greater than the graph order. To count and recover characters use the original colored vertices only. Prescribed vertex images are enforced by matching individual colors. One obtains a transporter by successively retaining feasible pins, and generators of the source permutation group by fixing each prefix in turn and obtaining a representative for every feasible image of the next point. The point stabilizer chain proves generation and gives the group order by multiplying orbit lengths. Read the matrices from any bases in the spanning sets. The determinants of the generators give a subgroup of the three sign bits. Translate by the transporter signs to obtain the full image. Each nonempty fiber has size the source group order divided by the subgroup order. All costs, including the number and size of ordinary graph queries, are polynomial for fixed $D$.

## A family with three large absolutely simple tuples

Take an odd prime $n\ge7$, with indices modulo $n$, and put
$$
T=\sum_i x_i y_i z_i+\sum_i x_i y_{i+1}z_{i+3}.
$$
For any label mode, the contraction with labels $t_i$ consists of a diagonal entry $t_i$ at $(i,i)$ and an entry $t_i$ at $(i+a,i+b)$, for two distinct nonzero residues $a,b$. Their sum is nonzero because none of $0,1,3$ is the midpoint of the other two modulo $n$. Its support graph before specialization is a single bipartite cycle because $b-a$ generates the indices. Thus its determinant is $2\prod_i t_i$, since both perfect matchings contribute with positive sign. This also proves conciseness.

For $i\ne j$ both edges labeled $i$ together with some edge labeled $j$ form a matching of size three. In fact the diagonal edge of $j$ is disjoint unless $j-i\in\{a,b\}$, and the other edge is disjoint unless $j-i\in\{-a,-b\}$. The two exceptional sets are disjoint. Hence the matching gives a minor equal up to sign to $t_i^2t_j$, since a proper subgraph of the cycle has no competing perfect matching. Multiplying by $t_i$ and using the field equations gives $t_i t_j$ in the degree-four relation span. Products of three distinct labels are also minors by taking their diagonal edges, so every mixed monomial of degree four is divisible by a cubic minor. Pure fourth powers reduce by the field equations. Thus the test with $r=2,D=4$ succeeds, and the solutions are zero and the nonzero coordinate-axis vectors.

In every mode every nonzero contraction has rank at least two even over an algebraic closure, since the two edges of any nonzero label give a unique matching on their two rows and columns.

To see absolute simplicity, work over the algebraic closure. For every nonzero proper column space $P$, the span $Y$ of all $B(t)P$ has dimension at least $\dim P$ by invertibility at all ones. Suppose equality holds. In adapted bases the determinant factors into determinants on $P\to Y$ and on the quotients. Unique factorization shows the first determinant is a scalar times $\prod_{i\in I}t_i$ with $|I|=\dim P$. For every $i\in I$, set $t_i=0$ and keep all other labels nonzero. The kernel then intersects $P$ nontrivially.

Write $d=b-a$. Row $j$ of the kernel equations is
$$
t_j v_j+t_{j-a}v_{j+d}=0.
$$
Row $i$ forces $v_{i+d}=0$. The free interval starts at $i+a+d=i+b$ and ends at $i$ inclusive. Row $i+a$ forces $v_{i+a}=0$, and all remaining rows propagate by nonzero ratios. The kernel is consequently one-dimensional, supported exactly on the interval from $i+b$ to $i$. Its first and last indices are distinct.

As the nonzero labels vary, the kernel lines span this whole coordinate interval. Normalize the first coordinate to one. The successive coordinates are Laurent monomials up to sign, with ratios $-t_j/t_{j-a}$. Two distinct coordinates cannot give the same monomial because the intervening nonempty proper set of row indices would then be invariant under translation by $a$, impossible for prime $n$. Distinct Laurent monomials are independent as functions on the torus over the infinite algebraic closure. Thus $P$ contains the coordinate vectors at $i$ and $i+b$ for every $i\in I$. But $|I\cup(I+b)|>|I|$ for a proper nonempty set, a contradiction.

Hence every proper nonzero column subspace expands strictly in every contraction tuple, even geometrically. The slope-one tuple has no proper tight subobject. All three coefficient dimensions equal $n$. Recovery by bounded-degree determinantal equations therefore crosses the large simple jumps on which a rule using only small simple factors cannot start.
