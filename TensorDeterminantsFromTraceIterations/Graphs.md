# Unmarked graph cubes, determinant counts and prime sides

Let $J$ be a nonempty simple undirected graph on $m$ vertices with $e$ edges, minimum degree at least two, and no inclusion between open neighborhoods of distinct vertices, including equality. Put $n=2e+1$ and $b=n-m$. In particular $b\ge2$. Let $W_J$ be the span of the matrix units $E_{ij}$ for the **two** directions of each edge, padded by $b$ inactive coordinates. Use as first slice the identity $I_n$ and as the other $2e$ slices precisely these units. Take the entire orbit under three independent changes of basis. These tensors are concise by linear independence and the invertible slice.

For the determinant conclusions assume also that the two ends of every edge are distinguished over the field by the numbers of walks of some common length $j$ starting there, where $1\le j\le n^2$ may depend on the edge. The assumption is checked below without knowing the graph. The hard family in Section 4 uses just lengths one and two.

## 1. Finding the unmarked splitting

Write $\mathcal L$ for the slice space in unknown bases. We recover the two subspaces corresponding to $W_J$ and $k I_n$ by operations invariant under arbitrary left and right changes. These calculations are uniform in the field, without splitting a large polynomial over a large field.

**The hyperplane.** Regard the two-by-two minors on $\mathcal L$ as quadratic polynomials. Take their common linear annihilator on the dual of the space of homogeneous quadratics, naturally the symmetric tensors inside $\mathcal L\otimes\mathcal L$. Take the span of the images obtained by contracting these tensors on one side. The procedure uses coefficients of polynomials, not their values on a finite point set. In characteristic two a quadratic monomial in two distinct variables pairs with the corresponding single symmetric matrix entry, without doubling.

In displayed coordinates write a slice as $tI+\sum x_{ij}E_{ij}$. Two inactive indices give $t^2$ as a minor. One inactive index together with a row $i$ and column $j$ yields $t x_{ij}$ up to sign. Thus the annihilator is supported in $W_J\otimes W_J$. It contains every $E_{ij}\otimes E_{ij}$ in question since a matrix unit has rank one. The contracted span is exactly $W_J$. The space of minors is preserved under the changes by Cauchy–Binet. Denote the recovered space by $W$.

**Removing the inactive coordinates.** Regard slices as maps from $Z$ to $Y^*$. Set $U=\sum_{M\in W}\operatorname{im}M$ and $K=\bigcap_{M\in W}\ker M$. Use the active rectangular space $W\subseteq\operatorname{Hom}(Z/K,U)$, whose two dimensions are $m$. Every $D\in\mathcal L\setminus W$ induces an isomorphism $K\to Y^*/U$ after projection. Its image $D K$ is a complement to $U$, independent of the choice of $D$. Projecting along that complement defines
$$
 S_D\colon Z/K\longrightarrow U
$$
by applying $D$ and projecting. For $M\in W$ this gives $S_{D+M}=S_D+M$. In displayed frames $S_D$ is simply the active block.

**The identity line.** Compute the left and right idealizers of the active $W$, consisting of maps $P,Q$ with $PW\subseteq W$ and $WQ\subseteq W$, respectively. They are diagonal algebras in the hidden coordinates. Indeed a nonzero off-diagonal entry in the left idealizer would imply neighborhood inclusion by testing all matrix units in that row. The right argument is identical, and diagonal matrices always work.

On the active rectangular space take the algebra spanned by operators $X\mapsto PXQ$ from those idealizers. It is the full diagonal algebra on all matrix positions in the hidden frames. Compute its subspace annihilating $W$, and sum the images of that subspace on the full rectangle. In hidden frames this sum is exactly the complement supported on nonedges, including the diagonal. Consequently there is a unique $M\in W$ for which $S_D+M$ is in this complement. The span of $D+M$ is exactly the identity line in the original slice space. Its preimage and that of $W$ are the intrinsic $L,R$ of the [trace theorem](README.md). All spaces computed above have polynomial size.

## 2. The alternating forms are walk differences

Use the identity slice and directed units as the working frame. The trace dual of $E_{ij}$ in $W_J$ is $E_{ji}$. Thus $Q$ from the trace theorem is nondegenerate even when the characteristic divides $n$. The map on matrices
$$
 C\longmapsto\sum_{i\sim j} E_{ij} C E_{ji}
$$
with both directions included takes a diagonal matrix to the diagonal of neighbor sums, with zero inactive entries. Hence $C_j$ has the length-$j$ walk counts on its active diagonal. The trace commutator form is zero except between opposite directions of an edge, where its value is the difference of these counts. The polynomial Pfaffian is, up to frame sign, the product over edges of the corresponding difference polynomials. It is nonzero precisely under the stated walk condition. No single $j$ need work for every edge.

The common kernel condition holds by the inactive coordinates. Thus the full [determinant coset](README.md) is recovered by one ordinary comparison, even for variable fields. Scalar choices of the identity slice or changes of the hyperplane basis do not affect the test. In the standard frame all claims follow directly, and the covariances in the trace proof pass them to unmarked frames.

## 3. Recognition in fixed characteristic and exact counts

Over fixed characteristic the family, including the walk condition, is recognizable in deterministic polynomial time. Reject failures of the linear-algebra requirements in Section 1, including injectivity, the codimension, the dimensions and the required complement and uniqueness tests. Normalize by the recovered invertible slice and regard the active space as endomorphisms on $Z/K$ using this identification. Split its left idealizer into primitive idempotents. In detail, check commutativity and that $a^q=a$ on a basis. These conditions imply a product of copies of $k$ by reducedness and the finite-field structure theorem. The elements satisfying $a^p=a$ for $p=\operatorname{char}k$ form the prime-field split algebra and are found by prime-field linear equations. A basis separates the factors. Refine simultaneous eigenspaces using all $p$ scalars, retaining only one-dimensional final spaces. Require the number of resulting lines to equal the algebra dimension.

Require the normalized image sum to complement the common kernel. Lift the lines by this complement and add any basis of the kernel. Read off the directed matrix positions and check that the normalized hyperplane is exactly their span, that the positions are the two directions of a simple graph satisfying the stated restrictions, and that the format is correct. Require the walk test. This is a reconstruction of the model, so accepting cannot certify an extraneous family. Conversely all steps succeed on the model. In particular the recovered graph is canonical up to relabeling.

An ordinary comparison induces conjugation on the normalized hyperplane. Its third map $h$ carries the image sum and kernel separately and conjugates the active diagonal idealizers. Its active part is therefore monomial and its permutation is a graph isomorphism. Conversely any graph isomorphism lifts by permutation matrices. For a self-comparison there are exactly
$$
 (q-1)^{m+1}|\mathrm{GL}_b(k)|\,|\operatorname{Aut}(J)|
$$
ordinary choices. Choose a graph automorphism, $m$ arbitrary nonzero active multipliers, the invertible inactive map and a scalar $\lambda$ for the first line. The second map is then forced by the invertible slice and the first by injectivity. All choices lift. The determinant image has order $(q-1)^2/\gcd(n,q-1)$ by the [coset formula](README.md), so each attainable triple on a comparable pair has exactly
$$
 \gcd(n,q-1)\,(q-1)^{m-1}|\mathrm{GL}_b(k)|\,|\operatorname{Aut}(J)|
$$
witnesses. These are counting formulas, without a claim of polynomial-time counting of graph automorphisms.

For fixed characteristic an ordinary decision thus reduces to graph isomorphism, and a prescribed triple adds only the preliminary determinant test. Reject malformed inputs by a fixed negative graph pair. The same holds with a prime-side restriction, by trial division on the explicit dimension.

## 4. Graph isomorphism embeds, even when the first form is singular

Given a simple graph $H$, adjoin one isolated vertex and then join the result to a new clique of five vertices, obtaining $H_0$. Every vertex now has degree at least five, and the added isolated vertex now has degree exactly five. The original isomorphism type is recoverable by deleting five universal vertices (interchangeable twins) and then one isolated vertex.

Make a simple bipartite graph $K_0$ with one part the vertices of $H_0$ plus a new hub, and the other part one point per edge of $H_0$. An edge point is joined to its two ends and the hub. It has degree three, the other part has degrees at least five, and the hub has uniquely largest degree since $|E(H_0)|>|V(H_0)|$. Thus this encoding is reversible. Now take $J$ to be the ordinary incidence graph of $K_0$, inserting one new degree-two vertex per edge.

The original vertices of $K_0$ are distinguished from the inserted ones by degree. Open neighborhoods of different original vertices intersect in at most one point. Distinct inserted points have different two-element neighborhoods. Vertices on opposite sides have disjoint nonempty neighborhoods. Thus no required inclusion occurs. For an edge of $J$ joining $u$ to the insertion on $uv$, the first walk counts are $d(u),2$. If equal in the field, the second counts are $2d(u),d(u)+d(v)$. The latter differ because one end of every edge of $K_0$ has degree three and $3-2=1$ in every characteristic. This proves the walk test. In characteristic three the degree-five vertex makes the first form singular. Here $n=12|E(H_0)|+1$, so in characteristic three the full trace pairing on the normalized slice space is also nondegenerate. Including the identity in the trace-dual sum would just add $I/n$ to $C_1$, leaving the first commutator form singular.

Choose all model frames using the two parts of $J$, ordering each edge first from original to inserted and then backwards. A graph comparison permutes pairs of directed units without internal flips, so its first determinant is one. The other determinants are inverse to one another and can be corrected on an inactive coordinate. This gives graph isomorphism hardness for ordinary and determinant-one comparison simultaneously, over every field. If input sizes differ one may use a fixed negative pair. Thus the two decision problems on the recognizable family are each many-one equivalent to graph isomorphism in fixed characteristic.

## 5. Every sufficiently large odd side over the ternary field

Let $e_0=|E(J)|$ for the graph just built. Over $\mathbb F_3$ one can pad to any odd $n$ with $(n-1)/2-e_0\ge115$. The following connected bipartite padding graphs have no open-neighborhood inclusions and pass the first two walk tests jointly.

* The incidence graph of the complete bipartite graph $K_{3,t}$ for $t\ge3$ has $6t$ edges. One end of each underlying edge has degree three, so the same walk proof applies.
* The incidence graph of $K_{4,4}$ has 32 edges, with degrees four and two in the incidence graph.
* Start from the incidence graph of $K_{3,5}$ and add one extra vertex on the inserted side adjacent to all three original vertices of the part of size three. This gives 33 edges. The original degrees are now six and three, and the inserted degrees are two and three. First walk counts separate every edge except those incident to the extra vertex. There the second counts are $2\cdot5+3=13$ and $3\cdot6=18$, distinct modulo three. No old two-element neighborhood on the inserted side lies in the new three-element one, since each old one meets both original parts. Original neighborhoods still have no inclusions because the old ones did not.

Subtract 33 once if the required increment is odd. Subtract zero, one or two copies of 32 to make the remainder divisible by six. The remainder is at least $115-33-64=18$. Use the first construction for that remainder. Take disjoint unions. The encoding component has at least seven vertices of degree at least five (the original vertices of $H_0$ and the hub). Each padding component has at most three. Thus the original graph is always recoverable. Isomorphisms preserving the chosen parts exist for the identical padding, and the original component lifts as before.

For two graphs choose the same sufficiently large prime side by Bertrand's postulate and trial division with a polynomial bound. The padding may differ on the two sides. The encoding components must still match. Consequently even at prime sides, on the subclass with singular first trace commutator form and nonzero two-step Pfaffian polynomial, ordinary and special-linear decisions are both many-one equivalent to graph isomorphism over $\mathbb F_3$.

## Context

The graphical matrix space construction is classical in this area. See [Li, Qiao, Wigderson, Wigderson and Zhang](https://arxiv.org/abs/2206.04815), [hidden matrix units](../GraphicalTensorIsomorphism/README.md) and the [earlier common graph class](../TensorGraphAndSpecialLinear/CommonGraphClass.md). Here the additional identity slice forces conjugation after normalization. The inactive coordinates let us recover that slice and correct the last determinant. This accounts for the exact single-comparison criterion and the prime-side examples.
