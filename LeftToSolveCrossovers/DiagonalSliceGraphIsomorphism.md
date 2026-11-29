# Graph isomorphism for orthogonal and unitary tensors with diagonal slices

Let `A` and `B` be real rational tensors of format `n × n × d`, presented with diagonal matrix slices in the first two modes. Their orbit-equivalence problem under `O(n) × O(n) × O(d)` is polynomial-time equivalent to graph isomorphism. On these same inputs the orbit-equivalence relation under `U(n) × U(n) × U(d)` coincides with the orthogonal one. For Gaussian-rational complex inputs the unitary problem is also graph-isomorphism complete whenever each input's Gram support graph has a vertex adjacent to every other vertex. Hardness in all three settings already holds for binary entries. The scope is diagonal slices in a supplied basis.

## Diagonal-slice rigidity

Write the tensor as a matrix pencil `A(x) = diag(l₁(x), …, lₙ(x))`, where the `lᵢ` are linear forms in the third coordinate. Write `B(x) = diag(m₁(x), …, mₙ(x))` similarly. Over the complexes, local unitary equivalence is the existence of unitary `U,V,W` with

\[
B(x)=U A(Wx)V^* \quad\text{for all }x.
\]

This convention gives the usual tensor orbit because both transposing and conjugating a unitary matrix preserve unitarity. The real case replaces conjugate transpose by transpose and uses real variables and orthogonal matrices.

Multiplying by the adjoint at another argument gives

\[
B(x)B(y)^*=U A(Wx)A(Wy)^*U^*.
\]

On both sides the unconjugated operators are diagonal. As `x,y` vary, the simultaneous eigencharacters on the right are the sesquilinear forms `lᵢ(Wx) overline(lᵢ(Wy))`. The joint eigenspace of such a form is exactly the span of the coordinate vectors with that form. This follows by inspecting one coordinate at a time in the joint eigenvector equations. Thus conjugacy preserves the list of forms with multiplicity. A single permutation matches the two lists. Two nonzero linear forms with the same outer-product form differ by a scalar of modulus one. Indeed, fix a `y` where the first form is nonzero, use equality at `x=y` to compare their absolute values there, and vary `x` with that `y` fixed. A zero form can only match another zero form. In the real case the scalars are signs. Conversely, a permutation and those scalars on the diagonal can be implemented by a permutation on both first modes and the scalars on one of them. This proves the exact orbit criterion without an invertible slice or a distinct-eigenvalue hypothesis.

## Gram matrices and real input

Let `a_i` be the coefficient row of `l_i`. Define `G_ij = a_i a_j^*`, and let `H` be the analogous Gram matrix for `B`. The criterion above is equivalent to

\[
H_{\pi(i)\pi(j)}=d_i\overline{d_j}G_{ij}\quad\text{for all }i,j,
\]

where `π` is a permutation and `d_i` have modulus one. Necessity follows from preservation of the inner product by the common third-mode map. For sufficiency, equality of the Gram matrices after scaling and reordering defines an isometry on the spans of the two ordered row lists. It is well-defined because a linear combination has zero norm in one span precisely when the corresponding combination has zero norm in the other. Extend an orthonormal basis of each span by a basis of its complement to obtain the required third-mode isometry.

For real `G,H`, every nonzero off-diagonal entry satisfies `d_i overline(d_j) = ±1`. On each connected component of the graph of nonzero off-diagonal entries, choose a vertex `r`. Multiplying all phases in that component by `overline(d_r)` makes them signs, since the relative phases along edges are signs. It leaves every Gram equation intact, including the zero entries between components. The isometry between the signed real row spans can then be taken real. This proves equality of the unitary and orthogonal relations on the stated real inputs.

## Reduction of sign switching to graph isomorphism

Construct from `G` a colored undirected graph with two vertices `(i,+1)` and `(i,−1)` per index. Color both by `G_ii` and join them by a special edge whose color is reserved for this purpose. For each distinct pair `i,j` with `G_ij ≠ 0`, join `(i,s)` to `(j,t)` exactly when `st G_ij > 0`, and color the edge by `|G_ij|`. A colored isomorphism must preserve the pairs, so it has the form `(i,s) ↦ (π(i),d_i s)` for signs `d_i`. It preserves the interpair edges and their colors exactly when the signed Gram equations hold. Conversely every signed solution gives a colored isomorphism.

All rational labels are computable with polynomial bit complexity. Assign the same color indices to equal labels across the two graphs. Subdivide each edge with a vertex whose color records its edge color in a palette disjoint from the original vertex colors. To remove vertex colors explicitly, choose `N` at least the number of vertices before this last step in either graph. Assign to each vertex of color index `c ≥ 0` exactly `(N+1)(c+1)` fresh pendant neighbors. The resulting original vertices have degrees in disjoint intervals for distinct colors and exceed all pendant degrees. A graph isomorphism therefore gives an isomorphism preserving the original structure and labels. All graphs produced have polynomial size.

## Complex input with a dominating Gram vertex

The support graph has an edge when the off-diagonal Gram entry is nonzero. Suppose it has a vertex `r` adjacent to every other vertex. With `r` distinguished, use the diagonal entries as vertex labels, label each edge from `r` by `|G_ri|²`, and label every ordered pair of distinct nonroot vertices by

\[
w_{ij}=G_{ij}G_{ri}\overline{G_{rj}}.
\]

These labels are unchanged by unit-modulus switching. Conversely, if they agree after a root-preserving permutation, reindex to make that permutation the identity. Set `d_r=1` and `d_i=overline(H_ri/G_ri)` for `i≠r`. Equality of squared moduli makes these phases have modulus one. Matching the ordered-pair labels then gives every remaining Gram equation by division by the two nonzero root entries.

To avoid choosing a root during the reduction, construct one rooted encoding for each dominating vertex and take their disjoint union. Give the root a type color distinct from the other base vertices, represent every ordered-pair label by a colored center with typed tail and head ports, and include the root edges labeled by squared moduli. Each rooted encoding is connected. A switching isomorphism bijects the choices of root and hence matches the unions. An isomorphism of the unions must match at least one connected component, which supplies a root-preserving isomorphism and therefore a switching isomorphism. The size remains polynomial. If all coordinates have Gaussian-rational input entries, the products and squared moduli used as labels are exactly Gaussian rational or rational. The same graph-label removal applies after the port encoding.

## Graph-isomorphism hardness with binary entries

For a simple graph on `n ≥ 1` vertices, take one coefficient row `a_i` for each vertex. Use one coordinate for each possible unordered vertex pair, `n` private coordinates per vertex, and one coordinate shared by all vertices. In the pair coordinates, place a one at both endpoints of every edge and zero elsewhere. In the private coordinates of vertex `i`, place `n−deg(i)` ones for its own row only. Put a one in the shared coordinate in every row. The coefficient rows are binary, dimension depends only on `n`, and

\[
G=nI+\operatorname{Adj}(X)+J,
\]

where `J` is the all-ones matrix. Thus distinct vertices have inner product one or two according to adjacency. The first two tensor modes simply place these coefficient rows on the diagonal. A graph isomorphism permutes the Gram matrix and hence gives tensor equivalence. Conversely tensor equivalence preserves the absolute values up to permutation, which recovers graph adjacency. The third mode dimension is `n² + binom(n,2) + 1`. The dense input formed from these rows still has polynomial size. The support graph is complete, so hardness also holds under the complex support promise.

## Scope and sources

Commuting normal slices can each be diagonalized by a common orthonormal basis within one tensor, so the exact diagonal orbit criterion extends mathematically to that class. The stated bit reductions take diagonal input as given and require no algorithm for exact eigencoordinates. They apply only to this slice family within the classical-group tensor-isomorphism problem.

The Left to Solve proof of the commuting-pair dimension bound supplied a concrete reason to inspect commutative algebras generated by slice products. The orbit invariant uses their full joint eigencharacters instead of their dimension. General orthogonal and unitary tensor isomorphism were already shown GI-hard by Chen, Grochow, Qiao, Tang and Zhang, using directed edge matrix units and reductions between tensor actions. The lower bound here restricts the instance to diagonal slices. Monomial tensor actions and signed switching are established methods. [Classical-group TI, Proposition 3.1 and Theorem 1.6](https://arxiv.org/abs/2306.03135) The written contribution is their assembly into the stated restrictions of the orthogonal and unitary orbit problems. This proof has not been formalized and priority remains provisional. [Pinned Left to Solve Gerstenhaber proof](https://github.com/lefttosolve2/open-math-agents/blob/1af94c6baf6d85bf711a7f6b91964005f6ac8cf0/proofs/Gerstenhaber.finrank_adjoin_pair_le.lean) · [Monomial tensor and code equivalence](https://doi.org/10.1007/s10623-024-01375-0) · [Signed graph switching](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.MFCS.2020.20)
