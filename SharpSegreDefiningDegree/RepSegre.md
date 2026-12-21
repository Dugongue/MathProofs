# A sharp rank threshold near rectangular tensor weights

All varieties and representations are over $\mathbb C$. Let $V=(\mathbb C^N)^{\otimes k}$, with $k\ge3$ and $N\ge4$, and let $L=\mathrm{GL}_N^k$ act separately in each slot. Write $\Sigma_r$ for the affine cone of tensors of border rank at most $r$, and $Z_T=\overline{L T}$. For an $L$-stable closed cone $X\subseteq V$ put
$$
 m_X(\lambda)=\dim\operatorname{Hom}_L(W_\lambda^*,\mathbb C[X]_d),
 \qquad W_\lambda=\bigotimes_{j=1}^k S_{\lambda^{(j)}}\mathbb C^N ,
$$
where each partition $\lambda^{(j)}$ has size $d$ and at most $N$ parts, padded by zeroes. Set
$$
 b(\lambda)=\sum_{j=1}^k(\lambda^{(j)}_1-\lambda^{(j)}_N).
$$

**Theorem.** There are constants $\epsilon,c>0$ and $d_0$, depending only on $(N,k)$, and a single tensor $P$ of rank $N+1$ such that whenever $d\ge d_0$ and $b(\lambda)\le\epsilon d$,
$$
 m_{\Sigma_{N+1}}(\lambda)\ \ge\ c d^N\dim W_\lambda,\qquad
 m_{Z_P}(\lambda)=\dim W_\lambda\ge m_{Z_T}(\lambda)
 \quad\text{for every }T\in V.
$$
The exponent $N$ is optimal on rectangular weights. Rank $N$ fails even for occurrence on fixed translates of the rectangular ray arbitrarily far out. For odd $k$ it fails already on rectangles.

Thus in this region multiplicity comparison cannot prove border rank greater than $N+1$ for any individual tensor. For matrix multiplication of format $q\times q$ take $N=q^2$ and $k=3$. The claim concerns all sufficiently large degrees at each fixed format, with no asserted uniform width as the format grows. It concerns multiplicities, which can agree even when particular copies of a representation distinguish two varieties.

## 1. A stable point with minimal stabilizer

Let $G=\mathrm{SL}_N^k$, and identify $\mathbb C^N$ with the sum-zero hyperplane in $\mathbb C^{N+1}$ with its induced Hermitian form. Put $u_i=e_i-\mathbf 1/(N+1)$ and
$$
 P(a)=\sum_{i=1}^{N+1}a_i u_i^{\otimes k}.
$$
If all $a_i$ are nonzero, this expression has rank $N+1$ and is unique up to permutation and redistribution of factors of proportionality within summands. Indeed group the last $k-2$ slots into one. In each of the three lists any $N$ vectors are independent, as one sees for the grouped list by contracting all but one factor with linear forms nonzero on each $u_i$. Kruskal's theorem applies since $3N\ge2(N+1)+2$. Proportionality of the grouped nonzero simple tensors gives proportionality in every slot.

Any element of $L$ taking $P(a)$ to a multiple of itself consequently permutes the $N+1$ lines by the same permutation in each slot. The unique relation $\sum u_i=0$ implies that in a given slot all vector rescalings are equal. Hence its projective stabilizer modulo the scalar matrices is finite. When the $a_i$ are distinct with nonzero sum, a permutation cannot preserve their ratios unless it is the identity, so this stabilizer modulo scalars is trivial.

At $a_i=1$ the tensor is invariant under simultaneous permutation of the ambient $N+1$ coordinates. Each one-slot flattening times its Hermitian adjoint commutes with this irreducible standard representation, hence is scalar. This gives zero moment map for the product of special unitary groups. The Kempf–Ness theorem gives a closed affine $G$-orbit. The projective stabilizer in $G$ is finite, so this point is stable. Stability is open. Choose $a$ nearby with entries distinct, nonzero and of nonzero sum. Then $P=P(a)$ has closed $G$-orbit and stabilizer exactly
$$
 H=\{(z_1 I,\dots,z_k I): z_j^N=1,\ \prod z_j=1\}.
$$
The only multiples of $P$ on $G P$ are $\zeta P$ with $\zeta^N=1$.

## 2. Homogeneous interpolation on a closed orbit

We give the argument for any irreducible $L$-stable closed cone $X$ containing such a $P$. Write $A=\mathbb C[X]$, $R=A^G$ and $D=\dim X-k(N^2-1)$. Standard affine invariant theory gives $\dim R=D$ by the open stable locus. Indeed a fiber over a stable orbit is just that orbit, since every other orbit in the fiber would have strictly greater dimension. The invariant ring is a finitely generated graded domain.

All degrees of invariants are multiples of $N$ by scalar matrices in $G$. The positive degrees of invariants nonzero at $P$ have gcd exactly $N$. They are nonempty by separation of the orbit from zero, and if their gcd is $g$ then all $g$th roots of unity preserve invariant values at $P$. As invariants separate closed orbits, this forces $g\mid N$. Products thus give nonvanishing invariants in every sufficiently large degree divisible by $N$, by the numerical semigroup lemma.

An irreducible $G$-module $U$ can be represented by partitions $\alpha^{(j)}$ ending in zero, using the convention $U=W_\alpha^*|_G$ (the sizes need not agree). It is trivial on $H$ precisely when the sizes are congruent modulo $N$. In that case all its copies on $G P$ arise from matrix coefficients, and
$$
 \operatorname{Hom}_G(U,\mathbb C[G P])\simeq U^*
$$
by evaluation at $P$. Indeed every functional $\ell$ gives the map $u\mapsto [gP\mapsto\ell(g^{-1}u)]$ since $G P\simeq G/H$. Restriction $A\to\mathbb C[G P]$ is surjective by closedness, so complete reducibility lifts a basis of these maps. Their homogeneous components all have degrees congruent to $|\alpha^{(1)}|$ modulo $N$ by the center. Take a common sufficiently large degree in this residue. Multiply each component by a homogeneous invariant of the complementary degree taking value $1$ at $P$. This produces all maps in a single degree.

We need a uniform linear bound on that degree. The allowed labels form an additive monoid in the coordinates $\alpha_i^{(j)}-\alpha_{i+1}^{(j)}$. It is generated by the $N$-fold coordinate vectors and the finitely many allowed residue vectors with each entry between $0$ and $N-1$, by subtracting multiples of $N$ coordinatewise. Omit the zero generator. Fix lifts as above for each generator. A sum of labels admits full lifts in the sum of their chosen degrees. To see this, tensor the lifted equivariant maps, restrict their input to the Cartan component (the irreducible with summed highest weight), and multiply the output functions. At $P$ these functionals span the whole dual of the Cartan component, because tensor products span the full tensor product dual and restriction is onto.

Thus for $U=W_\lambda^*|_G$ a full set of lifts $\phi_1,\dots,\phi_{\dim U}$ exists in some degree $e\le C b(\lambda)$ with $e\equiv d\pmod N$. Here $C$ is the largest chosen degree, the number of summands is bounded by the sum of the difference coordinates, and for the trivial module take $e=0$.

These maps are independent over $R$. In fact the determinant of their evaluation matrix in a basis of $U$ is nonzero at $P$, hence nonzero over the fraction field of $A$. If $b(\lambda)\le d/(2C)$, then $d-e\ge d/2$. Multiplying each lift by $R_{d-e}$ therefore yields
$$
 m_X(\lambda)\ge \dim W_\lambda\cdot\dim R_{d-e}.
$$
At degree $d$ equivariance for $G$ suffices because the scalar matrices in $L$ act with the required characters. Choosing a multiplier nonzero at $P$ also gives the full $\dim W_\lambda$ independent copies on $Z_P$. On any $Z_T$ the evaluation map from $L$-equivariant maps into the dual of their source is injective by density of $L T$, giving the matching universal upper bound.

Finally $\dim R_s=\Theta(s^{D-1})$ for large $s$ divisible by $N$. Take a homogeneous Noether normalization with $D$ generators raised to a common degree $M$ (the ring remains finite over this polynomial ring). Finite module generation gives the upper bound. For each multiple-of-$N$ residue modulo $M$, fix a nonzero invariant in that residue by the gcd argument and multiply it by monomials in the normalization generators for the lower bound.

## 3. Exact threshold

The dimension of $\Sigma_{N+1}$ is $(N+1)(k(N-1)+1)$. Indeed the sum map on $N+1$ nonzero rank-one tensors has finite fibers generically by the same grouped Kruskal argument as above, and each summand varies in dimension $k(N-1)+1$. Hence $D=N+1$. Section 2 gives both bounds of the theorem, and in the rectangular case $m_{\Sigma_{N+1}}(\lambda)=\dim R_d$ so the growth exponent is exact.

The cone $\Sigma_N$ is the orbit closure of $\sum_{i=1}^N e_i^{\otimes k}$ since the summands have a basis in each slot generically. Its stabilizer contains simultaneous permutations, and diagonal matrices in the first slot coupled with their inverses in the second. Choose
$$
 \lambda^{(1)}=(t+1,t,\dots,t,t-1),\qquad
 \lambda^{(j)}=(t^N)\quad(j\ge2),\qquad t\ge1.
$$
Then $W_\lambda$ is the first-slot adjoint representation on traceless matrices twisted by the product of all determinant characters to power $t$. Evaluation at the displayed diagonal tensor must lie in the stabilizer-fixed subspace. The diagonal subgroup just described forces traceless diagonal matrices. Under simultaneous permutations they carry the irreducible standard representation twisted by a sign power, with no fixed vectors. Thus $m_{\Sigma_N}(\lambda)=0$, while $m_{Z_P}(\lambda)=N^2-1$ for all large $t$. For odd $k$ and odd $t$, simultaneous transpositions likewise exclude the all-rectangular tuple $(t^N)$ in each slot. This proves sharpness.

## 4. A separate exact region in every degree

Here is an elementary test for survival of the *whole ambient multiplicity*. Choose a subset $B\subseteq[N]^k$ of coordinate positions such that every tensor supported on $B$ has border rank at most $r_0$. Assign nonnegative real numbers $p_{ji}$ to the slot indices satisfying
$$
 \sum_j p_{j i_j}\ge1\quad
 \text{for every }(i_1,\ldots,i_k)\notin B .
$$
Then
$$
 m_{\Sigma_r}(\lambda)=m_V(\lambda)
 \quad\text{if}\quad
 r\ge r_0+\left\lfloor\sum_{j,i}p_{ji}\lambda^{(j)}_i\right\rfloor .
$$
Indeed any nonzero highest weight polynomial of the indicated type has each monomial using index $i$ in slot $j$ exactly $\lambda^{(j)}_i$ times (choose the Borel for dual coordinates accordingly). Each monomial therefore uses at most the displayed floor many coordinates outside $B$, counted with repetitions. Retain $B$ and the outside coordinates of one monomial with nonzero coefficient, setting all others to zero. The polynomial remains nonzero somewhere on this coordinate space, and every tensor there has the asserted border rank by subadditivity. Thus the restriction kernel has no such highest weight vector.

For $k=3$ take $B$ to be the first two slices in any slot $j$. A generic pair of matrices has the first invertible and the ratio with simple spectrum, so left and right basis changes reduce the pair to diagonal matrices. By density every such pencil has border rank at most $N$. Consequently $r\ge N+\sum_{i>2}\lambda^{(j)}_i$ suffices. Taking $B$ empty also recovers survival through degree $r$.

## References and scope

We use [Kruskal's theorem in Rhodes's formulation](https://arxiv.org/abs/0901.1796), the Kempf–Ness theorem and the standard affine quotient and stability theorems of geometric invariant theory (Mumford, Fogarty and Kirwan, *Geometric Invariant Theory*, third edition). For the tensor obstruction framework see [Bürgisser and Ikenmeyer](https://arxiv.org/abs/1011.1350) and [their explicit lower bounds](https://arxiv.org/abs/1210.8368). The gcd argument is the stabilizer-period principle from [*Fundamental invariants of orbit closures*](https://arxiv.org/abs/1511.02927). Here the key additional steps are interpolation of entire multiplicity spaces at once and the use of a minimal stable frame family. This supplies an asymptotic comparison in a neighborhood of the rectangular ray. No claim about obstructions in the rest of the weight space follows.
