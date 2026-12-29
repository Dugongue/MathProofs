# Thin supports and subexponential auxiliary dimensions

For a matrix over any field $K$ the support is the bipartite graph of nonzero entries. Call the support **thin** if distinct rows have distinct sets of nonzero positions, and likewise for columns. We assume positive sizes and no zero row or column. Set
$$
T(M)=\sum_{i,j} M_{ij}e_i\otimes e_i\otimes f_j\otimes f_j .
$$
Equivalence of tensors allows arbitrary independent invertible maps on the four labelled legs. Products $\boxtimes$ group corresponding legs. Monomial equivalence of matrices allows permutations and nonzero scalings on rows and on columns.

**Theorem.** Let $M$ have thin support and $N$ have arbitrary support subject to the standing assumptions. Along an unbounded sequence of positive integers $n$ suppose there are nonzero four-leg tensors $C_n,D_n$ with each leg of dimension $\exp(o(n))$ and
$$
 T(M)^{\boxtimes n}\boxtimes C_n
 \simeq T(N)^{\boxtimes n}\boxtimes D_n.
$$
Then $M,N$ are monomially equivalent.

In particular, equivalence at any single positive equal power with the same nonzero catalyst suffices. The equivalence can be applied repeatedly to consecutive groups of that many copies with the same catalyst. Conversely monomial equivalence implements the tensor comparison at every equal power with every common catalyst.

We also prove unique Kronecker factorization up to permutations and monomial equivalences for connected thin matrices. The support need not have a full row or column. For example alternating cycles of length at least six are allowed, with arbitrary nonzero weights on the edges. There is no assumption on roots of unity.

## 1. Graphs on the two sets of vertices

For a bipartite graph without isolated vertices identify all vertices on each side having the same neighborhood. Call the resulting thin graph its quotient. Every edge there represents a full rectangle before identification. The product used here pairs rows with rows and columns with columns, with edges required in both factors. Neighborhoods multiply as sets, so quotients commute with products. Products of connected graphs in this convention are connected. Two rows can be joined through shared columns by moving in one coordinate at a time. All columns have a neighbor.

For a thin graph define on rows
$$
 w(u,v)=\frac{|N(u)\cap N(v)|}{\sqrt{|N(u)|\,|N(v)|}}.
$$
This weight is one on the diagonal and strictly less than one elsewhere. Put an edge between distinct rows with positive weight precisely when there is no third row $z$ with
$$
 w(u,z)w(z,v)\ge w(u,v).
$$
Define a graph on columns the same way. When the bipartite graph is connected, both graphs are connected. A deleted positive pair has a replacement by two pairs of strictly larger weight, so induction over the finitely many positive weights proves this assertion.

Each of these graphs takes bipartite products to **Cartesian** products. Weights multiply. A pair changing at least two coordinates with positive weight admits a third row by changing only the first varying coordinate, giving equality in the displayed inequality. For a pair changing just one coordinate, a witness in that coordinate lifts. Conversely a witness projects to a witness there, since the other factors are at most one. If it projected to an endpoint, the other factors would cause strict loss. This proves the claim.

A subset of vertices in a connected graph is convex here if it contains all shortest paths between its vertices. In a Cartesian product, a coordinate slice through a base vertex, obtained by varying one coordinate only, is convex. Moreover every nonempty convex subset is the product of its projections. Indeed distances add, and the points obtained by taking any coordinates from one endpoint and the rest from the other lie on shortest paths. Iterate this observation.

We use one more elementary fact. Suppose the same connected graph has two Cartesian presentations, called source and target, with a common base vertex. A source coordinate slice varies in a target coordinate precisely when the target coordinate slice varies in that source coordinate. If the projection varies, take a shortest path from the base to a point in the source slice with changed target coordinate, following a shortest path in that target coordinate first. Convexity puts the first edge in both slices. The converse follows by reversing the roles.

## 2. Scalar factors and intrinsic blocks

From [the paired algebra construction](AnchoredColumns.md), after restricting a tensor to its minimal leg spaces there is an intrinsic bipartite graph with a tensor at each edge. To recall the construction, on a pair of legs $A,B$ take the image $V$ of contractions on the other two legs. The primitive central idempotents in
$$
 \{(P,Q)\in\operatorname{End}(A)\times\operatorname{End}(B)^{\rm op}:
 (P\otimes1)v=(1\otimes Q)v\ \text{for all }v\in V\}
$$
split both legs into matched spaces. Both projections are faithful by minimality. The displayed equality forces mismatched projections to vanish. Do this on the two pairs independently and put edges at the nonzero projected tensors. There are no isolated vertices. Equivalence acts by graph isomorphisms and invertible leg maps shared at each vertex.

For $T(M)\boxtimes C$ the graph before quotienting is the product of the support on proportionality classes of rows and columns of $M$ with the intrinsic graph of $C$. Indeed normalize proportional labels to agree. On row labels $u,v$ the paired equation is
$$
 M_{vj}(P_{uv}\otimes1)z=M_{uj}(1\otimes Q_{vu})z
$$
for all columns $j$ and all $z$ in the contraction image of $C$. Nonproportional lists force both maps to vanish. Equal lists give a free copy of the paired algebra in each matrix position within that class. Matrix enlargement preserves the center. The column argument is identical.

Consequently the quotient of the intrinsic graph is the product of the support quotient of $M$ with the intrinsic graph quotient of $C$. Pass also to the direct sums of leg spaces in each quotient vertex, retaining the entire projected tensor at each quotient edge. The equivalence transports this data. If $M$ is thin, these edge tensors are exactly
$$
 M_{ij}\,C_{xy}
$$
where $C_{xy}$ is the projected tensor at a quotient edge of $C$. Its ambient row and column spaces are the corresponding direct sums.

In the theorem, let $a(M)$ count the rows of $M$ and $b(M)$ count the rows of its support quotient. The first minimal leg dimension for $T(M)$ is $a(M)$, using the absence of zero rows. Minimal dimensions multiply, by taking flattening images. Likewise the quotient row counts multiply and are bounded for an auxiliary tensor by its first leg dimension. Taking $n$th roots gives $a(M)=a(N)$ and $b(M)=b(N)$, so $N$ has distinct row neighborhoods. The column argument proves that $N$ is thin as well.

We will use the following observation on edge labels. Suppose two matrices $W,Z$ with the same connected support have their entries multiplied by fixed nonzero tensors $E,F$, respectively. Suppose invertible row maps $R_i$ and column maps $H_j$ on the corresponding paired spaces satisfy
$$
 (R_i\otimes H_j)E=(Z_{ij}/W_{ij})F
$$
on all edges. Write $c_{ij}=Z_{ij}/W_{ij}$. Rows $i,i'$ sharing column $j$ give
$$
 (R_i R_{i'}^{-1}\otimes 1)F=(c_{ij}/c_{i'j})F .
$$
Along a path of such rows the operators telescope. Fixing a base row gives scalars $u_i$ independent of the path, since $F\ne0$. Thus $c_{ij}/u_i$ depends only on $j$. This proves monomial equivalence even when cycles have arbitrary length.

## 3. Matching prime factors

Work with connected thin matrices up to monomial equivalence. A prime means a nonunit that cannot be split as a Kronecker product of two nonunits up to this equivalence. The unit is the nonzero one-by-one class. Every factor of a connected thin matrix is connected and thin and has no zero rows or columns, by the product rule for neighborhoods and projection of paths. Prime decompositions therefore exist by descent on the product of the two dimensions.

Consider one matched pair of connected components of the intrinsic graph quotients in the theorem. Each side is a product of connected scalar matrix supports and a connected auxiliary quotient component. Decompose the connected scalar matrices into primes, applying permutations and scalings within that component. This is legitimate because the associated row and column maps, including scalar maps, can be composed with the given equivalence. Denote the source auxiliary component by $X$ and the target one by $Y$. Regard each as one more coordinate, retaining its edge tensors.

Choose a base edge and its image. The row and column isomorphisms respect the Cartesian presentations of Section 1. Say a source coordinate touches a target coordinate if the source row slice through the base row varies in the target row coordinate, or if the corresponding column slice varies in the target column coordinate. Touching is reciprocal by Section 1. A coordinate with $a$ rows and $b$ columns touches at most $\log_2(ab)$ coordinates on the other side. In each of its two slices, the image is a product of projections and every varying projection has at least two points.

**Claim.** A source prime avoiding $Y$ touches exactly one target prime. If that target prime also avoids $X$, the two are monomially equivalent.

Take the source row and column slices of this prime simultaneously, all other coordinates fixed on the base edge. Their images are products of row and column subsets in the target, with the auxiliary coordinate fixed. Hence the source matrix of this prime, multiplied by a fixed nonzero tensor, is carried by shared row and column maps to the Kronecker product of the restricted target matrices, also multiplied by a fixed nonzero tensor. The two fixed tensors absorb the nonzero base entries of constant factors. The permutations of row and column labels match the supports. Section 2 shows that the scalar matrices are monomially equivalent. Every varying target coordinate contributes a nonunit, and the restricted factors have no isolated labels. Primality forces just one varying coordinate. If the target prime also avoids $X$, the same reasoning in reverse shows that its slices vary in the source prime alone. The two row slices then contain each other under the isomorphism, and likewise for columns. This gives the assertion on the whole factors.

With no auxiliary coordinates, the same proof establishes uniqueness of prime decomposition by pairing every source prime with exactly one target prime and conversely.

## 4. Uniform loss and components

Use the finite list of prime classes appearing among all connected components of $M,N$. Write $v(P)$ for the multiplicity vector of a connected scalar matrix $P$ built from this list, and take $L\ge1$ bounding $\log_2(ab)$ for all primes on it. Write $h(X)$ for the logarithm to base two of the product of the two vertex counts in $X$, and similarly for $Y$.

At most $h(Y)$ source primes touch $Y$, and at most $h(X)$ target primes touch $X$. Each of the latter touches at most $L$ source primes. Thus all but at most $h(Y)+Lh(X)$ source primes belong to the matching of the claim. The reverse bound is $h(X)+Lh(Y)$. For the scalar products $P,Q$ on this matched pair of components,
$$
 \|v(P)-v(Q)\|_1\le (1+L)(h(X)+h(Y)).
$$
The bound is $o(n)$ uniformly in the matched pair, by the auxiliary dimension hypothesis. This also handles empty lists of primes.

Finally form the polynomial
$$
 F_M(z)=\sum_{P\ {\rm component\ of}\ M} z^{v(P)}
$$
and similarly $F_N$, with repetitions. Here $z^v$ is the product of the variables raised to their indicated multiplicities. Fix arbitrary strictly positive real values of all the variables. On each matched component the two monomials have ratio between $\exp(-o(n))$ and $\exp(o(n))$ by the uniform bound. Let $c_n,d_n$ be the numbers of connected components of the intrinsic graph quotients of $C_n,D_n$. Both lie between one and $\exp(o(n))$. Every choice of components gives one product component by Section 1. Hence summing over the matching gives
$$
 e^{-o(n)}\le \frac{c_n F_M(z)^n}{d_n F_N(z)^n}\le e^{o(n)} .
$$
Taking $n$th roots gives $F_M(z)=F_N(z)$ throughout the positive orthant, so the polynomials coincide. Their coefficients match the connected components up to monomial equivalence, proving the theorem.

## Context

This informal argument combines the paired block construction with a bounded loss of prime multiplicities. A comparison point for isolating unmatched terms is the anonymous [isobaric uniqueness argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/Proofs/IsobaricUniqueness/Uniqueness.lean). Here the isolation comes from convex slices of two Cartesian graphs. The graph construction and estimates above are self-contained. No automorphic theorem or general unique factorization statement for bipartite graphs is assumed.
