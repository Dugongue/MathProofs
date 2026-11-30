# Graph isomorphism controls tensors with small primitive blocks

Fix \(k=\mathbb F_q\). For a concise order-three tensor \(T\in U\otimes V\otimes W\), let \(S\subset U\otimes V\) be the image of the injective contraction \(\iota_T:W^*\to U\otimes V\). Define two unital associative algebras
\[
 A_S=\{a\in\mathrm{End}(U):(a\otimes1)S\subseteq S\},\qquad
 B_S=\{b\in\mathrm{End}(V):(1\otimes b)S\subseteq S\}.
\]
For each algebra take a complete set of pairwise orthogonal primitive idempotents that sum to \(1\). Such a set will be called a primitive frame. Define \(b(S)\) to be the largest rank, as an endomorphism of its mode, of any idempotent in the two frames. The proof below shows independence from the choices.

**Theorem.** Fix the finite field, and let \(N\ge2\) be the input length. On concise raw tensor inputs with \(b(S)=O(\sqrt{\log_q N})\), ordinary and special-linear tensor isomorphism are polynomial-time Turing equivalent to Graph Isomorphism. The reduction from ordinary tensor isomorphism to Graph Isomorphism is a many-one reduction. All transporters have an explicit classification by graph isomorphisms and primitive frame choices, preserving individual transporters when the choices are retained. One can construct a transporter or count all transporters in either variant with polynomial-time Graph Isomorphism oracle calls. The rank promise is checkable in polynomial time from the raw arrays. For any fixed \(b\ge1\), graph isomorphism reduces by a many-one reduction to both tensor variants restricted to \(b(S)\le b\).

The same construction, without an upper bound on \(b(S)\), uses \(q^{O(b(S)^2)}\operatorname{poly}(N)\) graph-encoding time. The extra structure in a graph witness specifies field operations and hence prevents treating a permutation of coordinate vectors as an arbitrary linear map. The graph receives the entire small block, without a displayed sparse basis.

## Recognition and alignment

An ordinary tensor transporter is equivalent to a pair \((P,Q)\) with \(P\in\mathrm{GL}(U,U')\), \(Q\in\mathrm{GL}(V,V')\) and \((P\otimes Q)S=S'\). Indeed the remaining map \(R:W\to W'\) is uniquely determined by
\[
 (P\otimes Q)\iota_T R^*=\iota_{T'}.
\]
In particular, \(P\) and \(Q\) conjugate the corresponding idealizer algebras. Conversely, each unit of \(A_{S'}\) on \(U'\) and each unit of \(B_{S'}\) on \(V'\) preserves \(S'\) and defines a tensor automorphism with the other mode fixed and the third map recovered by this equation.

The two algebras are computed by linear equations in the entries of one endomorphism at a time. Products are the original endomorphism products, so their structure constants follow by linear algebra. We use the deterministic algorithm for a complete orthogonal primitive idempotent system in a finite-dimensional algebra over a finite field, polynomial in the input size and characteristic. We also use polynomial-time computation of its radical. Both are polynomial for fixed \(k\). [Chistov–Ivanyos–Karpinski, Proposition 11](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf) · [Rónyai on finite algebras](https://doi.org/10.1016/S0747-7171(08)80017-X)

Here is the needed alignment fact. In a finite-dimensional \(k\)-algebra \(A\), with radical \(J\), primitive idempotents reduce to primitive idempotents in \(A/J\). This follows from the lifting of decompositions of \(1\) modulo a nilpotent ideal, applied in the corresponding corner \(eAe\). For that lifting, a lift \(x\) of an idempotent has \(x^2-x\) nilpotent. Repeatedly replacing \(x\) by \(3x^2-2x^3\) squares the power of the ideal to which the error belongs, since \((3t^2-2t^3)^2-(3t^2-2t^3)\) is divisible by \((t^2-t)^2\) over the integers. Once the first idempotent is lifted, lift the next in the complementary corner and continue. Reduction of a primitive idempotent is nonzero, since the only idempotent in a nilpotent ideal is zero.

The semisimple quotient is a product of full matrix algebras over finite fields. There, any two unordered primitive frames are conjugate by a unit, by choosing bases of their one-dimensional summands over the corresponding simple factor's field. Units lift modulo \(J\). Thus, after one conjugation and a reindexing, two systems \((e_i)\) and \((f_i)\) can be taken with \(e_i=f_i\bmod J\). Then \(u=\sum_i f_ie_i\) is \(1\bmod J\) and satisfies \(f_i u=u e_i\). It is an invertible simultaneous conjugator. It follows that the rank multiset is independent of the frame, and the two arbitrary target frames can be independently aligned to the ones transported by \(P,Q\) using the units of \(A_{S'},B_{S'}\).

Thus ordinary isomorphism holds exactly when there is a transporter which permutes the chosen primitive frames, with no loss of generality from not including the frame in the original input. This applies simultaneously on both sides. We keep track of the effect of alignment on counts and determinant conditions below.

## The graph and its exact witnesses

Let \(U_i=e_i U\), \(V_j=f_j V\) be the two chosen frames' subspaces. Then
\[
 S=\bigoplus_{i,j} S_{ij},\qquad S_{ij}=(e_i\otimes f_j)S\subset U_i\otimes V_j .
\]
The projections preserve \(S\), because \(e_i\in A_S\) and \(f_j\in B_S\). The projections are pairwise orthogonal and sum to \(1\), proving the equality.

Build a finite relational structure with distinct colors for the two types of block handles, for vectors belonging to either type of block, and for tensors belonging to block-pair spaces. Include a handle for each \(U_i,V_j\) and each ordered pair \((U_i,V_j)\), including zero slice blocks. A pair handle points to its two block handles by differently typed relations. Include each element of each \(U_i,V_j,U_i\otimes V_j\), tagged by its handle. Record addition as a ternary graph of the operation, and record multiplication by each scalar of \(k\) by one binary relation of its own type. Mark the subset \(S_{ij}\) of each block-pair space by a unary relation. Finally record the ternary function graph \(u,v\mapsto u\otimes v\) on each pair of blocks. Maps of the structures permute block handles and are \(k\)-linear on block vectors. They act on every block-pair space by the induced tensor product: this is forced on pure products by the last relation and extends uniquely by linearity. Conversely such a pair of block-permuting linear maps extends uniquely to the whole relational structure if it transports \(S_{ij}\) to its designated target. The slice-space equality makes this precisely the set of tensor transporters respecting the two frames.

The standard incidence construction makes a colored simple graph: for each relation tuple create a node of its relation color, and create one distinct intermediate node of each coordinate role color joining it to the corresponding tuple element. The roles distinguish coordinates even if some elements coincide. Each tuple with its role nodes is uniquely determined by its elements, so this encoding induces a bijection of isomorphism sets. The graph has size \(q^{O(b(S)^2)}\operatorname{poly}(N)\), because any included vector space has dimension at most \(b(S)^2\) and the arities are at most three. Colored graph decision reduces in polynomial time to ordinary graph decision. Individualizing colors in polynomially many Graph Isomorphism queries recovers a witness, generators of the colored automorphism group, and its order by the point-stabilizer chain. If a transporter exists, the number of colored isomorphisms equals that order. [Mathon on graph-isomorphism counting](https://doi.org/10.1016/0020-0190(79)90004-8)

## Recover all witnesses and count them

For each target idealizer algebra \(A\) with chosen frame \(E=(e_i)\), put
\[
 c(A,E)=\frac{|A^\times|}
                 {|\operatorname{Norm}_{A^\times}(\{e_i\})|}.
\]
The normalization means preserving the unordered set under conjugation. It is useful to give a computable formula. Write
\(A/J=\prod_\nu M_{m_\nu}(\mathbb F_{q^{a_\nu}})\), and let \(\nu(i)\) be the simple component containing the reduction of \(e_i\). Then
\[
 c(A,E)=
 \frac{q^{\dim_k J}\prod_\nu |\mathrm{GL}_{m_\nu}(\mathbb F_{q^{a_\nu}})|}
 {\displaystyle
    \prod_i q^{\dim_k(e_iJe_i)}(q^{a_{\nu(i)}}-1)
    \prod_\nu m_\nu!}.
\]
The numerator follows by reduction of units, with kernel \(1+J\). The units commuting with every \(e_i\) are the direct product of the corner unit groups, and each corner has residue field \(\mathbb F_{q^{a_{\nu(i)}}}\). Normalizing units can only permute the idempotents within a simple component of the quotient, because an inner automorphism fixes the center of \(A/J\). Every such permutation is realized: lift a semisimple permutation matrix to a unit, and then align the two congruent systems by the unit \(u\) above. The index of the commuting subgroup in the normalizer is therefore \(\prod_\nu m_\nu!\).

The parameters can be computed without choosing matrix bases for the semisimple simple components. Two reduced primitive idempotents are in the same component exactly when \(\bar e_i(A/J)\bar e_j\ne0\). This recovers \(m_\nu\), and \(\dim_k \bar e_i(A/J)\bar e_i=a_{\nu(i)}\). Products and intersections used here are linear computations.

Every transporter sends the unordered pair of source frames to a target frame pair. If any transporter exists, the set of attainable pairs consists of all target frame pairs, because target units act transitively on both and independently preserve the target slice space. By composing with such units, the fiber over any attained pair is in bijection with the frame-preserving graph witnesses. With representatives for the target frame-pair orbits chosen, this gives the asserted complete witness correspondence and the formula
\[
 \#\operatorname{Iso}_{\mathrm{GL}}(T,T')
 =c(A_{S'},E')\,c(B_{S'},F')\,
   \#\operatorname{Iso}_{\mathrm{graph}}\bigl(\Gamma(S),\Gamma(S')\bigr).
\]
The graph count is zero on negative instances. These integers have polynomial bit lengths in the input arrays, since the transporters lie in products of general linear groups on the mode spaces and the indices count subsets of such groups. It is unnecessary to enumerate the primitive frames.

## Determinant-one transporters

For any transporter record \((\det P,\det Q,\det R)\in(k^\times)^3\) in the displayed input bases. If one ordinary transporter has determinant triple \(d_0\), all triples in its transporter set form the coset \(d_0D\), where \(D\) is the determinant image of the target tensor automorphism group. Every element of the coset occurs with the same multiplicity, because the transporter set is a torsor for this group. The special-linear count is zero if \(d_0^{-1}\notin D\), and is otherwise the ordinary count divided by \(|D|\).

Here \(D\) can be constructed using the same oracle. Every target automorphism is a product of a frame-aligned automorphism and units from the two idealizers by the alignment proof. For the former compute colored graph automorphism generators by the stabilizer chain, recover their three linear factors, and take determinant triples. In an idealizer, determinant characters are trivial on \(1+J\), since it is a finite \(p\)-group for \(p=\operatorname{char}k\) while \((k^\times)^3\) has order prime to \(p\). The lifts of semisimple elementary unipotents have \(p\)-power order as well. In each simple factor, elementary unipotents and diagonals supported in one primitive corner generate \(\mathrm{GL}_{m_\nu}\). Thus it suffices to enumerate the nonzero corner residue field elements of one corner in each component. To obtain a lift as a unit, lift the element \(\bar a\) to \(a\in eAe\) and use \(1-e+a\). It is a unit because its image modulo \(J\) is invertible. The field degree \(a_\nu\) is at most the rank of \(e\): the nonzero module \(eU\) for \(eAe\) has a composition factor that is a vector of dimension one over the residue field, of \(k\)-dimension \(a_\nu\). This enumeration therefore costs at most \(q^{b(S)}\) per corner. For the right idealizer use \(eV\) instead. Compute the triples of these unit lifts using the uniquely determined third factors.

There are only \((q-1)^3\) candidate triples. Finite closure under the computed generator triples gives \(D\) and a correcting word of generators on positive instances. Composing with the associated automorphisms gives an actual special-linear witness. This proves the claimed Turing reduction for the special-linear problem, including exact counts and actual linear witnesses.

## A sharp one-sided comparison and examples

If only the left idealizer has primitive frame ranks one, then \(S=\bigoplus_i U_i\otimes V_i^{\,0}\) for an unordered list of subspaces \(V_i^{\,0}\le V\) with multiplicities. A left frame-aligned map is a permutation of \(U_i\)'s with arbitrary nonzero scalars on them. Right linear maps \(Q\) are allowed exactly when they match the corresponding subspace entries under that permutation. Every unrestricted transporter can be aligned by the left idealizer units alone. Thus raw comparison on the left-rank-one promise is polynomial-time many-one equivalent to unordered subspace arrangement isomorphism with varying ambient dimension over \(k\). For the reverse, construct this very \(S\) from a list, take a basis as the third-mode slices, and use the diagonal projections of \(U\). Remove any zero entries and check their number separately. Replace \(V\) by the span of the listed subspaces and check the original ambient dimension separately. These normalizations give concise arrays and preserve isomorphism, because a linear isomorphism of the spans extends to the common ambient dimension. For any list with all entries nonzero and total span \(V\), each pair consisting of a matching of the entries and a right linear isomorphism has \((q-1)^{\dim U}\) frame-aligned tensor witnesses, with the remaining multiplicity \(c(A_{S'},E')\). In particular, restricting the subspaces to lines gives projective system equivalence, which is monomial equivalence of the associated column codes of full rank with nonzero columns. This shows precisely where a familiar isomorphism problem intervenes when the right primitive ranks are unrestricted. [Grochow–Qiao on code equivalence and tensor isomorphism](https://arxiv.org/abs/1907.00309)

For the two-sided lower bound, encode a simple graph by its vertex–edge bipartite incidence graph with its two parts distinguished; attach one private leaf in the edge part to each original vertex to ensure there are no isolated vertices. The degree-two vertices in the edge part recover the original edges. A bipartite graph \(G\) with no isolated vertices gives the coordinate slice space \(\operatorname{span}\{u_i\otimes v_j:(i,j)\in E(G)\}\). All diagonal projections belong to its idealizers and form primitive frames of rank one. Aligning both frames proves tensor isomorphism if and only if the bipartite graphs match by a part-preserving graph isomorphism, since the frame-aligned maps are monomial and must preserve the pattern of nonzero blocks. Graphical matrix spaces and their graph correspondences are established constructions. [Li–Qiao–Wigderson–Wigderson–Zhang](https://arxiv.org/abs/2206.04815)

For special-linear hardness adjoin disjoint copies of \(K_{1,1}\) and \(K_{1,2}\), centered on the left in the latter. Adjoining identical connected components on both sides preserves and reflects ordinary graph isomorphism by their component multisets. Scaling one left row coordinate by \(t\) gives determinant triple \((t,1,t^{-d})\), where \(d\) is its degree; the inverse comes from the third tensor map. The added left rows of degrees one and two give all triples \((a,1,c)\) by taking ratios and products, and scaling a right column then produces independently the second determinant. Thus \(D=(k^\times)^3\) on every constructed target, and every ordinary transporter has a special-linear correction. This yields the second many-one lower bound without assuming any determinant separation conjecture.

For non-coordinate examples, fix \(a>1\) and replace every edge block of an arbitrary bipartite graph without isolates by the \(k\)-space of all multiplication operators of \(\mathbb F_{q^a}\). View the slice space as \(k\)-linear maps between the corresponding direct sums of extension fields. All coordinate projections belong to the left and right idealizers. Each idealizer is extension-field linear on every block: multiply a candidate idealizer map by an edge block equal to the identity on an incident field copy. Each resulting block must either be a multiplication operator in the edge support or be zero. This applies on both sides since the graph has no isolates. Each diagonal primitive corner is therefore precisely the extension field, so the coordinate projectors are primitive of rank \(a\). This is in the promised class, yet every nonzero slice has \(k\)-rank a positive multiple of \(a\), whereas a nonzero coordinate-support slice space contains rank-one elements. The fixed width promise therefore gives a GI regime beyond graphical matrix spaces, independent of being handed coordinates for the decomposition.

The structural results and the exact determinant and count formulas above are written proofs. The primitive-frame algorithm and the Graph Isomorphism oracle procedures are standard inputs.
