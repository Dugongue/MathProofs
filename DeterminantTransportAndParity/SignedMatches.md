# Signed graph comparison by sums of pointed matches

We give single-query reductions for prescribed signs of isomorphisms. The tests use polynomially many pointed comparisons, but do not query any of them before building the output. They can be applied to determinant constraints on tensors with intrinsic permutation actions.

A comparison has two finite ordered vertex-colored graphs $X,X'$ and marked sets $M_j$ of vertices on each side, each a union of color classes with the same color names used at the two ends. A color-preserving isomorphism gives a permutation bit $e_j$ on each mark, zero if the map between the displayed orders is even and one otherwise. We allow a polynomial list of comparisons and arbitrary binary linear equations in all these bits. All marks in one comparison use the **same** isomorphism. Arity-bounded relational structures with any explicit list of relations work as well. Write $d\ge 2$ for the fixed maximum of two and the relation arities.

## 1. The result

**Theorem 1.** Suppose that for each source there exists a tuple of at most $a$ vertices, for a fixed $a$, with pointwise stabilizer $G$ satisfying one of the following conditions.

1. The action of $G$ on the union of the marks has odd order.
2. The group $G$ on **all** source vertices is abelian.

Then existence of a list of isomorphisms with the prescribed equations reduces deterministically in polynomial time to a single ordinary graph isomorphism instance and hence to a single ordinary three-tensor isomorphism instance over any field. No anchors, orbits, generators or even a choice between the two conditions are required as input.

The first condition includes a rigid marked action even when the unmarked part admits arbitrary automorphisms. The second permits correlated even-order actions on arbitrarily many large orbits. There is no bound on the sizes of color classes or number of marks. Theorem 1 is a decision reduction. It need not preserve a particular witness chosen on a separate copy of the input.

## 2. Formal sums supported on possible matches

We describe one comparison. The empty or unequal-size cases are elementary, so assume both structures have $n\ge 1$ vertices. Put
$$
 R=\mathbb Z/2^m\mathbb Z,\qquad m=\max(1,\lceil\log_2 n\rceil).
$$
Use variables $\mu(T,U)\in R$ for pairs of ordered tuples of vertices of equal length at most $w=a+d$. Permit repetitions. Impose the following tests.

* $\mu(\varnothing,\varnothing)=1$.
* An entry must vanish unless some isomorphism sends $T$ to $U$.
* At smaller lengths, appending in any chosen position gives
$$
 \sum_y\mu(Tx,Uy)=\mu(T,U)=\sum_z\mu(Tz,Uy_0)
 \tag{1}
$$
for each prescribed source vertex $x$ or target vertex $y_0$, respectively, summing over all vertices on the other side. Simultaneous reordering of tuple positions preserves entries.

Here concatenation denotes adjoining one position. The support test automatically respects equality patterns. For a mark $M$ take the following bit, reducing entries modulo two.
$$
 E_M(\mu)=\sum_{\substack{x<y\text{ in } M\\u>v\text{ in } M'}}\mu((x,y),(u,v))\pmod 2.
 \tag{2}
$$
Apply the prescribed binary equations to these bits. A genuine isomorphism gives a solution by putting one on every tuple it matches and zero elsewhere. The main point is the converse for the entire vector of bits.

**Conditioning.** Fix any source anchor tuple $A$ as in Theorem 1. For each tuple $B$ of possible images write
$$
 \nu_B(T,U)=\mu(AT,BU),\qquad s_B=\mu(A,B).
$$
If no isomorphism has this anchor image, the entire array is zero. For the other branches fix one such isomorphism $\pi_B$. By (1), $\sum_B s_B=1$, and the array $\mu$ at lengths at most $d$ is the sum of the $\nu_B$ there, by reordering and summing. Every branch has both row and column totals $s_B$, which need not be units.

Identify its target with the source via $\pi_B$ and write $\nu(T,U)=\nu_B(T,\pi_B U)$, $s=s_B$. Its support is now restricted to matches by elements of $G$. In (2) the branch contributes
$$
 (s\bmod 2)\,e_M(\pi_B)+E_M(\nu).
 \tag{3}
$$
Indeed the reversal of a pair under a composition is the sum modulo two of the two reversals. For each intermediate unordered pair the sum of weights over unordered source pairs, allowing both orientations of the match, equals $s$ by the column rule and simultaneous reordering. The same argument using both row and column rules shows that $E_M(\nu)$ is unchanged on replacing the order of $M$ by any common new order on the two copies. The two order-change contributions cancel.

Suppose the vector $E(\nu)$ for each branch belongs to the image of $G$ under the simultaneous sign map. Then (3) implies $E(\mu)$ is realized by **one** true comparison. Indeed take one isomorphism as a reference. All isomorphisms differ from it by source automorphisms, so their sign vectors form a single affine subspace over $\mathbf F_2$. The coefficients $s_B$ sum to one, and the corrections all belong to the underlying linear subspace. This reasoning applies independently in every comparison and hence preserves all the equations across comparisons.

## 3. Two moment arguments

### Odd order on the marks

No element of $G$ can reverse a pair of vertices of a mark while fixing the pair setwise, since such an element would have even order there. Choose an orientation on each orbit of unordered pairs in the mark by orienting one representative and transporting by $G$. This is well-defined. Let $b_p$ be the bit recording disagreement with the displayed order at an unordered pair $p$.

Every allowed pointed match from a pair $p$ to a pair $q$ has reversal bit $b_p+b_q$. The sum against $\nu$ in (2) is zero, since each $b_p$ occurs with both row and column total $s$. Thus $E(\nu)=0$ in all coordinates. This proves the first case and explains why the support test needs only possible pair matches, without choosing a global matching of these pairs.

### Abelian group on all vertices

Each orbit $O$ of $G$ is a regular set for its image $P_O$ on that orbit. Indeed the stabilizer of a point in a transitive abelian group fixes every point. Write $P_O$ additively and denote its projection to the Sylow two-subgroup by $p\mapsto p_{(2)}$. Its two-part has exponent dividing $2^m$ since $|P_O|=|O|\le n$.

For $x\in O$ define the weight $b_O(p)=\nu(x,p x)$ for $p\in P_O$. This is independent of $x$. In fact the image of one point determines the whole translation on the orbit. Extending a match to two source points and summing by (1) therefore gives identical weights using either point. Form the moment
$$
 t_O=\sum_{p\in P_O} b_O(p)\,p_{(2)}\ \in P_O .
$$
The list $(t_O)_O$ gives an actual element of $G$. To prove this, take any tuple of at most $d$ vertices and project $G$ to the product of the translation groups of the orbits occurring there. Each allowed image tuple determines an element of that projection. Its two-part belongs to the projection as well, by taking an integer multiple that kills the odd part and is one on the two-part. Sum these two-parts with the tuple weights. The result stays in the projection and is exactly the restriction of $(t_O)_O$ by the marginal conditions. Thus these translations take every relation tuple to an allowed image and preserve the complements as well. They give a permutation preserving all data, including the fixed anchors because each such orbit is a singleton. This proves the assertion.

For computing (2) reorder each mark as a concatenation of its orbits. Cross-orbit pairs never reverse. On a single orbit the contribution is
$$
 \sum_p b_O(p)\,e_O(p)=e_O(t_O),
$$
since for every pair within that orbit the same weights govern translations and the sign is a homomorphism killing the odd part. Summing yields the simultaneous sign vector of the actual element just constructed. This proves the second case.

The abelian property here is used on the full vertex action. If imposed only on the marks, compatible translations there might have no simultaneous extension across the other relations.

## 4. One ordinary comparison

We give details of the positive support test, so the construction uses no oracle answers. Work first with colored relational structures of bounded arity. A variable in $R$ is represented by a directed cycle of length $2^m$ with a private color, using the same cyclic coordinates at the two ends. Its comparison is an arbitrary translation. A ternary addition table on three such cycles enforces addition of their translation amounts. The table consists of all triples of coordinates satisfying $i+j=k$, and is carried to itself exactly by shifts satisfying the same equation. Repeated variables are harmless. An assigned variable has a distinguished coordinate on the source and the appropriately shifted one on the target. Thus one can impose the linear tests in (1) using intermediate sums. Reduction modulo two uses a two-point cycle and the graph of the quotient map. The remaining bit equations use addition in the latter group.

To restrict one variable by the support test for $(T,U)$, form two pointed structures, the source with tuple $T$ and the target with tuple $U$. Mark each tuple position by its own unary predicate. Decorate coordinate zero of this variable's cycle by the first pointed structure and **every other** coordinate by the second. Use exactly the same decorations on the two sides. Make a disjoint private copy at each coordinate and relate all its vertices to that coordinate by a typed incidence relation. A shift of zero always works. Any nonzero shift is possible precisely if the two pointed structures are isomorphic. This enforces the required support using only ordinary isomorphism. All copies and cycles use polynomial size since $2^m\le 2n$ and $w$ is fixed.

Bounded-arity relational comparison reduces to colored graph comparison by including a vertex per record, colored by relation, and one private port per position colored by position and joined to the record and its entry. Give the original vertices their own palette. To drop colors from the resulting graph with $N$ vertices, number the common palette from one and attach $(N+1)i$ leaves to each vertex of color $i$. Original vertices and their colors are recovered by degree. For ordinary three-tensors, one may instead take the coordinate algebra on the vertices with pointwise multiplication, and the coordinate algebra on each nonempty record set, with the position pullbacks. Isomorphisms permute the primitive idempotents. Mark color indicators and use the [elementary packing into one three-tensor](LocalProductsFI.md) of Section 5 there. Missing colors or unequal record counts may be rejected beforehand. This finishes the reduction.

## 5. Applications to special-linear tensor isomorphism

### Intrinsic permutation bases

Suppose a polynomial-time construction on each input recovers ordered bases $C_i$ in the three modes such that every ordinary transporter between the inputs acts by permutations in those bases, and the same holds on source self-comparisons. An equivalent relational comparison uses the basis positions as three disjoint colors and the entries of the adapted tensor as ternary colors, naming equal field elements alike. Every such permutation isomorphism is an ordinary transporter. For target bases $C'_i$ the $i$th input-coordinate determinant is
$$
 \det(C'_i)\,(-1)^{e_i}/\det(C_i).
$$
Thus each prescribed determinant either rejects both signs, prescribes one bit, or allows both. Under either group condition in Theorem 1 for the adapted relational comparison, this gives a same-field, single-instance reduction to ordinary three-tensor comparison. The algorithm uses the recovered bases, not any automorphism information. The cost includes forming the bases and adapted entries and testing equality of field elements.

### Raw arrays with a graph of diagonal forms

Here is an application allowing arbitrary invertible linear groups on paired blocks. Work over any fixed finite field $K$. For a simple graph on $m$ vertices give vertex $i$ an integer color $d_i\ge2$. In a label space with basis $x_1,\ldots,x_m$ take one block for each form
$$
 x_i\text{ of size }d_i,\qquad x_i+x_j\text{ of size }1
 \quad(\{i,j\}\text{ an edge}).
$$
The two other spaces have dimension $N=\sum_i d_i+|E|$. For a form $v$ with block size $s$ use corresponding private basis lists $e_{v,h},f_{v,h}$ and take the covariant tensor
$$
 T=\sum_v v\otimes \sum_{h=1}^{s} e_{v,h}\otimes f_{v,h}
$$
with $s$ understood separately in each summand. Inputs are promised to be arbitrary independent changes of bases of these tensors. The graph, colors and frames need not be given.

**Corollary.** Prescribed comparison of these arrays, in particular special-linear comparison, reduces to one ordinary three-tensor instance over $K$ whenever some tuple of at most $a$ vertices of the recovered source graph has pointwise stabilizer abelian or of odd order. Here $a$ is fixed.

**Recovery.** Let $Y,Z$ be the second and third spaces. Compute all pairs of endomorphisms $P,Q$ of $Y,Z$ whose individual slot actions on $T$ agree, by linear equations. In the displayed model, equality between entries in different blocks forces the off-block entries to vanish by linear independence of two nonproportional forms. Within a block the two maps are transposes of each other. Thus the first projection of this space is the full product of matrix algebras on the blocks. Its center, found by commuting with a basis, acts by an independent scalar on each block, with the corresponding action on $Z$ using the same scalars. The construction commutes with changes of bases by conjugation in the two spaces.

Take simultaneous eigenspaces of a basis of the center in $Y$ and $Z$, pairing them by their eigenvalues. This needs only linear algebra and enumeration of the fixed field. In each paired block the tensor is a label vector times an invertible matrix. Its line of label vectors is determined. The lines of multiplicity at least two constitute a basis of lines, and each remaining line singles out two of them by its support. This recovers the colored graph. Choose representatives $u_i$ of the basis lines. If the line for edge $ij$ is spanned by $a u_i+b u_j$, require $r_j/r_i=b/a$ to normalize its endpoints to $r_i u_i,r_j u_j$. Propagation from a root in each connected component is consistent by the promise. Absorb all coefficient changes and invertible matrices into the block bases, yielding an explicit frame in each mode. For requested determinant $\delta_i$ replace it in these frames by $\delta_i\det C_i/\det C'_i$.

**Transporters.** For a graph isomorphism $\sigma$ let $n_C$ be the number of vertices of component $C$ and $N_C$ the total block size in that component. The exact determinant triples in the displayed models contributed by $\sigma$ are
$$
 \left(\operatorname{sgn}(\sigma)\prod_C c_C^{n_C},\
 y,\ y^{-1}\prod_C c_C^{-N_C}\right),
 \qquad c_C,y\in K^\times .
 \tag{4}
$$
Indeed the center forces the block correspondence and vertex colors, and the edge sums force a common label multiplier $c_C$ on each component. On a paired block the second map is arbitrary invertible and the third is its inverse transpose times $c_C^{-1}$. The block permutations in the second and third maps have the same sign, canceling in their determinant product. If $N>0$, one block determinant can set $y$ arbitrarily. Conversely these choices give every indicated triple. The empty tensor can be treated separately.

To check a desired triple, determine which signs permit (4) by accumulating the two component products in $(K^\times)^2$, starting with $(1,1)$ and trying each possible multiplier on the next component. The field size is fixed. If one bit is required, use Theorem 1 with the full vertex mark. If both are allowed, ordinary graph comparison suffices. This proves the corollary.

Neither the recovery nor the sign calculation supplies a general reduction for arbitrary tensors. The hypotheses on the comparison group enter only at the sign test.
