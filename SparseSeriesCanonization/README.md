# Canonization of rational series under alphabet permutations with hidden interaction errors

Let $I$ be a finite alphabet, optionally colored. Let $A:I^*\to\mathbb Q$ be given by a weighted automaton, so that
$$ A(i_1\cdots i_k)=\alpha T_{i_1}\cdots T_{i_k}\beta . $$
We compare **series**, allowing arbitrary changes of presentation, and one color-preserving permutation of letters at all positions. For any function $L:I^*\to\mathbb Q$ define its letter rank by
$$ \dim\operatorname{span}\big\{ (L(uiv))_{i\in I}: u,v\in I^* \big\}. $$

**Theorem.** Suppose there exists a function $L$ of letter rank at most $r$ such that the graph joining distinct letters appearing together in any word with $A(w)\ne L(w)$ excludes $K_h$ as a minor. There is a deterministic algorithm producing a canonical weighted automaton up to permutation of the alphabet, a witnessing letter order and generators for the letter automorphism group in
$$ f(r,h) N^{O(1)} $$
bit time for explicit input length $N$. The parameters are common bounds. The dimension of the given automaton is unrestricted. The same holds over an explicitly represented finite field with its size as an additional parameter.

The ideal need not even be recognizable by a finite weighted automaton. For an example of the promise, start with transition matrices in an unknown $r$-dimensional linear space and add arbitrary recognizable series supported on words inside cliques of an unknown planar graph on the alphabet. There is no bound on word length or on the number of changed values.

The proof extends [tensor pair prediction](../TensorMinorCanonization/README.md) to all word lengths at once. It has to preserve the unknown ideal's dependence on **unmarked** letters even when the ideal slices lie outside the observed span.

## 1. Ordered alphabets

We recall the linear algebra used below. See also [Kiefer, Notes on Equivalence and Minimization of Weighted Automata](https://arxiv.org/abs/2009.01217). Given a finite list of series in linear representations we can find a basis of the vectors of simultaneous values on words, with witnessing words. Use the direct sum transition matrices, the concatenated initial row and one final column per output, extended by zeros. Starting with the empty word, keep independent reachable rows, appending every letter to each retained row. The final span is stable and contains every reachable row. Project onto the outputs and retain independent projected rows. In particular this tests equality and finds all linear dependences of series.

There is a canonical exact description for a series on an ordered alphabet. Select the first independent Hankel rows $v\mapsto A(uv)$ in length-lexicographic order of $u$. Extend only retained prefixes, since appending the same letter preserves an earlier dependence on smaller words. Test dependence by restricting the reachable rows to a basis of the span of the columns $T_v\beta$, obtained by the reverse construction. Record the coordinates of the empty prefix, the append maps in the selected basis, and evaluation at the empty suffix. This realizes the series and depends only on its values. Include the zero-dimensional case. These procedures take polynomial bit time. Witnessing products have length at most the representation dimension plus one, so a common denominator for the input matrices and the elementary bound on products give polynomial bit lengths. Solve systems by independent minors. No repeatedly fitted coordinates are needed to generate the testing products.

## 2. Recovering functions on two marked positions

Write $n=|I|$ and take $n\ge2$, $h\ge2$, $r\ge1$ without loss. Consider the $n^2$ functions
$$ A_{ij}(u,v,w)=A(uivjw). $$
They have polynomial-size representations on strings $u\#v\#w$ with a fresh separator. Use three copies of the original states and insert $T_i,T_j$ on the two separator transitions, rejecting malformed strings by zero. By Section 1 choose a basis of their span $W$ and express them in it.

Embed $W$ as the first summand of
$$ H=W\oplus F^{n^2+2} $$
over the coefficient field $F$. Regard the observed functions as an array of vectors in $H$. Use [intrinsic block recovery](../IntrinsicBlockRecovery/README.md) exactly as for [rational arrays](../RationalSparseCanonization/README.md). Site $i$ carries a distinguished coordinate and a copy of the dual of $H$. Pair its distinguished coordinate with the dual at $j$ by evaluation on $A_{ij}$, reflect and use zeros elsewhere. Set the symmetric rank bound to $2r$, the corruption count to zero and the degeneracy bound to $2^h$. Read the recovered distinguished-to-dual rectangle as vectors $M_{ij}$ in $H$.

Two facts justify this finite construction.

1. The recovered vectors lie in $W$. Every invertible linear map of the extra summand, acting trivially on $W$, leaves the data unchanged under the corresponding dual changes. Equivariance forces each vector to be fixed, so its extra component is zero by elementary shears. Under alphabet permutations the observed spans transport by relabeling contexts. Extend this isomorphism to the two enlarged spaces. Equivariance under site permutations and internal coordinate changes now shows that the recovered functions transport exactly, independently of all basis choices.
2. In the space of **all functions** on triples of words, the span of $W$ and all $L_{ij}$ has dimension at most $\dim W+n^2$. Embed it linearly and injectively in $H$ extending the given embedding. The ideal rectangle has rank at most $r$ since each column is a linear combination of context evaluation columns in the first letter. Indeed point evaluations span the dual of any finite-dimensional function space by separation. Symmetric dilation doubles this bound. If an off-diagonal block differs, some word containing both letters is erroneous. The same graph therefore controls these block errors. Recovery gives a set $X$ of size at most $B=B(2r,0,2^h)$ such that
$$ M_{ij}=L_{ij}\qquad (i,j\notin X) $$
as functions, by injectivity. One can use seven times the last scale in the intrinsic recovery proof.

The embedding in the second argument is never required as input. Projecting an unknown ideal onto observed coordinates before proving agreement could lose its letter rank in the intervening words.

## 3. A joint rank test with bounded witnesses

Use three tagged copies of the alphabet, ordinary, first mark and second mark. Form the series
$$ M(u\,i^{(1)}v\,j^{(2)}w)=M_{ij}(u,v,w), $$
zero on other strings. It has a polynomial-size representation by summing over $i,j$ and the observed basis functions in Section 2, testing the specified marks in place of the separators. For $Y\subseteq I$ set transitions for **marked** letters in $Y$ to zero to get $M^Y$. This operation does not touch any ordinary occurrences.

Define joint letter rank as the dimension spanned by the columns
$$ (M^Y(x\,i^{(a)}y))_{i\in I}, $$
over all tagged contexts $x,y$ and all three tags $a$, with tag zero ordinary. This rank is computable with actual context witnesses. Take bases of reachable rows and final columns given by word products as in Section 1, and test just their pairs at the three tags. Bilinearity gives the full span. For $Y=X$ the rank is at most $2r$. At ordinary positions the columns belong to the letter space of $L$ or are zero, and at marked positions they belong to its coordinate projection zeroing $X$ or are zero. This uses unrestricted equality in all three word arguments.

The joint rank itself need not be monotone under further masking. We use the following bounded search. Whenever joint rank exceeds $2r$, take a nonsingular minor of order $2r+1$ with witnessing contexts. For each column with ordinary variable site, its fixed context contains the two marked labels. For a marked variable site the fixed context contains one other mark and the row indices supply the variable labels. Invalid patterns have zero columns and cannot occur. Thus at most $3(2r+1)$ labels used at marked positions suffice to preserve the entire minor. Branch on adding one such label to $Y$, stopping at rank success or budget $B$. Test all single and multiple proper subsets of each success for success, retaining only inclusion-minimal solutions. Each minimal solution of size at most $B$ is reached by following choices inside it, since otherwise a minor on that path would survive. There is at least one by the preceding paragraph.

Take the union $Y_*$ of these minimal solutions. It is intrinsic and has size at most $B(3(2r+1))^B$. The series $Q=M^{Y_*}$ has joint letter rank at most $4r$. Indeed start at any successful minimal solution of rank at most $2r$. Extra masking either kills a whole ordinary column or leaves it unchanged. Marked columns are killed or projected by the same additional coordinate mask. The sum of the previous span and its projection suffices. In particular $Q_{ij}=L_{ij}$ for $i,j$ outside $X\cup Y_*$, including all choices of ordinary letters.

## 4. Encoding the predicted and exceptional values

Take a column basis $V$ for the joint letter space of $Q$. Use the row-lattice frame list of Section 1 of the rational array proof, replacing $V$ by $C=VU^{-1}$ for every listed basis $U$. Over a finite field use every ordered column basis instead. These bounded lists of coordinate choices transport under relabeling. Write $s$ for the width of $C$.

For a trial $C$, keep row $C_i$ as a vertex color and form a series on three copies of $[s]$ by contracting each position with a left inverse $D$ of $C$. Concretely replace the transition for tag $a$ and new letter $b$ by
$$ \sum_i D_{bi} T^Q_{i^{(a)}} $$
in a representation of $Q$. Store the canonical ordered description of Section 1 for this small-alphabet series. At every fixed tag pattern the tensor of values lies in the tensor product of copies of the column space of $C$, by extending its basis at each position. Therefore expanding back by $C$ recovers $Q$ exactly, and the contracted series is independent of the left inverse. This also covers zero rank since $Q$ vanishes on the empty word.

Construct a graph on letters with an edge between distinct $i,j$ whenever $Q_{ij}\ne A_{ij}$ or $Q_{ji}\ne A_{ji}$ as functions. These are ordinary equivalence tests on separated words. Off $X\cup Y_*$ this graph is a subgraph of the promised graph, so excludes $K_t$ as a minor for
$$ t=\max\{4,h+B+B(3(2r+1))^B\}. $$
At most one disjoint branch set per removed vertex could meet the exceptional set. Any word whose support is not a clique has two positions witnessing a nonedge. Marking those positions in order gives its observed value by $Q$.

For each nonempty clique and **every ordering** of its letters, store the canonical ordered description of $A$ restricted to that alphabet reindexed in the given order. Keep the empty word value globally. All cliques can be enumerated within the time bound by a degeneracy ordering with at most $2^t$ later neighbors per letter, testing subsets of later neighbors at each first vertex. A clique has fewer than $t$ letters.

Represent each ordered clique by one new vertex colored by its description and size, joined to its letters via private subdivision vertices colored by position. Keep the original graph edges, site colors and distinct vertex types. This excludes $K_{t+1}$ as a minor. Before subdivision a new vertex alone cannot serve as a branch set by degree, and otherwise all new vertices can be removed from a model by shortcuts across their clique neighborhoods. Subdivision preserves the exclusion since each internal vertex has degree two and suppressing the paths preserves any such model.

Apply [excluded-minor canonization](https://arxiv.org/abs/2210.14638) to this graph, retaining a sorted dictionary of colors. Colors may be encoded by attaching two plus their index many leaves per vertex, recoverable by stripping leaves once. Take the least full record over the frame list. Isomorphic series have identical records. Conversely equal records induce a letter bijection preserving the prediction and every stored clique restriction, hence every word value.

Read the letter order from the chosen canonical graph and output the canonical description of the original automaton in that order, retaining the ordered colors. Equal minimizing records always give the same series in this order by the preceding reconstruction. For automorphisms compare individualized copies, extending matching prefixes one letter at a time to obtain representatives of all possible next images under each pointwise prefix stabilizer. These representatives generate the group by successive coset decomposition.

All series constructions use polynomial-size direct sums, restrictions and linear combinations. Rank search nodes mask transitions of the same original representation. Section 1 applies at a bounded number of successive layers of arithmetic, and the lattice frames have bit length bounded by a function of rank times a polynomial in the input length. The other dimension-dependent costs are those of the bounded search, clique records and graph canonization. This proves the stated bit bound. $\square$

This is an alphabet symmetry result under a promise. The algorithm need not recognize whether an arbitrary series admits the hidden explanation.
