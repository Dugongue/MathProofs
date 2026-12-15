# Counting with three prescribed determinants

Let $E,F$ be simple bipartite graphs on the same ordered sides of positive
sizes $m,n$, with equally many edges. Order edges lexicographically.
Use the tensor

$$
T_E=\sum_{(i,j)\in E} e_i\otimes e_j\otimes e_{(i,j)}.
$$

The question is how many triples $(A,B,C)$ over $\mathbb F_q$ carry
$T_E$ to $T_F$ with respective determinants $(a,b,c)$, all nonzero.
Putting $a=b=c=1$ counts special-linear transporters.
The empty edge space has determinant one.

## A degree gcd and a single sign

Write $h=q-1$. Use $d_i,e_j$ for the left and right degrees of $E$.
Pick one degree $d$ on the left and one degree $e$ on the right. Set

$$
g=\gcd\bigl(h,\ (d_i-d)_i,\ (e_j-e)_j\bigr),\qquad z=a^d b^e c.
$$

For a side-preserving graph isomorphism $\pi=(\sigma,\tau)$, let
$\rho$ be the induced bijection of ordered edge lists. Define

$$
\delta(\pi)=\operatorname{sgn}(\rho)
  \operatorname{sgn}(\sigma)^d\operatorname{sgn}(\tau)^e.
$$

Let $M$ count the labeled graph isomorphisms passing the field test

$$
(\delta(\pi)z)^{h/g}=1.
$$

On each side $S$ group vertices into twin classes $X$ by equality of
open neighborhoods. Define

$$
t_S=\prod_X |X|!,\qquad
u_S=q^{\#\{(i,k)\in S^2:N(i)\subsetneq N(k)\}}
     \prod_X\prod_{r=0}^{|X|-1}(q^{|X|}-q^r).
$$

**Theorem.** The requested number is

$$
\boxed{\displaystyle
  \frac{M}{t_L t_R}\,\frac{u_L u_R\,g}{h^3}.}
$$

When $g=1$, all $h^3$ triples occur equally often if the graphs are
isomorphic. In general, zero, half or all of the graph isomorphisms
pass the test. For a matching on $s\ge 2$ vertices per side, $d=e=1$
and $g=h$. For the matching mapped to itself the two vertex
permutations agree, and the edge sign is their common sign.
In odd characteristic exactly half of the graph automorphisms contribute
to the special-linear count, which is $s!h^{2s-2}/2$.

### Proof

Write $W_E$ for the span of edge units. The map $X\mapsto AXB^\top$
must send $W_E$ onto $W_F$. If $D$ is its matrix in the edge bases,
then $DC^\top=I$, so $C$ is forced.

Here is a direct derivation of the decomposition needed for the count.
Choose nonzero permutation terms of $\det A$ and $\det B$ with
permutations $\sigma,\tau$. Each edge unit maps to an outer product
whose support lies in $F$, so $(\sigma,\tau)$ sends every edge into $F$.
Equal edge counts make this an isomorphism. After undoing it, write
$A=P_\sigma U$ and $B=P_\tau V$. Both residual matrices have nonzero
diagonals. For $U_{ki}\ne0$ the edge at $(i,j)$ forces $(k,j)$ through
the diagonal of $V$. Thus $N(i)\subseteq N(k)$, and similarly for $V$.
Conversely every invertible pair with these support conditions preserves
the span, since each coordinate replacement preserves edges.

Ordering twin classes by increasing degree makes these support groups
block triangular, with arbitrary invertible diagonal blocks. They have
orders $u_L,u_R$. Every nonzero permutation term of a supported
invertible matrix acts inside twin classes, since neighborhood inclusions
around a cycle must all be equalities. Consequently two isomorphisms
give the same set of pairs precisely when they differ by within-class
permutations on the source. Other sets are disjoint. Each set therefore
has $t_L t_R$ labels. This describes the entire set even though an
individual residual matrix in it may have zeros on its diagonal.

Write $x_X$ for the determinant on a left class $X$ and $y_Y$ for
that on a right class $Y$. Let $d_X,e_Y$ denote degrees per vertex.
The map $U\otimes I$ acts separately on each column of the edge space.
Each such column contains whole left classes, so its determinant is a
product of the corresponding $x_X$. Similarly use rows for $I\otimes V$.
Consequently

$$
\det A=\operatorname{sgn}(\sigma)\prod_X x_X,\quad
\det B=\operatorname{sgn}(\tau)\prod_Y y_Y,\quad
\det D=\operatorname{sgn}(\rho)\prod_X x_X^{d_X}\prod_Y y_Y^{e_Y}.
$$

All diagonal determinants are independent and uniform for a uniform
pair in the chosen set. Indeed each determinant map is onto, by scaling
one coordinate, and every fiber has the same size. Prescribing the
first two products costs a factor $h^2$. Eliminate one variable of
degree $d$ and one of degree $e$ using those products. The remaining
variables are still independent and uniform. The third condition is

$$
\prod_{X} x_X^{d_X-d}\prod_{Y} y_Y^{e_Y-e}
   =(\delta(\pi)z)^{-1}.
$$

Its left side is uniform on the subgroup of $g$-th powers, of order
$h/g$, by cyclicity of the multiplicative group. Thus either no pair
works or exactly a fraction $g/h$ of the remaining pairs do. This
proves the formula and the invariance of the test under changing a
representative. No discrete logarithms are required.

If a graph isomorphism exists, all are obtained from one by composition
with source automorphisms. Signs multiply, so $\delta$ on the automorphism
group is a homomorphism to $\{1,-1\}$. Either its value is constant or
the two signs occur equally often. In characteristic two they agree in
the field. This proves the trichotomy.

## Decision and counting with a graph isomorphism oracle

For explicit graphs, a decision oracle for ordinary graph isomorphism
suffices for the formula with polynomially many calls. Colors for sides
and fixed vertices can be enforced by attaching $(N+1)k$ private leaves
to each original vertex of color $k\ge1$, on graphs with $N$ vertices.
Original degrees then recover colors and distinguish originals from
leaves. A partial map can be tested for extension by assigning corresponding
unique colors. Fixing one image at a time therefore finds one isomorphism.

For the source automorphism group, fix a sequence of vertices successively.
At each step test every possible image of the next vertex under the
current pointwise stabilizer. Find one representative for each attainable
image by the same extension procedure. Their number is the index of the
next stabilizer. Multiplying these indices gives the group order. The
representatives from all steps generate the group since one can cancel
the current image and recurse. Testing their signs determines whether
both signs occur. This computes $M$ without listing all maps. Field
operations and integer powers in the formula have polynomial cost in
the graph size and $\log q$ given efficient field arithmetic.

Conversely, for two simple graphs with equal vertex and edge counts,
adjoin a disjoint single edge to each, form the vertex versus edge
incidence bipartite graphs, then adjoin an isolated bipartite edge to
each. The unique degree-one vertex on the right identifies the last
addition. The remaining right neighborhoods recover the augmented
simple graph. Cancel one single-edge component by uniqueness of the
multiset of components. Thus bipartite isomorphism is equivalent to the
initial question. The right degrees include both one and two, forcing
$g=1$. Hence **even with any fixed prescribed triple**, positivity of
the count on these tensors decides graph isomorphism. Unequal sizes
can be rejected directly. This equivalence concerns the edge family.

For rebased inputs $P\cdot T_E$ and $Q\cdot T_F$, where $P,Q$ are
known triples, the map $H\mapsto Q^{-1}HP$ is a bijection of transporters
to the coordinate problem. Multiply the requested triple componentwise
by $\det(P)/\det(Q)$ before applying the formula.

## Finite constraint implementation

The accompanying **charges.py** uses the finite constraint solver and
certificate verifier in **graphs.py** from EngineArithmetic.
Put that module on the Python import path and run **python charges.py**.
The function **count(p, m, n, E, F, abc=(1, 1, 1))** uses prime fields,
zero-based edge pairs and lexicographic edge coordinates. The program
checks primality by trial division and may take exponential time for the
constraint calculation. The oracle argument above is separate.

An image variable for each vertex ranges over target vertices of equal
degree on its side. Pair constraints impose injectivity and incidence.
If exactly one sign works, the program adds running parity bits.
For a left pair $i<k$ the inversion indicator has weight $d_i d_k+d$.
For a right pair $j<l$ it has weight $|N(j)\cap N(l)|+e$.
Indeed lexicographic edge inversions between distinct rows are decided
by their row images, while inversions inside one row compare two column
images. The added constants account for the two vertex signs. Every
assignment has a unique sequence of parity bits, preserving multiplicity.
All costs vanish, so the verified optimum multiplicity counts all eligible
maps.

Direct matrix enumeration checks all equally sized pairs of edge sets
on two vertices per side over fields of orders two and three, plus a
fixed matching source against every two-edge target over the field of
order five. For each invertible matrix pair the union of the image
supports identifies the target whenever its size equals the number of
edges. Independence then forces equality of spaces. The determinant
of the restricted map gives the third determinant by inversion. The
resulting histograms give 1,014 comparisons across prescribed triples.
A three-edge matching over the field of order three gives a further
check with 48 special-linear transporters.

