# The three-plane mass ball in dimension eight and a classification of symmetric moment bodies

For positive integers $m,k$ define the body of symmetric separable states

$$
B_{m,k}=\operatorname{conv}\{(zz^*)^{\otimes k}:z\in\mathbb C^m,\ \|z\|=1\}.
$$

Use the real vector space of Hermitian matrices. Let $C_{p,N}$ be the convex hull of unit simple $p$-vectors in $\bigwedge^p\mathbb R^N$, with both orientations allowed. A finite semidefinite lift is a representation as a linear image of an affine section of a positive semidefinite cone of finite size. Complex Hermitian inequalities are equivalent to real ones by realification.

**Theorems.**

1. $B_{m,k}$ has a finite semidefinite lift exactly when $m=1$, $k=1$, or $m=2$ and $k\le3$.
2. The convex hull of the moments through degree $k$ of points on the unit two-sphere has a finite semidefinite lift exactly when $k\le3$.
3. $C_{3,8}$ has no finite semidefinite lift. The same holds for $C_{p,N}$ and its polar whenever $\min(p,N-p)\ge3$ and $\max(p,N-p)\ge5$.

Section 5 also classifies all products of such projective moment maps with separate symmetric powers.

The proof starts with a nonnegative polynomial in a single complex variable. A conic in the complex projective plane transfers its obstruction to two copies of a three-dimensional complex state. Finally the Cartan form on $\mathfrak{su}(3)$ places that body in the three-plane problem. This last step gives an independent route from the quaternionic construction in [*Universal faces of the Grassmannian of three-planes*](CalibrationFaces.md). For earlier work applying ordinary bipartite separability to the four-plane problem see [Kriebel](https://aleckriebel.com/research/grassmann-orbitopes-calibrations-separable-states/).

## 1. A polynomial on a square of exponents

We use [Fawzi, Theorem 2](https://arxiv.org/pdf/1905.02575#page=4) in one complex variable. For a finite downward closed $A\subset\mathbb N^2$, if there is a nonnegative Hermitian polynomial supported on $A$ which is not a sum of squares of Hermitian polynomials, then

$$
\overline{\operatorname{conv}}\{(z^i\bar z^j)_{(i,j)\in A}: z\in\mathbb C\}
$$

has no finite semidefinite lift. Here a Hermitian polynomial means a real-valued polynomial in $z,\bar z$. In real and imaginary coordinates this is precisely the real polynomial ring.

Take $A=\{0,1,2,3,4\}^2$. For $\epsilon>0$ write $z=x+i\epsilon y$ with $x,y$ real and put

$$
p_\epsilon=(x^2+\epsilon^2 y^2)^2 y^2+y^4+x^2-3x^2y^2 .
$$

The first term is $z^2\bar z^2 y^2$, and $x,y$ are linear combinations of $z,\bar z$. Thus the required support condition holds, including for the degree-six term. This polynomial dominates

$$
p_0=x^4 y^2+y^4+x^2-3x^2y^2\ge0
$$

by the arithmetic-geometric mean inequality on the first three monomials. This limit is the dehomogenized cyclic sextic of Choi and Lam.

Here is the full obstruction for the limit. If $p_0=\sum_j q_j^2$, the $q_j$ have degree at most three since their highest homogeneous squares cannot cancel. On the two axes we have $\sum_j q_j(x,0)^2=x^2$ and $\sum_j q_j(0,y)^2=y^4$. The highest and lowest nonzero powers force

$$
q_j=a_j x+b_j y^2+c_j xy+d_j x^2y+e_j xy^2 .
$$

The coefficient of $x^2y^4$ forces $\sum_j e_j^2=0$. Now the coefficient of $x^2y^2$ is $\sum_j c_j^2$, contradicting its negative sign.

The cone of sums of squares in degree at most six is closed. Indeed, in the basis vector $v$ of all monomials of degree at most three use Gram matrices $G\succeq0$ with polynomial $v^tGv$. Integrating on the unit square bounds $\operatorname{tr}G$ by a constant times the polynomial integral, since $\int vv^t$ is positive definite. A convergent sequence of polynomials thus gives a convergent subsequence of Gram matrices. Consequently for sufficiently small $\epsilon>0$, $p_\epsilon$ is not a sum of squares in $x,y$. The invertible real change of coordinates for this fixed $\epsilon$ preserves that property. Fawzi's theorem applies to the square $A$.

## 2. Passing through a projective conic

Finite semidefinite lifts pass to affine sections and linear images by adding equations and composing maps. They pass from a nonempty compact body $K$ to its conical hull when $K$ lies in an affine hyperplane of height one. Indeed if $K=\{T(X): X\succeq0,\ \mathcal A X=b\}$, use $\mathcal A X=t b$ with $t\ge0$. The part $t=0$ maps to zero because adding any nonnegative multiple of such an $X$ to a feasible point cannot produce an unbounded ray in $K$.

In the standard orthonormal symmetric basis for four copies of $\mathbb C^2$, the entries of the fourth tensor power of the projector onto the span of $(1,z)$ are

$$
\sqrt{\binom4i\binom4j}\,\frac{z^i\bar z^j}{(1+|z|^2)^4},
\qquad 0\le i,j\le4 .
$$

Remove the positive binomial factors by a diagonal congruence. The missing projective point contributes the matrix with just a one at $(4,4)$. Take the conical hull, then section by entry $(0,0)$ equal to one. This gives exactly the closed convex hull of Section 1. Indeed the cone is closed because the original compact generators have trace one before the invertible congruence. The section contains all the monomial vectors. Conversely any member is a convex combination of these vectors plus a nonnegative multiple $a$ of the matrix at infinity. For large real $R$, replace the combination by $1-a/R^8$ times itself plus weight $a/R^8$ on the monomial vector at $z=R$. Its limit adds precisely that matrix multiple. Therefore $B_{2,4}$ has no finite semidefinite lift.

On $B_{3,2}$ minimize the linear functional whose value on $(qq^*)^{\otimes2}$ is

$$
|2q_1q_3-q_2^2|^2 .
$$

It is linear in the matrix entries since the expression is the squared modulus of a linear functional on $q^{\otimes2}$. Its zero face is generated by the normalized vectors on the projective conic

$$
q=(a^2,\sqrt2 ab,b^2),\qquad |a|^2+|b|^2=1 .
$$

Indeed these give all solutions up to phase by taking a square root of the first nonzero outer coordinate and using the middle coordinate to recover the other parameter. The squared norm before normalization is $(|a|^2+|b|^2)^2$. Under the isometry from $\mathbb C^3$ to $\operatorname{Sym}^2\mathbb C^2$ in the usual normalized basis, $q$ corresponds to $(a,b)^{\otimes2}$. Thus the face is linearly isomorphic to $B_{2,4}$ by regrouping factors. This excludes a lift of $B_{3,2}$.

## 3. The classification

Partial trace maps $B_{m,k}$ onto each $B_{m,j}$ for $1\le j\le k$. Confining $z$ to a coordinate subspace gives an exposed face, by minimizing the trace of the one-site marginal against the projector onto the orthogonal complement. The two exclusions therefore cover all cases outside the list.

For $m=1$ there is a single point and for $k=1$ we have the positive semidefinite trace-one section. For $m=2$ and $k=2,3$ view a state supported on $\operatorname{Sym}^k\mathbb C^2$ in

$$
\mathbb C^2\otimes \operatorname{Sym}^{k-1}\mathbb C^2\simeq\mathbb C^2\otimes\mathbb C^k .
$$

By the [Horodecki separability theorem](https://arxiv.org/abs/quant-ph/9605038), positivity and positivity under partial transposition characterize bipartite separability in these sizes. Every pure product summand of a separable decomposition must belong to the prescribed symmetric subspace, by testing the positive summands on its orthogonal complement. Any nonzero product vector there is proportional to a pure power. In a basis making its first factor the first basis vector, symmetry forces all coefficients involving the second basis vector in any position to vanish. Hence the two matrix inequalities, the trace equation and the linear support constraint describe exactly $B_{2,k}$.

Finally the rank-one unit-trace projectors on $\mathbb C^2$ are the matrices

$$
\tfrac12\begin{pmatrix}1+Z&X-iY\\X+iY&1-Z\end{pmatrix},
\qquad X^2+Y^2+Z^2=1 .
$$

Their tensor powers have coordinates polynomial of degree at most $k$ on the sphere. Conversely $1,X,Y,Z$ are real linear functionals of the projector, so all their products of length $k$ are linear functionals of its tensor power. This proves the second assertion with the constant moment included. Deleting a constant coordinate does not affect liftability, since it can be restored by an affine equation.

## 4. A face in dimension eight

Let $W=\mathfrak{su}(3)$ be the real eight-dimensional space of traceless skew-Hermitian complex matrices with inner product $\langle D,E\rangle=\operatorname{Re}\operatorname{tr}(D^*E)$. The alternating form

$$
\Phi(D,E,F)=\frac1{\sqrt2}\langle [D,E],F\rangle
$$

has comass one. Indeed, alternation follows by trace cyclicity. Unitarily diagonalize a unit $D$ with entries $i\alpha_j$. Then

$$
\|[D,E]\|^2=\sum_{j,l}(\alpha_j-\alpha_l)^2 |E_{jl}|^2\le 2\|E\|^2,
$$

since $\sum\alpha_j^2=1$. Equality for unit $E$ requires two eigenvalue parameters $1/\sqrt2,-1/\sqrt2$ and the remaining one zero, by equality in Cauchy–Schwarz. The matrix $E$ is supported on the corresponding off-diagonal pair. For a unit maximizing triple, $F=[D,E]/\sqrt2$. Thus the contact planes are precisely the copies of $\mathfrak{su}(2)$ supported on complex two-planes $q^\perp$, oriented by $\Phi$, indexed by unit $q$ modulo phase. To verify attainment, in an orthonormal basis of such a two-plane take the three matrices

$$
\frac1{\sqrt2}\begin{pmatrix}i&0\\0&-i\end{pmatrix},\quad
\frac1{\sqrt2}\begin{pmatrix}0&1\\-1&0\end{pmatrix},\quad
\frac1{\sqrt2}\begin{pmatrix}0&i\\i&0\end{pmatrix}
$$

and extend by zero. The first two bracket to $\sqrt2$ times the third.

Write $w(q)$ for their oriented unit trivector. For two such planes choose orthonormal bases $(a,b)$ and $(a,b')$ for their supporting complex two-planes, using a shared line and phases so that $b^*b'=c\ge0$. Here $c=|q^*q'|$, since inside the complex two-space $a^\perp$ taking perpendicular lines preserves the absolute inner product. The three displayed matrices for the two bases have cross Gram matrix

$$
\operatorname{diag}((1+c^2)/2,c,c).
$$

In fact the first entries use differences of the two diagonal projectors and the other entries use the real and imaginary off-diagonal directions, with the off-diagonal cross terms zero because $b^*b'$ is real. Hence

$$
\langle w(q),w(q')\rangle=\tfrac12(c^2+c^4).
$$

For $P_q=qq^*$ this is exactly the Gram kernel of the vectors $2^{-1/2}(P_q,P_q^{\otimes2})$ in the orthogonal sum of the Hermitian matrix spaces with Frobenius metrics. Equality of Gram kernels induces an isometry of the real spans, since it preserves the squared norm of every formal linear combination. Projecting onto the second component and rescaling takes the exposed face of $C_{3,8}$ onto $B_{3,2}$. The first component is recovered by partial trace. Section 2 thus proves the obstruction in dimension eight.

For $p\ge3$ and $N-p\ge5$, contract successively with $p-3$ fixed orthonormal covectors and project the remaining trivector onto a fixed eight-space perpendicular to the corresponding vectors. Contraction of a unit simple vector by a unit covector is simple or zero and has norm at most one, as seen by adapting a basis of its plane to the covector. Orthogonal projection has the same property. Every unit simple trivector in the eight-space is attained by adjoining the fixed directions. Central symmetry then shows the image of $C_{p,N}$ is exactly $C_{3,8}$. Hodge duality covers the exchanged inequalities.

For completeness, liftability of a compact convex body containing zero in its interior passes to its polar. Given a lift $\{T(X):X\succeq0,\ \mathcal A X=b\}$, compress to the range of a feasible matrix of largest rank. This contains every feasible range by convex averaging, and gives strict feasibility. Strong semidefinite duality for the bounded support objective gives membership of a linear functional $f$ in the polar exactly when

$$
\exists y,\qquad \mathcal A^*y-T^*f\succeq0,\qquad b\cdot y\le1 .
$$

These inequalities give a lift, representing free variables by differences of nonnegative scalars if needed. The mass balls are centrally symmetric and span their spaces, so bipolarity proves the same obstruction for their polars.

## 5. Arbitrary products with separate symmetric powers

For any list of positive integer pairs $(m_i,k_i)$ consider

$$
B=\operatorname{conv}\left\{\bigotimes_{i=1}^s(z_i z_i^*)^{\otimes k_i}:
 z_i\in\mathbb C^{m_i},\ \|z_i\|=1\right\}.
$$

Thus each group has one freely chosen complex line, repeated within the group. For comparison, [Qian and Zhang, Theorem 32](https://arxiv.org/pdf/2611.24473#page=29) treat a trigonometric moment problem for groups of qubits restricted to equatorial states. Our target allows all complex lines in each group.

**Classification.** Discard the groups with $m_i=1$, which only contribute a scalar one. A finite semidefinite lift exists exactly in the following cases.

* No groups remain.
* One remains, and it satisfies the first theorem.
* Two remain, both exponents are one, and the unordered dimensions are $(2,2)$ or $(2,3)$.

The empty product is a point. For two groups of exponent one this is precisely the ordinary bipartite result of [Fawzi, Theorem 1](https://arxiv.org/abs/1905.02575) and the Horodecki criterion. Cone and trace-one versions are equivalent by Section 2. Taking partial traces can drop groups or lower exponents, and the coordinate faces in Section 3 can lower dimensions. It therefore suffices to exclude the two lists

$$
((2,1),(2,1),(2,1)),\qquad ((2,2),(2,1)).
$$

For either list use the affine chart $(1,z_i)$ in each group. After the diagonal congruences of Section 2 the entries are precisely

$$
\frac{z^u\bar z^v}{\prod_i(1+|z_i|^2)^{k_i}},\qquad
0\le u_i,v_i\le k_i .
$$

The conical hull is closed since before congruence its compact base has trace one. Its section of height one at the all-zero entry is the closed convex hull of the unnormalized monomial vectors. Indeed it contains all these vectors. Conversely approximate each generator in a conical combination of height one by generators in the dense chart, and divide the combination by its height, which tends to one. The results are convex combinations of monomial vectors. The exponent box is downward closed, so the multivariable version of the same [Theorem 2 of Fawzi](https://arxiv.org/pdf/1905.02575#page=4) applies as soon as we exhibit a nonnegative polynomial in this box that is not a sum of squares.

We use the Choi–Lam quartic

$$
Q(X,Y,U,T)=X^2Y^2+Y^2U^2+U^2X^2+T^4-4XYUT.
$$

It is nonnegative by the arithmetic-geometric mean inequality and is not a sum of squares. In a representation by squares one could use only homogeneous quadratics by the lowest and highest degrees. The absence of $X^4,Y^4,U^4$ excludes the terms $X^2,Y^2,U^2$ in every summand before squaring. The absence of $X^2T^2,Y^2T^2,U^2T^2$ now excludes $XT,YT,UT$, making $XYUT$ impossible. Both dehomogenizations at $T=1$ and at $X=1$ remain outside the sums of squares cone, since an expression using squares of polynomials of degree at most two would homogenize back.

For three groups of exponent one take

$$
1+|xy|^2+|yu|^2+|ux|^2-4\operatorname{Re}(xyu)
$$

with complex $x,y,u$. This has the required support. It is nonnegative by the same inequality, and restriction to real arguments gives $Q(x,y,u,1)$.

For exponents two and one, write $z=t+i\epsilon y$, $w=u+iv$ with real $t,y,u,v$ and $\epsilon>0$. Take

$$
y^2+y^2|w|^2+|w|^2+|z|^4-4yut .
$$

Each exponent of $z,\bar z$ is at most two, and each exponent of $w,\bar w$ at most one. This polynomial dominates $Q(1,y,u,t)$ and is therefore nonnegative. Upon setting $v=0$, it tends coefficientwise in $y,u,t$ to $Q(1,y,u,t)$ as $\epsilon\downarrow0$. The closedness proof in Section 1 works in three real variables and degree four using the unit cube and monomials of degree at most two. The restriction therefore fails to be a sum of squares for all sufficiently small $\epsilon>0$, and so does the original polynomial under the indicated invertible real coordinate change. This gives the last exclusion and completes the classification.
