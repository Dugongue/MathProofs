# Semidefinite lifts of all moment orders on simple Jordan orbits

Let $J$ be a finite-dimensional simple Euclidean Jordan algebra over $\mathbb R$ and let $X$ be an orbit of its automorphism group. Equivalently, prescribe the multiset of Jordan eigenvalues. For $k\ge 0$ put

$$
 M_k(X)=\operatorname{conv}\{(1,x,x^{\otimes 2},\ldots,x^{\otimes k}):x\in X\},
$$

with only the constant coordinate at order zero. These are the moments through order $k$ of probability measures on $X$. A spectrahedron is given by a finite affine positive semidefinite matrix inequality, allowing linear equations. A semidefinite lift means a representation as a linear image of a spectrahedron. Redundant coordinates are harmless since a linear isomorphism of spans transports the matrix inequalities, and one adds equations for the image span.

**Theorem.** For every such orbit and every order, having a finite semidefinite lift is equivalent to being a spectrahedron. The complete list of positive cases is as follows.

* A point, at every order.
* Every orbit, at orders zero and one.
* A nonconstant orbit in an algebra of rank two, affinely a sphere $S^d$ with $d=\dim J-2$, when $d=1$ or $k\le 2$ or $(d,k)=(2,3)$.
* In rank at least three, the only further case is $J=\operatorname{Sym}_3(\mathbb R)$ with precisely two distinct eigenvalues, at order two.

In particular, already the joint mean and second moment of a real symmetric matrix with three distinct prescribed eigenvalues admit no finite semidefinite lift. For random orthogonal projectors in $\mathbb R^n$, $n\ge 4$, this failure holds at every rank strictly between zero and $n$. It holds for every nonconstant projector orbit in the complex and quaternionic Hermitian algebras of rank at least three and in the exceptional Albert algebra. For nonzero fixed trace one can keep only the top tensor moment throughout, since contracting any slot with trace recovers the preceding moment up to a nonzero scalar.

The principal new obstructions in the proof occur on the real three-by-three orbit with distinct eigenvalues and the real four-by-four orbit of rank-two projectors. The determinant in the first case produces a cubic Taylor term from a polynomial of ambient degree two. We give the local arguments, including the sphere and projective cases, in full.

## 1. Structure and the first moment

We use the classification, spectral theorem, self-duality of the cone of squares and automorphism majorization theorem for simple Euclidean Jordan algebras. See [Gowda, *Positive and doubly stochastic maps, and majorization in Euclidean Jordan algebras*, Sections 2 and 6, especially Theorem 6](https://userpages.umbc.edu/~gowda/papers/trGOW16-04.pdf).

The simple types are the real symmetric, complex Hermitian and quaternionic Hermitian matrix algebras, the octonionic Hermitian matrices of order three, and the spin factors. In the matrix models the Jordan product is $(AB+BA)/2$. A spin factor has elements $(s,v)\in\mathbb R\oplus\mathbb R^{d+1}$ with eigenvalues $s\pm |v|$. All simple rank-two cases are of this form with $d\ge1$, so nonconstant orbits there are spheres up to affine isomorphism. In rank one the orbits are points.

In a simple algebra the convex hull of the orbit with ordered eigenvalues $\lambda_1\ge\cdots\ge\lambda_n$ consists of the elements whose eigenvalues have the same sum and no larger initial partial sums. In particular all elements with that spectrum really belong to the orbit. In a convex combination representing one of them, equality of the Euclidean norms for the trace inner product forces all terms of positive weight to coincide.

These partial-sum conditions are spectrahedral. For real and complex matrices $A$ the sum of the largest $j$ eigenvalues is the largest eigenvalue of the linear operator on the $j$th exterior power given by

$$
 v_1\wedge\cdots\wedge v_j
 \longmapsto
 \sum_{i=1}^j v_1\wedge\cdots\wedge A v_i\wedge\cdots\wedge v_j ,
$$

as seen in an eigenbasis. For quaternionic Hermitian matrices take the real self-adjoint operator on the underlying real vector space. Its eigenvalues are repeated four times by quaternionic unitary diagonalization, so use the $4j$th exterior power and four times the bound. Complex Hermitian positivity also has a real symmetric description by realification.

In the Albert algebra only two partial sums are needed. With trace fixed they say $\lambda_n e\le A\le\lambda_1 e$ in the order of the cone of squares, where $e$ is the unit. An element $B$ lies in this cone exactly when multiplication $v\mapsto B\circ v$ is positive semidefinite for the trace inner product. Indeed its quadratic form is $\langle B,v\circ v\rangle$ and the cone is self-dual. The first moment body of a sphere is a ball, itself spectrahedral by the Schur complement. This proves the first-order assertion.

Three elementary operations will be useful. Affine isomorphisms of point sets induce linear isomorphisms of their moment bodies on the respective spans, by polynomial substitution. A lift passes to lower orders by projection. And for $k\ge2$ any affine cut $Y=X\cap\{Lx=b\}$ gives a face by setting the moment of $|Lx-b|^2$ equal to zero. Indeed every point used in a convex combination on this face must satisfy the equations. More generally any polynomial of degree at most $k$ nonnegative on $X$ cuts out the moment body of its zeros. A lift passes to these faces by adding the supporting equation.

## 2. A local consequence of a lift

We detail the rescaling argument, following the approach of [Fawzi, *The set of separable states has no finite semidefinite representation except in dimension 3 by 2*, Sections 2–3](https://arxiv.org/abs/1905.02575). We use it for compact smooth semialgebraic orbits $X$ of transitive linear groups, or affine copies of such orbits.

If $M_k(X)$ has a lift, near any specified point every nonnegative restriction of a degree-at-most-$k$ polynomial can be written as a sum of squares from one fixed finite-dimensional space of smooth real functions. To see this, write the lift as $T(Z)$ on $Z\succeq0$, $\mathcal A Z=b$. Affine constants can be supplied by a fixed unit entry. Compress to the range of a feasible matrix of maximum rank, which contains every feasible range by convex averaging. The slice is now strictly feasible. Above the moment vector of $x$ choose the lift of least Frobenius norm and its positive semidefinite square root $B(x)$. The minimum exists by closedness and coercivity and is unique by strict convexity of the squared norm. These choices are semialgebraic by real quantifier elimination. On some nonempty relatively open set they are smooth by semialgebraic stratification. It would suffice throughout to use finitely many derivatives.

The minimum of a polynomial $f$ of degree at most $k$ on $X$ is the minimum of its corresponding linear functional on the lift. For $f\ge0$, strict-feasibility duality gives

$$
 f(x)=c+\operatorname{tr}(D B(x) B(x)^t),\qquad c\ge0,\quad D\succeq0 .
$$

Thus the constant and the entries of $B$ span the required space there. Transitivity transports the open set to the chosen point, since the action preserves the polynomial degree bound.

In a smooth local chart $u$ centered at that point, suppose $F_\tau$ for small $\tau>0$ are such nonnegative functions with uniformly bounded values at every fixed point of the chart. We can also multiply every function by the same positive smooth weight by multiplying the function space by the square root of the weight. If, for a fixed linear embedding $L$ and a positive integer $e$,

$$
 \tau^{-2e}F_\tau(\tau L v)\longrightarrow P(v)
$$

uniformly on the unit ball, with $P$ a polynomial, then $P$ is a sum of squares of polynomials of degree at most $e$.

Indeed in a basis of the function space on the chart, the Gram matrices of these sums of squares are uniformly bounded. Choose finitely many evaluations whose basis value vectors span the coordinate space. The sum of the outer products of these vectors is positive definite. Its pairing with each positive semidefinite Gram matrix is a bounded sum of evaluations, hence bounds the trace up to a fixed factor. Taking square roots gives a fixed number of summands with bounded basis coefficients. At $\tau L v$, divide each summand before squaring by $\tau^e$. Each is bounded on the unit ball because the sum of squares is. Taylor expansion through order $e$ has uniformly vanishing scaled remainder by the bounded derivatives of the basis near zero. The resulting polynomials are bounded on that ball, so their coefficients are bounded. A common subsequence gives the required identity there and therefore everywhere.

We also use closedness of the cone of sums of squares of degree at most $2e$. Higher degrees in summands are impossible by inspecting the highest homogeneous terms. The same finite evaluation bound applied to the monomial basis through degree $e$ gives bounded Gram matrices for any coefficientwise convergent sequence. A convergent subsequence proves closedness.

## 3. A quartic test for quadratic moments

The following polynomial of Choi–Lam type is nonnegative and is not a sum of squares.

$$
 P(x,y,z)=(x^2+y^2)(x^2+z^2)+1-4xyz .
$$

Indeed arithmetic-geometric mean on $x^2y^2,x^2z^2,y^2z^2,1$ gives nonnegativity with $x^4$ left over. Homogenize with $t$. In a vector of quadratic summands the coefficients of $y^2,z^2$ vanish by the missing pure fourth powers. The missing $y^2t^2,z^2t^2$ then force the vectors for $yt,zt$ to vanish. Those for $x^2,t^2,yz$ have norm one. The coefficient of $x^2t^2$ forces the $xt$ vector to have squared norm at most two. Thus the coefficient of $xyzt$, contributed only by $xt$ against $yz$, has magnitude at most $2\sqrt2$, contradicting its value $-4$.

Here is a useful criterion. In the setting of Section 2 suppose a chart has coordinates $u=(x,y,z,w)$, where $w$ is either absent or a further ambient linear coordinate. Suppose there are three nonnegative affine functions $a,b,h$ on $X$ with $h$ vanishing only at the chart origin. Assume in the chart that $a,b,h=O(|u|^2)$, $h\ge c|u|^2$ locally for some $c>0$, and that an ambient polynomial $g$ of degree at most two satisfies $g=O(|u|^3)$. Denote the quadratic Taylor terms of $a,b,h$ by $a_2,b_2,h_2$ and the cubic term of $g$ by $g_3$. Require on $w=0$ that

$$
 a_2=x^2+y^2,\qquad b_2=x^2+z^2,\qquad g_3=xyz .
$$

Then $M_2(X)$ has no finite semidefinite lift.

To prove it, fix $\delta>0$. Use the ambient quadratics

$$
 F_\tau=ab+w^2-4\tau g+\tau^4+\delta(h^2+\tau^4),
$$

omitting $w^2$ when appropriate. They are nonnegative on $X$ for all sufficiently small $\tau>0$. Otherwise take a sequence of negative values with $\tau\to0$. By compactness and the term $\delta h^2$, the points approach the chart origin. There $\delta c^2|u|^4\le4\tau |g|$ forces $|u|=O(\tau)$, and $w^2\le4\tau|g|$ gives $w=O(\tau^2)$. Pass to a limit of $u/\tau$, necessarily with last coordinate zero if present. Dividing by $\tau^4$ and discarding the nonnegative $w^2$ term now gives

$$
 0\ge P(x,y,z)+\delta\big(h_2(x,y,z,0)^2+1\big)
$$

at the limiting triple, impossible. Here and below the last argument is suppressed if absent.

Rescale along $w=0$ as in Section 2 with $e=2$. A lift would make this last polynomial a sum of squares for each $\delta>0$. Closedness as $\delta\to0$ contradicts the quartic test.

## 4. Three distinct eigenvalues

Consider the real symmetric orbit of $\operatorname{diag}(\lambda_1,\lambda_2,\lambda_3)$ with $\lambda_1>\lambda_2>\lambda_3$. Put $\Delta_{ij}=\lambda_i-\lambda_j$ for $i<j$. For an orbit point $A$ use the local coordinates

$$
 A_{13}=\sqrt{\Delta_{13}}\,x,\qquad
 A_{12}=\sqrt{\Delta_{12}}\,y,\qquad
 A_{23}=\sqrt{\Delta_{23}}\,z .
$$

Indeed the differential of orthogonal conjugation by the exponential of a skew matrix at the diagonal point sends its three independent entries to these off-diagonal positions with nonzero factors. The diagonal differences are of order at least two. Set

$$
 a=\lambda_1-A_{11},\qquad b=A_{33}-\lambda_3 .
$$

These are nonnegative by the Rayleigh bounds and vanish simultaneously only at the given diagonal point, since equality forces both coordinate vectors to be extremal eigenvectors. The determinant identities at $\lambda_1,\lambda_3$ give

$$
 a=x^2+y^2+2\sqrt{\frac{\Delta_{23}}{\Delta_{12}\Delta_{13}}}\,xyz+O(|u|^4),
 \qquad b=x^2+z^2+O(|u|^3).
$$

For the first, expand $\det(A-\lambda_1 I)=0$ through degree three. The terms are

$$
 -a\Delta_{12}\Delta_{13}
 +\Delta_{12} A_{13}^2+\Delta_{13}A_{12}^2
 +2 A_{12}A_{13}A_{23} .
$$

For the second the degree-two equation is $b\Delta_{13}\Delta_{23}-\Delta_{23}A_{13}^2-\Delta_{13}A_{23}^2=0$ to that order. Now take

$$
 g=\tfrac12\sqrt{\frac{\Delta_{12}\Delta_{13}}{\Delta_{23}}}
 (a-x^2-y^2).
$$

Use $h=a+b$, whose leading quadratic term is positive definite. Crucially $g$ has ambient degree two and starts in chart degree three. Section 3 applies without $w$.

In any higher rank matrix model with at least three distinct eigenvalues, select three of them, fix the other diagonal entries to the remaining eigenvalues and require the matrix to be block diagonal with just a real symmetric three-by-three variable block. This is an affine cut. Its spectrum is the union of the spectra of the blocks. The same argument applies to the real symmetric subalgebra of the Albert algebra. Indeed a real orthogonal diagonalization gives a Jordan frame there, since its three orthogonal rank-one diagonalizing projections sum to the unit and the rank is three. Thus Section 1 excludes all such orbits at every order at least two.

## 5. Rank-two projectors in four dimensions

Take the real symmetric projector orbit based at $\operatorname{diag}(I_2,0_2)$. Write

$$
 A=\begin{pmatrix}I_2-U&X\\X^t&V\end{pmatrix},
 \qquad X=\begin{pmatrix}x&y\\ z&w\end{pmatrix}.
$$

The off-diagonal block gives local coordinates by the differential of orthogonal conjugation, now using skew matrices with only the two off-diagonal blocks. The diagonal block changes are of order at least two. The projector equations give

$$
 U=XX^t+U^2,\qquad V=X^tX+V^2.
$$

Both $U,V$ are positive semidefinite since $0\le A\le I$. Take

$$
 a=U_{11},\qquad b=V_{11},\qquad
 h=\operatorname{tr} U,\qquad g=y U_{12}.
$$

If $h=0$ then $U=0$, so $X=0$ and $V=0$ by the projector equation and trace. The quadratic part of $h$ is $x^2+y^2+z^2+w^2$. Those of $a,b$ are $x^2+y^2,x^2+z^2$, and $g_3=y(xz+yw)$. Section 3 applies with the last coordinate $w$.

For two distinct eigenvalues an invertible affine change reduces to idempotents of a fixed rank $r$. If $r,n-r\ge2$, fix $r-2$ ones and $n-r-2$ zeros on separate diagonal blocks and keep a real symmetric four-by-four block. This cuts out precisely the preceding orbit. It remains to handle primitive idempotents, including their complements by $A\mapsto I-A$, and rank-two algebras.

## 6. Projective spaces and spheres

The following chart observation will handle the remaining failures. In stereographic coordinates

$$
 \sigma(u)=\frac{(2u,1-|u|^2)}{1+|u|^2}
$$

on a sphere, multiplying polynomials of degree at most $k$ by $(1+|u|^2)^k$ after substitution gives exactly the space spanned by products of at most $k$ factors drawn from $1,u_i,|u|^2$. This follows for affine functions by clearing one denominator and then by multiplication. The space is invariant under scalar dilations of $u$. Hence a lift implies that every globally nonnegative polynomial $P$ of degree $2e>0$ in this space is a sum of squares. Indeed apply Section 2 with the fixed weight $(1+|u|^2)^k$ to $\tau^{2e}P(u/\tau)$, which has bounded coefficients. Its numerator interpretation gives nonnegativity on the whole sphere by density of the chart.

The same conclusion holds for real primitive projectors of order $n$ with the chart

$$
 u\longmapsto \frac{(1,u)(1,u)^t}{1+|u|^2},\qquad u\in\mathbb R^{n-1},
$$

where $(1,u)$ denotes a column. Here after clearing the denominator the affine functions span all polynomials through degree two, and the products give all polynomials through degree $2k$.

We need one further polynomial besides the quartic in Section 3. Put

$$
 R_0(x,y)=x^4y^2+y^4+x^2-3x^2y^2 .
$$

Arithmetic-geometric mean gives nonnegativity. In a polynomial sum of squares each summand before squaring would have degree at most three. Restricting to the axes gives sums of squares $x^2,y^4$, so the highest and lowest powers there force each summand to have form

$$
 a x+b y^2+c xy+d x^2y+e xy^2 .
$$

The coefficient of $x^2y^4$ gives $\sum e^2=0$. The coefficient of $x^2y^2$ would then be $\sum c^2$, impossible.

**Real primitive projectors.** For $n\ge4$ use the quartic of Section 3 in three chart coordinates at order two. For $n=3$ use $R_0$ at order three. Extra variables cannot help a sum of squares, by setting them to zero.

At $n=3,k=2$ the moment body is linearly equivalent to the convex hull of $v^{\otimes4}$ for real unit three-vectors $v$, since contraction gives the lower moments of $vv^t$. Identify a symmetric fourth tensor with a linear functional $L$ on quartic forms. The conditions

$$
 L(|v|^4)=1,\qquad L(q^2)\ge0\quad\text{for every quadratic form }q
$$

are spectrahedral, the second being positivity of the matrix in a basis of quadratics. They suffice because every nonnegative ternary quartic is a sum of squares by [Hilbert's theorem, see Pfister and Scheiderer](https://arxiv.org/abs/1009.3144). Indeed a separating affine inequality would homogenize using $|v|^4$ to a quartic nonnegative on the sphere and hence everywhere, contradicting these conditions.

**Sphere failures.** For $S^3$ at order three use

$$
 (x^2+y^2+\epsilon^2 z^2)(x^2+z^2)+1-4xyz,\qquad \epsilon>0 .
$$

These dominate the quartic of Section 3. In coordinates $u=(x,y,\epsilon z)$ they lie in the cleared space because the top part is $|u|^2$ times a quadratic. A lift would give sums of squares for all $\epsilon$, hence for the limiting quartic after changing coordinates back and taking the limit. For $S^2$ at order four use

$$
 (x^2+\epsilon^2 y^2)^2 y^2+y^4+x^2-3x^2y^2 .
$$

These dominate $R_0$. In coordinates $u=(x,\epsilon y)$ the top part is $|u|^4$ times a quadratic, again allowed, and the limiting obstruction applies. Higher dimensions and orders follow by affine cuts and truncation.

**Complex primitive projectors of order three.** At order two cut by the nonnegative functional with value $|2q_1q_3-q_2^2|^2$ on the projector $qq^*$, where $q$ is a unit complex three-vector. This is quadratic in projector entries by expanding the squared modulus. Its zeros are exactly the projectors from

$$
 q=(a^2,\sqrt2 ab,b^2),\qquad |a|^2+|b|^2=1 .
$$

Take a square root of the first nonzero outer coordinate and recover the other parameter using the middle one. The squared norm of the displayed vector is $(|a|^2+|b|^2)^2$. In the normalized symmetric basis this is the tensor square of $(a,b)$. Thus the second tensor moment on the face is linearly equivalent by regrouping to the fourth tensor moment of a complex primitive projector of order two. Trace contractions recover all lower moments. The latter projectors are an affine two-sphere via

$$
 (x,y,z)\longmapsto
 \tfrac12\begin{pmatrix}1+z&x-iy\\x+iy&1-z\end{pmatrix}.
$$

This is exactly the excluded order-four sphere case. Complex and quaternionic matrices of any larger order admit the affine cut to a complex three-by-three block with zeros elsewhere, as does the quaternionic order-three case by restricting entries. In the Albert algebra restrict entries to a fixed complex subalgebra of the octonions. In each case the equations of idempotency and trace one are unchanged on that block, giving precisely the same obstruction.

**Positive sphere cases.** Through order two the exact second-order description for mean $m$ and second moment $Q$ is

$$
 \begin{pmatrix}1&m^t\\m&Q\end{pmatrix}\succeq0,\qquad\operatorname{tr}Q=1 .
$$

This is compact, and a point of rank at least two has a nonzero symmetric perturbation supported on its range satisfying the two homogeneous linear constraints by dimension. Small perturbations of both signs are feasible, so every extreme point has rank one and gives an actual sphere point.

For a circle, moment coordinates are linearly equivalent to Fourier coefficients $c_j$ through order $k$, with $c_0=1$ and $c_{-j}=\overline{c_j}$, by expanding in $z,\bar z$ and using $z\bar z=1$. Positivity of the Toeplitz matrix $(c_{j-i})_{0\le i,j\le k}$ is necessary and sufficient. Represent the matrix as a Gram matrix of vectors $v_0,\ldots,v_k$ with inner product linear in the second argument. The shift from the first $k$ vectors to the last $k$ preserves all their inner products, hence extends to a unitary. Its spectral measure at $v_0$ supplies the moments.

Finally use the displayed complex projector identification of $S^2$ at order three. The body is linearly equivalent to the convex hull of the third tensor powers of these projectors. On trace-one states supported on $\operatorname{Sym}^3\mathbb C^2$ inside

$$
 \mathbb C^2\otimes\operatorname{Sym}^2\mathbb C^2\simeq \mathbb C^2\otimes\mathbb C^3
$$

impose positivity and positivity under partial transpose. By the [Horodecki theorem](https://arxiv.org/abs/quant-ph/9605038) these give precisely the separable states with that support. Every pure product summand is itself supported on the symmetric subspace by testing the positive summands on its orthogonal complement. Such a product vector is proportional to a pure cube. Indeed choose a basis making the first factor the first basis vector, then symmetry kills every coefficient involving the other basis vector in any slot. This proves the asserted spectrahedral description and completes the classification.
