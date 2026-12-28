# Symplectic actions and prescribed forms

[Chen, Grochow, Qiao, Tang and Zhang, Section 1.5](https://arxiv.org/html/2306.03135v2#S1.SS5) ask for linear-length reductions among five classical actions and explain a difficulty for symplectic groups. The following construction gives all directions over any field. It uses [partition removal](partitions.md) once. It also gives a symplectic version of their higher-order reduction with a linear bound on the number of entries.

## Constraining specific blocks

The support in a slot is the image of contraction by the duals of the other slots. A comparison takes each support onto its counterpart. Suppose a tensor has full supports and each slot is a direct sum of named blocks which all comparisons already preserve. Choose any subset of the blocks to carry prescribed nondegenerate alternating forms. We can require precisely these isometries by an independent symplectic comparison at a cost of at most doubling each side.

Keep the chosen blocks as nondegenerate orthogonal summands. For the sum $L$ of all unchosen blocks use the alternating space $L\oplus L^*$ with pairing
$$
\langle(x,f),(y,g)\rangle=g(x)-f(y).
$$
Place the old $L$ in the first half and add no tensor entries on the second half. The support is exactly the old space in each mode. Any symplectic comparison restricts to an old comparison and thus preserves every named block. On each chosen block it preserves the prescribed form. Conversely an old comparison meeting those requirements extends on each added half by the inverse transpose of its map on $L$. This works also in characteristic two. With standard alternating blocks the ambient form becomes standard just by a coordinate permutation.

In [Theorem 1](partitions.md) all these hypotheses hold. On the first mode the original $A_i$ are preserved because the induced action on the slice space respects its decomposition into the original image and the edge space, and its original part preserves each $A_i^*$. The other modes are handled by the graph. The tensor has full supports. Choose precisely the blocks belonging to the input, leaving private and graph coordinates unchosen. Thus **partitioned independent symplectic comparison reduces to ordinary independent symplectic comparison in linear total length**, uniformly in the number of parts. Any mixture of general linear and symplectic blocks is possible.

## All five actions

The five triples are
$$
(P,Q,R),\quad(P,P,Q),\quad(P,P^{-{\rm t}},Q),\quad
(P,P,P^{-{\rm t}}),\quad(P,P,P).
$$
Each different letter represents an independent standard symplectic transformation. Since $P^{-{\rm t}}=JPJ^{-1}$ for the standard alternating matrix $J$, a fixed identification makes every dual occurrence natural. This conversion permutes and signs coordinates.

**Encoding a source action.** Give each occurrence its own block. For each repeated variable connect its occurrences by a tree. For an edge joining two modes insert the invariant bivector with matrix $J^{-1}$ in these two blocks, tensored with the first basis vector of a fresh symplectic plane in the third mode. The data triple is disjoint from the new triples. A partitioned comparison on an edge must carry the distinguished vector to a nonzero multiple of itself and consequently satisfies
$$
P_i J^{-1} P_j^{\rm t}=\alpha J^{-1}.
$$
Thus $P_i=\alpha P_j$ and $\alpha^2=1$. The data equation is therefore the repeated comparison up to a single overall sign. Absorb that sign by multiplying the transformation of a variable occurring an odd number of times by the sign. Such a variable exists because the total is three. In the forward direction use the given repeated maps and identity on the planes. Apply the preceding partition removal and symplectic extension.

**Producing any target action.** Merge the ambient symplectic spaces of modes assigned to a common target letter by orthogonal direct sum. Embed the tensor on the respective summands, padding by zeros. In each mode its support is precisely the corresponding space from Theorem 1 before the added dual halves. A target comparison preserves these supports and restricts to three independent invertible comparisons of that tensor. The restrictions preserve each chosen block by the graph construction and hence its alternating form. This argument allows the form on the entire support to be degenerate. Conversely the direct sum of the three symplectic lifts works. Convert dual occurrences back if needed. All increases are linear, proving the result for every ordered pair.

## Higher order and other forms

Apply [Theorem 2](order.md) and choose as nondegenerate blocks just the leaves in its three trees. All internal and auxiliary transformations are free to lift on the added halves. A standard symplectic matrix has symplectic inverse transpose, so the even and odd depth rules extract exactly symplectic input transformations. Hence independent symplectic order-$d$ comparison reduces to one independent symplectic three-tensor of $O(n^d)$ entries for equal even sides. Additional ambient transformations on the complements preclude using the earlier exact unit factor for these padded comparisons.

For standard orthogonal groups and standard unitary groups with a field involution, Theorem 2 requires no doubling. Inverse transposes, tensor products, coordinate permutations, duals and direct sums of standard isometries are standard isometries. Use the specified lift with all free units one. Conversely restrictions to the recovered coordinate blocks preserve the standard forms. This gives the same entry bound for those independent actions.

For a real mixed orthogonal space replace the alternating pairing on the added halves by $g(x)+f(y)$. Taking no chosen blocks realizes ordinary three-tensor comparison in signature $(r,r)$ on a slot of dimension $r$ after ordinary concise encoding. In diagonal coordinates the two halves may be taken on the lines $e_i+e_{r+i}$ and $(e_i-e_{r+i})/2$. Extra unused nondegenerate dimensions allow any larger positive and negative indices. For a prescribed nonsymmetric bilinear form, including a singular one, an upper reduction to ordinary TI follows by appending the form as a named tensor in [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135#page=14). For example the nonsymmetric form with block matrix $\left(\begin{smallmatrix}0&I\\0&0\end{smallmatrix}\right)$ has the coordinate halves as its two radicals. Its isometries are exactly $P\oplus P^{-{\rm t}}$, so putting the data on the first halves gives TI hardness. These examples address [Questions 1.8 and 1.11](https://arxiv.org/pdf/2306.03135#page=10) without classifying every signature or form. In the symplectic case taking no chosen blocks gives ordinary TI hardness, and the reverse inclusion is their form reduction. We make no priority claim for that equivalence.
