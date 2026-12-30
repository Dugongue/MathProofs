# Even one subspace requires an input-dependent choice

Let $K=\mathbf F_4$, $\bar x=x^2$ and $\kappa$ be coordinatewise conjugation. Consider [the last determinant problem](../SpecialUnitaryTensorDescent/OneCube.md). Say a first-mode subspace $W$ passes on $B$ if a unitary comparison to $\bar B$ sends $W$ to $\bar W$. Impose no determinant or order condition on this comparison.

**Theorem.** Suppose $n=9(2l+1)$, $l\ge3$. A list of nonzero proper subspaces depending only on $n$ with a passing entry on every positive promised cube satisfies
$$
 \sum_{W\text{ listed}}2^{-e(W)}\ge 2^{-(\log_2 3)n/9-O(\log n)},\qquad
 e(W)=k(n-k)-t(t+1)/2 ,
$$
where $k=\min(\dim W,n-\dim W)$ and $t=\dim(W\cap W^\perp)$.

Thus exponentially many entries are needed even mixing dimensions. If all dimensions and codimensions are at least $\epsilon n$ for fixed $\epsilon>0$, at least $2^{\Omega_\epsilon(n^2)}$ entries are needed. This applies to any fixed list of nonzero square-zero marks tested against their conjugates by retaining just their images. For flags take one nontrivial step. [The previous bound](ThreeStepOrientation.md) required full Hermitian markings. These lower bounds do not address lists built from the cube or implicit families encoded by extra spaces.

## 1. A family with a small first projection

Put $r=2l+1$. Use the [binary cycle tensor](../BalancedCubeDeterminants/Alternating.md) $D$ with mode-two slices $I_r$ and the $2l$ separate edge units of a bipartite cycle on the first $l$ rows and last $l$ columns. The unused index is called the middle index. The slices are disjoint of odd weights. Every used row and column has two extra occurrences. This proves balance.

Group corresponding modes in $B_0=D\otimes C_3$, where $C_3=\sum_{a,b,c=1}^3 e_{ab}\otimes e_{bc}\otimes e_{ca}$. This is binary and balanced. Every unitary automorphism has all determinants one by [A common degeneration and a determinant test on balanced cubes](../BalancedCubeDeterminants/Networks.md), Section 4. We claim that the group $H_1$ of first components of unitary automorphisms has order at most $C l\,3^r$ for an absolute constant $C$.

For a concise tensor let $A_{ij}$ be the algebra of operators on mode $i$ movable to mode $j$ with the same action on the tensor. Write $S_{ij}=A_{ij}\cap A_{ij}^*$ with star the Hermitian adjoint. Unitary automorphisms normalize these algebras. On a grouped product $A_{ij}$ tensors exactly, since the single-mode endomorphism images on the tensor are tensor products and their intersection is the product of the intersections. This last identity follows by extending bases of the intersections. Applying it again to the adjoints proves the same assertion for $S_{ij}$. For $C_3$, $S_{ij}$ is the full matrix algebra on the shared three-dimensional index, acting trivially on the other index. To see this, contract the remaining mode to fix both unshared indices. The equation on the sum over the shared index requires transposed matrices on each pair of corresponding three-spaces, independent of the fixed indices.

For $D$ let $\mathcal W$ denote the slice span. An operator in $S_{12}$ and its adjoint both preserve $\mathcal W$ by left multiplication. Evaluating on the identity shows it is scalar since the edge positions and their reverses are disjoint. The right-hand version gives $S_{32}=K$. For $S_{13}$, evaluation on the identity identifies the two operators up to transpose. The first operator must commute with all the edge units and their transposes. These generate all matrix units on the nonmiddle indices by connectedness. Thus $S_{13}$ consists of independent scalars there and on the middle index. The same holds for $S_{31}$.

The first and third actions on the product therefore preserve the middle split by unequal central ranks. On the larger summands each normalizes both full matrix factors on the two three-dimensional indices separately. Removing the inner automorphism on each factor leaves the commutant on the $2l$-space. Thus each acts by a tensor product of three maps there. Every factor is unitary since its Gram matrix is scalar and a nonzero Hermitian scalar over $K$ is one. The smaller summands have dimension nine.

Restricting modes one and three to their larger summands leaves a mode-two slice space equal to the product of the restricted cycle pencil and that of $C_3$. Both nonzero factors must be preserved by taking their supports. The rank-one matrices of the restricted cycle pencil span exactly its edge space, since elements with nonzero identity coefficient are triangular and invertible. The two-dimensional subspaces of rank at most one are precisely the stars at vertices. Indeed every linear space of rank at most one has common left or right line by taking pairwise sums. Two distinct rows share at most one neighbor, and likewise for columns. Thus a common line using more than one coordinate allows at most one dimension on the opposite side.

The two kinds of stars recover the coordinate lines on the first $l$ rows and last $l$ columns, with incidences given by the cycle. The two $2l$-dimensional unitary factors $L,R$ in modes one and three have $LR^{\mathsf T}=aI+E$ for $a\ne0$ and $E$ supported on edges, by the identity slice. The off-diagonal Gram block forces $E=0$. Therefore $R$ is a scalar times $\bar L$. This proves that $L$ permutes all the coordinate lines with permutation given by an automorphism of the cycle. There are at most $4l$ such permutations. Allowing independent scalars on the axes and constant factors for the smaller spaces proves the claim.

## 2. A fixed subspace and an antiunitary map

Replace $W$ by $W^\perp$ if necessary, so $\dim W=k\le n/2$. This does not change the test. Its unitary orbit consists of all $k$-spaces of radical dimension $t$, and has size
$$
                          2^{2k(n-k)-t^2+O(1)}.
 \tag{2}
$$
To see transitivity, pair a basis of the radical with hyperbolic partners, then use orthonormal bases for the nonsingular parts. Choose partners successively by solving prescribed pairings with the isotropic basis and adding a multiple of the corresponding isotropic vector to kill the norm by surjectivity of trace. The orthogonal quotient by a totally isotropic space of dimension $t$ has dimension $n-2t$. Nondegenerate Hermitian spaces have orthonormal bases by splitting off unit vectors. If every norm vanishes, polarization with both $1$ and a nonbinary scalar forces the form to vanish.

To count the radical, after $j$ ordered isotropic vectors choose the next in the orthogonal quotient of dimension $u=n-2j$, then lift in $4^j$ ways. There are $(4^u+(-2)^u)/2-1$ nonzero isotropic vectors in that quotient by counting even supports. Divide the product by $|\mathrm{GL}_t(4)|$ to get $2^{2nt-3t^2+O(1)}$. Choose a nondegenerate $(k-t)$-space in the remaining quotient by the unitary group order ratio, giving $2^{2(k-t)(n-k-t)+O(1)}$. Indeed $|\mathrm U_j(2)|$ is the product of the unit vector counts $(4^i-(-2)^i)/2$ for $1\le i\le j$, so is $2^{j^2+O(1)}$. All omitted factors are bounded above and below by positive constants by convergence of the geometric error sums. This proves (2).

Fix **any** antiunitary $d=A\kappa$, even of order greater than two. The number of $d$-stable members of the orbit is at most
$$
                    2^{k(n-k)-t(t-1)/2+O(1)} .
 \tag{3}
$$
Choose an even multiple $h$ of the order of $d$ and extend to $\mathbf F_{2^h}$. Extend $d$ by the formula $x\mapsto A x^{[2]}$. The $h$-th power is identity by multiplying $A,\bar A$ alternately. Every invariant space over this larger field has a fixed basis. Indeed the fixed sums $\sum_{i=0}^{h-1}d^i(ax)$ as $a$ ranges over the field span $x$ over the extension. A linear functional killing all sums kills $x$ by the distinct monomials $a^{2^i}$ of degrees below $2^h$. In a fixed basis all fixed vectors form the binary span.

In that basis the pairing $(x^{[2]})^{\mathsf T}y$ has binary matrix since applying $d$ to both arguments squares its value. The matrix is invertible, although symmetry is unnecessary. Each $d$-stable space over $K$ gives by extension and fixed points a binary subspace of the same dimension. This is injective since extension recovers the enlarged space, which determines the original. Its radical descends with dimension $t$ since pairing ranks are preserved after changing bases and extending. The descended radical annihilates the subspace on both sides as before extension.

For the binary radical an ordered basis has at most $\prod_{j<t}2^{n-j}$ choices by just the pairings against earlier vectors. Divide by $|\mathrm{GL}_t(2)|$. The subspace modulo that radical lies in a one-sided perpendicular modulo the radical, of dimension $n-2t$. The number of possible $(k-t)$-spaces there is at most $2^{(k-t)(n-k-t)+O(1)}$ by counting ordered bases. Combining the two estimates gives (3).

## 3. Counting positive cubes

Use $B_U=(U,I,I)B_0$ for $U$ in the special unitary group. These are positive promised cubes since the original changes are special and the automorphism determinants are trivial. Count choices of $U$ directly, even when the same cube occurs more than once.

Every comparison to the conjugate satisfies $\kappa g_1=U(\kappa h)U^{-1}$ for some $h\in H_1$. For $W$ to pass we need $U^{-1} W$ stable under $\kappa h$. With uniform ordinary unitary $U$, (2) and (3) bound the fraction for fixed $h$ by $2^{-e(W)+O(1)}$. Restricting to special unitaries costs a factor at most three. Summing over $H_1$ and all entries proves the theorem using $|H_1|\le C l\,3^r$.

Indeed $e(W)\ge k(n-3k/2-1/2)$. This is concave in $k$ and at least $n-2$ on $1\le k\le n/2$ for these $n$. It is quadratic in scale if $k\ge\epsilon n$. Thus the bound rules out even the first nontrivial step of an input-independent subdivision. It does not imply that these examples are hard to decide. In fact their large matrix factors admit the separate polynomial test cited in Section 1.
