# Normalizer tests using binary coordinates

A small invariant set of generators can admit factorially many permutations. They can still be handled in polynomial time when the entire action can be described using logarithmically many binary coordinates. We first give the algorithm on truth tables, then allow a separate set of coordinates in each part of a graph. The parts may be much larger than the coordinate sets.

## 1. Permuting the inputs of a truth table

We use the single-exponential method for hypergraphs and Boolean functions of [Eugene Luks, STOC 1999](https://doi.org/10.1145/301250.301427). Here are details of the coset version needed below. An isomorphism of two tables on $d$ binary inputs is a permutation of the input positions preserving every output label. The labels themselves can be arbitrary finite strings.

**Lemma.** Given the two tables and a coset of permitted coordinate bijections, one can return the coset of all successful bijections, possibly empty, in time $2^{O(d)}$ times a polynomial in the label length and generator input size.

Use the standard [permutation group operations](../NilpotentGroupRecognition/Recognition.md#the-table-and-its-cost) on generators. We spell out the cost of intersecting two cosets of bijections between $d$-element sets. It suffices to solve the problem of equality of the two projections inside a coset of pairs of bijections. Start with the product of the input cosets. A nonempty solution is a coset since the diagonal pairs form a group after identifying the underlying sets.

Bisect the source set and try all subsets of the target of the size of the first half as its common image. For each choice restrict the two projections to sending the first half onto that set. Traversal of the orbit of a pair of subsets costs at most $4^d$ images and gives representatives and stabilizer generators. The residual source subgroup now preserves the two halves in each coordinate. Recurse on its pair of projections on the first half, with the corresponding representative. Lift the successful subcoset by retaining the kernel and lifts of the answer. Now impose equality on the second half in the same way, keeping the constraints already imposed. Combine the successes over all choices by retaining one representative, the relative representatives and the successful source subgroups. This gives exactly the answer because the union is a coset. Empty and singleton domains are immediate.

Projection, lifting and generator reduction here use just permutation groups. For example keep the actions on the original sets and on their projected copies together. A lift of a specified projected permutation is found by prescribing the images of the projected points successively by orbit and stabilizer operations. The kernel fixes these points. Shorten generating sets by membership tests after each operation, so the inputs passed down have polynomial size in the current degree. There are at most $2^d$ choices with two calls of degree at most $\lceil d/2\rceil$ per choice and $2^{O(d)}$ additional work at a node. The cost is $2^{O(d)}$, since the degrees on a path form a geometrically decreasing sequence.

To compare truth tables, first allow all coordinate bijections. A restriction records for each position one of three possibilities, fixed to zero, fixed to one, or free. Compute the isomorphism cosets for all pairs of restrictions with equally many free positions, in order of increasing free count. There are at most $9^d$ pairs. With no free position compare the output labels. Otherwise choose one free source position and try all free target positions as its image. A bijection on the remaining positions must compare the two corresponding restrictions at zero and also the two restrictions at one. Intersect these two already computed cosets. Insert the prescribed position match and combine successes over its possible images. The resulting union is again a coset, since the answer consists of all isomorphisms of the restricted tables. Intersect the final answer with the specified coordinate coset. This proves the lemma.

The lemma applies also to a fixed number of concatenated words with a common coordinate permutation on all copies. Enforce this by the diagonal permutation group on the copies. Conversely one can use distinct coordinate groups with arbitrary coupling by supplying the desired subgroup. For a fixed number of copies of a word of length $O(\log n)$, all these operations have polynomial cost in $n$.

## 2. A local description after choosing points

Let $X$ be a finite vertex-colored graph on $n\ge2$ vertices, $K=\operatorname{Aut}(X)$, and $H\le K$ given by generators. Take a deterministic polynomial partition of the vertices into parts $O$ preserved individually by $N_K(H)$. For example group the $H$-orbits by color and size, possibly refining by invariant data. No group order bound is needed.

On each part take a structure $R_O$ given by polynomially many labeled relations of bounded arity, preserved by the restrictions of $N_K(H)$. Write $P_O=\operatorname{Aut}(R_O)$. Examples of relations include invariant pair labels and the four-place relation saying that two ordered pairs belong to the same $H$-orbit on pairs. Normalizers preserve this last equivalence even when they permute the individual pair orbits. Relations can be chosen independently of the graph constraints still to be imposed. In particular $H$ preserves every part and its specified relations.

Fix constants $a,c$. The following rule describes the required local coordinates. For a tuple $s$ of at most $a$ points of a part $O$, a deterministic construction may fail or may supply a surjection

$$
               f_s:I_s\longrightarrow O,\qquad
               I_s\subseteq\{0,1\}^{d_s},\qquad d_s\le c\log_2 n.
$$

Require a construction with the following equivariance guarantee. Whenever $g\in P_O$ carries $s$ to $t$ and the construction succeeds at $s$, it succeeds at $t$ with the same length, and some bijection $u$ of the coordinate sets satisfies

$$
                  u I_s=I_t,\qquad f_t(u z)=g f_s(z)
                  \quad(z\in I_s).
$$

This guarantee must follow from the specified rule. No equivariance oracle is used. We give two explicit rules below. Require that for each part some tuple succeeds. Enumerate the tuples in fixed order, so the test takes polynomial time. Uniqueness of the encoding of a point is unnecessary.

**Theorem.** Under these conditions one can construct in deterministic polynomial time a group $E$ satisfying

$$
                   N_K(H)\le E\le K .
$$

In particular $E=H$ certifies $N_K(H)=H$, and $E>H$ proves $K>H$. Neither conclusion requires assuming that the full graph group is nilpotent.

**Proof.** Fix a successful $s$ in a part $O$. For each possible image tuple $t$ of the same length run the coordinate construction and discard failures and unequal lengths. Compute all coordinate bijections transporting the following data. On one word record membership in $I_s$ and equality of its decoded point with each entry of $s$. On two valid words record equality of their decoded points. On tuples of valid words record each relation of $R_O$ on their decoded points. Give invalid words or tuples a separate label. Compare with the corresponding tables for $t$, always with the same coordinate bijection on all copies. Apply the lemma to these tables successively, passing the resulting coset to the next comparison. The repeated-coordinate representation is faithful for positive arity, so the coset is recovered on the original coordinates by projection.

Preserving the equality table makes the induced map of points well defined and bijective by surjectivity of the two decodings. The other tests ensure it belongs to $P_O$ and carries $s$ to $t$. Conversely every such point map lifts by equivariance. The case $t=s$ thus gives generators for the entire tuple stabilizer, by decoding the coordinate generators. A decoded representative for each other success completes a generating set for $P_O$ by the orbit-stabilizer decomposition. Keep the coordinate lifts of the stabilizer generators.

Start with the product of the groups $P_O$ acting independently and impose graph colors and adjacency. Vertex colors can already be included in $R_O$. Process each ordered pair of parts $O,O'$ successively. In the current group split by the images of the chosen tuples of these two parts, using only one tuple for a repeated part. The index is at most $n^{2a}$. In a resulting coset $gJ$ the source subgroup $J$ fixes the tuples. On each part lift the restrictions of its generators to the corresponding coordinate stabilizer. This is a polynomial operation on the group acting simultaneously on the coordinates and decoded points, by prescribing the point action as in the projection argument above. Use the same lift in both positions for a repeated part.

Take the group of paired actions generated by each generator of $J$ together with its chosen coordinate lifts. It projects onto $J$, even if there is no homomorphic choice of lifts. On the two concatenated coordinate words compare the adjacency of the decoded pair with the adjacency of the pair obtained by decoding and then applying $g$. Restrict to the coordinate projection of this paired group in the lemma. The source subgroup already preserves the valid word sets. Because decoding is surjective, this imposes exactly the graph rectangle on $gJ$. Lift the solution coset in the paired group and project to the original vertices. Merge the successful choices of tuple images before proceeding to the next pair. This is exact since each entire rectangle has invariant source domain in the current group. As in Section 1 the merged answer is generated using one representative, the successful source subgroups and the relative representatives.

Each split, comparison, lift and merge costs polynomial time. There is no product of the numbers of tuple choices over all parts. The final group consists of graph automorphisms and still contains every normalizer element, proving the theorem.

## 3. Two explicit coordinate rules

### Separating subsets

Let $R_O$ have a specified binary relation $D$ and a specified binary relation $J$. For a chosen point $x$ use the columns

$$
             C_y=\{z\in O:J(z,y)\},\qquad y\in O,\ D(x,y).
$$

Discard repeated subsets. Require at most $c\log_2 n$ columns and distinct incidence rows for all points of $O$. Valid words are the rows, decoded to their points. Any automorphism carrying $x$ to $x'$ permutes the columns to those for $x'$ and transports the rows. This proves equivariance. The same proof works for any fixed collection of such rules and for columns defined with a bounded tuple of parameters via relations in the structure. In this example the group $P_O$ need not be transitive.

### Generators in an abelian orbit

Assume the $H$-orbits in a color have distinct sizes and let each part be one orbit. Suppose the induced group on $O$ is abelian. Denote it by $A$ in additive notation. It is regular since a point stabilizer in a transitive abelian group fixes every point. Thus $O$ is a torsor for $A$ and its differences are intrinsic to the action. Choose a generating subset $T\subseteq A\setminus\{0\}$ preserved by the induced linear parts of every graph normalizer of $H$. One deterministic rule uses the nonzero differences giving a specified invariant ordered-pair label. Since $H$ is transitive on pairs of a given difference, this label is well defined. A fixed collection of labels also works. Require generation and the bound

$$
                    \sum_{u\in T}\lceil\log_2\operatorname{ord}(u)\rceil
                    \le c\log_2 n.
$$

These conditions can be checked on the explicit group of size $|O|$. Use for $R_O$ the four-place relation of equal differences together with the binary relation that a difference lies in $T$. All normalizer elements preserve both. A bijection preserving equal differences is affine. Indeed its action on differences is well defined and additive by chaining differences, and bijective by applying the inverse. Thus every member of $P_O$ has linear part permuting $T$ and respecting orders.

For a chosen origin $x\in O$ use the indicated number of binary positions for the coefficient of each $u$. Valid coefficients satisfy $0\le b_u<\operatorname{ord}(u)$. Decode by

$$
                           x+\sum_{u\in T} b_u u .
$$

This surjects onto $O$. An affine map with linear part permuting $T$ transports it by permuting the coefficient blocks, without changing positions within a block. This proves the required equivariance. In particular one can permit the entire symmetric group on a basis of an elementary abelian orbit without listing its elements.

## 4. Recognition

**Corollary.** Fix a coordinate rule above and fixed constants. The language of graphs whose full group is a nontrivial abelian $p$-group for some prime $p$, acts transitively on every color, and satisfies that rule on the individual colors belongs to UP. With the separating-subsets rule this also holds for nonabelian $p$-groups passing a fixed sufficient polynomial transfer test as in [Transfer](../OneVertexKernels/Transfer.md).

Guess the [canonical subgroup table](../NilpotentGroupRecognition/Recognition.md) and check the structural requirements on the proposed action. Construct $E$ and require $E=H$. The [single-prime theorem](../OneVertexKernels/Fusion.md#consequence-for-transitive-colors) implies fullness, because a graph automorphism preserves each color and hence each proposed orbit. Conversely at equality the construction must return $H$. The table is unique and every remaining operation is deterministic. For the [general nilpotent criterion](../OneVertexKernels/Extension.md) this construction can supply the normalizer test whenever the other tests are verified separately.

## 5. An example with large symmetry before intersecting the graph

We give a family on which the generator rule permits an unrestricted coordinate permutation group. For the indicated difference labels even any fixed number of marks in [the marked moment test](Marked.md) leaves a simple image of large dimension.

Take a graph $Y$ by replacing the six edges of a complete graph on four vertices by paths of pairwise distinct lengths at least two. The four vertices of degree three are intrinsic. Every path length identifies its unordered endpoint pair, forcing every one of the four vertices to be fixed, and then every path point. Thus $Y$ is asymmetric. It is triangle-free and has minimum degree two. Let $r=|V(Y)|+|E(Y)|$, which can grow without bound.

Give one coordinate of $A=\mathbb F_2^r$ to each vertex and each edge of $Y$. Define a linear map to $\mathbb F_2^{V(Y)}$ by sending the coordinate vector for a vertex $i$ to $e_i$, and that for the edge $ij$ to $e_i+e_j$. Let $C$ be its kernel. It has dimension $|E(Y)|$ and no nonzero word of weight less than three, since the columns are nonzero and distinct. Its words of weight three correspond exactly to the triples of an edge and its endpoints. Indeed three edge columns summing to zero would be a triangle, and the other possibilities follow by parity of the number of vertex columns. Each edge coordinate belongs to just one such triple, whereas every vertex coordinate belongs to at least two. Therefore every coordinate permutation preserving $C$ gives an automorphism of $Y$, and is the identity.

Use three separately colored copies of $A$, matching the first to each of the others by the identity. In the second copy join points differing by a basis vector. In the third join distinct points whose difference belongs to $C$. There are no other edges. Automorphisms act diagonally. The hypercube in the second copy forces a translation followed by a coordinate permutation, since distances to zero and its neighbors determine every word. The third copy excludes every nonidentity coordinate permutation. The full group consists of all simultaneous translations and is transitive on each color.

Use the basis differences from the second copy transported via the matchings on all three copies. The rule has cost $r\le\log_2 n$ and the local pointed group before imposing the third copy admits all $r!$ coordinate permutations. The corollary applies.

### Comparison with second moments

Use the difference labels consisting of equality, membership in the basis set $T$, and membership in $C$, read from the two internal adjacency tables via the matchings. Fix a tuple of at most $k$ marks and let $U$ be its binary span. The refined classes in the marked test are determined by memberships in the sets

$$
                    \{u\},\quad T+u,\quad C+u\qquad(u\in U).
$$

Indeed affine evaluations with coefficient zero on the variable are constant, and the others are translations by $u$. By expanding products of indicators, each class moment is a linear combination of moments of intersections of these sets, including the whole space. Intersections involving only cosets of $C$ are empty or affine spaces of dimension at least three. Their second moments vanish over $\mathbb F_2$ by summing polynomials of degree at most two in affine coordinates. The same holds for the whole space.

For every $u,v\in U$ mark as exceptional the basis indices $i$ for which $e_i+u$ belongs to $C+v$, or equals $v$, or belongs to $T+v$ with $u\ne v$. There is at most one index for the first test by minimum weight three, at most one for the second, and at most two for the third since $u+v$ must then have weight two. Thus at most $4|U|^2$ indices are exceptional. Every permutation fixing these indices and preserving each mark vector fixes the moment of every remaining intersection by conjugation. In fact intersections containing a singleton are empty or a fixed singleton. A single basis translate is preserved as a set. An intersection of that translate with a code coset or a distinct basis translate consists entirely of points with exceptional basis index and is fixed pointwise.

There is a set of nonexceptional coordinates of size at least $(r-4|U|^2)/2^k$ having identical entries on all the marks. Take an odd-sized subset $J$ of it losing at most one index, for sufficiently large $r$. Every permutation of $J$ commutes with every class matrix, as permutation matrices have transpose equal to inverse. The marked moment algebra therefore contains this symmetric group. The same argument works if the three copies are coupled by their common quotient map, by taking the union of the three exceptional sets and all three tuples of marks.

Let $D$ be the even-sum subspace on $J$, supported only there. It is simple under this symmetric group. Any nonzero vector in $D$ has unequal entries somewhere since $|J|$ is odd. Subtract its image under an exchanging transposition to obtain a pair sum, and the pair sums span $D$. Moreover the linear span of the permutations acts on $D$ as the full matrix algebra. Fix $j_0\in J$ and put $b_i=e_i+e_{j_0}$ for the other indices. A transposition minus identity gives $b_i b_i^{\mathsf T}$. Products give $b_i b_j^{\mathsf T}$ for distinct $i,j$, since $b_i^{\mathsf T}b_j=1$. The $b_i$ form a basis of $D$ and the dot product on $D$ is nondegenerate because $|J|$ is odd.

In any composition series for the marked algebra take the first term meeting $D$ nontrivially. It contains $D$ by simplicity under the permutations, and the preceding term intersects $D$ trivially. The image algebra on this piece consequently has dimension at least $(|J|-1)^2$, by restricting the span of those permutations to the embedded copy of $D$. The piece itself has dimension at most $r$. Thus no fixed simple-image ratio bound works for these labels and a fixed number of marks. This comparison concerns the specified labels, without restricting the use of stronger invariant refinements.
