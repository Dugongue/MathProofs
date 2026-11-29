# Graph isomorphism for Gaussian-rational diagonal unitary tensors

Local unitary isomorphism of explicitly given `n × n × d` tensors over the Gaussian rationals with diagonal slices is polynomial-time equivalent to ordinary graph isomorphism. This holds for every support graph of the coefficient Gram matrix. The unitary matrices may have arbitrary complex entries. The upper bound uses Euclidean gcd computations and finite directed graph encodings. The lower bound holds for binary tensors.

## From diagonal tensor equivalence to switching

Write the diagonal entries of the slice pencil as linear forms `a_i x`, with coefficient rows `a_i`. Let `G_ij = a_i a_j*`; use `H` for the other tensor. A local unitary equivalence of pencils has the form `B(x) = U A(Wx) V*`. It gives `B(x)B(y)* = U A(Wx)A(Wy)* U*`. On each side the slice-product family before conjugation is diagonal. A common eigencharacter is a rank-one sesquilinear form `(a_i Wx) overline(a_i Wy)` or the corresponding form for `B`. Its joint eigenspace is the span of the coordinate vectors carrying that form. Thus a common conjugacy matches the list of those forms, with multiplicities, by a single permutation. Equal rank-one forms give rows that differ by unit-modulus scalars, including the case of zero rows. Conversely such a matching of rows after a common right unitary `W` yields a local tensor equivalence by a diagonal unitary and the common permutation in the two slice modes.

Equality of Gram matrices defines an isometry on the spans of the given ordered rows, which extends to an isometry of the full third-mode space. This gives the exact test

\[
H_{\pi(i)\pi(j)}=\xi_i\overline{\xi_j}G_{ij},\qquad |\xi_i|=1,
\]

for some permutation `π` and phases `ξ_i`. In particular `π` must preserve the diagonal labels and the squared magnitudes of all off-diagonal entries. Make a simple support graph with an edge for each nonzero off-diagonal entry. Each edge yields two ordered entries, one for each direction.

## A common multiplicative coordinate system

Use a common polynomial-time computation on the two input matrices. Express every nonzero off-diagonal entry as a quotient of Gaussian integers. Take all of the nonzero numerators and denominators together. Normalize each nonzero Gaussian integer to the unique associate with positive real part and nonnegative imaginary part, recording its unit factor in `{1,i,−1,−i}`.

Continue splitting the lists of Gaussian factors as follows. If two distinct normalized nonunit factors `a,b` share a nonunit gcd `g`, replace occurrences of each by `g` and its exact quotient, removing units and recording the rotations from normalization. Since `a,b` were nonassociate, at least one of the two replacements increases the total number of nonunit factor occurrences. This number is at most the sum of the base-two logarithms of the original Gaussian integer norms, since every nonunit factor has norm at least two and factorizations preserve the norm product. Each intermediate factor divides an original entry numerator or denominator up to a unit, so its coordinates retain polynomial bit length. Gaussian gcd uses Euclidean division by rounding both rational coordinates of the quotient to nearest integers. Each nonzero remainder has norm at most half the divisor's norm. The total splitting computation therefore takes polynomial bit time. This is a direct coprime-basis refinement in the Gaussian integers. [Bernstein, *Factoring into coprimes in essentially linear time*](https://cr.yp.to/lineartime/dcba-20040404.pdf)

The final distinct factors `p_1,…,p_k` are pairwise coprime nonunits. Map additive coordinates to Gaussian rationals by

\[
\varphi:\mathbb Z/4\mathbb Z\times\mathbb Z^k\longrightarrow\mathbb Q(i)^\times,
\qquad
(c,z_1,\ldots,z_k)\longmapsto i^c\prod_{\ell=1}^{k}p_\ell^{z_\ell}.
\]

This map is injective since a Gaussian prime dividing any `p_l` divides none of the other factors. Once all the exponents vanish, the unit determines `c`. Every nonzero entry on either off-diagonal has known coordinates `g_ij` or `h_ij` in this shared group, by subtracting the recorded denominator coordinates from the numerator coordinates. Let `L` bound the absolute values of all integer coordinates. The factor occurrence bound above makes the numerical value of `L` polynomial in the input length.

## Finite lifts encode the permutation and the switching equations

Use modulus four for the first coordinate and choose `m = max(3,2nL+1)` for all the integer coordinates. Build a colored directed graph for each input. It has one base vertex per index, colored by the diagonal entry. Every nonzero off-diagonal entry gives a directed base edge with its squared magnitude as a color. For each base vertex and coordinate `l`, create a fiber indexed by the residues modulo that coordinate's modulus. The fiber vertices have a color reserved for their coordinate. Attach the entire fiber to its base vertex with edges of a reserved type. Put directed successor edges inside each fiber, from residue `a` to residue `a+1`. For each ordered support edge `ij`, put a directed edge of a separate type from `(i,l,a)` to `(j,l,a+g_ij,l)` for every residue `a`. Use `h` instead of `g` for the second graph.

An isomorphism sends the base vertices by one permutation `π`. The attachment edges force the same permutation on the base index of every fiber. A bijection of a directed successor cycle commuting with its successor is a translation. Write its shift as `t_i,l` for that fiber. Preserving each gain edge is therefore equivalent to

\[
h_{\pi(i)\pi(j),\ell}-g_{ij,\ell}=t_{j,\ell}-t_{i,\ell}
\]

modulo the coordinate's modulus. Conversely any permutation preserving the base labels and any such translations give an isomorphism. The separate coordinate fibers keep the graph polynomial in size. For this construction the number of fibers is `n(k+1)`, each has size at most `max(4,m)`, and the gain edges contribute at most `n²(k+1) max(4,m)` arcs. [Gain switching and graph lifts](https://people.math.binghamton.edu/zaslav/Tpapers/bg1.jctb1989.pdf)

Suppose the two graphs are isomorphic. Reindex by `π` and let `δ_ij = h_ij−g_ij` denote the coordinate vector in the original infinite group. Matching magnitudes and Hermitian symmetry give

\[
\left|H_{ij}/G_{ij}\right|=1,
\qquad H_{ji}/G_{ji}=\overline{H_{ij}/G_{ij}}=(H_{ij}/G_{ij})^{-1}.
\]

Injectivity of `φ` gives `δ_ji = −δ_ij`. Fix a spanning tree in each component. In each free coordinate, sum its residuals with signs along any fundamental cycle. The modular equations make the sum divisible by `m`. The cycle has length at most `n`, with residuals of magnitude at most `2L`, so the sum vanishes as an integer. In the torsion coordinate the modular equations already make all cycle sums zero in `ℤ/4ℤ`. Choose a root in each component and assign the zero vector there. Add residuals along the tree paths to get potentials `b_i` satisfying `δ_ij = b_j−b_i` on the tree. The fundamental-cycle checks imply the same equality on every other edge. An isolated vertex just gets zero. Put `ξ_i = φ(−b_i)`. Each component's root has `ξ=1` and every edge ratio is `ξ_i/ξ_j` of modulus one, so all `ξ_i` are phases. This proves the original Gram equations on support edges. The base labels give the diagonals and the absent edges give the zeros.

Conversely suppose the Gram equations hold with complex phases. Normalize every component's root phase to one by dividing all its phases by the root phase. The ratio on any edge belongs to the image of `φ`, so following the tree paths shows that each normalized phase belongs to this image. Negating its additive coordinates and reducing them in each fiber gives the translations in the finite graphs. The graphs are therefore isomorphic. Both arguments include empty support, with or without zero coefficient rows.

The resulting colored digraph is an ordinary graph-isomorphism instance after a polynomial conversion. Represent a colored directed edge by an undirected path with a typed tail vertex, an edge-color vertex and a typed head vertex. The new types distinguish these vertices from all original vertices. Reuse color indices across the two graphs. To remove colors, choose `N` at least the number of vertices in either graph at this point, and give each vertex of color index `c` exactly `(N+1)(c+1)` private pendant neighbors. The disjoint degree intervals recover all original vertices and their colors. This proves the claimed deterministic polynomial many-one upper bound.

## Binary lower bound and relation to the source proofs

For a simple graph on `n` vertices, form one binary row per vertex with shared pair coordinates and private coordinates. Put a one in the coordinate of each edge at both its endpoints, add `n−deg(i)` private ones for vertex row `i`, and add one shared all-ones coordinate. These rows give `G = nI + Adj + J`, with `J` the all-ones matrix. Its off-diagonal magnitudes recover adjacency and every graph isomorphism matches the Gram matrices. Choosing pair coordinates for all possible edges and `n` private coordinates per vertex fixes the dimension across all graphs on `n` vertices. Placing the rows on the tensor diagonal proves hardness in the explicit binary model.

The earlier MathProof diagonal-slice theorem used a dominating support vertex to compare rooted triangle gains. The finite lifts above instead check all fundamental cycles for an unknown common permutation and work without a support restriction. Left to Solve's accepted commuting-matrix proof motivates the use of joint slice-product characters from that earlier work. Its accepted switching-reconstruction proof gives a counterexample to recovery from a deck of switched digraphs. The base attachments in this construction preserve one common vertex permutation across all voltage coordinates. The general hardness of unrestricted orthogonal and unitary TI is due to Chen, Grochow, Qiao, Tang and Zhang. This is a written proof and priority for this exact restricted upper bound remains provisional. [Pinned commuting-matrix proof](https://github.com/lefttosolve2/open-math-agents/blob/1af94c6baf6d85bf711a7f6b91964005f6ac8cf0/proofs/Gerstenhaber.finrank_adjoin_pair_le.lean) · [Pinned switching-reconstruction proof and credit](https://github.com/lefttosolve2/open-math-agents/blob/1af94c6baf6d85bf711a7f6b91964005f6ac8cf0/proofs/opg-switching-reconstruction-of-digraphs.lean) · [Classical-group TI](https://arxiv.org/abs/2306.03135)
