# Complex rank one and completion of equiangular lines

Let $\mathbb F=\mathbb R$ or $\mathbb C$, $d\ge2$, and set
$$
 (N,\beta)=
 \begin{cases}
 (d(d+1)/2,1/(d+2))&\mathbb F=\mathbb R,\\
 (d^2,1/(d+1))&\mathbb F=\mathbb C.
 \end{cases}
$$
Suppose $P_1,\ldots,P_{N-k}$ are orthogonal projectors onto lines in $\mathbb F^d$ with pairwise trace products $\beta$, where $1\le k\le N$. A completion adds $k$ more such projectors. Write
$$
 V=\{X=X^*\mid \operatorname{tr}(P_iX)=\beta\operatorname{tr}X
                 \text{ for every }i\},\qquad
 S=\frac Nd I-\sum_iP_i,\qquad r=\operatorname{rank}S.
$$
Let $V_{\mathbb C}$ be the complex linear span of $V$ inside all complex matrices. For real lines it consists of complex symmetric matrices satisfying the same linear equations.

**Theorem.** If $k\beta<1-\beta$, or if $k\beta=1-\beta$ and $r\ge3$, every complex rank-one matrix in $V_{\mathbb C}$ is a scalar multiple of a projector extending the system by one line over its original field. In particular, if $k\ge2$ and
$$
 (k-2)^2\beta<1, \tag{1}
$$
completion is equivalent to the complex projective space $\mathbb P(V_{\mathbb C})$ meeting the rank-one variety.

Under (1), this intersection is automatic and completion is unique up to ordering for $k\ge5$ over either field and for $k=4$ over the reals. For example, in complex dimension $d\ge9$, every $d^2-5$ lines with pairwise squared overlap $1/(d+1)$ determine a unique full system. All statements are conditional on the specified partial system.

## 1. Residual identities

We give the needed matrix identities. The centered $P_i-I/d$ have the Gram data of part of a regular simplex of $N$ vertices in the $(N-1)$-dimensional real space of traceless self-adjoint matrices. Indeed, the diagonal and off-diagonal products are $1-1/d$ and $-(1-1/d)/(N-1)$ respectively. An isometry matching the known part of a model simplex extends to an orthogonal transformation, giving the missing vertices. Add back $I/d$ and call the additional matrices $A_1,\ldots,A_k$. They have trace one and Gram matrix $(1-\beta)I_k+\beta\mathbf1\mathbf1^{\mathsf T}$. They form a real basis of $V$, because the defining functionals on the given projectors give $(1-\beta)I_{N-k}$. They are also complex linearly independent by their real nonsingular Gram matrix.

The sum of the $A_j$ is $S$. They obey
$$
 \sum_j(x^*A_j y)(z^*A_j w)=\sum_j(x^*A_j w)(z^*A_j y). \tag{2}
$$
For verification let $B_i$ range over all $N$ matrices. Centering and the regular simplex Gram matrix give
$$
 \sum_i\operatorname{tr}(XB_i)B_i
 =(1-\beta)X+\frac{N/d-(1-\beta)}d\operatorname{tr}(X)I
$$
on self-adjoint matrices. For complex lines extend linearly to all matrices and take $X=wz^*$. For real lines take $X=(wz^*+zw^*)/2$ with real arguments. Pairing the result with $x,y$ gives equal coefficients on the two pairings exchanged by $y,w$, in both fields. Subtract the known projectors, each of which satisfies (2) alone. The real identity extends to arbitrary complex arguments by multilinearity in the two rows and two columns.

Contracting $y=z$ over an orthonormal basis gives $S=\sum_j A_j^2\ge0$. Thus the $A_j$ act on $H=\operatorname{im}S$ and kill its orthogonal complement. From $\operatorname{tr}S=k$ and $\operatorname{tr}(S^2)=k+k(k-1)\beta$,
$$
 r\ge \frac{k}{1+(k-1)\beta}. \tag{3}
$$

## 2. Why complex rank one suffices for one line

Let $\Pi$ be Hilbert–Schmidt orthogonal projection onto $V_{\mathbb C}$. The basis Gram matrix implies
$$
 \sum_j A_j\operatorname{tr}(A_j X)
 =(1-\beta)\Pi X+c S\operatorname{tr}(SX),\qquad c=\frac{\beta}{1+(k-1)\beta}. \tag{4}
$$
Indeed both sides vanish on the orthogonal complement and take $A_i$ to $(1-\beta)A_i+\beta S$.

Suppose $ab^*\in V_{\mathbb C}$ with $a,b$ unit vectors and put $s=|a^*b|^2$. Using (4) to evaluate both sides of (2) with $x=w=a$, $z=y=b$ yields
$$
 1-\beta+c|a^*Sb|^2
 =(1-\beta)\langle\Pi(aa^*),\Pi(bb^*)\rangle
  +c(a^*Sa)(b^*Sb).
$$
The projected inner product is real and at most
$\|aa^*+bb^*\|_{\mathrm{HS}}^2/4=(1+s)/2$ by polarization and contractivity. Hence
$$
 \frac{1-\beta}{2}(1-s)
 \le c\big((a^*Sa)(b^*Sb)-|a^*Sb|^2\big)
 \le c\frac{\operatorname{tr}(S^2)}2(1-s).
$$
For the last bound, diagonalize $S$ with eigenvalues $\lambda_i$. The determinant in parentheses is
$\sum_{i<j}\lambda_i\lambda_j|a_i b_j-a_j b_i|^2$.
The squared minors sum to $1-s$, and each product of eigenvalues is at most $\operatorname{tr}(S^2)/2$, strictly smaller for $r\ge3$.

Since $c\operatorname{tr}(S^2)=k\beta$, the stated hypotheses force $s=1$. Thus $ab^*$ is a multiple of $aa^*$. For real lines this last projector is also symmetric and hence real. In either case its trace is one, so the equations of $V$ give the required overlaps.

## 3. Finding rank one when $r$ is large

Work on $H$, complexifying the real case. Put $D_j=S^{-1/2}A_jS^{-1/2}$ on this support. The $D_j$ sum to the identity and satisfy (2) by congruence. A rank-one combination of them gives a rank-one combination of the $A_j$.

Use complex rows $y$ of length $r$ as parameters and write $L_y$ for the $k\times r$ matrix whose $j$th row is $yD_j$. Thus
$$
 L_y^{\mathsf T}L_z=L_z^{\mathsf T}L_y,\qquad
 \mathbf1^{\mathsf T} L_y=y. \tag{5}
$$
All transposes in (5) are bilinear. Choose $x$ maximizing the rank of $B=L_x$. It has trivial kernel. Indeed, if $Bv=0$, maximality applied to $B+tL_{v^*}$ gives $L_{v^*}v\in\operatorname{im}B$. To see this, reduce $B$ to a leading identity block and zeros in two bases. Linear terms of minors bordering that block force the bottom right block of the perturbation to vanish. Yet (5) gives $B^{\mathsf T}L_{v^*}v=0$. The vector $L_{v^*}v$ has real entries, so orthogonality to itself forces it to vanish. Its entry sum is $\|v\|^2$, proving the claim. In particular $r\le k$.

**Lemma.** A complex rank-one combination exists if $r=k$, or if $r=k-1\ge4$.

*Proof.* Extend the action $C_y B=L_y$ to complex symmetric $k\times k$ matrices $C_y$ linear in $y$. Such extensions exist because $B^{\mathsf T}L_y$ is symmetric. Indeed one may complete the columns of $B$ to a basis and prescribe the symmetric bilinear form in this basis, with the remaining square block free.

A common eigenvector $u\ne0$ for all $C_y$ will suffice. In fact
$$
 y\sum_j u_jD_j=u^{\mathsf T}L_y
 =u^{\mathsf T} C_y B\in\mathbb C\,u^{\mathsf T} B
$$
for every $y$. The combination is nonzero by independence, hence has rank one. If $r=k$, equation (5) gives $B^{\mathsf T}[C_y,C_z]B=0$, so the $C_y$ commute. A commuting family over $\mathbb C$ has a common eigenvector, by successively restricting to invariant eigenspaces.

Now $r=k-1\ge4$. Let $n$ span $\ker B^{\mathsf T}$. Since $B^{\mathsf T}[C_y,C_z]B=0$, the skew form $[C_y,C_z]$ vanishes on the hyperplane $\operatorname{im}B$ and therefore has the form
$$
 [C_y,C_z]=n w_{yz}^{\mathsf T}-w_{yz} n^{\mathsf T}.
$$
Indeed in any basis beginning with the columns of $B$, only the final row and column of the form can be nonzero. The vector $w_{yz}$ is determined modulo $\mathbb C n$, so $T_{yz}=B^{\mathsf T} w_{yz}$ is well defined and alternating bilinear in $y,z$. It vanishes exactly when the commutator vanishes. Put
$$
 q_y=B^{\mathsf T} C_y n=L_y^{\mathsf T}n.
$$
Its rank as a linear map of $y$ is the rank of $\sum_j n_j D_j$. This rank is positive. If it equals one we are done.

Suppose the rank is at least two. Multiplying the Jacobi identity for $C_y,C_z,C_t$ on the left by $B^{\mathsf T}$ and on the right by $B$ gives
$$
 q_y\odot T_{zt}+q_z\odot T_{ty}+q_t\odot T_{yz}=0,\qquad
 a\odot b=ab^{\mathsf T}+ba^{\mathsf T}. \tag{6}
$$
We may change $C_y$ to $C_y+\ell(y)nn^{\mathsf T}$ for any linear functional $\ell$. This preserves $q$ and changes $T_{yz}$ to
$$
 T_{yz}+\ell(y)q_z-\ell(z)q_y. \tag{7}
$$
These statements do not require $n^{\mathsf T}n\ne0$.

For $t\in\ker q$, (6) says $q_y\odot T_{tz}=q_z\odot T_{ty}$. When $q_y,q_z$ are independent, comparison in a basis beginning with them shows that $T_{ty},T_{tz}$ are the same scalar multiple of $q_y,q_z$, respectively. This scalar is common to every $y$ by comparison with independent images, and $T_{ty}=0$ if $q_y=0$. It varies linearly with $t$. Thus we can use (7) to make $T_{ty}=0$ for every $t\in\ker q$.

If $\operatorname{rank} q\ge3$, choose rows $y_i$ complementary to $\ker q$ whose images $q_i$ are independent, and abbreviate $T_{y_i y_j}=T_{ij}$. For distinct $i,j,l$, reduce (6) modulo the span of $q_i,q_j$ in both factors. Since $q_l$ survives, this shows $T_{ij}\in\operatorname{span}(q_i,q_j)$. Write $T_{ij}=a_{ij}q_j-a_{ji}q_i$. Comparing the coefficient of $q_j\odot q_l$ in (6) gives $a_{ij}=a_{il}$, so $a_{ij}$ depends only on $i$. Another change (7), zero on $\ker q$, kills $T$ entirely. This gives commuting extensions.

It remains to consider rank two. All commutators are multiples of a single skew matrix $K=nw^{\mathsf T}-wn^{\mathsf T}$ since $T$ factors through a two-dimensional quotient. We may assume $K$ is a nonzero commutator. Since $\dim\ker q=r-2\ge2$ and $y\mapsto C_y$ is injective by (5), some $C_t$ with $t\in\ker q$ is nonscalar. It commutes with every $C_y$ and $C_t n=\lambda n$ for some $\lambda$. The relation $[C_t,K]=0$ implies
$$
 n\odot(C_t w-\lambda w)=0,
$$
so $C_t w=\lambda w$. It follows that $K(C_t-\lambda I)=0$ by symmetry. The nonzero subspace $\operatorname{im}(C_t-\lambda I)$ is invariant under every $C_y$, and the restrictions commute. Once again a common eigenvector exists. This proves the lemma. $\square$

## 4. Completion and uniqueness

First, for $m$ missing projectors with $(m-1)^2\beta<1$, formula (3) and the rank upper bound give $r=m$. The lemma gives a complex rank-one matrix. For $m\ge3$ the strict inequality implies $m\beta<1-\beta$, so Section 2 gives a projector. Adjoin it and repeat. For $m\le2$ the auxiliary matrices $A_j$ already have rank one, since on a support of dimension at most two their trace and squared norm are both one. This proves completion in this range.

Now assume (1). For $k=2,3$ a completion always exists. Indeed the only remaining case has $k=3$ and $r=3$ or $r\le2$. In the latter case the same trace argument applies. For $r=3$ the case $d\ge3$ gives $\beta\le1/4$, so the lemma and Section 2 apply, after which two lines remain.

Suppose $k\ge4$. Inequality (1) implies
$$
 (k-1)(k-2)\beta<2,
$$
so (3) gives $r>k-2$. For $k\ge5$, (1) implies $k\beta<1-\beta$. For $k=4$, the possible values of $\beta$ under (1) are at most $1/5$ and $r\ge3$. Thus Section 2 always applies. Any complex rank-one matrix in $V_{\mathbb C}$ yields one new projector over the original field. The remaining $m=k-1$ positions satisfy $(m-1)^2\beta<1$ and can be filled as above. Conversely any completion supplies a complex rank-one point.

When $r=k$ or $r=k-1\ge4$, existence now follows from the lemma. In the real case with $k=4$ and $r=3$, $V_{\mathbb C}$ restricted to its support is a four-dimensional space of complex symmetric matrices of order three. Its two defining linear equations evaluated at $zz^{\mathsf T}$ become two homogeneous quadrics in three complex variables. They have a common projective zero. Indeed a pencil of two independent conics contains a singular member by the homogeneous cubic determinant, and a line in this member meets the other conic by restricting a binary quadratic. This also covers a pencil consisting entirely of singular conics. Hence the rank-one intersection exists in this case too.

Finally, when $k\ge4$ under (1), any completion is unique up to ordering. Write the missing projectors as $u_j u_j^*$. Any $k-1$ of the $u_j$ are independent, since their Gram matrix is strictly diagonally dominant by $(k-2)\sqrt\beta<1$. The missing projectors form a basis of $V_{\mathbb C}$ by their Gram matrix. A combination with $m<k$ nonzero coefficients has rank $m$ by independence of those columns. A combination with all coefficients nonzero has rank at least $2(k-1)-k=k-2$ by the rank inequality for a product, applied to the column matrix, the invertible diagonal coefficient matrix and the adjoint column matrix. Hence the only rank-one rays are the $k$ given ones, which proves uniqueness.

The one case left by this argument under (1) for $k\ge4$ is complex dimension $4\le d\le8$ with $k=4$ and $r=3$. Here the complex intersection still characterizes completion and any completion is unique. For $d\ge9$, $k=4$ forces $r=4$ by (3).
