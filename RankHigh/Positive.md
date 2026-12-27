# One finite graph whose projective rank has the Turing degree of the halting problem

For a nonempty finite simple graph $G$ write $p_k(G)$ for the fractional Haemers minimization with the additional requirement that the fitting matrix be **positive semidefinite**, over $k=\mathbb Q,\mathbb R,\mathbb C$. Thus the objective is rank divided by block size, diagonal blocks are identity, and blocks at distinct nonedges vanish. Positivity uses the usual Euclidean or Hermitian form. Equivalently this is projective rank of the complement with the indicated scalars.

**Theorem.** There is a single finite graph $U$ such that each of
$$
 p_{\mathbb Q}(U),\quad p_{\mathbb R}(U)=p_{\mathbb C}(U)=\xi_f(\overline U)
$$
has Turing degree $\mathbf 0'$. Moreover the same $U$ can be chosen so that its ordinary rational fractional Haemers bound has the degree of the entire ordinary rational fractional Haemers function.

In particular the projective rank of a single finite graph is a noncomputable, hence transcendental, real. We do not establish noncomputability of the unrestricted fractional Haemers bound. The argument uses positivity in converting the game gap to an orthogonal packing gap.

## 1. Orthogonal packings

Let $s_k(H)$ be the supremum of the sum of ranks divided by ambient dimension for orthogonal projections annihilating one another on the edges of $H$. Projections of rank zero are allowed. For $p_k(G)$ the corresponding projections conflict on the edges of $\overline G$ and have a common positive rank $r$ in dimension $D$, with objective $D/r$. Indeed taking Gram matrices of orthonormal frames gives one direction, and the reverse uses a Gram factorization on a space of dimension equal to the rank. Realification of Hermitian projections doubles all ranks and dimensions, giving equality for real and complex scalars.

Over the rationals the equivalence uses fourfold repetition. A rational positive definite form diagonalizes rationally, and four copies of each positive rational diagonal coefficient $a$ give a form rationally isometric to $I_4$. Indeed $a$ is a sum of four rational squares by clearing a square denominator and applying Lagrange's theorem. The quaternion multiplication matrix of these coordinates has transpose times itself equal to $aI_4$. Thus four copies of a rational positive semidefinite matrix of rank $r$ admit a rational Gram factorization through dimension $4r$ after removing the radical. Likewise the fourfold copy of any rational subspace admits a rational orthonormal basis. These operations preserve normalized ranks.

For $H$ on $n$ vertices take the complement $J$ of the layer graph of the [algebraic appendix](Appendix.md), with $n$ anchors and $n$ layers. Then
$$
 p_k(J)=2n-s_k(H). \tag{1}
$$
The upper construction there uses orthogonal projections when the original projections are orthogonal. Here is the lower bound explicitly. In an equal-rank packing let the anchors have rank $r$ and let their orthogonal complement have dimension $f$. A vertex in layer $l$ lies in the sum of anchor $l$ and this remainder. Project its image to the remainder. Whenever both layer and index differ the projected spaces are orthogonal because the original spaces are orthogonal and the anchors differ. Partition the array into $n$ transversals by the difference of the indices modulo $n$. Each transversal has total projected dimension at most $f$, so one layer has sum at most $f$. Intersecting its spaces with their own anchor retains a packing of $H$ of total dimension at least $nr-f$. This gives (1).

## 2. Uniform approximation already computes halting

Use [Bowen, Chapman and Vidick, The Aldous–Lyons Conjecture II, Theorem 2.31 and Definitions 2.18 and 2.27](https://arxiv.org/abs/2501.00173). Their reduction supplies a finite game from a machine. In the halting case it admits a perfect finite strategy with signed permutation observables, hence rational projective measurements by multiplying the commuting binary spectral projections at each question. In the nonhalting case every synchronous quantum strategy has value at most $1/2$.

Form $H$ with one vertex for every question and answer pair. At each question join all distinct answers. Across questions join every answer pair rejected on a tested edge of positive probability. The games use edges between distinct vertices. The correlation of the projectors $P,Q$ for a pair of answers is $\operatorname{Tr}(PQ)/D$. For orthogonal projections this is $\|PQ\|_{\rm HS}^2/D$, so a perfect strategy gives a packing of sum $v$, the number of questions. In the halting case $s_k(H)=v$ for all three choices of $k$.

Conversely if a packing has sum $v-\delta$, the missing projection at each question has normalized rank at most $\delta$. Complete each measurement by adding the missing projection to one answer. For any tested pair the contribution where both original parts were used has zero rejection probability. The total probability using a missing part on either side is at most $2\delta$ by the two marginals, equivalently by expanding the trace into nonnegative terms. The completed strategy therefore wins with probability at least $1-2\delta$. In the nonhalting case $s_k(H)\le v-1/4$. Equation (1) transfers this gap to a computably specified graph, with a known integer baseline.

All $p_k(G)$ are uniformly upper semicomputable. Over the rationals enumerate rational fitting matrices and test positive semidefiniteness by principal minors. Over the reals, existence for prescribed dimensions and ranks is decidable by real closed field quantifier elimination. The complex case follows from realification. Consequently uniform approximation in each case has degree exactly $\mathbf 0'$.

## 3. The orthogonal version of the universal graph

We show that the [universal graph construction](Universal.md) works simultaneously with orthogonal projections. We give the changes and justify the extra conditions, since an arbitrary rank repair need not preserve symmetry. It suffices to treat the real and rational cases. Use the same list $G_i$ of all graphs and the same equation system, requiring every sign to be a symmetric involution. Reversal is then transpose. Put $z_i=1/p_k(G_i)$.

**Single graph tests.** Every address word is orthogonal. In Section 2 of that construction repair $J$ on the invariant kernel of $I-J^2$ by extending its restriction by identity on the orthogonal complement. The repaired matrix is an orthogonal involution, hence symmetric. All conjugations by $g_a$ preserve orthogonal projections. After intersecting the images with the conflicting kernels and trimming to equal rank, use orthogonal projections onto the new spaces. They are pairwise orthogonal on the required pairs. This gives exactly inequality (1) there with $1/h_k(G)$ replaced by $1/p_k(G)$.

In the attaining direction choose orthogonal packings of equal rank approaching the optimum. Each image and its complement can be given orthonormal bases, after fourfold repetition over the rationals as above. Thus a common diagonal projection can be conjugated to every chosen projection by an orthogonal matrix. Every orthogonal matrix $g$ over either field is a product of two symmetric involutions. Indeed split into orthogonal cyclic spaces by taking the span of all $g^jv$, $j\in\mathbb Z$, for a nonzero vector $v$ and continuing in the invariant orthogonal complement. On each such span $g^jv\mapsto g^{-j}v$ preserves the Gram matrix, so it is well-defined by positive definiteness and is an orthogonal involution reversing $g$. Their direct sum $R$ makes both $R$ and $Rg$ symmetric involutions. This proves the factorization even for the word registers.

**Storage, discount and root.** The site shifts, swaps and diagonal sectors of Section 3 realize the prescribed symmetric signs by symmetric signs, using permutation reflections. Common multiples of packing dimensions suffice for every finite prefix. The schedule, counter relations and tuple of Sections 4–6 are unchanged. In Section 7 the rank recursion and the counter estimates use only rank inequalities. The four address signs compressed to the root are symmetric on that space. Each square defect is repaired on its invariant kernel by extending by identity on the orthogonal complement. The repaired signs are symmetric for the induced form. 
For a rational subspace with a nonstandard induced form the same test inequality holds by fourfold repetition, which multiplies every rank and error by four. Thus the root estimate applies with the same constants. In particular with the clock parameters $c,t_i$ and $\lambda_i=(1-1/c)c^{-t_i}$ the distinguished event has the rank upper bound
$$
 D\left(1-\sum_i\lambda_i(1-z_i)\right)+O(\eta)
$$
in dimension $D$ at residual rank $\eta$.

**Finite witnesses.** In Section 8 omit the inverse-transpose doubling of the four address signs. All actual words are already orthogonal, so each register value separately factors into two symmetric involutions by the cyclic-space argument. The register factors enter only through their products and reversed products. All $J_a$ in the prescribed tests are symmetric involutions. Thus the successful penalty tests vanish and the reward projection $(I+J)/2$ is orthogonal. Counter permutations, coordinate level projections and the partial copy maps use symmetric signs. Consequently the finite witnesses have the required symmetry, and the same geometric tail and vanishing relative error estimates give equality in the limit.

**From the event to one graph.** In the [sign conversion](Appendix.md), the sector matrices are symmetric on symmetric inputs. Conjugating a symmetric sign by an orthogonal word preserves symmetry. Both doublings preserve symmetry: the off-diagonal blocks are transposes, and the diagonal product $jk'$ uses commuting signs. Assignment parts are products of commuting projections. For approximate input sequences all these statements hold modulo negligible rank, an ideal preserved by transpose. In lifting a symmetric idempotent from this quotient use a symmetric representative by averaging with its transpose, then keep it on the kernel of its idempotence defect and set it to zero on the orthogonal complement. This costs negligible rank. To kill the remaining conflicting products intersect images with the conflicting kernels as before and take orthogonal projections onto the retained images. Thus the packing construction attains its limiting objective by orthogonal projections. Conversely exact orthogonal packings give actual symmetric signs from binary events, so the finite penalty estimate applies in this class.

Choose the integer penalty larger than the finitely many required constants, including that of the original rational nonsymmetric construction. Equation (1) applies to the resulting layer graph. This gives the **same ordinary graph** $U$ and integer $N$ satisfying
$$
 p_k(U)=N+\sum_{i\ge1}\lambda_i\left(1-\frac1{p_k(G_i)}\right)
$$
and the corresponding formula for the unrestricted rational bound. The integers used here are fixed, so no uniform procedure for finding them is needed for the degree assertion. The oracle recovery in Section 9 applies verbatim: the positive weighted sum of the $z_i$ is computable from $p_k(U)$, the $z_i$ have simultaneous lower approximations, and a total remaining gap less than $\lambda_i\epsilon$ bounds the individual error by $\epsilon$. Thus each of the indicated positive semidefinite bounds on $U$ computes halting. The reverse degree bound follows from upper semicomputability. This proves the theorem.

## 4. Allowing some negative directions

The same conclusion holds if the fitting matrices are required to be symmetric (Hermitian over $\mathbb C$) and are allowed at most $o(m)$ negative eigenvalues along a sequence of block sizes $m$ tending to infinity. More precisely, the infimum of the liminf of normalized ranks for such sequences equals $p_k(G)$ for each $G$.

Indeed a fitting matrix of rank $r$ and negative index $l<m$ is a Gram matrix for a nondegenerate form of signature $(r-l,l)$, by diagonalization and removal of the radical. In each block retain an $(m-l)$-dimensional input subspace whose image has zero component in the negative summand. Each retained subspace has positive definite identity pairing in orthonormal coordinates, and all prescribed zero pairings persist. Over $\mathbb Q$ take four copies to obtain these coordinates. This gives $p_k(G)\le (r-l)/(m-l)$. Take limits for the lower bound, and repeat positive semidefinite witnesses for the other direction.

In particular if $p_k(G)>1$, every symmetric fitting matrix as above satisfies
$$
 l/m\ \ge\ \frac{p_k(G)-r/m}{p_k(G)-1},
$$
also for $l\ge m$ since $r\ge m$. This distinction is substantive. For instance the off-diagonal array built from an unrestricted rational fit $M$ and $M^\top$ has a split diagonal form after pairing corresponding vertex blocks, which is not positive definite. Neither that construction nor the game test proves an unrestricted lower bound.

