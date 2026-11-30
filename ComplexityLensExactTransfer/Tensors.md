# When a tensor factorization translation preserves the actual witnesses

A tensor product can be specified with or without its identifying isomorphism to a target. The centroid preserves the original factor-type witnesses in the geometrically diagonal Lens family. With the product isomorphism included, units in the centroid measure exactly how many tensor diagrams lie over each algebra diagram.

## The effective criterion for marked diagrams

Fix a field \(k\) and an order \(r\ge3\). Call a nonzero tensor geometrically diagonal if over an algebraic closure it is isomorphic to \(\sum_{i=1}^n e_i^{\otimes r}\). The maps are separate linear maps in the \(r\) modes. Direct sums, Kronecker products, and mode permutations use their usual labeled tensor identifications. The centroid \(E_T\) is the algebra of tuples of mode endomorphisms that give the same result when applied separately to \(T\). This is the standard centroid. Geometrically diagonal tensors have finite étale centroids. [First, Maglione and Wilson](https://arxiv.org/abs/1911.02518) · [Lens diagonal tensor factorization](https://github.com/Dugongue/MathProofs/blob/main/ComplexityLensHexagon/Topology.md)

Consider a finite graph of named tensors with marked isomorphisms, each from an expression in the tensor products, direct sums, and mode permutations of named tensors to another named tensor. Expressions may reuse names. A witness may specify finitely many equalities between composite marks and may fix some marks to given tensor isomorphisms. All displayed tensor objects are geometrically diagonal. Some vertices are pinned, meaning their changes of basis are the identity. The corresponding algebra diagram has tensor products, direct products, the same named marks and equalities, and fixed centroid isomorphisms for the prescribed tensor marks. Fix a solution of that algebra diagram, including exact algebra marks \(\psi_e\) and identifications of the named centroids. A morphism of its tensor lifts is a tuple of changes of basis preserving every tensor mark and the vertex pins. In the framed fiber, these changes of basis induce the identity at every named centroid.

**Theorem.** The framed fiber admits an explicit abelian computation
\[
 G_0\xrightarrow{d_0} H\xrightarrow{d_1} K,\qquad d_1d_0=1,\qquad b\in K.
\]
The groups, maps and prescribed value use only algebra structure maps, units and the displayed gauge coordinates of the fixed tensor marks.

1. The algebra witness lifts to a tensor witness exactly when \(b\in\operatorname{im}d_1\). With no fixed tensor marks, the canonical lift always exists.
2. If a lift exists, the set of framed tensor witness classes is a torsor for \(\ker d_1/\operatorname{im}d_0\). Each lift has automorphism group \(\ker d_0\) over the identity algebra morphism. Consequently unique recovery of the framed witness class is equivalent to \(\ker d_1=\operatorname{im}d_0\), and unique recovery of every framed arrow requires in addition \(\ker d_0=1\).
3. When these groups are finite, the number of framed lift classes is \(|\ker d_1|/|\operatorname{im}d_0|\) in the nonempty case. If raw comparison marks are counted without changing the marked factors, their number is \(|\ker d_1|\). The groupoid cardinality, which weights a class by the inverse order of its automorphism group, is \(|\ker d_1|/|G_0|\).

The claims are about a specified algebra witness. For an input with multiple algebra witnesses, the tensor answer is positive exactly when at least one of those witnesses satisfies the first test. All witnesses lift precisely when each satisfies it. Finding an algebra witness remains a separate question. [General precedent for separating a lifting obstruction from the classification of lifts](https://hexagonmath.org/pdf/2611.00276v1)

**Proof.** For each finite étale algebra \(E\), let \(\Delta(E)\) be the tensor \(\sum_i e_i^{\otimes r}\) in the \(r\) copies of \(E\) after a separable splitting extension, where the \(e_i\) are primitive idempotents. The sum descends by Galois invariance. Every geometrically diagonal \(T\) is isomorphic over \(k\) to \(\Delta(E_T)\). To see this, the centroid commutes with scalar extension by its defining linear equations. For the displayed diagonal tensor the centroid is the common diagonal algebra. It follows by descent that \(E_T\) is étale of dimension \(n\). Its action in each geometric mode has one-dimensional idempotent parts. Over \(k\), each mode is therefore a free rank-one \(E_T\)-module, by checking ranks on the field factors of \(E_T\). In these identifications the tensor lies in the part of the tensor product balanced for the actions of \(E_T\). Over a splitting field that balanced part is exactly the span of \(e_i^{\otimes r}\). Its coefficients in the original tensor are all nonzero by conciseness. Scaling one mode by the corresponding unit of \(E_T\) gives the desired isomorphism. [Finite étale descent](https://stacks.math.columbia.edu/tag/03QR)

The canonical identifications
\[
 \Delta(E)\boxtimes\Delta(F)\cong\Delta(E\otimes_kF),
 \qquad
 \Delta(E)\oplus\Delta(F)\cong\Delta(E\times F)
\]
follow from primitive idempotents over a common separable splitting field and hold over \(k\). An algebra isomorphism lifts canonically by applying it in every mode. These lifts commute with the identifications and with mode permutations, as can be checked directly on primitive idempotents. In particular every equality of centroid expressions gives an equality of their canonical tensor lifts.

The kernel of the action of tensor automorphisms on the centroid is
\[
 \Gamma_r(E)=\{(a_1,\ldots,a_r)\in(E^\times)^r: \prod_i a_i=1\}.
\]
Indeed each mode endomorphism inducing the identity on \(E\) is \(E\)-linear, hence is multiplication by a unit, and on the diagonal coordinates the tensor-preserving condition is the displayed product. For a prescribed centroid isomorphism, all tensor isomorphisms arise by following its canonical lift with one such tuple. These identifications give
\[
 \operatorname{Aut}(\Delta(E))=\Gamma_r(E)\rtimes\operatorname{Aut}_{k\text{-alg}}(E).
\]
Any source model choices can be absorbed into the identifications made once at the vertices. Conjugation by an algebra mark transports each component of \(\Gamma_r(E)\) by the algebra map.

For each comparison mark \(e\) into \(v\), choose its canonical lift as origin. Its arbitrary lift is then a gauge \(h_e\in\Gamma_r(E_v)\) in the target followed by the canonical lift. Put \(H=\prod_e\Gamma_r(E_{\mathrm{target}(e)})\). In each expression, product marks multiply images of source gauges using the algebra embeddings into the tensor product, direct sums combine the unit tuples blockwise, and mode permutations permute the tuple components. All these maps on gauges are homomorphisms of abelian groups. Induction on an expression shows that the gauge of any composite of lifted maps is a homomorphism of its edge gauges, with the stipulated centroid maps applied as coefficients. For each equality between two composites put the ratio of their gauges in one coordinate of \(d_1\). Put each prescribed edge coordinate in a further coordinate of \(d_1\). The group \(K\) is the product of the appropriate target gauge groups. The value \(b\) has identity in each equality coordinate and the specified gauge in each fixed edge coordinate. This constructs \(d_1\) explicitly.

Vertex changes of basis with identity centroid act by multiplying the edge gauges by \(d_0(g)\). In a product comparison with sources \(u_1,\ldots,u_s\), target \(v\), and centroid mark \(\psi_e\), the formula is
\[
 d_0(g)_e=g_v\left(\prod_{j=1}^s\psi_e(\iota_j(g_{u_j}))\right)^{-1},
\]
applied to each mode component. Here \(\iota_j\) is the \(j\)-th embedding into the tensor product of algebras. For the other expressions use the same formula with the source expression in gauges. The domain \(G_0\) consists of the product of the unpinned vertex gauge groups restricted by \(d_0(g)_e=1\) at all prescribed edges. Each composite is changed by the same endpoint gauges on both sides of a relation. This gives \(d_1d_0=1\), including at the prescribed coordinates. The complete lift groupoid in the framed fiber is therefore \([d_1^{-1}(b)/G_0]\), with translation by \(d_0\). A nonempty fiber is a coset of \(\ker d_1\), proving all assertions.

If the centroid identifications may themselves change, let \(C\) be the centroid automorphism group preserving all fixed vertex identifications and the algebra diagram. Its canonical lifts act on all edge and vertex gauges by transporting units. The previously defined endpoint formula extends to a homomorphism \(d\) from the full product \(G\) of unpinned vertex gauge groups. If \(c\in C\), the action on edge gauges before enforcing the fixed marks is \(h\mapsto d(g)c(h)\) for some \(g\in G\). The action on \(K\) is by the corresponding target centroid isomorphisms. Intertwining with \(d_1\) gives the exact condition
\[
 d_1d(g)=b\,c(b)^{-1}.
\]
It is independent of the selected \(h\in d_1^{-1}(b)\). Thus the centroid automorphisms that act on this fiber form the subgroup
\[
 C_b=\{c\in C:b\,c(b)^{-1}\in\operatorname{im}(d_1d)\}.
\]
They act on framed classes by choosing any such \(g\) and applying \(h\mapsto d(g)c(h)\). The choice is irrelevant because two choices differ by \(G_0\), and composition of the corresponding pairs induces the group law. The full count of classes over the chosen algebra isomorphism class is the number of \(C_b\)-orbits of framed classes. For a finite nonempty fiber it is the Burnside average over \(C_b\), and the full automorphism group of a lift has order \(|\ker d_0|\) times the order of the stabilizer of its framed class. When \(b=1\) the canonical origin defines a fixed framed class under all of \(C\). Hence the original unpinned answer and counts agree per algebra class exactly when the framed class correction is trivial.

### How to compute the maps over a finite field

Suppose \(k=\mathbb F_q\) and all centroid marks are supplied as maps of Frobenius cycles. Each field factor of degree \(a\) contributes a cyclic unit coordinate of order \(q^a-1\). Compatible choices of primitive roots for these cyclic groups can be indexed abstractly inside the torsion subgroup of the multiplicative group of the algebraic closure. An embedding from a degree-\(a\) field into a degree-\(c\) field with Frobenius shift \(s\), where \(a\mid c\), acts in these coordinates by multiplication by
\[
 q^s\frac{q^c-1}{q^a-1}.
\]
The cycle maps specify these shifts. This follows from the standard cyclic group inclusions, with Frobenius acting by the \(q\)-th power. The last mode of a gauge can be eliminated using the inverse product of the first \(r-1\). Hence every map above is an integer matrix on presented finite abelian groups. Integer Smith normal forms compute all kernels, images, indices, and orders. A fixed gauge value \(b\) may be supplied in the same exponent coordinates. The bit sizes of the orders and shifts are polynomial in the sizes of the explicit centroid cycles for fixed \(q\). This computation does not require finding multiplicative generators or discrete logarithms from raw tensor entries. Carrying arbitrary pinned tensor isomorphisms from raw entries to the exponent coordinates is a separate input-conversion question.

## Application to Lens test #2

The following reflection statement lets the criterion apply to arbitrary potential factors of geometrically diagonal outputs. For any \(r\ge3\), if \(T\boxtimes U\) is geometrically diagonal, then \(T,U\) are each geometrically diagonal. Work over an algebraic closure. The flattening ranks multiply, so both factors are concise. For each contracted mode, the product slice space is the tensor product of the two slice spaces, grouped in the remaining \(r-1\) modes. It has a basis of decomposable slices. Contracting the coordinates of one factor using a decomposable coordinate functional nonzero on that factor slice space maps each decomposable product slice to a decomposable slice or zero, and maps onto the other factor slice space. Both factor slice spaces are spanned by decomposables in every contracted mode. In a factor with dimensions \(n_1,\ldots,n_r\), a decomposable slice basis in mode \(i\) has size \(n_i\). Its vectors in each other mode span that mode, by conciseness, so all \(n_j\le n_i\). Vary \(i\) to obtain equality. Now any decomposable slice basis in mode 1 gives a basis in every other mode and proves diagonal form. This extends the order-three reflection argument. [Lens tensor factorization](https://github.com/Dugongue/MathProofs/blob/main/ComplexityLensHexagon/Topology.md#1-kronecker-division-and-factorization-of-geometrically-diagonal-tensors)

It follows that ordinary existence and the original factor-class counts in #2 transfer exactly. Indeed a factor-type pair is completely captured by its two finite étale centroid types. Over a finite field these are exactly two permutation cycle types. Taking the product corresponds to the synchronous product of the two permutations. This also gives an effective inverse on types by using the canonical \(\Delta(E)\) models. The original counting claim of Kuosa concerns factors up to isomorphism at this level of marking. [Kuosa](https://hexagonmath.org/pdf/2611.01191v1)

Now specify an identification to the target. Let \(A,C\) be two ordered factor centroids, \(B\) the fixed target centroid, and \(\psi:A\otimes C\to B\) an algebra isomorphism. The respective factor tensors may change basis, and the target tensor is pinned. The fiber over the marked algebra class has tensor witness classes forming a torsor for
\[
 \left(\frac{B^\times}{\psi((A^\times\otimes1)(1\otimes C^\times))}\right)^{r-1}.
\]
The tensor automorphism kernel of any marked factorization is \((k^\times)^{r-1}\). Indeed \(a\otimes1=1\otimes c\) forces \(a,c\) to come from the same scalar, by evaluation against arbitrary linear functionals on each factor. Thus the product map on pairs of units has the inverse scalar pairs as kernel. At the centroid level \(\alpha\otimes\beta=1\) implies \(\alpha=\beta=1\) by evaluating on the two factor algebras. This makes the framed calculation exact over the underlying marked algebra class, with no further orbit quotient. The same conclusion applies to unordered nonunit factors. A factor swap fixing the algebra diagram would interchange two subalgebras with intersection \(k\), which cannot be the identity on either nonunit factor. Consequently such a swap can pair distinct ordered base classes but does not identify additional lifts of a fixed unordered base class.

For division with the first factor pinned, the group per mode coordinate is \(B^\times/\psi(1\otimes C^\times)\), and the tensor automorphism kernel is trivial. These are exact formulas for the finite counts, including when only the newly added factor can change basis.

Here is a closed criterion for the finite-field product case. Put
\[
 R(A,C)=\frac{(q-1)|B^\times|}{|A^\times||C^\times|}.
\]
The lift multiplicity is \(R(A,C)^{r-1}\). For two nonunit factors this multiplicity is 1 precisely for \(q=2\) and either both factors are completely split or both are quadratic fields. For division with a nonunit pinned factor, the multiplicity is 1 precisely when \(q=2\) and both factors are completely split. For a unit pinned factor the multiplicity is always 1.

To prove the product criterion, write \(A=\prod_{i=1}^{u}\mathbb F_{q^{a_i}}\) and \(C=\prod_{j=1}^{v}\mathbb F_{q^{c_j}}\). For single fields of degrees \(a,c\) the index is
\[
 R_{a,c}=\frac{(q^{\operatorname{lcm}(a,c)}-1)^{\gcd(a,c)}(q-1)}
                 {(q^a-1)(q^c-1)}.
\]
It is 1 when one degree equals 1. If both exceed 1 and they are coprime, their product is at least their sum, making the numerator strictly larger than the denominator. If their gcd is at least 2 and the lcm exceeds the larger degree, the first numerator factor to that gcd already exceeds the denominator. If their gcd is at least 2 and the lcm equals the larger degree, the same strict inequality holds when the degrees differ. When the degrees agree, the index is \((q^a-1)^{a-2}(q-1)\), giving only the quadratic pair over \(\mathbb F_2\). In the general product, direct multiplication yields
\[
 R(A,C)=
 \left(\prod_{i,j}R_{a_i,c_j}\right)(q-1)^{(u-1)(v-1)}
 \prod_i\left(\frac{q^{a_i}-1}{q-1}\right)^{v-1}
 \prod_j\left(\frac{q^{c_j}-1}{q-1}\right)^{u-1}.
\]
Each factor is an integer at least 1. For \(q>2\) and two nonunit factors, if \(u,v>1\) the explicit \((q-1)\)-term is strict. If exactly one of \(u,v\) is 1, its unique field degree is greater than 1 and gives a strict factor. For \(u=v=1\) use the single-field result. At \(q=2\) the product is 1 precisely in the stated two cases by the same tests. For division, its index is the above index multiplied by \(|A^\times|/(q-1)\). A nonunit \(A\) has \(|A^\times|>q-1\) except when it is fully split over \(\mathbb F_2\). In that case \(|B^\times|=|C^\times|^{\dim A}\), so \(|B^\times|/|C^\times|=1\) exactly when \(C\) is completely split.

For instance for \(k=\mathbb F_3\) and \(A=C=k^2\), every individual marked algebra factorization has four tensor lift classes when \(r=3\), even though the ordinary factor pair is recovered exactly. The group index is \(2\) before the square. One representative of the nonidentity unit coset is the \(2\)-by-\(2\) table with first row \((1,1)\) and second row \((1,-1)\). It is an invertible element of the product algebra because all entries are nonzero, and it is not decomposable as a row factor times a column factor because the displayed matrix has rank 2.

## A different application: tensor transport around a cycle

Take a cycle of unary comparison arrows, with a named tensor of centroid \(E=\mathbb F_{q^n}\) at each vertex. Allow all vertex gauges. Fix the algebra marks, whose composite around the cycle is \(\tau=\operatorname{Frob}_q^s\). Here the only relations are that the displayed edge maps have their given centroids. Gauges reduce all but one edge to their canonical lifts along a spanning path. The remaining total gauge \(z\) over each of the first \(r-1\) modes is identified under \(z\mapsto a z/\tau(a)\), by the gauge at the base vertex. The orbit group is the quotient by the image of \(a\mapsto a/\tau(a)\). Let \(g=\gcd(n,s)\). The kernel is \(\mathbb F_{q^g}^\times\). The norm \(E^\times\to\mathbb F_{q^g}^\times\) is onto and has kernel exactly that image, by the cyclic group order computation and telescoping under \(\tau\). Each fixed centroid cycle has therefore exactly \((q^g-1)^{r-1}\) tensor witness classes in the framed fiber. The norm of the total gauge in each mode is a complete invariant. Each class has the same number \((q^g-1)^{r-1}\) of centroid-trivial automorphisms.

For a unary tree there is a unique path from a chosen root to each other vertex. If one vertex is pinned, assigning its gauge to be 1 lets one solve successively along the tree for a unique tuple of vertex gauges accounting for every edge gauge. Hence \(d_0\) is bijective and the centroid gives a full equivalence on the framed tree problem. If both endpoints of a path are pinned, the transported product along the path is an extra invariant. Thus even for the same tensor objects, the diagram shape and the choice of pinned data change which witnesses the translation preserves.

These statements are written proofs. The diagonal recognition and original cycle-type comparison are inputs from the Lens factorization theorem. The new conclusions are the explicit diagram test, the marked witness corrections, and the finite-field classification of when the correction disappears.
