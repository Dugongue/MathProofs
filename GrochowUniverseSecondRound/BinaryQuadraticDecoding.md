# Recovering binary quadratic graphs with vertex and adjacency errors

Let \(V\) have even dimension \(d\ge 4\) over \(\mathbb F_2\). Let \(Q\) be a quadratic form with nondegenerate polarization \(B\) and let \(M\) be the number of vectors of norm one. In the quadratic graph, distinct norm-one vectors are adjacent if \(B(x,y)=0\). Delete any \(r\) vertices and flip any collection of surviving edges and nonedges, with at most \(e\) flips incident to each surviving vertex. Put
\[
 N=M-r,\qquad C=2^{d-2},\qquad s=2^{d/2-1},\qquad E=N-C-s,\qquad P=2N-3C-s.
\]

**Theorem.** If \(8e<E\) and \(4e<P\), the observed graph determines its full quadratic model, the placement of every survivor, the missing vertices, and the true adjacency of every survivor pair. A deterministic polynomial-time algorithm recognizes and reconstructs such inputs without being given \(r,e,d\) or the type of \(Q\). Every isomorphism between two promised observed graphs extends uniquely to a linear isomorphism of their full quadratic spaces. The same result holds for the complementary adjacency convention, with the convention fixed when claiming uniqueness.

With no deletions the flip budget approaches \(M/16\) as \(d\) grows. In the absence of flips, the inequalities allow the deletion budget to approach \(M/4\). An additional erasure-only algorithm below increases that budget to nearly \(M/2\). This strengthens the earlier project guarantee \(r+4e\le 2^{d-4}/64\) for binary quadratic graphs. The earlier method used projective common-perpendicular counts. The binary method reconstructs the exact code from noisy rows. The ambient binary polar adjacency codes and their noise-free ranks were previously studied by Haemers, Peeters, and Van Rijckevorsel. [Grochow–Urisman, Open Question 1.9](https://arxiv.org/html/2606.26244v2#S1.SS3) [Haemers–Peeters–Van Rijckevorsel, §4.4](https://pure.uvt.nl/ws/files/327256/fulltext.pdf#page=7)

## Counts in the norm-one set

Let \(S_0=\{x:Q(x)=1\}\), let \(S\subseteq S_0\) be the surviving set, and write \(\sum_x(-1)^{Q(x)}=\varepsilon 2^{d/2}\) with \(\varepsilon\in\{-1,1\}\). Squaring the sum and substituting \(x+v\) for the second input gives \(2^d\) for its square, since \(\sum_x(-1)^{B(x,v)}\) vanishes for \(v\ne0\). It follows that \(M=2C-\varepsilon s\). For any \(v\ne0\), translating the quadratic character sum by \(v\) gives
\[
 \sum_{x\in S_0}(-1)^{B(v,x)}=-\varepsilon (-1)^{Q(v)}s .
\]
Thus the number of \(x\in S_0\) with \(B(v,x)=1\) is \(C\) if \(Q(v)=0\) and \(C-\varepsilon s\) if \(Q(v)=1\). After deletion this number is at least \(N-C-s=E\). Indeed, for the positive type the smaller full count is \(C-s\) and \(r=2C-s-N\), and for the negative type it is \(C\) and \(r=2C+s-N\).

Both \(x\) and \(x+v\) have norm one exactly when \(x\in S_0\) and \(B(v,x)=Q(v)\). The same counts give exactly \(C-\varepsilon s\) choices of \(x\) for every \(v\ne0\). Losing either endpoint to deletions rules out at most \(2r\) choices. Therefore the number of ordered survivor pairs with sum \(v\) is at least
\[
 C-\varepsilon s-2r=2N-3C+\varepsilon s\ge P.
\]
Unordered survivor pairs with sum \(v\) form a matching, since each \(x\) has only the partner \(x+v\).

## Recovering the exact polar evaluation code

For each \(v\in V\), define its word \(w_v=(B(v,y))_{y\in S}\). The set of these words is a binary linear code. The preceding weight bound gives Hamming distance at least \(E\) between distinct words and proves that \(v\mapsto w_v\) is injective. It also shows that the survivors span \(V\), since a proper span would have a nonzero polar annihilator.

Convert observed adjacency to the nonperpendicular relation on distinct pairs and set its diagonal to zero. Write the resulting row at \(x\) as \(\widetilde w_x\). Its distance from \(w_x\) is at most \(e\). Although the algorithm does not know \(d\), it determines it uniquely by checking the intervals
\[
                  (3C+s)/2<N\le 2C+s
\]
for even dimensions. The promise \(P>0\) and the shell cardinality imply this interval. They are disjoint since the next even dimension replaces \(C,s\) by \(4C,2s\).

For each unordered pair of distinct observed vertices \(x,z\), record the vector \(\widetilde w_x+\widetilde w_z\) together with its endpoint indices. Add a single artificial zero word. Call two records related when their observed words have distance at most \(E/2\). Records with the same underlying codeword have distance at most \(4e<E/2\), and records with different underlying codewords have distance at least \(E-4e>E/2\). The connected components therefore partition the records by their true words, and every word occurs by the lower bound on pair counts. The artificial zero word gives the zero component.

For a nonzero component and a coordinate \(y\), take the majority bit at \(y\) among its records. By input symmetry, at most \(e\) row indices have an incorrect observed entry in column \(y\). Each belongs to at most one pair in the component, because it is a matching. Thus at most \(e\) observed parity bits are wrong in a component of size at least \(P/2>2e\). Majority recovers \(w_v\) exactly at every coordinate. The complete code is now available intrinsically, without coordinates on \(V\).

## Recovering the form and verifying the model

Decode each observed row to its unique nearest codeword. Its true word is within distance \(e\) and all other words are at distance at least \(E-e>e\). Choose a basis \(w_{x_1},\ldots,w_{x_d}\) from the decoded survivor words and express all survivor labels in this basis. The polar matrix on this basis is \(B(x_i,x_j)=w_{x_i}(x_j)\). Since \(Q(x_i)=1\), the uniquely determined refinement is
\[
 Q\Bigl(\sum_i a_i x_i\Bigr)=\sum_i a_i+\sum_{i<j}a_i a_j B(x_i,x_j),\qquad a_i\in\mathbb F_2.
\]
Enumerate its norm-one vectors to obtain the full graph and missing vertex set.

On arbitrary input, reject if the candidate dimension is absent, the majority or nearest-word steps have a tie, or the resulting words fail to form a code with the claimed dimension. Check that decoded survivor words are distinct and span the code. Check the polar matrix is alternating and nonsingular, all observed labels have norm one, and reconstruction has the claimed dimension and order parameters. Compute the maximum incident flip count from the reconstructed noisy input and reject unless the two strict inequalities hold. Each survivor is assigned one vector, so verification of this explicit full model suffices for soundness. On a promised input the proof of recovery gives every check. An elementary implementation uses \(O(N^5)\) bit comparisons for the pairwise Hamming stage. The remaining linear algebra, model verification, and enumeration of the \(2^d=O(N)\) ambient vectors all take polynomial time. The code check may simply compare the set of encoded words to the span of a greedily chosen basis, after rejecting a wrong dimension.

An isomorphism of observed graphs permutes all recorded pairs and word coordinates, hence transports the exact code and decoded words. Coordinate permutation is linear. It preserves the polar pairing on decoded survivor basis vectors by the evaluation rule, and preserves their norm values, so it is an isometry on the entire recovered space. It is unique because the survivors span. This argument also proves that any two verified models of the same input are identified by the unique map extending its vertex labels.

## A larger erasure-only range

If no adjacencies have been flipped, assume only \(N>C+s\), or equivalently \(r<C-(1+\varepsilon)s\). The same polar weight bound shows that the true words \(w_v\) are distinct and that the survivors span. The exact observed rows therefore generate the entire code directly. Their rank gives \(d\), and their entries label the survivor words. Read the form from any survivor basis, as before. The same explicit verification recognizes this promise class, and intrinsic coordinate permutation gives the same uniqueness statement. This recovers models after deletion of almost one half of their vertices as \(d\) grows.

## Sharpness of the clean extension threshold

For even \(d\ge6\), take the negative type \(\varepsilon=-1\), choose a nonzero singular \(v\), and keep exactly \(S_0\cap v^\perp\). Such a \(v\) exists since the full space has \(2C-s>1\) vectors of norm zero. By the norm-one counts the kept set has size \(C+s\). For a kept vertex \(x\), the distinct vertex \(x+v\) is also kept and it has identical polar pairings against every kept vertex. Swapping this pair and fixing the others is a graph automorphism. The \(C+s-2>C\) fixed vertices span \(v^\perp\), since every proper subspace of that hyperplane has at most \(C\) vectors. Therefore no linear map can extend the observed swap. This proves sharpness of the uniform threshold for the extension property.

These are written proofs. The accompanying [finite controls](check_graph_results.py) check the exact reconstructed word set and decoded survivor rows on eight deterministic seeded noisy and erasure examples of both types in dimensions six and eight. Four further instances check exact row spans at the clean threshold plus one survivor.
