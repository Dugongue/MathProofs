# Integer skew-symmetric completion first becomes undecidable at rank four

An input prescribes integer values in some positions of the upper triangle of a square matrix. A completion fills the other upper-triangular entries with arbitrary integers, puts zeros on the diagonal, and uses skew symmetry for the lower triangle. Rank is measured over \(\mathbb Q\). This is a model for fitting cardinal pairwise-comparison scores with a shared item embedding. [Gleich and Lim, Rank Aggregation via Nuclear Norm Minimization](https://arxiv.org/abs/1102.4821) · [Chen, Li and Ma, Nonconvex Matrix Completion with Linearly Parameterized Factors](https://www.jmlr.org/papers/volume23/21-1148/21-1148.pdf)

**Theorem 1.** For each fixed rank budget, the decision problem for integer skew-symmetric completion is in P at budgets \(0,1\), NP-complete at budgets \(2,3\), and computably enumerable complete at every budget at least \(4\). Deciding existence of rank exactly two is NP-complete. The rank-two lower bound uses only binary observations.

## Rank two and integer determinants

Every skew-symmetric integer matrix of rank at most two is of the form

\[
xy^{\mathsf T}-yx^{\mathsf T},\qquad x,y\in\mathbb Z^n.
\]

To prove this for a matrix \(M\) of rank two, let \(L=\mathbb Z^n\cap\operatorname{col}_{\mathbb Q}(M)\). This is a saturated rank-two sublattice. The quotient \(\mathbb Z^n/L\) is finitely generated torsion-free and hence free, so extend a basis of \(L\) to a unimodular matrix \(U\). The skew matrix \(U^{-1} M U^{-\mathsf T}\) has all columns in the first two coordinate directions and therefore all rows in the first two coordinate directions as well. Its first block is \(\begin{pmatrix}0&c\\-c&0\end{pmatrix}\) with \(c\in\mathbb Z\). If \(u_1,u_2\) are the first two columns of \(U\), then \(M=(c u_1)u_2^{\mathsf T}-u_2(c u_1)^{\mathsf T}\). The zero matrix is obtained with \(x=y=0\).

The prescribed scores thus ask for integer vectors \(v_i=(x_i,y_i)\) with \(\det(v_i,v_j)=P_{ij}\) on an arbitrary oriented observation graph. The polynomial-certificate argument for rectangular rank two works on this graph without a bipartition. For completeness, set a vertex to zero if all its incident labels are zero. A retained vector's positive content divides all its incident labels, so guess the contents in binary and divide out to obtain primitive vectors. Each primitive vector is \(g_i e_1\) for \(g_i\in\mathrm{SL}_2(\mathbb Z)\). The determinant label \(d\) is the lower-left entry of \(g_i^{-1}g_j\). With \(T=\begin{pmatrix}1&1\\0&1\end{pmatrix}\), for nonzero \(d\) this puts the relative matrix in one of the double cosets \(\langle T\rangle A_{a,d}\langle T\rangle\), where \(A_{a,d}\) has first column \((a,d)^{\mathsf T}\) and \(a\) ranges over unit residues modulo \(|d|\). Left shears change \(a\) by multiples of \(d\) and right shears fix the first column. For \(d=0\) the representatives are \(I,-I\). The chosen representatives have polynomial-length binary descriptions and straight-line power words via extended Euclid. [Diekert and Elder, Proposition 15.6](https://arxiv.org/pdf/1701.03297)

Write each chosen relative transfer as \(T^{p_e}A_e T^{q_e}\). Choose a rooted spanning forest and assign every vertex the signed product of transfers along its tree path. An edge outside the forest then gives the product-one equation for its fundamental loop. Put these finitely many loop words \(W_1,\ldots,W_m\) into the single equation

\[
zW_1zW_2\cdots zW_m z^{-m}=1
\]

in \(\mathrm{SL}_2(\mathbb Z)*\langle z\rangle\). The separator leaves a positive power of \(z\) between any two surviving nontrivial loop syllables, so the combined equation holds exactly when every loop equation holds. This is a polynomial-size compressed exponent equation in a fixed virtually free group. Signed exponents can be represented by differences of nonnegative exponents, with consistent reuse wherever a variable repeats. A fixed virtually free group is virtually special, and the compressed exponent-equation problem with repeated variables is in NP for fixed virtually special groups. [Lohrey and Zetzsche, Section 3 and Theorem 18](https://arxiv.org/pdf/1509.05957)

For hardness, reduce graph 3-colorability. Use one row vector for each input vertex and one private column with prescribed dot product one per row, forcing the rows primitive. For an edge \(i\to j\), add a new column with dot products one against row \(i\) and zero against row \(j\). Such a column exists exactly when the absolute determinant of the two primitive rows is one. Thus adjacent rows reduce to distinct nonzero vectors modulo two. Conversely use \((1,0),(0,1),(1,1)\) for any proper 3-coloring and choose the sign of each primitive perpendicular column to obtain the required dot product one. Rotate all columns \((a,b)\mapsto(-b,a)\) and use disjoint sets of positions for rows and rotated columns. Their cross determinants are exactly the observed dot products, and all same-side scores may be filled freely. This is a binary skew instance. A disjoint pair with observed score one can always be fitted and forces rank at least two. [Garey, Johnson and Stockmeyer, graph 3-colorability](https://doi.org/10.1016/0304-3975%2876%2990059-1)

For rank exactly two, if some observation is nonzero, any feasible solution at budget two has exact rank two. If all observations are zero, exact rank two is possible exactly when there is an unobserved upper-triangular entry. Assign it the value one and fill every other free entry with zero. Skew ranks are even, giving the statements at budgets zero, one and three.

## A four-dimensional symplectic anchor implements three dot-product coordinates

Let \(e_1,e_2,f_1,f_2\) be the standard basis of \(\mathbb Z^4\). Use the bilinear skew-symmetric form \(\omega\) with \(\omega(e_i,f_j)=\delta_{ij}\), all \(e\)-\(e\) and \(f\)-\(f\) pairings zero, and matrix \(J=\begin{pmatrix}0&I_2\\-I_2&0\end{pmatrix}\). Prescribe \(J\) on four anchor vertices. The upper-right block of any completion is a matrix \(B\), which consists of the scores from the anchors to the other vertices. Writing the lower-right block as \(D\), block elimination gives

\[
\operatorname{rank}\begin{pmatrix}J&B\\-B^{\mathsf T}&D\end{pmatrix}
=4+\operatorname{rank}(D+B^{\mathsf T}J^{-1}B).
\]

Hence rank at most four holds exactly when all scores come from vectors for the other vertices with coordinates given by the columns of \(J^{-1}B\). The inverse \(J^{-1}\) is integral, so the chart works over the integers as well as over the rationals.

To lift an ordinary rectangular width-three instance, introduce a vertex for each row and another for each column. For each row vertex \(r\) prescribe \(\omega(e_1,r)=0\), and for each column vertex \(c\) prescribe \(\omega(f_1,c)=0\). These pins force the row vertices into \(\langle e_1,e_2,f_2\rangle\) and column vertices into \(\langle f_1,f_2,-e_2\rangle\). The displayed bases are dual for the indicated skew pairing, so

\[
\omega(a e_1+b e_2+c f_2,\,p f_1+q f_2-r e_2)=ap+bq+cr.
\]

Specify the original observed dot products as cross scores and leave all remaining non-anchor scores free. The anchor chart proves equivalence in both directions. Any integer matrix of rank at most three has width-three integer factors by the column-lattice argument. Shitov's reduction from integer polynomial solvability to rank-three completion now gives computably enumerable hardness at skew rank four. Enumeration of all integer completions gives membership. Larger even budgets are handled by adjoining a fully prescribed skew identity block of the required even rank and prescribing zero on all cross entries. Odd budgets reduce to the preceding even budget. [Shitov, Theorem 7](https://arxiv.org/pdf/1611.01559)

**Theorem 2.** The same lift gives instances on a single fixed mask whose prescribed upper-triangular scores are all zero or one except one varying integer. For a fixed computably enumerable complete set \(H\), the minimum skew rank over the integers is four when the varying integer belongs to \(H\) and six otherwise. The optimum integer squared loss on width-four skew factors, counted once per observed upper-triangular pair, is respectively zero or one. Every instance has explicitly constructible rational rank-four completions with common matrix denominators dividing two and three, and admits a width-four factorization modulo every \(m\ge2\).

Apply the lift to the earlier fixed-mask rank-three compilation, which supplies the one-varying-entry family, near witnesses with a single unit residual, and two rational sections. Order anchors first as \(e_1,e_2,f_1,f_2\), then row vertices, then column vertices. The anchor contributes binary upper-triangular labels and all new pins contribute zero. Over the integers, any completion of rank at most four decodes by the chart to a rectangular width-three solution. The earlier one-error factors lift with the same one erroneous upper-triangular score. Correcting that entry and its skew partner adds a rank-two matrix, giving an integer completion of rank at most six. Evenness of rank makes six exact in the infeasible case. The squared-loss claim follows because any nonzero integer squared loss is at least one. [Fixed-mask integer matrix completion at latent dimension three](https://github.com/Dugongue/MathProofs/blob/main/ManinAIQuantitative/completion/PROOF.md)

Each earlier rational section has just one nonintegral factor vector, in one case a row with denominator dividing two and in the other case a column with denominator dividing three. After lifting, only that single vertex can be nonintegral. Each off-diagonal pairing uses two distinct vertices, so its denominator divides the section denominator throughout the skew matrix. All diagonal entries vanish. One can reduce the first section modulo odd prime powers, the second section modulo powers of two, and combine the factors by the Chinese remainder theorem. The anchor retains full rank over \(\mathbb Q\) and enforces the four-dimensional chart modulo each modulus. The fixed-mask theorem here uses the earlier realisation of the rectangular family as a proved input.

**Verification and scope.** The proofs concern exact integer-valued score completion. Bernstein's rank-two work concerns generic algebraic independence of specified locations for complex skew-symmetric matrices. Priority for these integral formulations remains provisional. `check_skew.py` verifies 729 signed dot products in the anchor chart, a rank-four near fit and rank-six repair, the two rational denominators, and eight modular replays. `AlgebraAudit.lean` checks the symplectic coordinate identities using `propext` and `Quot.sound`. The complexity classification uses the written reductions above. [Bernstein, Completion of Tree Metrics and Rank-2 Matrices](https://arxiv.org/abs/1612.06797)
