# Robust reconstruction of binary affine polar graphs

Let \(V\) have even dimension \(d\ge4\) over \(\mathbb F_2\), and let \(Q\) be a quadratic form with nondegenerate polar form \(B\). The affine polar graph on \(V\) joins distinct \(x,y\) when \(Q(x+y)=0\). Both form types give standard rank-three families. [Brouwer and Van Maldeghem, *Strongly Regular Graphs*, §3.3](https://homepages.cwi.nl/~aeb/math/srg/rk3/srgw.pdf#page=108)

**Theorem.** Delete \(r\) vertices and flip any collection of surviving adjacency entries, with at most \(e\) flipped entries incident to each surviving vertex. If
\[
                      r+8e<2^{d-1},
\]
then the observed graph determines its full affine quadratic model, the location of every survivor, the deleted vertices, and the true survivor adjacencies. A deterministic polynomial-time algorithm recognizes this promise class without being given \(d,r,e\), or the form type. Every isomorphism between two such observed graphs extends uniquely to an affine map whose linear part is an isometry of the quadratic forms. The same theorem holds under the complementary adjacency convention, with the convention fixed for uniqueness. At exactly \(2^{d-1}\) deletions, even with no flips, one observed graph can come from two opposite form types.

This adds adversarial reconstruction to the clean-input recognition result for both binary affine polar families, in the scope of Grochow–Urisman Question 1.9. The decoder uses pairwise row differences as in the project’s binary norm-one reconstruction, but affine row differences have an undetermined constant. Quotienting by that constant allows almost one half of the affine vertices to be erased. [Grochow–Urisman, Open Question 1.9](https://arxiv.org/html/2606.26244v2#S1.SS3) [Earlier clean-input recognition](https://github.com/Dugongue/MathProofs/blob/49b403aaa638d5456774ed5aa18eb171040060e5/GrochowQuestionsAfterVertexCover/Graphs.md#affine-orthogonal-graphs) [Binary norm-one decoder](https://github.com/Dugongue/MathProofs/blob/a1f9414b0a5ed76cd08db9ee40b44f9103113937/GrochowUniverseSecondRound/BinaryQuadraticDecoding.md)

## Recover the slopes of the row differences

Let \(S\) be the survivor set and \(N=|S|=2^d-r\). The promise implies \(2^{d-1}<N\le2^d\), which determines \(d\) from \(N\). Put \(D=N-2^{d-1}=2^{d-1}-r\), so \(D>8e\). The observed data are the noisy row words \(\widetilde a_x\in\mathbb F_2^S\), obtained by using one for an observed nonedge and zero for an observed edge, with diagonal zero. The exact row is \(a_x(y)=Q(x+y)\), and its distance from \(\widetilde a_x\) is at most \(e\).

For a pair \(x,z\in S\),
\[
        a_x(y)+a_z(y)=B(x+z,y)+Q(x)+Q(z).
\]
For binary words put
\[
        d_{\pm}(f,g)=\min\{d_H(f,g),d_H(f,g+\mathbf 1)\},
\]
where \(\mathbf 1\) is the constant-one word and \(d_H\) is Hamming distance. The exact pair words for one slope \(v=x+z\) agree up to addition of \(\mathbf 1\). For two different slopes their quotient distance is at least \(D\). Indeed, a nonzero difference of their linear parts is balanced on all \(2^d\) points, and deleting \(r\) points leaves at least \(2^{d-1}-r\) points of each value.

Form one record \(\widetilde a_x+\widetilde a_z\) for each unordered pair of distinct survivors. Retain its pair of endpoints. Group records by connected components after joining two records when their quotient distance is at most \(D/2\). Every record differs from its exact affine word in at most \(2e\) coordinates. Distances within one slope are therefore at most \(4e<D/2\), and distances between different slopes are at least \(D-4e>D/2\). Consequently each component is one slope, and every nonzero \(v\in V\) occurs. In fact the pairs of slope \(v\) are a matching of size
\[
       \frac{|S\cap(S+v)|}{2}\ge 2^{d-1}-r=D,
\]
since at most \(2r\) of the \(2^d\) possible sources lose an endpoint. Keep the zero slope separately.

In a component, select one reference record. Orient each record by leaving it as is or taking its complement, selecting the nearer choice to the reference in ordinary Hamming distance. The correct choice aligns the exact affine words and has distance at most \(4e<N/2\). The other choice has distance greater than \(N/2\), so the orientation is unique. At each coordinate \(y\), there are at most \(e\) row indices with an erroneous entry at \(y\), by symmetry of the errors. Because the endpoint pairs form a matching, there are at most \(e\) erroneous pair bits after orientation in that coordinate. Coordinatewise majority therefore recovers the exact affine word oriented to the reference. Its additive constant depends on the reference. Fixing any survivor \(o\in S\) and adding the recovered bit at \(o\) to every coordinate removes that dependence and gives the word
\[
         b_v(y)=B(v,y+o),\qquad y\in S.
\]
The zero slope supplies \(b_0=0\). The full code \(\{b_v:v\in V\}\) is intrinsic for the chosen origin. Its words are distinct by the balanced weight bound on their differences.

## Recover the affine coordinates and the form

Assign to each \(x\ne o\) the exact word for the pair \(\{x,o\}\), and assign zero to \(o\). These are the codewords \(b_{x+o}\). They span the code because the translated set \(S+o\) has more than \(2^{d-1}\) points and cannot be in a proper subspace. The polar form on a basis chosen from their labels is read by evaluating one basis word at the survivor indexing the other. In particular the matrix entry with basis labels \(b_{x+o},b_{z+o}\) is \(b_{x+o}(z)=B(x+o,z+o)\).

For every survivor \(x\), the exact value \(Q(x+o)\) is the majority of
\[
        \widetilde a_x(y)+\widetilde a_o(y)+b_{x+o}(y),\qquad y\in S.
\]
The corresponding exact expression is constant in \(y\), by the polarization identity, and at most \(2e<N/2\) entries can be wrong. These norm bits on the basis determine the unique quadratic refinement of the recovered polar form. Describe every survivor in that basis and enumerate all vectors, which recovers the deleted vertices and the full true graph.

For arbitrary adjacency input, the algorithm verifies that the candidate \(d\) is even and at least four, the clustering and majority steps give an exact binary linear code of dimension \(d\), and the assigned survivor words are distinct and span. Check that the polar form on the selected basis is alternating and nonsingular. Build the full candidate from its quadratic refinement and recompute the maximum incident flip count \(e\) on the observed placement. Accept just when this explicit model and its \(r=2^d-N\) satisfy the stated inequality. The verification is sound on arbitrary inputs, and the reconstruction proves acceptance on every promised input. Comparing all pair records by brute force uses \(O(N^5)\) bit comparisons. All remaining checks take polynomial time, since \(2^d<2N\). Ties or inconsistent intermediate data can be rejected.

To prove the extension claim, choose corresponding origins in two observed isomorphic graphs. The isomorphism transports the exact slope components and the normalized code by permuting word coordinates. It sends the survivor word assignment to the corresponding assignment, and preserves their majority-computed norm bits and pairings. A coordinate permutation of codewords is linear, so it preserves the entire recovered quadratic form after translating by the origins. Conversely an affine isometry extending the observed map is uniquely determined by those images, because the survivors affinely span. This also shows that any two verified models of the same graph are equivalent by a unique affine isometry respecting the survivor labels.

## Sharp erasure threshold

Choose a vector \(v\) with \(Q(v)=1\), and put \(Q'=Q+B(v,\cdot)\). The two forms have the same nondegenerate polarization. Their quadratic character sums are opposite, since translating the summation variable by \(v\) introduces the factor \((-1)^{Q(v)}=-1\). Thus they have opposite types and their full affine polar graphs have different degrees. On \(S=v^\perp\), the two forms agree, and so do their graphs, since every difference of two points of \(S\) lies in \(S\). This gives identical clean observed graphs when exactly half of the vertices are deleted. It also gives an edge-edit indistinguishability example at full vertex order. The two full adjacency matrices differ precisely on the complete bipartite cut between the two cosets of \(v^\perp\). By splitting this regular cut into two regular halves and keeping one model’s entries on one half and the other model’s on the other half, the resulting graph has \(2^{d-2}\) incident flips from each model. Such a split exists by cyclically matching the two equal-size parts.

This is a written proof. The accompanying [finite controls](check_round3_graphs.py) check 18 instances of row decoding in both form types and six witnesses at the half-erasure threshold.
