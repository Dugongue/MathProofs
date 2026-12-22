# Factorization, automorphisms and integral forms of surface flag tensors

Consider the simplicial flags of [Tomov, §§5–7](https://hexagonmath.org/pdf/2612.06018v1) from the viewpoint of rank-one lists and tensor restrictions as in [Ganz, §4](https://hexagonmath.org/pdf/2612.02495v1). In a product of different triangulations the shortest dependencies among rank-one points can miss whole factors. We use the shortest supports of **functionals** on these points instead. Their intersections recover a metric, including directions with different numbers of edges. For integral coefficients a second invariant on the same point set completes the classification.

Let $K$ be a finite simplicial triangulation of a connected closed surface. Write $V,E,F$ for its vertices, edges and triangles. Orient simplices and take $a_e$ to be column $e$ of the edge boundary and $b_e$ to be row $e$ of the triangle boundary, viewed as a vector. Put

$$
s_e=a_e\otimes b_e,\qquad
T(K,w)=\sum_{e\in E}w_e a_e\otimes u_e\otimes b_e
$$

with middle basis $u_e$. All weights are nonzero. Write $T(K)$ for unit weights. Products group corresponding slots. Isomorphisms respect the order of the three slots. A restriction applies arbitrary linear maps to the slots. Work over a field unless otherwise stated, and assume orientability or characteristic two through Theorem 2.

## Theorem 1. Factorization under mutual restriction

Form any finite nonempty direct sum of nonempty products of the tensors above. Its equivalence class under restriction in both directions determines the multiset of summands, each specified by its multiset of triangulations up to simplicial isomorphism. Conversely these data suffice. The invariant can already be read from the middle contraction space up to changes of the two outer bases, ignoring unused dimensions.

**Contraction geometry.** For one factor the middle contraction space is $W=\operatorname{span}\{s_e\}$. Its only relation up to scale is $\sum_e s_e=0$. Indeed the matrix of a combination with coefficients $c_e$ is $\partial_1\operatorname{diag}(c_e)\partial_2$. At a face its column vanishes exactly when the three coefficients agree. Face adjacency is connected by paths transverse to edges and avoiding vertices.

Every nonzero rank-one combination has proportional nonzero columns, with common support of size at least two since the columns sum to zero individually in their vertex coordinates. Two vertices in this support span an edge $e$, and only the two incident faces can have nonzero columns. The union of those closed faces is a disk. Paths outside this disk connect the remaining face interiors and can again be made transverse. Thus all coefficients off $e$ agree, since each other edge belongs to a remaining face. Subtracting the constant relation leaves a multiple of $s_e$. The rank-one lines therefore correspond exactly to edges, and no two share either factor line since the endpoint pairs and incident face pairs are distinct.

In a product the contraction space is the grouped product of the $W_i$. Its rank-one lines correspond exactly to words of edges, represented by $s_I=\bigotimes_i s_{e_i}$. Indeed, from a rank-one element $x\otimes y$ contract all but the first copy on each side independently. The two nonzero image spaces $X,Y$ satisfy $X\otimes Y\subset W_1$. Neither can have dimension above one by the absence of shared factor lines. Thus both $x$ and $y$ split off their first factors and contraction there leaves a rank-one element of the remaining product. Induction proves the claim.

In a direct sum ranks add on block diagonal matrices. Thus every rank-one line belongs to a single summand. Within a summand all words are connected by chains of minimal linear dependencies, since each coordinate fiber has the unique relation from that factor. No minimal dependency crosses summands. This intrinsically separates the summands.

**Recovering the product coordinates.** Within one summand evaluate linear functionals on the displayed representatives of all words. The resulting arrays sum to zero on each coordinate fiber. The least nonzero support size is $2^n$ for $n$ factors, and the supports of this size are precisely boxes selecting two labels in each coordinate. For one factor this follows from the unique relation, which permits all zero-sum evaluations. Inductively, slicing in one coordinate gives at least two nonzero slices, each of size at least $2^{n-1}$ in support. Equality forces exactly two opposite slices, each supported on a minimum box. All such boxes occur by tensoring two-point evaluations. Rescaling representatives has no effect on supports.

For two words the intersection of **all** minimum boxes containing both has size $2^d$, where $d$ is their Hamming distance. At a differing coordinate both labels are forced. At an agreeing coordinate only the shared label is forced since there are at least three choices. Hence the rank-one configuration determines the Hamming metric.

The maximal cliques of the distance-one graph are exactly coordinate fibers. Two neighbors of a word obtained by changing different coordinates are at distance two. Parallel classes of fibers are recovered by linking fibers containing opposite edges of induced four-cycles and taking transitive closure. Indeed, in such a square the first two steps change distinct coordinates, and the other route between the opposite vertices must change the same two in reverse order. Conversely a fiber can be moved along any other direction by such squares. Thus any induced permutation of the words permutes directions and then acts by a separate bijection of labels in each direction. After aligning directions this follows because the output in a coordinate is constant along all other directions.

**Reading the triangulations.** On a fiber the two outer factor lines are exactly the original $a_e,b_e$ lines tensored with fixed nonzero vectors. Their independence data recover the labeled primal and dual graphs. Here are details. Coherent orientations or characteristic two give the two incidence representations, up to signs. Forests are independent by leaf removal and cycles are dependent. Each graph is simple, has at least four vertices and stays connected after deleting any two or fewer vertices. For the primal graph remove the full subcomplex on those vertices, consisting of points or a closed edge. The connected complement retracts to the induced remaining complex by normalizing the remaining barycentric coordinates. For the dual graph remove the corresponding closed triangles. Two disjoint triangles have disjoint disk neighborhoods, and triangles meeting along an edge or vertex have a common disk neighborhood arbitrarily close to their union. In the vertex case thicken that vertex first and attach the two remaining portions along disjoint arcs. Paths between prescribed remaining face interiors can detour around the disks and avoid vertices.

Minimal sets whose deletion drops incidence rank are exactly bonds, by the forest rank formula. A bond separates two connected sides. If both contain edges, the remaining edges split into two nonempty classes with no cycle meeting both. For a vertex star, the remaining graph on the other vertices stays connected after any one vertex deletion. Thus any two adjacent remaining edges lie on a cycle by joining their other endpoints away from their shared vertex. Chains of adjacent edges exclude such a split. This characterizes the vertex stars, recovering both graphs with the same edge labels. A dual star specifies the edges of a face and primal stars specify their endpoints. This also shows that each recovered label bijection comes from a unique simplicial isomorphism.

Finally the support in a slot is the span of contractions against the other slots. Any restriction sends each original support onto a space containing the resulting support. Mutual restriction therefore forces equal dimensions and isomorphisms on supports. Removing unused coordinates preserves the contraction geometry. Conversely triangulation isomorphisms yield basis changes allowing orientation signs, and nonzero weights can be absorbed in the middle basis. This proves Theorem 1. $\square$

## Theorem 2. Full automorphism group on supports

Replace each slot by its support. For a single product, its automorphism group over $k$ is

$$
(k^\times)^2\times
\prod_{[K]}\left(\operatorname{Aut}(K)^{r_K}\rtimes\mathfrak S_{r_K}\right),
$$

where $r_K$ counts factors of type $K$ and the symmetric group permutes copies. For a direct sum, take the product of these groups over summands and extend by permutations of identical summands acting on the corresponding groups. These descriptions use choices of identifications with representatives.

**Proof.** Normalize weights to one. The outer actions of a tensor automorphism preserve the contraction space and hence induce exactly the kinds of permutations classified in Theorem 1. Each such permutation lifts compatibly with composition. Use the natural maps on vertices and oriented faces, the unsigned permutation on edges since the two edge orientation signs cancel, and ordinary swaps of factors or summands. These maps preserve supports.

After removing this action the outer maps fix the two factor lines of every word individually. The first map scales each first vector in a summand by the same scalar. Indeed vary one coordinate along the three edges of a triangle, keeping the other coordinates fixed. Their first vectors have a unique relation with all coefficients nonzero, forcing equal scalings. Triangle adjacency and successive coordinate changes propagate equality. On the paired vectors $s_I$ the product of the two scalings is constant along every fiber by its unique relation and therefore constant on a summand. The last map is consequently scalar there too. Both sets of vectors span their respective supports because the middle labels are independent before compression.

On the middle support the contraction map from its dual is injective by definition. Thus the middle map is uniquely forced and acts on each summand by the inverse product of the two outer scalars. These actions exist for every scalar pair. Within each summand they commute with the geometric lifts, and exchanging summands permutes their scalar pairs. This gives the claimed group. $\square$

## Theorem 3. Complete integral classification with arbitrary weights

Take products over the integers of orientable surface tensors in their original vertex, edge and triangle lattices, with arbitrary nonzero integral weights. For each factor define

$$
h_e=\gcd\left(|w_e|,\operatorname{lcm}_{f\ne e}|w_f|\right).
$$

Two products are integrally isomorphic exactly when their factors can be matched by simplicial isomorphisms so that after relabeling there are positive rational numbers $r_i$ satisfying

$$
h'_{i,e}=r_i h_{i,e}\quad\text{for every edge in factor }i,
\qquad \prod_i r_i=1.
$$

Thus only a global redistribution of scalar content between factors remains after the individual weights are reduced to $h$.

**Proof.** The integral contraction image for one factor is generated by $w_e s_e$. To obtain $d s_e$ the coefficients must be $d\mathbf1_{f=e}+t$ for a common integer $t$ by the sole relation. Divisibility by the weights is possible exactly when $h_e\mid d$, by the two congruences on $t$ modulo $|w_e|$ and the least common multiple of the others. Thus this image is equally generated by $h_e s_e$.

In the product the intersection of the contraction lattice with the rational line of $s_I$ is exactly

$$
\left(\prod_i h_{i,e_i}\right)\mathbb Z s_I.
$$

Tensoring shows inclusion of the right side. Conversely the multiplier of an integral point on this line is integral by a unit entry. For a prime $p$ choose in each factor an edge $f_i\ne e_i$ with $v_p(w_{i,f_i})\ge v_p(h_{i,e_i})$. The difference of coefficients at $e_i,f_i$ is well defined on the rational span by the sole relation. Tensor these functionals. On $s_I$ the value is one, while on every weighted generating word it is divisible by $p^{\sum_i v_p(h_{i,e_i})}$. This proves equality for all primes.

An integral isomorphism induces the matching of Theorem 1 over the rationals. Its outer maps take each $s_I$ to the corresponding primitive vector up to sign since unimodular maps preserve primitivity. The word contents must agree. Varying one label at a time gives the stated ratios and multiplying them gives one.

Conversely the geometric outer maps identify the contraction lattices since they are generated by the word contents times the corresponding vectors. The two contraction maps from the middle duals are surjections onto this same free lattice. The domains have the same rank by the matching. Lift a basis of the image into each domain and complete by bases of the kernels, possible since the sections split the surjections. The resulting unimodular identification intertwines the contractions, hence by duality gives the required middle basis change. $\square$

## Theorem 4. A characteristic obstruction for nonorientable surfaces

There are two nonisomorphic triangulations of the real projective plane whose unit flag tensors are isomorphic over **every** field of characteristic different from two. They remain distinguishable over every field of characteristic two, even under mutual restriction after multiplication by the same nonempty product of closed surface tensors.

**Proof.** On labels $\infty,0,1,2,3,4$ use the ten triangles

$$
\{\infty,i,i+1\},\qquad \{i,i+1,i+3\}
\quad(i\in\mathbb Z/5).
$$

Each pair occurs twice, as is seen by separating consecutive and diagonal pairs in the pentagon. Every vertex link is a simple two-regular graph on five vertices and hence a cycle. The connected closed surface has Euler characteristic one, so is the real projective plane by surface classification. Take as second labeled complex its image under swapping $\infty$ and $0$. They differ, for instance the face $\{\infty,1,2\}$ would have to come from $\{0,1,2\}$, which is absent.

Mark four common faces in both complexes, in the order

$$
\{\infty,0,1\},\quad\{\infty,0,4\},\quad
\{1,2,4\},\quad\{1,3,4\}.
$$

In each face insert a vertex joined to the three corners. Repeat inside the new triangle containing a designated original edge and the latest vertex, until the numbers of inserted vertices in the four faces are respectively two, three, four and five. Use designated edges $\{\infty,1\},\{\infty,4\},\{1,4\},\{1,4\}$ respectively. These subdivisions preserve the surface and produce identical labeled graphs in the two constructions.

The original vertices are recognized by degree at least five, since every new vertex has degree three or four. The new vertices induce four paths of distinct orders, so each path is preserved individually by any isomorphism. Its old neighbors recover the marked triple, and the two old vertices adjacent to every path vertex recover the designated edge. The first two designated edges fix their common vertex $\infty$ and then $1,4$ individually. The marked triples now fix $0,2,3$. Thus all old labels must be fixed, impossible since the differing unmarked face remains.

Over a field of characteristic different from two the projective plane has zero first and second homology, by the cellular chain complex with a degree-two boundary. Therefore in either subdivision the face boundary embeds the face space isomorphically onto the same cycle space of the common graph, using identical edge orientations. The two boundary matrices differ by an invertible right factor. Its transpose on the third slot identifies the tensors. In characteristic two the final assertion follows by multiset cancellation in Theorem 1. $\square$
