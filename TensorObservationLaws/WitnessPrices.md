# Prescribing when a tensor witness exists and how much it costs to read

Fix a finite field $\mathbb F_q$ and any nonempty finite list of triples $(d_j,h_j,r_j)$ with $d_j,h_j\ge1$ and $r_j\ge1$. For extension degree $s$ put

$$
J_s=\{j:d_j\mid s,\ s/d_j\ge h_j\},\qquad R_s=\max_{j\in J_s}r_j
$$

when the set is nonempty. We can prescribe the following behavior with **one** tensor $T$ of format $n\times n\times m$ over the original field.

* At every positive power $a$, a triple of linear maps restricting $T^{\otimes a}$ to the diagonal of size $n^a$ exists over $\mathbb F_{q^s}$ exactly when $J_s$ is nonempty.
* For fixed $a$ and fixed error and erasure budgets $e,t$, at every sufficiently large such $s$, the minimum worst-case number of adaptive scalar linear readings to recover an arbitrary hidden restriction triple is

$$
2n^a + a n^{a-1} R_s + 1 + 2e+t. \tag{1}
$$

There is a table of distinct sensors sufficient for this result. Each reads a polynomial at one field element, taking the concatenated entries of the triple as coefficients. Allow up to $e$ arbitrary substitutions and $t$ marked erasures. The depth also applies to the two different representations of the corrupted table below. The threshold on $s$ may depend on the power and budgets. Small degrees in the first assertion have no such qualification.

For example $(1,2,1),(2,1,4),(3,1,7)$ exclude the base field. At all sufficiently large degrees the coefficient of $a n^{a-1}$ in the price is seven at multiples of three, four at other even degrees, and one otherwise. In particular, changing the field can change the recovery price even after existence has stabilized.

## Building the hidden objects

For each $j$ take affine $r_j$-space over $\mathbb F_{q^{d_j}}$ and require the first coordinate $z$ to satisfy

$$
u\prod_{\ell=1}^{h_j-1}(z^{q^{d_j\ell}}-z)=1
$$

for an extra coordinate $u$. View each piece as a scheme over the ground field by composition. A point over $\mathbb F_{q^s}$ requires an embedding of its constant field. If $s/d_j<h_j$ is an integer the product always vanishes. Otherwise, when the embedding exists, a generator over the constant field avoids all forbidden elements. Over the algebraic closure the piece is a disjoint union of $d_j$ open subsets of affine $r_j$-space with $u$ determined. Indeed a primitive element polynomial splits with distinct roots. For $Q=q^s$ the count on an active piece is $d_j(Q^{r_j}+O(Q^{r_j-1}))$, since the forbidden polynomial has fixed degree.

Use the disjoint union $X$ of all the pieces. It is affine of finite presentation. For explicit equations use one selector per piece, pairwise orthogonal idempotents summing to one. Multiply each piece's equations by its selector and force inactive variables to zero by the complementary selector. Include a primitive element equation for each constant field. Introduce circuit variables to make everything quadratic. This preserves points and dimensions, with a polynomial inverse given by evaluation.

Apply the paired matrix construction in [Query hierarchy, Section 3](QueryHierarchy.md) to these quadratic equations, with no parameter changes to the slices. Use at least one equation so $n\ge2$. The slices are split independent, since each has its own free coordinate with value one and all others zero. Write $W_a$ for the restriction triples of the power. Over fields the following description holds as a disjoint union with regular coordinates on each piece,

$$
W_a\simeq X^{a n^{a-1}}\times(\mathbb G_m)^{2n^a}\times\underline{S_{n^a}}. \tag{2}
$$

Here $\mathbb G_m$ denotes a nonzero scalar and the last factor labels permutations.

For completeness, use the two inverse bases in the construction. For one copy, each auxiliary row forces a paired column on its designated two coordinate axes, with independent nonzero scalings. The single remaining column is a solution vector on each side, normalized to one at coordinate zero and scaled independently. Indeed zero against any auxiliary index is forbidden. Core symmetry identifies the normalized sides, the pair equations copy variable values and kill the equation coordinates, and the prescribed blocks impose the equations of $X$. Free coordinates recover the third map uniquely.

In the step from $a-1$ to $a$, group into outer blocks of size $b=n^{a-1}$. For each auxiliary row block choose $b$ independent columns there. A nonzero auxiliary component forces the opposite vector onto the designated block, and symmetry and the equal diagonal and mate entries kill the entire core of the first vector. Repeat from both sides, as in the paired matrix proof. This gives $n-1$ disjoint classes of $b$ columns, each supported on its two designated blocks. The remaining class has bases in both zeroth blocks. In each column there symmetry gives $u_i v_0^t=u_0v_i^t$, hence $u_i=x_i u_0$ and $v_i=x_i v_0$. This supplies one point of $X$ per remaining column. Within every class the two arrays of block vectors form bases and the paired block products lie in the span of the old power slices. They therefore give one $W_{a-1}$ witness per class. Conversely these data give bases by block triangularity, and all outer products lie in the product slice space. The third maps are unique because tensor products preserve split independence.

The ordered partition into classes is recovered by the indicated invertible minors. Order each class increasingly. These partitions together with the internal permutations give all permutations of $n^a$ positions once. The scalar ratios used above are regular locally on nonzero coordinate charts and agree by uniqueness. The exponent of $X$ is $b+n(a-1)n^{a-2}=a n^{a-1}$ for $a\ge2$. This proves (2).

## From counts to query budgets

Discard pieces not active at $s$. All rational witnesses lie in a union whose closure has dimension at most

$$
D_s=2n^a+a n^{a-1}R_s
$$

by (2). There are only finitely many possible unions for fixed $a$, hence a uniform bound on the sums of component degrees in the original matrix coordinates. Taking just one largest active piece in each $X$ slot gives at least

$$
(n^a)!\,Q^{D_s}(1+O(Q^{-1}))
$$

witnesses. Since $n\ge2$ the count strictly exceeds $Q^{D_s}$ for sufficiently large $s$. This is where the permutation freedom of an actual restriction matters. Apply [the finite table theorem](TreeRecovery.md) with dimension $D_s$ to prove (1). In particular the lower bound would still hold for arbitrary questions returning one field element.

## Two other ways of reading the answer

Use the table length $L$ specified by that theorem and fix the corruptions before encoding. The upper bound uses distinct positions and the lower-bound transcript extends to a fixed corrupted table, so the timing convention does not change (1).

1. Store the recorded table in an exact pure state on a center and $L$ leaves. Acquiring a leaf costs one. The optimal price remains (1) even with joint measurements and quantum memory. For $e\ge1$ the minimum dimension of the center is exactly $\lceil\sqrt{Q+\mathbf 1_{t>0}}\rceil^L$, attained together with that price by [the storage theorem for coded tables](CodedTables.md). This is for exact views of the whole recorded table.
2. Give access only to the isomorphism class of a single directed star multiplication tensor encoding the recorded table, queried at the $L$ designated extension degrees in [the permutation construction](CodedTables.md). Each costs one. The price is again (1). These query degrees refer to the encoding tensor. The parameter $s$ specifies the ground field of the hidden restriction problem separately.

In both cases the observer must return the actual triple of maps. Knowing that a triple exists is insufficient. The construction measures information, with no running-time bound on decoding, field arithmetic or computing isomorphism classes.
