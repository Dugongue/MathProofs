# Single concise three-tensors with hidden coordinates

The following transfer makes the two-sided results apply to ordinary input arrays of order three. The hidden data can be uncolored graphs, pair-labeled graphs, or structures given by lists of relation tuples. There is no group, basis or decomposition in the input.

**Theorem 1.** There is one polynomial encoding of finite relational structures $X$ by concise three-tensors $T_X$ over any explicitly presented finite field. It has the following properties.

1. For every pair, both GL and SL comparison of the tensors are equivalent to isomorphism of the structures. This remains true after arbitrary independent changes of bases by GL on the two tensors.
2. From any such tensor in arbitrary bases the underlying structure is recoverable up to isomorphism, with one successful polynomial-time transcript, deterministically at polynomially bounded characteristic. The property of having this form for *some* structure is testable within the same bounds.
3. The exact counts for either action on these hidden presentations are given below in terms of the structural comparison count. Consequently **without any GI assumption**, on the promises of [Central subgroups, Propositions 1–2 or Theorem 3](Gain.md) with their two-sided hypotheses, or of [Large derived subgroups](Centers.md) with its two generating tests, both tensor decisions are in promise $\mathsf{UP}\cap\mathsf{coUP}$, with the exact counts in promise $\mathsf{FUP}$. When only stabilizer recovery is assumed, the tensor stabilizer counts are still unambiguous and positive comparison belongs to promise $\mathsf{UP}$.

The transfer of algorithms is elementary once the structure can be recovered. It does not turn a group promise about the decoded structure into an automatic group property for arbitrary tensors.

## 1. A graph with unique lifts

Use structures with named sorts and relations, all names given by distinct strings in their respective roles. Use the usual convention of a fixed signature or include a separate isolated declaration vertex of a dedicated color for every sort and every relation, with its signature recorded, even for an empty table. Include one fixed extra vertex of a separate color. Elements are colored by sort. An occurrence of a tuple in a relation has one vertex colored by relation and one intervening position vertex, colored by index and role, joining it to the corresponding element for each slot. Tables are sets, so there are no repeated tuples in a given relation. Distinct positions are retained even when the elements agree. Nullary tuples are allowed. Every structure isomorphism extends uniquely to this colored graph, and the sorts, tuple incidences and signatures can be read back.

Encode the colors as binary strings using a fixed injective length-delimited syntax. At **each** vertex attach three private pendant paths of lengths $1,2,3$, one path of length $4+2j+\epsilon_j$ for every bit $\epsilon_j$ with indices $j$ starting at zero, and a terminal length $4+2l$ for a string of length $l$. The terminal is the longest path in that list. All lengths at any one vertex are distinct. The original vertices are exactly those of degree at least three, and deleting them leaves the disjoint paths with their attachments recoverable. Hence this gives a simple uncolored graph $G_X$ with unique lifts and polynomial-time decoding, with no isolated vertices or isolated edges. The sizes count the full input including names and tuples. The same construction handles colored ordered pair tables by using their values as relation names with the two positions distinguished.

Adjoin three isolated vertices and three disjoint edges, then join three universal clique vertices. Call the result $B_X$, with vertex set $I$ and edge set $J$. The three universal vertices are intrinsic. After their removal the added components are intrinsic too. Thus for isomorphic structures, with the same convention of ordered comparison throughout,

$$
      |\operatorname{Iso}(B_X,B_Y)|
        = (3!)^3\,2^3\,|\operatorname{Iso}(X,Y)|.
$$

The independent choices are the universal vertices, the isolates, and the permutation and reversals of the three added edges. Nonisomorphic inputs have zero on both sides.

## 2. Tensor and inverse

Use the incidence tensor

$$
                    T_X=\sum_{i\in j} u_i\otimes v_j\otimes w_{ij}
$$

of [Descent, Section 9](../TensorStabilizersByFlagsAndWeights/Descent.md). Each incidence has a separate coordinate in the third factor. Here are details of recovery, including how to reject arrays outside the encoded family.

Require full ranks of all three flattenings. They hold in the model by disjoint nonempty supports of slices within each direction. Regard the image of the third dual space as a matrix space $U$. Compute by linear equations the two algebras of matrices preserving $U$ by left and by right multiplication. In model coordinates they are exactly the diagonal algebras. Indeed, a nonzero off-diagonal entry would require that all neighbors of one vertex of the bipartite incidence graph be neighbors of another vertex on the same side. Distinct vertices of $B_X$ share at most one incident edge and have degree at least three, and distinct edges have distinct endpoint pairs. Applying this to each elementary matrix of $U$ proves the assertion. Under a change of bases the two algebras are conjugated individually.

Require both algebras to be split diagonal in some rational bases. One implementation checks commutation, dimension equal to that of the acted-on space and simultaneous diagonalization. Refine the space by the eigenspaces of each basis matrix in succession, requiring a direct sum of eigenspaces over the base field at every step. Dimension then forces the full diagonal algebra and one-dimensional joint eigenspaces. Use complete sorted polynomial factorizations, verified by product and irreducibility, with the deterministic small-characteristic version as in [Selection, Section 4](../TensorStabilizersByFlagsAndWeights/Selection.md). On the right take the dual convention for columns of the second tensor factor, or equivalently diagonalize the transposed right algebra. In these bases require $U$ to be spanned by a subset of the elementary matrices, read from its possible nonzero entries and its dimension.

The resulting incidence array determines the graph. Require every edge column to have two distinct endpoints, with no repetitions of endpoint pairs. Check the universal vertices and added components, then the paths, syntax, ordered slots and table consistency described in Section 1. These checks use only the intrinsic sets just identified. Conversely if they pass, the first two frames put the slice space into the required coordinate form and the third flattening is an isomorphism onto it. A rational basis change in the third space therefore gives exactly the model. All choices for listing lines or coordinates can be deterministic in the given array, and the decoded structure is independent of them up to isomorphism.

## 3. Both counts

Every tensor comparison permutes the recovered lines in the first two spaces and induces a graph comparison. Conversely over a fixed graph comparison the first two factors allow arbitrary nonzero scales $a_i,b_j$ and the third map is forced, with factors $(a_i b_j)^{-1}$. Thus the GL multiplier per graph comparison is $(q-1)^{|I|+|J|}$. For SL the map from these scales to the three determinants, after the fixed comparison factors are removed, has rows

$$
        (\mathbf 1,0),\qquad(0,\mathbf 1),\qquad(-\deg,-2\mathbf 1).
$$

Columns of a degree-three vertex, a degree-four vertex and any edge give determinant of absolute value one. Both degrees occur because of the added components. The map is therefore surjective on rational points with equal fiber sizes. This corrects **arbitrary** basis determinants as well as permutation signs. For a pair with matching formats the answer is

$$
       (3!)^3\,2^3\,(q-1)^{|I|+|J|-\delta}
                         |\operatorname{Iso}(X,Y)|,\qquad
       \delta=0\text{ for GL},\quad \delta=3\text{ for SL}.
$$

Incompatible formats return zero. In particular the same formula gives both stabilizer orders. The recognition, promise algorithms on the decoded structures, and count conversion compose without multiplying accepting paths. This proves the theorem. $\square$

## 4. A recognizable family from group tables

There is a total consequence using the recent graph comparison theorem. Take $X$ to have one binary relation, the adjacency of the uncolored graph $U(G)$ of [Polynomial comparison, Theorem 4](../PolynomialIsomorphismWithCosetConstraints/Graphs.md), and use the path encoding in Section 1. Here $G$ has odd order $n\ge5$, nilpotency class at most two and

$$
                         |G'|^{d(G')}\le n^c
$$

for fixed $c$. The graph $U(G)$ is the [matching encoding](../ListonGraphIsomorphism/Template.md) of the Latin square graph of the table.

**Corollary 2.** For the fixed path version, recognition and comparison of hidden three-tensors of this class, with exact counts for GL and SL, have total unambiguous polynomial-time procedures. They are deterministic at polynomially bounded characteristic. A member can be compared against an arbitrary tensor of matching format.

Indeed use Sections 1–2 to check the hidden presentation and recover the graph, followed by the recognition and transporter algorithms of the cited Theorem 4. Test that the decoded relation is a simple graph in the required signature. The class is closed under GL changes of bases, and its GL orbits agree with its SL orbits by Section 3. Thus failure to recognize the second array when the first is a member certifies zero for both actions. On two members use the order of the recovered graph automorphism group on success and apply Section 3. Return zero on a failed first membership test for the total version. This transfer uses the polynomial comparison theorem for group tables. It is independent of the counting-width lower bound motivating that graph family.
