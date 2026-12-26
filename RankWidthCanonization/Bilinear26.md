# Canonical forms for systems of bilinear maps with independent changes of basis

We use the vertex-colored graph canonization bound of [Theorem 4](README.md). The resulting algorithm inherits the hypotheses of that theorem. The rank-width reduction below is independent of the canonization algorithm.

## The equivalence relation

Use a fixed coordinatization of a finite field $F=\mathbb F_q$. Let $I$ be a finite set of sites, each with a finite-dimensional space $V_i$ over $F$ and optionally a fixed color. In a common ordered list of channels $c$, give bilinear maps
$$
     B^c_{ij}:V_i\times V_j\longrightarrow F\qquad(i\ne j).
$$
Missing blocks are zero. There are no diagonal blocks. The input describes the spaces with explicit bases. In particular the sum of their dimensions is at most the explicit input size $N$. Keep the channel list as part of the data, including all-zero channels.

An equivalence consists of a color-preserving bijection $\pi$ on sites and linear isomorphisms $T_i:V_i\to V'_{\pi(i)}$ satisfying
$$
    B'{}^c_{\pi(i)\pi(j)}(T_i x,T_j y)=B^c_{ij}(x,y)
$$
for all distinct sites, all channels and all arguments. The same $T_i$ acts in both argument positions across all channels. Channel indices and field elements are fixed.

For disjoint sets of sites $X,Y$, let $M^c[X,Y]$ be the rectangular block matrix of the forms on the two corresponding direct sums. Define
$$
 \lambda(X)=\sum_c\big(\operatorname{rank}_F M^c[X,\bar X]
                      +\operatorname{rank}_F M^c[\bar X,X]\big).
$$
Let $r$ be the minimum, over subcubic trees with leaf set $I$, of the maximum of $\lambda$ on their edge cuts. Set $r=0$ for at most one site. This is invariant because each rectangular matrix changes by invertible multipliers and reorderings.

**Theorem.** Conditional on Theorem 4, canonical representatives, maps to them and generators of the full automorphism group can be obtained in deterministic time $f(q,r)N^{O(1)}$. No tree is required. The number of sites, their dimensions and the number of channels are unrestricted. For a pair of equivalent inputs one can also recover the entire equivalence coset. In particular, for a fixed finite field the only parameter is $r$.

We give two bounds for the graph used in the proof. Put
$$
    L(t)=1+q^r+4q^{2r}+3q^{r+1}+rtq^r.
$$
For general $q$ its binary rank-width is at most
$$
          \max\{L(q-1),\ r(q-1)q^r\}.
$$
For $q=2^a$ one may instead use a graph of binary rank-width at most
$$
          \max\{L(a),\ a^2r\}.
$$
The second term in each maximum bounds all cuts of the witnessing tree between whole sites. The first handles cuts through one site.

## Removing invisible directions

Let $R_i$ consist of all vectors annihilating every incident form in the corresponding argument, including both incoming and outgoing occurrences. This definition is intrinsic. The codimension of the intersection of kernels of linear maps is at most the sum of their ranks. Applying this to the maps from $V_i$ to the duals of the other direct sums, one map per channel and direction, gives
$$
       \dim U_i\le \lambda(\{i\})\le r,\qquad U_i=V_i/R_i .
$$
The last inequality uses the leaf edge. For an isolated single site the quotient is zero. Call a channel-direction pair active at $i$ if its incident rectangular matrix is nonzero. The same inequality bounds the number of active pairs at $i$ by $r$, since each contributes at least one to the sum.

All forms descend to the quotients with every cut rank preserved. In bases adapted to the radicals we simply delete zero rows and columns. Keep $\dim V_i$ as part of the site color. Every original equivalence induces one of the quotient systems. Conversely, the original dimensions and quotient dimensions determine the radical dimensions. Choose splittings and bases in the radicals, lift a quotient equivalence between the chosen complements and send each radical basis to its counterpart. This gives an equivalence, as all terms involving a radical vector vanish.

## Encoding the quotient

Construct a simple undirected vertex-colored graph. Use disjoint color types for all the roles described below. A site has a hub of its site color, and every other vertex made for that site is adjacent to its hub. Thus sites are recognizable even when there are edges between them.

* Give each vector of $U_i$ a point vertex. For each ordered pair $(x,y)$ make a center and three distinct role vertices, each joined to the center and to the corresponding point among $x,y,x+y$. The roles are separately colored, so repeated points cause no ambiguity.
* For each $\alpha\in F$ and point $x$, encode $(x,\alpha x)$ with a center colored by $\alpha$ and two role vertices as above. These operations force the point bijections to be linear. Conversely every invertible linear map extends uniquely on these gadgets once the destination site is specified.
* In the general construction let the tests be the indicators of the $q-1$ nonzero field values. In characteristic two one may instead take the $a$ coordinate bits of a fixed binary basis of $F$. In either case the list of test answers distinguishes all values including zero, where all answers vanish. For every active channel-direction pair make one copy of every point for each test. Color the copy by channel, direction and test, and join it to its original point.
* Across distinct sites $i,j$, join the outgoing copy of $x$ to the incoming copy of $y$ for the same channel and test exactly when the test accepts the quotient value of $B^c_{ij}(x,y)$. These are the only intersite edges.

A missing direction at either endpoint forces that entire block to be zero. The active directions themselves are recognizable from the copies, and are preserved by every equivalence. Thus a graph isomorphism gives precisely a quotient equivalence, and each quotient equivalence extends uniquely to a graph isomorphism. With $t$ tests the number of vertices in each site is at most $L(t)$ by the dimension and activity bounds. The construction uses the actual quotient dimensions and activity lists, so it does not require knowledge of $r$.

## Binary cut ranks

Take any edge cut of a width-$r$ tree of sites. For a given channel and direction let the corresponding field matrix have rank $h$. Factor it as $P Q$ through $F^h$. Evaluating on all pairs of vector points means taking rows $x^{\mathsf T}P$ and columns $Qy$, extending each vector by zero off its site. For the reverse direction transpose the block. Restricting to active copies only deletes rows and columns.

For a single indicator test the resulting binary matrix has at most $q^h$ distinct rows, since a row depends only on $x^{\mathsf T}P$. Rank-zero blocks contribute nothing. At most $r$ channel-direction pairs across this cut have positive rank and each has $h\le r$. Summing the binary ranks over tests and pairs gives $r(q-1)q^r$.

When $q=2^a$, each bit of the dot product of two vectors of $F^h$ is a binary bilinear form on spaces of dimension $ah$ over $\mathbb F_2$. Its evaluation matrix has binary rank at most $ah$. Summing over the $a$ bits and using $\sum h\le r$ gives $a^2 r$.

Replace every site leaf by a rooted binary tree on its graph vertices, attaching its root along the old leaf edge. Cuts inside such a tree have one side containing at most $L(t)$ vertices. All other cuts were handled above. A single site can use any subcubic tree on its vertices, and the empty system is immediate. This proves both width bounds.

## Canonical bases and the full group

Apply Theorem 4 to the colored graph. Order the sites by the hub numbers in the canonical graph. Within each, scan its point vertices in canonical order, retaining the first point outside the span of those already retained until a basis is obtained. Linear dependence is intrinsic to the encoded operations. Hence the resulting quotient bases and evaluations in these bases are determined by the canonical graph. Append the prescribed number of radical coordinates to each basis and extend all forms by zero. Together with the site colors, dimensions and channel list these data are a canonical representative. Lifting the selected basis vectors and adjoining arbitrary radical bases in the input yields a map to this representative. This construction is complete since the representative is equivalent to the original system.

For clarity, graph automorphism generators can be recovered even from a canonical-form procedure alone. Successively mark earlier points with distinct fresh colors. At each step test each possible image of the next vertex by comparing the two graphs with that vertex and its proposed image given a matching new mark, retaining all earlier marks. Equality gives an automorphism by composing the corresponding canonical labelings. If only forms are supplied, extend a successful partial matching one vertex at a time by the same tests. The resulting orbit transversals along a point stabilizer chain generate the full group. These operations take polynomially many calls and the marks leave the cut ranks unchanged.

Restrict the graph generators to sites and points to get quotient generators. Lift each by the chosen splittings. The kernel of the projection from original automorphisms to quotient automorphisms fixes every site. In coordinates $V_i=U_i\oplus R_i$ it is the direct product of the groups
$$
       (u,z)\longmapsto (u,C_i u+D_i z),\qquad
       C_i\in\operatorname{Hom}_F(U_i,R_i),\quad D_i\in\operatorname{GL}(R_i).
$$
Indeed these are exactly the invertible maps inducing the identity on each quotient. Use elementary shears for an additive basis of the homomorphism space, and elementary row additions, swaps and nonzero scalings on each radical. They generate by addition and Gaussian elimination. Together with the lifts they generate the full group by surjectivity. Composing two maps to a common representative gives a single equivalence, whose right translates by the source automorphism group give all equivalences.

The graph has at most $|I|L(t)$ vertices. Its construction, ordinary linear algebra, the group lifts and the canonical extraction have polynomial cost in the expanded descriptions and field size. The width bounds and Theorem 4 therefore give the claimed parameter dependence.
