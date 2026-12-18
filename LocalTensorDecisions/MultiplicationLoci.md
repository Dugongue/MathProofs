# Recovering orientation from small sets defined by multiplication

*Research note with an informal proof*

Let $k=\mathbb F_q$ be fixed. For a commutative local unital algebra $A$ of residue field $k$ and radical $J$ with $J^3=0$, write $U=J/J^2$, $W=J^2$. Products give a symmetric bilinear map $\beta:U\times U\to W$ whose values span $W$. Changes to lifts of $U$ by vectors of $W$ are free and have determinant one. An algebra comparison is therefore a pair $(F,G)$ satisfying
$$
 G\beta(x,y)=\beta'(Fx,Fy)
$$
together with a free shear. In adapted bases its determinant is $\det F\det G$. For arbitrary bases multiply by the determinant of the target adapted frame divided by that of the source. The radical can be computed by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18) on a regular representation.

**Result.** A polynomial-time test of the multiplication table gives a sufficient condition for recovering the entire determinant set by polynomially many ordinary TI decision queries. It works in arbitrary bases. One can also find witnesses and exact counts. The accepted class includes graph-isomorphism-hard examples over every fixed odd field. The condition can fail on the universal construction of [One local algebra and one constrained mode suffice](LocalOrientation.md).

## 1. Extracting vectors without searching the ambient space

Use either of these intrinsic sets of vectors in $U$:
$$
 \{v\mid \beta(v,v)=0\},\qquad
 \{v\mid \operatorname{rank}\beta(v,-)\le b\}
$$
for a fixed nonnegative integer $b$. One may use several fixed choices. Take the coordinate polynomials of the first equation or all minors of size $b+1$ of the second matrix, together with $x_i^q-x_i$ for all coordinates. Their spans by type are preserved under invertible changes of variables and output bases, by multilinearity of minors and the Frobenius identity over $k$.

Here is an elementary bounded-degree certificate that the entire set can be listed. Fix a constant $D$ at least the degrees of all equations and at least two. Write $P_j$ for polynomials of total degree at most $j$. In $P_D$ form the span $I$ of the given equations. Repeatedly add all $x_i f$ for $f\in I\cap P_{D-1}$, until stable. Every operation is linear algebra, with at most $\dim P_D$ strict increases. The procedure commutes with changes of basis because the coordinate functions span the space of linear forms. All resulting polynomials vanish on every solution.

Accept this set for enumeration if
$$
 P_D=I+P_{D-2}.
$$
Put $B=P_D/I$ as a vector space. Each class has a representative of degree at most $D-2$. Define multiplication operators $M_i$ by multiplying these representatives by $x_i$ and taking classes. They are well defined by stability, and the same rule works on representatives of degree at most $D-1$. Thus $M_iM_j$ on a low representative really gives the class of multiplication by $x_ix_j$. The operators commute.

For any monomial of degree at most $D$, successive multiplication starting at $[1]$ gives its class. Hence $[1]$ is cyclic. Every input equation applied to the operators kills $[1]$ and therefore all of $B$. In particular $M_i^q=M_i$. The operators are simultaneously diagonalizable over $k$, since $t^q-t$ has simple roots there. Split successively by eigenspaces, scanning the fixed field. There are at most $\dim B$ nonzero simultaneous eigenspaces. Their eigenvalue tuples satisfy the equations. Conversely evaluation at any actual solution is a nonzero joint eigenfunctional, so its tuple occurs. This proves exact enumeration, including the case $B=0$ of no solutions. The argument uses a certificate for this input and makes no assertion that a uniformly bounded degree always suffices.

## 2. From a list to ordinary decision queries

Take the union of the successfully listed sets, keeping their types. Let $P\subseteq U$ be their linear span. Accept if
$$
 \dim U-\dim P\le c\log_q N
$$
for fixed $c$ and explicit input length $N$. The same tests apply on the target. Different success patterns, dimensions or cardinalities reject comparison since they are invariant.

Choose a basis of $P$ from the listed vectors. Fix its images successively, testing each target vector of the appropriate type for extension to a comparison. Feasibility always tests the full original multiplication. It is unnecessary to encode the lists in the query: a genuine comparison must take each of their vectors to the corresponding target set.

For the remaining basis vectors of $U$, first guess images modulo the matched $P$ by enumeration of at most $q^{\dim U-\dim P}$ possibilities per vector. Then fix a lift one scalar at a time. For a partial choice use the target quotient by the span of the remaining undetermined basis directions in $P$ and the source quotient by the inverse image under the already fixed restriction. Mark corresponding classes in these quotients. Once $F$ is determined, $G$ is forced by the products, and any choice of shear is allowed.

For explicit query size, named inclusions, quotients, vector marks and the bilinear product are a system of tensors of order at most three. Pack any polynomial list into constant length before applying [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135#page=14). Take one direct sum of the named spaces and a private copy for each tensor slot. Mark its summands by the projection action of the coordinate algebra $k^s$, including multiplication and the shift on consecutive coordinate idempotents ending in zero. This fixes every idempotent. One endomorphism with identity blocks from each original to its slot copies forces equality of their maps. Sum the slot tensors separately by arity and variance. Distinct slots separate the summands. The resulting constant-length system has polynomial total dimension and compiles to one ordinary TI pair per extension query.

For counts, multiply numbers of feasible images along one path. Nonempty branches are equicardinal by composition, including the lift steps since the paired quotient subspaces are already matched. Multiply by $q^{\dim U\dim W}$ for the shears. Save a complete comparison for each alternative at each step of this single path, completing it without further branching. Comparing these to the main witness supplies transversals in the stabilizer chain on the source. Their determinants generate the entire determinant image because the terminal shear group has determinant one. Compute the resulting subgroup of $k^\times$ and translate by the witness determinant. All nonempty fibers have equal size. Recording products of the transversals gives witnesses. This algorithm needs no oracle that returns a map.

The same construction can be repeated on a quotient after fixing a layer. In detail, given an invariant subspace $P$ already matched, multiplication descends to $(U/P)^2\to W/\beta(P,U)$, where the denominator denotes a span. Repeat §1 there and take the inverse image of the span obtained, stopping on zero progress. Each strict increase costs polynomial time and there are at most $\dim U$ of them. Recover maps from the bottom up by the same quotient and lift tests. It is enough for just the terminal unfilled quotient to satisfy the logarithmic bound. Retain the original product in every comparison query.

## 3. Examples containing graph isomorphism

For an odd field and a triangle-free simple graph with minimum degree at least two, use a basis $e_i$ of $U$ indexed by vertices and a basis of $W$ indexed by unordered nonedges. Set $e_i^2=0$, products of neighbors zero, and products of distinct nonneighbors equal to the corresponding basis vector. Adjoin the unit as above.

The square-zero vectors are exactly the vectors supported on cliques, since every nonedge equation is $2x_i x_j=0$. They span $U$. At $D=2(q-1)+2$ the certificate succeeds. Every monomial containing a nonedge vanishes modulo $I$. The others involve at most two variables and reduce by the field equations to degree at most $2(q-1)$ without increasing degree.

The maximal linear spaces of square-zero vectors are exactly the coordinate planes of edges. Indeed if two nonadjacent coordinates each occur somewhere on a subspace, their two kernels cannot cover it, so some vector has both nonzero. The nonzero intersections of distinct maximal planes are exactly the vertex lines by the minimum degree assumption. Thus every comparison induces a graph bijection, and graph bijections extend by permuting the two bases.

To get determinant-one hardness as well, start from nonempty graphs of equal order and edge count, handling empty and unequal cases directly. Join each to a triangle of three new universal vertices. Subdivide every edge once. Original joined vertices have degree at least three and subdivision vertices degree two, so one recovers the joined graph and then removes any three universal vertices, which are interchangeable. This connected bipartite component has minimum degree two. Add a disjoint four-cycle and, if necessary, a disjoint five-cycle to make the total order $n$ even. The components are distinguished since the large component has vertices of degree at least three. Swapping opposite vertices of the four-cycle has sign $-1$ on $U$ and sign $(-1)^{n-4}$ on $W$, by counting their common nonneighbors outside that cycle. Its algebra determinant is $-1$. Thus a graph bijection, whose lift has determinant $1$ or $-1$, can always be corrected to determinant one. This proves the hardness claim on the accepted class.

## 4. How the universal examples resist this test

In the local construction of the linked note, the rank locus at $b=\max_t d_t$ consists exactly of the union of the auxiliary $C_t$ spaces. It can actually be recovered by the certificate, even in hidden bases. In model coordinates, for each coordinate $x$ outside their sum the minor equations include $x^{b+1}$ up to sign. For a $D_t$ coordinate restrict to $b+1$ columns from $C_t$ and the corresponding product rows. For a core coordinate take columns from the corresponding two or more $D_t$ blocks and the matching product rows. Multiply to a power $1+j(q-1)\ge b+1$ and reduce by $x^q=x$ to obtain $x\in I$. Choosing constant $D$ at least this exponent and at least $(q-1)\sum_t h_t+2$ leaves only a bounded number of variables with exponents below $q$. The test therefore finds the auxiliary spaces. In fact their individual nonzero vectors are distinguished by their ranks.

This first extraction says nothing about the remaining core. For a concrete failure of the square-zero and fixed-rank portfolio, take odd characteristic and the core product $X\times Y\to X\otimes Y$ with $\dim X=\dim Y=l>b$ growing. All of $X$ individually squares to zero, so there are at least $q^l$ solutions, too many for any fixed degree certificate at polynomial input size. After the auxiliary $C_t$ spaces are factored out, all vectors in the $D_t$ directions have rank at least $l$ for a nonempty core attachment. Extra indices with $L_t=0$ can still be removed. Every vector with a nonzero core component has rank at least $l$ by the core product alone. Once the empty attachments are gone no further nonzero rank-$\le b$ vector remains, and the square-zero set still contains $X$. Thus this portfolio can stop with an unbounded quotient. This example diagnoses the test, not the intrinsic complexity of that particular core.


