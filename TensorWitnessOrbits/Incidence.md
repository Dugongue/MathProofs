# Realizing graph automorphisms as the residual group

For every finite field we construct a family of absolutely indecomposable three-tensors with all three adjoint algebras split commutative semisimple and all part multiplicities one. The ordinary and special-linear residual groups in [the record bound](../TensorAmbiguityAndWidths/Dimension.md) both realize the entire automorphism group of the input graph, with its natural comparison torsor. This also gives an exact counting reduction in both conventions.

The underlying correspondence between bipartite graphs and their spaces of matrices supported on edges is classical in this setting. See [Li, Qiao, A. Wigderson, Y. Wigderson and Zhang, Connections between graphs and matrix spaces](https://arxiv.org/abs/2206.04815). We give the full argument needed for the kernel quotient, determinant constraints and the witness counts.

## 1. A frame with no additional symmetries

Let $X$ be a simple graph on $n\ge1$ vertices. Add two new vertices $a,b$ and join each old vertex to both. Add three internally disjoint paths from $a$ to $b$ of lengths $3,4,5$, with new internal vertices. Along the length-five path also join $b$ to the vertex at distance two from $a$ along that path. Denote the result by $Y$.

The two new endpoints have degrees $n+3,n+4$. All old vertices have degree at most $n+1$, and internal path vertices have degrees two or three. The endpoints are identified in order, and the old vertices are exactly their common neighbors. On removing the endpoints and the old vertices one sees paths of distinct sizes oriented by adjacency to $a$. Thus every isomorphism of the old graphs extends uniquely and there are no further comparisons. The graph $Y$ is connected, has minimum degree at least two, and has two vertices of consecutive degrees.

Write $U$ for its vertices, $V$ for its edges and $I\subseteq U\times V$ for incidence. Put $u=|U|$, $v=|V|$. Define the trilinear form
$$
                 T_X(x,y,z)=\sum_{(i,j)\in I} x_i y_j z_{ij}
$$
in dimensions $u,v,2v$. It is concise by testing basis vectors, with all dimensions linear in the size of the explicit vertex and edge lists. Pairs mismatching these dimensions are immediately distinguished.


## 2. The three algebras and all comparisons

The neighborhoods on either side of $I$ are pairwise incomparable for inclusion. Two distinct edges are distinct two-element sets. For two vertices, at most one edge contains both, whereas each vertex has degree at least two.

A pair of endomorphisms $A,C$ in the first and third slots satisfying $T_X(Ax,y,z)=T_X(x,y,Cz)$ has $A$ diagonal. A nonzero $A_{ir}$ forces every edge incident to $i$ to be incident to $r$, by testing $z$ on $(i,j)$ and $x$ on $r$. Conversely every diagonal works and forces the same diagonal value on all $(i,j)$ over $i$ by coefficient comparison. The second and third slots give the analogous algebra on $V$. For the first and second slots, compare the coefficients of each $z_{ij}$ separately. Both matrices are diagonal with equal values on incident indices. Connectivity makes them scalar. Thus the three algebras are
$$
                  k^U,\qquad k^V,\qquad k.
$$
Their simultaneous parts are the coordinate lines. The centroid, consisting of triples whose three individual insertions give the same form, consists only of common scalars. This remains true over every extension field. A nontrivial direct sum would give a nonscalar centroid idempotent by projection, proving absolute indecomposability.

Any comparison carries these algebras to their counterparts by conjugation, permuting their primitive idempotents. It therefore permutes the lines on the first two spaces and the simultaneous lines in the third. The latter are nonzero exactly on incidences. The permutations are precisely incidence isomorphisms, hence graph isomorphisms since the endpoints determine each edge. Conversely each such permutation comparison may be followed or preceded by the independent scalings
$$
        \alpha_i,\qquad \beta_j,\qquad(\alpha_i\beta_j)^{-1}
                    \quad ((i,j)\in I).
$$
Coefficient comparison shows these are all choices. Call the scaling group $D'$. The projected permutations are faithful on the first slot because edges are determined by their endpoints, on the second by incomparable vertex neighborhoods, and on the third by absence of isolated points. Consequently every single-slot kernel lies in $D'$. The scalings with all $\beta_j=1$ or all $\alpha_i=1$ already generate $D'$, proving $D'=K_1K_2K_3=D$.


## 3. Every determinant triple lifts

The image of $D$ on determinants is
$$
 \left(\prod_i\alpha_i,\quad\prod_j\beta_j,\quad
        \prod_i \alpha_i^{-\deg(i)}\prod_j\beta_j^{-2}\right).
$$
The first two coordinates can be set arbitrarily. Multiplying the two scalars at consecutive degrees by $t,t^{-1}$ changes just the last determinant by $t$ or $t^{-1}$. Thus every permutation comparison realizes every determinant triple, with the same number of lifts. In particular, with $G$ the ordinary stabilizer and $G_0$ its special-linear subgroup, there are isomorphisms
$$
      G/D\ \simeq\ G_0/(D\cap G_0)\ \simeq\ \operatorname{Aut}(X).
$$
The quotient using the product of the **special-linear** slot kernels alone may be different. Here we use precisely the intersection in the ambiguity bound.

For fixed matching dimensions, writing $b=|\operatorname{Iso}(X,X')|$, the exact counts are
$$
                  b(q-1)^{u+v},\qquad b(q-1)^{u+v-3}
$$
for ordinary and prescribed determinants respectively. All claims concern linear changes of basis over the given field.

Taking $X$ complete gives $n!$ distinct records even for the refined verifier of the three-adjoint theorem. The bit length is polynomial in $n$ over any fixed field. Thus neither the numerical index nor the number of words of that particular verifier admits a universal polynomial bound. In [Permutations, Section 2](Permutations.md), use just the vertex factors $U$. They determine the edge factors by incidence. For complete $X$ the first round removes the entire symmetric group on the old vertices, leaving **one** word. This works after arbitrary basis changes, with no frame supplied.

## 4. A two-way comparison

There is also a promise reduction in the reverse direction on **all** instances obtained by independent basis changes from this construction, at any one fixed finite field. Recover the two sets of primitive idempotents and join a pair if the corresponding product on the third space is nonzero. These products are exactly the incidences. One can split each algebra deterministically by the simultaneous eigenspaces of its basis acting by multiplication, since it is a product of copies of the fixed field. Each resulting line contains a unique nonzero idempotent. This yields a simple graph via edge endpoints. It determines both comparisons, because every isomorphism can achieve every determinant triple even after changing the input bases.

Thus on this family, a FewP placement for either comparison is equivalent to GI in FewP, with the same ambiguity bound up to the polynomial change of input length. The reverse reduction is on the promised domain and need not recognize it. Neither this equivalence nor the factorial example rules out a different polynomial-ambiguity verifier.


## 5. A larger class equivalent to graph isomorphism

The reverse direction extends far beyond graphical matrix spaces. Use the part notation in [Permutations, Section 1](Permutations.md). Suppose all three adjoint algebras of a concise input are semisimple, and for every nonzero part
$$
                         |L|^m\le (2+N)^c
$$
with a fixed $c\ge1$. The dimensions of the **matrix factors** have no bound beyond the input size. There is no bound on the number of factors or incidence degrees. Their centers may be nonsplit. Here $N$ is total bit length and the two inputs use the same explicit field.

**Theorem.** On this class ordinary comparison reduces by a deterministic polynomial-time many-one reduction to GI. Both ordinary and prescribed-determinant exact counts are computable in deterministic polynomial time with GI queries. In particular for each fixed field the ordinary decision problem on this class is equivalent to GI under polynomial-time many-one reductions, and the special-linear problem is equivalent under polynomial-time Turing reductions. The statement of equivalence uses the family of Sections 1–4, padding the initial graph by a fixed number of uniquely removable vertices if necessary for finitely many small lengths.

**Proof.** Compute the adjoints by linear equations. All matrix coordinates needed below are obtainable deterministically in polynomial time on this promise. Here are details to distinguish this use from one involving unique witnesses. The radical is zero. Compute the centers by commutation and split them using their $q$-power fixed algebras. Apply the corner construction in [Dimension, Section 5](../TensorAmbiguityAndWidths/Dimension.md) to each simple factor. The finite-field polynomial factorizations in that construction are deterministic here, even in auxiliary fields much larger than $q$. For a finite field $F$ of characteristic $p$ and a polynomial $f$ over it, take the $\mathbb F_p$-linear fixed space of $p$-th powering in $F[x]/(f)$. On each primary factor the fixed values are just the prime field, since the residue value is in $\mathbb F_p$ and a fixed nilpotent vanishes. Thus the simultaneous eigenspaces of multiplication by its basis, testing the $p$ scalars, separate the primary factors. Equivalently take successive gcds with the basis elements minus each scalar. On a single primary power remove repetitions by the derivative and gcd, taking $p$-th roots when the derivative vanishes. This is the prime-field version of [Berlekamp splitting](https://math.berkeley.edu/~berlek/poly.html). The characteristic is polynomially bounded, and all auxiliary field degrees are polynomial. The corner construction needs only these factorizations, integer factoring for the small matrix dimensions by trial division, and linear algebra.


Build a colored relational structure of bounded arity. Use separate sorts for slots and pairs, with all types and natural coordinate indices named, but no individual names for isomorphic simple factors.

* Give each matrix factor a point colored by its pair, matrix size and center degree. Attach its center field with addition, multiplication, and the elements of the common base named. These tables have polynomial length since each factor occurs and each center embeds in an occurring $L$.
* Give each part a point attached to its two factors. Attach its field $L$ with field operations and the two embeddings of the centers. These two maps determine the field identification if one exists, since the images generate $L$. The kernels of the quotient maps from the tensor product distinguish the parts for a fixed pair of factors.
* Attach one copy of the vector set $L^m$ to each part. Include addition and scalar multiplication as relations. Their isomorphisms are exactly the invertible semilinear maps with the given field identifications.
* For every triple of vector points, one per slot, record as its color the array of form values over all choices of natural coordinate in the three parts. A vector at natural coordinate $j$ means its insertion in that copy of the multiplicity module and zero elsewhere. Use the fixed matrix units to order coordinates. These arrays have polynomial length even when the natural modules are large. Compress the colors jointly on the two sides by equality.

A normalized comparison induces precisely such a structure isomorphism. Conversely each structure isomorphism supplies the normalized map on each part by repetition of its multiplicity map. These together are invertible. The last test on triples proves equality on spanning sets and hence on the whole trilinear form. The natural-coordinate repetitions are essential here. They enforce the normalization while requiring no enumeration of the full natural module. There is no strict correction because the radicals vanish. Every ordinary comparison can be normalized by pair units, proving the decision reduction.

For completeness encode the tables by a graph with colored vertices for points, tuples and argument positions, joining each tuple to its entries through those position vertices. Include each relation tuple only once. A point isomorphism extends uniquely. Colors reduce to ordinary GI by attaching distinct numbers of private leaves, at least two, according to color, so original vertices are recognized by degree. When computing automorphisms use the induced action on the original points only.


Use GI with individualizations to obtain one isomorphism if possible, and generators of the source structure automorphism group. For each successive source point try all images fixing the preceding points, completing each feasible map greedily. The representatives generate by cancellation. This gives exactly the normalized self-comparisons, faithfully represented as permutations. Compute their order by orbit-stabilizer and their determinant image by traversing the at most $(q-1)^3$ values on the explicit induced linear maps. A reference comparison translates this image, with equal fiber sizes. Include the fixed coordinate changes.

Let $P$ be the product of the three adjoint unit groups and $P_c$ the product of the scalar groups of their matrix factors. The determinant image of $P$ is generated for each factor by taking a norm parameter in $k^\times$ to the two signed powers given by the numbers of its natural modules at the incident slots. This follows by restriction of scalars and the inverse action at the second slot. Norms are surjective, so these images and the equal fiber sizes are computable by enumeration in the base field. Convolve the two determinant counts and divide by $|P_c|$. Indeed each actual comparison can be written as a normalized comparison times a member of $P$ in exactly $|P_c|$ ways, since the normalizing constraint on the pair units prescribes one inner automorphism per factor. Group orders use the finite general linear order formulas. This gives the exact counts, proving the theorem. $\square$

In particular, putting GI in FewP would put ordinary comparison on this entire semisimple class in promise FewP. The Turing reduction for prescribed determinants on this larger class alone does not give that implication for special-linear comparison. The direct equivalence of Section 4 gives it for the incidence family.

