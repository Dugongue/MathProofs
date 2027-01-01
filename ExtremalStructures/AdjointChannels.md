# Mixed-unitary channels and the convex hull of the adjoint representation

**Theorem 1.** The set of mixed-unitary channels on complex $n$ by $n$ matrices has a finite semidefinite lift if and only if $n\le2$. The same classification holds for convex mixtures of conjugations by real orthogonal matrices on all real matrices.

**Theorem 2.** Let $G$ be a compact connected Lie group with Lie algebra $\mathfrak g$. Then

$$
\mathcal A(G)=\operatorname{conv}\{\operatorname{Ad}(g):g\in G\}
\ \subset\ \operatorname{End}_{\mathbb R}(\mathfrak g)
$$

has a finite semidefinite lift if and only if every simple ideal of $\mathfrak g$ has rank one. Equivalently, the Lie algebra is a direct sum of an abelian algebra and copies of $\mathfrak{su}(2)$.

A finite semidefinite lift, or spectrahedral shadow representation, expresses a set as the linear image of an affine section of a positive semidefinite cone of any finite size. Affine images and affine sections preserve this property. Constants can always be included by fixing an additional diagonal coordinate to one.

These results concern exact representation even at fixed dimension. See [Lee and Watrous](https://arxiv.org/abs/1902.03164) for the different question of the complexity of mixed-unitary detection as dimension grows. In Theorem 2 we take the convex hull of the **operators themselves**. The convex hull of the orbit of one vector under these operators is a different object, covered by the theory of [polar orbitopes](https://arxiv.org/abs/1611.05658).

The main step is a degeneration at the identity of the projective unitary group in dimension three. We use the local sums-of-squares method of [Fawzi](https://arxiv.org/abs/1905.02575) and [Scheiderer](https://arxiv.org/abs/1612.07048). The other two rank-two types lead to sectional curvature and octonions.

## 1. A local test for a semidefinite lift

Let $K$ be a compact convex set parametrized as the convex hull of a polynomial image $J(U)$ of a compact real algebraic matrix group. Suppose left translations of the parameter act by affine symmetries of $K$ respecting $J$.

Suppose $K$ has a finite semidefinite lift. Then all affine functionals nonnegative on $K$, pulled back by $J$, are locally sums of squares from one fixed finite-dimensional space of $C^3$ functions near the identity. Write the lift as

$$
K=\{T(Z):Z\succeq0,\ \mathcal B Z=b\}.
$$

Compress to the range of a feasible matrix of largest rank. Every feasible range is contained in this one by convex averaging. The resulting slice has a positive definite feasible matrix. At each parameter choose the minimum Frobenius norm feasible lift of $J(U)$ and take its positive square root $B(U)$. The minimum exists by closedness and coercivity and is unique by strict convexity of the squared norm. Real quantifier elimination shows that these choices are semialgebraic. Semialgebraic stratification gives a nonempty relatively open patch where all entries of $B$ are $C^3$. Translate that patch to the identity, composing the objective with the corresponding affine symmetry as necessary.

By strict-feasibility duality the pullback on the original patch of every nonnegative affine functional is

$$
c+\operatorname{tr}(D B(U)B(U)^t),\qquad c\ge0,\quad D\succeq0.
$$

Indeed the dual optimum is attained and the primal minimum is finite and nonnegative. Hence the constant and entries of the translated $B$ span the required space.

In particular suppose $f_\tau$ for $0<\tau\ll1$ are nonnegative affine functionals with bounded coefficients, and $U(v)$ is a smooth family through the identity at $v=0$. If

$$
\tau^{-4} f_\tau(J(U(\tau v)))\ \longrightarrow\ P(v)
$$

uniformly on the unit ball for a polynomial $P$, then $P$ must be a sum of squares of polynomials of degree at most two.

Choose a basis of the fixed function space on the patch and finitely many evaluations whose basis-value vectors span the coordinate space. Their outer products sum to a positive definite matrix. Its pairing with a positive semidefinite Gram matrix representing the pullback of $f_\tau$ is the sum of those evaluations of the pullback, uniformly bounded in $\tau$. Thus the Gram matrices are bounded. Factoring them gives a fixed number of squares with bounded coefficients in this basis. Evaluate each function before squaring at $U(\tau v)$ and divide by $\tau^2$. These functions are uniformly bounded on the unit ball by the assumed convergence of the sum of their squares. Their second Taylor polynomials in $v$ differ from them by $O(\tau)$ there. The polynomials are therefore coefficientwise bounded by finite dimensionality. Taking a common subsequence gives a polynomial sum of squares on the ball and hence everywhere.

## 2. A family of valid inequalities in dimension three

The channel $X\mapsto UXU^*$ has coordinates $U_{ia}\overline{U_{jb}}$ by evaluation on matrix units. Equivalently use the rank-one matrix $J(U)=\operatorname{vec}(U)\operatorname{vec}(U)^*$ obtained by reordering these coordinates. Its convex hull for unitary $U$ is the mixed-unitary body in these coordinates. Left multiplication acts by unitary conjugation on the vectorized projectors. Every real-valued Hermitian quadratic in the entries of $U$ gives a real linear functional of $J(U)$.

Use ordinary transpose to set

$$
A=(U-U^t)/2,\qquad D=(U+U^t)/2-\tfrac13\operatorname{tr}(U)I.
$$

For $\eta>0$ fixed consider the affine functional

$$
f_\tau(J(U))=
4\sum_{i<j}|D_{ij}|^2+\eta\|D\|_F^2
-8\tau\operatorname{Re}(A_{32}\overline{D_{23}})+\tau^4 .
$$

**Claim.** For every fixed $\eta>0$ this is nonnegative on the whole body for all sufficiently small $\tau>0$.

First, $D=0$ for a unitary forces $U$ scalar. Indeed $U=cI+A$ and the odd-dimensional skew matrix $A$ has a kernel. Hence $|c|=1$, and $\|U\|_F^2=3|c|^2+\|A\|_F^2$ forces $A=0$.

Near a scalar, remove a unit scalar factor and write

$$
U=\exp(K+iH),\qquad K^t=-K,\quad H^t=H,\quad \operatorname{tr}H=0,
$$

with $K,H$ small real matrices. This uses the skew-Hermitian logarithm near the identity, removing its central part. The functional is phase invariant. Put $K=K(v)$ for the cross product by $v=(x,y,z)^t$, so $K_{32}=x$ and $K^2=vv^t-|v|^2 I$. Write $(\cdot)_0$ for trace removal. The local estimates are

$$
\|D\|_F\ \ge c_0(\|H\|_F+|v|^2),\qquad
\|A\|_F\le C_0 |v|
$$

for positive constants. Indeed $D=iH+(K^2)_0/2+o(\|H\|_F+|v|^2)$, since the mixed second-order term is skew under transpose and the $H^2$ term is negligible. The displayed leading summands are orthogonal over the reals and $\|(K^2)_0\|_F^2=2|v|^4/3$. For $A$ use smoothness and vanishing at $K=0$.

If the claim failed, there would be unitary matrices with negative values along a sequence $\tau\downarrow0$. Negativity forces $\eta\|D\|_F<8\tau\|A\|_F$. By compactness pass to a limit, necessarily scalar. In the indicated local chart we obtain $|v|=O(\tau)$ and $\|H\|_F=O(\tau^2)$. Pass again to a subsequence so that $v/\tau\to (x,y,z)^t=w$ and $H/\tau^2\to B$. Then $A/\tau\to K(w)$ and $D/\tau^2\to iB+(ww^t)_0/2$. Dividing the objective by $\tau^4$ gives the limit

$$
Q(w)+4\sum_{i<j}B_{ij}^2+\eta(\|B\|_F^2+|w|^4/6),
\qquad Q(w)=1+x^2y^2+y^2z^2+z^2x^2-4xyz .
$$

Here $Q\ge0$ by arithmetic-geometric mean on the four positive-sign terms. The full limit is strictly positive, including at $w=0$. This contradiction proves the claim.

## 3. The channel classification

The quartic $Q$ is the Choi–Lam example in an affine chart. To see why it cannot be a sum of squares, homogenize such a representation to degree four with variable $t$. The absence of $x^4,y^4,z^4$ rules out $x^2,y^2,z^2$ in every quadratic being squared. Then absence of $x^2t^2,y^2t^2,z^2t^2$ rules out $xt,yt,zt$, making the term $-4xyzt$ impossible.

Apply Section 1 along $U(v)=\exp K(v)$. Taylor expansion gives the limit of Section 2 with $B=0$, uniformly for bounded rescaled $v$. Thus a lift would imply that $Q(w)+\eta |w|^4/6$ is a sum of squares for every $\eta>0$. The cone of such representations is closed, by the same finite evaluation bound of Section 1 on positive semidefinite Gram matrices, now in a monomial basis of degree at most two. Sending $\eta$ to zero contradicts the preceding paragraph. This argument applies unchanged to the real orthogonal group because the inequalities hold there and the testing family lies in that group.

In higher dimension take the exposed face on which the sum of squared absolute entries outside the two diagonal blocks of sizes $3,n-3$ vanishes. Keeping just the principal block of $J$ indexed by entries in the first diagonal block gives the three-dimensional channel body. Each member of the generating group in dimension three extends by the identity. Thus no larger dimension admits a lift either.

For complex dimension two the conjugations fix scalars and act as all rotations on traceless Hermitian matrices. This is the usual unit quaternion action on imaginary quaternions, identifying $\mathrm{SU}(2)$ with the unit quaternions and multiplying Hermitian matrices by $i$. Rotation entries are quadratic in the four real quaternion coordinates. Their convex hull is a linear image of the positive semidefinite trace-one slice, by spectral decomposition. For real dimension two each component of $\mathrm O(2)$ is parametrized linearly by a unit vector in $\mathbb R^2$. Use two positive semidefinite two-by-two matrices with total trace one, one per component, to represent the convex combinations of their quadratic images. Dimension one is trivial. This proves Theorem 1.

## 4. Reduction to three Lie algebras

We use the standard structure and root-system classification of compact Lie algebras, as in Bröcker and tom Dieck, *Representations of Compact Lie Groups*, Chapters IV–V. The adjoint image of a connected compact group acts trivially on the center of its Lie algebra and is the full product of the connected inner automorphism groups of its simple ideals. Indeed exponentials in each ideal act independently and generate the corresponding connected group. The convex hull of a Cartesian product is the product of the convex hulls, using product weights. Thus it suffices to consider one simple algebra at a time.

In rank one the image is $\mathrm{SO}(3)$, treated above. In type $A_2$ its action on $\mathfrak{su}(3)$ determines conjugation on all complex matrices by complex linearity and the fixed scalar action. Conversely the latter restricts to the former. Scalar phases make the conjugation images of $\mathrm{SU}(3)$ and $\mathrm U(3)$ identical. Theorem 1 gives the exclusion.

Every connected Dynkin diagram of a simple compact algebra of rank at least three has a pair of adjacent nodes joined by a single edge. Take $h$ in the closed positive Weyl chamber on which exactly these two simple roots vanish, using the usual real convention for roots of a compact algebra. The equations $\operatorname{Ad}(g)h=h$ select an exposed face on taking convex hulls, by maximizing $\langle\operatorname{Ad}(g)h,h\rangle$ in an invariant metric. The selected group is the centralizer of the torus obtained by closing $\exp(\mathbb R h)$. It is connected, and its Lie algebra has semisimple part of type $A_2$ since the vanishing roots are exactly those supported on the two nodes.

For clarity, connectedness here follows by taking a maximal torus containing the indicated torus. A centralizing element takes this maximal torus to another maximal torus of the identity component of the centralizer. After multiplication by an element of that component it normalizes the original maximal torus. The Weyl group stabilizer of $h$ is generated by reflections in the vanishing simple roots, represented in the connected root subgroups of the centralizer. The residual element is in the maximal torus. Restricting the face to the semisimple part therefore gives precisely the excluded adjoint body of type $A_2$.

The remaining diagrams are $B_2=C_2$ and $G_2$.

## 5. Type $B_2$ and sectional curvature

Use $\mathrm{SO}(5)$ on its Lie algebra $\bigwedge^2\mathbb R^5$. If $x,y$ are the cosines of its two rotation angles, the trace on the exterior square is

$$
2+2x+2y+4xy .
$$

The minimum on $[-1,1]^2$ is $-2$, attained only at $(-1,1),(1,-1)$ by bilinear interpolation from the corners. The trace-minimizing face is generated by $\bigwedge^2(I-2P)$ for orthogonal rank-two projectors $P$.

For a unit simple bivector $w$ of the plane of $P$, put $R_w=ww^t$. Then

$$
\bigwedge^2(I-2P)=I-2P^{[2]}+4R_w,\qquad
P^{[2]}(u\wedge v)=Pu\wedge v+u\wedge Pv.
$$

The contraction $\operatorname{Ric}(T)_{ij}=\sum_l\langle T(e_i\wedge e_l),e_j\wedge e_l\rangle$ sends $I$ to $4I$, $P^{[2]}$ to $3P+2I$ and $R_w$ to $P$, as seen in a basis diagonalizing $P$. Thus the contraction of the left side is $-2P$. We can recover $R_w$ affinely, so a lift would lift the convex hull of all $R_w$.

In that case the cone of algebraic curvature operators of nonnegative sectional curvature in dimension five would also have a lift. Indeed it is the set of operators in the linear subspace given by curvature symmetries and the first Bianchi identity pairing nonnegatively with that convex hull. For a compact lifted set as in Section 1, nonnegativity for a linear functional $f$ is equivalent after compression to the existence of $y$ satisfying

$$
T^* f-\mathcal B^* y\succeq0,\qquad b\cdot y\ge0
$$

by the same duality. This contradicts [Bettiol, Kummer and Mendes, *Convex Algebraic Geometry of Curvature Operators*, Theorem A](https://arxiv.org/abs/1908.03713).

## 6. The exceptional type $G_2$

Realize compact $G_2$ as the automorphism group of the octonions, acting on their imaginary seven-space $V$. We use the classical description of $G_2$ on the unit sphere with isotropy $\mathrm{SU}(3)$, acting on the orthogonal six-space by its complex three-dimensional defining representation. See [Baez, *The Octonions*, Section 4.1](https://arxiv.org/abs/math/0105155) for the octonionic model and [Gyenge, Theorem 2.5 and Lemma 2.6](https://arxiv.org/pdf/1811.03613#page=5) for the stabilizer action. Equivalently a unit imaginary $e$ gives complex multiplication by $e$ on $e^\perp\subset V$, and the octonionic three-form there is the real part of the complex volume form. The stabilizer preserves the Hermitian structure and this volume form. Conversely these data and $e$ recover the three-form on $V$ and hence multiplication.

Every element fixes a unit $e$, by odd-dimensional special orthogonality. In this stabilizer write $z$ for its complex trace in dimension three. The adjoint representation restricted to the stabilizer splits into its own adjoint representation and the tangent space of the sphere. Its trace is therefore

$$
|z|^2-1+2\operatorname{Re}z=|1+z|^2-2.
$$

The minimum is attained exactly at $z=-1$. Indeed in $\mathrm{SU}(3)$ the characteristic polynomial is then $(t-1)(t+1)^2$, and such elements exist. All these minimizers are conjugate by transitivity on the sphere and unitary diagonalization in the stabilizer. They are involutions $g$ on $V$ with positive eigenspace $E$ of dimension three and negative eigenspace $E^\perp$ of dimension four.

We next show that **on this face** the requirement $e\in E$ for one fixed unit $e$ is another affine section. Use the Frobenius metric on $\mathfrak g_2\subset\mathfrak{so}(V)$. The projection onto its negative eigenspace under $\operatorname{Ad}(g)$ is $(I-\operatorname{Ad}(g))/2$. For an orthonormal basis $D_j$ of this negative eigenspace form

$$
R(g)=\sum_j D_j^t D_j .
$$

This is linear in the projection, by expanding the $D_j$ in a fixed orthonormal basis. Each $D_j$ interchanges the two eigenspaces in $V$ since $gD_jg^{-1}=-D_j$. Thus $R(g)$ is block diagonal with equal block traces, as the two off-diagonal blocks of each $D_j$ are negative transposes. Both traces are positive since the negative space has dimension eight.

Moreover each block is scalar. By conjugacy it is enough to use the involution $a+b\ell\mapsto a-b\ell$ in the Cayley–Dickson model $\mathbb O=\mathbb H\oplus\mathbb H\ell$. The commuting automorphisms

$$
a+b\ell\longmapsto p a\bar p+(q b\bar p)\ell,\qquad |p|=|q|=1,
$$

act transitively on the unit spheres in $\operatorname{Im}\mathbb H$ and $\mathbb H\ell$ separately. The formula preserves multiplication by substitution in $(a,b)(c,d)=(ac-\bar d b,da+b\bar c)$. The sum defining $R(g)$ is invariant under these automorphisms. Equal block traces and unequal dimensions give a strictly larger eigenvalue on $E$, constant over the conjugacy class. Maximizing $\langle R(g)e,e\rangle$ now selects precisely the desired generators.

Restrict the resulting face to the stabilizer Lie algebra $\mathfrak{su}(3)$ of $e$. We obtain the convex hull of conjugation by all matrices $U=2P-I$ for complex rank-one orthogonal projectors $P$ of order three. Extend conjugation to all matrices as in Section 4. This gives the entries of $J(U)$ by reordering. They determine $U$ itself by contracting the conjugate factor with the trace, since $\operatorname{tr}U=-1$. Hence $P$ and every product $P_{ij}P_{kl}$ are affine functions of $J(U)$, using $\overline{U_{lk}}=U_{kl}$. A lift would give a lift for

$$
\operatorname{conv}\{P^{\otimes 2}:P=zz^*,\quad z\in\mathbb C^3,\quad |z|=1\}.
$$

Here is the obstruction explicitly. The face minimizing $|2z_1z_3-z_2^2|^2$, a linear functional of $P^{\otimes2}$, uses exactly the projective conic $z=(a^2,\sqrt2 ab,b^2)$ with $|a|^2+|b|^2=1$. This parametrization follows by taking a square root of a nonzero outer coordinate. In the orthonormal symmetric basis it is the tensor square of $(a,b)$. Thus this face gives the fourth projector moments of a complex two-vector.

In the chart $(1,s)/\sqrt{1+|s|^2}$ these fourth moments, after removing the binomial normalization factors, have entries $s^i\bar s^j/(1+|s|^2)^4$ for $0\le i,j\le4$. A lift passes to the conical hull by replacing $\mathcal B Z=b$ by $\mathcal B Z=t b,\ t\ge0$. The part at $t=0$ has zero image by boundedness of the original body. The cone is closed because prior to the invertible coordinate change the compact base has trace one. Its section at entry $(0,0)$ equal to one gives exactly the closed convex hull of the unnormalized monomials. Indeed this section contains them and each conical combination in the section can be approximated using the dense chart and dividing by its resulting height.

By [Fawzi, Theorem 2](https://arxiv.org/abs/1905.02575), for this downward closed square of exponents a lift would make every nonnegative Hermitian polynomial in the square a sum of squares of real polynomials in real and imaginary coordinates. Write $s=x+i\epsilon y$, $\epsilon>0$. The polynomials

$$
(x^2+\epsilon^2y^2)^2y^2+y^4+x^2-3x^2y^2
$$

are supported in the square since the leading term is $s^2\bar s^2 y^2$. They dominate their limit $x^4y^2+y^4+x^2-3x^2y^2$, nonnegative by arithmetic-geometric mean. The limit is not a sum of squares. In a putative representation by squares of cubics, restriction to the axes permits only monomials $x,y^2,xy,x^2y,xy^2$ before squaring. The zero coefficient of $x^2 y^4$ then excludes $xy^2$, making the negative coefficient of $x^2y^2$ impossible. Invertibility of the coordinate change for fixed $\epsilon$ and closedness of bounded-degree sums of squares as in Section 3 give a contradiction.

Thus type $G_2$ is excluded as well. This completes Theorem 2.

## 7. Higher tensor powers and simultaneous copies

**Corollary.** For any compact connected Lie group $G$ and integer $k\ge2$, the convex hull of $\operatorname{Ad}(g)^{\otimes k}$ has a finite semidefinite lift exactly when $G$ is abelian. In particular, for every $n\ge2$ the channels formed by mixing conjugations by $U^{\otimes k}$ with $U\in\mathrm U(n)$ have no such lift.

To see this, restrict to a simple ideal $\mathfrak s$ if one exists. The bracket $B\colon\mathfrak s\otimes\mathfrak s\to\mathfrak s$ is surjective and equivariant. Fix any linear right inverse $R$. Writing $A$ for the adjoint action there, one has $B(A\otimes A)R=A$. Applying this to two slots at a time recovers every smaller positive tensor power by linear maps. Rank at least two is therefore settled by Theorem 2.

In rank one we need only exclude the second tensor powers of rotations in dimension three. The entries of a rotation and the constant one span the quadratic functions of a unit quaternion $q=(t,v)$ restricted to the sphere. Indeed the rotation is

$$
(t^2-|v|^2)I+2vv^t+2tK(v).
$$

The trace recovers $t^2$ since $t^2+|v|^2=1$, the skew part gives $tv$, and the symmetric part then gives $vv^t$. Thus from the second tensor power, the first power recovered by the bracket, and the constant one, we recover $q^{\otimes4}$ affinely. Its convex hull cannot have a lift. Otherwise the duality argument of Section 5 would lift the cone of nonnegative quaternary quartic forms, contrary to [Scheiderer, Corollary 4.25](https://arxiv.org/abs/1612.07048). An abelian group has trivial adjoint action and gives just a point. Finally, conjugation by $U^{\otimes k}$ restricts on tensor products of traceless Hermitian matrices to the indicated tensor power of the adjoint action, under multiplication by $i$ in each slot. The same $U$ is used in all slots.
