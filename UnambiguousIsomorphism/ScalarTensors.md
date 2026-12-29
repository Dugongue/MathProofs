# Exact tensor comparisons from graphs with affine constraints

Over a fixed finite field $F$, let a structure consist of a finite simple vertex-colored graph $Y$ together with a nonempty affine subspace $D\subseteq F^{V(Y)}$ given by a translate and a basis of directions. An isomorphism of structures is an isomorphism of colored graphs carrying $D$ to the other space by coordinate permutation. Taking $D=0$ includes ordinary graph isomorphism.

**Theorem.** There is a polynomial-size construction of an ordinary concise three-tensor $T$ over $F$ with the following properties.

* For every extension field $E/F$, comparisons over $E$ of the constructed tensors, modulo triples of scalars of product one, correspond bijectively to isomorphisms of the original structures. The correspondence respects composition. Both directions over $F$ are polynomial-time.
* All three paired endomorphism algebras consist of scalars. All infinitesimal automorphisms are scalar triples of sum zero, even in positive characteristic.
* The tensor is presented by a matrix space with just one rank-one line. Modulo this line it has an intrinsically recoverable diagonal complement.

Consequently a rigid structure gives a tensor whose only symmetries are scalar triples, even over an algebraic closure. Over the binary field, there is exactly one actual tensor comparison per structure comparison. In particular one can strengthen the conclusion in [the reduction from graph comparisons with given groups](AffineResidual.md) from inner symmetries to scalar symmetries, without changing the hypotheses on the input groups.

The tools are linear relations of large minimum support, an ordinary graph with no triangles, and a single extra matrix in a diagonal construction. For general background on tensor isomorphism reductions see [Grochow and Qiao](https://arxiv.org/abs/1907.00309) and [linear-length reductions](https://arxiv.org/abs/2306.16317). Here we keep track of every comparison and its infinitesimal kernel.

## 1. Vertex relations with large minimum support

Adjoin a new isolated vertex with its own color. On the enlarged set $J$ use the linear relation space
$$
 L=\langle(d,1),(w,0)\ (w\in W)\rangle,\qquad D=d+W.
$$
Intersecting with the hyperplane of last coordinate one recovers $D$. This step also ensures that the set is nonempty.

Make seven copies of each vertex, ordered by seven distinct types. Retain the graph edges on the first copies. For each vertex join its first copy to the other six. Give each copy the pair consisting of its type and its original color. On the new set the relations are the vectors in $L$ repeated identically on all seven copies. Every nonzero relation has support at least seven. Comparisons preserve exactly the original data and extend uniquely.

Erase the colors as follows. Subdivide every edge once. At each copy $u$ put three internally disjoint paths to a fresh endpoint $v_u$ with lengths $2,3,4+c$, where $c$ is the positive integer color of $u$. Use a common polynomial alphabet fixed across all structures being compared. Longer names can be given common integer names first, using one dictionary throughout any compositions. Insert zeros at all fresh vertices in the relation space, now denoted $R$. Write $B$ for the resulting uncolored graph and $I$ for its vertex set.

This graph is triangle-free and has minimum degree at least two. The copies are exactly the vertices of degree at least four, since each had at least one neighbor before subdivision. The degree-three vertices are precisely the $v_u$. Following paths with degree-two internal vertices recovers the subdivided edges between copies and the three paths at each copy. Their lengths distinguish the paths, and every edge between copies was simple before subdivision. This proves unique extension and recovery also at this step.

## 2. Recognizing vertices in a list of vectors

In $A=F^I/R$ denote the coordinate images by $a_i$. Take the list
$$
     a_i\quad(i\in I),\qquad a_i+a_j\quad(ij\in E(B)).
$$
It spans $A$. Every six or fewer distinct $a_i$ are independent. In particular the list consists of nonzero pairwise nonproportional vectors, and every linear dependence among three list entries can be checked as though the $a_i$ were a free basis.

The dependent triples of distinct entries are precisely
$$
                   \{a_i,a_j,a_i+a_j\}\qquad (ij\in E(B)).
$$
Indeed every vertex index occurring in a dependence must occur at least twice. With two singleton entries this forces the indicated edge. With one singleton and two distinct edges at least one index occurs just once. With three edges it would require a triangle. Three distinct singletons are independent. Thus each vertex entry lies in at least two dependent triples, and each edge entry in exactly one. A linear map matching the vectors bijectively recovers a graph comparison on the vertex entries, which must carry the relation space $R$ to the other one. Conversely such a comparison induces exactly one matching linear map.

Let $m$ be the length of this list and let $C\subseteq F^m$ consist of evaluations of functionals on $A$ down the list. Coordinate permutations carrying $C$ to the other evaluation space correspond exactly to these same list comparisons, since the annihilator of $C$ is the space of relations of the whole list. All claims persist over extensions. A permutation transporting the extended spaces also transports the base spaces by intersection with the base field.

Every nonzero vector of $C$ has weight at least three. If just one vertex evaluates nontrivially, its incident edges give at least two further nonzero coordinates. If just two do, an edge from one to a third vertex supplies a further one. The remaining case is immediate. This proof works over every extension field.

## 3. One extra slice

Use the matrix space
$$
       \mathcal S=\Delta(C)\oplus FJ_m,\qquad
       \Delta(c)=\operatorname{diag}(c),\qquad J_m=\mathbf1\mathbf1^t.
$$
Take any basis of this space as the ordered slices of the tensor. It is concise since the slices are independent and every diagonal position is active. The choice of basis changes only the presentation in the slice mode.

For $c\ne0$, even adding a multiple of $J_m$ leaves rank at least two. Thus $FJ_m$ is the unique rank-one line. Its column line is $U=F\mathbf1$. The diagonal subspace has the intrinsic description
$$
 \Delta(C)=\operatorname{span}\{M\in\mathcal S :
    \operatorname{rank}M\le m-2,\ U\not\subseteq\operatorname{im} M\}.
$$
Indeed at this rank the diagonal part cannot be invertible. At a zero of that diagonal, the corresponding column of the matrix is a multiple of $\mathbf1$, forcing the coefficient of $J_m$ to be zero under the image condition. Conversely choose a basis of $A$ among the listed vectors and take the dual basis of functionals. Each evaluation vanishes at all but one position of the chosen basis. Since $\dim A\ge3$, its diagonal qualifies, proving the span assertion.

A left-right comparison $M\mapsto PMQ^{-1}$ therefore carries the two summands separately. The paired algebra of the diagonal subspace, given by
$$
             X\Delta(c)=\Delta(c)Y\qquad(c\in C),
$$
consists of equal diagonal pairs. This follows entrywise from independence of any two label vectors. Its primitive idempotents are the paired coordinate projections. Conjugation by $P,Q$ transports these idempotents, so $P,Q$ are monomial with the same permutation. Preserving the column and row lines of $J_m$ now forces **each** monomial matrix to be a scalar times its permutation matrix.

Hence the permutation carries $C$ to the target space. Conversely every such permutation acts simultaneously on rows and columns, and the map in the slice mode is forced because the slices are independent. The only choices are the two scalars in $P,Q$, exactly the freedom of scalar triples of product one in the trilinear convention. This proves the comparison assertion, including its compatibility with composition.

## 4. Infinitesimal rigidity

For a first-order left-right symmetry one has matrices $X,Y$ such that
$$
                    XM-MY\in\mathcal S\quad (M\in\mathcal S).
$$
The slice adjustment is then unique. Evaluating on $\Delta(c)$, all off-diagonal entries
$$
                  X_{ij}c_j-c_iY_{ij}\qquad(i\ne j)
$$
are one common linear function of $c$. It belongs to the span of every pair of coordinate functions on $C$. Choosing three independent coordinate functions and the three pairs among them shows that this common function vanishes. Pairwise independence forces both matrices diagonal. Applying the same test to $J_m$ shows $X_{ii}-Y_{jj}$ is constant for $i\ne j$, whence each diagonal is constant. The infinitesimal symmetries are therefore exactly the scalar triples of sum zero. A paired endomorphism is such an infinitesimal symmetry with one mode zero, with the appropriate transpose and sign on the other modes. This gives the asserted paired algebras.

The construction uses polynomially many vertices and linear dimensions and requires no search for an isomorphism. It transfers the exact number of witnesses modulo scalars. For structures with many isomorphisms the same multiplicity survives. A negative test even on the rigid outputs is a separate question.
