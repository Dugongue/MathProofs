# Local ranks, linear dependencies and graph comparison of tensors

*Research note with informal proofs*

Fix $k=\mathbb F_q$. Use the decomposition in *Tensor isomorphism after removing matrix factors*. We show that the relevant local sizes can be much smaller than the full piece dimension $W$, even at unbounded incidence $\Delta$. We also identify the exact decision problem that remains when dependencies are unrestricted.

**Theorem.** On nonzero concise tensors whose individual residual restrictions have flattening ranks at most $c\log N$, ordinary tensor isomorphism is polynomial-time many-one equivalent to permutation equivalence of linear codes over $k$. Here $N$ is explicit input length and the upper bound holds for any fixed $c>0$, allowing a floor of one. Hardness already holds at rank one. With either of the dependency tests below the comparison reduces to graph isomorphism. No bound on $W$ or $\Delta$ is imposed.

## 1. The small spaces that carry the data

For clarity, in each of the three oriented pair adjoint algebras choose a section of its semisimple quotient and matrix units in its simple factors. Each mode splits by its two incident actions. Take the joint first row, then split by primitive idempotents of the tensor product of the two center fields. The resulting vector spaces are called pieces. Retain the factors, their sizes, fields and incidences, and all nonzero restrictions to triples of pieces. By the normalization proof in the preceding note, it suffices to match factors and field maps and to match pieces linearly over $k$, respecting the two field actions and the trilinear restrictions. Normalized matches extend by identical row copies. Every full match is normalizable by independent pair units.

For a nonzero restriction $T_e$ on pieces $P,Q,R$, write $L_{Pe}\le P^*$ for the span of its contractions against $Q,R$, and similarly elsewhere. Let $b$ be the maximum such dimension. These subspaces span $P^*$ as $e$ varies by concision and the row evaluation formula. They are stable under the two transposed field actions since either scalar can be moved along its edge by adjointness. In particular each incident field has degree at most $b$. We have
$$
 T_e\in L_{Pe}\otimes L_{Qe}\otimes L_{Re}.
$$

Make a private copy of each $L_{Pe}$. Record its vectors, addition and both field actions. Include the field tables and constants of $k$, the factors, pieces, restriction incidences and role colors. For each private space include also all its dual vectors and their evaluation table against private vectors. Record $T_e$ by its values on these three private duals. All these are bounded-arity records of total size $q^{O(b)}\operatorname{poly}(N)$. A map on a private space acts covariantly on covectors, hence contragrediently to the desired original piece map.

The only missing condition is descent. Put
$$
 P_0=\bigoplus_{e\ni P}L_{Pe},\qquad
 K_P=\ker(P_0\longrightarrow P^*),
$$
where the arrow sums the actual inclusions. Exactly those record matches carrying each $K_P$ to its counterpart descend to the dual pieces, since the arrows are surjective. They then intertwine both field actions. The inverse duals are precisely the required piece maps. Both lift and descent are unique.

## 2. Two graph tests

* If $\dim K_P=O(\log N)$ for every piece, include one vertex for each kernel element and its projection to each private summand as an incidence record.
* For fixed $s$, compute all kernels supported on at most $s$ summands by linear equations. If they span $K_P$ for every piece, include the same projection records separately for each such subset, indexed by its summands. There are polynomially many subsets and each small kernel has dimension at most $sb$.

Either test suffices independently for each piece. Choose the first passing rule in a fixed order. The span and dimension tests are invariant. Every recorded kernel element is forced by its projections. A match therefore preserves the entire kernel exactly. Convert records to colored graphs with a vertex per record and position-colored intermediate vertices to its arguments. To remove colors attach pendant paths of lengths $1,2,3+i$ for color $i\ge0$. Original vertices are exactly those of degree at least three and paths are forced. This proves the GI bound. With a GI oracle, individualization gives generators and one match, so the pair-unit lifting and order formulas of the preceding note also give joint determinant counts and representatives.

## 3. Arbitrary dependencies give one linear code

Instead of listing kernels, tag each private vector vertex by its actual image in
$D=\bigoplus_P P^*$, and all other vertices by zero. The tags span $D$. A record match preserves all kernels exactly when an invertible map of $D$ sends the tags to their mates. Indeed the full tag relation space includes the private linearity relations already enforced by the tables, and the remaining relations are precisely the $K_P$. The piece colors and incidences ensure that the map sends each summand to its matched summand.

Here are details of a single polynomial encoding, to avoid assuming a simultaneous graph-and-code oracle. First encode the records as a simple colored graph as above, retaining tags on their original vertices. For every graph vertex $i$ use new independent coordinates $e_i,f_i$ outside $D$. Form the following colored vector columns:
 
* $e_i$ colored by vertex color, and $f_i$ with a fresh common color,
* $e_i+f_i$ with a separate color, and $e_i+e_j$ with another for each edge,
* $e_i+d_i$ with another color when the tag $d_i$ is nonzero,
* the distinct nonzero tag vectors themselves with one final color.

Zero tags are indicated by absence of the tag attachment. Every listed vector is distinct. The span of the last color is $D$. A linear matching of columns maps the two coordinate families by the same permutation because of their sums, preserves the graph and takes each tag to its mate. Conversely every such match gives a linear matching. Repeat each column a positive number of times determined injectively by its color with a common palette. An invertible linear map preserves multiplicities and distinctness. The row space of this full-row-rank column matrix is the promised code, since coordinate permutation equivalence is exactly row-basis change and column permutation. Mismatched lengths or dimensions can be rejected directly.

## 4. Rank-one hardness

Given a code, take its full-row-rank generator columns $d_i$ spanning $D$. To enforce equality of vectors even when the next step only sees lines, introduce independent $e_i$ in a complementary space. Take the colored **lines** of the following vectors:
 
* the $e_i$ with one color, refined by whether $d_i=0$,
* all $e_i+e_j$ for $i<j$ with a new color,
* $e_i+d_i$ when $d_i\ne0$ with a new color,
* all distinct lines of nonzero $d_i$ with one final color.

These lines span the ambient space and are distinct. The last family forces the subspace $D$. The pair sums force all coordinate multipliers to be equal, since projection modulo $D$ identifies each pair. The attachments therefore force the linear map on $D$, divided by that common multiplier, to take each actual column to its prescribed mate. This also handles proportional and repeated columns. The converse is immediate. Trivial lengths can be handled separately.

For each resulting line choose a covector representative $\ell_i$ on the dual ambient space $X$. Give its color a distinct positive block size $s_i$. Form the concise pencil
$$
 T(x,y,z)=\sum_i \ell_i(x)y_i^{\mathsf T}z_i,\qquad
 y_i,z_i\in k^{s_i}.
$$
The $YZ$ adjoint is exactly the product of full matrix algebras of the blocks, with transpose at the other end. Indeed off-block entries would equate multiples of two nonproportional covectors. Its primitive central projections recover the blocks with their dimensions. Contraction on each matched block recovers its covector line. Conversely line scalings can be absorbed independently on one endpoint. Thus comparison is exactly colored line equivalence.

For $XY$ an adjoint must preserve every covector line on the dual of $X$ and act by its corresponding scalar on each $Y$ block, by testing one $Z$ block at a time. The same holds for $XZ$. These algebras embed in a product of copies of $k$ and hence are split products of fields $k$ (partition the coordinates according to equality of all evaluations and interpolate their indicator functions). After removing $YZ$ matrix rows, each nonzero restriction is a single covector times two one-dimensional coordinates. Its three ranks are one. This completes the reverse reduction.

## 5. Separations and scope

Take the $m$ coordinate lines on $k^m$ and their total sum, with distinct block sizes $1,\ldots,m+1$. The two adjoint algebras incident to $X$ are scalar since the extra line forces equal eigenvalues. Thus $W=m$ and incidence grows with $m$. The single dependency has support $m+1$, yet the first graph test uses a one-dimensional kernel. Instead take coordinates and all sums of consecutive pairs. Now the kernel dimension is $m-1$ and three-term relations span it, so the second test works.

The code route also permits the projection method of [Bardet, Otmani and Saeed-Taha](https://arxiv.org/abs/1905.00073) whenever the constructed code intersects its orthogonal complement trivially. There is no claim that the constructed code always has trivial hull or that arbitrary permutation code equivalence reduces to GI.

## 6. Determinant-one comparison at the same local rank

For the upper bound use a permutation-code equivalence oracle with the construction of §3. Individualize the **graph vertices before encoding** by refining their colors. This gives one match and a generating set for the permutations of the graph that respect all tag dependencies, by successively testing images along a point stabilizer chain. The tag map is unique since the tags span. Hence we obtain the entire normalized group, without any action on the duplicate column copies. Adjoin the pair units as in *Tensor isomorphism after removing matrix factors* to recover all joint determinant counts and witnesses. This is a polynomial-time Turing reduction.

Conversely expand the rank-one instances of §4 by three equal matrix factors of size $q-1$ as in *Cancelling matrix multiplication in tensor isomorphism with determinant constraints*. This preserves local ranks. To see this, for either endpoint of a pair take the subspace of trilinear forms obtained by applying an arbitrary endomorphism there. Its intersection with the other endpoint's subspace identifies the adjoint algebra via either faithful endpoint action. For a modewise tensor product the endpoint subspaces are tensor products of the corresponding subspaces since endomorphisms are spanned by simple tensors. Intersections satisfy
$$
 (U\otimes V)\cap(U'\otimes V')=(U\cap U')\otimes(V\cap V')
$$
by choosing adapted bases separately in both ambient spaces. Thus the new pair algebra is the old one tensored with a full matrix ring, since for matrix multiplication the adjoints are the intervening matrices (set either matrix argument to the identity in $u(X)Y=Xv(Y)$). Taking the enlarged matrix units leaves exactly the old residual restrictions. Cancellation and the determinant formula now prove hardness even for determinant-one comparison at local rank one. Consequently both tensor decisions and permutation code equivalence have the same polynomial-time Turing degree on the stated domain.
