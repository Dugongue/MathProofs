# Arbitrary square-zero marks and the cost of fixing a subspace

Let $K=\mathbf F_4$, $\bar x=x^2$, $\kappa$ coordinate conjugation and $X^*=\bar X^{\mathsf T}$. Use the positive instances and unitary comparisons of the [single subspace bound](Subspaces.md). An endomorphism $N$ on the first mode passes if **some** comparison $g$ to the conjugate cube has
$$
 g_1 N g_1^{-1}=\bar N.
$$
We allow comparisons of any determinant, with no order condition on $\kappa g_1$.

**Theorem.** For all sufficiently large odd multiples $n$ of nine, suppose a list of nonzero square-zero matrices depending only on $n$ has a passing entry for every positive promised cube of side $n$. There is an absolute constant $C$ such that
$$
 \sum_{N\text{ listed}} 2^{-b_N(n-b_N)+C b_N}\ \ge 1,
 \qquad b_N=\operatorname{rank}N .
$$
In particular a fixed rank $1\le b\le n/2$ requires at least $2^{b(n-b)-O(b)}$ entries, even allowing arbitrary non-Hermitian matrices. Compare the [Hermitian counts](Counting.md) for the corresponding upper bound.

For a list of nonzero proper subspaces with the analogous coverage property we also obtain
$$
 \sum_{W\text{ listed}} 2^{-e(W)}\gg 1,\qquad
 e(W)=k(n-k)-t(t+1)/2,
$$
where $k=\min(\dim W,n-\dim W)$ and $t=\dim(W\cap W^\perp)$. This uses the same fixed-subspace estimate as the linked note with a smaller automorphism group. Neither assertion applies to input-dependent lists or implicitly represented families.

## 1. A family with bounded first projection

Write $n=9r$ and choose $j\in\{2,4\}$ so that $r=2l+1+j$ with $l$ odd. Take $l\ge15$. Form a binary $r$-cube $D$ as in the cycle construction of the single subspace bound, with the following mode-two slices on $r$ rows and columns.

* Use the identity and the $2l$ individual edge units of the bipartite cycle of shifts zero and one. Here the first $l$ rows and the last $l$ columns are separately indexed by $\mathbb Z/l$, and shift $a$ matches $i$ to $i+a$.
* Use $j$ additional slices, each the sum of the edge units of one perfect matching. Start with shifts $2,\ldots,j+1$. In shift two interchange the outputs of rows zero and eight.

All supports are disjoint, as the exceptional shifts are $10$ and $-6$. All have odd cardinality. Each matching contributes a diagonal projection on the used rows and likewise on the used columns in the other two flattening Gram matrices. Their number is even, and the cycle contributes twice at each used vertex. Thus $D$ is balanced.

Group corresponding modes in $B_0=D\otimes C_3$, with $C_3$ the three-dimensional matrix multiplication tensor in the single subspace bound. That argument gives balance and triviality of all three automorphism determinants. We claim the first projection $H_1$ of the unitary automorphism group now has bounded order.

Here are details checking the changes to the cycle argument. The middle part of the row and column indices has size $1+j$. With the notation of Section 1 there, $S_{12}=S_{32}=K$ on $D$ because the identity is a slice and the remaining positions are disjoint from their transposes. Commuting with the individual cycle units and their transposes forces one scalar on the used indices and an arbitrary matrix on the middle, and this still suffices for $S_{13},S_{31}$.
 Tensoring these algebras with those for $C_3$ and using the unequal central ranks therefore preserves the split. On the larger blocks the first and third actions have the form of tensor products of unitary maps on the two three-dimensional indices and unitary maps $L,R$ on the $2l$ used indices. The argument is to normalize separately the two full matrix algebras on the three-dimensional indices, remove their inner actions, and take the commutant. The middle blocks have bounded size.

Restrict the pencil to the used indices. The maps $L,R$ preserve the restricted slice span by $X\mapsto LXR^{\mathsf T}$, since this span is the first support of the product of the two slice spans after regrouping. Its rank-one members span precisely the individual cycle edge space. Indeed nonzero identity coefficient gives full rank by triangularity. A nonzero matching coefficient uses every column, which would force a nonzero row of a rank-one matrix to use all $l$ allowed columns, impossible since each row allows at most $2+j$. The two-dimensional spaces of rank at most one are thus exactly the vertex stars of the cycle, since there are no four-cycles. This recovers both sets of vertex lines and the cycle incidences. As in the linked proof, unitarity forces $LR^{\mathsf T}$ to be scalar by the off-diagonal Gram block, hence $R$ is proportional to $\bar L$ and $L$ is monomial.

Each added matching goes to exactly one added matching up to scalar. Its image is outside the cycle, has $l$ entries and contains the whole support of any matching occurring with nonzero coefficient. A part-preserving cycle symmetry is a simultaneous translation of the two index sets or lies in one other coset of those translations. Any allowed translation preserves the unique matching of nonconstant shifts and hence its two exceptional rows. There are at most two such translations, giving at most four allowed permutations in total.

Write $p_i,q_k$ for the scalar coefficients in the images of the used row and column vectors under $L,R$. For each added matching $\pi$, the products $p_i q_{\pi(i)}$ are constant in $i$. Take the modified matching and shift three. Their relative permutation on the columns has at most two cycles since it is a full cycle composed with a transposition. Thus the two product constants and one column scalar per cycle determine all the column scalars and then the row scalars. This proves $|H_1|=O(1)$.

## 2. A binary pair from an antiunitary symmetry

Fix a rank-$b$ square-zero matrix $N$ and any antiunitary $d=A\kappa$ on $K^n$. We bound the fraction of the unitary orbit of $N$ commuting with $d$. For any such member $X$, both $X$ and $X^*$ commute with $d$ since antiunitary conjugation respects adjoints.

Take an even multiple $h$ of the order of $d$. Over $E=\mathbf F_{2^h}$ extend $d$ by $x\mapsto A x^{[2]}$, where the superscript denotes entrywise squaring. This map has $h$-th power one and has a basis of fixed vectors by the fixed-sum argument in the single subspace bound. Indeed the vectors $\sum_{i<h}d^i(ax)$ for varying $a\in E$ span a space containing $x$, by applying a linear functional and using the distinct powers $a^{2^i}$. Write $S$ for one fixed basis matrix, chosen independently of $X$. Then $B=(S^{[2]})^{\mathsf T}S$ is binary and nonsingular by unitarity of $A$. Regard it as a bilinear pairing on the binary space. Symmetry is unnecessary.

The matrices
$$
 M=S^{-1}XS,\qquad R=S^{-1}X^*S
$$
are binary because the two actions commute with the extended $d$. They satisfy both identities
$$
 B(Mx,y)=B(x,Ry),\qquad B(Rx,y)=B(x,My).
 \tag{1}
$$
These follow by changing basis in the two adjoint identities over $K$ and restricting to binary coordinates. Both have rank $b$ and square zero.

All the binary pairs so obtained are simultaneously similar over $\mathbf F_2$. They are simultaneously similar over $E$ because the original conjugations were unitary. On restricting scalars, $h$ copies of one pair are therefore isomorphic to $h$ copies of the other. Krull–Schmidt uniqueness for finite-length modules over the free algebra on two generators gives the assertion. Equivalently one can use the finite-dimensional image algebra on the direct sum of the two modules.

## 3. Counting changes of binary coordinates

If there are no such pairs there is nothing to prove. Otherwise fix a reference pair $(M,R)$. Count binary invertible $P$ whose transported pair satisfies (1). Set
$$
 I=\operatorname{im}M,\quad W=\ker R,\quad T=I\cap W,\quad t=\dim T.
$$
The two identities imply that $PW$ is both the left and the right perpendicular of $PI$, so $PT$ is the radical on both sides of $PI$. By the binary radical count of Section 2 of the single subspace bound there are at most
$$
 2^{b(n-b)-t(t-1)/2+O(1)}
$$
choices for $PI$, each determining $PW$. Indeed an ordered radical basis has at most $\prod_{i<t}2^{n-i}$ possibilities. Divide by $|\mathrm{GL}_t(2)|$ and then count $(b-t)$-spaces in a one-sided perpendicular modulo that radical of dimension $n-2t$.

Without (1) the pairs $(PI,PW)$ form a transitive set of size
$$
 2^{2b(n-b)-t^2+O(1)} .
$$
Indeed choose $PI$, a $t$-subspace inside it and the projection of $PW$ in the quotient by $PI$. The remaining lifts are graphs of maps from that projection to $PI/PT$. The respective exponents are $b(n-b),t(b-t),t(n-b-t),(n-b-t)(b-t)$, up to bounded errors by the binary Grassmannian formula. Thus the perpendicular requirement alone saves $b(n-b)-t(t+1)/2$ binary digits up to a bounded error.

For a further saving fix the restriction of $P$ to $I+W$. Take a complement with basis $y_1,\ldots,y_t$. Choose $x_i$ such that $Mx_i$ is a basis of $T$. Changing the two bases if necessary, we can assume each $x_i$ is congruent to $y_i$ or zero modulo $I+W$, by rank normal form of the map from the span of the $x_i$ to that quotient.

Write $Z_j=P y_j$. Unrestricted invertible extensions number $2^{nt+O(1)}$ by choosing a quotient basis and lifting. But for each $i<j$ we must have
$$
 B(PMx_i,Z_j)=B(Px_i,P R y_j).
$$
The right side is known before column $j$, because $R y_j\in W$ by square-zero and $P x_i$ only needs the fixed data and possibly $Z_i$. The left functionals for distinct $i$ are independent because the $PMx_i$ are independent and $B$ is perfect. Thus there are at most $2^{nt-t(t-1)/2}$ extensions, even ignoring invertibility of the remaining columns. Together the two savings show that at most
$$
                     2^{n^2-b(n-b)+t+O(1)}
 \tag{2}
$$
binary matrices $P$ qualify.

## 4. Centralizer comparison

The binary simultaneous commuting algebra of $(M,R)$ and the $K$-linear simultaneous commuting algebra of $(N,N^*)$ have a common dimension $a$ over their respective fields, by scalar extension and simultaneous similarity. Each has at most $4b+1$ simple factors modulo its radical.

To verify the latter bound for either pair, split off a subspace $U$ of the common kernel disjoint from the sum of the two images, with a complementary subspace containing both images. We can take $\dim U\ge n-4b$ by choosing a complement to the intersection with the sum of the images inside the common kernel. The projection $p$ onto $U$ belongs to the commuting algebra $C$, with $pCp$ a full matrix algebra if $U\ne0$. Thus the image of $p$ in $C/\operatorname{rad} C$ is supported on at most one factor. The other factors are quotients together of $(1-p)C(1-p)$, an algebra acting faithfully in dimension at most $4b$. Such an algebra has at most $4b$ simple factors, since every simple factor of its semisimple quotient must occur in the composition series of a faithful representation. Indeed the kernel on the combined composition factors is a nilpotent ideal by strict triangularity.

The binary commuting algebra has at least $2^{a-O(b)}$ units. Reduction modulo the radical preserves the fraction of units, and in each full matrix algebra over a finite field this fraction is bounded below by $\prod_{i\ge1}(1-2^{-i})>0$. Thus (2) gives at most
$$
 2^{n^2-a-b(n-b)+O(b)}
$$
binary pairs, bounding also the number of $d$-fixed orbit members.

The unitary stabilizer of $N$ is the unitary subgroup of the $K$-linear commuting algebra with its adjoint involution. It has order at most $2^{a+O(b)}$. For detail, the radical $J$ is stable under the involution. Among units congruent to one modulo $J^i$, the class of the difference from one modulo $J^{i+1}$ must be fixed under adjoint. This gives at most $2^{\dim_K J}$ choices over all positive levels by conjugate-linearity. In the semisimple quotient an exchanged pair of matrix factors allows at most the number of choices of a unit in one of them, bounded by two to the combined $K$-dimension. In a fixed factor $M_s(\mathbf F_{4^e})$ the center involution is nontrivial, so the unitary group has order $2^{es^2+O(1)}$. Indeed the involution is adjoint to a nondegenerate Hermitian form, by composing with field transpose to get an inner automorphism and rescaling its implementing form by a scalar. To see the rescaling, if the adjoint transpose of the form is $\lambda$ times the form, then $\lambda$ has norm one and multiplying by its unique square root suffices. The order estimate follows by counting unit vectors in successive dimensions over the quadratic extension of $\mathbf F_{2^e}$, with each count in dimension $i$ given by $2^{e(2i-1)}(1-(-2^e)^{-i})$. This last formula follows by orthonormalization and induction, using one zero-norm scalar and $2^e+1$ scalars for each nonzero norm.

The full unitary orbit therefore has size at least $2^{n^2-a-O(b)}$. Dividing proves a uniform bound
$$
 \Pr_{U\in\mathrm U_n(2)}[U^{-1}NU\text{ commutes with }d]
       \le 2^{-b(n-b)+O(b)} .
$$

## 5. Returning to positive cubes

Take $B_U=(U,1,1)B_0$ with $U\in\mathrm{SU}_n(2)$. These are positive promised cubes as in the single subspace bound. For a passing mark one has $\kappa g_1=U(\kappa h)U^{-1}$ for some $h\in H_1$. Hence $U^{-1}NU$ commutes with the antiunitary $d=\kappa h$. Restricting to special unitary choices of $U$ costs at most a factor three. Summing the last bound over the bounded set $H_1$ and all list entries proves the matrix assertion. Using instead the fixed-subspace estimate $2^{-e(W)+O(1)}$ from the linked note proves the subspace assertion.
