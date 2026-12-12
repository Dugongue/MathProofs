# Prescribing determinants with movable blocks and graph flows

This is an informal proof of a same-field polynomial-time many-one reduction on a class of tensors. The issue is how to impose a determinant when a transporter can permute many summands. The construction handles large permutation groups without listing their elements or using an adaptive stabilizer chain. The unrestricted special-linear tensor isomorphism question remains open.

## 1. Statement

Let $k$ be a field with effective arithmetic, let $N$ be the explicit input length, and let $E/k$ be a common explicitly represented extension of polynomial degree. It suffices throughout to take $k$ a fixed finite field and to have polynomial-time arithmetic. Let the input consist of a pair of three-tensors, together with a desired determinant in $k^\times$ for each of the three mode maps. The ordinary tensor action is covariant in each mode. A dualization inverts the associated prescribed determinant.

For each mode $V$ suppose we are given a surjection over $E$

$$
 \rho:U=\bigoplus_{i\in I} U_i \longrightarrow E\otimes_k V
$$

and a connected simple graph $\Gamma$ on $I$. Assume that the maximum graph degree, the dimensions $r_i=\dim_E U_i$, and $\dim_E\ker\rho$ are each $O(\log N)$. The list is of polynomial length. There are corresponding data for the target, denoted by primes. A lift of a mode map $g$ is a blockwise isomorphism $P:U\to U'$ for a graph isomorphism $\pi:I\to I'$ satisfying

$$
 P U_i=U'_{\pi(i)},\qquad \rho'P=(1\otimes g)\rho. \tag{1}
$$

**Theorem.** Existence of one ordinary tensor transporter with the three prescribed determinants and lifts in all three modes reduces to one ordinary three-tensor isomorphism instance over $k$ of polynomial size. In particular, if polynomial-time intrinsic constructions from the raw tensors produce such data admitting lifts of every transporter, this is a reduction for prescribed determinants on the raw class. No correspondence of the vertices is supplied. The extension may be large, and the individual blocks need not descend to $k$.

The direct decomposition case has zero kernel. The allowance of a kernel includes projective frames with logarithmically many redundant vectors. Section 5 supplies a raw class with exponentially many possible permutations.

We use the fixed-size tensor-system compiler of [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135), which takes a fixed number of tensors of order at most three, allows duals and repeated vector spaces, and gives an equivalent ordinary three-tensor comparison in polynomial time. We detail the packing to keep this number fixed. In particular graph degree is allowed to grow logarithmically.

## 2. A product over an unordered set

Suppose we have a connected simple graph $H$ with a line $D_v$ over $E$ at each vertex, each equipped with a basis for writing coefficients. These bases are coordinates only. A proposed isomorphism permutes the lines along a graph isomorphism and acts with multipliers $z_v$. We want to enforce

$$
 \prod_v z_v=c
$$

for a specified $c\in E^\times$. The line multipliers may already be tied to unknown maps elsewhere in a tensor system.

Give each oriented edge $(v,w)$ a line with multiplier $t_{vw}$. Require

$$
 t_{vw}t_{wv}=1,\qquad
 \prod_{w\sim v} t_{vw} = z_v\, a_v/b_{\pi(v)}
 \tag{2}
$$

where $a_v,b_{v'}$ are nonzero constants with $\prod b_{v'}/\prod a_v=c$. No order or distinguished vertex is required of the isomorphism. In fact the constants may be concentrated arbitrarily in the chosen coordinates. Multiplying the equations gives the desired product. Conversely for any given isomorphism satisfying that product, put the edge variables off a spanning tree equal to one. Remove leaves successively, setting the unique remaining edge multiplier to satisfy the leaf equation and its reverse to the reciprocal. The final equation is automatic. The spanning tree is used only to prove existence.

To impose (2) with bounded arity, pair the two lines of each unoriented edge by the usual multiplication into a coordinate line that moves with the edge with multiplier one. For each vertex take the commutative algebra

$$
 B_v=E[x_{vw}: w\sim v]/(x_{vw}^2:w\sim v).
$$

Include multiplication, and identify the degree-one coordinate lines with the oriented edge lines having tail $v$. This forces the image of every squarefree monomial. In particular the full product line has multiplier $\prod_{w\sim v}t_{vw}$, in every characteristic, with no sign or factorial. Identify this product line with $D_v$ by mapping the full product to $a_v$ times the chosen basis in the source and $b_{v'}$ times the basis in the target. This gives exactly the second equation of (2). The convention at an isolated vertex is the empty product one. Conversely every assignment satisfying (2) extends to all these algebra maps. Dimensions are at most $2^{\deg_H(v)}$.

## 3. The sign and the block determinants

First suppose $U$ has a block decomposition and we want to impose $\det_E P=c$. Choose independent orders of the source and target blocks and bases within each block. Use their concatenations as coordinate systems. The determinant is

$$
 \det P=\prod_i \det P_i \cdot
 \prod_{i<j,\ \pi(i)>\pi(j)}(-1)^{r_i r_j},
 \qquad P_i:U_i\to U'_{\pi(i)}.
 \tag{3}
$$

Indeed exchanging the positions of blocks of sizes $s,t$ makes $st$ elementary exchanges.

Use a graph $H$ on unordered pairs of vertices of $\Gamma$ **with repetition**. It is the quotient of the Cartesian square by exchanging the coordinates. Move along one edge in one coordinate and then forget the order. Delete loops and duplicate edges. It is connected by moving both coordinates along paths, and its maximum degree is at most twice that of $\Gamma$.

At a vertex $\{i,i\}$ take $D_{\{i,i\}}=\bigwedge^{r_i}U_i$. Form the entire exterior algebra of each block, with multiplication and the inclusion of its degree-one space. The total dimension is $\sum_i 2^{r_i}$. The map is forced on every product, so its top multiplier is $\det P_i$ in the associated top bases. At a vertex $\{i,j\}$ with $i\ne j$ take a line generated by ordered symbols subject to

$$
 [j,i]=(-1)^{r_i r_j}[i,j].
$$

Use $[i,j]$ for $i<j$ as its coordinate basis. Map the two corresponding ordered-pair coordinate idempotents linearly to the two symbols. That linear map forces the multiplier to be exactly the corresponding inversion factor in (3). It is consistent because block dimensions are preserved. This also works in characteristic two. Applying Section 2 to $H$ now imposes the full determinant of $P$.

### Accounting for a relation space

For (1) put $K=\ker\rho$. Choose a basis of $K$ and arbitrary lifts of the specified original basis of $V$ to $U$. In the concatenated block basis, write $c_U$ for the determinant of the matrix formed by the kernel basis followed by these lifts. Define $c_{U'}$ likewise. Then

$$
 \det P=\frac{c_{U'}}{c_U}\det(P|_K)\det_k g. \tag{4}
$$

This follows by writing the map in the two adapted bases. Include the kernel injection and the exterior algebra of $K$ to get its determinant line. Its dimension costs $2^{\dim K}$. If $K=0$ use the trivial multiplier one.

To impose $\det_k g=d$, choose one vertex $v_0$ of $H$ in the source and try every possible target image $v'_0$ of this vertex. This is a polynomial list for each of three modes. In each branch mark the correspondence and replace $D_{v_0}$ by its tensor product with the dual kernel determinant line, likewise on the target. The multiplier is divided by $\det(P|_K)$, imposed by the natural bilinear evaluation to the old line. Now impose the product $d c_{U'}/c_U$ by Section 2. Every true lift chooses a branch. Conversely any passing branch gives the required mode determinant by (4). The guess is unnecessary when the kernel is zero.

## 4. Packing and disjunction

Here are implementation details for a single branch.

* Include the original tensor and its three mode spaces over $k$. Pin $E$ pointwise by its multiplication and a basis fixed by a shift and its first vector. On every extended space include the scalar action of $E$. The inclusion $V\to E\otimes_k V$ forces the map $1\otimes g$. All $E$-linear and $E$-bilinear maps used above are in particular $k$-linear and $k$-bilinear. Nothing requires independent scalar variables on the edges to be rational over $k$.
* For each finite index set $S$ use the coordinate algebra $E^S$ with multiplication. Its $E$-algebra maps permute the coordinate idempotents with multiplier one. An index function $S\to T$ is recorded by pullback $E^T\to E^S$. Include the sets of graph vertices, oriented incidences and ordered and unordered pairs, with the natural endpoint, reversal, quotient and diagonal maps. Include incidences of $H$ in the same way. For instance the ordered pairs have their two endpoint maps and every such pair is uniquely specified by the endpoints. The unordered pairs have their quotient map from ordered pairs. These maps force exactly the induced permutations. A mark of one index uses the corresponding idempotent. For a direct sum over $S$, use the action of $E^S$ by projections to force maps to match summands. Distinct dimensions can also be recorded as colors by a single map to a pinned coordinate algebra of colors.
* Use one direct sum for each kind of space, and one blockwise map for each kind of map. For example take $\bigoplus_v B_v$ with componentwise multiplication, the inclusion of all outgoing lines into it, and the linear map from the sum of the determinant lines to the sum of the product lines inverse to the identifications of Section 2. Edge reversal pairings use a single bilinear map on the sum of all oriented edge lines with values in the coordinate algebra of unoriented edges, zero on all pairs except opposite orientations. Use the same packing for the exterior algebras of the $U_i$. The sign lines on distinct pairs are forced by a single linear map from the ordered distinct-pair coordinate algebra. The diagonal and off-diagonal sums embed separately into the vertex line sum. For the distinguished vertex modification, identify the unchanged lines on the complement by one linear map extended by zero, and impose the stated evaluation at the marked vertex on its own summand.
* Include (1) as linear maps and include the kernel injection. If dimensions, graph counts or other necessary sizes differ, reject the branch before compiling.

Thus the number of spaces and tensors is bounded independently of $N$. All dimensions are polynomial by the degree and block-size bounds. The three modes share the original transporter, so the determinants are simultaneous.

For completeness the polynomially many branches can be joined into one ordinary comparison. Represent an ordinary tensor as a bilinear map by dualizing its first two spaces. Given two such maps $x,u$, encode the ordered pair by a triangular associative unital algebra $C(x,u)$ with six diagonal copies of $k$. Use corners $(1,2),(2,3),(1,3)$ for the first two input spaces and the output of $x$, with their product given by $x$. Use $(4,5),(5,6),(4,6)$ similarly for $u$. Add one scalar corner $(3,4)$ and set all other off-diagonal products to zero. The diagonal acts by the indicated endpoints. Positive mode sizes can be assumed by handling trivial comparisons separately.

The off-diagonal ideal has cube zero and is the radical since its quotient is $k^6$. An algebra isomorphism permutes the six diagonal idempotents modulo the radical. It can be adjusted by inner conjugation to respect them exactly. In fact for two ordered complete systems $e_i,f_i$ agreeing modulo the radical, $\sum_i f_i e_i$ is a unit congruent to one and intertwines the systems. The nonzero corner graph has a unique topological order, so the permutation respects the order. The corner maps therefore implement exactly the two original comparisons independently. Moreover every central idempotent is diagonal by commutation with the diagonal idempotents, and constant on this connected graph. Thus $C(x,u)$ is centrally indecomposable.

To implement $[x\simeq y]\ \lor\ [u\simeq v]$, compare

$$
 C(x,u)\times C(y,v)
 \quad\text{and}\quad
 C(x,v)\times C(y,u).
$$

Matching the two central factors in either of the two ways is exactly the required disjunction. Use their multiplication tensors. Indeed any isotopy $F(a)G(b)=H(ab)$ of unital associative algebras gives an algebra isomorphism. Both $F(1)$ and $G(1)$ are units by invertibility of the corresponding multiplication maps, and $a\mapsto H(1)^{-1}H(a)$ is multiplicative by substitution. The converse is immediate. At every level the dimensions grow at most by a constant times the sum of the previous dimensions plus a constant, so a balanced tree for a polynomial list remains polynomial. This proves the theorem.

## 5. A raw class with many movable blocks

Let $\Gamma_0$ be a connected simple bipartite $d$-regular graph with $d=O(\log N)$, no two vertices on the same side having the same neighborhood. Consider the orbit of

$$
 T_{\Gamma_0}=\sum_{(u,v)\in E(\Gamma_0)}
    x_u\otimes y_v\otimes z_{uv},
$$

with separate bases for the left vertices, right vertices and edges. We explain how to recognize the required structure on arbitrary raw input, without knowing the graph or any of these bases. Work over a fixed finite field and take $E=k$.

Contract the last mode to get the image $S\subseteq X\otimes Y$, requiring injectivity from the dual last mode. Solve for the algebra

$$
 L_X=\{M\in\operatorname{End}(X):(M\otimes 1)S\subseteq S\}
$$

and similarly for $Y$. In the graph presentation, a matrix entry from $u$ to $w$ can be nonzero precisely when $N(u)\subseteq N(w)$. By regularity and distinct neighborhoods this means $u=w$. Thus both algebras are the full diagonal algebras in the hidden bases. Recover the joint eigenlines by successive eigenspace decompositions of linear bases of the algebras, testing all field scalars. Require full diagonal algebras on the resulting line decompositions. Expand the tensor in these two line bases and take the nonzero coefficient vectors in the third mode. Require those vectors to form a basis, and check the graph conditions on the support. This gives a presentation of precisely the required kind. Different choices of line representatives rescale the third vectors, preserving their lines. All three line systems are carried by any tensor transporter, since the first two algebras are intrinsic and the third lines follow by expansion.

For each vertex side, join vertices at distance two in $\Gamma_0$ if that graph has logarithmic degree. An alternative that always works under our stated bound on $d$ is to use the **whole** graph for each side and put a zero-dimensional block at each vertex of the opposite color. A zero block contributes exterior degree zero with multiplier one. Use the line graph on the edge mode, which has degree at most $2(d-1)$ and is connected. All kernels are zero. The theorem now gives one ordinary TI comparison for arbitrary prescribed determinants on this raw class.

The group of candidate permutations can be exponential even at degree three. For each of $t\ge3$ indices in a cycle take two disjoint copies of the cube graph on binary triples with a fixed edge deleted in each. At each index add one new vertex of each color. Connect each new vertex to the two deficient vertices of the opposite color in its own copies. Connect the new left vertex at each index to the new right vertex at the next index. This is connected and cubic. The original cube has distinct neighborhoods on each side. The deficient vertices now see their new neighbor, and distinct copies have disjoint internal neighbors. The new vertices see two different copies, which proves the required distinctness throughout. Swapping the two copies independently at each index gives at least $2^t$ permutations. Each such single swap exchanges four pairs of vertices on each side and thirteen pairs of edges, since a deleted-edge cube has eleven internal edges and two links to the new vertices. Consequently even when both vertex signs are positive the edge sign can be negative in odd characteristic.

This application serves to illustrate recovery and the need for the permutation factor. The general theorem allows much more than these particular graph tensors. It only needs the small blocks and their connected auxiliary graphs, together with (1) for the underlying maps. No procedure producing these data for all tensors is asserted.

## 6. A single comparison for an arbitrary network of determinant relations

One can remove the guesses of Section 3 and combine many determinant calculations, including cyclic dependencies. This also permits large relation spaces. We give a precise sufficient test.

### Exporting a product to a moving line

Let $W$ be one additional line with unknown multiplier $w$. To require $\prod_v z_v=w$, take a separate copy of the flow equations for **every** possible root $r$ of $H$. In the copy for $r$ use the original multiplier lines at $v\ne r$ and $D_r\otimes W^*$ at $v=r$. Set all constants to one. Index the copies by pairs $(r,v)$, requiring the same graph isomorphism on both coordinates. The line at $(r,r)$ is tied to $D_r$ by bilinear evaluation against $W$. The copied lines off the diagonal are linked by identity maps on each copy, using the direct sum map from copies to originals. Include separate edge variables in every copy. A single assignment of the original multipliers admits this whole system precisely when the product equals $w$, by the spanning tree argument independently in each copy. No root has been distinguished.

The size increases by a factor at most $|H|$. Multiple graphs may now move as entire components under an unknown permutation of a family of graphs. Give every graph its own output line moving with it. All constructions preserve the graph index, by including the map to that index on vertices, incidences and copies. This permits nested products without any duplication of lower-level systems. Each output line is shared wherever needed.

### A lattice criterion over finite fields

Let $E$ be finite. Consider a polynomial-size system of auxiliary $E$-spaces $U_i$ with specified bases, including the scalar extensions of the three original spaces. The indices may be permuted by isomorphisms, with the three original indices individually marked. Include polynomially many relations of the following fixed kinds. All relations are actual maps or decompositions, so isomorphisms carry the displayed data on the source to their counterparts on the target.

1. A space $U_i$ of dimension $O(\log N)$.
2. A short exact sequence $0\to U_a\to U_b\to U_c\to0$.
3. A bilinear map identifying $U_b$ with $U_a\otimes_E U_c$.
4. An isomorphism $\bigoplus_{j\in J}U_{i(j)}\to U_b$, with a connected graph on the occurrences $J$ of maximum degree $O(\log N)$. The summand dimensions may be arbitrary. Each occurrence has its own index in $J$, allowing repetitions of a space.

Use the free integer lattice on the source indices with vectors $e_i$. For the respective relations take the rows

$$
 e_i,\qquad e_b-e_a-e_c,\qquad
 e_b-(\dim U_c)e_a-(\dim U_a)e_c,\qquad
 e_b-\sum_{j\in J}e_{i(j)}.
$$

**Network theorem.** If each of the three mode vectors belongs to the row span modulo $|E|-1$, then a single ordinary TI instance over $k$ imposes the three desired determinants on transporters of the system. As before this applies to raw tensors if the auxiliary data are constructed in polynomial time and every ordinary transporter lifts. The row condition is a polynomial-time check by [integer Smith form](https://doi.org/10.1137/0208040), adjoining the rows $(|E|-1)e_i$. No enumeration of graph isomorphisms or field elements is involved.

For the proof attach a formal determinant line $L_i$ to every space. Its multiplier $w_i$ is at first unconstrained. For kind 1 identify the line with the top exterior power in the chosen basis. For kind 2 use the canonical isomorphism from the tensor product of the outer determinant lines to the middle determinant line. Its scalar is calculated by the determinant of a kernel basis followed by lifts of a quotient basis as in (4). For kind 3 use the ordered tensor product basis and the determinant of the given isomorphism. The rule on the multipliers is the Kronecker determinant formula, with the corresponding source and target basis factors. The powers of the line multipliers use iterated ordinary bilinear products of lines, of length at most the dimensions in the formula.

For kind 4 use (3) and the unordered-pair graph, putting the **formal** lines $L_{i(j)}$ at the diagonal vertices instead of taking exterior powers of large spaces. Link copies of repeated lines to their originals. Give the resulting product its own output line by the all-roots construction. The identification of this line with $L_b$ uses the determinant of the supplied direct sum isomorphism in the concatenated bases. Explicitly, writing $M,M'$ for the source and target matrices of any such identification before taking determinants, the target multiplier is $\det M'/\det M$ times the transported product. This convention also gives the basis factors in kinds 2 and 3.

Given actual maps, their true determinant multipliers satisfy all these rules by the determinant identities. Conversely divide each formal multiplier by the corresponding true determinant for the underlying transporter. The ratios annihilate every listed lattice row under multiplicative evaluation. All basis factors and inversion signs cancel, regardless of the chosen index permutation. Since the ratios have order dividing $|E|-1$, the row condition forces the ratios in the three original modes to be one. Marking one vector on each of those lines against its specified multiple now imposes the desired simultaneous determinants.

To pack these relations use the construction of Section 4 with coordinate algebras for the space indices, relation indices of each kind and summand occurrences. The index maps identify all endpoints. For a repeated use of a space take a direct sum of occurrence copies, linked by the sum of identity maps into the original indexed space sum. The occurrence projection actions ensure that this single map pins each copy separately once its occurrence moves. A map for each relation kind can then be bundled over its relation indices, with tensor products defined by a single blockwise bilinear map. For product chains use a step index fixed by a shift and its first vector, and links to the corresponding relation index. Thus the signature stays fixed. The all-roots construction makes only local copies, so its size is bounded by a polynomial in the total supplied data even for nested relations. This proves the network theorem.

For example (1) is handled by a graph sum, an exact sequence and a small kernel, with the row for the quotient obtained by subtraction. The same subtraction works recursively if the kernel is itself a large space described by further relations. As another example a group of movable blocks can be aggregated over a connected graph of logarithmic degree in each component, and the component output lines aggregated over a connected graph of the same degree bound on components. Arbitrary height is allowed if the full family of indices and relations has polynomial size.
