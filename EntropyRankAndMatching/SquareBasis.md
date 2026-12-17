# A basis of Boolean squares or no low-rank member

A different promise on minimum rank asks whether the entire matrix space has a rank-one basis. The positive case below requires such a basis. The negative case excludes every nonzero low-rank element even after extension of scalars.

**Theorem.** Fix an integer $k\ge1$. From a finite simple graph one can construct in polynomial time a list of symmetric integer matrices, linearly independent over every field. In the span over any field the following hold.

* If the graph is three-colorable, a basis of matrices $zz^{\mathsf T}$ with $z$ Boolean exists.
* Otherwise every nonzero element has rank at least $k+1$, including over the algebraic closure.

The problem is therefore NP-hard by [three-colorability](https://doi.org/10.1016/0304-3975(76)90059-1). The positive basis is promised. The method builds on the copy-and-selector construction in [Ganz, Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/pdf/2612.02001v1). The extra requirement is that no rank-one directions at all survive in a negative instance. For the different promise of merely containing a single rank-one matrix, see [Guruswami, Ren and Tang](https://doi.org/10.4230/LIPIcs.APPROX/RANDOM.2026.19). Our power argument has polynomial size for fixed $k$.

## 1. Two selectors hide a forced copy

Use two triples of coordinates $t_1,t_2,t_3$ and $s_1,s_2,s_3$ with common sum $h$. For each $(i,j)\in[3]^2$ take a copy of the graph. At each ordinary vertex $v$ of that copy use three color coordinates $x_{vc}$ and one coordinate $a_v$. Put

$$
b_v=h-a_v-\sum_{c=1}^3 x_{vc}.
$$

The last two choices $a_v,b_v$ are dummies. Regard the coordinates as linear forms with free coordinates $t_1,t_2,t_3,s_1,s_2$ and the ordinary $x,a$.

A symmetric matrix in the free coordinates is a symmetric bilinear pairing of the coordinate forms. Write $uv$ for the entry obtained by pairing two forms. Impose these linear conditions.

1. Different members of each selector triple have zero pairing.
2. At each vertex the five options $x_{v1},x_{v2},x_{v3},a_v,b_v$ have pairwise zero pairing between distinct options.
3. Equal colors have zero pairing across edges within each copy.
4. At a vertex of copy $(i,j)$ impose $t_i a_v=0$ and $s_j b_v=0$.

Denote the resulting space by $W$. Every option or selector coordinate $u$ satisfies $u^2=hu$ by summing pairings in its own part.

Write a rank-one symmetric matrix as a nonzero scalar times $zz^{\mathsf T}$. This is possible over the original field by symmetry of any rank-one factorization. If $h(z)=0$, the square identities force every coordinate of $z$ to vanish. Normalize $h(z)=1$. All coordinates of $z$ are then Boolean. In each part exactly one option occurs, by the zero pairings and the unit sum. The selected $t_i,s_j$ force both dummies off in copy $(i,j)$. It gives a proper coloring. Conversely a coloring in that copy and allowed dummies in the other copies give a valid square.

## 2. Why these squares span

Assume there is a coloring. Retain just the four ordinary coordinates $x_{v1},x_{v2},x_{v3},a_v$ at each vertex, writing their unit vectors $e_1,e_2,e_3,e_a$.

**Selector entries.** The nine entries $t_p s_q$ determine all selector pairings. Indeed $t_p^2=t_p h=\sum_q t_p s_q$ and likewise for the other triple. These nine entries range independently, as seen by selecting each pair once.

**Mixed entries.** At each vertex write $T_p$ and $S_q$ for the four-vectors of pairings with $t_p$ and $s_q$. Their sums agree. For a vertex of copy $(i,j)$ the additional constraints are

$$
(T_i)_a=0,\qquad \sum_{\ell=1,2,3,a}(S_j)_\ell=s_j^2.
$$

The diagonal ordinary entries are determined by pairing with $h$. Off-diagonal entries at a single vertex vanish in the four free coordinates. This also gives exactly the required zero pairings with $b_v$.

After setting the selector entries to zero by subtraction, span the homogeneous mixed entries by differences of assignments. Fix one vertex and vary it while keeping the rest unchanged. The selected copy is kept properly colored. In every inactive copy all other vertices may use an allowed dummy. A change at the chosen vertex contributes the same difference to $T_p,S_q$ when $(p,q)$ is the selector setting, and zero to the other mixed entries.

* With $p=i,q\ne j$ the changes span the three color directions, by comparison with $b_v$.
* With $p\ne i,q=j$ they span $e_c-e_a$ for the three colors, by comparison with $a_v$.
* With $p\ne i,q\ne j$ all four directions are available, by comparison with $b_v$.

First clear $T_i$ by the first operation, then $S_j$ by the second. On the remaining two rows and two columns the only requirement is equal totals. Changes on the edges of a spanning tree of this complete bipartite graph generate every such pair of lists. Eliminate leaves by subtracting the value of the leaf at both ends of its incident edge. The last value vanishes by equality of totals.

**Ordinary pairs.** Once the preceding coordinates vanish, every remaining free entry is a pairing of two distinct ordinary vertices, except forbidden equal-color pairs. Choose selectors avoiding both row indices and both column indices of the copies containing the chosen vertices. Three choices on each side suffice. At both vertices both dummies are available. Compare the four assignments obtained by independently using the proposed option or $b_v$ at each of the two vertices. Their alternating sum of squares isolates the desired symmetric entry. All four assignments are legal since the excluded edge pairs were removed. All other inactive vertices can use allowed dummies.

This proves spanning over every field. Selecting a maximal independent subfamily gives the asserted basis.

**Constructing the input without a coloring.** Lift each of the nine selector unit entries separately. At each ordinary vertex use $(S_j)_a=s_j^2$ with all other $S$ entries zero and put the same value in $(T_p)_a$ at any $p\ne i$. For the homogeneous mixed choices take the three first operations at a fixed $q\ne j$, the three second operations at a fixed $p\ne i$, and the four unit directions on each edge of a remaining spanning tree. These vectors are independent by the same elimination. Fill diagonal entries using the pairings with $h$ and set all distinct-vertex entries to zero. Finally add one symmetric unit per free distinct-vertex entry. The resulting triangular basis has bounded integer coefficients. It depends only on the graph.

## 3. Rank increase under a grouped tensor product

Over an algebraically closed field let $U$ be a nonzero space of symmetric matrices with no rank-one element. For any nonzero matrix space $V$ we claim

$$
\mu(U\otimes V)\ge\mu(V)+1,
$$

where $\mu$ denotes minimum nonzero rank and the product uses Kronecker products of matrices. This does not assume multiplicativity of minimum rank.

Write a nonzero element $M$ as a block matrix $(M_{ij})$ with blocks in $V$. We have $M_{ij}=M_{ji}$ as matrices. Put $r=\mu(V)$. A nonzero block already forces rank at least $r$. Suppose equality holds. Factor $M=AB$ through dimension $r$ and write $M_{ij}=A_i B_j$ in corresponding block rows and columns.

If $M_{ab}$ is nonzero it has rank $r$, so $A_a$ is injective and $B_b$ surjective. Symmetry gives the same for $A_b,B_a$. From $A_iB_a=A_aB_i$ we obtain

$$
A_i=A_a C_i,\qquad B_i=C_i B_a,\qquad C_a=I_r,
$$

by first multiplying on the right by a right inverse of $B_a$ and then cancelling $A_a$. Symmetry of all blocks implies $C_i C_j=C_j C_i$. Take a common nonzero eigenvector $w$ with $C_i w=\lambda_i w$ by restricting successively to eigenspaces invariant under the remaining commuting operators.

Choose a column $v$ with $B_av=w$ and a row $u$ with $uA_aw=1$. The matrix with entries $u M_{ij}v$ belongs to $U$ by contraction and has entries $\lambda_i\lambda_j$. Since $\lambda_a=1$, this contradicts the hypothesis.

Apply the claim $k$ times starting at the scalar space and adjoining $W$ as first factor each time. For a negative instance the minimum rank is at least $k+1$ over the algebraic closure, hence over the original field. For a positive instance take the products of the Boolean square basis. These remain Boolean squares and form a basis of $W^{\otimes k}$. The products of the constructed input basis present this space in polynomial time for fixed $k$.

## 4. A support question in quantum information

Over the complex numbers view matrices as bipartite vectors by their coefficients. A subspace is the support of a separable density operator if and only if it is spanned by product vectors. In one direction sum the projectors onto a product-vector basis and normalize by the trace. In the other direction a positive sum of product projectors has range equal to the span of the vectors, by taking orthogonal complements of kernels.

Thus it is NP-hard for each fixed $k$ to distinguish supports of separable states from subspaces on which every density operator has Schmidt number at least $k+1$. Indeed every pure-state decomposition of an operator supported in the subspace uses only vectors in that subspace, by positivity. This leaves the separate question of separability of a particular normalized projector untouched.
